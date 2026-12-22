## Asset Administration Shell


### Overview

The **Asset Administration Shell (AAS)** is the standardized digital representation of an *asset* in Industry 4.0. An asset is any object of value to an organization: a PLC, a drive, a packaging line, a sensor, a software package, or even a produced workpiece. The AAS is a uniform, vendor-neutral container that stores and exposes all information about that asset across its lifecycle (identity, technical data, documentation, operational data, capabilities, and relationships).

The AAS is specified by the **Industrial Digital Twin Association (IDTA)** and standardized internationally as **IEC 63278-1** (AAS structure). It is the reference implementation of the "digital twin" concept for the Reference Architecture Model Industry 4.0 (RAMI 4.0, DIN SPEC 91345), where it provides the *administration shell* layer that gives an asset an I4.0-compliant, interoperable identity.

For PLC engineers, the AAS answers a practical question: *how can a controller, its connected machine, and the engineering and business data around it be described and exchanged in a way that any other vendor's tool can understand without custom integration?* An OPC UA server exposes live process data; the AAS adds standardized semantics, identity, lifecycle, and discovery on top.

**Refresher: OPC UA.** OPC UA (IEC 62541) is a platform-independent client/server and pub/sub communication standard whose server exposes an *address space* of typed nodes (Objects, Variables, Methods, Events). It excels at live, structured access to controller data, whereas the AAS focuses on *what an asset is* and *what information exists about it*.

### Why PLC Engineers Need the AAS

| Problem in today's automation | How the AAS helps |
| --- | --- |
| Nameplate and datasheet data live in PDFs, ERP, and engineering tools | A machine-readable Digital Nameplate and Technical Data submodel |
| Each vendor exposes data with proprietary tag structures | Semantically identified properties (IEC 61360 / ECLASS) |
| Plug-and-produce requires manual tag mapping | Standard submodel templates plus interface descriptions |
| Asset data scattered across lifecycle phases | One shell that aggregates type, instance, and operational data |
| Compliance reporting (carbon footprint, product passports) | Standardized submodels that can be exchanged across companies |

### Core Concepts

- **Asset**: the real or logical thing represented (physical, software, or intangible).
- **Asset Administration Shell**: the container identified by a globally unique `id`. It references one asset (via `AssetInformation`) and a set of submodels.
- **Submodel**: a coherent, semantically scoped set of information about one aspect of the asset (for example nameplate, technical data, operational data, documentation).
- **SubmodelElement**: a typed data element inside a submodel (Property, Operation, File, and so on).
- **Semantic identification (`semanticId`)**: a reference to an external definition (ECLASS IRDI, IEC CDD, IDTA template ID) that gives a property unambiguous meaning.
- **Concept Description**: an optional, embedded or repository-hosted definition of a semantic concept, typically following the IEC 61360 data specification.
- **Identifiers**: `id` (a globally unique IRI/IRDI/URN, on *Identifiables* such as the AAS, Submodel, and ConceptDescription) versus `idShort` (a short, locally unique name on *Referables* such as submodel elements).

**Key Points**

- The AAS is *not* a communication protocol. It is an information model with defined serializations, an API, and a package format.
- The same metamodel can be realized as a file (AASX), as a REST service, or as an OPC UA information model.
- Meaning comes from `semanticId`, not from names. Two properties with different `idShort` values but the same `semanticId` are semantically equivalent.

### Structure Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" width="100%" role="img" aria-label="Asset Administration Shell Structure (svg_diagram)">
<title>Asset Administration Shell Structure (svg_diagram)</title>
<rect width="900" height="480" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Asset Administration Shell Structure (svg_diagram)</text>
<rect x="20" y="70" width="150" height="350" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="95" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#bf360c">Asset</text>
<text x="95" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">PLC / machine /</text>
<text x="95" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">drive / software</text>
<text x="95" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">(real world)</text>
<line x1="170" y1="245" x2="218" y2="245" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<text x="194" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#37474f">describes</text>
<rect x="220" y="60" width="470" height="370" rx="10" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="455" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0d47a1">Asset Administration Shell (id, idShort)</text>
<rect x="240" y="100" width="430" height="70" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="455" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0d47a1">AssetInformation</text>
<text x="455" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">assetKind (Type | Instance), globalAssetId,</text>
<text x="455" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">specificAssetIds (serialNumber, ...)</text>
<rect x="240" y="190" width="205" height="110" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="342" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">Submodel: Nameplate</text>
<text x="342" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Property ManufacturerName</text>
<text x="342" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Property SerialNumber</text>
<text x="342" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">MultiLanguageProperty Name</text>
<rect x="465" y="190" width="205" height="110" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="567" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">Submodel: TechnicalData</text>
<text x="567" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Range SupplyVoltage</text>
<text x="567" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Property ProgramMemory</text>
<text x="567" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">SubmodelElementCollection</text>
<rect x="240" y="315" width="205" height="100" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="342" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">Submodel: OperationalData</text>
<text x="342" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Property CpuTemperature</text>
<text x="342" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Operation StartRecipe</text>
<text x="342" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">BasicEventElement AlarmRaised</text>
<rect x="465" y="315" width="205" height="100" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="567" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">Submodel: Documentation</text>
<text x="567" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">File Manual.pdf</text>
<text x="567" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">File WiringDiagram.pdf</text>
<text x="567" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">ReferenceElement DeclarationOfConformity</text>
<line x1="690" y1="245" x2="728" y2="245" stroke="#37474f" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrow)" />
<text x="709" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#37474f">semanticId</text>
<rect x="730" y="60" width="150" height="370" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="805" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">Semantic Sources</text>
<text x="805" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">ECLASS (IRDI)</text>
<text x="805" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">IEC CDD</text>
<text x="805" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">IDTA Submodel</text>
<text x="805" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Templates</text>
<text x="805" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Concept</text>
<text x="805" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Descriptions</text>
<text x="805" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">(IEC 61360)</text>
</svg>

### Metamodel (IDTA Part 1)

The metamodel defines the classes available for building an AAS. Its main building blocks are shown below.

```mermaid
classDiagram
    class AssetAdministrationShell
    AssetAdministrationShell : +id
    AssetAdministrationShell : +idShort
    AssetAdministrationShell : +derivedFrom
    class AssetInformation
    AssetInformation : +assetKind
    AssetInformation : +globalAssetId
    AssetInformation : +specificAssetIds
    AssetInformation : +assetType
    class Submodel
    Submodel : +id
    Submodel : +idShort
    Submodel : +kind
    Submodel : +semanticId
    class SubmodelElement
    SubmodelElement : +idShort
    SubmodelElement : +semanticId
    SubmodelElement : +qualifiers
    class ConceptDescription
    ConceptDescription : +id
    ConceptDescription : +embeddedDataSpecifications
    class Property
    class MultiLanguageProperty
    class Range
    class File
    class Blob
    class ReferenceElement
    class RelationshipElement
    class Operation
    class Capability
    class Entity
    class BasicEventElement
    class SubmodelElementCollection
    class SubmodelElementList
    AssetAdministrationShell "1" *-- "1" AssetInformation
    AssetAdministrationShell "1" o-- "0..*" Submodel : references
    Submodel "1" *-- "0..*" SubmodelElement
    SubmodelElement <|-- Property
    SubmodelElement <|-- MultiLanguageProperty
    SubmodelElement <|-- Range
    SubmodelElement <|-- File
    SubmodelElement <|-- Blob
    SubmodelElement <|-- ReferenceElement
    SubmodelElement <|-- RelationshipElement
    SubmodelElement <|-- Operation
    SubmodelElement <|-- Capability
    SubmodelElement <|-- Entity
    SubmodelElement <|-- BasicEventElement
    SubmodelElement <|-- SubmodelElementCollection
    SubmodelElement <|-- SubmodelElementList
    SubmodelElement ..> ConceptDescription : semanticId
```

#### Common Attribute Groups

| Interface class | Meaning |
| --- | --- |
| `Referable` | Has `idShort`, optional `displayName` and `description`; addressable by an `idShortPath` |
| `Identifiable` | Adds a globally unique `id` and `administration` data (version, revision) |
| `HasSemantics` | Carries a `semanticId` and optional `supplementalSemanticIds` |
| `HasKind` | `kind` of Template or Instance (on Submodel) |
| `Qualifiable` | Carries `Qualifier` entries (for example cardinality, value qualifier, "ExpirationDate") |
| `HasExtensions` | Free-form `Extension` entries for vendor or project-specific metadata |
| `HasDataSpecification` | Embeds data specifications (typically IEC 61360) |

#### SubmodelElement Types and PLC Analogies

| SubmodelElement | Purpose | Typical PLC/OPC UA analogue |
| --- | --- | --- |
| `Property` | Single typed value (`valueType` is an XSD type) | Controller tag / OPC UA Variable |
| `MultiLanguageProperty` | Text in several languages | Localized text |
| `Range` | `min` and `max` of the same type | Operating range, engineering limits |
| `File` / `Blob` | External file reference or inline binary | Documentation, firmware, project archive |
| `ReferenceElement` | Reference to another element or an external resource | Link to a related asset or document |
| `RelationshipElement`, `AnnotatedRelationshipElement` | Directed relationship `first` → `second` | Topology, hierarchy links |
| `SubmodelElementCollection` | Unordered group of elements | OPC UA Object / UDT structure |
| `SubmodelElementList` | Ordered list of elements of one kind | Array |
| `Operation` | Callable function with input, output, and in/out variables | OPC UA Method / function block call |
| `BasicEventElement` | Declares an event source or sink (observed element, direction, state, message topic) | OPC UA Event, MQTT topic |
| `Entity` | Logical or physical entity inside a BoM (`SelfManagedEntity` or `CoManagedEntity`) | Component in a machine structure |
| `Capability` | Implementation-independent ability of an asset | Machine skill |

#### References

- **`ModelReference`**: a path of keys that points to an element *inside an AAS model* (for example Submodel → Collection → Property).
- **`ExternalReference`**: a reference to something outside the model (an ECLASS IRDI, a URL, a global asset ID).

### Forms of Realization

| Form | Description | Typical use |
| --- | --- | --- |
| **Serialized AAS (file)** | JSON, XML, or RDF serialization, or an **AASX** package | Data exchange between companies, offline distribution with a device, engineering handover |
| **Runtime AAS (service)** | AAS and submodels served through the standardized REST API (Part 2) | Live access, integration with MES/ERP/cloud |
| **OPC UA representation** | AAS metamodel realized as an OPC UA information model (OPC UA Companion Specification for AAS) | Accessing an AAS directly from an OPC UA server on a controller |
| **Interaction between AASs (proactive)** | AAS-to-AAS negotiation using a standardized I4.0 message language | Autonomous, peer-to-peer collaboration (a less widely implemented topic) |

The earlier AAS documentation (V2 "Details of the AAS") classified these as Type 1 (serialized), Type 2 (reactive, API/OPC UA), and Type 3 (proactive). The V3 specifications concentrate mainly on serialization, the REST API, and the AASX package. Terminology and emphasis vary by specification version.

### Specification Family

| Document | Content |
| --- | --- |
| IEC 63278-1 | International standard for AAS structure |
| IDTA 01001 (Part 1) | Metamodel |
| IDTA 01002 (Part 2) | API (REST services, registry, discovery, repositories) |
| IDTA 01003-a (Part 3a) | Data specification IEC 61360 |
| IDTA 01004 (Part 4) | Security (authentication, authorization, access rules) |
| IDTA 01005 (Part 5) | AASX package file format |
| OPC UA Companion Spec for AAS (OPC 30270) | AAS as an OPC UA information model |
| IDTA Submodel Templates | Domain-specific standardized submodels |

Document numbers and the latest version levels (for example V3.0, V3.0.1, V3.1) change over time. [Unverified] for the "current" version of each part, so check the IDTA specification repository.

### Serializations and the AASX Package

The metamodel is serialized as **JSON**, **XML**, or **RDF**. The **AASX** format (Part 5) is an Open Packaging Conventions (OPC, a ZIP-based container, *not* OPC UA) package that bundles the AAS data with supplementary files such as PDFs, images, and firmware.

```text
plc-x500.aasx            (ZIP archive following Open Packaging Conventions)
├── [Content_Types].xml
├── _rels/.rels
├── aasx/
│   ├── aasx-origin               (entry point marker)
│   ├── _rels/aasx-origin.rels
│   ├── plc-x500.aas.json         (AAS environment: shells, submodels, concept descriptions)
│   ├── _rels/plc-x500.aas.json.rels
│   └── files/
│       ├── manual.pdf
│       └── wiring-diagram.pdf
└── docProps/
    └── thumbnail.jpeg
```

### Example: A PLC AAS in JSON

The environment below describes a PLC instance with a Nameplate submodel and an OperationalData submodel.

**Example**

```json
{
  "assetAdministrationShells": [
    {
      "modelType": "AssetAdministrationShell",
      "id": "https://example.com/aas/plc-x500/SN-000123",
      "idShort": "PlcX500Aas",
      "assetInformation": {
        "assetKind": "Instance",
        "globalAssetId": "https://example.com/assets/plc-x500/SN-000123",
        "specificAssetIds": [
          { "name": "serialNumber", "value": "SN-000123" }
        ]
      },
      "submodels": [
        {
          "type": "ModelReference",
          "keys": [
            { "type": "Submodel", "value": "https://example.com/sm/nameplate/SN-000123" }
          ]
        },
        {
          "type": "ModelReference",
          "keys": [
            { "type": "Submodel", "value": "https://example.com/sm/operational/SN-000123" }
          ]
        }
      ]
    }
  ],
  "submodels": [
    {
      "modelType": "Submodel",
      "id": "https://example.com/sm/nameplate/SN-000123",
      "idShort": "Nameplate",
      "kind": "Instance",
      "semanticId": {
        "type": "ExternalReference",
        "keys": [
          { "type": "GlobalReference", "value": "https://admin-shell.io/zvei/nameplate/2/0/Nameplate" }
        ]
      },
      "submodelElements": [
        {
          "modelType": "Property",
          "idShort": "ManufacturerName",
          "valueType": "xs:string",
          "value": "ExampleCo",
          "semanticId": {
            "type": "ExternalReference",
            "keys": [ { "type": "GlobalReference", "value": "0173-1#02-AAO677#002" } ]
          }
        },
        {
          "modelType": "MultiLanguageProperty",
          "idShort": "ManufacturerProductDesignation",
          "value": [
            { "language": "en", "text": "PLC-X500 Compact Controller" },
            { "language": "de", "text": "PLC-X500 Kompaktsteuerung" }
          ],
          "semanticId": {
            "type": "ExternalReference",
            "keys": [ { "type": "GlobalReference", "value": "0173-1#02-AAW338#001" } ]
          }
        },
        {
          "modelType": "Property",
          "idShort": "SerialNumber",
          "valueType": "xs:string",
          "value": "SN-000123"
        },
        {
          "modelType": "Property",
          "idShort": "YearOfConstruction",
          "valueType": "xs:string",
          "value": "2025"
        }
      ]
    },
    {
      "modelType": "Submodel",
      "id": "https://example.com/sm/operational/SN-000123",
      "idShort": "OperationalData",
      "kind": "Instance",
      "submodelElements": [
        {
          "modelType": "Property",
          "idShort": "CpuTemperature",
          "valueType": "xs:double",
          "value": "41.5",
          "extensions": [
            { "name": "opcua.nodeId", "valueType": "xs:string", "value": "ns=2;s=PLC.CpuTemp" }
          ]
        },
        {
          "modelType": "Property",
          "idShort": "OperatingMode",
          "valueType": "xs:string",
          "value": "RUN"
        },
        {
          "modelType": "Operation",
          "idShort": "StartRecipe",
          "inputVariables": [
            {
              "value": {
                "modelType": "Property",
                "idShort": "RecipeId",
                "valueType": "xs:int"
              }
            }
          ],
          "outputVariables": [
            {
              "value": {
                "modelType": "Property",
                "idShort": "Accepted",
                "valueType": "xs:boolean"
              }
            }
          ]
        }
      ]
    }
  ],
  "conceptDescriptions": []
}
```

**Notes**

- The IRDIs and the Nameplate `semanticId` shown are illustrative. [Unverified] for exact values and versions. Always copy them from the current IDTA template.
- In the JSON serialization, a `Property` value is always carried as a string. The `valueType` states how to interpret it.
- The `opcua.nodeId` extension is a **project-specific convention**, not part of the standard. Standardized binding is addressed by the Asset Interfaces Description submodel (see below).

### Mapping IEC 61131-3 Data Types to AAS Value Types

| IEC 61131-3 | AAS `valueType` (XSD) | Remarks |
| --- | --- | --- |
| `BOOL` | `xs:boolean` |  |
| `SINT` / `USINT` | `xs:byte` / `xs:unsignedByte` |  |
| `INT` / `UINT` | `xs:short` / `xs:unsignedShort` |  |
| `DINT` / `UDINT` | `xs:int` / `xs:unsignedInt` |  |
| `LINT` / `ULINT` | `xs:long` / `xs:unsignedLong` |  |
| `REAL` / `LREAL` | `xs:float` / `xs:double` |  |
| `STRING` / `WSTRING` | `xs:string` | Encoding handled by the gateway |
| `DATE_AND_TIME` (`DT`) | `xs:dateTime` | Time zone must be defined explicitly |
| `TIME` | `xs:duration` | Needs conversion (ms → ISO 8601 duration) |
| `BYTE` / `WORD` / `DWORD` | `xs:unsignedByte` / `xs:unsignedShort` / `xs:unsignedInt` | Bit-string semantics are lost in the mapping |
| `STRUCT` | `SubmodelElementCollection` | One property per member |
| `ARRAY` | `SubmodelElementList` | `typeValueListElement` fixes the element type |

This table is a common mapping convention rather than a normative requirement. Vendor implementations may differ.

### Mapping Between OPC UA and AAS Concepts

| OPC UA | AAS | Comment |
| --- | --- | --- |
| Object / folder | `SubmodelElementCollection` or Submodel | Depends on the granularity chosen |
| Variable (value) | `Property` | `DataType` → `valueType` |
| Variable with `EURange` | `Range` |  |
| Method | `Operation` | Input/Output arguments → input/output variables |
| Event | `BasicEventElement` |  |
| `FileType` object | `File` |  |
| Reference between nodes | `RelationshipElement` / `ReferenceElement` |  |
| DI `DeviceType` identification (OPC 10000-100) | Digital Nameplate | Manufacturer, ProductCode, SerialNumber, HardwareRevision, SoftwareRevision |
| Machinery `MachineIdentification` (OPC 40001-1) | Digital Nameplate / Technical Data | Identification of machines |

### PLC Integration Architecture

A PLC rarely hosts a complete AAS server. The common pattern is a **PLC → OPC UA → gateway/edge → AAS server** chain, where the gateway binds AAS properties to OPC UA nodes.

```mermaid
flowchart LR
    subgraph Shopfloor["Shopfloor"]
        PLC["PLC (IEC 61131-3 runtime)"]
        OPCS["Embedded OPC UA Server"]
        PLC --> OPCS
    end
    subgraph Edge["Edge / Gateway"]
        CONN["Asset Connection (OPC UA Client)"]
        AASS["AAS Server (AAS + Submodel Repository)"]
        CONN --> AASS
    end
    subgraph Infra["Infrastructure"]
        REG["AAS Registry"]
        SMREG["Submodel Registry"]
        DISC["Discovery Service"]
    end
    subgraph Consumers["Consumers"]
        MES["MES / SCADA"]
        ERP["ERP / PLM"]
        DT["Digital Twin Apps"]
    end
    OPCS -->|"Read / Subscribe / Call"| CONN
    AASS -->|"Register descriptors"| REG
    AASS -->|"Register descriptors"| SMREG
    AASS -->|"Link asset IDs"| DISC
    MES -->|"REST API"| AASS
    ERP -->|"REST API"| AASS
    DT -->|"REST API"| AASS
    DT -->|"Lookup"| DISC
    DT -->|"Resolve endpoint"| REG
```

#### Integration Options

| Option | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Edge AAS server with OPC UA asset connection** | An AAS server (for example Eclipse BaSyx, FA³ST Service) binds properties to PLC OPC UA nodes | No change to PLC program, central governance | Needs gateway hardware/software and mapping upkeep |
| **AAS exposed directly by the controller's OPC UA server** | Controller implements the OPC UA Companion Spec for AAS | Single endpoint, no extra layer | Depends on firmware support and controller resources |
| **Static AASX delivered with the device** | Nameplate, technical data, and documentation packaged as a file | Works offline, easy handover | No live data |
| **AAS client in the PLC** | PLC program pushes values to an AAS service through HTTP/REST function blocks | Simple for limited data sets | Burdens controller, security handling in PLC code |

Which options a particular controller family supports is vendor- and version-dependent. Verify against the vendor documentation.

### Asset Interfaces Description (AID)

The **Asset Interfaces Description** submodel template describes *how* to reach an asset's data points (protocol, endpoint, node address, security) using the structure of the W3C Web of Things (WoT) Thing Description. A companion mapping concept binds AAS properties to those data points so that a generic AAS server can acquire values without custom code. Supported protocol bindings in the AID template include OPC UA, Modbus, and MQTT, among others. [Unverified] for the exact scope and binding list in the latest template version.

### REST API (IDTA Part 2)

#### Service Landscape

| Service | Role |
| --- | --- |
| **AAS Repository** | Stores and serves AAS objects |
| **Submodel Repository** | Stores and serves submodels and their elements |
| **Concept Description Repository** | Stores concept descriptions |
| **AAS Registry** | Holds *descriptors* with endpoints for AAS instances |
| **Submodel Registry** | Holds descriptors with endpoints for submodels |
| **Discovery Service** | Maps asset identifiers (`globalAssetId`, `specificAssetIds`) to AAS identifiers |
| **AASX File Server** | Stores and serves AASX packages |

A concrete product may implement one or several of these as a combined server.

#### Frequently Used Endpoints (API V3 style)

| Method and path | Purpose |
| --- | --- |
| `GET /shells` | List AAS objects (supports `limit` and `cursor` paging, `idShort` and `assetIds` filters) |
| `GET /shells/{aasIdentifier}` | Retrieve one AAS |
| `GET /shells/{aasIdentifier}/asset-information` | Retrieve asset information |
| `GET /submodels/{submodelIdentifier}` | Retrieve a complete submodel |
| `GET /submodels/{submodelIdentifier}/$value` | Value-only serialization |
| `GET /submodels/{submodelIdentifier}/$metadata` | Structure without values |
| `GET /submodels/{submodelIdentifier}/submodel-elements/{idShortPath}` | Retrieve one element |
| `PATCH /submodels/{submodelIdentifier}/submodel-elements/{idShortPath}/$value` | Update an element's value |
| `POST /submodels/{submodelIdentifier}/submodel-elements/{idShortPath}/invoke` | Invoke an Operation synchronously |
| `GET /shell-descriptors/{aasIdentifier}` | Registry lookup |
| `GET /lookup/shells` | Discovery lookup by asset IDs |
| `GET /serialization` | Export a set of AAS/submodels |
| `GET /description` | Self-description (supported profiles) |

**Identifier encoding.** Identifiers in the path (`aasIdentifier`, `submodelIdentifier`) must be **base64url-encoded** (URL-safe alphabet, without padding). **`idShortPath`** uses dot notation for nested collections and bracket indices for lists, for example `OperationalData.Motors[0].Speed`.

**Example**

```bash
# Encode the submodel ID (base64url without padding)
SM_ID=$(printf '%s' 'https://example.com/sm/operational/SN-000123' | base64 | tr '+/' '-_' | tr -d '=')

# Read a single property
curl -s "https://edge-gw.example.com/submodels/${SM_ID}/submodel-elements/CpuTemperature"

# Read the submodel in value-only form
curl -s "https://edge-gw.example.com/submodels/${SM_ID}/\$value"

# Update a property value
curl -s -X PATCH "https://edge-gw.example.com/submodels/${SM_ID}/submodel-elements/OperatingMode/\$value" \
     -H "Content-Type: application/json" -d '"STOP"'
```

**Output**

```json
{
  "modelType": "Property",
  "idShort": "CpuTemperature",
  "valueType": "xs:double",
  "value": "41.5"
}
```

Exact response shapes, status codes, and modifier support depend on the server's implemented **service profile** and specification version.

#### Discovery and Resolution Flow

```mermaid
sequenceDiagram
    participant C as Consumer
    participant D as Discovery Service
    participant R as AAS Registry
    participant S as AAS and Submodel Server
    C->>D: GET /lookup/shells with assetIds (base64url JSON)
    D-->>C: aasIdentifier list
    C->>R: GET /shell-descriptors/aasIdentifierB64
    R-->>C: Descriptor with endpoints
    C->>S: GET /shells/aasIdentifierB64
    S-->>C: AAS JSON
    C->>S: GET /submodels/smIdB64/$value
    S-->>C: Value-only submodel
```

#### Registry Descriptor Example

```json
{
  "id": "https://example.com/aas/plc-x500/SN-000123",
  "idShort": "PlcX500Aas",
  "globalAssetId": "https://example.com/assets/plc-x500/SN-000123",
  "endpoints": [
    {
      "interface": "AAS-3.0",
      "protocolInformation": {
        "href": "https://edge-gw.example.com/shells/aHR0cHM6Ly9leGFtcGxlLmNvbS9hYXMvcGxjLXg1MDAvU04tMDAwMTIz",
        "endpointProtocol": "HTTPS"
      }
    }
  ]
}
```

### Example: Bridging OPC UA Values into an AAS (Python)

The script reads a PLC variable via OPC UA and writes it to the AAS runtime.

**Example**

```python
import asyncio
import base64
import requests
from asyncua import Client

OPC_URL = "opc.tcp://plc.example.com:4840"
NODE_ID = "ns=2;s=PLC.CpuTemp"
AAS_BASE = "https://edge-gw.example.com"
SUBMODEL_ID = "https://example.com/sm/operational/SN-000123"


def b64url(value: str) -> str:
    return base64.urlsafe_b64encode(value.encode()).decode().rstrip("=")


async def main() -> None:
    sm_id = b64url(SUBMODEL_ID)
    url = f"{AAS_BASE}/submodels/{sm_id}/submodel-elements/CpuTemperature/$value"

    async with Client(url=OPC_URL) as client:
        node = client.get_node(NODE_ID)
        while True:
            temp = await node.read_value()          # float from the PLC
            resp = requests.patch(url, json=str(temp), timeout=5)
            resp.raise_for_status()
            await asyncio.sleep(2.0)


asyncio.run(main())
```

Notes:

- Production gateways usually use OPC UA **subscriptions** (data change notifications) instead of polling.
- Whether the `$value` body is sent as a JSON string, number, or object for a given element type depends on the server implementation and the value-only serialization rules. Verify against the server.
- Credentials, TLS trust, and OPC UA security policies are omitted for brevity.

### Example: Building an AAS Programmatically (Python)

The Eclipse BaSyx Python SDK models the metamodel as Python classes. Package and class names vary between SDK major versions, so confirm them against the installed version.

**Example**

```python
from basyx.aas import model
from basyx.aas.adapter import json as aas_json

nameplate = model.Submodel(
    id_="https://example.com/sm/nameplate/SN-000123",
    id_short="Nameplate",
    submodel_element=(
        model.Property(
            id_short="ManufacturerName",
            value_type=model.datatypes.String,
            value="ExampleCo",
        ),
        model.Property(
            id_short="SerialNumber",
            value_type=model.datatypes.String,
            value="SN-000123",
        ),
    ),
)

aas = model.AssetAdministrationShell(
    id_="https://example.com/aas/plc-x500/SN-000123",
    id_short="PlcX500Aas",
    asset_information=model.AssetInformation(
        asset_kind=model.AssetKind.INSTANCE,
        global_asset_id="https://example.com/assets/plc-x500/SN-000123",
    ),
    submodel={model.ModelReference.from_referable(nameplate)},
)

store = model.DictObjectStore([aas, nameplate])

with open("plc-x500.aas.json", "w", encoding="utf-8") as f:
    aas_json.write_aas_json_file(f, store)
```

### Standardized Submodel Templates

IDTA publishes reusable submodel templates so that different vendors describe the same aspects identically. Examples relevant to PLC-based equipment:

| Template | Content |
| --- | --- |
| Digital Nameplate (IDTA 02006) | Manufacturer, product designation, serial number, year of construction, markings |
| Contact Information (IDTA 02002) | Manufacturer and service contacts |
| Technical Data (IDTA 02003) | General and product-class-specific technical properties |
| Handover Documentation (IDTA 02004) | Manuals, certificates, drawings with classification (VDI 2770) |
| Time Series Data (IDTA 02008) | Internal, external, or linked time-series segments |
| Asset Interfaces Description (IDTA 02017) | Protocol endpoints and data point descriptions (OPC UA, Modbus, MQTT, ...) |
| Hierarchical Structures Enabling BoM (IDTA 02011) | Bill of materials and asset hierarchies using `Entity` |
| Carbon Footprint / Product Carbon Footprint | Product and use-phase emissions data |

Template numbers, names, and versions evolve. [Unverified] for the exact current identifiers, so check the IDTA Submodel Templates repository.

### Semantic Identification

Semantic IDs bind a property to a definition maintained outside the shell:

- **ECLASS**: product classification and property dictionary using IRDIs such as `0173-1#02-AAO677#002`.
- **IEC CDD (IEC 61360 / ISO 13584-42)**: the common data dictionary and data-element model.
- **IRDI (ISO 29002-5)**: the international registration data identifier format used by these dictionaries.
- **IDTA submodel semantic IDs**: IRIs that identify templates and their elements.

A consumer that understands a `semanticId` can process the element without knowing the vendor's `idShort`. If no standard definition exists, a manufacturer can create a custom IRI-based concept description and publish it.

### Type and Instance Lifecycle

| Aspect | Type AAS (`assetKind = Type`) | Instance AAS (`assetKind = Instance`) |
| --- | --- | --- |
| Represents | A product model or family | A single physical unit |
| Created by | Manufacturer during development | Manufacturer at production, extended by operator |
| Typical content | Technical data, documentation, simulation models | Serial number, as-built configuration, operational data, maintenance records |
| Relationship | Referenced via `derivedFrom` or relationship elements | Derives from a type AAS |

For a PLC, the type AAS carries the datasheet values, while each CPU instance has its own serial number, firmware version, and operational data.

### Security (IDTA Part 4)

- **Transport security**: HTTPS/TLS on all REST endpoints, OPC UA SecurityPolicy with certificate trust lists on the OPC UA side.
- **Authentication**: token-based (OAuth 2.0 / OpenID Connect) is the typical approach.
- **Authorization**: attribute-based access control rules that can be scoped to individual submodels or elements, so a supplier can see technical data but not operational data.
- **Data sovereignty**: submodels may be hosted by different parties. Registries return endpoints, and each endpoint enforces its own access rules.
- **Integrity**: signed AASX packages or signed submodels may be used where supported. [Unverified] for tool and server support.

Never place operational credentials, passwords, or private keys inside submodels or extensions.

### Standards Positioning

| Aspect | OPC UA | AAS | W3C WoT Thing Description |
| --- | --- | --- | --- |
| Primary role | Real-time communication and information modeling | Lifecycle-wide digital twin with identity and semantics | Describing how to interact with a device over its protocols |
| Data nature | Live, typed address space | Static and dynamic, aggregated across lifecycle | Interaction affordances (properties, actions, events) |
| Semantics | Companion specifications, node classes | `semanticId`, Concept Descriptions, IDTA templates | Context vocabularies |
| Transport | Binary/HTTPS, pub/sub | REST, files (AASX), OPC UA | Protocol-agnostic bindings |
| Interplay | Source of live values | Aggregates and exposes them | Basis for AID submodel |

### Workflow: AAS-Enabling a PLC-Controlled Machine

1. **Identify the asset and the scope.** Define the global asset ID and whether you model a type, an instance, or both.
2. **Choose submodels.** Reuse IDTA templates for nameplate, technical data, documentation, time series, and interface description. Add custom submodels only for gaps.
3. **Assign semantics.** Use ECLASS/IEC CDD IRDIs or IDTA semantic IDs. Create custom concept descriptions where none exist.
4. **Define the data binding.** For each dynamic property, specify its source (OPC UA node, Modbus register, MQTT topic) and data type conversion. Use the AID submodel or the gateway's mapping configuration.
5. **Deploy the runtime.** Run an AAS server on an edge device, load the model, configure asset connections.
6. **Register and publish.** Create registry descriptors and discovery links (`globalAssetId`, `specificAssetIds` such as serial number).
7. **Secure the endpoints.** Enable TLS, configure authentication, and define per-submodel access rules.
8. **Validate.** Check the serialized model against the metamodel schema and test API calls with a client tool.
9. **Operate and version.** Manage template version upgrades, update documentation files, and monitor connection health.

### Tooling

| Tool | Purpose |
| --- | --- |
| **AASX Package Explorer** | Desktop tool for creating, viewing, and editing AASX packages and submodels |
| **Eclipse BaSyx** | Open-source AAS runtime components (Java, Python, and others) including repositories, registries, and SDKs |
| **FA³ST Service** | Open-source AAS service with HTTP and OPC UA endpoints and asset connections (OPC UA, MQTT, and others) |
| **Eclipse AAS4J** | Java library for the metamodel, serialization, and validation |
| **aas-core-works** | Code generators and libraries for the AAS metamodel in several languages |
| **IDTA Submodel Template repository** | Official templates and their documentation |

Feature coverage and supported spec versions differ per tool and release. Check each tool's documentation. PLC vendors may additionally offer proprietary AAS gateways or library blocks, with support varying by product and firmware.

### Best Practices

- Reuse standardized submodel templates before designing custom ones.
- Give every data element a `semanticId` and the correct `valueType`.
- Keep one submodel per coherent aspect. Large monolithic submodels are hard to secure and version.
- Separate static data (nameplate, documentation) from high-frequency operational data (served live or as time series).
- Use stable, globally unique, non-reused identifiers (IRIs under a domain you control).
- Keep binding information (node IDs, endpoints) in dedicated, access-restricted interface submodels or in gateway configuration rather than in public submodels.
- Store large time series externally and link them (Time Series "linked" or "external" segments) instead of embedding them.
- Version your models, and track template version upgrades.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| `404` on `/submodels/{id}` | Identifier not base64url-encoded, or padding `=` left in | Re-encode with URL-safe alphabet and strip padding |
| Element not found by path | Wrong `idShortPath` for a list element | Use bracket index syntax, for example `List[0]` |
| Value rejected on update | Mismatch between value and `valueType` | Convert to the declared XSD type before writing |
| Property shows stale value | Gateway subscription lost or node ID changed | Check OPC UA session, re-browse the node, re-establish subscription |
| Consumer cannot find the AAS | Discovery link or registry descriptor missing or outdated | Re-register the descriptor, verify `specificAssetIds` |
| Import into a tool fails | Model not conforming to the metamodel (missing `modelType`, wrong reference type) | Validate against the JSON schema or SDK validator |
| Timestamps wrong | `DT` values without time zone | Normalize to UTC `xs:dateTime` with explicit offset |
| `403` from endpoint | Access rule or token scope does not include the submodel | Review authorization rules and token claims |

**Key Points**

- The AAS is the standardized digital twin envelope (IEC 63278-1, IDTA Parts 1 to 5) that adds identity, semantics, and lifecycle aggregation to the live data a PLC exposes through OPC UA.
- An AAS consists of AssetInformation plus Submodels made of typed SubmodelElements. Meaning is established through `semanticId`.
- It can exist as a file (JSON/XML/RDF/AASX), a REST service (repositories, registries, discovery), or an OPC UA information model.
- PLC integration typically uses an edge AAS server whose asset connection binds submodel properties to OPC UA nodes. Operations map to OPC UA methods and events to BasicEventElements.
- Standardized IDTA submodel templates (Digital Nameplate, Technical Data, Handover Documentation, Time Series, Asset Interfaces Description) enable multi-vendor interoperability.
- Security relies on TLS, token-based authentication, and per-submodel access rules.

**Conclusion**

The Asset Administration Shell complements OPC UA rather than replacing it. OPC UA provides the real-time, typed access path to PLC data, while the AAS provides the lifecycle-wide, semantically rich, discoverable description of the asset that business systems and partners can consume. A practical PLC-oriented adoption path starts with a static AASX (nameplate, technical data, documentation), then adds an edge AAS server with OPC UA bindings for operational data, and finally registers the shells in a registry and discovery service for company-wide or cross-company use. Specification versions, tool capabilities, and vendor support continue to evolve, so validate the choices against current IDTA and vendor documentation.

**Related Topics**

- OPC UA Companion Specification for the Asset Administration Shell (OPC 30270)
- OPC UA Device Integration (DI) and Machinery companion specifications and their nameplate mapping
- IDTA Submodel Templates (Digital Nameplate, Technical Data, Time Series, Asset Interfaces Description)
- Asset Interfaces Description and Asset Interfaces Mapping Configuration
- ECLASS, IEC 61360, and IRDI-based semantic identification
- Eclipse BaSyx and FA³ST Service deployment and OPC UA asset connections
- AAS Registry, Submodel Registry, and Discovery Service federation
- AAS Security (OAuth 2.0 / OIDC and attribute-based access control)
- Digital Product Passport and Catena-X/Gaia-X data space integration
- Web of Things (W3C Thing Description) and its relation to the AAS
- MQTT and Sparkplug B publication of AAS data
- Skill-based engineering and Capability submodels for plug-and-produce
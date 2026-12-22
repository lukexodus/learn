## Asset Administration Shell and Digital Twins


### Introduction

A robotic cell contains many assets: manipulators, grippers, PLCs, drives, sensors, tools, fixtures, and the workpieces they handle. Each asset is described by data in different places and formats, including datasheets, vendor engineering tools, ERP/MES records, PLC symbols, and CAD files. Integrating two vendors usually means writing custom mappings for each pair.

Two complementary ideas address this:

- **Digital Twin (DT):** a digital representation of an asset, process, or system that is kept synchronized with the real entity closely enough to serve a stated purpose (monitoring, simulation, optimization, control support, documentation).
- **Asset Administration Shell (AAS):** a standardized, vendor-neutral digital representation of an asset. It defines a metamodel (how to structure data), a semantic mechanism (how to define what the data means), serialization formats, a package format for file exchange, and an API for runtime access. It originated in the German *Plattform Industrie 4.0* and is maintained by the **Industrial Digital Twin Association (IDTA)**. Its structure is also standardized as **IEC 63278-1**.

The AAS is often described as the *interoperability layer* of an industrial digital twin. The twin also needs data connectivity, behavioral models, and services, which the AAS does not define.

**Key Points**

- An AAS identifies **one asset** and organizes information about it in **Submodels**, each containing **SubmodelElements** (Property, File, Operation, Entity, and others).
- **Semantic identifiers** (`semanticId`) link every element to an external definition (ECLASS, IEC Common Data Dictionary, IDTA templates), so different vendors mean the same thing by the same ID.
- Two exchange forms exist: **file-based** (JSON/XML/RDF inside an **AASX** package) and **runtime** (HTTP/REST API of the AAS specification, plus registries and discovery).
- High-rate or hard real-time data should **not** flow through AAS REST calls. The AAS describes and points to such data paths (OPC UA, MQTT, time series stores) while control traffic stays on the fieldbus or real-time network.
- An AAS is not automatically a digital twin. It becomes one when combined with live synchronization, models, and services.
- Details of specification versions, API profiles, and tool support change over time. Verify against the current IDTA and IEC publications before committing to a design.

### Digital Twin Concepts

#### Definitions and Taxonomy

The term "digital twin" is used loosely. A useful way to separate related concepts is by the **degree of automated data flow** between the physical and digital object:

| Concept | Physical → digital | Digital → physical | Robotics example |
| --- | --- | --- | --- |
| Digital model | Manual | Manual | CAD/URDF kinematic model used for offline planning |
| Digital shadow | Automatic | Manual | Dashboard showing live joint states and alarms |
| Digital twin | Automatic | Automatic | Twin that detects drift and writes back updated compensation parameters or a re-planned schedule |

Standards such as **ISO/IEC 30173** (digital twin concepts and terminology) and **ISO 23247** (digital twin framework for manufacturing) define the vocabulary more formally. ISO 23247 describes a reference architecture around the **Observable Manufacturing Element (OME)**, with these functional entities:

| ISO 23247 entity | Role | Typical robotics realization |
| --- | --- | --- |
| Device communication (data collection and device control) | Reads from and writes to the physical element | OPC UA client, ROS 2 bridge, fieldbus gateway |
| Core entity | Hosts the twin: synchronization, simulation, analytics, services | Twin runtime with state store and model execution |
| User entity | Human and application interfaces | Dashboards, MES, engineering tools |
| Cross-system entity | Data exchange and security between systems | Gateways, data space connectors, IdP |

#### Characteristics of a Twin

A twin is usually described by the following aspects:

- **Identity:** unambiguous reference to the physical counterpart.
- **State:** current values (positions, modes, temperatures, counters).
- **History:** recorded state over time.
- **Structure and relations:** composition (robot → axes → drives) and relations to other twins (robot ↔ cell ↔ line).
- **Behavior:** executable models (kinematics, dynamics, thermal, wear) that predict state.
- **Services:** functions offered (diagnose, simulate, schedule maintenance, move to pose).
- **Fidelity and synchronization:** how closely, and how often, twin state matches reality. Both are chosen *for a purpose*, since a twin for scheduling needs minutes-level state while a twin for collision checking may need millisecond-level state.

Twins also appear at three levels. A **type twin** describes a product type (the manufacturer's datasheet view). An **instance twin** describes one serial-numbered unit. An **aggregate twin** composes instance twins into a cell, line, or plant.

### Relationship Between AAS and Digital Twin

| Twin aspect | AAS construct |
| --- | --- |
| Identity | `id` (AAS), `globalAssetId`, `specificAssetIds` (serial number, article number, and others) |
| Static descriptive data | Submodels such as Digital Nameplate and Technical Data |
| Structure and composition | `Entity` elements, `RelationshipElement`, hierarchical-structure Submodels (bill of materials) |
| Dynamic state | Properties updated by a data source, or Time Series Submodels |
| History | Time series references, `File`/`Blob` elements, links to an external time series database |
| Behavior and simulation | `File` elements referencing FMU, URDF, CAD, or other model files, and `Operation` elements that trigger simulation services |
| Services and skills | `Operation`, `Capability` |
| Events | `BasicEventElement` (declares what is published and where) |
| Relations to other twins | `ReferenceElement`, `RelationshipElement`, `ModelReference` |
| Access governance | AAS security concepts, TLS/OAuth 2.0/OIDC, data space contract negotiation |

**Inference:** the AAS standardizes the *what* (identity, data, meaning, interface), while freedom remains in the *how* (update mechanism, storage, simulation engine, scale). This is why two products can both be called AAS-based and still differ widely in "twin" capability.

### Standards and Governance Landscape

| Standard / specification | Maintainer | Role |
| --- | --- | --- |
| IEC 63278-1 | IEC | AAS structure for industrial applications |
| Specification of the Asset Administration Shell, Part 1 (Metamodel) | IDTA | Normative metamodel, constraints, and serializations |
| Specification of the AAS, Part 2 (API) | IDTA | HTTP/REST interfaces: repositories, registries, discovery, serialization |
| Specification of the AAS, Part 3 (Data Specifications) | IDTA | Data specification templates for IEC 61360 content and IEC 61406 identification links |
| Specification of the AAS, Part 4 (Security) | IDTA | Security concepts: authentication, authorization, access rules |
| Specification of the AAS, Part 5 (Package File Format, AASX) | IDTA | Exchange container |
| IDTA Submodel Templates | IDTA | Reusable Submodel definitions (nameplate, technical data, carbon footprint, and others) |
| IEC 61360 / ISO 13584-42 | IEC / ISO | Data element type definitions (property descriptions) |
| IEC 61406 | IEC | Identification link (QR code and URL scheme to reach digital information) |
| ECLASS, IEC Common Data Dictionary | ECLASS e.V. / IEC | Semantic dictionaries |
| IEC 62541 (OPC UA) | IEC / OPC Foundation | Client/server and PubSub communication with information models |
| ISO 23247, ISO/IEC 30173 | ISO / IEC | Digital twin frameworks and terminology |
| DIN SPEC 91345 (RAMI 4.0) | DIN | Reference architecture model for Industry 4.0 |
| VDI/VDE 2193 | VDI/VDE | Language for Industry 4.0 components (message-based interaction) |
| W3C Web of Things Thing Description | W3C | Interface description for devices |
| IEC 62443 | IEC | Industrial cybersecurity |

[Unverified] Part numbering, document identifiers, version numbers (for example V3.0 versus later V3.x releases), and the publication status of further IEC 63278 parts change over time. Confirm in the current IDTA and IEC catalogs.

### AAS Metamodel

#### Core Entities

The **Environment** is the container that holds AAS, Submodel, and ConceptDescription objects when serialized.

- **AssetAdministrationShell:** `id` (globally unique, IRI or IRDI), `idShort` (short local name), `assetInformation`, `submodels` (a list of references, not copies), optional `derivedFrom` (for example, an instance AAS derived from a type AAS), `administration` (version and revision), `displayName`, `description`, `extensions`.
- **AssetInformation:** `assetKind` (`Type`, `Instance`, or `NotApplicable`), `globalAssetId` (identifies the asset itself, independent of any shell), `specificAssetIds` (domain-specific identifiers such as serial number, each optionally restricted to a subject via `externalSubjectId`), `assetType` (for an instance, identifies its type), `defaultThumbnail`.
- **Submodel:** a coherent, independently addressable and versionable set of data and functionality about one aspect of the asset. It has `id`, `idShort`, `kind` (`Template` or `Instance`), `semanticId`, `supplementalSemanticIds`, `administration`, `qualifiers`, and `submodelElements`.
- **ConceptDescription:** an optional local copy of a semantic definition, for example an IEC 61360 data element with preferred name, unit, data type, and definition. Elements reference it through `semanticId`.

Identification and naming:

- `id` is globally unique (for example `https://example.com/ids/aas/robot-arm-0001`). `idShort` is unique only among siblings and is used to address elements in paths.
- `idShort` is restricted to letters, digits, underscore, and hyphen, and must begin with a letter [Unverified: exact pattern is version dependent].
- Elements inside a `SubmodelElementList` have no `idShort` and are addressed by index.

#### SubmodelElement Types

| Element | Purpose | Robotics example |
| --- | --- | --- |
| `Property` | Single typed value (`xs:` datatypes) | `MaxPayload`, `OperatingMode` |
| `MultiLanguageProperty` | Text in several languages | Product designation |
| `Range` | Minimum and maximum | Permitted ambient temperature |
| `Blob` | Inline binary content | Small embedded calibration data |
| `File` | Reference to a file (path or URL) plus content type | Datasheet PDF, URDF, STEP model |
| `ReferenceElement` | Reference to another AAS element or external object | Link to the gripper's AAS |
| `RelationshipElement` | Typed relation between two referenced elements | "mountedOn" relation |
| `AnnotatedRelationshipElement` | Relationship with additional annotations | Relation with measured gap value |
| `SubmodelElementCollection` | Group of elements with unique `idShort`s (a record/struct) | One axis with position and velocity |
| `SubmodelElementList` | Ordered or unordered list of elements of one type | Array of axes |
| `Entity` | Logical part of the asset, `SelfManagedEntity` or `CoManagedEntity` | Component in a bill of materials |
| `Operation` | Invocable function with input, output, and in/out variables | `MoveToPose` skill |
| `Capability` | Implementation-independent description of an ability | "Pick and place" capability |
| `BasicEventElement` | Declaration of a published or subscribed event stream | State-change event with topic and broker reference |

#### References, Semantics, Qualifiers, and Extensions

- A **Reference** is either an `ExternalReference` (points outside the AAS, for example to an ECLASS IRDI) or a `ModelReference` (a chain of keys that navigates the AAS model, for example Submodel → Collection → Property).
- `semanticId` states what an element *means*. `supplementalSemanticIds` add further meanings. Keeping semantics outside the data model is what lets independent parties agree on meaning.
- **Qualifiers** constrain or annotate an element. Template qualifiers (such as a cardinality of "One" or "ZeroToOne") express which elements a Submodel template requires. Value qualifiers carry additional value constraints.
- **Extensions** attach application-specific data without changing the core model, for example a link to a PLC tag.
- **Embedded data specifications** attach IEC 61360 content (names, unit, definition, data type) to a ConceptDescription.

**Note on units:** a `Property` has no unit field. The unit is part of the semantic definition (the referenced IEC 61360 data element). Document the unit in the ConceptDescription and the element description.

#### Metamodel Overview

```mermaid
classDiagram
    class Environment
    class AssetAdministrationShell {
        id
        idShort
        derivedFrom
    }
    class AssetInformation {
        assetKind
        globalAssetId
        specificAssetIds
        assetType
    }
    class Submodel {
        id
        idShort
        kind
        semanticId
    }
    class SubmodelElement {
        idShort
        semanticId
        qualifiers
    }
    class ConceptDescription {
        id
        dataSpecification
    }
    class Property
    class File
    class Operation
    class SubmodelElementCollection
    class SubmodelElementList
    class BasicEventElement
    class Entity
    Environment o-- AssetAdministrationShell
    Environment o-- Submodel
    Environment o-- ConceptDescription
    AssetAdministrationShell *-- AssetInformation
    AssetAdministrationShell ..> Submodel : references
    Submodel *-- SubmodelElement
    SubmodelElement <|-- Property
    SubmodelElement <|-- File
    SubmodelElement <|-- Operation
    SubmodelElement <|-- SubmodelElementCollection
    SubmodelElement <|-- SubmodelElementList
    SubmodelElement <|-- BasicEventElement
    SubmodelElement <|-- Entity
    SubmodelElement ..> ConceptDescription : semanticId
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="Arial, Helvetica, sans-serif">
<title>Asset Administration Shell Structure (svg_diagram)</title>
<rect width="820" height="440" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Asset Administration Shell Structure (svg_diagram)</text>
<rect x="20" y="160" width="150" height="100" rx="8" fill="#e0e0e0" stroke="#555555" />
<text x="95" y="196" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Asset</text>
<text x="95" y="216" text-anchor="middle" font-size="12" fill="#111111">6-axis robot arm</text>
<text x="95" y="234" text-anchor="middle" font-size="12" fill="#111111">serial SN-0001</text>
<rect x="230" y="50" width="400" height="370" rx="10" fill="#e8f0fe" stroke="#1565c0" stroke-width="2" />
<text x="430" y="76" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Asset Administration Shell (id, idShort)</text>
<rect x="250" y="90" width="360" height="46" rx="6" fill="#d2e3fc" stroke="#555555" />
<text x="430" y="110" text-anchor="middle" font-size="12" fill="#111111">AssetInformation</text>
<text x="430" y="126" text-anchor="middle" font-size="11" fill="#111111">assetKind, globalAssetId, specificAssetIds, assetType</text>
<rect x="250" y="150" width="360" height="76" rx="6" fill="#fde7c8" stroke="#555555" />
<text x="430" y="170" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Submodel: DigitalNameplate</text>
<text x="430" y="190" text-anchor="middle" font-size="11" fill="#111111">Property ManufacturerName | Property SerialNumber</text>
<text x="430" y="208" text-anchor="middle" font-size="11" fill="#111111">MultiLanguageProperty ProductDesignation</text>
<rect x="250" y="238" width="360" height="76" rx="6" fill="#fde7c8" stroke="#555555" />
<text x="430" y="258" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Submodel: TechnicalData</text>
<text x="430" y="278" text-anchor="middle" font-size="11" fill="#111111">Property MaxPayload | Property PoseRepeatability</text>
<text x="430" y="296" text-anchor="middle" font-size="11" fill="#111111">File Datasheet | File URDF</text>
<rect x="250" y="326" width="360" height="76" rx="6" fill="#fde7c8" stroke="#555555" />
<text x="430" y="346" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Submodel: OperationalData</text>
<text x="430" y="366" text-anchor="middle" font-size="11" fill="#111111">SubmodelElementList Axes | Property OperatingMode</text>
<text x="430" y="384" text-anchor="middle" font-size="11" fill="#111111">Operation MoveToPose | BasicEventElement StateChanged</text>
<rect x="670" y="170" width="130" height="110" rx="8" fill="#f3e5f5" stroke="#555555" />
<text x="735" y="196" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Semantics</text>
<text x="735" y="216" text-anchor="middle" font-size="11" fill="#111111">ECLASS / IEC CDD</text>
<text x="735" y="234" text-anchor="middle" font-size="11" fill="#111111">IDTA templates</text>
<text x="735" y="252" text-anchor="middle" font-size="11" fill="#111111">ConceptDescription</text>
<line x1="170" y1="210" x2="228" y2="210" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="199" y="200" text-anchor="middle" font-size="10" fill="#111111">described by</text>
<line x1="612" y1="225" x2="668" y2="225" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="640" y="215" text-anchor="middle" font-size="10" fill="#111111">semanticId</text>
</svg>

### Identification and Semantics

#### Identifier Schemes

| Scheme | Example form | Used for |
| --- | --- | --- |
| IRI/URI | `https://example.com/ids/aas/robot-arm-0001` | AAS, Submodel, and asset IDs under an organization's own namespace |
| IRDI (ISO 29002-5) | `0173-1#02-AAO677#002` (ECLASS style) | Dictionary entries (properties, classes) |
| Serial / article numbers | `specificAssetId` entries | Lookup of an AAS from physical identifiers |
| IEC 61406 identification link | URL encoded in a QR/data matrix on the asset | Lets a person or device with a scanner reach the digital information |

Practices:

- Use **persistent, resolvable-by-convention** IDs under a namespace you control. Avoid embedding mutable data (hostnames, locations) in IDs.
- `globalAssetId` identifies the *asset*, so multiple AAS can exist for one asset (manufacturer's AAS, operator's AAS, service provider's AAS). A discovery lookup by `globalAssetId` can return several shells.
- Prefer standardized `semanticId`s (ECLASS, IEC CDD, IDTA templates) wherever a standard definition exists. For vendor-specific concepts, define your own IRIs in a namespace you control and publish ConceptDescriptions for them.

#### Semantic Resolution

An application that encounters an unknown `semanticId` can:

1. Look for an embedded `ConceptDescription` in the same environment.
2. Query a Concept Description repository or a dictionary service (ECLASS, IEC CDD).
3. Fall back to supplementary semantic IDs, then to human-readable `description`.

Treat unknown semantics as "unmapped" rather than guessing, since mismatched units are a common source of integration errors.

### Submodel Templates

IDTA publishes standardized Submodel templates (for each, a semantic ID, required and optional elements, and cardinalities). Examples:

| Template | Content | Relevance to robotics |
| --- | --- | --- |
| Digital Nameplate | Manufacturer, product designation, serial number, year of construction, markings | Asset identification, compliance marks |
| Contact Information | Addresses and contact channels | Service escalation |
| Technical Data | Generic frame with general information, product classification, technical properties | Payload, reach, repeatability, IP rating |
| Handover Documentation | Documents (manuals, certificates) with classification | Commissioning package |
| Time Series Data | Metadata, segments, and records for sampled data | Joint torque trends, vibration history |
| Hierarchical Structures (BoM) | Entities and relationships forming a bill of materials | Robot → axes → drives → motors |
| Carbon Footprint | Product and use-phase footprint values | Sustainability reporting |

Typical IDTA numbering (for example 02006 for Digital Nameplate, 02003 for Technical Data, 02004 for Handover Documentation, 02008 for Time Series, 02011 for Hierarchical Structures, 02023 for Carbon Footprint) [Unverified: confirm current numbers and versions in the IDTA submodel repository].

Practical advice for robotics: start from existing templates for identity, documentation, and technical data. Add **custom Submodels** (with your own IRIs) for application-specific aspects, such as operational data, safety configuration, calibration, tool center point definitions, or skill interfaces. Where possible, contribute or align with community templates rather than inventing parallel ones.

### Deployment Patterns and AAS Types

The AAS literature distinguishes types by how the shell is realized:

| Type | Description | Typical use |
| --- | --- | --- |
| Type 1 (passive, file-based) | Serialized AAS (JSON/XML in AASX) exchanged as a file | Product handover, supplier data exchange, offline tooling |
| Type 2 (reactive, runtime) | AAS served via the HTTP/REST API; responds to requests | Plant-level access to live and static data |
| Type 3 (proactive) | AAS that initiates interactions and negotiates using the Industry 4.0 language (VDI/VDE 2193) | Autonomous coordination, bidding, adaptive production |

[Inference] Most deployments today are Type 1 and Type 2. Type 3 remains an emerging area, and tool support is less mature.

Architectural placement options:

- **Embedded/device-hosted:** a small AAS server on the device (limited resources, usually partial API profile).
- **Edge-hosted:** a gateway aggregates the AAS of several local assets and bridges to field protocols.
- **Cloud/central repository:** manufacturers or operators host many shells and Submodels.
- **Federated:** registries and discovery services at each organization, with cross-company access through data space connectors.

### Serialization and the AASX Package

Serialization formats defined for the metamodel are **JSON**, **XML**, and **RDF**. JSON is the most common in API-driven systems. Schemas are published for JSON and XML, enabling validation. In JSON, property values are strings, and the `valueType` field states the XSD type (`xs:double`, `xs:boolean`, and so on).

**AASX** is a ZIP-based package following the Open Packaging Conventions. It bundles the serialized AAS with supplementary files (documents, images, models). A typical layout (illustrative; consult the package-format part for exact part names and relationship types):

```plaintext
robot_arm_0001.aasx   (ZIP / OPC package)
├── [Content_Types].xml
├── _rels/.rels
├── aasx/
│   ├── aasx-origin
│   ├── _rels/aasx-origin.rels
│   ├── robot_arm_0001/
│   │   ├── robot_arm_0001.aas.json
│   │   └── _rels/robot_arm_0001.aas.json.rels
│   └── files/
│       ├── datasheet.pdf
│       ├── robot.urdf
│       └── robot_arm.step
└── docProps/thumbnail.png
```

`File` elements inside the AAS refer to these supplementary parts by path (for example `/aasx/files/robot.urdf`), so the package is self-contained.

#### Example: AAS of a Six-Axis Robot Arm (JSON)

The IDs and `semanticId`s below are placeholders under `example.com`. In production, use dictionary identifiers (ECLASS IRDIs, IEC CDD) or IDTA template IDs where they exist. The Digital Nameplate `semanticId` and the three IRDIs shown are [Unverified] and must be checked against the current IDTA template and ECLASS release.

```json
{
  "assetAdministrationShells": [
    {
      "modelType": "AssetAdministrationShell",
      "id": "https://example.com/ids/aas/robot-arm-0001",
      "idShort": "RobotArm0001",
      "administration": { "version": "1", "revision": "0" },
      "derivedFrom": {
        "type": "ModelReference",
        "keys": [
          { "type": "AssetAdministrationShell",
            "value": "https://example.com/ids/aas/robot-arm-6ax-type" }
        ]
      },
      "assetInformation": {
        "assetKind": "Instance",
        "globalAssetId": "https://example.com/ids/asset/robot-arm-0001",
        "specificAssetIds": [
          { "name": "serialNumber", "value": "SN-0001" }
        ],
        "assetType": "https://example.com/ids/assettype/robot-arm-6ax"
      },
      "submodels": [
        { "type": "ModelReference",
          "keys": [ { "type": "Submodel",
                      "value": "https://example.com/ids/sm/robot-arm-0001/nameplate" } ] },
        { "type": "ModelReference",
          "keys": [ { "type": "Submodel",
                      "value": "https://example.com/ids/sm/robot-arm-0001/technical-data" } ] },
        { "type": "ModelReference",
          "keys": [ { "type": "Submodel",
                      "value": "https://example.com/ids/sm/robot-arm-0001/operational-data" } ] }
      ]
    }
  ],
  "submodels": [
    {
      "modelType": "Submodel",
      "id": "https://example.com/ids/sm/robot-arm-0001/nameplate",
      "idShort": "DigitalNameplate",
      "kind": "Instance",
      "semanticId": { "type": "ExternalReference",
        "keys": [ { "type": "GlobalReference",
                    "value": "https://admin-shell.io/idta/nameplate/3/0/Nameplate" } ] },
      "submodelElements": [
        { "modelType": "Property", "idShort": "ManufacturerName",
          "valueType": "xs:string", "value": "Example Robotics GmbH",
          "semanticId": { "type": "ExternalReference",
            "keys": [ { "type": "GlobalReference", "value": "0173-1#02-AAO677#002" } ] } },
        { "modelType": "Property", "idShort": "SerialNumber",
          "valueType": "xs:string", "value": "SN-0001",
          "semanticId": { "type": "ExternalReference",
            "keys": [ { "type": "GlobalReference", "value": "0173-1#07-AAU734#001" } ] } },
        { "modelType": "MultiLanguageProperty", "idShort": "ManufacturerProductDesignation",
          "value": [ { "language": "en", "text": "6-axis articulated robot, 6 kg" },
                     { "language": "de", "text": "6-Achs-Knickarmroboter, 6 kg" } ],
          "semanticId": { "type": "ExternalReference",
            "keys": [ { "type": "GlobalReference", "value": "0173-1#02-AAW338#001" } ] } }
      ]
    },
    {
      "modelType": "Submodel",
      "id": "https://example.com/ids/sm/robot-arm-0001/technical-data",
      "idShort": "TechnicalData",
      "kind": "Instance",
      "semanticId": { "type": "ExternalReference",
        "keys": [ { "type": "GlobalReference",
                    "value": "https://example.com/semantics/robot/technical-data/1/0" } ] },
      "submodelElements": [
        { "modelType": "Property", "idShort": "MaxPayload",
          "description": [ { "language": "en", "text": "Maximum payload at the flange, kg" } ],
          "valueType": "xs:double", "value": "6.0",
          "semanticId": { "type": "ExternalReference",
            "keys": [ { "type": "GlobalReference",
                        "value": "https://example.com/semantics/robot/max-payload" } ] } },
        { "modelType": "Property", "idShort": "PoseRepeatability",
          "description": [ { "language": "en", "text": "ISO 9283 pose repeatability, mm" } ],
          "valueType": "xs:double", "value": "0.02",
          "semanticId": { "type": "ExternalReference",
            "keys": [ { "type": "GlobalReference",
                        "value": "https://example.com/semantics/robot/pose-repeatability" } ] } },
        { "modelType": "File", "idShort": "KinematicModelURDF",
          "contentType": "application/xml", "value": "/aasx/files/robot.urdf" }
      ]
    },
    {
      "modelType": "Submodel",
      "id": "https://example.com/ids/sm/robot-arm-0001/operational-data",
      "idShort": "OperationalData",
      "kind": "Instance",
      "semanticId": { "type": "ExternalReference",
        "keys": [ { "type": "GlobalReference",
                    "value": "https://example.com/semantics/robot/operational-data/1/0" } ] },
      "submodelElements": [
        { "modelType": "Property", "idShort": "OperatingMode",
          "valueType": "xs:string", "value": "AUTO",
          "semanticId": { "type": "ExternalReference",
            "keys": [ { "type": "GlobalReference",
                        "value": "https://example.com/semantics/robot/operating-mode" } ] } },
        { "modelType": "SubmodelElementList", "idShort": "Axes",
          "orderRelevant": true,
          "typeValueListElement": "SubmodelElementCollection",
          "value": [
            { "modelType": "SubmodelElementCollection",
              "value": [
                { "modelType": "Property", "idShort": "Position",
                  "valueType": "xs:double", "value": "0.0" },
                { "modelType": "Property", "idShort": "Velocity",
                  "valueType": "xs:double", "value": "0.0" },
                { "modelType": "Property", "idShort": "MotorTemperature",
                  "valueType": "xs:double", "value": "38.5" }
              ] },
            { "modelType": "SubmodelElementCollection",
              "value": [
                { "modelType": "Property", "idShort": "Position",
                  "valueType": "xs:double", "value": "-0.785" },
                { "modelType": "Property", "idShort": "Velocity",
                  "valueType": "xs:double", "value": "0.0" },
                { "modelType": "Property", "idShort": "MotorTemperature",
                  "valueType": "xs:double", "value": "41.2" }
              ] }
          ] }
      ]
    }
  ],
  "conceptDescriptions": []
}
```

Elements in the `Axes` list have no `idShort` and are addressed as `Axes[0]`, `Axes[1]`, and so on. The first axis position is addressed by the `idShortPath` `Axes[0].Position`.

### AAS Programming Interface (REST API)

#### Services

The API part of the specification defines service interfaces. Implementations declare which service profiles they support, so a small device server and a large repository can both be conformant while offering different subsets. Names and profiles vary by specification version.

| Service | Function |
| --- | --- |
| AAS Repository | CRUD for Asset Administration Shells; access to asset information and submodel references |
| Submodel Repository | CRUD for Submodels and SubmodelElements; value-only access; Operation invocation |
| AAS Registry | Directory of AAS descriptors with endpoints (where each shell and its Submodels can be reached) |
| Submodel Registry | Directory of Submodel descriptors with endpoints and semantic IDs |
| Discovery Service | Maps asset identifiers (`globalAssetId`, `specificAssetIds`) to AAS IDs |
| Concept Description Repository | CRUD and lookup of ConceptDescriptions |
| AASX File Server | Upload and download of AASX packages |
| Serialization Interface | Export a set of AAS/Submodels as JSON, XML, or AASX |
| Description Interface | Self-description of supported profiles |

#### Selected Endpoints

| Operation | Endpoint (relative to a service base URL) |
| --- | --- |
| List AAS | `GET /shells` |
| Get one AAS | `GET /shells/{aasIdentifier}` |
| Get a Submodel | `GET /submodels/{submodelIdentifier}` |
| Get a Submodel's elements | `GET /submodels/{submodelIdentifier}/submodel-elements` |
| Get one element | `GET /submodels/{submodelIdentifier}/submodel-elements/{idShortPath}` |
| Get only the value | `GET /submodels/{submodelIdentifier}/submodel-elements/{idShortPath}/$value` |
| Update only the value | `PATCH /submodels/{submodelIdentifier}/submodel-elements/{idShortPath}/$value` |
| Invoke an Operation | `POST /submodels/{submodelIdentifier}/submodel-elements/{idShortPath}/invoke` |
| Invoke asynchronously | `POST .../invoke-async`, then poll operation status/result endpoints |
| Look up AAS by asset ID | `GET /lookup/shells?assetIds={encodedAssetId}` |
| Registry lookup | `GET /shell-descriptors/{aasIdentifier}` |
| Export | `GET /serialization?aasIds=...&submodelIds=...` |

Conventions:

- **Identifier encoding:** `aasIdentifier` and `submodelIdentifier` path parameters are the ID **base64url-encoded** (URL-safe alphabet, padding typically omitted), since IDs contain characters such as `/` and `:`.
- **`assetIds` query value:** each value is a base64url-encoded JSON object such as `{"name":"serialNumber","value":"SN-0001"}`; the pseudo-name `globalAssetId` selects the global ID.
- **Path syntax:** `idShortPath` uses dots for nested collections and brackets for list indices (`Axes[0].Position`). Brackets should be percent-encoded in URLs.
- **Content modifiers:** suffixes such as `$value`, `$metadata`, `$reference`, and `$path` return reduced representations. Query parameters such as `level` (`deep` or `core`) and `extent` (blob content inclusion) shape the response.
- **Paging:** list endpoints accept `limit` and `cursor`, and return a `paging_metadata` object plus a `result` array.
- **Errors:** responses use HTTP status codes plus a structured message body.

#### Discovery and Access Flow

```mermaid
sequenceDiagram
    participant C as Client application
    participant D as Discovery Service
    participant R as AAS Registry
    participant S as Submodel Server
    participant E as Edge Gateway
    C->>D: GET lookup shells with serialNumber SN-0001
    D-->>C: AAS id list
    C->>R: GET shell descriptor for AAS id
    R-->>C: Descriptor with AAS endpoint and Submodel descriptors
    C->>S: GET OperationalData element Axes 0 Position value
    S-->>C: Current value
    E->>S: PATCH value updates from field sources
    C->>S: POST invoke MoveToPose
    S->>E: Forward call to skill implementation
    E-->>S: Result and execution state
    S-->>C: Operation result
```

#### Example: Python Client (Discovery, Registry, Value Read)

```python
import base64
import json
import requests

DISCOVERY = "https://discovery.example.com"
REGISTRY = "https://registry.example.com"
TECH_DATA_SEMANTIC_ID = "https://example.com/semantics/robot/technical-data/1/0"


def b64url(text: str) -> str:
    """Base64url without padding, as used for identifiers in API paths."""
    return base64.urlsafe_b64encode(text.encode("utf-8")).decode("ascii").rstrip("=")


def discover_aas_ids(name: str, value: str) -> list[str]:
    link = json.dumps({"name": name, "value": value}, separators=(",", ":"))
    resp = requests.get(
        f"{DISCOVERY}/lookup/shells",
        params={"assetIds": b64url(link)},
        timeout=5,
    )
    resp.raise_for_status()
    return resp.json().get("result", [])


def get_descriptor(aas_id: str) -> dict:
    resp = requests.get(f"{REGISTRY}/shell-descriptors/{b64url(aas_id)}", timeout=5)
    resp.raise_for_status()
    return resp.json()


def find_submodel_href(descriptor: dict, semantic_id: str) -> str | None:
    for sd in descriptor.get("submodelDescriptors", []):
        keys = sd.get("semanticId", {}).get("keys", [])
        if any(k.get("value") == semantic_id for k in keys):
            return sd["endpoints"][0]["protocolInformation"]["href"]
    return None


if __name__ == "__main__":
    aas_ids = discover_aas_ids("serialNumber", "SN-0001")
    print("AAS ids:", aas_ids)

    descriptor = get_descriptor(aas_ids[0])
    href = find_submodel_href(descriptor, TECH_DATA_SEMANTIC_ID)
    print("Technical data endpoint:", href)

    r = requests.get(f"{href}/submodel-elements/MaxPayload/$value", timeout=5)
    r.raise_for_status()
    print("MaxPayload (kg):", float(r.json()))
```

**Output** (illustrative)



```
AAS ids: ['https://example.com/ids/aas/robot-arm-0001']
Technical data endpoint: https://aas.example.com/submodels/aHR0cHM6Ly9leGFtcGxlLmNvbS9pZHMvc20v...
MaxPayload (kg): 6.0
```

The exact representation of values in the `$value` response (JSON number versus string) can differ between implementations and specification versions. Parse defensively.

#### Example: Operation Invocation (Request Shape)

An `Operation` element declares typed variables. A simplified request to invoke `MoveToPose` synchronously looks like this (field names follow the invocation request structure of the API; verify against the implemented version):

```json
{
  "inputArguments": [
    { "value": { "modelType": "Property", "idShort": "TargetX",
                 "valueType": "xs:double", "value": "0.40" } },
    { "value": { "modelType": "Property", "idShort": "TargetY",
                 "valueType": "xs:double", "value": "0.10" } },
    { "value": { "modelType": "Property", "idShort": "TargetZ",
                 "valueType": "xs:double", "value": "0.25" } }
  ],
  "inoutputArguments": [],
  "clientTimeoutDuration": "PT10S"
}
```

For anything longer than a short call, prefer the **asynchronous** variant. Long-running robot motions should return a handle and be polled or observed through events.

#### Example: Building and Serializing an AAS with a Python SDK

Open-source SDKs implement the metamodel. The following uses the Eclipse BaSyx Python SDK (`basyx-python-sdk`) in an illustrative form. Class and parameter names are version dependent, so check the SDK release matching your target specification version.

```python
from basyx.aas import model
from basyx.aas.adapter.json import write_aas_json_file

AAS_ID = "https://example.com/ids/aas/robot-arm-0001"
SM_ID = "https://example.com/ids/sm/robot-arm-0001/technical-data"

payload = model.Property(
    id_short="MaxPayload",
    value_type=model.datatypes.Double,
    value=6.0,
    semantic_id=model.ExternalReference(
        (model.Key(model.KeyTypes.GLOBAL_REFERENCE,
                   "https://example.com/semantics/robot/max-payload"),)
    ),
)

submodel = model.Submodel(id_=SM_ID, id_short="TechnicalData",
                          submodel_element=(payload,))

aas = model.AssetAdministrationShell(
    id_=AAS_ID,
    id_short="RobotArm0001",
    asset_information=model.AssetInformation(
        asset_kind=model.AssetKind.INSTANCE,
        global_asset_id="https://example.com/ids/asset/robot-arm-0001",
    ),
    submodel={model.ModelReference.from_referable(submodel)},
)

store = model.DictObjectStore()
store.add(aas)
store.add(submodel)

with open("robot_arm_0001.json", "w", encoding="utf-8") as f:
    write_aas_json_file(f, store)
```

### Integration with Industrial Systems

#### Separating Control Plane, Data Plane, and Description Plane

An AAS does not replace the field-level communication of a robot cell. It sits above it and adds identity, meaning, and discoverability.

| Plane | Purpose | Typical technology | Rate class |
| --- | --- | --- | --- |
| Control | Closed-loop motion and safety | Real-time Ethernet/TSN, fieldbus, safety protocols | 0.1 to 10 ms cycles |
| Data (streaming) | Telemetry and events for analytics, twins | OPC UA PubSub, MQTT, Kafka, ROS 2 topics | 1 Hz to 1 kHz |
| Description / service | Identity, semantics, configuration, documentation, skills | AAS REST API, AASX | Request-driven, 0.01 to 10 Hz |

Placement guidance by update rate:

```mermaid
flowchart TD
    A[New data item for the twin] --> B{Needed for closed-loop control or safety}
    B -- Yes --> C[Keep on real-time control network and expose only a description in the AAS]
    B -- No --> D{Rate above 10 Hz or large volume}
    D -- Yes --> E[Stream via MQTT or OPC UA PubSub into a time series store]
    E --> F[Reference the stream endpoint and schema from the AAS]
    D -- No --> G{Changes only on events}
    G -- Yes --> H[Declare a BasicEventElement and publish events over messaging]
    G -- No --> I[Expose as Property and update via value PATCH or data source binding]
```

#### OPC UA Integration

*Refresher:* OPC UA (IEC 62541) is a platform-independent standard offering client/server sessions and publish/subscribe communication with a rich address-space information model.

Common ways to combine OPC UA and AAS:

1. **AAS server as OPC UA client (data source binding):** the AAS implementation maps selected Properties to OPC UA nodes (NodeId and namespace) and reads or subscribes to them, optionally caching values.
2. **OPC UA server exposing the AAS:** an OPC UA companion specification maps the AAS metamodel into the OPC UA address space [Unverified: companion specification numbering and maturity], so OPC UA clients browse AAS content natively.
3. **Asset interface description Submodel:** a Submodel describes how to reach the asset's native interfaces (OPC UA endpoints and nodes, MQTT topics, Modbus registers, HTTP endpoints) using vocabulary derived from W3C Web of Things Thing Descriptions. A generic gateway reads this description and configures the connectors. [Unverified: template identifiers and versions].
4. **Method mapping:** `Operation` elements map to OPC UA methods so a skill can be called through either interface.

Typical element-level mapping:

| OPC UA concept | AAS concept |
| --- | --- |
| Variable node | `Property` (value type mapped to `xs:` type) |
| Object node with children | `SubmodelElementCollection` |
| Array variable | `SubmodelElementList` |
| Method | `Operation` |
| Event / alarm | `BasicEventElement` |
| Engineering unit (EUInformation) | Unit in the IEC 61360 data specification of the ConceptDescription |
| NodeId | Extension or interface-description metadata (never the primary identity) |

#### MQTT and Event Patterns

A `BasicEventElement` declares the event stream a twin publishes or observes: the observed element (`observed`), the direction, the state (on/off), the message topic, a reference to the broker description, and optional minimum and maximum publication intervals. It is a *description* of the event path. Payload formats are agreed through semantics (for example, a documented JSON schema referenced by `semanticId`).

Recommended topic design: include organization, site, cell, and asset in a stable hierarchy (for example `site1/cell3/robot-arm-0001/state`), and keep the topic in the AAS rather than hard-coded in consumers.

#### Example: ROS 2 Bridge Updating AAS Values

The bridge subscribes to `/joint_states` and periodically writes selected values to the AAS Submodel using value-only `PATCH` requests. The write rate is intentionally low (1 Hz), and the latest sample wins. High-rate joint data belongs in a streaming path.

```python
import base64
import json
import threading
import time
import urllib.parse

import requests
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import JointState

SERVER = "https://aas.example.com"
SM_ID = "https://example.com/ids/sm/robot-arm-0001/operational-data"
JOINT_TO_INDEX = {"joint_1": 0, "joint_2": 1}   # ROS joint name -> index in Axes list
UPDATE_PERIOD_S = 1.0


def b64url(text: str) -> str:
    return base64.urlsafe_b64encode(text.encode("utf-8")).decode("ascii").rstrip("=")


def patch_value(session: requests.Session, id_short_path: str, value: float) -> None:
    path = urllib.parse.quote(id_short_path, safe="")      # encodes [ and ]
    url = f"{SERVER}/submodels/{b64url(SM_ID)}/submodel-elements/{path}/$value"
    resp = session.patch(url, data=json.dumps(value),
                         headers={"Content-Type": "application/json"}, timeout=2)
    resp.raise_for_status()


class AasBridge(Node):
    def __init__(self) -> None:
        super().__init__("aas_bridge")
        self._lock = threading.Lock()
        self._latest: JointState | None = None
        self.create_subscription(JointState, "/joint_states", self._on_joint_state, 10)
        threading.Thread(target=self._publisher_loop, daemon=True).start()

    def _on_joint_state(self, msg: JointState) -> None:
        with self._lock:
            self._latest = msg                              # latest sample wins

    def _publisher_loop(self) -> None:
        with requests.Session() as session:
            while rclpy.ok():
                time.sleep(UPDATE_PERIOD_S)
                with self._lock:
                    msg, self._latest = self._latest, None
                if msg is None:
                    continue
                for name, pos, vel in zip(msg.name, msg.position, msg.velocity):
                    idx = JOINT_TO_INDEX.get(name)
                    if idx is None:
                        continue
                    try:
                        patch_value(session, f"Axes[{idx}].Position", pos)
                        patch_value(session, f"Axes[{idx}].Velocity", vel)
                    except requests.RequestException as exc:
                        self.get_logger().warning(f"AAS update failed: {exc}")


def main() -> None:
    rclpy.init()
    node = AasBridge()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

Hardening items for production: batch several values in one request where the server supports it, add retry with backoff, authenticate (OAuth 2.0 bearer token), use TLS, and handle joint order changes by name rather than index.

### Digital Twin Architecture for Robotic Systems

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 480" width="840" height="480" font-family="Arial, Helvetica, sans-serif">
<title>Robotic Cell Digital Twin Architecture (svg_diagram)</title>
<rect width="840" height="480" fill="#ffffff" />
<text x="420" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Robotic Cell Digital Twin Architecture (svg_diagram)</text>
<rect x="30" y="50" width="780" height="62" rx="6" fill="#e8f0fe" stroke="#555555" />
<text x="420" y="74" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Consumers</text>
<text x="420" y="94" text-anchor="middle" font-size="12" fill="#111111">MES / ERP | dashboards | maintenance tools | partner companies via data space</text>
<rect x="30" y="124" width="780" height="62" rx="6" fill="#d2e3fc" stroke="#555555" />
<text x="420" y="148" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Twin services</text>
<text x="420" y="168" text-anchor="middle" font-size="12" fill="#111111">simulation (FMU, URDF) | analytics and prediction | scheduling | skill orchestration</text>
<rect x="30" y="198" width="380" height="92" rx="6" fill="#fde7c8" stroke="#555555" />
<text x="220" y="222" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">AAS infrastructure</text>
<text x="220" y="244" text-anchor="middle" font-size="12" fill="#111111">AAS and Submodel repositories</text>
<text x="220" y="262" text-anchor="middle" font-size="12" fill="#111111">Registry | Discovery | Concept descriptions</text>
<text x="220" y="280" text-anchor="middle" font-size="12" fill="#111111">Identity provider and access policies</text>
<rect x="430" y="198" width="380" height="92" rx="6" fill="#f3e5f5" stroke="#555555" />
<text x="620" y="222" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Data plane</text>
<text x="620" y="244" text-anchor="middle" font-size="12" fill="#111111">MQTT broker | OPC UA PubSub</text>
<text x="620" y="262" text-anchor="middle" font-size="12" fill="#111111">Time series store | object storage</text>
<text x="620" y="280" text-anchor="middle" font-size="12" fill="#111111">Event streams</text>
<rect x="30" y="302" width="780" height="70" rx="6" fill="#f9cf9a" stroke="#555555" />
<text x="420" y="326" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Edge gateway</text>
<text x="420" y="348" text-anchor="middle" font-size="12" fill="#111111">OPC UA client | ROS 2 bridge | fieldbus connectors | interface-description driven mapping | local AAS cache</text>
<rect x="30" y="384" width="780" height="76" rx="6" fill="#e0e0e0" stroke="#555555" />
<text x="420" y="408" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Physical robotic cell</text>
<text x="420" y="430" text-anchor="middle" font-size="12" fill="#111111">robot controller | PLC | drives | sensors | vision | safety devices (real-time control network separate)</text>
<line x1="420" y1="384" x2="420" y2="374" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="220" y1="302" x2="220" y2="292" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="620" y1="302" x2="620" y2="292" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="220" y1="198" x2="220" y2="188" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="620" y1="198" x2="620" y2="188" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="420" y1="124" x2="420" y2="114" stroke="#333333" stroke-width="1.5" marker-end="url(#arr2)" />
</svg>

#### Synchronization Quality

Twin usefulness depends on how stale its state is. Let $u(t)$ be the generation time of the newest sample the twin has received at time $t$. The **age of information** is:

$$A(t) = t - u(t)$$

For periodic updates with period $T_u$ and end-to-end delay bounded by $d_{\max}$, the worst-case age (just before the next update arrives) is:

$$A_{\max} = T_u + d_{\max}$$

and the mean age is approximately $\tfrac{T_u}{2} + \bar{d}$.

To avoid aliasing when sampling a signal with highest relevant frequency $f_{\max}$:

$$f_u \ge 2 f_{\max}$$

In practice, a factor of 5 to 10 is used for faithful reconstruction.

When the twin must estimate state between updates, first-order extrapolation $\hat{x}(t) = x(t_k) + v(t_k)\,(t - t_k)$ has an error bounded by the acceleration limit $a_{\max}$:

$$|x(t) - \hat{x}(t)| \le \tfrac{1}{2}\, a_{\max}\,(t - t_k)^2$$

**Example**

A robot axis has $a_{\max} = 20\ \text{rad/s}^2$, and the twin receives samples every $T_u = 100\ \text{ms}$ with a delay of $d = 20\ \text{ms}$. At the worst moment, $t - t_k = 0.12\ \text{s}$, so the extrapolation error bound is $\tfrac{1}{2} \times 20 \times 0.12^2 = 0.144\ \text{rad}$ (about 8.3°). This is acceptable for a dashboard, but far too coarse for collision avoidance, which therefore needs a higher update rate, a closer model, or an on-controller safety function rather than a remote twin.

Bandwidth estimate for streamed telemetry:

$$B = N_{\text{var}} \cdot S \cdot f_u$$

With 6 axes × 3 values per axis = 18 variables, a compact binary payload of $S = 8$ bytes per value, and $f_u = 100\ \text{Hz}$, $B = 18 \times 8 \times 100 = 14{,}400\ \text{B/s}$ of raw payload (about 115 kbit/s). The same data as individual JSON REST calls would carry hundreds of bytes of header per call, so use streaming for this rate.

#### Behavioral Models in the Twin

Attach or reference models through `File` elements and services:

- **Kinematic/geometric:** URDF/SDF for ROS-based tools, STEP/CAD for engineering.
- **Co-simulation:** Functional Mock-up Units (FMI standard) for dynamics, thermal, or wear models.
- **Data-driven:** serialized ML models with a model card (inputs, units, training data scope, validity range) as a Submodel.

Executing a model is a service, not part of the AAS data. An `Operation` such as `PredictRemainingUsefulLife` can expose the service, while the model implementation runs elsewhere.

### Capabilities, Skills, and Services

A common approach to make production assets flexibly orchestrated separates:

- **Capability:** what an asset can do, independent of implementation (for example "pick and place", "screw fastening"). Modeled as `Capability` elements with semantic IDs.
- **Skill:** an executable, parameterized implementation of a capability with a defined interface and state machine. Modeled as `Operation` elements (or an OPC UA method behind them).
- **Service:** a skill embedded in a business context (scheduling, cost, availability).

[Inference] Skills usually need a defined execution-state model (for example idle, starting, executing, completing, aborting, error), similar to machine state models such as PackML. Without it, an orchestrator cannot reason about preconditions or cancellations. The state is typically exposed as a Property and updated on transitions, with events published for subscribers.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting : invoke skill
    Starting --> Executing : preconditions met
    Starting --> Error : precondition failed
    Executing --> Completing : goal reached
    Executing --> Aborting : abort requested
    Executing --> Error : fault
    Completing --> Idle : result delivered
    Aborting --> Idle : stopped
    Error --> Idle : reset
```

Orchestration pattern: a planner queries the registry for assets whose AAS declares the needed capability, checks the skill's input/output semantics, invokes the `Operation`, subscribes to the state events, and records the outcome in the instance's history Submodel.

### Security and Data Sovereignty

Threats include unauthorized reading of proprietary data, manipulation of values or configuration, forged twin state that misleads decisions, and abuse of invocation endpoints (physical risk). A single exposed `Operation` can move a robot, so treat invocation as a safety-relevant function.

| Concern | Measures |
| --- | --- |
| Transport | TLS everywhere; mutual TLS between services where feasible |
| Authentication | OAuth 2.0 / OpenID Connect with JWT bearer tokens; machine identities for gateways |
| Authorization | Fine-grained, attribute-based rules per AAS, Submodel, element, and operation (the AAS security part describes such access rules) |
| Least privilege | Separate roles: reader (nameplate), operator (operational data), maintenance (diagnostic operations), integrator (configuration write) |
| Data sovereignty | Share only chosen Submodels with external parties; negotiate usage terms through a data space connector rather than exposing the server openly |
| Integrity and provenance | Signed AASX packages or signed Submodel payloads; versioned `administration` data; audit logs |
| Safety separation | Never route safety functions or hard real-time control through AAS operations. Keep an independent safety layer and interlocks |
| Network | Segment IT/OT (IEC 62443 zones and conduits); expose the AAS through a reverse proxy or API gateway with rate limiting |
| Supply chain | Validate incoming AASX/JSON against schemas, limit file sizes, scan embedded files, avoid executing embedded content |

Example permission design (conceptual, not a specific schema):

| Role | Nameplate | Technical data | Operational data | Operations | Configuration |
| --- | --- | --- | --- | --- | --- |
| External supplier | Read | Read | None | None | None |
| Operator | Read | Read | Read | Invoke operational skills | None |
| Maintenance | Read | Read | Read | Invoke diagnostic skills | Read |
| Integrator | Read | Read | Read/Write | Invoke all | Read/Write |

Details of the standardized security metamodel and recommended profiles vary by specification version, so consult the current security part.

### Lifecycle and Versioning

#### Type and Instance Twins

- A manufacturer publishes a **type AAS** (`assetKind` = `Type`) with datasheet-level information and documentation.
- At production, an **instance AAS** (`assetKind` = `Instance`) is created per serial number. It points to its type through `assetType` or `derivedFrom`, and adds as-built data (serial number, test results, calibration, firmware versions).
- The operator extends or complements the instance with operational data, maintenance history, and location. In some arrangements the operator maintains a separate AAS referencing the same `globalAssetId`.
- At end of life, the AAS supports recycling and reuse information. Digital product passport initiatives in the EU use AAS-based approaches in several pilots [Unverified: legal requirements and technical specifications continue to evolve].

#### Versioning and Compatibility

- Use `administration.version` and `administration.revision` for Submodel instances, and keep `semanticId`s versioned (the version is commonly part of the IRI).
- Treat a change that removes or renames elements as a **new major version** of the Submodel template; additive changes can be minor revisions.
- Consumers should tolerate unknown optional elements and verify the `semanticId` of the Submodel before interpreting content.
- Keep old versions of long-lived instance data (for example, the as-delivered configuration) available for traceability.

### Tooling and Ecosystem

| Tool / project | Purpose |
| --- | --- |
| Eclipse BaSyx (Java, Python, other components) | Open-source AAS servers, registries, SDKs, and UI components |
| FA³ST Service | Open-source AAS service with data source bindings (OPC UA, MQTT, HTTP) |
| AASX Package Explorer | Desktop editor for creating, viewing, and validating AASX packages |
| `aas-core` code generators (Python, C#, TypeScript, Java, C++) | Generated metamodel classes with (de)serialization and verification |
| Eclipse Dataspace Components / Tractus-X | Connector and registry components for data space exchange |
| Eclipse Ditto | General-purpose digital twin ("thing") framework; not AAS-native, but often bridged |
| Simulation platforms (Gazebo, Isaac Sim, other physics engines) | Behavioral/visual twin of robots and cells |

[Unverified] Project maintenance status, supported specification versions, and feature coverage change frequently. Confirm in each repository's documentation.

#### Comparison with Other Digital Twin Description Approaches

| Approach | Strength | Limitation for industrial interoperability |
| --- | --- | --- |
| AAS | Industry standard (IEC), semantics tied to dictionaries, templates, file and API forms, type/instance lifecycle | Not a complete runtime; semantic coverage depends on available templates |
| DTDL (Azure Digital Twins) | Strong graph modeling in a managed cloud service | Platform-specific; limited industrial semantic libraries |
| W3C Thing Description | Lightweight interface description for devices and protocols | Describes interaction affordances, not product data and lifecycle |
| OPC UA information models | Rich runtime modeling and companion specifications | Tied to an OPC UA server; no standardized cross-company lifecycle package |
| Eclipse Ditto things | Scalable twin state management and eventing | Needs a semantic layer added by convention |

These approaches are complementary: for example, AAS for identity and semantics, a Thing Description based Submodel for interface wiring, OPC UA or MQTT for runtime data, and a twin platform for state management.

### Testing and Validation

#### Layers of Validation

1. **Schema validation:** serialized JSON/XML validates against the published schemas.
2. **Metamodel constraint validation:** the metamodel defines constraints (for example uniqueness of `idShort` among siblings, list element type consistency, value type conformity). Libraries generated by `aas-core` implement these checks.
3. **Template conformance:** a Submodel instance matches the cardinalities and semantic IDs of its template.
4. **API conformance:** the server behaves correctly for supported service profiles (a conformance test tool from the community or IDTA may be available [Unverified]).
5. **End-to-end data quality:** units, value ranges, update age, and consistency with the real asset.

#### Example: Verifying an AAS File with `aas-core3.0`

```python
import json

import aas_core3.jsonization as aas_jsonization
import aas_core3.verification as aas_verification

with open("robot_arm_0001.json", "r", encoding="utf-8") as f:
    jsonable = json.load(f)

environment = aas_jsonization.environment_from_jsonable(jsonable)

errors = list(aas_verification.verify(environment))
if errors:
    for error in errors:
        print(f"{error.path}: {error.cause}")
else:
    print("No metamodel constraint violations found.")
```

Module and function names are those of the generated `aas-core3.0` Python package at the time of writing and may differ by release.

#### Runtime Monitoring

| Signal | Why it matters |
| --- | --- |
| Update age per critical Property | Detects stale or disconnected data sources |
| API latency and error rate | Capacity and integration problems |
| Registry/descriptor consistency | Endpoints that moved or disappeared |
| Unauthorized access attempts | Security posture |
| Twin versus asset deviation (compare twin prediction with measured values) | Model drift and calibration needs |

### Pitfalls and Best Practices

**Key Points**

- **Do not model everything.** Start from the use cases (handover documentation, maintenance, orchestration), and define the minimum Submodels needed. A huge shell nobody keeps current is worse than a small accurate one.
- **Reuse semantics.** Prefer standardized templates and dictionary IDs. Custom semantics should be documented with ConceptDescriptions and a stable namespace.
- **Keep units and data types explicit.** Document units in the data specification, use appropriate `xs:` types, and avoid encoding units in values or `idShort`s.
- **Separate planes.** Use the AAS for description, configuration, and low-rate state; use streaming and real-time networks for high-rate data and control.
- **Protect operations.** Authenticate, authorize, rate-limit, and log every `Operation` invocation. Never expose robot motion commands without safety interlocks that are independent of the AAS.
- **Design for change.** Version Submodels, avoid breaking changes, and make consumers tolerant of optional elements.
- **Avoid embedding mutable physical addresses in identity.** Use registries for endpoints, and keep IDs persistent.
- **Beware of copy drift.** Do not duplicate the same value in several Submodels; use references or a single authoritative element.
- **Test with realistic scale.** Many shells with many elements stress paging, registry lookup, and caching, so measure early.
- **Plan ownership.** Decide who is authoritative for each Submodel (manufacturer, integrator, operator) and how updates propagate.
- **Check implementation behavior.** Server implementations may support only some API profiles, payload sizes, or query modifiers. Behavior varies by product and version.

### Conclusion

The Asset Administration Shell provides a standardized way to identify an industrial asset, structure its information into semantically defined Submodels, exchange it as files (AASX) or serve it at runtime through a REST API with registries and discovery. A digital twin extends that foundation with live synchronization, behavioral models, and services. In robotics and automation, the practical architecture keeps hard real-time control on dedicated networks, streams high-rate data through messaging or OPC UA, and uses the AAS to describe, discover, and govern access to both the asset's static knowledge and its operational interfaces. Success depends on reusing standardized semantics, choosing the right data path for each rate class, securing every operation, and validating both the models and the data quality in operation.

**Related Topics**

- IEC 63278 series and IDTA specification versions and conformance
- IDTA Submodel template catalog and contribution process
- ECLASS and IEC Common Data Dictionary for semantic modeling
- OPC UA companion specifications and AAS mapping to OPC UA
- Asset interface description based on W3C Web of Things
- Capability-Skill-Service modeling and skill-based orchestration
- Data spaces, Eclipse Dataspace Components, and Catena-X/Manufacturing-X concepts
- Digital product passport data models
- Co-simulation with FMI and robot simulation platforms
- Time series storage and edge-to-cloud telemetry pipelines
- OAuth 2.0 / OIDC, attribute-based access control, and IEC 62443 for twin infrastructure
- Machine learning model lifecycle management for predictive twins

**Next Steps**

1. Model one asset (for example a robot arm) with Digital Nameplate, Technical Data, and a custom Operational Data Submodel, then export it as AASX.
2. Validate the file with `aas-core` verification and open it in an AASX editor.
3. Deploy an open-source AAS server with registry and discovery, and register the shell.
4. Build an edge bridge (ROS 2 or OPC UA) that updates low-rate Properties and publishes high-rate telemetry to MQTT, then reference the stream from the AAS.
5. Add an asynchronous `Operation` with a defined state machine, secure it with OAuth 2.0 scopes, and test failure and abort paths.
6. Measure age of information and API latency under load, and decide which data belongs in the AAS versus the streaming path.
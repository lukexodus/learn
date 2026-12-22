## Asset Administration Shell


### Overview

The **Asset Administration Shell (AAS)** is the standardised digital representation of an asset for Industry 4.0 and industrial digital twin scenarios. An **asset** is anything of value to an organisation: a robot, a gripper, a PLC, a production cell, a workpiece, a software component, or a process. The AAS wraps an asset in a uniform, technology-neutral data and service envelope, so that organisations, tools, and machines can find, identify, and interpret information about it without custom integration for each vendor.

The AAS addresses four recurring integration problems:

- **Identification:** Which asset is this, and which digital twin belongs to it?
- **Semantics:** What does each data point mean, in a form a machine can resolve?
- **Structure:** How is information about the asset organised and grouped?
- **Access and exchange:** How is the information retrieved, updated, shared across company boundaries, and secured?

In a Systems Architecture & Design context for robotics and automation, the AAS serves as a **lifecycle and cross-company information layer**. It carries nameplate data, technical data, documentation, software and firmware identity, bills of material, operational and maintenance data, capabilities, and interface descriptions. It complements runtime protocols such as OPC UA (IEC 62541, a platform-independent industrial communication standard with an information-modelling framework) and MQTT, which carry live process data.

### Origins, Governance, and Specification Landscape

The AAS concept originates from the Plattform Industrie 4.0 and the RAMI 4.0 reference architecture. The Industrial Digital Twin Association (IDTA) now maintains the specification series, and the IEC standardises the structure as IEC 63278-1.

IDTA published version 3.0 of the specification in four parts, covering the metamodel, application programming interfaces, the IEC 61360 data specification, and the AASX package file format, with security and further data specifications still in progress at that time. IDTA published version 3.0 as the foundation for a standardised industrial digital twin, with an official API as an important innovation. Version 3.1 was finalised in May 2025. Part 1 version 3.2.0 belongs to release 26-01 of the AAS specifications. It adds creation and update dates to AdministrationInformation, adds a Batch value to AssetKind to support Digital Product Passports, and adds an annex on mapping the metamodel for a digital product passport based on EN 18223. [Unverified: newer versions may have been released. Check the IDTA content hub for the current release.] [Industry-ready standardised Digital Twin: Milestone for future Data Rooms +2](https://industrialdigitaltwin.org/en/?p=5625)

| Document | IDTA number | Content |
| --- | --- | --- |
| Part 1: Metamodel | IDTA-01001 | Normative information model, JSON, XML, and RDF schemas |
| Part 2: Application Programming Interfaces | IDTA-01002 | Interfaces and HTTP/REST APIs for AAS, Submodels, Registries, Repositories, Discovery |
| Part 3a: Data Specification IEC 61360 | IDTA-01003-a | Templates for property and concept definitions (ConceptDescription content) |
| Part 3b: Data Specification IEC 61406 | IDTA-01003-b | Identification link data specification (integrated into the Part 1 schema in recent versions) |
| Part 4: Security | IDTA-01004 | Access-control metamodel and security concepts |
| Part 5: Package File Format (AASX) | IDTA-01005 | Exchange file format based on Open Packaging Conventions |
| Submodel Templates | IDTA-02xxx series | Standardised, semantically defined submodel content |

**Key Points**

- The AAS is defined by a technology-neutral metamodel (Part 1). Serialisations, APIs, and mappings (JSON, XML, RDF, HTTP/REST, AASX, OPC UA mapping) are separate layers.
- Submodel Templates, not the metamodel, carry domain content. Interoperability depends on adopting the same templates and semantic identifiers.

### Core Concepts

| Concept | Description |
| --- | --- |
| **Asset** | The real or logical object the AAS represents |
| **Asset Administration Shell** | Entity that identifies the asset, holds asset information, and references its submodels |
| **Submodel** | A coherent, semantically defined set of information about one aspect of the asset (for example, nameplate or technical data) |
| **Submodel Element** | A data or functional item inside a submodel (property, file, operation, and others) |
| **semanticId** | A reference that defines what an element or submodel means, pointing to an external dictionary or a ConceptDescription |
| **ConceptDescription** | An optional, in-model definition of a concept, typically following IEC 61360 |
| **Identifier** | Globally unique ID of an AAS, submodel, or asset, for example an IRI or IRDI |
| **Type and Instance** | An AAS can represent a *type* (a product model) or an *instance* (a specific serial-numbered unit) |

An AAS does not store all asset data itself. It **references** submodels, which may live in the same server, a separate repository, or another organisation's infrastructure. This reference-based composition allows each stakeholder in the lifecycle (manufacturer, integrator, operator, service provider) to contribute and own its submodels.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="470" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Asset Administration Shell Structure (svg_diagram)</text>
<rect x="20" y="170" width="130" height="110" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="85" y="205" text-anchor="middle" fill="#111111" font-weight="bold">Asset</text>
<text x="85" y="225" text-anchor="middle" fill="#111111">robot, cell,</text>
<text x="85" y="241" text-anchor="middle" fill="#111111">product, software,</text>
<text x="85" y="257" text-anchor="middle" fill="#111111">process</text>
<rect x="185" y="55" width="220" height="350" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="295" y="80" text-anchor="middle" fill="#111111" font-weight="bold">Asset Administration Shell</text>
<rect x="200" y="95" width="190" height="55" rx="5" fill="#ffffff" stroke="#1d4ed8" />
<text x="295" y="118" text-anchor="middle" fill="#111111">id, idShort</text>
<text x="295" y="136" text-anchor="middle" fill="#111111">administration (version)</text>
<rect x="200" y="160" width="190" height="75" rx="5" fill="#ffffff" stroke="#1d4ed8" />
<text x="295" y="182" text-anchor="middle" fill="#111111" font-weight="bold">AssetInformation</text>
<text x="295" y="200" text-anchor="middle" fill="#111111">assetKind, globalAssetId,</text>
<text x="295" y="216" text-anchor="middle" fill="#111111">specificAssetIds, assetType</text>
<rect x="200" y="245" width="190" height="45" rx="5" fill="#ffffff" stroke="#1d4ed8" />
<text x="295" y="272" text-anchor="middle" fill="#111111">derivedFrom (type AAS)</text>
<rect x="200" y="300" width="190" height="90" rx="5" fill="#ffffff" stroke="#1d4ed8" />
<text x="295" y="325" text-anchor="middle" fill="#111111" font-weight="bold">submodels</text>
<text x="295" y="345" text-anchor="middle" fill="#111111">list of references to</text>
<text x="295" y="361" text-anchor="middle" fill="#111111">Submodels (local or remote)</text>
<line x1="150" y1="225" x2="200" y2="198" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="440" y="55" width="160" height="95" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="520" y="78" text-anchor="middle" fill="#111111" font-weight="bold">Submodel</text>
<text x="520" y="95" text-anchor="middle" fill="#111111">Digital Nameplate</text>
<text x="520" y="115" text-anchor="middle" fill="#111111">MultiLanguageProperty,</text>
<text x="520" y="131" text-anchor="middle" fill="#111111">Property, File</text>
<rect x="440" y="170" width="160" height="95" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="520" y="193" text-anchor="middle" fill="#111111" font-weight="bold">Submodel</text>
<text x="520" y="210" text-anchor="middle" fill="#111111">Technical Data</text>
<text x="520" y="230" text-anchor="middle" fill="#111111">SubmodelElementCollection,</text>
<text x="520" y="246" text-anchor="middle" fill="#111111">Property, Range</text>
<rect x="440" y="280" width="160" height="95" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="520" y="303" text-anchor="middle" fill="#111111" font-weight="bold">Submodel</text>
<text x="520" y="320" text-anchor="middle" fill="#111111">Operational Data</text>
<text x="520" y="340" text-anchor="middle" fill="#111111">Property, Operation,</text>
<text x="520" y="356" text-anchor="middle" fill="#111111">BasicEventElement</text>
<line x1="390" y1="345" x2="440" y2="102" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="390" y1="345" x2="440" y2="217" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="390" y1="345" x2="440" y2="327" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="650" y="55" width="95" height="320" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="697" y="85" text-anchor="middle" fill="#111111" font-weight="bold">Semantics</text>
<text x="697" y="115" text-anchor="middle" fill="#111111">Concept-</text>
<text x="697" y="131" text-anchor="middle" fill="#111111">Descriptions</text>
<text x="697" y="165" text-anchor="middle" fill="#111111">ECLASS</text>
<text x="697" y="185" text-anchor="middle" fill="#111111">IEC CDD</text>
<text x="697" y="205" text-anchor="middle" fill="#111111">IEC 61360</text>
<text x="697" y="225" text-anchor="middle" fill="#111111">company</text>
<text x="697" y="241" text-anchor="middle" fill="#111111">dictionaries</text>
<line x1="600" y1="102" x2="650" y2="102" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="217" x2="650" y2="217" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="327" x2="650" y2="327" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<text x="625" y="96" text-anchor="middle" font-size="10" fill="#111111">semanticId</text>
<text x="625" y="211" text-anchor="middle" font-size="10" fill="#111111">semanticId</text>
<text x="625" y="321" text-anchor="middle" font-size="10" fill="#111111">semanticId</text>
<text x="380" y="440" text-anchor="middle" fill="#374151">The AAS references Submodels. Submodels may be hosted by different parties. semanticId resolves meaning.</text>
</svg>

### Metamodel in Detail

#### Class Overview

```mermaid
classDiagram
    class AssetAdministrationShell {
        +id
        +idShort
        +administration
        +derivedFrom
        +submodels
    }
    class AssetInformation {
        +assetKind
        +globalAssetId
        +specificAssetIds
        +assetType
        +defaultThumbnail
    }
    class Submodel {
        +id
        +idShort
        +kind
        +semanticId
        +administration
        +qualifiers
        +submodelElements
    }
    class SubmodelElement {
        +idShort
        +semanticId
        +qualifiers
    }
    class Property
    class MultiLanguageProperty
    class Range
    class File
    class Blob
    class ReferenceElement
    class SubmodelElementCollection
    class SubmodelElementList
    class Entity
    class RelationshipElement
    class Operation
    class Capability
    class BasicEventElement
    class ConceptDescription {
        +id
        +embeddedDataSpecifications
    }
    AssetAdministrationShell --> AssetInformation
    AssetAdministrationShell --> Submodel : references
    Submodel *-- SubmodelElement
    SubmodelElement <|-- Property
    SubmodelElement <|-- MultiLanguageProperty
    SubmodelElement <|-- Range
    SubmodelElement <|-- File
    SubmodelElement <|-- Blob
    SubmodelElement <|-- ReferenceElement
    SubmodelElement <|-- SubmodelElementCollection
    SubmodelElement <|-- SubmodelElementList
    SubmodelElement <|-- Entity
    SubmodelElement <|-- RelationshipElement
    SubmodelElement <|-- Operation
    SubmodelElement <|-- Capability
    SubmodelElement <|-- BasicEventElement
    Submodel ..> ConceptDescription : semanticId
    SubmodelElement ..> ConceptDescription : semanticId
```

#### Submodel Element Types

| Element | Purpose | Example |
| --- | --- | --- |
| **Property** | Single typed value (`valueType` is an XSD type such as `xs:double`) | Rated payload 12.5 kg |
| **MultiLanguageProperty** | Text with language variants | Product designation |
| **Range** | Min and max values | Operating temperature range |
| **File** | Reference to a file (path or URL) with content type | PDF manual, CAD file |
| **Blob** | Small binary content embedded in the model | Thumbnail |
| **ReferenceElement** | Reference to another element or an external resource | Link to a related submodel |
| **SubmodelElementCollection** | Unordered group of elements with unique idShorts | Axis data group |
| **SubmodelElementList** | Ordered list of elements of the same type | List of axes |
| **Entity** | Logical or physical entity in a structure, either self-managed (with its own AAS) or co-managed | Gripper in a bill of material |
| **RelationshipElement** and **AnnotatedRelationshipElement** | Directed relation between two elements, optionally annotated | "is mounted on" |
| **Operation** | Invocable function with input, output, and in-out variables | `MoveToHome` |
| **Capability** | Abstract ability of an asset, independent of implementation | "Pick" |
| **BasicEventElement** | Declares an event source and observer relationship | "TemperatureLimitExceeded" |

#### Common Attributes

Metamodel classes inherit reusable attributes:

- **Referable** (`idShort`, `displayName`, `description`, `category`): short, human-readable, locally unique name used in path-based addressing.
- **Identifiable** (`id`): globally unique identifier of an AAS, Submodel, or ConceptDescription.
- **HasSemantics** (`semanticId`, `supplementalSemanticIds`): meaning of the element.
- **HasKind** (`kind`): `Template` or `Instance` for submodels and elements.
- **Qualifiable** (`qualifiers`): constraints or metadata such as cardinality or value-state (for example, "this value is a default").
- **HasDataSpecification** (`embeddedDataSpecifications`): attached data specification content.
- **Extension**: a mechanism for adding custom data in a controlled way.
- **AdministrativeInformation** (`version`, `revision`, `creator`, `templateId`, and more): versioning and provenance.

#### References and Keys

- A **ModelReference** points to an element inside an AAS model, as a chain of **keys** (for example, `Submodel` then `SubmodelElementCollection` then `Property`).
- An **ExternalReference** points to something outside the model, such as a global concept identifier, an ECLASS IRDI, or a URL.

#### Asset Kind and Types

`assetKind` classifies the represented asset. Values include `Type` (a product model), `Instance` (a concrete unit), `NotApplicable`, and, in recent versions, `Batch` for batch-level products such as in Digital Product Passports. A shell for an instance can reference the corresponding type shell with `derivedFrom`.

#### Semantic Identification

| Dictionary or scheme | Identifier style | Notes |
| --- | --- | --- |
| ECLASS | IRDI such as `0173-1#02-AAO677#002` | Property and class dictionary widely used in manufacturing |
| IEC CDD (IEC 61360 database) | IRDI | Common Data Dictionary |
| IDTA or company IRIs | URL-style IRIs | Used for submodel template identifiers and custom concepts |
| IEC 61360 data specification | `ConceptDescription` content | Name, definition, unit, data type, and value format of a concept |

A `ConceptDescription` lets a model carry its own definitions where an external dictionary is unavailable or for private concepts. Mapping between dictionaries is a recurring integration effort, so semantic alignment should be planned explicitly.

### Serialisation and Exchange Formats

The metamodel has normative **JSON**, **XML**, and **RDF** schemas. A serialised **AAS Environment** is a single document that contains `assetAdministrationShells`, `submodels`, and `conceptDescriptions`.

**Example** (illustrative; semantic IDs and template versions must be taken from the current published templates):

```json
{
  "assetAdministrationShells": [
    {
      "modelType": "AssetAdministrationShell",
      "id": "https://example.com/ids/aas/robot-0001",
      "idShort": "Robot6Axis_0001",
      "assetInformation": {
        "assetKind": "Instance",
        "globalAssetId": "https://example.com/ids/asset/robot-0001",
        "specificAssetIds": [
          { "name": "serialNumber", "value": "SN-2026-0001" }
        ],
        "assetType": "https://example.com/ids/assettype/robot-6axis-rx100"
      },
      "derivedFrom": {
        "type": "ModelReference",
        "keys": [
          { "type": "AssetAdministrationShell",
            "value": "https://example.com/ids/aas/robot-rx100-type" }
        ]
      },
      "submodels": [
        { "type": "ModelReference",
          "keys": [{ "type": "Submodel",
                     "value": "https://example.com/ids/sm/nameplate-0001" }] },
        { "type": "ModelReference",
          "keys": [{ "type": "Submodel",
                     "value": "https://example.com/ids/sm/techdata-0001" }] }
      ]
    }
  ],
  "submodels": [
    {
      "modelType": "Submodel",
      "id": "https://example.com/ids/sm/nameplate-0001",
      "idShort": "Nameplate",
      "kind": "Instance",
      "semanticId": {
        "type": "ExternalReference",
        "keys": [{ "type": "GlobalReference",
                   "value": "https://admin-shell.io/idta/nameplate/3/0/Nameplate" }]
      },
      "submodelElements": [
        {
          "modelType": "MultiLanguageProperty",
          "idShort": "ManufacturerName",
          "semanticId": {
            "type": "ExternalReference",
            "keys": [{ "type": "GlobalReference", "value": "0173-1#02-AAO677#002" }]
          },
          "value": [{ "language": "en", "text": "Example Robotics GmbH" }]
        },
        {
          "modelType": "Property",
          "idShort": "SerialNumber",
          "semanticId": {
            "type": "ExternalReference",
            "keys": [{ "type": "GlobalReference", "value": "0173-1#02-AAM556#002" }]
          },
          "valueType": "xs:string",
          "value": "SN-2026-0001"
        }
      ]
    },
    {
      "modelType": "Submodel",
      "id": "https://example.com/ids/sm/techdata-0001",
      "idShort": "TechnicalData",
      "kind": "Instance",
      "submodelElements": [
        {
          "modelType": "Property",
          "idShort": "RatedPayload",
          "semanticId": {
            "type": "ExternalReference",
            "keys": [{ "type": "GlobalReference",
                       "value": "https://example.com/semantics/robot/payload" }]
          },
          "valueType": "xs:double",
          "value": "12.5"
        }
      ]
    }
  ],
  "conceptDescriptions": [
    {
      "modelType": "ConceptDescription",
      "id": "https://example.com/semantics/robot/payload",
      "idShort": "RatedPayload",
      "embeddedDataSpecifications": [
        {
          "dataSpecification": {
            "type": "ExternalReference",
            "keys": [{ "type": "GlobalReference",
                       "value": "https://admin-shell.io/DataSpecificationTemplates/DataSpecificationIec61360/3/0" }]
          },
          "dataSpecificationContent": {
            "modelType": "DataSpecificationIec61360",
            "preferredName": [{ "language": "en", "text": "Rated payload" }],
            "shortName": [{ "language": "en", "text": "RatedPayload" }],
            "unit": "kg",
            "dataType": "REAL_MEASURE",
            "definition": [{ "language": "en",
              "text": "Maximum mass handled at the tool flange under rated conditions." }]
          }
        }
      ]
    }
  ]
}
```

#### AASX Package Format (Part 5)

An **AASX** file is a ZIP-based package following the Open Packaging Conventions (OPC, ISO/IEC 29500-2). It bundles the serialised model with supplementary files such as manuals and drawings, so the whole twin can be exchanged as one file.

```text
robot-0001.aasx
├── [Content_Types].xml
├── _rels/.rels
├── aasx/
│   ├── aasx-origin
│   ├── _rels/aasx-origin.rels
│   ├── robot-0001.json          (AAS environment)
│   ├── _rels/robot-0001.json.rels
│   └── files/manual.pdf         (supplementary file referenced by a File element)
└── docProps/thumbnail.jpg
```

An AASX file suits offline exchange, procurement hand-over, and archival. It has no live-data semantics, so it is a snapshot.

### AAS Types: Passive, Reactive, Proactive

| Type | Description | Typical realisation |
| --- | --- | --- |
| **Passive (Type 1)** | Static, serialised information with no runtime behaviour | AASX file, JSON or XML export |
| **Reactive (Type 2)** | A running service that answers API requests | AAS server with HTTP/REST API (Part 2) |
| **Proactive (Type 3)** | Autonomous participant that negotiates and initiates interactions | Industry 4.0 language and agent concepts (less mature in standardisation) |

Most deployed systems today are passive (file exchange) or reactive (API-based).

### Application Programming Interfaces and Infrastructure (Part 2)

Part 2 specifies the interfaces and the APIs in selected technologies. The Part 2 specification covers an AAS Registry service, an AAS Repository service, and an AAS service, among other APIs. The normative technology mapping is **HTTP/REST** with JSON. [github](https://github.com/admin-shell-io/aas-specs-api)

#### Interfaces

| Interface | Role | Typical base paths |
| --- | --- | --- |
| **AAS Interface** | Operate on one AAS: read and update the shell, asset information, submodel references | `/shells/{aasIdentifier}` |
| **Submodel Interface** | Operate on one Submodel: read, update, and invoke elements | `/submodels/{submodelIdentifier}` |
| **AAS Repository** | Manage many AAS (create, read, update, delete) | `/shells` |
| **Submodel Repository** | Manage many Submodels | `/submodels` |
| **ConceptDescription Repository** | Manage ConceptDescriptions | `/concept-descriptions` |
| **AAS Registry** | Store descriptors that tell clients where to find each AAS (endpoints) | `/shell-descriptors` |
| **Submodel Registry** | Store descriptors for Submodel endpoints | `/submodel-descriptors` |
| **Discovery Interface** | Resolve asset identifiers (`globalAssetId`, `specificAssetIds`) to AAS identifiers | `/lookup/shells` |
| **Serialization Interface** | Export a selection of AAS and Submodels as one serialised environment | `/serialization` |
| **Description Interface** | Report which profiles and features a server supports | `/description` |

Exact paths, version prefixes, and optional features can differ between specification versions and implementations.

#### Addressing and Modifiers

- **Identifiers in paths** (AAS id, Submodel id, ConceptDescription id) are **base64url-encoded**. Some implementations tolerate or require specific padding handling, so test against the target server.
- **Element paths** use idShort paths, for example `/submodel-elements/Axes.Axis1.MaxSpeed`.
- **Modifiers** and extensions on retrieval include:
  - `level=deep|core`: include or exclude nested structure.
  - `content=normal|metadata|value|reference|path`: choose the representation. For example, `$value` returns only values, `$metadata` only metadata.
  - `extent=withBlobValue|withoutBlobValue`: control large binary content.
  - Pagination via `limit` and `cursor`.
- **Operations** are invoked synchronously at `/invoke` or asynchronously at `/invoke-async`, with status and result retrieval endpoints.
- **Attachments** for File elements are transferred at an `/attachment` endpoint.

#### Descriptors

A **descriptor** is a lightweight registry record, including the AAS or Submodel identifier plus one or more **endpoints** with protocol information (such as an `href`, interface name, and security attributes). Descriptors make it possible to distribute submodels across servers while clients resolve them through the registry.

#### Infrastructure Architecture

```mermaid
flowchart LR
    C[Client or Application] --> D[Discovery Service]
    C --> R[AAS Registry]
    C --> SR[Submodel Registry]
    C --> AR[AAS Repository]
    C --> SMR[Submodel Repository]
    D -. resolves assetId to aasId .-> R
    R -. endpoint of .-> AR
    SR -. endpoint of .-> SMR
    subgraph EDGE[Edge device]
        SMS[Submodel Service] --> DP[Data providers - OPC UA, MQTT, Modbus]
    end
    SR -. endpoint of .-> SMS
```

#### Resolution Sequence

```mermaid
sequenceDiagram
    participant C as Client
    participant D as Discovery
    participant R as AAS Registry
    participant SR as Submodel Registry
    participant AR as AAS Repository
    participant SS as Submodel Service
    C->>D: GET lookup shells by serialNumber
    D-->>C: aasIdentifier list
    C->>R: GET shell-descriptors by aasIdentifier
    R-->>C: Descriptor with endpoint
    C->>AR: GET shell by aasIdentifier
    AR-->>C: AAS with submodel references
    C->>SR: GET submodel-descriptors by submodelIdentifier
    SR-->>C: Descriptor with endpoint
    C->>SS: GET submodel value
    SS-->>C: Current values
```

The end-to-end resolution latency is approximately the sum of the chain's service latencies:

$$L_{resolve} \approx L_{disc} + L_{reg} + L_{shell} + L_{sm\text{-}reg} + L_{sm}$$

Caching of descriptors and endpoint results, plus direct endpoint configuration for stable closed systems, reduces this cost.

**Example** (REST calls; base URL is hypothetical):

```http
# Find AAS by a specific asset id (assetIds = base64url of {"name":"serialNumber","value":"SN-2026-0001"})
GET /lookup/shells?assetIds=eyJuYW1lIjoic2VyaWFsTnVtYmVyIiwidmFsdWUiOiJTTi0yMDI2LTAwMDEifQ

# Read an AAS (identifier base64url-encoded)
GET /shells/{aasIdentifierB64}

# Read a submodel, values only
GET /submodels/{submodelIdentifierB64}/$value

# Read one element's value
GET /submodels/{submodelIdentifierB64}/submodel-elements/RatedPayload/$value

# Update one element's value
PATCH /submodels/{submodelIdentifierB64}/submodel-elements/ActualSpeed/$value
Content-Type: application/json

"1200"

# Invoke an operation
POST /submodels/{submodelIdentifierB64}/submodel-elements/MoveToHome/invoke
Content-Type: application/json
```

**Example** (Python client using `requests`; endpoint layout and padding handling vary by server):

```python
import base64
import json
import requests

BASE = "https://aas.example.com/api/v3.0"   # hypothetical server
TIMEOUT = 10


def b64url(identifier: str) -> str:
    raw = base64.urlsafe_b64encode(identifier.encode("utf-8")).decode("ascii")
    return raw.rstrip("=")


def get(path: str, **params):
    r = requests.get(
        f"{BASE}{path}",
        params=params,
        timeout=TIMEOUT,
        headers={"Accept": "application/json"},
    )
    r.raise_for_status()
    return r.json()


def resolve_by_serial(serial: str):
    asset_id = {"name": "serialNumber", "value": serial}
    encoded = b64url(json.dumps(asset_id, separators=(",", ":")))
    return get("/lookup/shells", assetIds=encoded)["result"]


def main():
    aas_id = resolve_by_serial("SN-2026-0001")[0]
    shell = get(f"/shells/{b64url(aas_id)}")
    print(f"AAS: {shell['idShort']} ({shell['assetInformation']['assetKind']})")
    for ref in shell.get("derivedFrom", {}).get("keys", []):
        print("derivedFrom:", ref["value"])
    for ref in shell.get("submodels", []):
        sm_id = ref["keys"][-1]["value"]
        values = get(f"/submodels/{b64url(sm_id)}/$value")
        print("Submodel", sm_id, "->", values)


if __name__ == "__main__":
    main()
```

**Output** (illustrative):

```text
AAS: Robot6Axis_0001 (Instance)
derivedFrom: https://example.com/ids/aas/robot-rx100-type
Submodel https://example.com/ids/sm/nameplate-0001 -> {'ManufacturerName': [{'en': 'Example Robotics GmbH'}], 'SerialNumber': 'SN-2026-0001'}
Submodel https://example.com/ids/sm/techdata-0001 -> {'RatedPayload': '12.5'}
```

### Security (Part 4 and Deployment)

The AAS security work defines an **access-control metamodel** that is attribute-based: rules combine **subject attributes** (identity, role, organisation, claims in a token), **object attributes** (which AAS, submodel, element, or path), **permissions** (for example create, read, update, delete, execute), and optional conditions. Security release 3.1.0 belongs to release 26-01 and adds query filter and fragment field identifier concepts, with more detailed BNF grammar and JSON Schema definitions. [github](https://github.com/admin-shell-io/aas-specs-security/releases/tag/v3.1.0)

A conceptual access rule (illustrative, **not** normative syntax):

```text
ALLOW  subject.role = "ServiceTechnician"
       AND subject.org = "Contracted-Integrator"
ON     Submodel semanticId = ".../Maintenance"   (any AAS of assetType RX100)
RIGHTS READ, EXECUTE(Operation "ResetCounters")
DENY   everything else
```

Deployment-level measures usually combine:

- **Transport security:** TLS for all REST endpoints, with mutual TLS for machine-to-machine links where appropriate.
- **Authentication and authorisation:** OAuth 2.0 or OpenID Connect tokens (JWT) validated by a gateway or by the AAS server, with claims mapped to access-control subjects.
- **Segmentation:** Expose only repositories and registries that need external access. Keep edge submodel services within the plant network.
- **Data sovereignty:** For cross-company sharing, combine AAS access rules with data-space connectors or usage-control agreements. AAS rules govern *who may access which element*, not what the recipient does afterwards.
- **Integrity and provenance:** Use versioning in AdministrativeInformation and signed packages or content where required. [Inference: mechanisms for signing differ across implementations and specification versions.]

### Integration with Runtime Systems

The AAS is not a real-time transport. Live data arrives from field and control systems through **data providers** (also called connectors or asset connections) that bind AAS Property values to protocol endpoints.

| Integration | Pattern | Notes |
| --- | --- | --- |
| **OPC UA** | Data provider reads or subscribes to nodes and maps them to Properties. Operations map to OPC UA methods | Preferred for controller and device data. The OPC Foundation also published a companion specification that maps the AAS metamodel to an OPC UA information model so that shells and submodels are represented in an OPC UA server's address space |
| **MQTT** | Provider subscribes to topics and updates Properties, or publishes AAS change events | Suited to edge-to-cloud telemetry. Topic design is deployment-defined |
| **Modbus and fieldbus gateways** | Provider polls registers through a gateway | Use caching to limit polling load |
| **W3C Web of Things** | Submodel describes asset interfaces using a Thing Description | The Asset Interface Description submodel template builds on this idea |
| **Historians and time-series stores** | Submodel holds metadata and a reference to the store, or segments of series | Avoid storing high-rate streams inside AAS Properties |

The OPC UA companion specification for the AAS describes mapping the AAS metamodel to an OPC UA information model so that AAS and their submodels are represented in the address space of OPC UA servers. That document is based on the earlier Plattform Industrie 4.0 metamodel (version 2.x), so a mapping to the current IDTA metamodel version should be validated before use. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-30270/full)

**Design rule of thumb:** Use the AAS for **identity, semantics, structure, and slowly or moderately changing information** shared across the lifecycle and across companies. Use OPC UA, fieldbus, or real-time Ethernet for **control-loop and high-rate data**. Expose a curated subset of runtime values in the AAS as needed.

### Lifecycle and Multi-Stakeholder Data

| Phase | Typical actor | Typical AAS content |
| --- | --- | --- |
| Development and catalogue | Manufacturer | Type AAS: technical data, documentation, CAD, nameplate template, capabilities |
| Production | Manufacturer | Instance AAS: serial number, production data, certificates, firmware identity |
| Engineering and commissioning | Integrator | Hierarchical structures, configuration, interface descriptions, as-built data |
| Operation | Operator | Operating hours, condition and performance data, maintenance records |
| Service and end of life | Service provider, recycler | Repair history, spare parts, material composition, product passport data |

Each actor can maintain its own submodels in its own infrastructure and publish references, so no single party must host all data. The `derivedFrom` link ties an instance shell to its type shell, so catalogue information is not duplicated on every instance.

### Robotics and Automation Architecture Patterns

| Pattern | Description | When to use |
| --- | --- | --- |
| **AASX hand-over** | Manufacturer ships an AASX with each robot or component (nameplate, technical data, manuals) | Procurement, commissioning, offline engineering |
| **Plant AAS infrastructure** | Edge or on-premises registry, repositories, and discovery serve all assets, with OPC UA-backed submodel services | Plant-wide digital twin, asset inventory, MES and CMMS integration |
| **Cross-company data space** | AAS as the information model, exchanged through a data-space connector with access and usage policies | Supply chain data, product passports, shared service data |
| **Capability and skill-based engineering** | AAS lists capabilities and skills of cells and devices. An orchestrator matches product requirements to capabilities and calls skills through operations or OPC UA methods | Reconfigurable production and plug-and-produce [Unverified: standardised submodel templates for capabilities and skills are still evolving] |
| **Maintenance and fleet management** | Time-series and event submodels from many robots feed analytics. The AAS carries asset context and semantic definitions | Predictive maintenance, performance benchmarking |

**Example** — submodel content for a six-axis robot:

| Submodel | Typical elements | Source |
| --- | --- | --- |
| Digital Nameplate | Manufacturer, product designation, serial number, year of construction, markings | Manufacturer |
| Technical Data | Payload, reach, repeatability, number of axes, protection class, mounting position | Manufacturer |
| Handover Documentation | Manuals, certificates, declarations of conformity as File elements | Manufacturer |
| Software Nameplate | Controller software and firmware versions, update information | Manufacturer, integrator |
| Hierarchical Structures | Bill of material with gripper, tool changer, controller as Entities | Integrator |
| Asset Interface Description | Endpoints and data points for OPC UA, MQTT, or other interfaces | Manufacturer, integrator |
| Operational Data | Cycle count, operating hours, joint temperatures, alarms | Operator, via data providers |
| Time Series | Segments of motor current or vibration measurements | Operator, edge system |
| Maintenance | Service intervals, last inspection, spare parts | Service provider |
| Carbon Footprint or Product Passport | Product-level sustainability data | Manufacturer |

Template names and numbers (for example, the IDTA-02xxx series) and their versions change over time. Verify against the IDTA submodel template repository.

### Modelling Guidelines

1. **One AAS per asset.** Model a robot, its gripper, and its controller as separate assets with separate shells, and connect them through Entities or relationships.
2. **Reuse standard templates.** Interoperability is highest when submodels follow published IDTA templates and their `semanticId`s.
3. **Always set `semanticId`.** Elements without semantics are not machine-interpretable across organisations.
4. **Use stable, opaque identifiers.** Do not encode changing meaning (location, owner, version) into an `id`. Use `AdministrativeInformation` for versions.
5. **Choose the right container.** Use `SubmodelElementCollection` for named groups and `SubmodelElementList` for ordered or repeating items of the same type.
6. **Separate static from dynamic data.** Keep static data in the AAS. Keep high-rate streams in time-series or historian systems and reference them.
7. **Design for partial retrieval.** Structure submodels so that clients can use `$value`, `level=core`, and element paths efficiently.
8. **Plan large files.** Store documents and CAD files as File elements with attachment endpoints. Avoid large Blobs.
9. **Version templates and instances independently.** Record the template identifier in `administration.templateId` where applicable.
10. **Validate.** Check JSON or XML against the official schemas and run conformance tooling before publishing.

### Implementations and Tooling

| Tool or project | Type | Notes |
| --- | --- | --- |
| **Eclipse BaSyx** | AAS infrastructure components (registry, repositories, discovery, UI) and SDKs | Open source, multi-language |
| **Eclipse AAS4J** | Java SDK | Model, serialisation, and validation |
| **FA³ST Service** | Java-based AAS service with asset connections | Open source from Fraunhofer IOSB |
| **AASX Package Explorer** | Desktop editor and viewer | Create, edit, and inspect AASX files |
| **BaSyx Python SDK** | Python library | Programmatic model creation and serialisation |
| **Vendor and platform products** | Commercial AAS servers and cloud services | Feature coverage and API version support vary |

Support for specific specification versions (3.0, 3.1, 3.2) and for optional features such as the query language varies by tool. Check release notes and run interoperability tests.

### Comparison with Related Standards

| Standard or approach | Scope | Relationship to AAS |
| --- | --- | --- |
| **OPC UA information models and companion specifications** | Live, session-based or pub/sub access to device data with typed address spaces | Complementary. AAS covers lifecycle and cross-company information. OPC UA covers runtime access. A mapping exists |
| **W3C Web of Things Thing Description** | Interface description for web-connected things | Overlaps in interface description. Used inside AAS via the Asset Interface Description template |
| **Azure DTDL and similar platform twin languages** | Platform-specific twin modelling | Platform-bound. AAS is vendor-neutral and standardised |
| **ECLASS and IEC CDD** | Dictionaries of product classes and properties | Provide the semantics that AAS elements reference |
| **MQTT Sparkplug** | Telemetry transport and state model | Transport for live data. AAS may carry the semantics and metadata |
| **Digital Product Passport (EU ESPR)** | Regulatory product information requirement | The AAS metamodel includes annex guidance for mapping to a product passport |

### Common Pitfalls

- **Treating the AAS as a database or historian.** High-rate or large time-series data belongs in dedicated storage, referenced from the AAS.
- **Missing or inconsistent `semanticId`s.** Without them, data is exchangeable but not interpretable.
- **Template version drift.** Two parties using different versions of the same submodel template may map elements differently.
- **Identifier problems.** Reusing identifiers, mixing IRI schemes without governance, or embedding mutable information causes broken references.
- **Encoding mismatches.** Base64url handling (padding), URL encoding of idShort paths, and special characters in identifiers cause integration failures.
- **Overexposed infrastructure.** Publishing registries or repositories without fine-grained access rules leaks asset and supply-chain information.
- **Assuming real-time behaviour.** AAS APIs are request/response over HTTP. Do not place control-loop traffic on them.
- **Ignoring version support.** Tools may support only part of a specification version. Verify conformance for the specific interfaces and features you depend on.

**Key Points**

- The AAS standardises a digital representation of an asset: identity, structure (submodels and elements), and semantics (`semanticId`, ConceptDescriptions).
- Part 1 defines the metamodel with JSON, XML, and RDF serialisations. Part 5 defines the AASX package. Part 2 defines HTTP/REST APIs for shells, submodels, registries, repositories, and discovery. Part 4 defines the security model.
- Content interoperability depends on adopting IDTA submodel templates and shared semantic identifiers.
- Reference-based composition lets different stakeholders host and own their own submodels while a client resolves them through discovery and registry services.
- Live control data stays in OPC UA, fieldbus, and MQTT channels. The AAS exposes curated context and values through data providers.
- Specification versions (3.0, 3.1, 3.2, and later) and tool support vary, so validate the exact versions and features in a target architecture.

**Conclusion**

The Asset Administration Shell provides the common digital twin envelope that connects robotic and automation assets to engineering, operations, maintenance, supply-chain, and regulatory processes. Its value comes from three disciplined practices: consistent identification of assets, rigorous semantic annotation using shared dictionaries and templates, and a clear split between lifecycle information in the AAS and real-time data in runtime protocols. A robust architecture combines AASX exchange for hand-over, registry- and repository-based infrastructure for plant and enterprise access, OPC UA or MQTT data providers for live values, and attribute-based access control for secure collaboration across organisational boundaries.

**Related Topics**

- AAS Metamodel Schemas and Validation (JSON Schema, XML Schema, RDF, SHACL)
- IDTA Submodel Template Development and Governance
- ECLASS, IEC CDD, and Semantic Interoperability Management
- AAS Query Language and Fine-Grained Access Control
- OPC UA Companion Specifications and the OPC UA Mapping for the AAS
- Asset Interface Description and W3C Web of Things Thing Descriptions
- Capability, Skill, and Service Modelling for Plug-and-Produce
- Digital Product Passport Implementation with the AAS
- Data Spaces and Connectors (Catena-X, Eclipse Dataspace Components, Gaia-X)
- AAS Infrastructure Deployment: Eclipse BaSyx, FA³ST Service, and Edge Architectures
- Digital Twin Platforms and Comparison with DTDL and NGSI-LD
## Asset Administration Shell and Digital Twins


### Overview

A **digital twin** is a digital representation of an asset (a machine, a product, a process, a site) that is kept connected to that asset, so it can be used for monitoring, analysis, simulation, and decision support. The **Asset Administration Shell (AAS)** is the standardized way, within the Industrie 4.0 ecosystem, to describe an asset and its digital twin data in an interoperable, vendor-neutral form. It is specified by the Industrial Digital Twin Association (IDTA) together with Plattform Industrie 4.0, and is internationalized as **IEC 63278**.

The central idea is simple:

- Every **asset** gets a uniquely identified **shell** (the AAS).
- The shell does not hold all data itself. It lists one or more **submodels**, each describing one **aspect** of the asset (nameplate, technical data, operating data, documentation, carbon footprint, bill of materials, and so on).
- Each submodel is built from typed **submodel elements** (properties, collections, files, operations, events), and each element can carry a **semantic identifier** pointing to a formal definition in a dictionary such as ECLASS or IEC CDD. This lets independent parties interpret the same data in the same way.

In industrial networks, the AAS sits above field and plant protocols. OPC UA, MQTT, Modbus, PROFINET, and similar protocols move live process values. The AAS provides the **information model and lifecycle-spanning metadata** that gives those values meaning, identity, and context across organizations.

### Digital Twin Concepts

#### Definitions and Maturity Levels

| Term | Data flow asset → model | Data flow model → asset | Typical meaning |
| --- | --- | --- | --- |
| Digital model | Manual | Manual | Static representation (CAD, datasheet, simulation model) with no automatic link |
| Digital shadow | Automatic | Manual | Model is updated automatically from the asset, but changes to the model do not act on the asset automatically |
| Digital twin | Automatic | Automatic | Bidirectional coupling, where model results can drive asset behavior (often through a controlled write-back path) |

This three-level classification is widely used in the literature (commonly attributed to Kritzinger et al., 2018). Terminology varies between vendors. Many products marketed as "digital twins" are digital shadows by this definition.

#### Relevant Standards and Frameworks

| Standard / Framework | Scope |
| --- | --- |
| **IEC 63278** (AAS for industrial applications) | International standard series for the AAS structure |
| **IDTA specification series** (IDTA-01001 to IDTA-01005, plus submodel templates) | Normative AAS metamodel, APIs, data specifications, security, and package format |
| **ISO 23247** (digital twin framework for manufacturing) | Reference architecture with observable manufacturing elements, data collection, and twin entity |
| **ISO/IEC 30173** | Digital twin concepts and terminology |
| **OPC UA companion specification for the AAS** | Maps AAS concepts into OPC UA address spaces |
| **W3C Web of Things (WoT) Thing Description** | Interface description for connected things |

#### Twin Purposes

1. **Identification and documentation** (nameplate, manuals, certificates), often called the "passive" twin.
2. **Monitoring and diagnostics** with live or near-live operational data.
3. **Simulation and what-if analysis** with behavioral or physics-based models.
4. **Prediction** (remaining useful life, anomaly detection) using historical and live data.
5. **Orchestration and control support** (capability-based planning, command write-back), which demands strict safety and security boundaries.

### Specification Landscape and Versions

The AAS specification is maintained as a series of IDTA documents. The third major version split the original single document into four parts: the core metamodel, the package exchange format, a series of predefined data specifications, and a security metamodel. The current set also has a separate API specification. [industrialdigitaltwin](https://industrialdigitaltwin.io/aas-specifications/IDTA-01001/v3.1.1/index.html)

| IDTA Document | Title | Role |
| --- | --- | --- |
| IDTA-01001 | Part 1: Metamodel | Technology-neutral information model (UML) and normative serialization schemas (JSON, XML, RDF) |
| IDTA-01002 | Part 2: Application Programming Interfaces | HTTP/REST interfaces for shells, submodels, registries, discovery, and repositories |
| IDTA-01003-a | Part 3a: Data Specification IEC 61360 | How to describe semantic concepts (ConceptDescriptions) in IEC 61360 style |
| IDTA-01003-b | Part 3b: Data Specification Measurement Units | Unit definitions |
| IDTA-01004 | Part 4: Security | Access-control-oriented security metamodel |
| IDTA-01005 | Part 5: Package File Format (AASX) | Exchange of shells, submodels, and supplementary files as one package |
| IDTA-02xxx series | Submodel templates | Reusable, domain-specific submodel definitions |

The Release 26-01 documentation lists Part 1 (Metamodel) and Part 2 (APIs) at version 3.2.0, with a v3.3 of the metamodel shown as in progress. The Part 1 v3.2 document records the versions of companion parts it is aligned with, including the IEC 61360 data specification, measurement units, security, and the AASX package format. The specifications use semantic versioning, and releases are bundled under labels such as "Release 25-01" and "Release 26-01". Always check the release bundle you implement against, and treat version-specific details in this reference as subject to change [Unverified: minor-version differences in schemas and endpoint behavior]. [industrialdigitaltwin](https://industrialdigitaltwin.io/aas-specifications/index/home/index.html)[industrialdigitaltwin](https://industrialdigitaltwin.io/aas-specifications/IDTA-01001/v3.2/index.html)

### Core Concept: Asset, Shell, Submodel, Element

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 420" width="860" height="420" font-family="sans-serif" font-size="12">
<title>AAS Structure and Semantics (svg_diagram)</title>
<rect width="860" height="420" fill="#ffffff" />
<text x="430" y="24" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">AAS Structure and Semantics (svg_diagram)</text>
<rect x="20" y="60" width="170" height="300" rx="8" fill="#eef3fa" stroke="#445566" />
<text x="105" y="84" text-anchor="middle" font-weight="bold" fill="#111111">Physical Asset</text>
<text x="105" y="120" text-anchor="middle" fill="#111111">Pump, PLC, drive,</text>
<text x="105" y="140" text-anchor="middle" fill="#111111">robot, product batch</text>
<text x="105" y="180" text-anchor="middle" fill="#111111">Identifiers:</text>
<text x="105" y="200" text-anchor="middle" fill="#111111">globalAssetId</text>
<text x="105" y="220" text-anchor="middle" fill="#111111">serial number</text>
<text x="105" y="240" text-anchor="middle" fill="#111111">QR / RFID</text>
<text x="105" y="290" text-anchor="middle" fill="#111111">OT interfaces:</text>
<text x="105" y="310" text-anchor="middle" fill="#111111">OPC UA, MQTT, Modbus</text>
<rect x="250" y="60" width="330" height="300" rx="8" fill="#eaf6ee" stroke="#3a6b4a" />
<text x="415" y="84" text-anchor="middle" font-weight="bold" fill="#111111">Asset Administration Shell</text>
<text x="415" y="104" text-anchor="middle" fill="#111111">id, idShort, assetInformation, derivedFrom</text>
<rect x="270" y="120" width="290" height="60" rx="5" fill="#ffffff" stroke="#3a6b4a" />
<text x="415" y="142" text-anchor="middle" font-weight="bold" fill="#111111">Submodel: DigitalNameplate</text>
<text x="415" y="162" text-anchor="middle" fill="#111111">Property, MultiLanguageProperty</text>
<rect x="270" y="190" width="290" height="60" rx="5" fill="#ffffff" stroke="#3a6b4a" />
<text x="415" y="212" text-anchor="middle" font-weight="bold" fill="#111111">Submodel: OperationalData</text>
<text x="415" y="232" text-anchor="middle" fill="#111111">Property, Collection, Event, Operation</text>
<rect x="270" y="260" width="290" height="60" rx="5" fill="#ffffff" stroke="#3a6b4a" />
<text x="415" y="282" text-anchor="middle" font-weight="bold" fill="#111111">Submodel: Documentation</text>
<text x="415" y="302" text-anchor="middle" fill="#111111">File, Blob, ReferenceElement</text>
<text x="415" y="345" text-anchor="middle" fill="#111111" font-size="11">Every element may carry a semanticId</text>
<rect x="640" y="60" width="200" height="300" rx="8" fill="#fbf1e6" stroke="#8a5a2b" />
<text x="740" y="84" text-anchor="middle" font-weight="bold" fill="#111111">Semantic Dictionaries</text>
<text x="740" y="124" text-anchor="middle" fill="#111111">ECLASS (IRDI)</text>
<text x="740" y="154" text-anchor="middle" fill="#111111">IEC CDD</text>
<text x="740" y="184" text-anchor="middle" fill="#111111">IDTA submodel templates</text>
<text x="740" y="214" text-anchor="middle" fill="#111111">ConceptDescriptions</text>
<text x="740" y="244" text-anchor="middle" fill="#111111">(IEC 61360 data spec)</text>
<line x1="192" y1="200" x2="248" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#b1)" />
<text x="220" y="190" text-anchor="middle" fill="#111111" font-size="10">represents</text>
<line x1="562" y1="200" x2="638" y2="200" stroke="#333333" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#b1)" />
<text x="600" y="190" text-anchor="middle" fill="#111111" font-size="10">semanticId</text>
</svg>

The diagram shows that the shell is an index and identity layer, while submodels carry the data. A semantic reference ties each element to a shared definition.

### Metamodel in Detail

#### Abstract Building Blocks

The metamodel reuses a small set of abstract classes that concrete classes inherit.

| Abstract class | Attributes / purpose |
| --- | --- |
| `Referable` | `idShort` (human-readable name unique within its parent), `displayName`, `description`, `category` |
| `Identifiable` | Adds a globally unique `id` and `administration` (version, revision, creator, template ID) |
| `HasSemantics` | `semanticId` and `supplementalSemanticIds` |
| `Qualifiable` | `qualifiers` (constraints or annotations such as cardinality, expected ranges, or validity) |
| `HasKind` | Template versus instance indication for submodels and elements |
| `HasDataSpecification` | `embeddedDataSpecifications` (for example IEC 61360 content on a ConceptDescription) |

`AssetAdministrationShell`, `Submodel`, and `ConceptDescription` are identifiable. Submodel elements are referable but not globally identified, so they are addressed by path (for example `OperationalData.BearingTemperature`).

#### Asset Information

`AssetInformation` links a shell to the real world:

- **`assetKind`**: `Type` (a product type or catalog item), `Instance` (one physical or logical item, such as a serial-numbered pump), or `NotApplicable`.
- **`globalAssetId`**: one globally unique identifier for the asset.
- **`specificAssetIds`**: additional domain-specific identifiers (serial number, customer part number, RFID tag, MAC address), each optionally scoped to a party through an `externalSubjectId`.
- **`assetType`**: for an instance, a reference to the identifier of its type.
- **`defaultThumbnail`**: a representative image.

A shell for an instance can reference its type shell through **`derivedFrom`**. This lets type-level data (datasheet values, documentation, certificates) live once in the type shell, while instance shells carry serial-number-specific data.

#### Submodels and Submodel Elements

A `Submodel` has an `id`, optional `semanticId` (identifying the template it conforms to), a `kind` (`Template` or `Instance`), and a list of submodel elements.

| Element | Purpose | Notes |
| --- | --- | --- |
| `Property` | Single typed value | `valueType` uses XSD types such as `xs:double`, `xs:integer`, `xs:boolean`, `xs:string`, `xs:dateTime` |
| `MultiLanguageProperty` | Text in several languages | Language-tagged strings |
| `Range` | Minimum and maximum | Operating limits, tolerances |
| `Blob` | Inline binary content | Keep small. Large content belongs in a `File` |
| `File` | Reference to a file | Content type and path or URL, or a file inside an AASX package |
| `ReferenceElement` | A reference to another element or an external resource | Used for links |
| `RelationshipElement` | A directed relation between two elements | Semantic meaning given by `semanticId` |
| `AnnotatedRelationshipElement` | Relationship with annotations | Adds data elements describing the relation |
| `SubmodelElementCollection` | Ordered or unordered group of elements | Logical grouping |
| `SubmodelElementList` | List of elements of one type | Element order is significant |
| `Entity` | A logical or physical entity, for example in a structure | Supports `SelfManagedEntity` (with its own asset identity) and `CoManagedEntity` |
| `Operation` | Callable function with input, output, and in/out variables | Invoked via API (synchronously or asynchronously) |
| `Capability` | Declares that an asset can do something | Used in capability-based planning |
| `BasicEventElement` | Describes an event source | Direction, state, observed element, and broker/topic hints |

#### References and Keys

The metamodel distinguishes:

- **`ModelReference`**: points to an element inside an AAS environment through a chain of **keys** (for example `AssetAdministrationShell` → `Submodel` → `SubmodelElementCollection` → `Property`).
- **`ExternalReference`**: points outside the AAS model, typically with a single `GlobalReference` key holding an IRI or IRDI. Semantic IDs are usually external references.

#### Metamodel Class Overview

```mermaid
classDiagram
    class Referable {
        +idShort
        +displayName
        +description
    }
    class Identifiable {
        +id
        +administration
    }
    class HasSemantics {
        +semanticId
        +supplementalSemanticIds
    }
    class Qualifiable {
        +qualifiers
    }
    class AssetAdministrationShell {
        +assetInformation
        +derivedFrom
        +submodels
    }
    class AssetInformation {
        +assetKind
        +globalAssetId
        +specificAssetIds
        +assetType
    }
    class Submodel {
        +kind
        +submodelElements
    }
    class SubmodelElement
    class Property {
        +valueType
        +value
    }
    class SubmodelElementCollection
    class Operation
    class BasicEventElement
    class ConceptDescription {
        +embeddedDataSpecifications
    }
    Referable <|-- Identifiable
    Identifiable <|-- AssetAdministrationShell
    Identifiable <|-- Submodel
    Identifiable <|-- ConceptDescription
    Referable <|-- SubmodelElement
    HasSemantics <|-- SubmodelElement
    Qualifiable <|-- SubmodelElement
    SubmodelElement <|-- Property
    SubmodelElement <|-- SubmodelElementCollection
    SubmodelElement <|-- Operation
    SubmodelElement <|-- BasicEventElement
    AssetAdministrationShell --> AssetInformation
    AssetAdministrationShell --> Submodel : references
    Submodel --> SubmodelElement : contains
    SubmodelElement ..> ConceptDescription : semanticId
```

The UML above is simplified. The normative metamodel contains additional classes (for example data element hierarchies, value types, and the security-related attributes handled in a separate part).

### Semantics: Making Data Self-Describing

The `semanticId` is what makes an AAS more than a structured JSON file. A consumer that does not know a vendor's naming can still look up the concept.

- A `semanticId` is typically an **IRDI** (International Registration Data Identifier, as used by ECLASS and IEC CDD) or an **IRI** (used by IDTA submodel templates).
- A **ConceptDescription** stores the definition of a concept in the AAS environment. With the IEC 61360 data specification, it contains a preferred name, short name, definition, data type, unit, and optional value list.
- Dictionaries are authoritative. ConceptDescriptions in a shell are copies or excerpts, and the dictionary remains the source of truth.

**Example:** A `ConceptDescription` for a manufacturer name concept (illustrative content)

```json
{
  "modelType": "ConceptDescription",
  "id": "0173-1#02-AAO677#002",
  "idShort": "ManufacturerName",
  "embeddedDataSpecifications": [{
    "dataSpecification": {
      "type": "ExternalReference",
      "keys": [{"type": "GlobalReference",
                "value": "https://admin-shell.io/DataSpecificationTemplates/DataSpecificationIec61360/3/0"}]
    },
    "dataSpecificationContent": {
      "modelType": "DataSpecificationIec61360",
      "preferredName": [{"language": "en", "text": "manufacturer name"}],
      "dataType": "STRING",
      "definition": [{"language": "en", "text": "legally valid name of the manufacturer"}]
    }
  }]
}
```

The IRDI, the data-specification IRI, and the field names above follow common AAS usage. Confirm them against the dictionary entry and the data-specification template version you use.

### Submodel Templates

A **submodel template** is a reusable, standardized definition of a submodel's structure, semantic IDs, and cardinalities. Templates are published by IDTA (and partner organizations) so that, for example, every manufacturer's digital nameplate has the same structure.

| Template (examples) | Typical content |
| --- | --- |
| Digital Nameplate | Manufacturer name, product designation, serial number, year of construction, markings |
| Contact Information | Addresses and communication channels of responsible parties |
| Technical Data | General, product classification, technical properties, further information |
| Handover Documentation | Manuals, certificates, and declarations, with document classification |
| Time Series Data | Metadata and segments for measured series |
| Hierarchical Structures (Bill of Material) | Entity-based structure of an asset and its parts |
| Carbon Footprint | Product carbon footprint data for product passports and reporting |
| Asset Interface Description / Mapping Configuration | Interface bindings for connecting OT data sources to AAS elements |

IDTA numbers and versions for each template change over time. Consult the IDTA submodel template repository for current identifiers [Unverified: current version numbers].

Templates commonly use **qualifiers** to express constraints. Frequently seen qualifier types include cardinality (`One`, `ZeroToOne`, `ZeroToMany`, `OneToMany`), allowed `idShort` patterns, example values, and initial values. Conforming instances set the submodel's `semanticId` to the template's identifier, which allows automated conformance checks.

### Serialization and Exchange

#### Formats

| Format | Use |
| --- | --- |
| **JSON** | Dominant in web and cloud integration. Normative JSON schema available |
| **XML** | Enterprise and tooling exchange. Normative XSD |
| **RDF** | Semantic web and linked-data use |
| **AASX** | A package (ZIP-based, following the Open Packaging Conventions) that bundles AAS serializations with supplementary files such as PDFs, images, and certificates |

An AASX package contains an origin part that points to the serialized AAS environment, plus any referenced files. It is the usual file-based format for exchanging a twin (a "type 1" style exchange) between companies or tools.

#### Type 1 / 2 / 3 Classification

Earlier AAS publications describe three conceptual deployment types:

| Type | Description |
| --- | --- |
| Type 1 | Passive, file-based AAS (an AASX or serialized file) |
| Type 2 | Reactive AAS served at runtime through an API (HTTP/REST, or other bindings) |
| Type 3 | Proactive AAS that participates in autonomous interactions using an Industrie 4.0 language (bidding, negotiation) |

Type 3 remains primarily a research and pilot topic [Inference: production adoption is limited compared with types 1 and 2].

**Example:** A minimal instance AAS environment (JSON serialization)

```json
{
  "assetAdministrationShells": [{
    "modelType": "AssetAdministrationShell",
    "id": "https://example.com/ids/aas/pump-07-sn-000123",
    "idShort": "Pump07",
    "assetInformation": {
      "assetKind": "Instance",
      "globalAssetId": "https://example.com/ids/asset/pump-07-sn-000123",
      "specificAssetIds": [{"name": "serialNumber", "value": "000123"}],
      "assetType": "https://example.com/ids/type/cp200"
    },
    "derivedFrom": {
      "type": "ModelReference",
      "keys": [{"type": "AssetAdministrationShell",
                "value": "https://example.com/ids/aas/cp200-type"}]
    },
    "submodels": [
      {"type": "ModelReference",
       "keys": [{"type": "Submodel",
                 "value": "https://example.com/ids/sm/nameplate/pump-07"}]},
      {"type": "ModelReference",
       "keys": [{"type": "Submodel",
                 "value": "https://example.com/ids/sm/operational-data/pump-07"}]}
    ]
  }],
  "submodels": [
    {
      "modelType": "Submodel",
      "id": "https://example.com/ids/sm/nameplate/pump-07",
      "idShort": "DigitalNameplate",
      "kind": "Instance",
      "semanticId": {"type": "ExternalReference",
                     "keys": [{"type": "GlobalReference",
                               "value": "https://admin-shell.io/idta/nameplate/3/0/Nameplate"}]},
      "submodelElements": [
        {"modelType": "Property", "idShort": "SerialNumber",
         "valueType": "xs:string", "value": "000123"},
        {"modelType": "Property", "idShort": "YearOfConstruction",
         "valueType": "xs:string", "value": "2025"}
      ]
    },
    {
      "modelType": "Submodel",
      "id": "https://example.com/ids/sm/operational-data/pump-07",
      "idShort": "OperationalData",
      "kind": "Instance",
      "submodelElements": [
        {"modelType": "SubmodelElementCollection", "idShort": "Bearing",
         "value": [
           {"modelType": "Property", "idShort": "Temperature",
            "valueType": "xs:double", "value": "61.4",
            "qualifiers": [{"type": "Unit", "valueType": "xs:string", "value": "degC"}]},
           {"modelType": "Property", "idShort": "VibrationRms",
            "valueType": "xs:double", "value": "2.3"}
         ]}
      ]
    }
  ]
}
```

Notes: values are serialized as strings together with their `valueType`. The nameplate IRI and the `Unit` qualifier are illustrative, and real deployments should use the semantic IDs of the template and unit vocabulary they adopt.

### Runtime Interfaces (Part 2 API)

#### Service Landscape

The API specification separates repositories that hold shells, submodels, and concept descriptions, registries that map identifiers to endpoints, and discovery services that locate identifiers from other identifiers. The published API set covers registry, repository, and single-instance service specifications for shells and submodels, plus discovery and concept description repository services. Earlier API releases also listed an AASX file server service, so check whether your target release still includes it. [industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2024/06/IDTA-01002-3-0-2_SpecificationAssetAdministrationShell_Part2_API.pdf)[github](https://github.com/admin-shell-io/aas-specs-api)

| Service | Function |
| --- | --- |
| **AAS Service** | Operations on a single AAS (asset information, submodel references) |
| **Submodel Service** | Operations on a single submodel and its elements |
| **AAS Repository** | Hosts many shells (create, read, update, delete) |
| **Submodel Repository** | Hosts many submodels |
| **Concept Description Repository** | Hosts ConceptDescriptions |
| **AAS Registry** | Maps AAS IDs to descriptors containing endpoint URLs |
| **Submodel Registry** | Maps submodel IDs to endpoint URLs |
| **Discovery Service** | Maps asset identifiers (for example serial numbers or global asset IDs) to AAS IDs |

The API specification defines **service profiles** (for example Full, Read, and Minimal Read profiles), which let an implementation declare which subset of operations it supports. A conformance claim is expressed by profile.

#### Typical Lookup Flow

```mermaid
sequenceDiagram
    participant C as Consumer
    participant D as Discovery Service
    participant R as AAS Registry
    participant S as Submodel Registry
    participant P as AAS / Submodel Repository

    C->>D: GET /lookup/shells?assetIds=(encoded global asset ID)
    D-->>C: AAS ID list
    C->>R: GET /shell-descriptors/(encoded AAS ID)
    R-->>C: Descriptor with AAS endpoint and submodel descriptors
    C->>S: GET /submodel-descriptors/(encoded submodel ID)
    S-->>C: Submodel endpoint URL
    C->>P: GET submodel $value with access token
    P-->>C: Submodel data
```

The consumer starts from a physical identifier (for example a scanned QR code), resolves it to an AAS identifier, finds the endpoint, and then reads data directly from the owning repository.

#### Endpoint Conventions

Path and query details below follow the HTTP/REST API of the v3 series. Verify against the OpenAPI files of the release you implement.

| Operation | Path pattern (illustrative) |
| --- | --- |
| List shells | `GET /shells` |
| Read one shell | `GET /shells/{aasIdentifier}` |
| List submodel references of a shell | `GET /shells/{aasIdentifier}/submodel-refs` |
| Read a submodel | `GET /submodels/{submodelIdentifier}` |
| Read values only | `GET /submodels/{submodelIdentifier}/$value` |
| Read an element by path | `GET /submodels/{submodelIdentifier}/submodel-elements/{idShortPath}` |
| Write a value | `PATCH /submodels/{submodelIdentifier}/submodel-elements/{idShortPath}/$value` |
| Invoke an operation (sync) | `POST .../submodel-elements/{idShortPath}/invoke` |
| Invoke an operation (async) | `POST .../invoke-async`, then poll the operation status and result paths |
| Shell descriptors | `GET /shell-descriptors` |
| Discovery | `GET /lookup/shells?assetIds=...` |
| Service description | `GET /description` |

Conventions that matter in practice:

- **Identifier encoding:** identifiers in path segments are **base64url-encoded** (without padding), because AAS IDs are IRIs that contain slashes and colons.
- **Content modifiers:** `level` (`deep` or `core`) controls nesting depth, `extent` (`withBlobValue` or `withoutBlobValue`) controls blob inclusion, and suffixes such as `$value`, `$metadata`, `$reference`, and `$path` select alternative representations.
- **Paging:** list operations accept `limit` and `cursor` and return a result array plus paging metadata with the next cursor.
- **Serialization:** the `$value` representation omits type metadata and returns a compact JSON view, well suited to dashboards and polling.

**Example:** read a whole submodel's values using computed base64url identifiers

```bash
BASE=https://aas.example.com/api/v3.0
SM_ID=aHR0cHM6Ly9leGFtcGxlLmNvbS9pZHMvc20vb3BlcmF0aW9uYWwtZGF0YS9wdW1wLTA3

curl -sS -H "Authorization: Bearer $TOKEN" \
  "$BASE/submodels/$SM_ID/\$value"
```

**Output**

```json
{
  "Bearing": {
    "Temperature": 61.4,
    "VibrationRms": 2.3
  }
}
```

**Example:** resolve an asset to a shell through the discovery service

```bash
DISCOVERY=https://discovery.example.com/api/v3.0
ASSET_LINK=eyJuYW1lIjoiZ2xvYmFsQXNzZXRJZCIsInZhbHVlIjoiaHR0cHM6Ly9leGFtcGxlLmNvbS9pZHMvYXNzZXQvcHVtcC0wNy1zbi0wMDAxMjMifQ

curl -sS "$DISCOVERY/lookup/shells?assetIds=$ASSET_LINK"
```

**Output**

```json
{
  "paging_metadata": {},
  "result": [
    "https://example.com/ids/aas/pump-07-sn-000123"
  ]
}
```

The query value is the base64url encoding of the JSON object `{"name":"globalAssetId","value":"https://example.com/ids/asset/pump-07-sn-000123"}`. Output shapes are illustrative, and exact response envelopes vary by service profile and implementation.

**Example:** Python client that encodes identifiers correctly

```python
import base64
import requests

BASE = "https://aas.example.com/api/v3.0"

def b64url(s: str) -> str:
    return base64.urlsafe_b64encode(s.encode("utf-8")).decode("ascii").rstrip("=")

def read_submodel_values(submodel_id: str, token: str) -> dict:
    url = f"{BASE}/submodels/{b64url(submodel_id)}/$value"
    r = requests.get(url, headers={"Authorization": f"Bearer {token}"}, timeout=5)
    r.raise_for_status()
    return r.json()

def write_property(submodel_id: str, id_short_path: str, value, token: str) -> None:
    url = f"{BASE}/submodels/{b64url(submodel_id)}/submodel-elements/{id_short_path}/$value"
    r = requests.patch(url, json=value,
                       headers={"Authorization": f"Bearer {token}"}, timeout=5)
    r.raise_for_status()

data = read_submodel_values("https://example.com/ids/sm/operational-data/pump-07", TOKEN)
print(data["Bearing"]["Temperature"])
```

`TOKEN` comes from your identity provider. Retry only idempotent calls, and set explicit timeouts.

### Building Shells Programmatically

**Example:** create an AAS with the open-source BaSyx Python SDK and export JSON (class and function names follow the v3-aligned SDK and can differ between SDK versions)

```python
from basyx.aas import model
from basyx.aas.adapter.json import write_aas_json_file

temp = model.Property(
    id_short="Temperature",
    value_type=model.datatypes.Double,
    value=61.4,
)
bearing = model.SubmodelElementCollection(id_short="Bearing", value=(temp,))

operational = model.Submodel(
    id_="https://example.com/ids/sm/operational-data/pump-07",
    id_short="OperationalData",
    submodel_element=(bearing,),
)

aas = model.AssetAdministrationShell(
    id_="https://example.com/ids/aas/pump-07-sn-000123",
    id_short="Pump07",
    asset_information=model.AssetInformation(
        asset_kind=model.AssetKind.INSTANCE,
        global_asset_id="https://example.com/ids/asset/pump-07-sn-000123",
    ),
    submodel={model.ModelReference.from_referable(operational)},
)

store = model.DictObjectStore([aas, operational])
with open("pump07.json", "w", encoding="utf-8") as f:
    write_aas_json_file(f, store)
```

### Integrating OT Data into Digital Twins

#### What the AAS Is and Is Not

The AAS is an **information model plus access interfaces**. It is not a time-series database, not a real-time control bus, and not a message broker. Live process values should continue to flow over OT-appropriate protocols, and the AAS should describe, index, and expose them.

#### Integration Patterns

| Pattern | Description | Best For |
| --- | --- | --- |
| **Static metadata twin** | AAS holds nameplate, documentation, and certificates. Data is updated on change | Product passports, handover, catalogs |
| **Synchronized values** | A bridge writes selected process values into Property elements periodically or on change | Dashboards, low-rate status (seconds to minutes) |
| **Linked data** | A `File` or `ReferenceElement` points to a historian or time-series endpoint. The Time Series Data template describes segments | Historical analytics at scale |
| **Interface-described virtual twin** | Interface-description submodels declare protocol bindings, and a runtime reads the device on demand | Uniform access to heterogeneous devices |
| **Event-driven push** | Changes published to MQTT or Kafka topics, with the AAS (via `BasicEventElement` descriptors and implementation support) announcing the event sources | Reactive architectures, multi-consumer fan-out |
| **Write-back (command)** | Operations or property writes routed to a validated executor in the control zone | Recipe and parameter updates under strict control |

```mermaid
flowchart LR
    subgraph OT[Plant / OT Zone]
        PLC[PLC or Device]
        OPC[OPC UA Server]
        MQ[MQTT Broker]
    end
    subgraph EDGE[Edge Runtime]
        BR[Data Bridge<br/>interface description + mapping]
        TS[(Time-Series Store)]
        SUB[Submodel Service]
    end
    subgraph IT[IT / Cloud Zone]
        REPO[AAS and Submodel Repositories]
        REG[AAS Registry and Discovery]
        APP[Analytics / Twin Applications]
    end
    PLC --> OPC
    PLC --> MQ
    OPC --> BR
    MQ --> BR
    BR --> SUB
    BR --> TS
    SUB --> REPO
    REPO --> REG
    REG --> APP
    REPO --> APP
    TS -. linked segment .-> APP
```

#### Mapping OT Protocols to AAS Elements

| Source Protocol | What It Provides | Mapping to AAS |
| --- | --- | --- |
| **OPC UA** (a client/server and pub/sub industrial standard with a typed address space) | Variables with data type, engineering unit, timestamp, and status code | Variable → `Property`; `EngineeringUnits` → unit qualifier or data specification; `StatusCode` → quality property or qualifier; Methods → `Operation` |
| **MQTT with Sparkplug B** (a topic and protobuf payload convention with birth and death messages) | Named metrics with timestamps and datatypes | Metric → `Property`; birth certificate → structure discovery; device lifecycle → status property or event |
| **Modbus / S7 / EtherNet/IP** | Register or tag reads with no inherent metadata | Mapping configuration supplies names, scaling, and units |
| **Historians / SQL** | Stored time series | Linked segment in a Time Series Data submodel |

An OPC UA companion specification for the AAS exists and defines how shells and submodels can be exposed inside an OPC UA address space. Its exact coverage and maturity relative to the IDTA v3 metamodel should be verified for your target version [Unverified].

#### Synchronization Quality

Let the asset state be $x(t)$, the twin's stored value be $\hat{x}(t)$, and the time of the most recent update be $t_u$. The **staleness** of a twin value is:

$$\tau(t) = t - t_u$$

For periodic synchronization with period $T_p$ and end-to-end latency $L$ (sampling, transport, processing, write), the worst-case staleness is:

$$\tau_{\max} = T_p + L$$

For report-by-exception synchronization with a deadband $\delta$ (an update is sent only when $|x(t) - \hat{x}(t)| > \delta$), the value error is bounded by $\delta$ while updates are delivered. Message loss, delay, or a disconnected bridge removes that bound, so the twin should expose a **quality** or **last-update timestamp** property and treat values older than a chosen limit as uncertain.

#### Request Load Estimate

If a consumer polls $N$ individual properties at frequency $f$ using single-element reads, the request rate is:

$$R = N \cdot f$$

**Example:** 2,000 properties at 1 Hz read individually gives 2,000 requests per second. Reading 100 submodels of 20 properties each through `$value` at 1 Hz gives 100 requests per second for the same data. For higher rates, use event-driven delivery or a streaming path instead of polling the AAS API. Verify implementation limits by load test.

#### Interface Description and Mapping

Two IDTA submodel templates support connecting OT data sources declaratively:

- **Asset Interface Description**: describes the asset's own interfaces (endpoint, protocol binding, security, properties, actions) in a form aligned with W3C Web of Things Thing Descriptions.
- **Asset Interface Mapping Configuration**: maps interface properties to AAS submodel elements, so that a runtime can keep them synchronized.

This avoids hard-coding protocol access in each twin application. Template maturity and runtime support differ between products [Unverified].

#### Events

The metamodel describes event sources with `BasicEventElement` (observed element, direction, state, message topic, and broker reference, plus minimum and maximum intervals). The wire format of event messages is a matter for the interface specification or implementation. Some open-source AAS servers provide MQTT eventing for element changes, but topic structure and payloads are implementation-specific [Unverified: check your server's documentation]. For interoperable event exchange, standardize topics and payload schemas in your own architecture.

### Digital Twin Architecture with AAS

#### Layered View

| Layer | Responsibility | Typical Technology |
| --- | --- | --- |
| Acquisition | Read field data | OPC UA, Modbus, PROFINET gateways, Sparkplug B |
| Transport | Move data reliably | MQTT, Kafka, AMQP |
| Twin information | Identity, structure, semantics | AAS repository, submodels, registry |
| Twin data stores | History and large artifacts | Time-series databases, object storage, AASX file storage |
| Twin services | Analytics, simulation, rules | Stream processors, simulators, ML services |
| Applications | Human and machine consumers | Dashboards, MES/ERP integration, marketplaces, product passports |

#### Type Twin to Instance Twin

```mermaid
flowchart TB
    T[Type AAS<br/>assetKind = Type<br/>datasheet, docs, certificates]
    I1[Instance AAS SN-000123<br/>derivedFrom = Type AAS]
    I2[Instance AAS SN-000124<br/>derivedFrom = Type AAS]
    O1[Operational submodels<br/>live or periodic values]
    O2[Operational submodels<br/>live or periodic values]
    T --> I1
    T --> I2
    I1 --> O1
    I2 --> O2
```

Type-level information lives once. Instance shells add serial-number-specific data such as commissioning records, calibration results, maintenance history, and operating data.

#### Lifecycle Usage

| Phase | Twin Content Added |
| --- | --- |
| Design | Requirements, CAD references, simulation model references |
| Production | Bill of material, process data, quality records, carbon footprint inputs |
| Delivery | Digital nameplate, handover documentation, certificates |
| Operation | Operating data, configuration, alarms, maintenance records |
| Service | Repair history, spare-part relations, software versions |
| End of life | Material composition, recycling information, product passport data |

#### Composite and Hierarchical Twins

Use `Entity` elements (with `SelfManagedEntity` for parts that have their own shell) and `RelationshipElement` links to express "a line contains stations, which contain drives". A parent twin aggregates child twins by reference, which avoids duplicating child data and preserves ownership boundaries.

### Cross-Company Exchange and Data Spaces

AAS interoperability is most valuable when different organizations exchange twin data.

- **Discovery and registry:** a shared registry pattern lets partners find the right shell endpoint from a product identifier. The Catena-X automotive network standardizes a Digital Twin Registry that builds on the AAS registry and discovery services, and its certification references specific service profiles of those specifications. [github](https://catenax-ev.github.io/docs/standards/CX-0002-DigitalTwinsInCatenaX)
- **Sovereign data sharing:** data spaces pair AAS endpoints with connectors that enforce usage policies and identity (for example Eclipse Dataspace Components). The AAS provides the data model, and the connector controls access and contracts.
- **Product passports:** regulatory requirements for product-level information (batteries, electronics, textiles) drive use of AAS submodels such as carbon footprint and material composition [Inference: adoption pace varies by sector and regulation timelines].
- **Identifier strategy:** use stable, resolvable IRIs you control, and avoid embedding meaning (such as a customer name) in IDs.

### Security

#### Threats Specific to Twins

| Threat | Consequence |
| --- | --- |
| Unauthorized read of twin data | Exposure of process parameters, supply chain, intellectual property |
| Unauthorized write to properties or operations | Manipulated setpoints, falsified records |
| Identifier spoofing | Consumers fetch data from a malicious endpoint |
| Tampered AASX packages | Falsified documentation or certificates |
| Excessive exposure of OT networks | Attack path from IT or cloud to control systems |

#### Controls

- **Transport security:** HTTPS with TLS 1.2 or later (preferably 1.3), and mutual TLS for service-to-service calls.
- **Authentication and authorization:** OAuth 2.0 / OpenID Connect bearer tokens are common for REST APIs [Inference: choice depends on the deployment]. The IDTA security part defines a metamodel for **access permission rules** (subjects, permitted operations, and object scopes down to individual submodels or elements), which a server implementation can enforce.
- **Fine-grained scoping:** separate read scopes (telemetry viewers) from write and operation scopes (configuration and command).
- **Package integrity:** digitally sign exchanged AASX packages or verify them by checksum through a trusted channel. The package format builds on a container standard that supports signatures [Unverified: tool support for signature verification varies].
- **Zone and conduit design (IEC 62443):** terminate device protocols inside the OT zone, publish only the required data through a controlled conduit, and keep write-back paths isolated and validated in the OT zone.
- **Least-privilege registries:** descriptor endpoints can reveal infrastructure. Restrict registry reads where needed.
- **Audit:** log accesses and changes to shells and submodels, especially operations and writes.

Do not route safety functions through an AAS service. Safety remains in certified controllers and safety networks.

### Implementation Ecosystem

| Tool / Project | Type | Notes |
| --- | --- | --- |
| **Eclipse BaSyx** | Open-source AAS middleware and SDKs | Components for repositories, registries, and clients in several languages. Verify which AAS version each component supports |
| **AASX Package Explorer** | Desktop editor | Create, inspect, and validate shells and AASX packages |
| **FA³ST Service** | Open-source AAS server | Java-based, with pluggable asset connections for OT protocols |
| **Eclipse Tractus-X Digital Twin Registry** | Registry implementation | Used in the Catena-X ecosystem |
| **Eclipse Ditto** | Generic digital twin framework | Not AAS-native, but often used in IoT twin architectures alongside AAS |
| **Vendor platforms** | Commercial AAS support | Siemens, Bosch, Beckhoff, Phoenix Contact, and others provide AAS features in their portfolios. Capabilities differ |
| **Validation tools** | Schema and semantic checkers | Validate against the JSON/XML schemas of the targeted release |

Ecosystem status changes quickly. Check each project's supported AAS version and conformance statements before selecting it [Unverified: current version support matrix].

### Comparison with Related Twin Models

| Attribute | AAS | W3C WoT Thing Description | DTDL (Azure Digital Twins) | NGSI-LD | OPC UA Information Model |
| --- | --- | --- | --- | --- | --- |
| Origin | Industrie 4.0 (IDTA, IEC 63278) | W3C | Microsoft | ETSI | OPC Foundation |
| Main focus | Asset lifecycle information, semantics, interoperability | Interface description for things | Twin graph modeling in a specific platform | Context information and linked data (smart cities, IoT) | Live typed data and services on devices and servers |
| Identity and semantics | Global IDs, semantic IDs, dictionaries | JSON-LD vocabularies | Models with DTMI identifiers | Linked-data URIs | Node IDs within namespaces |
| Runtime interface | HTTP/REST (API spec), OPC UA mapping | Protocol bindings | Platform APIs | REST API | Binary or pub/sub protocol |
| Cross-company exchange | Designed for it (AASX, registries, dataspaces) | Interface-level only | Mostly within a platform | Within brokers and federations | Typically within plant or cell |

These models are complementary. OPC UA supplies live access on the machine. WoT-style descriptions (and the AAS interface-description template derived from them) describe how to reach data. The AAS provides the cross-lifecycle, cross-company digital representation.

### Performance and Scalability

- **Shell count:** registries and discovery services must scale with product instances (potentially millions for serialized products). Choose implementations with indexed storage and paging.
- **Payload size:** keep submodels focused. Use `level=core`, `extent=withoutBlobValue`, and `$value` views when reading. Store large documents as files.
- **High-rate signals:** keep waveforms and high-frequency streams out of properties. Publish them through a streaming or time-series path, and reference them from the twin.
- **Write frequency:** frequent writes to properties can overload repositories not designed for telemetry. Buffer, downsample, or aggregate at the bridge.
- **Caching:** cache registry lookups and type-level data, which change rarely. Respect staleness limits for operational data.
- **Consistency:** AAS repositories do not provide multi-element transactions by default [Unverified: implementation-specific]. Design updates that tolerate partial application.

### Governance and Versioning

- **Model governance:** treat submodel templates and ConceptDescriptions as managed artifacts, with owners, reviews, and version control.
- **Semantic stability:** do not change the meaning of a `semanticId`. Introduce a new ID for a changed meaning.
- **Template versions:** record the template version in the submodel's semantic ID and administration data, and keep readers tolerant of additive changes.
- **Specification versions:** pin the AAS release you implement (metamodel and API), and plan migrations between major versions (for example from the older 2.x models to 3.x, which changed serialization and APIs).
- **Identifier policy:** define how IDs are minted, who owns the namespace, and how they are resolved.
- **Testing:** validate serializations against schemas, test API conformance by service profile, and run interoperability tests with a second implementation.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the AAS as a real-time data bus | Latency, overload, stale values | Use streaming or OT protocols for live data. The AAS describes and indexes |
| Missing or invented `semanticId` values | Data cannot be interpreted across parties | Use dictionary IDs and IDTA templates. Register custom concepts properly |
| Copying vendor tag names into `idShort` without semantics | Unreadable, non-interoperable twin | Map tags to standardized concepts |
| Ignoring units and quality | Wrong analytics and decisions | Carry unit and quality data. Validate ranges |
| Forgetting base64url encoding of path identifiers | 400 or 404 errors from services | Encode IDs with URL-safe base64 without padding |
| Mixing AAS release versions | Schema and API incompatibilities | Pin versions. Verify vendor conformance |
| One giant submodel | Slow reads, hard access control | Split by aspect and by update frequency |
| Exposing write operations broadly | Safety and security risk | Separate scopes, validate in OT zone, keep safety independent |
| Embedding large binaries in `Blob` | Bloated payloads | Use `File` with external storage or AASX |
| Unstable IDs (changing on redeploy) | Broken references, registry drift | Mint persistent IDs tied to the asset |
| Assuming all tools support all profiles | Integration failures | Check service profiles and conformance claims |

Behavior, defaults, and supported features differ between AAS specification versions, servers, and SDKs. Verify against the documentation of the exact versions you deploy.

### End-to-End Design Checklist

1. Define the twin's purpose (documentation, monitoring, prediction, exchange), which drives model scope and update rate.
2. Choose an identifier scheme for assets, shells, and submodels, and decide type versus instance shells.
3. Select submodel templates (nameplate, technical data, time series, and so on), and model custom aspects as new submodels with real semantic IDs.
4. Register or reuse ConceptDescriptions with units and data types.
5. Select the AAS release (metamodel and API versions) and confirm tool support.
6. Design the OT data path: which values go into properties, which are linked, and which are streamed. Define sampling, deadbands, and staleness limits.
7. Implement a bridge using interface descriptions and mappings where possible, and carry quality and timestamps.
8. Deploy repositories, registry, and discovery with paging, backups, and monitoring.
9. Secure transport and access, scope write operations, and respect zone and conduit boundaries.
10. Exchange data with partners through AASX or API endpoints, and use data-space connectors where sovereignty controls are needed.
11. Test schema validity, API conformance by profile, failure modes (bridge loss, registry outage), and version migration.
12. Establish model governance, change control, and lifecycle processes for template and ID changes.

**Key Points**

- A digital twin is a connected digital representation of an asset. The AAS is the standardized, IEC 63278-aligned way to structure that representation for industrial interoperability.
- The AAS is composed of a shell (identity and index), submodels (aspects), and typed submodel elements, with `semanticId` links to shared dictionaries that make data machine-interpretable.
- The IDTA specification series divides the work into a metamodel, APIs, data specifications, security, and a package format. The release bundle you target defines the exact versions.
- Runtime access uses repositories, registries, and discovery services through an HTTP/REST API with base64url-encoded identifiers, paging, and content modifiers.
- Live OT data should keep flowing through OT-appropriate protocols. The AAS holds metadata, selected values, and links, and interface-description submodels help bind OT sources to twin elements.
- Synchronization quality depends on period, latency, and deadband. Expose timestamps and quality, and avoid polling high-rate data through the AAS API.
- Type shells and instance shells (`derivedFrom`) separate catalog-level knowledge from serial-number-level data across the asset lifecycle.
- Security needs TLS, scoped authorization, package integrity, and IEC 62443-style zone separation, with safety functions kept independent of twin services.

**Conclusion**

The Asset Administration Shell gives industrial digital twins a common structure: globally identified shells, modular submodels, and semantically anchored data elements. Combined with standardized APIs for repositories, registries, and discovery, it supports both file-based exchange (AASX) and runtime access across organizations. Its strengths lie in interoperability, lifecycle coverage, and semantic clarity. Its limits are equally important: it is not a real-time transport or a time-series store, and it depends on disciplined identifier, semantics, and version governance. In a practical industrial architecture, field protocols and messaging systems move the data, edge bridges add context and quality, and the AAS presents a consistent, secure, vendor-neutral twin to engineers, applications, and partners.

**Related Topics**

- IDTA submodel template catalog and authoring of custom submodel templates
- IEC 61360, ECLASS, and IEC CDD semantic dictionaries
- AASX package structure, signing, and validation
- AAS Part 2 service profiles and conformance testing
- Asset Interface Description and Mapping Configuration with W3C WoT Thing Descriptions
- OPC UA companion specification for the AAS and information-model mapping
- MQTT and Sparkplug B integration with AAS data bridges
- Kafka and streaming pipelines feeding twin data stores
- Time Series Data submodel design and historian integration
- Eclipse BaSyx, FA³ST Service, and AASX Package Explorer workflows
- Data spaces (Catena-X, Manufacturing-X) and Eclipse Dataspace Components
- Digital Product Passport data models and regulatory drivers
- ISO 23247 digital twin framework for manufacturing
- Simulation models, co-simulation, and model references in twins
- Capability-based engineering and Industrie 4.0 language (type 3 AAS)
- IEC 62443 zone-and-conduit design for twin infrastructure
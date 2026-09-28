## Asset Administration Shell (AAS) concepts


### Definition and Purpose

The Asset Administration Shell (AAS) is the standardized digital representation of a physical, technical, or organizational asset, defined by the Industrial Digital Twin Association (IDTA) and standardized internationally as IEC 63278. It functions as the technology-neutral interoperability layer for Digital Twins in Industrie 4.0: rather than each vendor exposing proprietary asset data through incompatible interfaces, the AAS gives every asset (a machine, a sensor, a product, a piece of software, or even an organizational unit) a common digital "shell" through which its data and functionality can be discovered, exchanged, and queried.

Within the RAMI 4.0 (Reference Architecture Model Industrie 4.0) framework, the AAS occupies the boundary between the physical asset and the digital/information layers — it is the formal mechanism by which an asset becomes an "I4.0 Component" (an asset plus its AAS).

### Core Metamodel

The structure of the AAS is specified by a metamodel. At the highest level, the AssetAdministrationShell class represents the entire AAS of an asset. It can include multiple submodels, represented by the Submodel class, each of which describes specific attributes of the asset. The individual attributes that make up a submodel — such as properties and files — are modeled by the abstract class SubmodelElement. [arxiv](https://arxiv.org/pdf/2609.17084)

**Key structural elements:**

- **Asset**: The physical or logical entity being represented (a pump, a PLC, a software license, a document, an organization).
- **AssetAdministrationShell (AAS)**: The digital shell itself — a container that references exactly one Asset and aggregates one or more Submodels. It carries its own globally unique identification.
- **Submodel**: A well-defined, self-contained information set describing one aspect of the asset (e.g., technical data, documentation, nameplate, maintenance history). A Submodel is defined as the representation of an aspect of an asset. [industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2026/07/IDTA-01005-3-2_SpecificationAssetAdministrationShell_Part5_PackageFileFormat.pdf)
- **SubmodelElement**: An element of a Submodel — the atomic or composite data unit inside a submodel. Common concrete types include: [industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2026/07/IDTA-01005-3-2_SpecificationAssetAdministrationShell_Part5_PackageFileFormat.pdf)
  - `Property` — a single key/value data point (e.g., `MaxRotationSpeed = 3000 rpm`)
  - `MultiLanguageProperty` — text values in multiple languages
  - `Range` — a min/max bound
  - `File` / `Blob` — embedded or referenced binary content
  - `SubmodelElementCollection` (SMC) — a nested, ordered/unordered grouping of elements
  - `SubmodelElementList` (SML) — an ordered, homogeneously typed list
  - `Entity` — represents a sub-part or composed component with its own asset reference
  - `Operation` — an invocable function exposed by the asset (input/output/inoutput variables)
  - `ReferenceElement`, `RelationshipElement` — links between elements or between assets
  - `Capability`, `Event` — descriptive and eventing constructs

**Submodel Templates**: A Submodel Template is a template for the representation of an aspect of an asset, published by IDTA as a standardized, reusable schema (identified by a `semanticId`) so that different manufacturers populate the same aspect (e.g., "Digital Nameplate") in a structurally identical, machine-interpretable way. [industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2026/07/IDTA-01005-3-2_SpecificationAssetAdministrationShell_Part5_PackageFileFormat.pdf)

### Identification and Semantics

Every AAS, Submodel, and (optionally) SubmodelElement carries a globally unique **identifier (ID)**, typically an IRI. An identifier is identity information that unambiguously distinguishes one entity from another one in a given domain, with specific identifier schemes such as UUID or GS1 identifiers commonly used. [industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2026/07/IDTA-01005-3-2_SpecificationAssetAdministrationShell_Part5_PackageFileFormat.pdf)

Semantic unambiguity is achieved through `semanticId` references, which point to an external semantic definition (an ECLASS class, an IEC CDD entry, or an IEC 61360 data element specification). This is what allows an `Property` labeled `"MaxTemp"` in one AAS to be machine-matched to a `"MaxTemp"` property in another AAS from a different vendor, even if the local `idShort` strings differ.

### Standardized Document Series (IDTA Specification Parts)

The AAS specification is published by IDTA as a modular series, current major version 3.2 (July 2026):

| Part | Title | Scope |
| --- | --- | --- |
| Part 1 | Metamodel | Defines a metamodel for specifying information of an AAS and its submodels, exchange format, identifiers, access control, and mappings to XML, JSON, RDF, AutomationML, and OPC UA |
| Part 2 | Application Programming Interfaces | Defines classes and attributes for payload of API operations and query language, and mapping rules for serialization formats |
| Part 3a | Data Specification Template — IEC 61360 | Defines how data specification templates are used in combination with the metamodel |
| Part 5 | Package File Format (AASX) | Defines the ZIP-based AASX container format for exchanging an AAS and its submodels as a portable file |

[Unverified] The exact scope boundaries of later-numbered parts (e.g., security profiles, discovery services) may have shifted between v3.1 and v3.2; consult the current IDTA GitHub repository for the authoritative part list at implementation time.

### Serialization and Exchange Formats

An AAS can be serialized in multiple interoperable formats without loss of semantic meaning:

- **XML** — schema-validated, historically the reference serialization
- **JSON** — the dominant format for REST API payloads and web-native tooling
- **RDF/OWL** — enables Linked Data and semantic-web style querying (SPARQL)
- **AutomationML (AML)** — used for engineering-tool interchange
- **OPC UA Information Model** — maps AAS concepts onto OPC UA nodes for live runtime access
- **AASX** — a ZIP-based package format bundling the AAS, its submodels, and referenced files (documents, images, 3D models) into a single portable, offline-transferable artifact — conceptually similar to how DOCX bundles XML and media inside a ZIP container.

### Access Patterns: File-Based vs. API-Based

There are two operational modes for consuming an AAS:

1. **Type 1 — Passive/Static AAS**: Distributed as an AASX file (e.g., shipped alongside physical hardware or downloaded from a manufacturer portal). No live connection to the running asset; useful for engineering-time data (nameplate, technical data, manuals).
2. **Type 2/3 — Reactive/Interactive AAS**: Hosted by an **AAS Server/Repository** and exposed via the standardized REST/HTTP API (Part 2), allowing submodel values to be read and, for interactive shells, written or invoked in real time — reflecting live asset state (sensor values, operational parameters, triggered operations).

### Common Standardized Submodels

IDTA publishes and maintains a growing catalog of standardized submodel templates so cross-vendor tooling can rely on consistent structures:

- **Digital Nameplate** (IEC 61406) — manufacturer, serial number, and regulatory identification data
- **Technical Data** — a Generic Frame for Technical Data for Industrial Equipment in Manufacturing, providing a concise structure for product classifications, technical properties, and further information [industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2025/03/IDTA-02003_Generic-Frame-for-Technical-Data.pdf)
- **Handover Documentation** — associated manuals, certificates, and declarations of conformity
- **Contact Information**
- **Capability Description** — a recently formalized submodel (IDTA 02020, released April 2026) for describing what functional capabilities an asset offers, independent of how those capabilities are implemented
- **Carbon Footprint** — product carbon footprint data, increasingly linked to ESRS E1/CSRD sustainability reporting obligations
- **Hierarchical Structures (BOM)**
- **Asset Interfaces Description** — describes how to technically connect to the asset (protocol, endpoint, data mapping) to retrieve live values

[Inference] The Capability Description and Carbon Footprint submodels reflect a broader 2025–2026 trend of extending AAS coverage from purely technical/engineering data toward functional and sustainability/regulatory data, driven by EU digital product passport and CSRD requirements — this directional emphasis is reasonably well-supported by the publication cadence but the precise regulatory linkage details may evolve.

### Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560">
<text x="450" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a2e">AAS Structural Overview (svg_diagram)</text>

<rect x="40" y="230" width="140" height="100" rx="8" fill="#e8eef7" stroke="#3b5a8c" stroke-width="2" />
<text x="110" y="270" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a2e">Physical</text>
<text x="110" y="288" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a2e">Asset</text>
<text x="110" y="308" text-anchor="middle" font-size="11" fill="#555">(machine, sensor,</text>
<text x="110" y="322" text-anchor="middle" font-size="11" fill="#555">product...)</text>

<line x1="180" y1="280" x2="240" y2="280" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<text x="210" y="270" text-anchor="middle" font-size="10" fill="#555">represents</text>

<rect x="240" y="80" width="620" height="450" rx="10" fill="#fdf6e3" stroke="#b58900" stroke-width="2.5" />
<text x="550" y="108" text-anchor="middle" font-size="15" font-weight="bold" fill="#7a5c00">AssetAdministrationShell</text>
<text x="550" y="126" text-anchor="middle" font-size="11" fill="#7a5c00">(globally unique ID, Asset reference)</text>

<rect x="270" y="150" width="260" height="150" rx="6" fill="#e0f2e9" stroke="#2a7a52" stroke-width="1.5" />
<text x="400" y="172" text-anchor="middle" font-size="12" font-weight="bold" fill="#1a4d33">Submodel: Digital Nameplate</text>
<line x1="285" y1="185" x2="515" y2="185" stroke="#2a7a52" stroke-width="1" />
<text x="290" y="205" font-size="10" fill="#1a4d33">• Property: SerialNumber</text>
<text x="290" y="222" font-size="10" fill="#1a4d33">• Property: Manufacturer</text>
<text x="290" y="239" font-size="10" fill="#1a4d33">• MultiLanguageProperty: Name</text>
<text x="290" y="256" font-size="10" fill="#1a4d33">• File: manual.pdf</text>
<text x="290" y="273" font-size="10" fill="#1a4d33">semanticId → IEC 61406</text>
<text x="290" y="290" font-size="10" fill="#1a4d33">semanticId → ECLASS/IEC CDD</text>

<rect x="270" y="315" width="260" height="150" rx="6" fill="#e0e8f7" stroke="#2a4d7a" stroke-width="1.5" />
<text x="400" y="337" text-anchor="middle" font-size="12" font-weight="bold" fill="#12264d">Submodel: Technical Data</text>
<line x1="285" y1="350" x2="515" y2="350" stroke="#2a4d7a" stroke-width="1" />
<text x="290" y="370" font-size="10" fill="#12264d">• SMC: TechnicalProperties</text>
<text x="290" y="387" font-size="10" fill="#12264d"> • Property: MaxSpeed</text>
<text x="290" y="404" font-size="10" fill="#12264d"> • Range: OperatingTemp</text>
<text x="290" y="421" font-size="10" fill="#12264d">• Operation: CalibrateSensor</text>
<text x="290" y="438" font-size="10" fill="#12264d">• RelationshipElement</text>
<text x="290" y="455" font-size="10" fill="#12264d">semanticId → IEC 61360</text>

<rect x="560" y="150" width="270" height="315" rx="6" fill="#f7e0e8" stroke="#7a2a4d" stroke-width="1.5" />
<text x="695" y="172" text-anchor="middle" font-size="12" font-weight="bold" fill="#4d1226">Submodel: Asset Interfaces</text>
<line x1="575" y1="185" x2="815" y2="185" stroke="#7a2a4d" stroke-width="1" />
<text x="580" y="205" font-size="10" fill="#4d1226">• SML: InterfaceMetadata</text>
<text x="580" y="222" font-size="10" fill="#4d1226"> • Protocol: OPC UA</text>
<text x="580" y="239" font-size="10" fill="#4d1226"> • Endpoint: opc.tcp://...</text>
<text x="580" y="256" font-size="10" fill="#4d1226">• Entity: SubComponent</text>
<text x="580" y="273" font-size="10" fill="#4d1226">• Event: ThresholdExceeded</text>
<text x="580" y="290" font-size="10" fill="#4d1226">• Capability: Cooling</text>
<text x="580" y="330" font-size="11" fill="#7a2a4d" font-style="italic">Exchange / Access:</text>
<text x="580" y="350" font-size="10" fill="#4d1226">• AASX (ZIP package, Part 5)</text>
<text x="580" y="367" font-size="10" fill="#4d1226">• REST/HTTP API (Part 2)</text>
<text x="580" y="384" font-size="10" fill="#4d1226">• JSON / XML / RDF / AML</text>
<text x="580" y="401" font-size="10" fill="#4d1226">• OPC UA mapping</text>
<text x="580" y="425" font-size="10" fill="#4d1226">Type 1: passive file</text>
<text x="580" y="442" font-size="10" fill="#4d1226">Type 2/3: live-hosted, reactive</text>
</svg>

### Discovery and Registries

Beyond individual AAS instances, large-scale deployments use **AAS Registries** and **Submodel Registries** — index services that map identifiers to the network location (endpoint) of the actual AAS or Submodel instance, and **AAS/Submodel Repositories** that host the actual content and serve it via the standardized API. A separate **Discovery Service** allows lookup of AAS identifiers by asset-specific keys (e.g., asset ID, serial number) when the AAS identifier itself is not yet known — this three-tier separation (Discovery → Registry → Repository) is the standard pattern for scaling AAS infrastructure across a federated value network rather than a single vendor silo.

### Relationship to RAMI 4.0 and I4.0 Components

$$\text{I4.0 Component} = \text{Asset} + \text{AssetAdministrationShell}$$

Within RAMI 4.0's three axes (Layers, Life Cycle & Value Stream, Hierarchy Levels), the AAS is the artifact that carries information vertically across all layers (from Asset up to Business) and horizontally across all life-cycle phases (Type/Instance, from engineering through operation to decommissioning), making it the connective structure that operationalizes the abstract RAMI 4.0 reference architecture into concrete, exchangeable data.

### Simplified Sequence: Retrieving Submodel Data via API

```mermaid
sequenceDiagram
    participant Client as Client Application
    participant Reg as AAS Registry
    participant Repo as AAS/Submodel Repository
    participant Asset as Physical Asset (live)

    Client->>Reg: Lookup AAS by identifier
    Reg-->>Client: Return endpoint URL
    Client->>Repo: GET /shells/{aasId}/submodels/{submodelId}
    Repo->>Asset: (if Type 2/3) Query live value via OPC UA/MQTT
    Asset-->>Repo: Current sensor/state value
    Repo-->>Client: Submodel JSON payload (values + semanticIds)
```

### Governance and Standardization Body

The **Industrial Digital Twin Association (IDTA)**, headquartered in Frankfurt am Main, Germany, is the organization that maintains and publishes the AAS specification series and the growing library of standardized Submodel Templates, in coordination with Plattform Industrie 4.0. The core metamodel and terminology are internationally standardized as **IEC 63278** ("Asset Administration Shell for industrial applications"), with Part 1 covering the metamodel and structure.

**Key Points**

- The AAS is a standardized digital shell, not the digital twin itself in the narrow sense — it is the interoperable *information and communication interface* that makes cross-vendor Digital Twin exchange possible.
- The metamodel hierarchy is: Asset → AssetAdministrationShell → Submodel(s) → SubmodelElement(s).
- Semantic interoperability relies on `semanticId` references to external classification systems (ECLASS, IEC CDD, IEC 61360), not on matching human-readable labels.
- AASX is the offline package format (ZIP-based); the REST API (Part 2) is the live/online access mechanism.
- IDTA-published Submodel Templates (Digital Nameplate, Technical Data, Capability Description, Carbon Footprint, etc.) are what make submodels cross-vendor interoperable rather than merely locally structured.

**Related Topics**

- RAMI 4.0 (Reference Architecture Model Industrie 4.0) and the I4.0 Component concept
- OPC UA Information Modeling and OPC UA ↔ AAS mapping
- ECLASS and IEC 61360 semantic classification systems
- AASX Package Explorer and open-source AAS tooling (Eclipse BaSyx, FA³ST)
- Digital Product Passport and EU regulatory drivers for standardized asset data
- Submodel Template authoring and the IDTA template review/publication process
- AAS Registries, Repositories, and Discovery Services architecture patterns
- Semantic interoperability frameworks beyond AAS (e.g., NGSI-LD, W3C WoT Thing Description) for comparative study
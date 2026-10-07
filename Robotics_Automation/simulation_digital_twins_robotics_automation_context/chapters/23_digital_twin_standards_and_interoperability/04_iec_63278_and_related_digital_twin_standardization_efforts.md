## IEC 63278 and Related Digital Twin Standardization Efforts


### Overview

IEC 63278 is the international standard governing the **Asset Administration Shell (AAS)** — a standardized digital representation of an industrial asset intended to give uniform, secure access to that asset's information and services across its entire lifecycle. It is the direct outcome of Germany's Plattform Industrie 4.0 initiative, formalized and maintained jointly with the **Industrial Digital Twin Association (IDTA)**, and elevated to formal international standard status via IEC Technical Committee 65. IEC 63278-1:2023 defines the structure of a standardized digital representation of an asset, called Asset Administration Shell (AAS), giving uniform access to information and services. Its purpose is to enable two or more software applications to exchange information and to mutually use that exchanged information in a trusted and secure way, addressing interoperability across manufacturing enterprises rather than within a single vendor's ecosystem. [IEC](https://webstore.iec.ch/en/publication/65628)[IEC](https://webstore.iec.ch/en/publication/65628)

Where OPC UA governs runtime communication and AutomationML governs engineering-phase data exchange, the AAS occupies a distinct role: it is the **standardized "shell" wrapping an asset's digital twin data**, independent of which underlying protocol ultimately transports it. A single physical asset — a motor, a valve, a production line — has exactly one (or a well-defined set of) AAS instances that aggregate every digital fact known about it, structured so that any compliant tool can query, browse, and interpret that information without custom, per-vendor adapters.

### Key Points

- **IEC 63278-1** defines the core structure of the AAS: what an Asset Administration Shell *is*, as a container.
- The multiple parts of the IEC 63278 series detail structure, information models, definition of services and online interfaces, required security aspects, and communication languages, including mapping the contents of OPC UA and AutomationML models to the Asset Administration Shell. [iTech](https://standards.iteh.ai/catalog/standards/clc/3bee3f87-b0d9-4a59-8f28-04bbd8b38e4e/en-iec-63278-1-2024)
- **Submodels** are the mechanism by which domain-specific content (e.g., a digital nameplate, technical data, a bill of materials) is attached to an AAS instance.
- **Format-agnostic metamodel**: the specification defines a technology-neutral information metamodel in UML, which serves as the basis for deriving several exchange formats such as XML, JSON, RDF, AutomationML, and OPC UA information models. [Industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2023/06/IDTA-01001-3-0_SpecificationAssetAdministrationShell_Part1_Metamodel.pdf)
- **IDTA governance**: The IDTA maintains and publishes both the core metamodel specifications and a growing catalog of standardized **submodel templates** for specific use cases across industry.
- **Positioned as the Industry 4.0 "passport" layer**: AAS is increasingly referenced as the interoperability substrate for cross-organizational data spaces (e.g., Catena-X in automotive supply chains) and digital product passport initiatives.

### Architecture

#### Structural Hierarchy of the AAS

An AAS is a digital representation of a physical asset and consists of one or more submodels. Each submodel contains a structured set of submodel elements. Submodels, as well as their submodel elements, can either be a type or an instance. The AAS metamodel defines the possible elements for modeling an AAS: Asset, AssetAdministrationShell (AAS), Submodel (SM), SubmodelElementCollection (SMEC), Property, and SubmodelElement (SME). [Access Ditto Things from an Asset Administration Shell • Eclipse Ditto™ +2](https://eclipse.dev/ditto/2024-02-27-integrating-ditto-aas-basyx.html)

```mermaid
graph TD
    A[Asset - Physical/Digital/Intangible Entity] --> B[Asset Administration Shell]
    B --> C[AssetInformation]
    B --> D[Submodel: Digital Nameplate]
    B --> E[Submodel: Technical Data]
    B --> F[Submodel: Handover Documentation]
    D --> G[Property: SerialNumber]
    D --> H[Property: Manufacturer]
    E --> I[SubmodelElementCollection: ElectricalCharacteristics]
    I --> J[Property: RatedVoltage]
    I --> K[Property: RatedCurrent]
```

Core element types include:

| Element | Purpose |
| --- | --- |
| **AssetAdministrationShell** | The top-level container binding an Asset to its Submodels |
| **AssetInformation** | Identifies the physical/digital asset the shell represents (e.g., via a global asset ID) |
| **Submodel** | A named grouping of related asset information, addressing one functional aspect (e.g., "Nameplate") |
| **SubmodelElementCollection (SMEC)** | A nested grouping of submodel elements within a submodel, analogous to a structured record |
| **SubmodelElementList** | An ordered list variant of a submodel element grouping |
| **Property** | A single typed key-value data point (e.g., `RatedVoltage = 400V`) |
| **MultiLanguageProperty** | A property whose value is provided in multiple human languages |
| **Reference** | A pointer to another element, submodel, or external identifier (e.g., a Global Reference to an ECLASS/IEC CDD classification code) |

A Submodel can contain a SubmodelElementCollection that itself holds a Property multiple times — for example, based on IEC 62569-1, a property such as "width" might need different values across the asset's life cycle (as specified, as built, as decommissioned), distinguished via qualifiers. This life-cycle-qualifier mechanism is directly relevant to digital twins that must track how a physical parameter drifts or is revised across design, commissioning, and operational phases. [GitHub](https://github.com/admin-shell-io/questions-and-answers)

#### Submodels and the IDTA Template Ecosystem

Submodels constitute the content of the Asset Administration Shell and describe content-related or functional aspects of an asset. The IDTA formally reviews and numbers submodel templates so that, for example, a "Digital Nameplate" submodel from one manufacturer's AAS is structurally identical to another's, enabling generic tooling. By February 2024, 18 IDTA submodel specifications had been published, with 84 total announced, covering purposes such as nameplates and bill-of-material structures. Newer templates continue this expansion — for instance, a "Trustworthiness Capabilities" submodel template provides a framework for reporting an asset's compliance, quality, security, and trust-related information in a machine-readable, interoperable manner. [IDTA - AAS Submodel Templates +2](https://industrialdigitaltwin.org/en/content-hub/submodels)

### The IEC 63278 Series Structure

The current planning for the series foresees parts covering: Asset Administration Shell structure (Part 1); information meta model, to allow standardized access to information; security provisions for Asset Administration Shells; use cases and modelling examples; interfaces to Asset Administration Shells; communication language among sets of Asset Administration Shells; and specification of content of Asset Administration Shells for various domains. This multi-part structure mirrors how the underlying IDTA specification set is organized — Part 1 (metamodel), a package/exchange-format part (AASX), a data-specification part, and a security metamodel part. The IDTA's own specification documents note that Part 1 covers the core metamodel of the Asset Administration Shell, a further part covers the AASX package exchange format, another is a series covering predefined data specifications, and another covers the security metamodel. [iTech](https://standards.iteh.ai/catalog/standards/clc/3bee3f87-b0d9-4a59-8f28-04bbd8b38e4e/en-iec-63278-1-2024)[Industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2024/06/IDTA-01001-3-0-1_SpecificationAssetAdministrationShell_Part1_Metamodel.pdf)

[Inference] Because the IEC standardization series and the IDTA's own numbered specification series (e.g., IDTA-01001-3-0/3-1) are being harmonized in parallel, the mapping between "IEC 63278-N" part numbers and "IDTA-0100N" document numbers is not always one-to-one at any given point in time; practitioners generally need to check both bodies' current publication status rather than assume permanent numeric correspondence.

### Relationship to OPC UA and AutomationML

The AAS is explicitly designed as a **format-agnostic wrapper**, not a competing transport or file format:

- **Serialization flexibility**: the technology-neutral metamodel serves as the basis for deriving multiple exchange formats — XML, JSON, RDF, AutomationML, and OPC UA information models — rather than mandating one binding. [Industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2023/06/IDTA-01001-3-0_SpecificationAssetAdministrationShell_Part1_Metamodel.pdf)
- **OPC UA as a runtime binding**: An AAS can be exposed live over an OPC UA server, meaning the same standardized submodel structure (e.g., "Technical Data") that was authored at engineering time becomes queryable at runtime through OPC UA's Browse/Read/Subscribe services.
- **AutomationML as an engineering-time carrier**: An AAS's structural content can be serialized into an `.aml` file for exchange between engineering tools, then later "activated" as a live AAS instance during commissioning.

```mermaid
graph LR
    A[AAS Metamodel - Technology Neutral] --> B[XML Serialization]
    A --> C[JSON Serialization]
    A --> D[RDF Serialization]
    A --> E[AutomationML Mapping]
    A --> F[OPC UA Information Model Mapping]
    E --> G[Engineering-Time Exchange]
    F --> H[Runtime Access]
```

### Example: Minimal AAS Submodel (JSON Serialization)

```json
{
  "modelType": "Submodel",
  "id": "https://example.com/ids/sm/motor01/technicaldata",
  "idShort": "TechnicalData",
  "submodelElements": [
    {
      "modelType": "SubmodelElementCollection",
      "idShort": "ElectricalCharacteristics",
      "value": [
        {
          "modelType": "Property",
          "idShort": "RatedVoltage",
          "valueType": "xs:double",
          "value": "400.0"
        },
        {
          "modelType": "Property",
          "idShort": "RatedCurrent",
          "valueType": "xs:double",
          "value": "12.5"
        }
      ]
    },
    {
      "modelType": "Property",
      "idShort": "Manufacturer",
      "valueType": "xs:string",
      "value": "ExampleMotorCo"
    }
  ]
}
```

**Output**

This submodel, once attached to a `Motor_01` AAS, allows any AAS-compliant client to query `TechnicalData.ElectricalCharacteristics.RatedVoltage` and reliably retrieve `400.0`, regardless of which vendor's engineering tool originally authored the data or which runtime protocol currently serves it.

### Relevance to Digital Twins

1. **Single Source of Truth per Asset**: An AAS instance aggregates every submodel relevant to one physical asset — nameplate, technical data, documentation, simulation models, maintenance history — giving a digital twin one canonical entry point rather than scattered, protocol-specific data silos.
2. **Cross-Organizational Interoperability**: Because submodel templates are standardized by the IDTA rather than left to individual vendors, a digital twin consuming a supplier's component AAS can trust the structure without bespoke integration work — a property increasingly required in supply-chain data spaces.
3. **Lifecycle Continuity**: The life-cycle qualifier mechanism (as-specified vs. as-built vs. as-decommissioned) allows a digital twin to represent an asset's full history within a single, standardized submodel structure rather than requiring separate systems for design data versus operational data.
4. **Bridges design-time and run-time standards**: By defining formal mappings to both AutomationML (design-time) and OPC UA (run-time), the AAS reduces the "semantic gap" that otherwise appears when a digital twin's engineering-phase model and its live operational data model are maintained as separate, independently-evolving artifacts.

### SVG Diagram: AAS as the Cross-Standard Interoperability Hub (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" font-family="sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="17" font-weight="bold">Asset Administration Shell as Interoperability Hub (svg_diagram)</text>
<rect x="310" y="150" width="180" height="90" rx="10" fill="#f3e8ff" stroke="#7c3aed" stroke-width="2" />
<text x="400" y="185" text-anchor="middle" font-size="14" font-weight="bold">Asset</text>
<text x="400" y="203" text-anchor="middle" font-size="14" font-weight="bold">Administration Shell</text>
<text x="400" y="222" text-anchor="middle" font-size="10">(IEC 63278 / IDTA)</text>
<rect x="40" y="40" width="160" height="55" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="120" y="63" text-anchor="middle" font-size="12" font-weight="bold">AutomationML</text>
<text x="120" y="80" text-anchor="middle" font-size="10">Engineering-time data</text>
<rect x="600" y="40" width="160" height="55" rx="6" fill="#fef3c7" stroke="#d97706" />
<text x="680" y="63" text-anchor="middle" font-size="12" font-weight="bold">OPC UA</text>
<text x="680" y="80" text-anchor="middle" font-size="10">Run-time access</text>
<rect x="40" y="290" width="160" height="55" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="120" y="313" text-anchor="middle" font-size="12" font-weight="bold">Submodel Templates</text>
<text x="120" y="330" text-anchor="middle" font-size="10">Nameplate, TechData, BOM</text>
<rect x="600" y="290" width="160" height="55" rx="6" fill="#fee2e2" stroke="#dc2626" />
<text x="680" y="313" text-anchor="middle" font-size="12" font-weight="bold">Data Spaces</text>
<text x="680" y="330" text-anchor="middle" font-size="10">Catena-X, Product Passports</text>
<line x1="200" y1="90" x2="340" y2="160" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="600" y1="90" x2="460" y2="160" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="200" y1="300" x2="340" y2="230" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
<line x1="600" y1="300" x2="460" y2="230" stroke="#333" stroke-width="1.5" marker-end="url(#a3)" />
</svg>

### Comparison: AAS vs AutomationML vs OPC UA

| Aspect | AAS (IEC 63278) | AutomationML | OPC UA |
| --- | --- | --- | --- |
| Primary role | Cross-lifecycle, cross-format "shell" | Engineering-phase data container | Runtime communication protocol |
| Governing body | IEC TC65 / IDTA | AutomationML e.V. | OPC Foundation |
| Content unit | Submodel / Submodel Element | CAEX InternalElement | Node / Address Space |
| Format binding | Format-agnostic (XML, JSON, RDF, and mappings to both AutomationML and OPC UA) | XML container (CAEX + COLLADA + PLCopen XML) | Binary/XML/JSON over TCP, HTTPS, PubSub |
| Typical scope | Whole-asset information passport across its entire life | Design-to-simulation handoff | Live process data and control |

### Common Pitfalls in Digital Twin Integration

- **Treating AAS as "yet another file format"**: Its core value is the standardized submodel template catalog, not the serialization; ignoring IDTA-published templates and inventing project-specific submodel structures forfeits the interoperability the standard exists to provide.
- **Conflating AAS with OPC UA or AutomationML**: The AAS does not replace either — it is a structural and semantic layer that can be *carried by* either, and treating it as a competing runtime protocol misunderstands its architectural role.
- **Ignoring qualifiers on repeated properties**: Failing to use life-cycle qualifiers on properties that legitimately change across an asset's life (specified vs. built vs. decommissioned values) can cause a digital twin to silently overwrite historically important data.
- [Inference] **Assuming full tooling maturity**: Given that dozens of IDTA submodel templates were only recently finalized or are still under development, practical AAS tooling support for the complete template catalog is likely to remain uneven across vendors for some time, making early-stage validation against the specific submodels a project needs advisable before committing to full AAS-based integration.

### Related Topics

- IDTA submodel template catalog (Digital Nameplate, Technical Data, Handover Documentation, Trustworthiness Capabilities)
- AASX package format for AAS exchange and archiving
- Mapping AAS submodels to OPC UA information models in practice
- AAS security metamodel and trust establishment between data-space participants
- Digital Product Passport initiatives (EU ESPR) built atop AAS
- Comparative governance models: IEC/IDTA (AAS) vs. OPC Foundation (OPC UA) vs. AutomationML e.V.
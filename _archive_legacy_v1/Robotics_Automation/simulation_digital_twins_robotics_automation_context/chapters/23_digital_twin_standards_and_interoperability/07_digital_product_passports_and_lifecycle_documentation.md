## Digital Product Passports and Lifecycle Documentation


### Overview

A **Digital Product Passport (DPP)** is a structured, machine-readable dataset that connects a physical product with information about its materials, origin, composition, environmental performance, and end-of-life handling, accessible via a standardized data carrier (typically a QR code, RFID tag, or NFC tag) attached to or embedded in the product itself. Its legal foundation in the EU is the **Ecodesign for Sustainable Products Regulation (ESPR)**, Regulation (EU) 2024/1781, which entered into force in July 2024 and covers virtually all categories of physical products placed on the EU market, not only selected energy-related product groups as its predecessor directive did.

For digital twin practitioners, the DPP represents a convergence point between regulatory compliance and existing digital twin data infrastructure: much of the data a DPP must expose — bill of materials, manufacturing origin, technical specifications, service history — already exists or should exist within a well-modeled digital twin. The DPP effectively becomes a regulated, externally-facing "view" into a subset of the twin's lifecycle data, standardized so that regulators, recyclers, and downstream supply-chain partners can consume it without bespoke integration.

### Key Points

- **ESPR is the umbrella regulation**; specific data requirements are not uniform across all products but are introduced progressively, product group by product group, through delegated acts and separate EU legislation.
- **The EU Central DPP Registry became operational**, going live around ESPR's full application in July 2026, providing the central infrastructure through which passport data is registered and discoverable, even though most product-specific delegated acts are still pending.
- **Common information pillars are expected across product categories** even before every delegated act is finalized: product carbon footprint, material composition and substances of concern, recycled content percentage, repairability and disassembly instructions, and a unique product identifier.
- **Technical interoperability standards are being formalized**: the European Committee for Standardization (CEN) and CENELEC, under joint technical committee CEN-CLC/JTC 24, published the first six technical standards defining how the DPP system works in practice, including EN 18216 for secure data exchange protocols/formats and EN 18219 for unique product, economic operator, and facility identifier rules.
- **A global standardization body has since emerged**: ISO/IEC JTC 5 on Digital Product Passports was newly established to serve as a global standards venue underpinning ESPR and the EU Battery Regulation, though substantive deliverables from this body are not expected until later in the decade.
- **Related but separate regimes exist for specific product categories**: the EU Battery Regulation mandates a digital battery passport with its own timeline, and the revised Construction Products Regulation (CPR) introduces a distinct DPP system tailored to construction products.

### Architecture

#### Conceptual Data Flow

```mermaid
graph TD
    A[Physical Product] --> B[Data Carrier - QR / RFID / NFC]
    B --> C[Unique Product Identifier - GTIN/GS1 Digital Link]
    C --> D[EU Central DPP Registry]
    D --> E[DPP Platform / Data Repository]
    E --> F[Manufacturer-Held Product Data]
    F --> G[Bill of Materials]
    F --> H[Carbon Footprint / LCA Data]
    F --> I[Repairability and Service Data]
    F --> J[End-of-Life / Recycling Instructions]
    E --> K[Access-Controlled Views]
    K --> L[Consumer View]
    K --> M[Regulator / Authority View]
    K --> N[Recycler / Downstream Operator View]
```

#### Identifier Layer

The recognized product-identifier pattern under ESPR combines **GS1 Digital Link** with a **GTIN (Global Trade Item Number)**, providing a globally unique, scannable identifier that resolves to the product's passport data. EN 18219 formalizes the rules for unique product, economic operator, and facility identifiers used in DPPs, covering global uniqueness, persistence, and interoperability at model, batch, or item level — meaning a passport can describe an entire product model, a specific production batch, or an individual serialized unit, depending on regulatory need.

#### Data Exchange and Interoperability Layer

EN 18216 defines secure data exchange protocols and data formats to ensure that DPP data can move between systems in a structured, machine-readable, and interoperable way across all sectors and platforms. Two further standards were still in draft at time of writing: one covering access rights management, IT security, and business confidentiality, and another covering data authentication, integrity, and tamper-evidence — both addressing the trust and security layer necessary for a passport to be relied upon by regulators and trading partners alike.

#### Semantic Layer: The DPP Core Ontology

The EU-funded CIRPASS-2 initiative supplies a DPP Core Ontology as the interoperability reference, providing the semantic backbone that lets disparate DPP platforms describe the same product attributes (material composition, carbon footprint, identifiers) consistently — directly analogous to how a shared ontology resolves semantic ambiguity in broader industrial asset interoperability.

### Access Tiers

DPP data is not uniformly public; access is tiered by stakeholder role:

| Access Tier | Typical Consumer | Example Data |
| --- | --- | --- |
| Consumer-facing | End users, scanning via QR/NFC | Care instructions, warranty information, sustainability credentials |
| Authority-restricted | Regulators, market surveillance bodies | Compliance documentation, verification records, SVHC declarations |
| Proprietary / partner-restricted | Supply-chain partners, recyclers | Detailed bill of materials, disassembly sequences, commercially sensitive specifications |

Third-party verification requirements apply specifically to carbon footprint claims, ensuring that the data underpinning environmental impact assertions carries independent validation rather than being self-reported by the manufacturer alone.

### Example: Simplified DPP Data Payload (JSON, illustrative)

```json
{
  "dppIdentifier": {
    "gs1DigitalLink": "https://id.gs1.org/01/09506000134352",
    "gtin": "09506000134352",
    "batchId": "B-2026-0417"
  },
  "product": {
    "modelNumber": "EM-4400X",
    "manufacturer": "ExampleMotorCo",
    "countryOfProduction": "DE"
  },
  "environmentalData": {
    "carbonFootprint": {
      "value": 128.4,
      "unit": "kgCO2e",
      "methodology": "ISO14067"
    },
    "recycledContentPercent": 34.2
  },
  "materialComposition": [
    { "material": "Aluminium", "percent": 41.0 },
    { "material": "Copper", "percent": 22.5 },
    { "material": "SVHC: Lead compound (trace)", "percent": 0.02 }
  ],
  "repairability": {
    "index": 7.8,
    "sparePartsAvailableUntil": "2035-01-01"
  }
}
```

**Output**

Scanning this product's QR code resolves the GS1 Digital Link to a DPP platform record, which — depending on the requester's authenticated access tier — returns some or all of the above structure: a consumer sees warranty and repairability information, while an authorized recycler additionally receives the full material composition needed to plan disassembly.

### Relevance to Digital Twins

1. **The DPP as an externally-facing twin export**: A digital twin already tracking an asset's bill of materials, manufacturing provenance, and service history is well-positioned to generate a DPP-compliant export automatically, rather than maintaining a separate, manually curated compliance dataset.
2. **Lifecycle documentation continuity**: DPP data pillars — material composition, carbon footprint, repairability, end-of-life instructions — mirror exactly the kind of lifecycle data a mature digital twin (especially one built on an AAS-based information model) is designed to carry across an asset's design, manufacturing, use, and decommissioning phases.
3. **Convergence with data spaces and AAS**: Because DPP interoperability standards emphasize structured, machine-readable, cross-platform data exchange, and because the Asset Administration Shell already defines standardized submodels for handover documentation and technical data, industrial digital twin implementations are increasingly expected to expose DPP-relevant subsets of their AAS submodels through data-space-style connectors, rather than building a parallel, disconnected compliance pipeline.
4. **Regulatory-driven data governance discipline**: Because a DPP is auditable and tied to legal obligations (with penalties ranging from product seizures to market exclusion for non-compliance), organizations building digital twins for regulated products increasingly need the same rigor in data provenance and versioning that DPP compliance demands — reinforcing, rather than conflicting with, sound digital twin data architecture.

```mermaid
graph LR
    A[Digital Twin Knowledge Base] --> B[AAS Submodel: Technical Data]
    A --> C[AAS Submodel: Handover Documentation]
    A --> D[AAS Submodel: Carbon Footprint]
    B --> E[DPP-Compliant Export Layer]
    C --> E
    D --> E
    E --> F[EU DPP Registry / Platform]
```

### Comparison: Digital Product Passport vs. General Digital Twin Data Model

| Aspect | Digital Product Passport | General Digital Twin Data Model |
| --- | --- | --- |
| Primary driver | Regulatory compliance (ESPR and sector-specific law) | Operational/engineering utility |
| Scope of data | Defined subset: material, carbon footprint, repairability, identifiers | Potentially unbounded: any asset property relevant to simulation, monitoring, or control |
| Access model | Tiered, standardized (consumer/authority/partner) | Internally defined by the organization's own access policy |
| Standardization body | CEN-CLC/JTC 24, ISO/IEC JTC 5, EU Commission delegated acts | Varies (OPC UA, AAS, AutomationML, proprietary) |
| Legal enforceability | Mandatory for covered product categories, with penalties for non-compliance | Not inherently regulated |

### Common Pitfalls in Digital Twin Integration

- **Waiting for full delegated-act finalization before starting data infrastructure work**: As of the most recent guidance, no product-specific ESPR delegated act had entered into force for many sectors, but the practical priority is building an adaptable, governed product-data foundation now rather than guessing every future field once acts are finalized — organizations that delay may face a difficult retrofit under time pressure.
- **Treating the DPP as a static document rather than a live, queryable dataset**: The registry and platform architecture are designed for structured, machine-readable, ongoing data exchange, not a one-time PDF-style declaration; digital twin systems that only generate a static compliance snapshot risk falling out of sync with subsequent product changes (repairs, recalls, updated carbon data).
- **Ignoring the identifier layer**: Failing to adopt GS1 Digital Link/GTIN-based identifiers early can create costly rework later, since the identifier scheme underpins how a physical product's passport is discovered and resolved across the entire ecosystem.
- [Inference] **Assuming uniform requirements across product categories**: Because ESPR requirements roll out product group by product group with differing timelines (batteries, textiles, electronics, furniture, steel, and aluminium among the earliest priority categories), a digital twin architecture built rigidly around one product group's data requirements may need non-trivial rework to serve a different regulated product category, so a more generic, extensible data model is likely preferable to a category-specific one.

### Related Topics

- CIRPASS-2 DPP Core Ontology and its alignment with industrial asset ontologies
- GS1 Digital Link and GTIN-based product identification schemes
- EU Battery Regulation digital battery passport (Article 77, Regulation (EU) 2023/1542)
- Asset Administration Shell submodels for Handover Documentation and Carbon Footprint
- CEN-CLC/JTC 24 technical standards (EN 18216, EN 18219) for DPP data exchange
- ISO/IEC JTC 5 as an emerging global standards venue for digital product passports
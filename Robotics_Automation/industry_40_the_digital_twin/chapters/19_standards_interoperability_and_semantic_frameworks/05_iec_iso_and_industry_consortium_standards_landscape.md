## IEC, ISO, and industry consortium standards landscape


### Purpose and Scope

No single standard covers the full scope of Industry 4.0 and Digital Twin implementation. Instead, a layered ecosystem of formal international standards (IEC, ISO, jointly developed IEC/ISO), regional/national standardization initiatives, and industry consortium specifications together define reference architectures, information models, communication protocols, and semantic frameworks. Understanding this landscape — which body owns which layer, and how the standards interrelate — is essential for architecting an interoperable Digital Twin rather than a vendor-locked one.

### Standards Bodies and Their Roles

- **ISO (International Organization for Standardization)** — publishes horizontal, cross-industry standards; for Digital Twins, the central manufacturing-domain standard is the ISO 23247 series.
- **IEC (International Electrotechnical Commission)** — publishes electrotechnical and industrial-automation standards; owns the Reference Architecture Model Industrie 4.0 (RAMI 4.0) as IEC PAS 63088 and the Asset Administration Shell as IEC 63278, and owns OPC UA as IEC 62541.
- **ISO/IEC JTC 1** — the joint technical committee handling standards that span both organizations' remits (notably IoT reference architecture, ISO/IEC 30141).
- **National/regional bodies and platforms** — e.g., DIN, DKE/VDE (Germany), coordinated in Germany through the **Standardization Council Industrie 4.0 (SCI 4.0)**, founded in 2016 from industry associations and platforms like Bitkom, DIN, DKE/VDE, VDMA and ZVEI, which initiates and coordinates standards for digital production nationally and internationally, focusing on six thematic areas: RAMI 4.0, the Asset Administration Shell, Artificial Intelligence, Security, Sustainability and Digitalization, and Safety.
- **Industry consortia** — bodies that publish specifications faster than formal standards processes typically allow, later sometimes fed into ISO/IEC as formal standards. Key examples: IDTA (AAS), OPC Foundation (OPC UA and companion specs), ECLASS (semantic classification), and domain groups like 5G-ACIA (the link to communication networks as a building block of the I4.0 vision is reflected via activities in the IEEE for 802.11 and the 5G-ACIA for 5G and 6G systems).

### ISO 23247: Digital Twin Framework for Manufacturing

ISO 23247 is the dedicated ISO framework standard for manufacturing Digital Twins, originally published in 2020, structured in four parts:

| Part | Title | Content |
| --- | --- | --- |
| **Part 1** | Overview and general principles | Scope, terminology, characteristics of a manufacturing Digital Twin |
| **Part 2** | Reference architecture | Defines the functional entities and their relationships |
| **Part 3** | Digital representation of manufacturing elements | Specifies the Observable Manufacturing Elements (OME) to be represented |
| **Part 4** | Information exchange | Identifies technologies such as network protocols, APIs, description languages, etc., for information synchronization, exchange and management of digitally represented manufacturing twins |

The ISO 23247 framework is based on the IoT reference architecture ISO/IEC 30141, with the functional entities of ISO/IEC 30141 customized for manufacturing; implementations of ISO 23247 may re-configure these entities as appropriate. Critically, ISO 23247 is explicitly **standards-agnostic at the representation layer** — it does not mandate a specific data model but instead points to existing standards and specifications that can be used to represent the Observable Manufacturing Elements (OME), including ISO 10303 (STEP), IEC 62264 (ISA-95), IEC 62714, ISO 13399, eCl@ss, the Asset Administration Shell (AAS), IEC 62541 (OPC-UA), MTConnect, ISO 23952 (QIF), and RDF, with an implementation of ISO 23247 selecting the models most appropriate for its use case.

This makes ISO 23247 a **framework standard** (defining *what* a manufacturing Digital Twin architecture must contain) rather than a **content standard** (defining *how* asset data is structured) — that latter role falls to AAS, OPC UA, and the other referenced standards.

### RAMI 4.0 and IEC PAS 63088

The Reference Architecture Model Industrie 4.0 (RAMI 4.0), published as IEC PAS 63088, is the three-axis architectural reference (Layers × Life Cycle & Value Stream × Hierarchy Levels) developed by Plattform Industrie 4.0 and standardized through IEC. RAMI 4.0 is the conceptual scaffolding within which the AAS and OPC UA operationalize the I4.0 Component concept; it is not itself an implementable data model but an architectural frame that other standards populate.

### The AAS / OPC UA / ISO 23247 Relationship

These three sit at different altitudes of the same stack rather than competing directly:

- **ISO 23247** — top-level manufacturing Digital Twin *framework* (what functional entities must exist, how they relate)
- **RAMI 4.0 / IEC PAS 63088** — architectural *reference model* for positioning any I4.0 asset/solution
- **AAS (IEC 63278)** — asset-level *information model and exchange format* (submodels, semantic IDs, AASX packaging)
- **OPC UA (IEC 62541)** — *runtime communication and live information modeling* layer

The Asset Administration Shell (AAS) is recognized in the broader literature as another Digital Twin implementation standard alongside ISO 23247, providing a standardized digital representation of assets that facilitates integration and communication within Industry 4.0 environments — an implementation choosing ISO 23247 as its overall framework would typically select AAS and/or OPC UA as its concrete representation and exchange technologies at Parts 3 and 4.

### Adjacent and Supporting Standards

- **ISO 10303 (STEP)** — product data exchange, especially CAD/PLM geometry and product structure
- **IEC 62264 / ISA-95** — enterprise-control system integration (the classic manufacturing operations management hierarchy, Levels 0–4)
- **IEC 62714 (AutomationML)** — XML-based data format for exchanging engineering plant data across heterogeneous CAE tools
- **ISO 13399** — technical product data representation and exchange, primarily cutting tools
- **eCl@ss** — a cross-industry, multi-lingual product/service classification and semantic dictionary, widely used as a `semanticId` reference target in AAS submodels
- **ISO 23952 (QIF, Quality Information Framework)** — model-based quality data exchange
- **MTConnect** — an open, royalty-free manufacturing data exchange standard, especially common in machine-tool shop-floor connectivity
- **ISO/IEC 30141** — the IoT reference architecture underpinning ISO 23247's functional-entity model
- **ISO 21597** — provides data containers and connectivity (originally developed for BIM/construction, referenced for cross-domain container-based data exchange)
- **ITU-T Y.3090** — a Digital Twin Network-oriented framework, more telecom/network-infrastructure focused but referenced in broader Digital Twin standardization surveys

### Standards Landscape Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 620">
<text x="450" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a2e">Industry 4.0 / Digital Twin Standards Landscape (svg_diagram)</text>

<rect x="50" y="55" width="800" height="90" rx="8" fill="#fdf6e3" stroke="#b58900" stroke-width="2" />
<text x="70" y="78" font-size="12" font-weight="bold" fill="#7a5c00">FRAMEWORK / ARCHITECTURE LAYER</text>
<rect x="70" y="90" width="360" height="45" rx="5" fill="#fff3cd" stroke="#8a6d00" />
<text x="250" y="110" text-anchor="middle" font-size="11" font-weight="bold" fill="#4d3a00">ISO 23247 (Parts 1-4)</text>
<text x="250" y="126" text-anchor="middle" font-size="9" fill="#4d3a00">Manufacturing Digital Twin Framework · ISO</text>
<rect x="450" y="90" width="380" height="45" rx="5" fill="#fff3cd" stroke="#8a6d00" />
<text x="640" y="110" text-anchor="middle" font-size="11" font-weight="bold" fill="#4d3a00">RAMI 4.0 (IEC PAS 63088)</text>
<text x="640" y="126" text-anchor="middle" font-size="9" fill="#4d3a00">3-Axis Reference Architecture · IEC / Plattform I4.0</text>

<rect x="50" y="165" width="800" height="90" rx="8" fill="#e0e8f7" stroke="#2a4d8a" stroke-width="2" />
<text x="70" y="188" font-size="12" font-weight="bold" fill="#12264d">ASSET / INFORMATION MODEL LAYER</text>
<rect x="70" y="200" width="250" height="45" rx="5" fill="#dbe6fa" stroke="#2a4d8a" />
<text x="195" y="220" text-anchor="middle" font-size="11" font-weight="bold" fill="#12264d">AAS (IEC 63278)</text>
<text x="195" y="236" text-anchor="middle" font-size="9" fill="#12264d">IDTA consortium → IEC standard</text>
<rect x="335" y="200" width="250" height="45" rx="5" fill="#dbe6fa" stroke="#2a4d8a" />
<text x="460" y="220" text-anchor="middle" font-size="11" font-weight="bold" fill="#12264d">OPC UA (IEC 62541)</text>
<text x="460" y="236" text-anchor="middle" font-size="9" fill="#12264d">OPC Foundation → IEC standard</text>
<rect x="600" y="200" width="230" height="45" rx="5" fill="#dbe6fa" stroke="#2a4d8a" />
<text x="715" y="220" text-anchor="middle" font-size="11" font-weight="bold" fill="#12264d">AutomationML (IEC 62714)</text>
<text x="715" y="236" text-anchor="middle" font-size="9" fill="#12264d">Engineering data exchange</text>

<rect x="50" y="275" width="800" height="140" rx="8" fill="#e0f2e9" stroke="#2a7a52" stroke-width="2" />
<text x="70" y="298" font-size="12" font-weight="bold" fill="#1a4d33">DOMAIN DATA &amp; SEMANTIC LAYER</text>
<rect x="70" y="310" width="175" height="40" rx="5" fill="#d1ead9" stroke="#1a4d33" />
<text x="157" y="335" text-anchor="middle" font-size="9" fill="#0d2618">ISO 10303 (STEP)</text>
<rect x="255" y="310" width="175" height="40" rx="5" fill="#d1ead9" stroke="#1a4d33" />
<text x="342" y="335" text-anchor="middle" font-size="9" fill="#0d2618">IEC 62264 / ISA-95</text>
<rect x="440" y="310" width="175" height="40" rx="5" fill="#d1ead9" stroke="#1a4d33" />
<text x="527" y="335" text-anchor="middle" font-size="9" fill="#0d2618">eCl@ss classification</text>
<rect x="625" y="310" width="175" height="40" rx="5" fill="#d1ead9" stroke="#1a4d33" />
<text x="712" y="335" text-anchor="middle" font-size="9" fill="#0d2618">ISO 13399</text>
<rect x="70" y="360" width="175" height="40" rx="5" fill="#d1ead9" stroke="#1a4d33" />
<text x="157" y="385" text-anchor="middle" font-size="9" fill="#0d2618">ISO 23952 (QIF)</text>
<rect x="255" y="360" width="175" height="40" rx="5" fill="#d1ead9" stroke="#1a4d33" />
<text x="342" y="385" text-anchor="middle" font-size="9" fill="#0d2618">MTConnect</text>
<rect x="440" y="360" width="175" height="40" rx="5" fill="#d1ead9" stroke="#1a4d33" />
<text x="527" y="385" text-anchor="middle" font-size="9" fill="#0d2618">RDF / Semantic Web</text>
<rect x="625" y="360" width="175" height="40" rx="5" fill="#d1ead9" stroke="#1a4d33" />
<text x="712" y="385" text-anchor="middle" font-size="9" fill="#0d2618">ISO/IEC 30141 (IoT RA)</text>

<rect x="50" y="435" width="800" height="150" rx="8" fill="#f7e0e8" stroke="#7a2a4d" stroke-width="2" />
<text x="70" y="458" font-size="12" font-weight="bold" fill="#4d1226">GOVERNANCE / CONSORTIA</text>
<text x="80" y="480" font-size="10" fill="#4d1226">• ISO — formal international standards body (ISO 23247, ISO 10303...)</text>
<text x="80" y="498" font-size="10" fill="#4d1226">• IEC — formal international standards body (RAMI 4.0, AAS, OPC UA as IEC standards)</text>
<text x="80" y="516" font-size="10" fill="#4d1226">• IDTA — industry consortium authoring &amp; maintaining AAS specifications</text>
<text x="80" y="534" font-size="10" fill="#4d1226">• OPC Foundation — industry consortium authoring OPC UA &amp; companion specs</text>
<text x="80" y="552" font-size="10" fill="#4d1226">• SCI 4.0 (Germany) — national coordination: RAMI4.0, AAS, AI, Security, Sustainability, Safety</text>
<text x="80" y="570" font-size="10" fill="#4d1226">• 5G-ACIA / IEEE 802.11 — communication-network standardization link</text>

<line x1="250" y1="145" x2="195" y2="200" stroke="#555" stroke-width="1.5" stroke-dasharray="3,3" marker-end="url(#a)" />
<line x1="640" y1="145" x2="460" y2="200" stroke="#555" stroke-width="1.5" stroke-dasharray="3,3" marker-end="url(#a)" />
<line x1="195" y1="245" x2="342" y2="310" stroke="#555" stroke-width="1.5" stroke-dasharray="3,3" marker-end="url(#a)" />
<line x1="460" y1="245" x2="527" y2="360" stroke="#555" stroke-width="1.5" stroke-dasharray="3,3" marker-end="url(#a)" />
</svg>

### Governance Flow: Consortium Specification → Formal Standard

A recurring pattern in this landscape is that fast-moving industry consortia publish practical specifications first, which are later formalized through ISO/IEC processes for broader international recognition:

```mermaid
flowchart LR
    A["Industry Consortium
    (IDTA / OPC Foundation)"] -->|"drafts practical spec"| B["Consortium Specification
    (e.g. AAS v3.x, OPC UA)"]
    B -->|"submitted for formal
    standardization"| C["IEC Technical Committee
    Review"]
    C -->|"published as"| D["Formal IEC Standard
    (IEC 63278, IEC 62541)"]
    D -->|"referenced by"| E["ISO 23247 Part 3/4
    as an implementation option"]
    F["SCI 4.0 / Plattform I4.0"] -->|"national/regional
    coordination"| A
    F -->|"feeds architecture
    input"| G["RAMI 4.0
    (IEC PAS 63088)"]
```

### Standards Selection Considerations for Implementers

When architecting a Digital Twin solution, the standards landscape presents genuine implementation trade-offs rather than a single prescribed stack:

- **Framework selection**: ISO 23247 versus a purely RAMI 4.0/AAS-centric approach depends on whether the organization needs ISO-level formal compliance (common in regulated, cross-sector, or public-tender contexts) versus IDTA-ecosystem tooling maturity (common in German/European manufacturing supply chains).
- **Representation layer**: Choosing AAS, OPC UA information modeling, or a combination depends on whether the priority is document/lifecycle-oriented asset data exchange (favors AAS/AASX) or live runtime access with built-in security (favors OPC UA), noting these are frequently combined via the AAS-OPC UA companion specification rather than treated as exclusive alternatives.
- **Semantic grounding**: eCl@ss and IEC CDD/IEC 61360 remain the dominant `semanticId` reference targets for ensuring that properties are machine-interpretable across organizational boundaries, regardless of which structural standard is chosen.

[Unverified] The precise current publication status (Published vs. FDIS vs. under-revision) of individual ISO 23247 parts should be verified against the ISO and IEC online catalogs at implementation time, since standards move through revision cycles and specific part numbers/years can change.

**Key Points**

- ISO 23247 is a *framework* standard (what a manufacturing Digital Twin architecture must contain); it is standards-agnostic at the data-representation layer and explicitly delegates to AAS, OPC UA, STEP, AutomationML, and others.
- RAMI 4.0 (IEC PAS 63088) provides the architectural reference frame; AAS (IEC 63278) and OPC UA (IEC 62541) provide the concrete, implementable information models.
- Many core Industry 4.0 standards originated as industry-consortium specifications (IDTA for AAS, OPC Foundation for OPC UA) before or alongside formal IEC standardization — consortium agility and formal-standard authority are complementary, not competing, forces.
- Semantic grounding (eCl@ss, IEC CDD/61360) is what makes structurally different standards (AAS submodels, OPC UA properties) cross-referenceable and machine-interpretable.
- National/regional coordination bodies (SCI 4.0 in Germany) play a significant role in shaping which standards gain international traction.

**Related Topics**

- Asset Administration Shell (AAS) concepts (detailed metamodel and submodel structure)
- OPC UA information modeling for digital twins (detailed Address Space and companion specifications)
- RAMI 4.0 three-axis reference architecture model
- ISA-95 / IEC 62264 enterprise-control hierarchy and its relevance to Digital Twin data layering
- Semantic classification systems: eCl@ss vs. IEC Common Data Dictionary (CDD)
- Knowledge-graph-based approaches to mapping relationships across the I4.0 standards landscape
- Digital Product Passport and its interaction with existing Industry 4.0 standards
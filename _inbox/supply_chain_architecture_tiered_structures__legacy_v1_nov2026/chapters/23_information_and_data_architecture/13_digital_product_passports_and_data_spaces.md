## Digital Product Passports and Data Spaces


### Overview

A **Digital Product Passport (DPP)** is a structured, machine-readable digital record of a product. It covers composition, origin, environmental footprint, repairability, compliance and end-of-life information, and it is reachable through a physical data carrier and a persistent unique identifier. A **data space** is a decentralized architecture in which organizations share data under agreed rules, with each participant keeping control over its own data (data sovereignty).

In a tiered supply chain, the OEM (Tier-0) sells the product, but most of the data a passport needs lives with Tier-1 to Tier-N suppliers: cell chemistry, smelter origin, recycled-content shares, process emissions. The DPP defines *what must be disclosed and to whom*. The data space defines *how that data moves across organizational boundaries without being centralized or leaked*.

**Refresher: tiered supply chain.** A tiered structure ranks suppliers by their distance from the brand owner. Tier-1 supplies components directly to the OEM, Tier-2 supplies Tier-1, and so on down to raw material extraction (Tier-N). Visibility generally degrades with each tier.

**Key Points**

- A DPP is a *data product with a legal mandate*, not just a QR code.
- Data spaces supply the trust, identity, policy and transfer machinery that make multi-tier data sharing feasible.
- The passport is decentralized by design: the central registry indexes passports, while the data stays with economic operators or their service providers.
- Standards for the DPP system are now published, but product-specific content rules arrive product group by product group.

### Regulatory Landscape and Timeline

Status below is as of 8 November 2026. Dates marked *indicative* are planning dates, not law. Verify against official sources before relying on them.

- The Ecodesign for Sustainable Products Regulation (ESPR), Regulation (EU) 2024/1781, is the legal basis for DPPs. It has been in force since 18 July 2024, and the EU DPP registry became operational on 20 July 2026. [wisepim](https://wisepim.com/guides/digital-product-passport)
- The registry stores at least the unique identifiers and the commodity code for goods released for free circulation, and it offers a public web portal to search and compare passport data. The registry therefore indexes passports; it does not hold all passport content. [greensutra](https://greensutra.in/dpp-guide/)
- The Commission's timeline lists an implementing decision on six DPP standards for July 2026 and one on the remaining two standards for November 2026. [europa](https://single-market-economy.ec.europa.eu/single-market/digital-product-passport_en)
- Economic operators get a transition period of at least 18 months after an ESPR delegated act is adopted. [europa](https://single-market-economy.ec.europa.eu/single-market/digital-product-passport_en)
- As of 11 October 2026, the Commission's ESPR implementation page listed no adopted product-group delegated act. The iron and steel delegated act is indicatively planned for Q4 2026. [wisepim](https://wisepim.com/guides/digital-product-passport)[europa](https://single-market-economy.ec.europa.eu/single-market/digital-product-passport_en)
- Indicative adoption years for further groups: textiles, tyres and aluminium in 2027, furniture in 2028 and mattresses in 2029. Electronics have no standalone delegated act and are instead covered by horizontal requirements. [dpp-tool](https://dpp-tool.com/en/guide/digital-product-passport-eu-sectors-timeline-2026/)
- **Battery passport:** this is the first mandatory passport, under Regulation (EU) 2023/1542. Electric vehicle, light means of transport and industrial batteries above 2 kWh placed on the EU market from 18 February 2027 must carry a QR code. The passport date has no suspensive condition. [environmentenergyleader](https://www.environmentenergyleader.com/articles/45394-battery-passport-becomes-mandatory-february-18-2027)[arianee](https://www.arianee.com/en/blog/battery-passport-timeline-2027-2036)
- Battery passport data is split into public, legitimate-interest and authorities-only tiers (Annex XIII). The implementing act on access rights and legitimate interest had a regulatory deadline of 18 August 2026, was not adopted by then, and was announced for Q4 2026. [bdemerson](https://www.bdemerson.com/article/eu-battery-passport)[arianee](https://www.arianee.com/en/blog/battery-passport-timeline-2027-2036)

**Related horizontal frameworks** (well-established, no search needed): the EU Data Act (Regulation (EU) 2023/2854, applicable since 12 September 2025) governs data access and switching, and the Common European Data Spaces initiative funds sector data spaces.

### DPP Standards Stack (CEN/CENELEC JTC 24)

On 27 May 2026, CEN and CENELEC published the first European standards for the DPP system, developed by CEN-CLC/JTC 24. They were requested by the Commission under Standardisation Request M/604, and at the time of that report they had not yet been cited in the Official Journal, which is the step that can give presumption of conformity. [Inference] The citation status may have changed since; check the Official Journal. [cdxsystem](https://public.cdxsystem.com/en/web/cdx/w/first-european-standards-for-the-digital-product-passport-published)[cdxsystem](https://public.cdxsystem.com/de/web/cdx/w/first-european-standards-for-the-digital-product-passport-published)

- **EN 18216:2026, data exchange protocols.** It defines secure data exchange protocols and formats so that DPP data moves between systems in a structured, machine-readable and interoperable way. [cdxsystem](https://public.cdxsystem.com/web/cdx/w/eu-digital-product-passport-what-the-new-technical-standards-mean-for-your-business)
- **EN 18219:2026, unique identifiers.** It covers unique product, economic operator and facility identifiers, with granularity at model, batch or individual item level. It describes ID schemes that use issuing agencies, self-issuing systems, or a combination of both. [genorma](https://genorma.com/en/standards/en-18219-2026-1)[genorma](https://genorma.com/en/standards/en-18219-2026-1)
- **EN 18220:2026, data carriers.** It specifies requirements for physical carriers such as QR codes and NFC chips that link a product to its passport. [cdxsystem](https://public.cdxsystem.com/web/cdx/w/eu-digital-product-passport-what-the-new-technical-standards-mean-for-your-business)
- **EN 18221:2026, storage, archiving and persistence.** It includes a decentralized approach and rules that keep passport data available even if the originating company is no longer active. [cdxsystem](https://public.cdxsystem.com/de/web/cdx/w/eu-digital-product-passport-what-the-new-technical-standards-mean-for-your-business)
- **EN 18222:2026, APIs.** It standardizes API specifications for DPP platforms, covering lifecycle management, searchability and security. [cdxsystem](https://public.cdxsystem.com/de/web/cdx/w/eu-digital-product-passport-what-the-new-technical-standards-mean-for-your-business)
- **EN 18223:2026, system interoperability.**
- **Pending:** FprEN 18239 (access rights, IT security, business confidentiality) and FprEN 18246 (data authentication, integrity, tamper-evidence) were expected around September 2026. Their final status should be verified. [cdxsystem](https://public.cdxsystem.com/de/web/cdx/w/eu-digital-product-passport-what-the-new-technical-standards-mean-for-your-business)

These standards are product-agnostic. They define how a passport is identified, accessed, exchanged, stored and interpreted, but not which data a given product must carry; that stays in the delegated acts. [wiot-group](https://wiot-group.com/think/en/news/cen-cenelec-six-eu-dpp-standards-en-18xxx/)

### Reference Architecture

The diagram shows the layers of a DPP deployment in a tiered supply chain.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" width="900" height="500" role="img">
<title>DPP and Data Space Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="500" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">DPP and Data Space Reference Architecture (svg_diagram)</text>
<rect x="20" y="80" width="210" height="90" rx="8" fill="#fff4d6" stroke="#8a6d00" />
<text x="125" y="110" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Physical product</text>
<text x="125" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Data carrier: QR / NFC / RFID</text>
<text x="125" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Unique ID (model / batch / item)</text>
<rect x="320" y="50" width="240" height="60" rx="8" fill="#e6f0ff" stroke="#1f4e99" />
<text x="440" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">EU DPP Registry</text>
<text x="440" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Identifiers + registration data</text>
<rect x="320" y="140" width="240" height="60" rx="8" fill="#e6f0ff" stroke="#1f4e99" />
<text x="440" y="166" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Resolver / DPP API</text>
<text x="440" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Link resolution, access control</text>
<rect x="320" y="230" width="240" height="70" rx="8" fill="#e6f0ff" stroke="#1f4e99" />
<text x="440" y="256" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Brand-owner passport store</text>
<text x="440" y="275" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Aggregated DPP (access tiers)</text>
<text x="440" y="291" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">+ independent backup copy</text>
<rect x="650" y="60" width="230" height="70" rx="8" fill="#e3f6e8" stroke="#1d6b34" />
<text x="765" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Tier-1 supplier connector</text>
<text x="765" y="106" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Component DPP + attestations</text>
<rect x="650" y="160" width="230" height="70" rx="8" fill="#e3f6e8" stroke="#1d6b34" />
<text x="765" y="186" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Tier-2 supplier connector</text>
<text x="765" y="206" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Material / process data</text>
<rect x="650" y="260" width="230" height="70" rx="8" fill="#e3f6e8" stroke="#1d6b34" />
<text x="765" y="286" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Tier-N supplier connector</text>
<text x="765" y="306" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Origin, mine / smelter data</text>
<rect x="20" y="390" width="860" height="80" rx="8" fill="#f1e6ff" stroke="#5b2a99" />
<text x="450" y="418" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Data space trust layer</text>
<text x="450" y="440" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Identity (DIDs, verifiable credentials) | Policies (ODRL) | Catalog | Contract negotiation | Transfer (DSP)</text>
<text x="450" y="458" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Governance authority, onboarding, and rulebook</text>
<line x1="230" y1="125" x2="318" y2="170" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="440" y1="200" x2="440" y2="228" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="440" y1="112" x2="440" y2="138" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<line x1="650" y1="95" x2="562" y2="250" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="650" y1="195" x2="562" y2="265" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="650" y1="295" x2="562" y2="285" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="765" y1="332" x2="765" y2="388" stroke="#5b2a99" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="440" y1="302" x2="440" y2="388" stroke="#5b2a99" stroke-width="1.5" stroke-dasharray="5,4" />
</svg>

### Core Building Blocks of a DPP

#### Unique Identifiers

Identifiers must be globally unique, persistent and resolvable. Three identifier classes are needed: product, economic operator and facility. Common candidate schemes (the scheme choice is delegated-act dependent):

- GS1 Digital Link with GTIN plus serial or batch (see the example below).
- ISO/IEC 15459-based unique identifiers (issuing-agency model).
- Self-issued identifiers such as UUID-based URNs, where permitted.

```text
https://id.example.com/01/09506000134352/10/LOT2026A/21/SN0001234
|                |  GTIN          |  batch      |  serial
```

Granularity drives cost and capability. Model-level identifiers are cheap but cannot carry batch or item data. Item-level identifiers support per-unit carbon footprint, repair history and ownership transfer, but they multiply the data volume.

#### Data Carriers

A carrier is the physical means by which a person or machine reaches the passport. Typical options are QR code or other 2D matrix, NFC and RFID. Selection criteria are durability over the product life, scannability at end-of-life, and whether the code can be printed on the product or only on packaging. [Inference] Items with long lifetimes or harsh environments (industrial batteries, steel structures) tend to favor engraved or laser-marked codes plus a redundant carrier.

#### Resolver and Access Layer

A resolver maps an identifier to one or more resources (public passport view, supplier-restricted view, recycler view). It must apply role-based access, because a single identifier serves several audiences. A common pattern is HTTP content negotiation or link-type parameters on the identifier URL.

#### Storage and Persistence

The passport must remain available for the product's lifetime, including after the issuing company ceases operating. This drives three requirements: an independent backup copy held by a third party, stable identifier resolution (no dependence on a single domain), and versioned, auditable updates.

#### Registry

The central registry is an index, not a content repository. Operators register identifiers and mandatory registration data so that authorities (for example customs) can verify that a passport exists.

### Data Model Design

A DPP data model typically has a **static** part (design, composition, certifications), a **batch** part (production data) and a **dynamic** part (use-phase events, repairs, state of health). Each attribute is tagged with an audience.

**Example** (illustrative structure only, not an official schema):

```json
{
  "@context": ["https://example.org/dpp/v1/context.jsonld"],
  "passportId": "urn:dpp:example:battery:SN0001234",
  "productId": "https://id.example.com/01/09506000134352/21/SN0001234",
  "economicOperator": { "id": "did:web:oem.example.com", "role": "manufacturer" },
  "facility": { "id": "urn:facility:example:plant-07" },
  "composition": [
    {
      "componentId": "https://id.supplier1.example/01/09506000134999/10/LOT77",
      "tier": 1,
      "access": "supplier-restricted",
      "ref": "dsp://supplier1.example/assets/cell-dpp-LOT77"
    }
  ],
  "sustainability": {
    "carbonFootprintKgCO2e": 3508,
    "recycledContent": { "cobalt": 0.14 },
    "verification": { "type": "third-party", "credentialRef": "urn:vc:example:cf-2026-001" }
  },
  "audienceViews": {
    "public": ["productId", "sustainability.carbonFootprintKgCO2e"],
    "legitimateInterest": ["composition", "sustainability.recycledContent"],
    "authorities": ["*"]
  },
  "version": 3,
  "updated": "2026-11-08T10:00:00Z"
}
```

**Design rules**

- Use semantic, machine-readable formats (JSON-LD or similar) with controlled vocabularies, so that data from different suppliers can be compared.
- Separate **claims** from **evidence**: the passport holds the value, a verifiable credential holds the verification.
- Never copy supplier confidential data upstream; hold a *reference* plus a computed or attested aggregate.
- Version every change, and keep prior versions retrievable for audit.

### Data Spaces

A data space combines an agreement layer (governance, rules, business model) with a technical layer (connectors, identity, catalog). It is not a central database: data stays with its owner and moves peer-to-peer, subject to policy.

#### Roles

- **Provider**: owns the asset (for example a cell supplier's component DPP) and attaches usage policy.
- **Consumer**: requests access (the OEM building the aggregated passport).
- **Governance authority**: defines the rulebook and onboards participants.
- **Operating company or service provider**: runs shared services such as the credential issuer, portal and catalog.

#### Technical Building Blocks

- **Connector**: the component that lets a business application exchange data with other participants.
- **Federated catalog**: lets consumers discover assets published by providers.
- **Identity and wallet**: verifiable credentials held in a credential service.
- **Policy engine**: evaluates usage policies, commonly expressed in ODRL.

#### Protocols and Open-Source Implementations

- The Dataspace Protocol is at version 2025-1 and the Decentralized Claims Protocol at v1.0.1, with Eclipse Dataspace Components (EDC) as the core open-source implementation. [github](https://dataspacebuilder.github.io/website/docs/reference/community)
- EDC provides a connector, federated catalog, identity hub, registration service and management dashboard as reusable framework components. [fhg](https://s.fhg.de/js10)
- DCP specifies how connectors and wallets exchange verifiable credentials and presentations, and how an identity provider issues them. [github](https://catenax-ev.github.io/docs/Io/standards/CX-0018-DataspaceConnectivity)
- In Catena-X, the connectivity standard CX-0018 requires providers and consumers to expose catalog, contract negotiation and transfer process endpoints plus version metadata, following the HTTPS binding of the Dataspace Protocol. Every Catena-X participant has a unique, unchangeable business partner number (BPN). [github](https://catenax-ev.github.io/branch/copilot-add-json-extension-visualization/docs/next/standards/CX-0018-DataspaceConnectivity)[github](https://catenax-ev.github.io/docs/Io/standards/CX-0018-DataspaceConnectivity)
- Other EDC-based initiatives include Factory-X (manufacturing), the Mobility Data Space and EONA-X (tourism and mobility). ISO/IEC 20151 addresses dataspace concepts and characteristics. [github](https://dataspacebuilder.github.io/website/docs/reference/community)
- The International Data Spaces Association (IDSA) supplies a reference architecture and rulebook, and Gaia-X supplies a trust framework. [Inference] Which one a given DPP deployment adopts depends on the sector ecosystem.

**Important distinction.** [Inference] The published DPP standards define system-level exchange, identification and API behavior; they do not, by the sources reviewed, mandate a data space connector stack. Data spaces are an *implementation option* for the supplier-to-OEM data cascade, and the battery and automotive ecosystems have taken it up most visibly.

#### Connector Interaction

```mermaid
sequenceDiagram
    participant OEM as OEM Connector (Consumer)
    participant T1 as Tier-1 Connector (Provider)
    participant IDP as Credential Service
    OEM->>IDP: Request verifiable presentation
    IDP-->>OEM: Presentation (membership, role)
    OEM->>T1: CatalogRequestMessage
    T1-->>OEM: Catalog (assets + offers with policy)
    OEM->>T1: ContractRequestMessage (offer id)
    T1->>T1: Evaluate policy against credentials
    T1-->>OEM: ContractAgreementMessage
    OEM->>T1: TransferRequestMessage (agreement id)
    T1-->>OEM: Component DPP data (pull or push)
    OEM->>OEM: Verify, aggregate, update brand-owner DPP
```

**Example: catalog request** (illustrative; message shapes and paths are version dependent, so verify them against the DSP 2025-1 specification):

```json
{
  "@context": ["https://w3id.org/dspace/2025/1/context.jsonld"],
  "@type": "CatalogRequestMessage",
  "filter": []
}
```

**Example: usage policy in ODRL** (illustrative; the vocabulary of left operands depends on the data space):

```json
{
  "@context": ["http://www.w3.org/ns/odrl.jsonld"],
  "@type": "Offer",
  "uid": "urn:policy:cell-dpp-restricted",
  "permission": [{
    "action": "use",
    "constraint": [
      { "leftOperand": "membership", "operator": "eq", "rightOperand": "active" },
      { "leftOperand": "purpose", "operator": "eq", "rightOperand": "dpp-aggregation" }
    ]
  }]
}
```

### DPP Data Cascade Across Tiers

Each tier either exposes its own component DPP or provides attested data to the tier above. The brand owner then builds an aggregated passport.

```mermaid
flowchart TD
    TN["Tier-N: raw material origin and process data"] -->|attested data via connector| T2["Tier-2: material or subcomponent DPP"]
    T2 -->|component data and credentials| T1["Tier-1: component DPP"]
    T1 -->|component DPP via contract| OEM["OEM: aggregated product DPP"]
    OEM -->|register identifier| REG["EU DPP Registry"]
    OEM -->|resolver and access tiers| USERS["Public, supplier, recycler, authority views"]
    OEM -->|backup copy| BK["Independent backup provider"]
```

#### Integration Patterns

| Pattern | How it works | Strength | Weakness |
| --- | --- | --- | --- |
| Nested passports | Each tier publishes a component DPP; parent references child identifiers | Clean ownership, scales by tier | Depends on every tier being onboarded |
| Aggregate-and-attest | Tier sends computed values plus a verifiable credential; raw data stays private | Protects confidential recipes and costs | Requires trusted verifiers |
| Brokered data hub | A platform operator stores supplier data on their behalf | Low barrier for small suppliers | Concentration and lock-in risk |
| Hybrid | Large tiers use connectors; long-tail suppliers use a hosted service | Practical coverage | Two integration paths to maintain |

#### Aggregation Mathematics

**Carbon footprint.** The product footprint is the sum of own-process emissions and the footprint of each purchased component:

$$CF_{product} = CF_{own} + \sum_{i=1}^{n} q_i \cdot cf_i$$

where $q_i$ is the quantity of component $i$ and $cf_i$ is its per-unit footprint, itself computed upstream by the supplier.

**Example.** A battery pack with cells, a battery management system (BMS) and a housing: $CF_{own} = 160$ kg CO₂e, cells $= 3100$, BMS $= 38$, housing $= 210$ (quantity 1 each, in kg CO₂e).

$$CF_{product} = 160 + 3100 + 38 + 210 = 3508$$

**Output:** 3508 kg CO₂e, matching the value in the sample passport above. These figures are made up for illustration.

**Mass-weighted recycled content.** For a material sourced from several suppliers:

$$R = \frac{\sum_i m_i r_i}{\sum_i m_i}$$

**Example.** Supplier A: 6 kg at 20 percent, supplier B: 4 kg at 5 percent.

$$R = \frac{6 \cdot 0.20 + 4 \cdot 0.05}{6 + 4} = \frac{1.4}{10} = 0.14$$

**Output:** 14 percent recycled content.

**Traceability coverage.** Let $V$ be the set of inputs with verified provenance:

$$C = \frac{\sum_{i \in V} m_i}{\sum_i m_i}$$

Tracking $C$ per tier shows where visibility collapses, which usually happens beyond Tier-2.

### Worked Walkthrough: Battery Passport Data Flow

1. **Identify.** The OEM assigns a unique identifier per battery and encodes it in a QR code on the pack (mandatory from 18 February 2027 for the in-scope categories).
2. **Onboard suppliers.** Tier-1 cell and BMS suppliers join the data space, obtain credentials and publish component DPP assets with policies.
3. **Negotiate.** The OEM connector discovers the assets, negotiates contracts and pulls data (see the sequence diagram above).
4. **Aggregate.** The OEM computes the footprint and recycled-content values, attaches evidence credentials and builds audience views.
5. **Register and publish.** The OEM registers the identifier and configures the resolver for the public, legitimate-interest and authority views.
6. **Maintain.** State-of-health, repair and ownership events update the dynamic section; each update is versioned.
7. **End of life.** A recycler scans the code, presents credentials and receives the restricted view needed for dismantling.

The access rights for the recycler step depend on the implementing act discussed earlier, so the exact access matrix is subject to change.

### Governance, Security and Data Quality

- **Identity.** Use decentralized identifiers and verifiable credentials for organizations rather than shared passwords or static API keys.
- **Authorization.** Evaluate policy at contract negotiation *and* enforce it at transfer; log both.
- **Integrity.** Sign passports and credentials; plan for tamper-evidence in line with the integrity standard still in approval.
- **Confidentiality.** Hold commercially sensitive values behind restricted views; share aggregates and attestations upstream.
- **Data quality.** Define schemas, units and validation rules per attribute, and reject malformed supplier data at the connector boundary.
- **Product carbon footprint exchange.** Industry methodologies such as the WBCSD PACT Pathfinder framework are commonly used to standardize footprint data exchange between tiers. [Unverified] Whether a given delegated act will reference such a methodology is not yet known.
- **Availability.** Design for passport lookup at the scan point even when a supplier connector is offline: cache aggregates at the brand owner and keep upstream data asynchronous.

### Common Pitfalls

- Treating the QR code as the deliverable and neglecting the data model behind it.
- Using unresolvable or domain-bound identifiers that break if the company restructures.
- Copying supplier data into the OEM system without usage-policy tracking, which creates compliance and confidentiality exposure.
- Assuming Tier-1 visibility equals Tier-N visibility; coverage metrics often reveal large blind spots.
- Hard-coding a data model before the product delegated act is adopted; keep schemas versioned and extensible.
- Over-engineering item-level passports where model or batch granularity satisfies the requirement.

### Maturity Roadmap

1. **Foundation:** identifier scheme, carrier selection, resolver, minimal passport store.
2. **Supplier integration:** onboard Tier-1 via connector or hosted service, define schemas and policies.
3. **Verification:** add credentials, third-party attestation and audit logs.
4. **Depth:** extend to Tier-2 and below, add dynamic lifecycle events, and integrate with repair and recycling partners.
5. **Ecosystem:** join sector data spaces, align with delegated-act schemas and registry processes.

Behavior of specific products, protocol message formats and regulatory dates can vary by version and jurisdiction; confirm them against current primary sources.

**Conclusion**

Digital Product Passports turn regulatory disclosure into an architectural problem: identify the product, carry the identifier, resolve it, store the data durably, and control who sees which part. Data spaces solve the multi-tier part of that problem by letting suppliers share verified data under enforceable policy without surrendering ownership or central control. The standards stack is now in place, the registry is operational, and the battery passport sets the first hard deadline.

**Related Topics**

- Product Carbon Footprint exchange methodologies and verification
- Verifiable credentials and decentralized identifiers in supply chains
- GS1 Digital Link and ISO/IEC 15459 identifier design
- ODRL usage policy modeling and enforcement
- Eclipse Dataspace Components deployment and operations
- Gaia-X trust framework and IDSA reference architecture
- ESPR delegated acts and product-group data requirements
- Battery Regulation due diligence and access-rights implementing act
- Multi-tier supplier onboarding and data quality governance
- Circular economy data flows: repair, reuse, remanufacturing and recycling
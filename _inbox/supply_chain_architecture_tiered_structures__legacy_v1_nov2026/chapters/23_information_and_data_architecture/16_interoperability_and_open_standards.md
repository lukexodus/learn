## Interoperability and Open Standards


### Overview

**Interoperability** is the ability of independent systems, organizations and processes to exchange data and use it correctly without custom, pairwise engineering. **Open standards** are publicly specified, vendor-neutral agreements (formats, protocols, vocabularies, identifiers) that make this possible at scale.

In a tiered supply chain, interoperability is the precondition for every other data capability. Tiers run different ERP systems, spreadsheets and legacy EDI, and they sit under different jurisdictions and vendors. Without shared standards, each OEM-supplier link is a bespoke project, and visibility collapses beyond Tier-1.

**Refresher: tiered supply chain.** Suppliers are ranked by distance from the brand owner: Tier-1 supplies the OEM directly, Tier-2 supplies Tier-1, and so on to raw materials (Tier-N).

**Refresher: Digital Product Passport (DPP).** A DPP is a structured digital record of a product, reachable through a data carrier and a unique identifier, with different parts visible to different audiences.

**Refresher: data space.** A data space is a decentralized arrangement in which organizations share data under agreed rules, each keeping control of its own data.

#### The Integration Arithmetic

With $n$ organizations exchanging data, pairwise (point-to-point) integration needs up to:

$$I_{p2p} = \frac{n(n-1)}{2}$$

interfaces, whereas a shared standard needs one adapter per organization:

$$I_{std} = n$$

**Example.** For $n = 50$ trading partners:

$$I_{p2p} = \frac{50 \cdot 49}{2} = 1225 \qquad I_{std} = 50$$

**Output:** 1225 bespoke interfaces versus 50 adapters. The gap grows quadratically with network size, which is why standards matter most in wide, multi-tier networks.

**Key Points**

- Interoperability has several layers (technical, syntactic, semantic, process, legal, trust); fixing only one layer leaves the others broken.
- "Open" is about governance, licensing and access, not only about a published document.
- Standards work best when combined into *profiles*: constrained, testable subsets for a specific use case.
- Tiered networks need graduated conformance levels so small suppliers can join without enterprise tooling.
- Regulation is increasingly turning interoperability from a goal into a compliance requirement.

### Interoperability Layers

| Layer | Question answered | Supply chain example | Typical standards |
| --- | --- | --- | --- |
| Technical / transport | Can systems connect and exchange bytes securely? | HTTPS, message queues, mutual TLS | HTTP, TLS, AMQP, MQTT, AS4 |
| Syntactic | Can the receiver parse the message? | JSON, XML, EDI segment structure | JSON Schema, XSD, UN/EDIFACT, ANSI X12 |
| Semantic | Does the receiver interpret meaning the same way? | "Net weight" means kilograms of the product, not of packaging | Vocabularies, ontologies, common data dictionaries, code lists |
| Process / organizational | Do both sides follow compatible workflows? | Order, ship notice, receipt, invoice sequence | Process models, business transaction profiles |
| Legal / policy | Are the rules for use aligned? | Data-sharing terms, confidentiality, liability | Contracts, regulation, data space rulebooks |
| Trust / security | Can parties rely on identity and integrity? | Signed passports, verified suppliers | Verifiable credentials, PKI, digital signatures |

The EU Data Act's interoperability provisions use the same framing: syntactic and semantic interoperability as defined by ISO and IEC appear in its text, and policy interoperability is treated as a separate concern.

### What Makes a Standard Open

A practical checklist:

1. **Publicly accessible specification** (free to read, or at least obtainable without NDA).
2. **Open, documented process** for proposing and approving changes.
3. **Non-discriminatory licensing:** royalty-free or fair, reasonable and non-discriminatory (FRAND) IP terms.
4. **Vendor-neutral governance:** no single company controls the roadmap.
5. **Reference implementation and conformance tests,** so claims of compliance can be verified.
6. **Stable versioning policy** with published deprecation rules.

Three terms are often confused:

- **Open standard:** a specification governed openly (for example, ISO, W3C, GS1, UN/CEFACT, IDTA, Eclipse working groups).
- **Open source:** software released under a license that allows use, modification and redistribution. An open-source library can implement a closed format, and an open standard can have only commercial implementations.
- **De facto standard:** widely adopted but possibly controlled by one vendor.

**Standards bodies by type**

| Type | Examples | Typical strength |
| --- | --- | --- |
| Formal (national, regional, international) | ISO, IEC, CEN, CENELEC | Legal weight, regulatory citation |
| Industry consortia | GS1, IDTA, OPC Foundation, IDSA | Domain depth, fast iteration |
| Open web and internet bodies | W3C, IETF, OASIS | Horizontal technologies (identity, formats, protocols) |
| UN agencies | UN/CEFACT | Cross-border trade facilitation |
| Open-source foundations | Eclipse Foundation, CNCF | Reference implementations |

[Inference] Which body's standard is "best" depends on the use case. Regulation tends to favor formal standards for citation, while fast-moving data exchange patterns often originate in consortia and are later formalized.

### The Standards Landscape for Supply Chain Data

#### Identification and Data Carriers

- **GS1 identifiers:** GTIN (trade item), GLN (location or party), SSCC (logistic unit), serial and batch attributes.
- **GS1 Digital Link:** encodes GS1 identifiers in web-resolvable URIs, so one QR code can serve both retail and information scenarios.
- **ISO/IEC 15459:** identification scheme framework based on issuing agencies.
- **DPP identifier and carrier standards:** EN 18219:2026 covers unique product, operator and facility identifiers at model, batch or item level, and EN 18220:2026 covers data carriers such as QR codes and NFC chips.

#### Business Documents and Transactions

- **UN/EDIFACT** and **ANSI X12:** long-established EDI syntaxes still dominant in many tiers.
- **UBL (ISO/IEC 19845)** and **Peppol BIS:** XML business documents and a network model for orders, invoices and despatch advice.
- **UN/CEFACT Cross Industry Invoice and reference data models:** semantic models independent of syntax.
- **ISO 20022:** financial messaging for payments and trade finance.

#### Visibility and Traceability Events

- EPCIS 2.0 is a GS1 standard intended to let disparate applications create and share visibility event data within and across enterprises. It was published as ISO/IEC 19987:2024 in March 2024 and replaced the 2017 edition that defined version 1.2. [standard](https://online.standard.no/en/isoiec-19987-2024)[afnor](https://www.boutique.afnor.org/en-gb/standard/iso-iec-199872024/information-technology-epc-information-services-epcis/xs142829/416402)
- Changes in the 2.0 edition include a new AssociationEvent, a new "How" event dimension, and persistent disposition values that indicate a non-transient business state. The companion Core Business Vocabulary is ISO/IEC 19988. [iteh](https://iteh.es/catalog/standards/iso/d799a114-aba0-4b07-a3c4-45ff1edfb30f/iso-iec-19987-2024)

#### Product Data and Classification

- **GDSN** (Global Data Synchronisation Network), **ETIM**, **ECLASS** (based on IEC 61360-style data dictionaries), **IEC Common Data Dictionary**, **UNSPSC** and the **Harmonized System** (customs classification).

#### Industrial and Digital Twin Data

- **Asset Administration Shell (AAS):** a standardized digital representation of an asset defined in IEC 63278-1:2023, maintained in the IDTA specification series. Version 3.2.0 of the AAS API specification (IDTA-01002) is aligned with metamodel version 3.2, and the AAS security specification covers access tokens and access rules for authorization. [industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2026/07/IDTA-01002-3-2_SpecificationAssetAdministrationShell_Part2_API.pdf)[industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2026/07/IDTA-01004-3-1_AAS-Specification_Part4_Security.pdf)
- The Asset Interfaces Description submodel was updated to version 1.1 in April 2026 and an OPC UA Server Datasheet submodel (version 1.0, May 2026) describes the OPC UA server responsible for an asset. These submodels bridge shop-floor protocols such as OPC UA and MQTT to AAS. [industrialdigitaltwin](https://industrialdigitaltwin.org/en/wp-content/uploads/sites/2/2026/04/IDTA-02017-1-1_Submodel_Asset-Interfaces-Description.pdf)[industrialdigitaltwin](https://industrialdigitaltwin.org/en/wp-content/uploads/sites/2/2026/06/IDTA-02009-1-0_Submodel_OPC-UA-Server-Data-Sheet.pdf)
- **OPC UA (IEC 62541)** and **MQTT (ISO/IEC 20922)** for machine and sensor connectivity.

#### Transparency, Credentials and Passports

- **W3C Verifiable Credentials and Decentralized Identifiers (DIDs)** as the trust substrate.
- **UN Transparency Protocol (UNTP):** a public-good interoperability framework from UN/CEFACT that makes sustainability information discoverable, linkable and verifiable across value chains without centralizing data. Its credentials include the Digital Product Passport, Digital Traceability Event and Verifiable Credentials Profile, and it builds on existing identifiers rather than replacing them. [europa](https://transition-pathways.europa.eu/textiles/news/united-nations-transparency-protocol-untp)[unicc](https://spec-untp-fbb45f.opensource.unicc.org/docs/0.7.0/specification/)
- Version 0.7.0 completed public review, with version 1.0 expected by 1 September 2026. [Unverified] Check the UNTP site for whether 1.0 has since been released and which version your tooling targets. [unicc](https://spec-untp-fbb45f.opensource.unicc.org/docs/0.7.0/specification/)
- **EU DPP system standards (CEN/CENELEC JTC 24):** six standards were published on 27 May 2026 covering data exchange protocols, unique identifiers, data carriers, storage and persistence, APIs and system interoperability (EN 18216, 18219, 18220, 18221, 18222 and 18223). They are product-agnostic: they define how a passport is identified, accessed, exchanged, stored and interpreted, not which data a product must carry. [cdxsystem](https://public.cdxsystem.com/en/web/cdx/w/first-european-standards-for-the-digital-product-passport-published)[wiot-group](https://wiot-group.com/think/en/news/cen-cenelec-six-eu-dpp-standards-en-18xxx/)

#### Data Sharing Infrastructure

- **Dataspace Protocol (DSP)** and **Decentralized Claims Protocol (DCP)** from the Eclipse Dataspace Working Group, with version 2025-1 of DSP and version 1.0.1 of DCP as the current versions listed by one community reference. [github](https://dataspacebuilder.github.io/website/docs/reference/community)
- A DCP-based identity check, DSP catalog and contract negotiation, and Data Plane Signaling between control and data planes form the layered protocol model. [github](https://dataspacebuilder.github.io/website/docs/concepts/protocols)
- **ISO/IEC 20151** (dataspace concepts and characteristics).

#### Logistics and Transport

- **eFTI** (EU electronic freight transport information): a delegated regulation (EU) 2024/2024 establishes the eFTI common data set and data subsets, and Implementing Regulation (EU) 2025/2243 sets functional requirements for eFTI platforms. [europa](https://transport.ec.europa.eu/news-events/news/towards-paperless-freight-transport-eu-takes-step-forward-efti-regulation-implementation-2025-01-09_en)[europa](https://eur-lex.europa.eu/eli/reg_impl/2025/2243/oj)
- **IATA ONE Record** (linked-data model for air cargo) and **DCSA standards** (container shipping track and trace, electronic bills of lading), both industry-led.

#### Sustainability Data

- **WBCSD PACT Pathfinder** (product carbon footprint exchange), **GHG Protocol**, **ISO 14067** (product carbon footprint), **ISO 14040/14044** (life cycle assessment), **EN 15804** (construction product environmental declarations).

#### Horizontal Technologies

- **REST and OpenAPI**, **AsyncAPI**, **JSON Schema**, **JSON-LD**, **SHACL**, **SKOS/OWL**, **CloudEvents**, **OAuth 2.0 and OpenID Connect**.

### Semantic Interoperability

Syntax gets bytes parsed; semantics ensures shared meaning. Failures here are the most expensive because they are silent: a message validates and still means the wrong thing.

#### Techniques

- **Common data dictionaries and code lists:** reference the same unit codes (for example UN/ECE Recommendation 20), country codes (ISO 3166), currency codes (ISO 4217) and product classification codes.
- **Shared vocabularies and ontologies:** each data element has a persistent identifier (an IRI) and a definition.
- **JSON-LD contexts:** map local field names to shared vocabulary terms without forcing every system to rename fields.
- **Validation shapes (SHACL or JSON Schema):** machine-checkable constraints on structure and values.
- **Mapping tables with provenance:** record how each local field maps to the shared term and who approved the mapping.
- **Canonical (pivot) model:** translate every partner format to and from one agreed model instead of to every other partner format.

**Example** (EPCIS 2.0 style event in JSON-LD; identifiers and values are illustrative, and exact context and vocabulary details are version dependent, so verify against the specification):

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-11-08T10:00:00Z",
  "epcisBody": {
    "eventList": [
      {
        "type": "ObjectEvent",
        "eventTime": "2026-11-08T09:30:00.000Z",
        "eventTimeZoneOffset": "+01:00",
        "epcList": ["urn:epc:id:sgtin:4012345.011111.987"],
        "action": "OBSERVE",
        "bizStep": "shipping",
        "disposition": "in_transit",
        "readPoint": { "id": "urn:epc:id:sgln:4012345.00001.0" },
        "bizLocation": { "id": "urn:epc:id:sgln:4012345.00002.0" }
      }
    ]
  }
}
```

The *what* (product), *when*, *where*, *why* (business step and disposition) structure lets any consumer reconstruct the same story regardless of which system produced the event.

#### Semantic Pitfalls

- Same word, different meaning (for example "lead time" measured from order or from confirmation).
- Unit ambiguity (kilograms versus pounds; per unit versus per batch).
- Free-text enumerations (dozens of spellings of "recycled").
- Version drift of code lists (a country or classification code deprecated in one party's table).

### Syntactic and Technical Interoperability

#### Interface Design Principles

- Publish machine-readable contracts (OpenAPI for request-response, AsyncAPI for events).
- Use standard media types and content negotiation.
- Make operations idempotent (client-supplied request identifiers) so retries do not create duplicates.
- Support pagination, filtering and incremental sync (change tokens or event feeds).
- Return structured errors with stable codes.
- Use standard authentication: OAuth 2.0 client credentials, mutual TLS, or verifiable-credential-based tokens in data spaces.

**Example** (OpenAPI fragment, illustrative event capture endpoint):

```yaml
openapi: 3.1.0
info:
  title: Supply Chain Event Capture API
  version: 1.2.0
paths:
  /capture:
    post:
      operationId: captureEvents
      parameters:
        - name: Idempotency-Key
          in: header
          required: true
          schema: { type: string, maxLength: 64 }
      requestBody:
        required: true
        content:
          application/ld+json:
            schema: { $ref: "#/components/schemas/EpcisDocument" }
      responses:
        "202": { description: Accepted for processing }
        "400": { description: Schema or semantic validation failed }
        "401": { description: Authentication required }
        "409": { description: Duplicate Idempotency-Key with different body }
components:
  schemas:
    EpcisDocument:
      type: object
      required: [type, schemaVersion, epcisBody]
```

#### Schema Evolution Rules

| Change | Compatible? | Guidance |
| --- | --- | --- |
| Add optional field | Backward compatible | Allowed in a minor version; consumers ignore unknown fields |
| Add required field | Breaking | Major version, with migration period |
| Rename or remove field | Breaking | Deprecate first, remove only in a major version |
| Narrow a value range | Breaking | Treat as a new major version |
| Widen an enum | Usually compatible for producers, risky for strict consumers | Announce ahead of time and require tolerant readers |

Adopt semantic versioning for schemas and publish a deprecation policy (for example, support the previous major version for at least 12 months). Consumers should follow the tolerant-reader principle: ignore unknown fields, fail clearly on missing required ones.

**Example** (Python, schema validation plus identifier check; illustrative):

```python
from jsonschema import Draft202012Validator

schema = {
    "type": "object",
    "required": ["gtin", "netWeight"],
    "properties": {
        "gtin": {"type": "string", "pattern": "^[0-9]{14}$"},
        "netWeight": {
            "type": "object",
            "required": ["value", "unit"],
            "properties": {
                "value": {"type": "number", "exclusiveMinimum": 0},
                "unit": {"enum": ["KGM", "GRM"]},
            },
        },
    },
}

def gtin_check_digit_ok(gtin: str) -> bool:
    digits = [int(c) for c in gtin]
    check = digits.pop()
    total = sum(d * (3 if i % 2 == 0 else 1) for i, d in enumerate(reversed(digits)))
    return (10 - total % 10) % 10 == check

payload = {"gtin": "09506000134352", "netWeight": {"value": 12.5, "unit": "KGM"}}
errors = [e.message for e in Draft202012Validator(schema).iter_errors(payload)]
print(errors, gtin_check_digit_ok(payload["gtin"]))
```

**Output:**

```text
[] True
```

An empty error list means the structure is valid, and `True` means the GTIN check digit is correct. Note that structural validity and a correct check digit say nothing about whether the GTIN actually exists in the issuing registry, which needs a separate lookup.

### Integration Architecture Patterns

| Pattern | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Point-to-point | Direct custom interface per partner | Fast for one partner | Quadratic growth, brittle |
| Hub-and-spoke / integration platform | Central broker translates between formats | Centralized control | Single point of failure and lock-in risk |
| Canonical model | Everyone maps to one shared model | Linear adapter count | Model governance burden |
| API-led / federated | Each party exposes standard APIs | Autonomy, reuse | Requires consistent profiles |
| Event backbone | Producers publish events, consumers subscribe | Loose coupling, near-real-time | Needs schema governance |
| Network model (four-corner) | Access points route standardized documents | Broad reach, one connection to many | Depends on network governance |
| Data space connectors | Policy-aware peer-to-peer exchange | Data sovereignty | Onboarding and trust overhead |

Peppol's four-corner pattern shows how one standard connection can reach many partners:

```mermaid
flowchart LR
    S["Supplier system (corner 1)"] --> AP1["Sender access point (corner 2)"]
    AP1 -->|"discover receiver capabilities"| SMP["Capability lookup and locator services"]
    AP1 -->|"signed document over standard protocol"| AP2["Receiver access point (corner 3)"]
    AP2 --> B["Buyer system (corner 4)"]
```

A common safeguard in any pattern is an **anti-corruption layer**: an adapter that translates partner or legacy formats into the internal model at the boundary, so that foreign formats never leak into core systems.

### Interoperability in Tiered Supply Chains

Tiers differ sharply in digital maturity. A Tier-N mine or farm may have only a spreadsheet and a phone; a Tier-1 manufacturer may run a modern ERP. A single high-bar requirement shuts out the long tail, and a single low-bar requirement wastes the capable tiers. The solution is **graduated conformance levels** within one shared semantic model.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" role="img">
<title>Interoperability Stack and Conformance Levels (svg_diagram)</title>
<rect x="0" y="0" width="900" height="520" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Interoperability Stack and Conformance Levels (svg_diagram)</text>

<text x="265" y="55" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Interoperability layers</text>

<rect x="30" y="65" width="470" height="56" rx="8" fill="`#f1e6ff`" stroke="`#5b2a99`" />

<text x="265" y="89" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Legal and policy</text>

<text x="265" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Regulation, rulebooks, data-sharing contracts</text>

<rect x="30" y="133" width="470" height="56" rx="8" fill="#e8e8e8" stroke="#444444" />
<text x="265" y="157" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Process and organizational</text>
<text x="265" y="176" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Shared workflows, roles, service levels</text>
<rect x="30" y="201" width="470" height="56" rx="8" fill="#e3f6e8" stroke="#1d6b34" />
<text x="265" y="225" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Semantic</text>
<text x="265" y="244" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Vocabularies, code lists, common data dictionary</text>
<rect x="30" y="269" width="470" height="56" rx="8" fill="#fff4d6" stroke="#8a6d00" />
<text x="265" y="293" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Syntactic</text>
<text x="265" y="312" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">JSON, XML, EDI, JSON Schema, JSON-LD</text>
<rect x="30" y="337" width="470" height="56" rx="8" fill="#e6f0ff" stroke="#1f4e99" />
<text x="265" y="361" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Technical and transport</text>
<text x="265" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">HTTPS, messaging, mutual TLS, OpenAPI, AsyncAPI</text>
<rect x="30" y="405" width="470" height="56" rx="8" fill="#ffe6e6" stroke="#a02020" />
<text x="265" y="429" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Trust and security</text>
<text x="265" y="448" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Identity, signatures, verifiable credentials</text>

<text x="715" y="55" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Conformance levels by tier</text>

<rect x="560" y="65" width="310" height="110" rx="8" fill="`#e3f6e8`" stroke="`#1d6b34`" />

<text x="715" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Level 3: Trusted and sovereign</text>

<text x="715" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Signed credentials, connector exchange,</text>

<text x="715" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">policy-based access (OEM, Tier-1)</text>

<rect x="560" y="195" width="310" height="110" rx="8" fill="#e6f0ff" stroke="#1f4e99" />
<text x="715" y="220" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 2: API-based</text>
<text x="715" y="242" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">REST or event feeds, standard events and</text>
<text x="715" y="260" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">schemas, schema validation (Tier-1, Tier-2)</text>
<rect x="560" y="325" width="310" height="110" rx="8" fill="#fff4d6" stroke="#8a6d00" />
<text x="715" y="350" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 1: Template-based</text>
<text x="715" y="372" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Standard templates with shared code lists</text>
<text x="715" y="390" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">and identifiers, hosted upload (Tier-2 to Tier-N)</text>
<line x1="535" y1="430" x2="535" y2="75" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="522" y="255" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111" transform="rotate(-90 522 255)">Increasing automation and assurance</text>

<text x="450" y="495" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">All levels share one semantic model, so data upgrades in place as suppliers mature</text>

</svg>

#### Conformance Level Design

| Level | Transport | Format | Identity | Typical participants |
| --- | --- | --- | --- | --- |
| 1: Template-based | Hosted web upload or email-to-portal | Standard spreadsheet or CSV template with controlled code lists | Account login, standard identifiers | Small suppliers, raw material providers |
| 2: API-based | HTTPS REST, event feed | JSON or JSON-LD validated against published schemas | OAuth 2.0, mutual TLS | Mid-size suppliers with integration capacity |
| 3: Trusted and sovereign | Connector-based exchange | Signed, credential-wrapped data objects | Verifiable credentials, DIDs | OEMs, large suppliers, regulated flows |

The rule that keeps this interoperable: **a Level 1 submission and a Level 3 submission must resolve to the same semantic model.** A hosted service can convert Level 1 templates to the canonical representation on the supplier's behalf, so upstream consumers see uniform data.

#### Onboarding Tactics

- Provide a sandbox and sample payloads for each level.
- Publish a conformance test suite so suppliers can self-certify before going live.
- Offer hosted adapters for tiers that cannot build integrations.
- Use identifier lookup services so suppliers do not maintain their own code tables.
- Pilot with a few representative suppliers per tier and feed lessons back into the profile.

### Regulatory and Ecosystem Drivers

- **DPP system standards.** The EU DPP system standards were designed as modular, product-agnostic building blocks so that DPP platforms from different vendors can interoperate, and one of the six covers system interoperability explicitly. [Unverified] Details beyond the standard titles should be checked in the published texts. At the time of the report reviewed, the standards had been requested under Standardisation Request M/604 but had not yet been cited in the Official Journal, which determines presumption of conformity, so confirm current citation status. [cdxsystem](https://public.cdxsystem.com/de/web/cdx/w/first-european-standards-for-the-digital-product-passport-published)
- **EU Data Act, Chapter VIII.** This chapter sets interoperability requirements for data spaces, smart contracts and the parallel use of multiple data processing services, with essential requirements under Article 33 and standards being developed by bodies including CEN/CENELEC JTC 25. [bundesnetzagentur](https://bundesnetzagentur.de/EN/Areas/Digitalisation/DataAct/background/4-Interoperability/start.html)
- **Interoperable Europe Act (Regulation (EU) 2024/903).** It entered into force on 11 April 2024 and centers on a mandatory interoperability assessment for public-sector digital services, and that assessment obligation applies from 12 January 2025. It primarily targets public administrations, but suppliers to government may be assessed against it. [Wikipedia](https://en.wikipedia.org/wiki/Interoperable_Europe_Act)[gov](https://mita.gov.mt/?p=3426)
- **eFTI.** One secondary source states that authorities in all EU Member States must accept freight information from certified eFTI platforms from 9 July 2027. [Unverified] Confirm the date against the regulation and current Commission guidance. Certification of eFTI platforms and service providers follows a third-party process under Regulation (EC) No 765/2008, which shows how conformity assessment can be built into an interoperability regime. [pages](https://identigate-site.pages.dev/blog/posts/2026-04-01-efti-2027-compliance-checklist-logistics/)[european-accreditation](https://european-accreditation.org/wp-content/uploads/2024/03/20240229_eFTl_EA_webinar_EBSI_Certification_.pdf)
- **Industry bodies.** Consortia such as GS1, IDTA, UN/CEFACT and Eclipse working groups maintain the domain standards and tooling that regulation tends to reference.

### Conformance, Testing and Certification

Standards only deliver interoperability when implementations are tested against them.

#### Test Types

- **Schema conformance:** payloads validate against published schemas.
- **Semantic conformance:** code lists, units, identifier checks and cross-field rules pass.
- **Protocol conformance:** message sequences, state machines and error handling follow the specification (data space ecosystems provide compatibility kits for this, for example a DCP test kit for credential services).
- **Contract tests:** consumer-driven checks that a provider still satisfies what each consumer relies on.
- **Interoperability events (plugfests):** multiple vendors test against each other in a shared environment.
- **Independent certification:** third parties assess platforms against a defined profile.

#### Pipeline Pattern

```text
commit -> lint schemas -> validate examples -> contract tests -> sandbox deploy
       -> conformance suite -> publish versioned profile -> notify partners
```

Gate releases on the conformance suite, and publish results so partners can see which profile version each system passes.

### Standards Selection and Governance

#### Selection Scoring

When two standards cover the same need, a weighted score makes the trade-off explicit:

$$S = \sum_{k=1}^{m} w_k \, s_k, \qquad \sum_k w_k = 1$$

**Example.** Criteria: maturity (0.25), adoption (0.25), openness (0.20), tooling (0.15), regulatory fit (0.15). Scores on a 1 to 5 scale:

- Standard A: $4, 5, 4, 3, 5$ gives $S_A = 1.00 + 1.25 + 0.80 + 0.45 + 0.75 = 4.25$.
- Standard B: $5, 2, 5, 4, 3$ gives $S_B = 1.25 + 0.50 + 1.00 + 0.60 + 0.45 = 3.80$.

**Output:** Standard A scores 4.25 versus 3.80 for Standard B. The weights encode organizational priorities and should be agreed before scoring, otherwise the exercise rationalizes a decision already made.

```mermaid
flowchart TD
    A["Identify data exchange need"] --> B{"Regulation names a standard?"}
    B -->|Yes| C["Adopt the mandated standard and profile"]
    B -->|No| D{"Open standard exists in the domain?"}
    D -->|Yes| E["Select by scoring and define a profile"]
    D -->|No| F["Extend a horizontal standard such as JSON-LD with a vocabulary"]
    E --> G["Publish profile, schemas and conformance tests"]
    F --> G
    C --> G
    G --> H["Onboard tiers by conformance level"]
```

#### Governance Practices

- **Profiles:** define a constrained subset of a broad standard (mandatory fields, allowed code lists, cardinalities) for each use case; most real-world interoperability happens at the profile level.
- **Extension rules:** allow namespaced extensions, forbid changing the meaning of core terms.
- **Change control:** public change requests, impact analysis, and release notes.
- **Deprecation policy:** announced timelines, parallel support windows, and sunset dates.
- **Exit strategy:** require data export in an open format and avoid proprietary binary protocols so no single vendor can lock in the network.
- **Participation:** assign owners to monitor and contribute to relevant standards bodies; an unrepresented requirement rarely makes it into a standard.

### Implementation Walkthrough: Standardizing Inbound Shipment Visibility

Scenario: an OEM wants shipment visibility events from Tier-1 and Tier-2 suppliers with very different systems.

1. **Define the use case and data.** Required events: shipped, received, with product, quantity, location and time.
2. **Choose standards.** Identification with GS1 identifiers; events as EPCIS 2.0 (ISO/IEC 19987:2024) with Core Business Vocabulary terms; transport over HTTPS with OAuth 2.0.
3. **Write a profile.** Restrict to specific event types and business steps, mandate identifier formats, list allowed units and country codes, and set timestamp and time-zone rules.
4. **Publish artifacts.** JSON schemas, OpenAPI definition, sample payloads, and a conformance test suite in a public repository.
5. **Offer three entry paths.** Level 1 spreadsheet upload for small suppliers, Level 2 API for suppliers with integration capacity, Level 3 signed exchange for regulated flows.
6. **Run a pilot.** Onboard a small group per tier, measure rejection rates and common errors, and fix the profile before scaling.
7. **Monitor and iterate.** Track validation failure rates by supplier and rule, review monthly, and release profile updates under semantic versioning.

**Example** (legacy CSV row mapped into an event dictionary; illustrative):

```python
import csv, io

CSV = """sscc,gln_from,gln_to,timestamp
003412345000000019,4012345000023,4012345000047,2026-11-08T09:30:00Z
"""

def row_to_event(row):
    return {
        "type": "ObjectEvent",
        "eventTime": row["timestamp"],
        "eventTimeZoneOffset": "+00:00",
        "epcList": [f"urn:epc:id:sscc:{row['sscc'][1:8]}.{row['sscc'][0]}{row['sscc'][8:]}"],
        "action": "OBSERVE",
        "bizStep": "shipping",
        "readPoint": {"id": f"https://id.gs1.org/414/{row['gln_from']}"},
    }

events = [row_to_event(r) for r in csv.DictReader(io.StringIO(CSV))]
print(events[0]["epcList"][0])
```

The mapping logic above is a simplified illustration; real SSCC-to-URN conversion depends on the GS1 company prefix length, which must be looked up, so production mappings should use a vetted GS1 library.

### Common Pitfalls

- Declaring "we use standard X" without publishing a profile, so each implementer interprets options differently.
- Confusing syntactic validity with semantic correctness.
- Maintaining a private canonical model with no mapping documentation, which becomes a new proprietary standard.
- Requiring every tier to meet the highest conformance level, excluding smaller suppliers.
- Ignoring versioning: breaking changes without notice destroy trust in the profile.
- Adopting overlapping standards for the same function without a clear precedence rule.
- Treating open-source software as equivalent to open standards, and ending up locked into one implementation.
- Skipping conformance tests, so interoperability exists only on paper.
- Overlooking identifier governance, so the same product or facility carries different identifiers in different systems.

### Maturity Roadmap

1. **Foundational:** agree on identifiers, code lists and one exchange format per use case.
2. **Profiled:** publish versioned profiles, schemas and sample data.
3. **Tested:** automate conformance suites and onboarding sandboxes.
4. **Federated:** support multiple conformance levels with a shared semantic model.
5. **Trusted:** add signed data, verifiable credentials and policy-based exchange.
6. **Ecosystem:** participate in standards bodies, join sector data spaces, and certify implementations.

Specific standard versions, release dates and regulatory timelines can change and vary by jurisdiction; verify them against the current official publications before committing to an architecture.

**Conclusion**

Interoperability turns a collection of isolated company systems into a supply chain network, and open standards are its enabling infrastructure. Success depends on addressing every layer, from transport to semantics to trust, and on expressing standards as testable profiles that tiers with very different capabilities can adopt through graduated conformance levels. With EU regulation, UN/CEFACT, GS1, IDTA and data space communities now producing concrete, compatible specifications, the practical task for architects is selecting, profiling, governing and testing them rather than inventing new formats.

**Related Topics**

- GS1 identification keys, GS1 Digital Link and EPCIS 2.0 implementation
- UN Transparency Protocol credentials and identity resolvers
- Asset Administration Shell submodels and OPC UA integration
- JSON-LD, SHACL and ontology engineering for supply chain vocabularies
- OpenAPI and AsyncAPI contract-first design
- Peppol and electronic invoicing network architecture
- Application profiles and schema versioning governance
- Conformance testing, technology compatibility kits and certification schemes
- EU Data Act interoperability requirements and data space standards
- Legacy EDI modernization and translation layer design
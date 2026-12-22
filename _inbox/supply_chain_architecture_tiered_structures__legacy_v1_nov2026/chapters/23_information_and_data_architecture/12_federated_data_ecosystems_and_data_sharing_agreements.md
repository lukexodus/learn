## Federated Data Ecosystems and Data Sharing Agreements


### Introduction and Scope

A **tiered supply chain structure** is a network in which an original equipment manufacturer (OEM) or brand owner buys from Tier-1 suppliers, who buy from Tier-2 suppliers, who buy from Tier-3 suppliers and raw-material producers. Each tier is normally a separate legal entity with its own systems, contracts, and competitive interests. No single party controls the data of all tiers.

A **federated data ecosystem** is an arrangement in which independent organizations keep their data under their own control, at the source, and exchange it with others through shared standards, shared trust services, and policy-controlled connections. There is no single central database that holds everyone's data. A **data sharing agreement (DSA)** is the legally binding (and, ideally, machine-readable) contract that states which data is shared, for what purpose, under which conditions, and with what obligations.

The two concepts are complementary. The ecosystem provides the technical and organizational "rails" that make exchange possible at scale. DSAs provide the legal and policy "rules of the road" that make each exchange lawful, accountable, and acceptable to the data owner.

This topic covers integration patterns, reference architecture, trust and identity, semantic interoperability, the connector protocol flow, the layered legal stack and clause catalog for DSAs, machine-readable policies, usage control and its limits, multi-tier design problems, privacy-preserving techniques, regulatory context, federation governance, and a worked carbon-footprint example.

> This material is educational and not legal advice. The legal characterization of data rights varies by jurisdiction and contract. Regulatory scopes, dates, and technical specification versions change, so verify them against current official sources before relying on them.

**Key Points**

- A federated ecosystem separates **governance of the network** (common rules, trust, standards) from **governance of each exchange** (specific DSA and policy).
- Data stays at the provider, and access is granted per request under negotiated usage terms. This is the property known as **data sovereignty**.
- The number of bilateral contracts in a full mesh grows quadratically with participants. A federation replaces most of them with one accession to common rules, followed by automated per-transaction agreements.
- A DSA is only as strong as its enforcement. Technical usage control reduces risk but cannot fully prevent misuse after delivery, so contracts, audit, and trust frameworks must back it up.
- Multi-tier chains need explicit rules for **flow-down**, **derived data**, and **sub-tier disclosure**, because the buyer who needs the data is often not the party who holds it.

### Core Terminology

| Term | Definition | Supply Chain Example |
| --- | --- | --- |
| Data Space | Federated infrastructure for trusted, policy-controlled data exchange between organizations | Automotive or manufacturing data ecosystem with shared rules and connectors |
| Participant | Organization admitted to the federation under its rules | OEM, Tier-1 supplier, logistics provider |
| Data Provider | Participant offering data under stated terms | Tier-2 supplier publishing product carbon footprint (PCF) data |
| Data Consumer | Participant requesting and using data under agreed terms | OEM sustainability team |
| Connector | Software component that exposes a participant's data offers, negotiates agreements, enforces policy, and transfers data | Eclipse Dataspace Components (EDC)-based connector |
| Data Plane / Control Plane | Data plane moves payloads. Control plane handles catalog, negotiation, identity, and policy | Control plane negotiates, data plane delivers a file or API stream |
| Catalog | Machine-readable listing of data offers and their policies | DCAT-based dataset catalog |
| Data Product | Data asset packaged with schema, quality commitments, terms, and an accountable owner | "Lot-level traceability events, schema v2" |
| Data Contract | Technical specification of schema, semantics, quality, and SLAs between producer and consumer | ASN message with timeliness guarantee |
| Usage Policy | Machine-readable permissions, prohibitions, and obligations attached to a data offer | ODRL policy: use for carbon reporting only |
| Contract Agreement | Result of negotiation: a specific policy bound to two parties and an asset | Signed agreement referencing the offer |
| Verifiable Credential (VC) | Cryptographically signed claim about a participant | Membership or compliance credential |
| Decentralized Identifier (DID) | Identifier controlled by its subject without a central registry | `did:web:supplier.example.com` |
| Clearing House | Service that records evidence of transactions for audit and dispute resolution | Log of negotiations and transfers |
| Rulebook | Document of common rules every participant must accept | Federation participation and conduct rules |
| Data Sovereignty | Ability of a party to retain control over its data, including usage conditions | Supplier controls who may use its process data and for what |

### Why Federation Fits Tiered Supply Chains

Supply chain data sharing has been done with several integration patterns. Each has different trade-offs for control, scalability, and trust.

| Pattern | Description | Strengths | Weaknesses | Typical Fit |
| --- | --- | --- | --- | --- |
| Point-to-point (EDI, APIs, email, spreadsheets) | Bilateral integrations per partner pair | Simple per pair, familiar | Integration and contract count explode, inconsistent semantics | Small networks, legacy flows |
| Central platform / hub | One operator hosts data and services for all | Single integration point, fast start | Lock-in, concentration of power, operator sees everything, hard for competitors to trust | Marketplaces, control towers |
| Industry consortium database | Neutral body holds shared registry | Common reference data | Funding, governance burden, data centralization | Registries (certifications, identifiers) |
| Federated data space | Data stays at source. Connectors negotiate and enforce | Sovereignty, scalable trust, reusable standards | Higher initial complexity, needs federation governance, immature tooling for small suppliers | Cross-company, cross-tier sharing with sensitive data |
| Distributed ledger anchoring | Hashes or events recorded on shared ledger | Tamper-evident evidence | Does not fix data quality, ownership, or privacy | Evidence layer inside another pattern |

**Scaling argument.** In a full mesh of $n$ participants, the number of distinct bilateral relationships that need individual contract setup is:

$$B(n) = \frac{n(n-1)}{2}$$

For $n = 200$ participants:

$$B(200) = \frac{200 \times 199}{2} = 19{,}900$$

In a federation, each participant performs one accession to the common rules, so the up-front legal setup scales roughly as $n$ (200 accessions). Individual exchanges still need agreements, but these are negotiated automatically from pre-agreed policy templates. [Inference] Real savings depend on how much of each relationship can be standardized, since commercially sensitive data often still needs bespoke terms.

### Reference Architecture

A federated ecosystem is usually described in layers:

1. **Business and governance layer.** Federation charter, rulebook, onboarding, certification, dispute resolution, and fee model.
2. **Legal layer.** Participation agreement, bilateral or template DSAs, data processing agreements, and liability terms.
3. **Trust and identity layer.** Participant identity, credentials, trust anchors, and certificate or credential issuers.
4. **Semantic layer.** Shared data models, vocabularies, schemas, and identifiers.
5. **Catalog and discovery layer.** Federated catalog describing offers, policies, and endpoints.
6. **Policy and contract layer.** Machine-readable policies, negotiation, and agreement storage.
7. **Transfer layer.** Connectors and data planes that move data (push, pull, streaming).
8. **Application layer.** Business applications consuming data, such as PCF calculators, traceability apps, and quality dashboards.
9. **Observability and audit layer.** Logs, clearing house, monitoring, and compliance reporting.

#### Roles in the Ecosystem

| Role | Responsibility |
| --- | --- |
| Governance Authority | Maintains rulebook, admits participants, resolves disputes, and approves standards |
| Participant (provider / consumer) | Operates a connector, publishes or consumes offers, and complies with the rulebook |
| Connector Operator | Hosts connectors for participants (self-hosted or as a managed service) |
| Credential Issuer / Trust Anchor | Issues and validates identity and compliance credentials |
| Catalog / Broker Operator | Indexes offers so participants can discover data |
| Clearing House / Audit Service | Stores evidence of negotiations and transfers |
| Vocabulary / Semantic Hub Operator | Publishes and versions shared data models |
| Value-added Service Provider | Offers analytics, verification, or aggregation services over shared data |
| Regulator / Auditor (external) | Verifies compliance with law, sometimes with privileged access |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 545" width="820" height="545" role="img" aria-labelledby="fdtitle fddesc">
<title id="fdtitle">Federated Data Ecosystem Reference Architecture (svg_diagram)</title>
<desc id="fddesc">A governance authority sits above shared federation services. Four participants each run a connector in front of local data. Participants exchange data peer to peer. A legal layer sits underneath.</desc>
<rect width="820" height="545" fill="#ffffff" />
<text x="410" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Federated Data Ecosystem Reference Architecture (svg_diagram)</text>
<rect x="40" y="40" width="740" height="52" rx="8" fill="#eaf1fb" stroke="#3b5b92" stroke-width="1.5" />
<text x="410" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1d2f52">Federation Governance Authority</text>
<text x="410" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1d2f52">Rulebook, onboarding, certification, dispute resolution</text>
<rect x="40" y="112" width="170" height="62" rx="8" fill="#f2f2f2" stroke="#666666" stroke-width="1.5" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222"><tspan x="125" y="138">Trust Anchor and</tspan><tspan x="125" y="155">Credential Issuers</tspan></text>
<rect x="230" y="112" width="170" height="62" rx="8" fill="#f2f2f2" stroke="#666666" stroke-width="1.5" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222"><tspan x="315" y="138">Federated Catalog</tspan><tspan x="315" y="155">and Broker</tspan></text>
<rect x="420" y="112" width="170" height="62" rx="8" fill="#f2f2f2" stroke="#666666" stroke-width="1.5" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222"><tspan x="505" y="138">Clearing House</tspan><tspan x="505" y="155">(audit evidence)</tspan></text>
<rect x="610" y="112" width="170" height="62" rx="8" fill="#f2f2f2" stroke="#666666" stroke-width="1.5" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222"><tspan x="695" y="138">Vocabulary and</tspan><tspan x="695" y="155">Semantic Hub</tspan></text>
<line x1="125" y1="176" x2="125" y2="206" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)" />
<line x1="315" y1="176" x2="315" y2="206" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)" />
<line x1="505" y1="176" x2="505" y2="206" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)" />
<line x1="695" y1="176" x2="695" y2="206" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)" />
<rect x="40" y="208" width="170" height="152" rx="8" fill="#fdf2e0" stroke="#b36b00" stroke-width="1.5" />
<text x="125" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#5a3600">OEM / Brand Owner</text>
<rect x="55" y="240" width="140" height="38" rx="6" fill="#ffffff" stroke="#b36b00" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="125" y="256" font-weight="bold">Connector</tspan><tspan x="125" y="270" font-size="10">(policy enforcement)</tspan></text>
<line x1="125" y1="306" x2="125" y2="280" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="55" y="308" width="140" height="38" rx="6" fill="#ffffff" stroke="#999999" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="125" y="324">Local data</tspan><tspan x="125" y="338" font-size="10">(stays at source)</tspan></text>
<rect x="230" y="208" width="170" height="152" rx="8" fill="#e8f6ec" stroke="#2c7a43" stroke-width="1.5" />
<text x="315" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#164a27">Tier-1 Supplier</text>
<rect x="245" y="240" width="140" height="38" rx="6" fill="#ffffff" stroke="#2c7a43" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="315" y="256" font-weight="bold">Connector</tspan><tspan x="315" y="270" font-size="10">(policy enforcement)</tspan></text>
<line x1="315" y1="306" x2="315" y2="280" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="245" y="308" width="140" height="38" rx="6" fill="#ffffff" stroke="#999999" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="315" y="324">Local data</tspan><tspan x="315" y="338" font-size="10">(stays at source)</tspan></text>
<rect x="420" y="208" width="170" height="152" rx="8" fill="#f1ebfa" stroke="#6a45a8" stroke-width="1.5" />
<text x="505" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#3a2366">Tier-2 Supplier</text>
<rect x="435" y="240" width="140" height="38" rx="6" fill="#ffffff" stroke="#6a45a8" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="505" y="256" font-weight="bold">Connector</tspan><tspan x="505" y="270" font-size="10">(policy enforcement)</tspan></text>
<line x1="505" y1="306" x2="505" y2="280" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="435" y="308" width="140" height="38" rx="6" fill="#ffffff" stroke="#999999" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="505" y="324">Local data</tspan><tspan x="505" y="338" font-size="10">(stays at source)</tspan></text>
<rect x="610" y="208" width="170" height="152" rx="8" fill="#fbe9ea" stroke="#a63a42" stroke-width="1.5" />
<text x="695" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#5c1a20">Tier-3 / Raw Material</text>
<rect x="625" y="240" width="140" height="38" rx="6" fill="#ffffff" stroke="#a63a42" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="695" y="256" font-weight="bold">Connector</tspan><tspan x="695" y="270" font-size="10">(or hosted service)</tspan></text>
<line x1="695" y1="306" x2="695" y2="280" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="625" y="308" width="140" height="38" rx="6" fill="#ffffff" stroke="#999999" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="695" y="324">Local data</tspan><tspan x="695" y="338" font-size="10">(stays at source)</tspan></text>
<line x1="125" y1="362" x2="125" y2="386" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="315" y1="362" x2="315" y2="386" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="505" y1="362" x2="505" y2="386" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="695" y1="362" x2="695" y2="386" stroke="#333333" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<rect x="40" y="388" width="740" height="36" rx="8" fill="#ffffff" stroke="#666666" stroke-width="1.5" />
<text x="410" y="411" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Data plane: peer-to-peer transfers between connectors under agreed contracts</text>
<rect x="40" y="444" width="740" height="56" rx="8" fill="#fff8e1" stroke="#a07800" stroke-width="1.5" />
<text x="410" y="466" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#4d3b00">Legal and contractual layer</text>
<text x="410" y="485" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#4d3b00">Participation Agreement and Rulebook → Data Sharing Agreements → machine-readable policies</text>
<text x="40" y="525" font-family="Arial, sans-serif" font-size="11" fill="#444444">Dashed arrows: control plane (identity, catalog, audit, semantics). Solid arrows: data access and policy-governed transfer.</text>
</svg>

### Trust and Identity

Participants in a federation do not know each other in advance, so the ecosystem must provide a way to establish trust automatically.

| Mechanism | Purpose | Notes |
| --- | --- | --- |
| Legal entity identifiers (for example LEI, DUNS-type IDs, or a federation-issued business partner number) | Bind a technical identity to a legal entity | Each federation defines which identifiers it accepts |
| Decentralized Identifiers (DIDs) | Self-controlled participant identity | Commonly resolved via web-based or ledger-based methods |
| Verifiable Credentials (W3C VC) | Signed claims such as membership, certification, or sector status | A provider can require specific credentials before granting access |
| Mutual TLS and signed tokens | Authenticate connectors and protect channels | Standard transport and token security |
| Trust anchors and credential issuers | Define who is allowed to issue which credentials | Governed by the federation rulebook |
| Compliance and labeling frameworks (for example the Gaia-X trust framework concepts) | Make service and participant compliance checkable | Scope and tooling vary by ecosystem |

**Access decisions** combine three inputs: *who* is asking (verified identity and credentials), *what* is requested (the asset and its classification), and *why* (declared purpose). A provider policy might say: "permit participants holding a valid membership credential and a Tier-1 supplier credential to use this dataset for carbon reporting until the stated expiry."

The claims-exchange protocol used in the Eclipse Dataspace ecosystem is the Decentralized Claims Protocol (DCP). Details and versions evolve, so check the current specification of the ecosystem you adopt.

### Semantic Interoperability and Metadata

Exchange without shared meaning produces data that is delivered but not usable. A federation therefore standardizes at several levels.

| Level | Typical Standards and Practices |
| --- | --- |
| Identifiers | GS1 GLN (locations), GTIN (trade items), SSCC (logistic units), LEI or federation business partner IDs |
| Catalog metadata | W3C DCAT for describing datasets and services |
| Policy language | W3C ODRL for permissions, prohibitions, and duties |
| Data models | Semantic aspect models (for example the Eclipse Semantic Aspect Meta Model, SAMM), Asset Administration Shell submodels (IDTA), JSON Schema or similar |
| Traceability events | GS1 EPCIS 2.0 and the Core Business Vocabulary |
| Domain methodologies | Product carbon footprint rulebooks and frameworks (for example the WBCSD PACT framework and ecosystem-specific PCF rules) |
| Transactional messaging | ANSI X12, UN/EDIFACT, and API specifications |

The **vocabulary or semantic hub** publishes versioned models. Governance defines how versions are introduced, how long old versions remain supported, and who may propose changes.

### Connector Protocol Flow

In most data space implementations, a transfer proceeds in three phases: **discovery**, **contract negotiation**, and **transfer**. The Dataspace Protocol (DSP), published through the IDSA and the Eclipse Dataspace Working Group, specifies these interactions. Message names and state machines below are simplified, and details vary by protocol version and implementation.

```mermaid
sequenceDiagram
    participant C as Consumer Connector (OEM)
    participant P as Provider Connector (Tier-2)
    participant S as Provider Data Source
    C->>P: Catalog request
    P-->>C: Catalog with datasets and offers (policies)
    C->>P: Contract request referencing an offer
    P->>P: Verify credentials and evaluate policy
    P-->>C: Contract agreement
    C->>P: Transfer request under the agreement
    P->>S: Fetch data or prepare endpoint
    S-->>P: Data
    P-->>C: Data delivered (push or pull)
    P->>P: Write audit record to clearing house
```

Contract negotiation is modeled as a state machine so both sides can track progress and recover from failures.

```mermaid
stateDiagram-v2
    [*] --> REQUESTED
    REQUESTED --> OFFERED
    REQUESTED --> AGREED
    REQUESTED --> TERMINATED
    OFFERED --> ACCEPTED
    OFFERED --> TERMINATED
    ACCEPTED --> AGREED
    ACCEPTED --> TERMINATED
    AGREED --> VERIFIED
    AGREED --> TERMINATED
    VERIFIED --> FINALIZED
    VERIFIED --> TERMINATED
    FINALIZED --> [*]
    TERMINATED --> [*]
```

Transfer processes commonly use a similar model with states such as REQUESTED, STARTED, SUSPENDED, COMPLETED, and TERMINATED, which allows long-running streams to be paused or revoked when an agreement expires.

**Transfer modes**

| Mode | Description | Typical Use |
| --- | --- | --- |
| Pull | Consumer receives an endpoint and a short-lived token, then fetches data | Query APIs, on-demand lookups |
| Push | Provider sends data to a consumer endpoint | Event delivery, scheduled files |
| Streaming | Continuous flow under a long-lived agreement | Telemetry, real-time inventory |
| Compute-to-data | Consumer sends code or a query. Only results leave the provider | Sensitive data and aggregated analytics |

### Data Sharing Agreements

#### The Layered Legal Stack

A federated ecosystem normally has three legal layers, from general to specific:

1. **Participation Agreement and Rulebook.** Signed once by each participant with the federation (or its governance authority). It defines common obligations such as security baseline, identity rules, use of standards, audit cooperation, liability allocation, and dispute resolution. It may include **template DSA terms** that apply by default between participants.
2. **Data Sharing Agreement (bilateral or multilateral).** Specifies datasets, purposes, recipients, conditions, and remedies for a particular relationship. Used when the default terms are not enough, for example for confidential or regulated data.
3. **Machine-readable policy and technical data contract.** The policy attached to each data offer and the schema and quality commitments for the data product. These are the executable expression of the legal text.

An order of precedence clause should state which layer prevails in a conflict. Commonly the DSA overrides rulebook defaults for the specific dataset, and mandatory law overrides both.

#### Agreement Types

| Type | Parties | Typical Content | When Used |
| --- | --- | --- | --- |
| Bilateral DSA | Provider and consumer | Dataset-specific rights, purpose, security, retention | Sensitive or high-value data |
| Template (standard) terms | All participants, via rulebook | Standard purposes, baseline protections, automatic acceptance on negotiation | High-volume routine exchange |
| Multilateral DSA | Several partners in one chain | Shared dataset, roles, aggregation rules | Joint programs such as a regulatory traceability pilot |
| Data Processing Agreement | Controller and processor | Personal-data processing instructions, security, sub-processor control | Any exchange involving personal data processed on behalf of another party |
| Data license | Data owner and licensee | Defined usage rights, possibly commercial terms | Commercial data products |
| Connector or service agreement | Participant and service operator | Hosting, availability, security of managed connectors | Small suppliers using hosted services |
| Joint controller or controller-to-controller terms | Two or more controllers | Allocation of privacy responsibilities | Shared personal data purposes |

#### Clause Catalog

| # | Clause | What It Must Address | Machine-Readable or Technical Counterpart |
| --- | --- | --- | --- |
| 1 | Parties and roles | Legal entities, provider, consumer, controller or processor roles | Participant IDs and credentials |
| 2 | Definitions | Data categories, "provider data," "derived data," "aggregated data" | Schema and catalog metadata |
| 3 | Subject matter and datasets | Exact assets, versions, granularity, update frequency | Asset ID, data contract |
| 4 | Purpose limitation | Permitted purposes and explicitly excluded purposes | ODRL purpose constraint |
| 5 | Permitted users and locations | Named entities, affiliates, sub-processors, geographic limits | Assignee, location constraints |
| 6 | Onward sharing and sub-tier flow-down | Whether and under what terms the recipient may pass data on | ODRL prohibition or conditional permission, flow-down duty |
| 7 | Derived data and aggregation | Ownership and use of results computed from the data | Derived-data policy tag |
| 8 | Quality and timeliness | Accuracy, completeness, SLA, correction process | Data contract quality thresholds |
| 9 | Security and access | Minimum technical and organizational measures | Connector security profile |
| 10 | Incident notification | Notification window, cooperation, remediation | Operational process, clearing house events |
| 11 | Audit and verification | Right to audit use, evidence retention | Audit logs, clearing house records |
| 12 | Retention, return, and deletion | Duration and end-of-life handling, including deletion evidence | ODRL duty, scheduled deletion job |
| 13 | Intellectual property and trade secrets | Background rights, no license beyond agreement, confidentiality | License terms, classification labels |
| 14 | Personal data and cross-border transfer | Lawful basis, roles, transfer mechanism | Privacy attributes, jurisdiction constraints |
| 15 | Competition-law safeguards | Aggregation, historic data only, no competitively sensitive forward-looking data to competitors | Aggregation and delay rules |
| 16 | Fees and cost allocation | Data free of charge or priced, service cost sharing | Billing events |
| 17 | Liability and remedies | Liability caps, indemnities, service credits, contractual penalties | Contract text, evidence of breach |
| 18 | Term, termination, and exit | Duration, notice, data return, effect on derived data | Agreement expiry, policy revocation |
| 19 | Change management | Schema or policy version changes, notice periods | Versioned contracts |
| 20 | Governing law and dispute resolution | Law, forum, escalation to federation mechanism | Referenced in rulebook |

#### Template Skeleton

```text
DATA SHARING AGREEMENT (SKELETON, ILLUSTRATIVE ONLY)

1. Parties
   Provider: [legal name, identifier]    Consumer: [legal name, identifier]
2. Background and Order of Precedence
   Rulebook version: [x.y]. In case of conflict: mandatory law > this Agreement > Rulebook defaults.
3. Data Description
   Asset: [asset ID, schema version]  Frequency: [event-based | daily]  Classification: [Partner-Shared]
4. Permitted Purpose
   The Consumer may use the Data solely for: [purpose list].
   The Consumer shall not use the Data for: [excluded purposes, e.g. supplier price benchmarking, AI model training].
5. Onward Sharing
   Prohibited unless the recipient is bound by equivalent terms and the Provider approved in writing.
6. Derived and Aggregated Data
   [Rights in results, anonymization threshold, minimum number of contributing suppliers for aggregates]
7. Quality and Service Levels
   Completeness >= [x]%, delivery within [n] minutes, correction within [d] business days.
8. Security
   Measures as in Rulebook Annex [S]; additional: [encryption, segregation].
9. Audit and Records
   Provider may verify compliance on [n] days notice; both sides retain logs for [m] months.
10. Retention and Deletion
   Delete within [d] days after expiry; certify deletion on request.
11. Personal Data
   [Roles, lawful basis, transfer mechanism, data subject request handling]
12. Liability, Remedies, Term, Exit, Governing Law
   [...]
Annex A: Machine-readable policy reference (policy ID, hash)
Annex B: Data contract (schema, quality thresholds)
```

#### Machine-Readable Artifacts

**Catalog entry (DCAT, illustrative)**

```json
{
  "@context": {
    "dcat": "http://www.w3.org/ns/dcat#",
    "dct": "http://purl.org/dc/terms/",
    "odrl": "http://www.w3.org/ns/odrl/2/"
  },
  "@id": "urn:dataset:pcf:frame-0007",
  "@type": "dcat:Dataset",
  "dct:title": "Product Carbon Footprint - Seat Frame",
  "dct:publisher": "did:web:tier2.example.com",
  "dct:conformsTo": "urn:schema:pcf:v3",
  "dct:accrualPeriodicity": "annual",
  "dcat:distribution": [
    {
      "@type": "dcat:Distribution",
      "dct:format": "application/json",
      "dcat:accessService": "https://connector.tier2.example.com/dsp"
    }
  ],
  "odrl:hasPolicy": { "@id": "urn:policy:pcf-share-001" }
}
```

**Agreement policy (ODRL, illustrative)**

The operands and values below are illustrative. Each federation defines its own policy profile and vocabulary, and enforcement support varies by connector.

```json
{
  "@context": "http://www.w3.org/ns/odrl.jsonld",
  "@type": "Agreement",
  "uid": "urn:agreement:pcf-frame-0007",
  "profile": "urn:profile:example-supply-chain",
  "assigner": "did:web:tier2.example.com",
  "assignee": "did:web:tier1.example.com",
  "target": "urn:dataset:pcf:frame-0007",
  "permission": [
    {
      "action": "use",
      "constraint": [
        { "leftOperand": "purpose", "operator": "eq", "rightOperand": "carbon-reporting" },
        { "leftOperand": "membershipCredential", "operator": "eq", "rightOperand": "FederationMember" },
        { "leftOperand": "dateTime", "operator": "lt",
          "rightOperand": { "@value": "2027-12-31T23:59:59Z", "@type": "xsd:dateTime" } }
      ],
      "duty": [
        {
          "action": "delete",
          "constraint": [
            { "leftOperand": "elapsedTime", "operator": "gt",
              "rightOperand": { "@value": "P24M", "@type": "xsd:duration" } }
          ]
        }
      ]
    }
  ],
  "prohibition": [
    { "action": "distribute" }
  ]
}
```

**Policy evaluation example (Python)**

```python
from datetime import datetime, timezone

policy = {
    "allowed_purposes": {"carbon-reporting"},
    "expires": datetime(2027, 12, 31, 23, 59, 59, tzinfo=timezone.utc),
    "redistribution": False,
}

def evaluate(request, policy, now):
    if request["purpose"] not in policy["allowed_purposes"]:
        return "DENY: purpose not permitted"
    if now > policy["expires"]:
        return "DENY: agreement expired"
    if request.get("redistribute") and not policy["redistribution"]:
        return "DENY: redistribution prohibited"
    return "PERMIT"

now = datetime(2026, 11, 7, tzinfo=timezone.utc)
print(evaluate({"purpose": "carbon-reporting"}, policy, now))
print(evaluate({"purpose": "supplier-benchmarking"}, policy, now))
print(evaluate({"purpose": "carbon-reporting", "redistribute": True}, policy, now))
```

**Output**



```
PERMIT
DENY: purpose not permitted
DENY: redistribution prohibited
```

A real policy decision point would also verify credentials, check the claimed purpose against evidence, and write an audit record. This sketch shows only the decision logic.

### Usage Control and Its Limits

Policy enforcement happens at three points, and a robust design uses all of them.

| Control Type | Mechanism | Examples | Limitation |
| --- | --- | --- | --- |
| Preventive (before and during access) | Identity checks, policy evaluation at negotiation, short-lived tokens, field-level filtering, compute-to-data | Deny request when purpose is not permitted | Cannot control what the recipient does with data once delivered |
| Detective | Logging, clearing house evidence, anomaly detection, watermarking or data fingerprinting | Detect unexpected volume or onward distribution | Detects after the fact, and depends on log integrity |
| Remedial and contractual | Audit rights, penalties, termination, exclusion from the federation | Revoke membership credential after breach | Depends on enforceability and willingness to act |

**Key Points**

- Once a recipient holds a copy of the data, **technical systems cannot fully prevent copying or misuse** unless the data never leaves a controlled environment (for example compute-to-data or a trusted execution environment).
- For that reason, usage control is best seen as a combination of technical safeguards, evidence, and legal accountability.
- The sensitivity of the data should determine the enforcement strength. Public or low-sensitivity data may rely on contract and logging. Highly sensitive formulations or cost data may justify compute-to-data or aggregation-only access.

### Multi-Tier Design Problems

#### Transitive Disclosure: How Does the OEM Get Sub-Tier Data?

The party that needs the data (OEM) is often not in a contract with the party that holds it (Tier-3). Several patterns exist:

| Pattern | Description | Advantages | Risks |
| --- | --- | --- | --- |
| Tier-by-tier aggregation | Each tier computes its result from sub-tier inputs and passes only the aggregate upward | Protects sub-tier confidentiality, aligned with contract chains | Errors and methodology differences accumulate, hard to verify |
| Direct sub-tier connection with consent | Tier-1 consents to or facilitates a direct OEM-to-sub-tier agreement | Full visibility, less distortion | Competitive concerns, sub-tier reluctance |
| Trusted intermediary | Neutral third party receives detailed data and publishes verified aggregates | Verification without exposure to competitors | Cost, intermediary becomes a trust bottleneck |
| Compute-to-data or privacy-enhancing technology | Computation happens under the data owner's control. Only agreed outputs leave | Strong confidentiality | Complexity, limited tooling, performance cost |
| Certificate or attestation | Sub-tier supplier provides a verifiable credential (for example certification of origin) instead of raw data | Lightweight, suited to small suppliers | Only proves what the certificate covers |

#### Derived Data and Policy Propagation

When a Tier-1 supplier combines a Tier-2 supplier's data with its own to produce a new dataset (for example an assembly-level footprint), it must be clear whether the new dataset inherits the original policy. Common approaches:

- **Inherited ("sticky") policies.** Constraints travel with data and derived data. This is strong but operationally complex.
- **Explicit derived-data clause.** The DSA states that results may be shared upward for a stated purpose, but raw inputs may not.
- **Aggregation thresholds.** Aggregates may be shared only when they include at least a minimum number of contributors or lack identifiable individual inputs.
- **Annotation of lineage.** Each derived value records which inputs contributed, so corrections and deletions can be propagated.

#### Small and Low-Maturity Suppliers

A full connector deployment is unrealistic for many Tier-3 suppliers. Ecosystems typically offer graded participation:

| Participation Level | Capability | Fit |
| --- | --- | --- |
| Full participant | Own connector, own credentials, full catalog participation | Large suppliers, OEMs |
| Managed participant | Connector hosted by a service provider on the supplier's behalf, supplier retains policy decisions | Mid-sized suppliers |
| Portal participant | Web or spreadsheet submission, identity-bound, converted into standard format | Small suppliers |
| Attestation-only | Submits verifiable credentials or certificates | Raw-material producers with minimal digital capacity |

The hosting arrangement should be documented in a connector or service agreement so that the **data owner remains the owner** even when a third party operates the infrastructure.

### Privacy-Enhancing Technologies

| Technique | What It Does | Supply Chain Use | Maturity Note |
| --- | --- | --- | --- |
| Aggregation and anonymization | Combine many inputs so no individual input is exposed | Industry benchmarks, average footprints | Widely used. Effectiveness depends on minimum group size |
| Differential privacy | Adds calibrated noise so individual contributions cannot be inferred | Published statistics | Parameter choice affects accuracy |
| Secure multi-party computation | Parties jointly compute a result without revealing inputs | Joint footprint or capacity computations among competitors | [Inference] Limited production adoption in supply chains |
| Federated analytics / federated learning | Models or queries run where data lives. Only results or model updates move | Quality prediction across suppliers | Requires strong coordination and security review |
| Trusted execution environments | Hardware-isolated computation | Confidential analytics on shared data | Depends on hardware trust assumptions |
| Zero-knowledge proofs | Prove a statement (for example "origin is compliant") without revealing underlying data | Origin or compliance proofs | [Inference] Emerging in this domain |
| Tokenization and pseudonymization | Replace identifiers with tokens | Personal data handling | Pseudonymized data may still be personal data under privacy law |

### Legal and Regulatory Landscape

Verify scope, dates, and amendments in current official sources.

| Instrument | Relevance to Federated Sharing |
| --- | --- |
| EU Data Act (Regulation 2023/2854) | Rules for access to data generated by connected products and related services, switching between data processing services, and unfair terms in B2B data contracts. It does not create a general right to access all supply chain data. Applicable since 12 September 2025 with transitional provisions. Amendments have been proposed, so check current status |
| EU Data Governance Act (Regulation 2022/868) | Framework for data intermediation services, data altruism, and reuse of certain public-sector data. Relevant for neutral intermediaries and the common European data spaces |
| GDPR (Regulation 2016/679) | Applies when exchanged data includes personal data. Requires lawful basis, controller and processor terms, transfer safeguards |
| EU Trade Secrets Directive (2016/943) | Protects confidential business information that is subject to reasonable secrecy measures, which makes contractual confidentiality and access control legally relevant |
| EU Ecodesign for Sustainable Products Regulation (2024/1781) | Digital Product Passports create data obligations that propagate across tiers |
| EU Batteries Regulation (2023/1542) | Battery passport and due diligence data requirements |
| Supply chain due diligence laws (for example German LkSG, EU CSDDD, US UFLPA) | Require evidence from deep tiers. The CSDDD scope and timing have been subject to revision |
| Competition law (for example Article 101 TFEU, the US Sherman Act, the Philippine Competition Act RA 10667) | Restricts exchange of competitively sensitive information among competitors |
| Philippine Data Privacy Act (RA 10173) | Governs personal data processing and transfer. National Privacy Commission issuances address data sharing agreements (for example NPC Circular No. 20-03). Verify current text |
| ASEAN Model Contractual Clauses for Cross Border Data Flows | Non-binding template clauses for cross-border personal data transfers in ASEAN |
| Export control and sanctions laws | Restrict sharing of controlled technical data, regardless of the DSA |

**Competition-law safeguards.** When a federation includes competitors (for example multiple OEMs or competing suppliers), information exchange can raise antitrust risk. Common safeguards, to be confirmed with competition counsel:

- Share historic or aggregated data in place of current or forward-looking prices, capacities, and strategic plans.
- Use a neutral third party or "clean team" to process sensitive inputs.
- Prevent hub-and-spoke patterns in which a shared service becomes a channel for coordination.
- Document the legitimate purpose and the least-sensitive data sufficient for it.
- Apply minimum-contributor thresholds to published aggregates.

### Federation Governance and Operating Model

| Area | Key Decisions |
| --- | --- |
| Legal form of the governance authority | Association, consortium, foundation, or contractual joint venture |
| Membership and onboarding | Eligibility, identity verification, credential issuance, conformance testing |
| Rulebook management | Change procedure, voting rights, notice periods, versioning |
| Standards and semantics | Which models are mandatory, how versions are deprecated |
| Certification and compliance | Which services and participants are certified, how often, by whom |
| Funding and fees | Membership fees, usage-based charges, cost allocation for small suppliers |
| Liability allocation | Provider vs consumer vs operator vs governance authority |
| Dispute resolution | Technical escalation, mediation, arbitration, role of clearing house evidence |
| Exit and portability | How a participant leaves, what happens to agreements, how data and logs are returned |
| Neutrality and independence | Prevent a dominant participant from controlling the ecosystem |
| Interoperability with other ecosystems | Cross-federation trust and policy mapping |

**Operating model options**

| Option | Description | Trade-off |
| --- | --- | --- |
| Self-hosted connector | Participant runs its own | Maximum control, highest effort |
| Managed connector service | Operator runs connector for participant | Lower effort, requires trust in operator and a service agreement |
| Shared multi-tenant gateway | Operator provides a shared service with logical separation | Lowest effort, strongest dependence on operator security |

### Worked Example: Product Carbon Footprint Exchange Across Three Tiers

**Scenario.** An automotive OEM must report the product carbon footprint (PCF) of a seat assembly. Tier-3 produces steel coil. Tier-2 makes the seat frame. Tier-1 assembles the seat from the frame and foam. Each tier treats its process data as confidential, so only footprint values may be shared upward.

**Step 1: Federation accession.** All four parties sign the Participation Agreement and receive membership credentials. The Rulebook includes template DSA terms for "carbon-reporting" purposes.

**Step 2: Publish offers.** Tier-3 publishes the steel coil PCF. Tier-2 publishes the frame PCF. Tier-1 publishes the seat PCF. Each offer carries a policy: use for carbon reporting only, no redistribution, deletion after 24 months.

**Step 3: Negotiate and transfer.** Tier-2's connector discovers the steel coil offer and negotiates. The policy is evaluated against Tier-2's credentials and declared purpose, an agreement is concluded, and the footprint value is delivered. Tier-1 and then the OEM repeat the process upward.

**Step 4: Compute.** Each tier computes its own PCF using the agreed methodology:

$$PCF_{product} = E_{own} + \sum_{i} q_i \cdot PCF_i$$

where $E_{own}$ is the tier's own emissions per unit (kg CO2e), $q_i$ is the quantity of input $i$ per unit, and $PCF_i$ is the supplier-provided footprint per unit of that input.

Using the figures below:

| Item | Value |
| --- | --- |
| Tier-3 steel coil PCF | 2.1 kg CO2e per kg |
| Tier-2 own emissions per frame | 8.0 kg CO2e |
| Steel per frame | 12 kg |
| Tier-1 own emissions per seat | 6.0 kg CO2e |
| Foam per seat | 3 kg at 4.5 kg CO2e per kg |

$$PCF_{frame} = 8.0 + 12 \times 2.1 = 33.2$$



$$PCF_{seat} = 6.0 + 1 \times 33.2 + 3 \times 4.5 = 52.7$$

```python
def pcf(own, inputs):
    return own + sum(q * f for q, f in inputs)

frame = pcf(8.0, [(12.0, 2.1)])
seat = pcf(6.0, [(1.0, frame), (3.0, 4.5)])
print(round(frame, 2), round(seat, 2))
```

**Output**



```
33.2 52.7
```

These figures are illustrative. Real PCF calculations follow a defined methodology for system boundaries, allocation, and data quality, and these vary by rulebook.

**Step 5: Audit and correction.** If the OEM challenges the seat PCF, the request is routed to Tier-1. Tier-1 traces the frame value to Tier-2 and then to Tier-3 through recorded agreements and lineage. The originating tier issues a corrected value, which propagates up with a new version. The clearing house holds evidence of which values were transferred under which agreements.

**Step 6: Expiry.** After the retention period in the policy, each consumer deletes the received values and records deletion evidence. Retained aggregated results remain governed by the derived-data clause.

**Output**

- The OEM obtains a verifiable PCF with lineage across all tiers.
- No tier discloses raw process data to a party outside its agreements.
- Disputes can be resolved with recorded agreements, versions, and audit evidence.

### Implementation Roadmap

| Phase | Focus | Key Activities | Exit Criteria |
| --- | --- | --- | --- |
| 1. Assess | Use cases and readiness | Identify high-value data flows, regulatory drivers, participants, legal entities, and maturity levels | Prioritized use-case list and risk register |
| 2. Design governance | Federation rules | Choose governance form, draft rulebook, define roles, classification, and template DSA terms | Approved charter and rulebook draft |
| 3. Select architecture | Technical stack | Choose protocol and connector stack, identity approach, catalog, and semantic standards | Reference architecture and technology decision record |
| 4. Pilot | One data domain, few partners | Deploy connectors, publish a limited catalog, run end-to-end negotiation and transfer, test audit | Working pilot with measured results |
| 5. Legal rollout | Contracts | Finalize Participation Agreement, DSA templates, processing agreements, and service agreements | Signed agreements with pilot participants |
| 6. Scale | Onboarding | Add participants, introduce managed and portal participation, expand domains | Target participant and domain coverage |
| 7. Operate | Run and improve | Monitor KPIs, manage rulebook versions, handle disputes, review security and compliance | Stable operating cadence |

### Metrics and KPIs

| KPI | Definition |
| --- | --- |
| Participant coverage by tier | Share of targeted suppliers in each tier that have joined |
| Time to onboard | Median days from application to first successful exchange |
| Agreement automation rate | Share of exchanges concluded by template or automated negotiation |
| Policy violation rate | Policy breaches detected per period |
| Catalog completeness | Share of critical data products with owner, schema, and policy |
| Data quality index | Weighted score for completeness, validity, and timeliness per data product |
| Lineage completeness | Share of reported values traceable to their originating source |
| Dispute resolution time | Median time from dispute to closure |
| Request fulfillment time | Median time from catalog request to data delivery |
| Audit finding closure | Share of audit findings closed within target time |

### Common Challenges and Anti-Patterns

| Anti-Pattern | Consequence | Mitigation |
| --- | --- | --- |
| Building the platform before the rulebook | Technology without trust or decision rights | Establish governance and legal layer first or in parallel |
| Treating a data space as a central database | Loss of the sovereignty benefit, trust problems with competitors | Keep data at source and exchange by policy |
| Over-reliance on technical usage control | False sense of security after delivery | Combine with audit, contract, and exclusion mechanisms |
| Bespoke DSA for every exchange | Slow, expensive, does not scale | Use template terms for routine exchange and bespoke terms only where needed |
| Ignoring derived data | Disputes over benchmarks, AI use, and aggregation | Define derived and aggregated data rights explicitly |
| Requiring full connectors from all suppliers | Small suppliers cannot participate | Offer managed, portal, and attestation participation levels |
| Ignoring competition law | Antitrust exposure for the federation and its members | Apply safeguards and obtain counsel review |
| Unclear liability allocation | Disputes after incidents | Define liability among provider, consumer, operator, and governance authority |
| No exit plan | Lock-in and fear of joining | Define portability, data return, and agreement wind-down |
| Policy versions not managed | Agreements refer to outdated terms | Version policies and record the version in each agreement |
| Mismatch between policy language and enforcement capability | Policies that look strong but are not enforced | Limit policies to constraints the connector can actually evaluate and log |

### Best Practices

1. Start with a small number of **high-value, regulation-driven use cases** and expand after the pilot proves value.
2. Define **governance and the legal layer in parallel** with the technical stack.
3. Use **template DSA terms** in the rulebook for routine exchange, and reserve bespoke DSAs for sensitive or high-value data.
4. Express policies in **machine-readable form** but restrict them to what your connectors can enforce and audit.
5. Define **derived data, aggregation, and flow-down** rules explicitly in every DSA.
6. Keep **ownership separate from custody** so that managed hosting does not transfer control of data.
7. Offer **graded participation** so that small suppliers can contribute without a full connector.
8. Adopt **open standards** for identity, catalog, policy, and semantics to avoid lock-in.
9. Log negotiations and transfers to a **clearing house** and test the audit and deletion processes regularly.
10. Review competition-law and privacy implications **before** adding new data categories or new participant groups.
11. Version everything: schemas, policies, rulebook, and agreements. Record the versions used in each exchange.

**Conclusion**

Federated data ecosystems let independent tiers of a supply chain share data at scale without surrendering control of it. The ecosystem supplies common identity, catalog, semantic, and audit services, while data stays at its source and moves only under negotiated, policy-controlled agreements. Data sharing agreements turn commercial intent into enforceable terms through a layered legal stack: a rulebook accepted once, template or bespoke DSAs per relationship, and machine-readable policies attached to each data offer. Technical usage control reduces risk but cannot replace audit, contractual remedies, and federation governance. Programs that define derived-data and flow-down rules, offer graded participation to small suppliers, respect competition and privacy law, and maintain neutral governance are the most likely to achieve sustained multi-tier data sharing.

**Related Topics**

- Data Spaces Reference Architectures (IDSA, Gaia-X, Eclipse Dataspace Components)
- Dataspace Protocol and Decentralized Claims Protocol
- Verifiable Credentials and Decentralized Identifiers for Business Participants
- ODRL Policy Profiles and Usage Control Enforcement
- Data Contracts and Data Product Management
- Digital Product Passports and Regulatory Data Exchange
- Product Carbon Footprint Exchange (WBCSD PACT and Industry Rulebooks)
- GS1 EPCIS 2.0 and Traceability Data Sharing
- Privacy-Enhancing Technologies for Supply Chain Collaboration
- Competition Law and Information Exchange Compliance
- Multi-Tier Visibility and Sub-Tier Disclosure Models
- Federated Analytics and Compute-to-Data Architectures
- Federation Governance, Certification, and Rulebook Management
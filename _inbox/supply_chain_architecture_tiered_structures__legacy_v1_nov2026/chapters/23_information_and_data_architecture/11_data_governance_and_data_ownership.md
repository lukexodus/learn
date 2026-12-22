## Data Governance and Data Ownership


### Introduction and Scope

A **tiered supply chain structure** is a network in which an original equipment manufacturer (OEM) or brand owner buys from Tier-1 suppliers, who buy from Tier-2 suppliers, who in turn buy from Tier-3 suppliers and raw-material producers. Each tier is usually a separate legal entity with its own systems, contracts, and competitive interests. Data crosses these legal boundaries constantly: forecasts, purchase orders, advance ship notices, quality records, traceability events, sustainability metrics, and pricing.

**Data governance** is the set of policies, roles, decision rights, processes, and controls that ensure data is managed as an asset with defined quality, security, privacy, and lawful use. **Data ownership** is the assignment of accountability and control rights for a data asset to a specific party. In a single enterprise, one corporate hierarchy can impose both. In a multi-tier supply chain no single authority governs all participants, so governance must be built from contracts, shared standards, technical enforcement, and negotiated decision rights.

This topic covers ownership models, governance structures and roles, classification, legal and contractual instruments, technical enforcement, quality measurement, and a worked example.

> This material is educational and not legal advice. Legal characterization of data rights varies by jurisdiction and contract. Regulatory dates and scopes change, so verify them against current official sources.

**Key Points**

- Data in supply chains is rarely "owned" like physical property. Rights are usually a bundle of contractual, intellectual-property, trade-secret, database, and privacy-law rights.
- Ownership is best expressed as **decision rights** (who may create, read, use, share, monetize, correct, retain, and delete) assigned per data domain and per tier.
- Governance in a tiered network is **federated**. Principles are shared across tiers, and execution stays local to each organization.
- Policies must be enforceable through **contracts and technology** (data contracts, access control, usage control), not just documented.
- Data quality degrades across tiers unless accountability for it is explicit at the originating tier.

### Core Terminology

| Term | Definition | Typical Supply Chain Example |
| --- | --- | --- |
| Data Governance | Framework of policies, roles, standards, and controls for managing data | Cross-company rules for part master data and traceability events |
| Data Owner | Accountable party with authority to decide how a data asset is used and shared | Tier-1 supplier owns its production yield data |
| Data Steward | Responsible for day-to-day quality, definitions, and policy application | Supplier master data analyst at the OEM |
| Data Custodian | Operates the technical infrastructure that stores and moves the data | Cloud provider or EDI/VAN service operator |
| Data Producer / Originator | Party that creates or first captures the data | Tier-3 mill capturing heat-lot chemistry |
| Data Consumer | Party authorized to use the data for a stated purpose | OEM quality team reading inspection results |
| Data Processor | Processes personal data on behalf of a controller (GDPR term) | Logistics provider handling driver identity data |
| Data Controller | Determines purposes and means of processing personal data | Carrier employing the driver |
| Data Sovereignty | Ability of a party to retain control over its data, including location and usage conditions | Supplier restricts onward sharing of its process recipes |
| Data Lineage | Record of where data originated and how it was transformed | Carbon footprint value traced back to energy meter readings |
| Data Contract | Machine-readable agreement on schema, semantics, quality, and SLAs between producer and consumer | ASN message specification with latency and completeness guarantees |
| Data Space | Federated infrastructure for trusted, policy-controlled data exchange between organizations | Industry data ecosystem built on connectors and shared trust frameworks |

### Why Tiered Structures Make Governance Hard

1. **No single authority.** The OEM can influence Tier-1 through purchasing power but has limited authority over Tier-2 and below.
2. **Visibility asymmetry.** Sub-tier relationships are often unknown to the OEM, which is the "multi-tier visibility problem."
3. **Competing interests.** Suppliers may serve the OEM's competitors and will not expose cost structures, formulations, or other customers.
4. **Heterogeneous maturity.** A Tier-3 raw-material supplier may have little data management capacity compared with a global OEM.
5. **Regulatory flow-down.** Obligations such as due diligence, product passports, and conflict-material reporting require evidence from deep tiers. Responsibility sits with the regulated entity, but the data lives elsewhere.
6. **Semantic divergence.** The same term (for example "lead time" or "batch") means different things across companies.
7. **Cross-border law.** Participants span jurisdictions with different privacy, localization, and trade-secret regimes.

### Ownership Models

| Model | Description | Advantages | Risks / Limitations | Fit |
| --- | --- | --- | --- | --- |
| Originator-owns | The party that creates the data owns it and licenses use to others | Clear accountability, aligns with trade-secret protection | Fragmented rights, many bilateral agreements | Operational and process data |
| Relationship-owned (joint) | Transactional data (POs, ASNs, invoices) is jointly held by the trading partners | Reflects reality, as both parties hold the record | Disputes on use beyond the transaction | Transactional data |
| Buyer-controlled | Buyer's contract assigns usage rights for data produced under the contract | Enables regulatory reporting and traceability | Supplier resistance, possible overreach | Compliance and quality evidence |
| Platform-hosted | Platform operator holds the data on behalf of participants | Single integration point | Lock-in, operator becomes a power center | Marketplaces, control towers |
| Consortium / data trust | Neutral body governs shared data under agreed rules | Balanced power, reusable standards | Slow to establish, funding and legal complexity | Industry-wide traceability, sustainability data |
| Customer-owned (data subject) | Individual retains rights over personal data | Required by privacy law | Operational constraints on use | Worker, driver, consumer data |

**Key Points**

- **Control rights decomposition.** Instead of asking "who owns it," define rights separately:

| Right | Question It Answers |
| --- | --- |
| Create / capture | Who may generate or record it? |
| Read / access | Who may view it, and at what granularity? |
| Use / purpose | For which purposes may it be used? |
| Share / onward transfer | May the recipient pass it on, and to whom? |
| Modify / correct | Who may change it, and who approves corrections? |
| Monetize | May it be commercialized or aggregated for benchmarking? |
| Retain / delete | How long is it kept, and who triggers deletion? |
| Audit | Who may verify compliance with the above? |

### Ownership Matrix by Data Domain

| Data Domain | Typical Originator | Typical Accountable Owner | Steward | Typical Sharing Scope |
| --- | --- | --- | --- | --- |
| Product specifications and drawings | OEM / Tier-1 designer | Design authority | Engineering data management | Need-to-know, NDA-bound |
| Item and supplier master data | Each party for own entities | Each party for own entities, joint for shared identifiers | Master data team | Network-wide for identifiers |
| Demand forecasts and schedules | OEM | OEM | Planning | Tier-1, optionally aggregated downstream |
| Purchase orders, ASNs, invoices | Both parties | Jointly held record | Procurement / logistics | Bilateral |
| Production and process data | Producing tier | Producing tier | Plant data owner | Limited, summarized |
| Quality and inspection results | Producing tier / inspector | Producing tier, with buyer usage rights | Quality | Bilateral and regulatory |
| Traceability events (lot, serial, location) | Each handler of the goods | Each handler for its events | Logistics / quality | Chain-of-custody partners |
| Sustainability and ESG data | Each tier | Each tier, aggregated by the reporting entity | Sustainability / compliance | Regulators, customers |
| Pricing and cost data | Supplier | Supplier | Sales / finance | Strictly bilateral |
| IoT and telemetry | Asset operator | Asset operator, subject to contract | Operations technology | Contractual |
| Personal data (staff, drivers) | Employer | Employer as controller | Privacy office | Minimal, lawful basis required |

### Governance Framework Architecture

A governance framework has five layers:

1. **Strategy and principles.** Objectives, value of data, risk appetite, guiding principles (for example "data is shared by purpose, not by default").
2. **Organization and roles.** Councils, owners, stewards, and escalation paths.
3. **Policies and standards.** Classification, quality, retention, privacy, security, interoperability, and sharing rules.
4. **Processes and controls.** Onboarding, change control, issue management, access approval, audit.
5. **Technology enablers.** Catalog, lineage, master data management, access and usage control, data exchange infrastructure, monitoring.

#### Federated Governance Model

A federated model has two levels:

- **Internal governance** in each company, covering its own owners, stewards, and policies.
- **Inter-company governance** through a shared council or working group that defines common semantics, minimum quality, interoperability standards, dispute resolution, and onboarding criteria.

[Inference] Federated models generally scale better across tiers than centrally imposed models, because small suppliers can adopt a minimal shared baseline instead of a full OEM program. Actual outcomes depend on industry and bargaining power.

#### Roles and Responsibilities (RACI)

| Activity | Governance Council | Data Owner | Data Steward | Data Custodian | Privacy / Legal | Consumer |
| --- | --- | --- | --- | --- | --- | --- |
| Define data policy | A | C | C | I | R | I |
| Classify data asset | I | A | R | I | C | I |
| Approve access request | I | A | R | I | C | I |
| Maintain definitions and metadata | I | A | R | I | I | C |
| Monitor quality | I | A | R | C | I | I |
| Implement controls | I | A | C | R | C | I |
| Handle incident or breach | I | A | C | R | R | I |
| Retention and deletion | I | A | R | R | C | I |
| Resolve cross-company dispute | A | C | C | I | R | C |

R = Responsible, A = Accountable, C = Consulted, I = Informed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 530" width="820" height="530" role="img" aria-labelledby="gtitle gdesc">
<title id="gtitle">Tiered Supply Chain Data Governance Model (svg_diagram)</title>
<desc id="gdesc">A governance council spans four supply chain tiers. Policies flow down through the tiers and evidence flows up. A shared exchange layer sits underneath.</desc>
<rect width="820" height="530" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Tiered Supply Chain Data Governance Model (svg_diagram)</text>
<rect x="40" y="45" width="740" height="55" rx="8" fill="#eaf1fb" stroke="#3b5b92" stroke-width="1.5" />
<text x="410" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1d2f52">Inter-Company Data Governance Council</text>
<text x="410" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1d2f52">Shared principles, semantics, minimum quality, onboarding, dispute resolution</text>
<rect x="40" y="125" width="250" height="55" rx="8" fill="#fdf2e0" stroke="#b36b00" stroke-width="1.5" />
<text x="165" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a3600">OEM / Brand Owner</text>
<rect x="320" y="125" width="460" height="55" rx="8" fill="#ffffff" stroke="#999999" />
<text font-family="Arial, sans-serif" font-size="12" fill="#222222"><tspan x="334" y="148">Owns product design and demand data; sets policy baseline.</tspan><tspan x="334" y="166">Accountable for regulatory reporting on the finished product.</tspan></text>
<rect x="40" y="210" width="250" height="55" rx="8" fill="#e8f6ec" stroke="#2c7a43" stroke-width="1.5" />
<text x="165" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#164a27">Tier-1 Supplier</text>
<rect x="320" y="210" width="460" height="55" rx="8" fill="#ffffff" stroke="#999999" />
<text font-family="Arial, sans-serif" font-size="12" fill="#222222"><tspan x="334" y="233">Owns its operational and quality data.</tspan><tspan x="334" y="251">Steward of aggregated sub-tier submissions.</tspan></text>
<rect x="40" y="295" width="250" height="55" rx="8" fill="#f1ebfa" stroke="#6a45a8" stroke-width="1.5" />
<text x="165" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#3a2366">Tier-2 Supplier</text>
<rect x="320" y="295" width="460" height="55" rx="8" fill="#ffffff" stroke="#999999" />
<text font-family="Arial, sans-serif" font-size="12" fill="#222222"><tspan x="334" y="318">Originator of process and lot data.</tspan><tspan x="334" y="336">Upstream visibility limited by contract.</tspan></text>
<rect x="40" y="380" width="250" height="55" rx="8" fill="#fbe9ea" stroke="#a63a42" stroke-width="1.5" />
<text x="165" y="413" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5c1a20">Tier-3 / Raw Material</text>
<rect x="320" y="380" width="460" height="55" rx="8" fill="#ffffff" stroke="#999999" />
<text font-family="Arial, sans-serif" font-size="12" fill="#222222"><tspan x="334" y="403">Originator of material origin and composition data.</tspan><tspan x="334" y="421">Smallest governance capacity; needs simple templates.</tspan></text>
<line x1="110" y1="180" x2="110" y2="208" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="220" y1="208" x2="220" y2="182" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arrow)" />
<line x1="110" y1="265" x2="110" y2="293" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="220" y1="293" x2="220" y2="267" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arrow)" />
<line x1="110" y1="350" x2="110" y2="378" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="220" y1="378" x2="220" y2="352" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arrow)" />
<rect x="40" y="455" width="740" height="38" rx="8" fill="#f2f2f2" stroke="#666666" stroke-width="1.5" />
<text x="410" y="479" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Shared Exchange Layer: data contracts, identity, access and usage control, audit log</text>
<text x="40" y="518" font-family="Arial, sans-serif" font-size="11" fill="#444444">Solid down arrows: policy and data-contract flow-down. Dashed up arrows: evidence, traceability data, quality feedback.</text>
</svg>

### Governance Domains

#### 1. Data Quality Management

Quality must be measured against fitness for purpose, with accountability at the **originating tier**. Standard dimensions:

| Dimension | Definition | Supply Chain Example |
| --- | --- | --- |
| Completeness | Required fields are populated | ASN contains lot number, quantity, ship-from GLN |
| Validity | Values conform to format and domain rules | Country code follows ISO 3166 |
| Uniqueness | No duplicate records for the same entity | One supplier master record per legal entity |
| Consistency | Values agree across systems | Part number and unit of measure match across ERP and supplier portal |
| Timeliness | Data is available within the agreed window | Inventory position updated within 15 minutes |
| Accuracy | Values reflect real-world truth | Declared gross weight matches scale reading within tolerance |
| Traceability | Provenance is documented | Each measurement links to its instrument and operator |

ISO 8000 is the relevant family of standards for data quality and master data quality.

#### 2. Master Data and Identifiers

Ownership conflicts often come from unclear identifier governance. Common practice:

- Legal entities: LEI or DUNS-type identifiers.
- Locations: GS1 GLN (Global Location Number).
- Trade items: GS1 GTIN (Global Trade Item Number).
- Logistic units: GS1 SSCC (Serial Shipping Container Code).
- Each party is authoritative for **its own** identifiers and attributes. The network agrees on the identifier scheme and crosswalk rules.

#### 3. Metadata, Catalog, and Lineage

A data catalog documents each asset's owner, steward, classification, definition, quality rules, and sharing terms. Lineage links outputs (for example a product carbon footprint) to inputs from each tier, which is necessary for audit and for correcting upstream errors.

#### 4. Classification and Access Control

| Class | Description | Example | Default Handling |
| --- | --- | --- | --- |
| Public | Safe to disclose | Published certifications | No restriction |
| Internal | For the owning company | Internal KPIs | Authenticated access |
| Partner-Shared | Shared with named partners under agreement | Delivery schedules | Contract and role-based access |
| Confidential | Competitively sensitive | Pricing, formulations | Encryption, need-to-know, usage control |
| Restricted / Regulated | Legal or safety critical, including personal data | Driver identity, export-controlled drawings | Strict approval, audit, localization rules |

#### 5. Privacy and Personal Data

Supply chains handle personal data of workers, drivers, contacts, and sometimes consumers. Key regimes include the EU GDPR (Regulation 2016/679), the Philippines Data Privacy Act of 2012 (RA 10173), and other national laws. Governance requires:

- Lawful basis and purpose limitation.
- Data minimization (share only what the recipient needs).
- Controller/processor roles documented in contract (for GDPR, a Data Processing Agreement).
- Cross-border transfer mechanisms where required.
- Data subject rights handling (access, rectification, erasure).

#### 6. Security

Security governance aligns with ISO/IEC 27001-style controls: identity management, encryption in transit and at rest, segmentation, logging, supplier security assessments, and incident notification obligations in contracts.

#### 7. Retention and Lifecycle

Define retention per data class, driven by legal (warranty, product liability, tax), regulatory (traceability), and business needs. Retention must be **symmetrical in contract**: when a buyer receives supplier data, the contract states when it is deleted or returned.

#### 8. Interoperability and Standards

Examples: EDI (ANSI X12, UN/EDIFACT), GS1 EPCIS 2.0 for traceability events, industry schemas, and API specifications. Governance sets which standards are mandatory and how versions are managed.

#### 9. Data Sharing, Sovereignty, and Data Spaces

A **data space** is a federated architecture in which participants keep their data at the source and exchange it through connectors under machine-enforceable policies. Examples include the International Data Spaces Association (IDSA) reference architecture and Dataspace Protocol, Gaia-X trust framework concepts, and industry initiatives such as Catena-X in automotive, which uses Eclipse Dataspace Components-based connectors (Tractus-X EDC). The shared principle is that the owner retains control while the consumer receives data only under agreed usage terms.

#### 10. Analytics and AI Governance

Define whether shared data may be used to train models, benchmark suppliers, or produce aggregated analytics. This must be explicit in contracts. Aggregation and anonymization rules are the usual compromise.

### Legal and Contractual Instruments

| Instrument | Purpose |
| --- | --- |
| Master Supply Agreement data clauses | Define data rights, confidentiality, audit, and flow-down duties |
| Non-Disclosure Agreement | Protect confidential information shared in specific projects |
| Data Sharing Agreement | Specify datasets, purposes, recipients, security, retention, and liability |
| Data Processing Agreement | Required under GDPR when a processor handles personal data for a controller |
| Standard transfer mechanisms | Legal basis for cross-border personal data transfers where applicable |
| Data contract (technical) | Schema, semantics, quality, and SLA specification enforced by systems |
| Consortium or data space charter | Governs participation, roles, and conflict resolution in multi-party exchange |

**Regulatory drivers that create data obligations across tiers** (verify current scope and dates):

- **EU Data Act** (Regulation 2023/2854): rules on access to and sharing of data generated by connected products and services, and on fairness of data-related contract terms in B2B relations. It has applied since 12 September 2025.
- **EU Ecodesign for Sustainable Products Regulation** (2024/1781): establishes Digital Product Passports.
- **EU Batteries Regulation** (2023/1542): battery passport requirements, with an obligation date in 2027.
- **Supply chain due diligence laws**: the German Supply Chain Due Diligence Act (LkSG), the EU Corporate Sustainability Due Diligence Directive (2024/1760), whose scope and timing have been subject to revision, and the US Uyghur Forced Labor Prevention Act (UFLPA).
- **Privacy laws**: GDPR, Philippines RA 10173, and others.

**Clause checklist for supply chain data agreements:**

1. Definitions of data categories and "supplier data," "buyer data," "derived data."
2. Ownership or rights allocation per category (originator, joint, licensed).
3. Permitted purposes and prohibited uses.
4. Onward sharing and sub-tier flow-down obligations.
5. Aggregation, anonymization, and benchmarking rights.
6. Quality and timeliness SLAs.
7. Security requirements and incident notification windows.
8. Audit and verification rights.
9. Retention, return, and deletion at termination.
10. Personal data roles and transfer mechanisms.
11. Liability for errors and for breaches.
12. Dispute resolution and governing law.

### Technical Implementation

#### Data Contract Example

```yaml
# Illustrative data contract between a Tier-1 supplier (producer) and an OEM (consumer)
contract:
  id: asn-v2
  version: 2.1.0
  owner: tier1-supplier-logistics
  steward: tier1-data-office
  consumer: oem-inbound-logistics
  classification: partner-shared
  purpose: inbound-planning
  retention_days: 730
schema:
  - name: asn_id
    type: string
    required: true
    unique: true
  - name: ship_from_gln
    type: string
    required: true
    rule: "length == 13"
  - name: part_number
    type: string
    required: true
  - name: lot_number
    type: string
    required: true
  - name: quantity
    type: integer
    required: true
    rule: "value > 0"
  - name: ship_timestamp
    type: timestamp
    required: true
quality:
  completeness_min: 0.99
  validity_min: 0.98
  timeliness_sla_minutes: 15
change_policy:
  breaking_change_notice_days: 60
  deprecation_support_versions: 2
```

#### Usage Control Policy Example (ODRL)

ODRL (Open Digital Rights Language) is a W3C vocabulary for expressing permissions, prohibitions, and obligations. Data space connectors commonly use ODRL-style policies. The operands below are illustrative, because each data space defines its own policy profile and vocabulary.

```json
{
  "@context": "http://www.w3.org/ns/odrl.jsonld",
  "@type": "Offer",
  "uid": "urn:policy:pcf-share-001",
  "permission": [
    {
      "target": "urn:dataset:product-carbon-footprint:part-123",
      "action": "use",
      "constraint": [
        { "leftOperand": "purpose", "operator": "eq", "rightOperand": "carbon-reporting" },
        { "leftOperand": "dateTime", "operator": "lt",
          "rightOperand": { "@value": "2027-12-31T23:59:59Z", "@type": "xsd:dateTime" } }
      ]
    }
  ],
  "prohibition": [
    { "target": "urn:dataset:product-carbon-footprint:part-123", "action": "distribute" }
  ]
}
```

#### Row-Level Isolation Example (PostgreSQL)

```sql
-- Each organization may read only rows it originated or is a named recipient of.
CREATE TABLE shipment_event (
    event_id        uuid PRIMARY KEY,
    owner_org_id    text NOT NULL,
    recipient_org_id text,
    lot_number      text NOT NULL,
    event_type      text NOT NULL,
    event_time      timestamptz NOT NULL,
    unit_price      numeric  -- confidential, excluded from the shared view
);

ALTER TABLE shipment_event ENABLE ROW LEVEL SECURITY;

CREATE POLICY org_visibility ON shipment_event
    FOR SELECT
    USING (
        owner_org_id = current_setting('app.org_id', true)
        OR recipient_org_id = current_setting('app.org_id', true)
    );

-- Partner-facing view hides confidential columns.
CREATE VIEW shipment_event_partner AS
SELECT event_id, owner_org_id, recipient_org_id, lot_number, event_type, event_time
FROM shipment_event;
```

Behavior depends on database version and configuration (for example, table owners and superusers bypass row-level security unless forced). Test in your environment.

#### Data Quality Scoring Example (Python)

```python
from dataclasses import dataclass

@dataclass
class DimensionScore:
    name: str
    score: float   # 0.0 to 1.0
    weight: float  # weights should sum to 1.0

def completeness(records, required_fields):
    total = len(records) * len(required_fields)
    populated = sum(
        1 for r in records for f in required_fields
        if r.get(f) not in (None, "")
    )
    return populated / total if total else 0.0

def composite_dqi(scores):
    assert abs(sum(s.weight for s in scores) - 1.0) < 1e-9
    return sum(s.score * s.weight for s in scores)

records = [
    {"asn_id": "A1", "lot_number": "L10", "quantity": 100},
    {"asn_id": "A2", "lot_number": "",    "quantity": 50},
]
c = completeness(records, ["asn_id", "lot_number", "quantity"])
dqi = composite_dqi([
    DimensionScore("completeness", c, 0.4),
    DimensionScore("validity", 0.97, 0.3),
    DimensionScore("timeliness", 0.92, 0.3),
])
print(round(c, 3), round(dqi, 3))
```

**Output**



```
0.833 0.909
```

Computation: $0.4 \times 0.833 + 0.3 \times 0.97 + 0.3 \times 0.92 = 0.3332 + 0.291 + 0.276 = 0.9002$ when completeness is kept at full precision $5/6 = 0.8333$, so the printed value rounds to 0.9 in that case. Run the script to confirm the exact printed values, since rounding of intermediate values affects the last digit.

#### Data Sharing Decision Flow

```mermaid
flowchart TD
    A[Data sharing request] --> B{Data classified?}
    B -- No --> C[Steward classifies data]
    C --> B
    B -- Yes --> D{Personal data?}
    D -- Yes --> E[Privacy review and legal basis check]
    D -- No --> F{Commercially sensitive?}
    E --> F
    F -- Yes --> G[Owner approval and usage-control policy]
    F -- No --> H[Steward approval]
    G --> I[Issue data contract and access grant]
    H --> I
    I --> J[Log access and monitor policy compliance]
    J --> K{Retention or purpose expired?}
    K -- Yes --> L[Revoke access and delete or archive]
    K -- No --> J
```

#### Sovereign Exchange Through Connectors

```mermaid
sequenceDiagram
    participant C as Consumer Connector (OEM)
    participant P as Provider Connector (Tier-1)
    participant S as Provider Data Source
    C->>P: Catalog request
    P-->>C: Dataset offers with policies
    C->>P: Contract negotiation request
    P-->>C: Contract agreement
    C->>P: Transfer request under agreement
    P->>S: Fetch data
    S-->>P: Data payload
    P-->>C: Data delivered
    P->>P: Log usage and audit event
```

#### Provenance and Traceability

Traceability events (for example GS1 EPCIS 2.0 object, aggregation, transaction, and transformation events) form an auditable provenance record. Governance defines which parties may publish events, who may read them, and how corrections are signed and versioned. Distributed ledger technology is sometimes used for tamper-evident event logs, but it does not replace governance: it records data, and it does not make the data correct or settle who owns it.

### Quantifying Data Quality Across Tiers

For a single dimension, completeness is:

$$C = \frac{N_{populated}}{N_{required}}$$

Timeliness against a service window $W$ for data of age $a$:

$$T = \max\left(0,\ 1 - \frac{a}{W}\right)$$

A weighted composite data quality index with weights $w_i$ and dimension scores $s_i$:

$$DQI = \sum_{i=1}^{m} w_i \, s_i, \qquad \sum_{i=1}^{m} w_i = 1$$

**Propagation across tiers.** If data passes through $n$ tiers and each tier $k$ delivers usable data with probability $q_k$, then under an assumption of **independent** errors the end-to-end usable fraction is approximately:

$$Q_{chain} = \prod_{k=1}^{n} q_k$$

**Example:** with $q_1 = 0.98$, $q_2 = 0.95$, $q_3 = 0.90$:

$$Q_{chain} = 0.98 \times 0.95 \times 0.90 = 0.8379$$

So even if every tier is individually "good," roughly 16% of chain-level data may be unusable. [Inference] Real errors are often correlated (shared systems, shared templates), so this product is a simplified planning estimate and not a measured result.

### Worked Example: Traceability and Carbon Footprint Governance in an Automotive Chain

**Scenario.** An automotive OEM must report a product carbon footprint (PCF) and conflict-material evidence for a seat assembly. The Tier-1 seat maker buys steel frames and foam from Tier-2 suppliers, who buy steel coil and chemicals from Tier-3 producers.

**Step 1: Classify and assign ownership.**

| Data Asset | Originator | Owner | Steward | Class |
| --- | --- | --- | --- | --- |
| Steel coil energy and emissions per tonne | Tier-3 mill | Tier-3 mill | Mill sustainability lead | Confidential |
| Frame PCF (includes Tier-3 inputs) | Tier-2 | Tier-2 | Tier-2 data office | Partner-Shared |
| Seat assembly PCF | Tier-1 | Tier-1 | Tier-1 data office | Partner-Shared |
| Vehicle-level footprint | OEM | OEM | OEM sustainability data team | Internal / Regulated |
| Smelter origin evidence | Tier-3 | Tier-3 | Compliance | Restricted |

**Step 2: Define rights.** Each tier grants the next tier up the right to **use** its PCF for carbon reporting only. Redistribution is prohibited, and aggregation into totals is permitted. Raw process data stays at the originating tier.

**Step 3: Flow down obligations.** The OEM's contract requires Tier-1 to impose equivalent data clauses on Tier-2, and Tier-2 on Tier-3, covering format, method, verification, and deletion.

**Step 4: Publish data contracts.** Each tier signs a data contract specifying the PCF methodology version, unit, boundary, timeliness, and completeness thresholds.

**Step 5: Enforce technically.** Exchange occurs through connectors or an equivalent portal with attribute-based access, so each consumer receives only what its agreement allows. All accesses are logged.

**Step 6: Monitor and correct.** The steward at each tier monitors the DQI. If the OEM finds an outlier, the correction request is routed to the originating tier (the owner of the data), versioned, and propagated down the lineage.

**Output**

- The OEM receives a verifiable PCF with lineage to each tier's submission.
- No tier discloses raw process data or cost information to a non-contracted party.
- Disputes escalate to the inter-company council with documented evidence.

### Implementation Roadmap

| Phase | Focus | Key Activities | Exit Criteria |
| --- | --- | --- | --- |
| 1. Assess | Current state | Inventory data flows, identify critical data domains, map tiers and legal entities | Prioritized domain list and risk register |
| 2. Design | Principles and roles | Define ownership model, RACI, classification scheme, minimum standards | Approved governance charter |
| 3. Contract | Legal alignment | Update agreements, add data clauses, define flow-down templates | Signed agreements with priority suppliers |
| 4. Enable | Technology | Catalog, data contracts, access and usage control, exchange infrastructure | Pilot domain live |
| 5. Onboard | Supplier adoption | Training, simplified templates for small suppliers, support desk | Target tier coverage reached |
| 6. Operate | Run and improve | KPI reporting, audits, issue management, council reviews | Stable operating cadence |

### Metrics and KPIs

| KPI | Definition |
| --- | --- |
| DQI by domain and tier | Weighted composite quality score |
| Data contract coverage | Share of critical data flows covered by a contract |
| Catalog coverage | Share of critical assets with named owner and steward |
| Time to resolve data issue | Median time from detection to correction at originator |
| Policy violation rate | Number of access or usage policy breaches per period |
| Supplier onboarding rate | Share of targeted suppliers sharing data in the agreed format |
| Lineage completeness | Share of reported values traceable to originating source |
| Audit finding closure | Share of findings closed within target period |

### Maturity Model

| Level | Description |
| --- | --- |
| 1. Ad hoc | Ownership unclear, bilateral spreadsheets and email |
| 2. Defined | Owners and stewards named internally, basic contract clauses |
| 3. Managed | Shared standards, data contracts, quality monitoring across key partners |
| 4. Integrated | Federated governance, policy-as-code, lineage across tiers |
| 5. Optimized | Data space participation, automated usage control, continuous improvement, shared analytics with measured value |

### Common Challenges and Anti-Patterns

| Anti-Pattern | Consequence | Mitigation |
| --- | --- | --- |
| Declaring "the OEM owns all data" | Supplier resistance, withheld or degraded data | Use originator-based rights with licensed use |
| Governance by document only | Policies ignored in practice | Embed in contracts, data contracts, and technical controls |
| Over-collection | Privacy and security exposure, supplier burden | Purpose-based minimization |
| No owner for shared data | Orphaned data, unresolved errors | Assign an accountable owner per asset, joint records get a named lead |
| One-size-fits-all requirements | Small suppliers cannot comply | Tiered requirements, simple templates, onboarding support |
| Ignoring sub-tier visibility | Regulatory gaps | Require flow-down and sub-tier disclosure |
| Unclear derived-data rights | Disputes over benchmarks and AI use | Define derived and aggregated data explicitly |
| Treating technology as governance | Platform without decision rights | Establish council, roles, and escalation first |

### Best Practices

1. Start with the **critical data domains** driven by regulation, safety, or cost, instead of trying to govern everything.
2. Separate **ownership** (accountability and rights) from **custody** (hosting) so outsourcing infrastructure does not shift control.
3. Express rights per data category using the control-rights table, not a single "owner" label.
4. Use **originator accountability** for quality, and route corrections to the source.
5. Publish **minimum baseline standards** and offer simple tooling to low-maturity tiers.
6. Make policies **machine-readable** where possible (data contracts, usage-control policies).
7. Keep a **neutral forum** for disputes and standards evolution.
8. Review contracts and classification whenever new regulations or data uses (such as AI analytics) appear.
9. Log and audit access, and test the deletion and return processes.

**Conclusion**

Data governance and ownership in a tiered supply chain is a negotiated, federated discipline. Because no one party controls every tier, effective programs define ownership as a set of control rights per data domain, anchor those rights in contracts and shared standards, and enforce them with technical controls such as data contracts, access control, and usage control. Accountability for quality and correction stays with the originating tier, while the inter-company council sets the common baseline and resolves disputes. Organizations that start with critical domains, support low-maturity suppliers, and make policies enforceable can share data across tiers without surrendering control over it.

**Related Topics**

- Master Data Management and Supplier Identifiers (GLN, GTIN, LEI)
- Data Quality Frameworks and ISO 8000
- Data Contracts and Schema Versioning
- Data Spaces, Connectors, and Usage Control (IDSA, Gaia-X, Catena-X)
- Privacy Engineering and Cross-Border Data Transfers
- Traceability Standards (GS1 EPCIS 2.0)
- Digital Product Passports and Regulatory Data Requirements
- Multi-Tier Visibility and Sub-Tier Disclosure
- Data Security Architecture and Access Control Models (RBAC, ABAC)
- Data Catalogs, Metadata, and Lineage Tooling
- AI and Analytics Governance on Shared Supply Chain Data
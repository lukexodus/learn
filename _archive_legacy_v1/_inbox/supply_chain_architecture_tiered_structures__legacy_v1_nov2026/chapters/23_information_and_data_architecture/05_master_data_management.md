## Master Data Management


### Scope and Purpose

Master Data Management (MDM) is the set of disciplines, processes, governance structures and technologies used to create and maintain a consistent, accurate, authoritative version of the core business entities that many systems share: suppliers, customers, products and items, locations, assets, bills of material, organizations and the relationships among them. These entities change slowly relative to transactions, are referenced by many processes, and cause cascading errors when they are wrong.

In a supply chain, master data is the common vocabulary between systems. The Enterprise Resource Planning (ERP) system, Source-to-Pay (S2P) suite, Supplier Relationship Management (SRM) tool, planning platform, warehouse, transportation and manufacturing execution systems, and external trading partners must all agree on *which supplier*, *which item*, *which location* and *which unit of measure* a message refers to. When they do not, symptoms include duplicate vendors, orders sent to wrong addresses, freight rated on wrong dimensions, planning runs using stale lead times, and recalls that cannot trace affected lots.

A *tier* is a position relative to a focal company. Tier-1 suppliers sell directly to the focal company, Tier-2 suppliers sell to Tier-1 suppliers, and so on upstream toward raw materials. Tiered structures raise distinct master data challenges: a legal entity may appear at several tiers for different products, corporate hierarchies hide common ownership, sub-tier suppliers are known only through declarations or inference, and each organization in the chain maintains its own item and partner identifiers.

**Key Points**

- Master data differs from transactional data (orders, invoices, goods movements), reference data (code lists such as country codes or units of measure) and analytical data (aggregates and derived measures), though the boundaries are managed deliberately and vary by organization.
- MDM is as much about governance (ownership, policies, stewardship, quality rules) as about software. Technology without ownership usually reproduces the original inconsistency in a new system.
- The central technical problem is *entity resolution*: deciding which records across systems describe the same real-world entity, and building a trustworthy "golden record" from them.
- Architecture styles (registry, consolidation, coexistence, centralized) trade off intrusiveness against control, and the choice should follow how each domain is created and used.
- In tiered supply chains, relationships and provenance matter as much as attributes: who supplies whom, for which items, with what evidence and confidence.

---

### Conceptual Foundations

#### Data Categories

| Category | Definition | Change Rate | Examples | Typical Owner |
| --- | --- | --- | --- | --- |
| Master data | Core business entities shared across processes | Low to moderate | Supplier, customer, item, location, BOM | Business domain owner |
| Reference data | Controlled value lists that classify or constrain other data | Very low | Country codes, currencies, units of measure, incoterms | Data governance or standards body |
| Transactional data | Records of business events | Very high | Purchase order, goods receipt, invoice, shipment | Process owner |
| Metadata | Data about data: definitions, lineage, schemas | Low | Data dictionary, mapping rules | Data architecture |
| Analytical data | Derived and aggregated data for decisions | Varies | Spend cube, KPI marts | Analytics team |
| Hierarchy and relationship data | Structures linking entities | Low to moderate | Corporate parent-child, product categories, supplier-to-supplier links | Domain owner |
| Event and observational data | Time-stamped measurements or observations | High | Scan events, sensor readings, tracking milestones | Operations |

#### Common Master Data Domains in Supply Chains

| Domain | Typical Entities | Primary Consumers | Characteristic Challenges |
| --- | --- | --- | --- |
| Supplier or vendor | Legal entity, site, bank account, contact, certification, hierarchy | S2P, ERP accounts payable, SRM, risk | Duplicates, corporate hierarchy, bank-detail fraud, sub-tier gaps |
| Customer | Sold-to, ship-to, bill-to, hierarchy | OMS, ERP, CRM | Multiple roles per party, address quality |
| Product and item | Material, SKU, GTIN, variant, packaging hierarchy, BOM | ERP, planning, WMS, TMS, MES, catalogs | Attribute completeness, variant explosion, unit-of-measure conversions |
| Location | Plant, warehouse, store, dock door, supplier site | All execution and planning systems | Different location concepts per system, geocoding |
| Asset and equipment | Machine, tool, vehicle, container | MES, maintenance, TMS | Asset hierarchy, ownership |
| Organization and chart of accounts | Company code, cost center, legal entity | ERP, finance | Reorganizations |
| Employee and role | Person, role, authorization | Workflow, access control | Privacy constraints |
| Reference data | Units, currencies, codes, taxonomies | Everywhere | Version alignment between systems |

#### Key Terms

| Term | Definition |
| --- | --- |
| Golden record (or best version of the truth) | The consolidated, authoritative representation of an entity, assembled from source records using matching and survivorship rules |
| System of record | The system designated as authoritative for creating and updating a given attribute or entity |
| System of entry | The system where users enter or capture data, which may differ from the system of record |
| System of reference | The hub or service other systems query to obtain the authoritative version |
| Source record | A record in a contributing system that describes an entity |
| Cross-reference (crosswalk) | A mapping between the identifiers a source system uses and the enterprise identifier |
| Survivorship | Rules deciding which source's value becomes the golden record's value for each attribute |
| Stewardship | Roles and tasks that resolve data issues, approve changes and maintain quality |
| Data domain | A subject area of master data, such as supplier or product |
| Hub | The central MDM component that stores or indexes master data and its cross-references |

---

### Master Data Management Architecture Styles

#### The Four Classical Styles

| Style | Where the Golden Record Lives | Write Path | Strengths | Trade-offs |
| --- | --- | --- | --- | --- |
| Registry | Not stored. The hub holds only identifiers and cross-references, and assembles a view on demand | Sources keep authority and update locally | Least intrusive, fast to start, low data movement | No persisted golden record for downstream use, query-time assembly cost, cannot enforce quality at the point of entry |
| Consolidation | Hub stores a golden record built from sources, used mainly for analytics and reporting | Sources remain the point of creation. Data flows one way into the hub | Good for analytics and reporting, simple operational impact | Sources are not corrected, so inconsistency persists operationally |
| Coexistence | Hub stores a golden record and synchronizes changes bidirectionally with sources | Both hub and sources may update, with conflict rules | Balance of control and flexibility, improves operational data | Synchronization complexity, conflict resolution |
| Centralized (transaction) | Hub is the system of record and the only place to create and change master data | Sources consume from the hub | Strongest control and quality at creation | Most intrusive, requires re-engineering of source processes and adoption |

Many enterprises use different styles per domain: for example a centralized supplier onboarding workflow (the hub creates suppliers, then publishes to ERP and S2P), a coexistence model for customers, and a consolidation model for legacy product data from acquired businesses.

```mermaid
flowchart LR
    subgraph Sources
        S1["ERP A"]
        S2["ERP B"]
        S3["S2P / SRM"]
        S4["PLM"]
        S5["External data providers"]
    end
    subgraph Hub["MDM Hub"]
        I["Ingestion and standardization"] --> M["Matching and merging"]
        M --> G["Golden record store and cross-reference"]
        G --> W["Stewardship workflow"]
        W --> G
        G --> P["Publication and APIs"]
    end
    S1 --> I
    S2 --> I
    S3 --> I
    S4 --> I
    S5 --> I
    P --> C1["Execution systems"]
    P --> C2["Planning systems"]
    P --> C3["Analytics platform"]
    P --> C4["Supplier and partner networks"]
```

#### Implementation Style versus Domain Behavior

| Factor | Favors Registry or Consolidation | Favors Coexistence or Centralized |
| --- | --- | --- |
| Number of source systems | Many, heterogeneous, hard to change | Few, or willing to change |
| Primary need | Reporting, analytics, 360-degree view | Operational consistency, compliance at creation |
| Creation process | Distributed and entrenched | Can be funneled through one workflow |
| Regulatory exposure | Lower | Higher (for example sanctions screening at creation) |
| Organizational maturity | Early | Governance established |
| Latency requirements | Tolerates delay | Needs immediate consistent availability |

#### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 580" width="960" height="580" font-family="Arial, Helvetica, sans-serif">
<title>MDM Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="960" height="580" fill="#FFFFFF" />
<text x="20" y="30" font-size="18" font-weight="bold" fill="#111111">MDM Reference Architecture (svg_diagram)</text>
<rect x="20" y="48" width="640" height="76" rx="8" fill="#E8F1FB" stroke="#444444" />
<text x="34" y="70" font-size="14" font-weight="bold" fill="#111111">Consumption and Experience Layer</text>
<text x="34" y="92" font-size="12" fill="#111111">Stewardship workbench, onboarding portals, search and 360 views, APIs</text>
<text x="34" y="110" font-size="12" fill="#111111">Data catalog, partner self-service, dashboards</text>
<rect x="20" y="136" width="640" height="190" rx="8" fill="#E6F5E9" stroke="#444444" />
<text x="34" y="158" font-size="14" font-weight="bold" fill="#111111">MDM Hub Services</text>
<rect x="34" y="172" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="44" y="190" font-size="12" font-weight="bold" fill="#111111">Ingestion</text>
<text x="44" y="206" font-size="11" fill="#111111">Batch, API, events</text>
<rect x="196" y="172" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="206" y="190" font-size="12" font-weight="bold" fill="#111111">Standardization</text>
<text x="206" y="206" font-size="11" fill="#111111">Cleanse, validate, enrich</text>
<rect x="358" y="172" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="368" y="190" font-size="12" font-weight="bold" fill="#111111">Matching</text>
<text x="368" y="206" font-size="11" fill="#111111">Deterministic, probabilistic</text>
<rect x="520" y="172" width="124" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="530" y="190" font-size="12" font-weight="bold" fill="#111111">Survivorship</text>
<text x="530" y="206" font-size="11" fill="#111111">Attribute rules</text>
<rect x="34" y="228" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="44" y="246" font-size="12" font-weight="bold" fill="#111111">Golden records</text>
<text x="44" y="262" font-size="11" fill="#111111">Entities and history</text>
<rect x="196" y="228" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="206" y="246" font-size="12" font-weight="bold" fill="#111111">Hierarchies and graph</text>
<text x="206" y="262" font-size="11" fill="#111111">Relationships, tiers</text>
<rect x="358" y="228" width="148" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="368" y="246" font-size="12" font-weight="bold" fill="#111111">Workflow</text>
<text x="368" y="262" font-size="11" fill="#111111">Approvals, stewardship</text>
<rect x="520" y="228" width="124" height="46" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="530" y="246" font-size="12" font-weight="bold" fill="#111111">Publication</text>
<text x="530" y="262" font-size="11" fill="#111111">Subscribe and sync</text>
<rect x="34" y="284" width="610" height="32" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="44" y="304" font-size="12" fill="#111111">Cross-reference registry, audit trail, versioning, access control, reference data</text>
<rect x="20" y="338" width="640" height="76" rx="8" fill="#F3E8FA" stroke="#444444" />
<text x="34" y="360" font-size="14" font-weight="bold" fill="#111111">Governance and Quality Layer</text>
<text x="34" y="382" font-size="12" fill="#111111">Policies, ownership, quality rules and monitoring, lineage, issue management</text>
<text x="34" y="400" font-size="12" fill="#111111">Metadata management, privacy and retention controls</text>
<rect x="20" y="426" width="640" height="68" rx="8" fill="#FDEFD9" stroke="#444444" />
<text x="34" y="448" font-size="14" font-weight="bold" fill="#111111">Integration Layer</text>
<text x="34" y="470" font-size="12" fill="#111111">APIs, event streaming, ETL and ELT, EDI and network gateways, iPaaS</text>
<rect x="20" y="506" width="640" height="56" rx="8" fill="#EEEEEE" stroke="#444444" />
<text x="34" y="528" font-size="14" font-weight="bold" fill="#111111">Infrastructure</text>
<text x="34" y="548" font-size="12" fill="#111111">Operational database, search index, graph store, queue, object storage</text>
<line x1="662" y1="300" x2="698" y2="300" stroke="#333333" stroke-width="2" marker-start="url(#mdmarrow)" marker-end="url(#mdmarrow)" />
<rect x="700" y="48" width="240" height="514" rx="8" fill="#FFF8D6" stroke="#444444" />
<text x="712" y="70" font-size="14" font-weight="bold" fill="#111111">Connected Systems and Parties</text>
<rect x="712" y="84" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="106" font-size="12" font-weight="bold" fill="#111111">ERP and Finance</text>
<text x="722" y="124" font-size="11" fill="#111111">Vendor, customer, material</text>
<rect x="712" y="146" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="168" font-size="12" font-weight="bold" fill="#111111">S2P and SRM</text>
<text x="722" y="186" font-size="11" fill="#111111">Supplier lifecycle data</text>
<rect x="712" y="208" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="230" font-size="12" font-weight="bold" fill="#111111">PLM and Engineering</text>
<text x="722" y="248" font-size="11" fill="#111111">Product definitions, BOM</text>
<rect x="712" y="270" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="292" font-size="12" font-weight="bold" fill="#111111">Planning and Execution</text>
<text x="722" y="310" font-size="11" fill="#111111">APS, OMS, WMS, TMS, MES</text>
<rect x="712" y="332" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="354" font-size="12" font-weight="bold" fill="#111111">External Data Providers</text>
<text x="722" y="372" font-size="11" fill="#111111">Business registries, risk, address</text>
<rect x="712" y="394" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="416" font-size="12" font-weight="bold" fill="#111111">Trading Partners</text>
<text x="722" y="434" font-size="11" fill="#111111">Tier-1 to Tier-n, carriers</text>
<rect x="712" y="456" width="216" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="478" font-size="12" font-weight="bold" fill="#111111">Standards Bodies</text>
<text x="722" y="496" font-size="11" fill="#111111">GS1, ISO, UNSPSC, eCl@ss</text>
</svg>

---

### Data Modeling

#### Entity, Role and Site Separation

Master data models separate *who an entity is* from *the roles it plays* and *where it operates*. A single legal entity can be a supplier to one business unit and a customer of another, with several sites and bank accounts. Merging these concepts into a single record is a common cause of duplicates and of hierarchy errors.

```mermaid
erDiagram
    PARTY ||--o{ PARTY_ROLE : "plays"
    PARTY ||--o{ PARTY_IDENTIFIER : "is identified by"
    PARTY ||--o{ PARTY_SITE : "operates"
    PARTY ||--o{ PARTY_RELATIONSHIP : "is parent or child in"
    PARTY_SITE ||--o{ BANK_ACCOUNT : "has"
    PARTY_SITE ||--o{ CONTACT : "has"
    PARTY_ROLE ||--o{ SOURCE_XREF : "is referenced by"
    PARTY {
        string golden_id
        string legal_name
        string status
        date valid_from
        date valid_to
    }
    PARTY_ROLE {
        string role_type
        string business_unit
    }
    PARTY_IDENTIFIER {
        string id_type
        string id_value
        string issuing_authority
    }
    PARTY_RELATIONSHIP {
        string relationship_type
        string related_party_id
        float confidence
        string evidence_source
        date valid_from
        date valid_to
    }
    SOURCE_XREF {
        string source_system
        string source_key
        string match_status
    }
```

#### Product and Item Model

| Layer | Content | Notes |
| --- | --- | --- |
| Product concept | Brand, category, description, regulated attributes | Defined once, independent of packaging |
| Trade item (GTIN level) | A specific sellable or tradable configuration | Identified by GTIN, one per distinct packaging level |
| Packaging hierarchy | Each (inner pack), case, pallet and their quantities | GTIN-14 or SSCC for logistics units |
| Item-location (plant or warehouse view) | Planning, storage, procurement and costing parameters | Different values per location |
| Variant | Size, color, configuration | Controlled by variant attributes |
| Bill of materials | Components and quantities for a manufactured item | Versioned with effectivity dates |
| Supplier-item (approved source) | Which suppliers supply the item, part numbers, lead times, prices | Links supplier and item domains |

**Unit of measure** requires special care. Each item needs a base unit and conversion factors to alternate units (each, case, pallet, kilogram, liter), with explicit rounding rules. Missing or wrong conversions are a leading cause of orders that are wrong by large factors.

#### Location Model

A location may be a legal address, a physical site, a storage location within a site, a dock door or a geofenced area. Each system tends to define its own, so the MDM model separates:

| Concept | Example | Identifier |
| --- | --- | --- |
| Legal address | Registered office | Address plus registry ID |
| Physical site | Warehouse, factory | GLN (Global Location Number) or internal site ID |
| Functional location | Receiving dock, storage zone | Internal ID under a site |
| Geocode | Latitude and longitude | Coordinates with accuracy and source |
| Delivery point | Ship-to | Address plus access rules |

#### Hierarchies

| Hierarchy Type | Example | Typical Uses |
| --- | --- | --- |
| Legal (ownership) | Ultimate parent → subsidiary → branch | Spend roll-up, sanctions exposure, credit and concentration risk |
| Operational | Business unit → site | Reporting by organization |
| Product category | Taxonomy levels (UNSPSC, GS1 GPC, eCl@ss, internal) | Spend analysis, catalog navigation |
| Geographic | Region → country → state → city | Risk and logistics analysis |
| Bill-of-materials structure | Finished good → subassembly → component | Planning, costing, traceability |
| Supplier tier relationships | Focal company → Tier-1 → Tier-2 → Tier-3 | Multi-tier risk and visibility |

Hierarchies should be versioned with validity dates (*effective dating*), because reorganizations, mergers and supplier changes alter structure over time and historical reports must reflect the structure in force at the time.

**Example: Canonical Supplier Golden Record (illustrative JSON)**

```json
{
  "goldenId": "SUP-0001842",
  "status": "ACTIVE",
  "legalName": "Northwind Precision Components GmbH",
  "identifiers": [
    { "type": "VAT", "value": "DE123456789", "authority": "DE-BZSt" },
    { "type": "DUNS", "value": "123456789", "authority": "commercial-registry" },
    { "type": "LEI", "value": null, "authority": "GLEIF" }
  ],
  "hierarchy": { "parentId": "SUP-0000311", "ultimateParentId": "SUP-0000311", "validFrom": "2024-03-01" },
  "sites": [
    { "siteId": "SITE-001", "gln": "9521141000014", "country": "DE", "roles": ["MANUFACTURING", "REMIT_TO"] }
  ],
  "crossReference": [
    { "system": "ERP-EU", "key": "0000104455", "matchStatus": "CONFIRMED" },
    { "system": "ERP-NA", "key": "0000398120", "matchStatus": "CONFIRMED" },
    { "system": "S2P", "key": "S2P-77412", "matchStatus": "CONFIRMED" }
  ],
  "attributeLineage": {
    "legalName": { "source": "BUSINESS_REGISTRY", "asOf": "2026-09-30", "rule": "TRUSTED_SOURCE" },
    "paymentTerms": { "source": "ERP-EU", "asOf": "2026-10-12", "rule": "MOST_RECENT" }
  }
}
```

Attribute-level lineage (which source supplied each value and under which rule) makes disputes resolvable and supports audit.

---

### Core MDM Processes

#### The Master Data Lifecycle

| Stage | Activities | Key Controls |
| --- | --- | --- |
| Create (onboard) | Request, capture, validate, check for duplicates, enrich, approve | Mandatory fields, duplicate check before creation, approval workflow |
| Maintain | Change requests, attribute updates, periodic review | Change approval, audit trail, validity dating |
| Distribute | Publish to subscribing systems | Delivery guarantees, acknowledgement, reconciliation |
| Monitor | Measure quality, detect drift and issues | Quality rules and dashboards |
| Archive and retire | Block, deactivate, archive per retention policy | Usage checks before deactivation, legal retention |

Preventing a defect at creation is far cheaper than finding and correcting it later, so duplicate checks and validation belong in the *creation workflow*, not only in a downstream cleansing job.

#### Processing Pipeline

```mermaid
flowchart TD
    A["Source extract or change event"] --> B["Parse and standardize"]
    B --> C["Validate against rules"]
    C -->|Fail| X["Reject or route to stewardship queue"]
    C -->|Pass| D["Enrich from reference and external data"]
    D --> E["Candidate retrieval: blocking"]
    E --> F["Pairwise comparison and scoring"]
    F --> G{"Score band"}
    G -->|"Above upper threshold"| H["Auto-merge or link"]
    G -->|"Between thresholds"| I["Stewardship review queue"]
    G -->|"Below lower threshold"| J["Create new entity"]
    I --> H
    I --> J
    H --> K["Apply survivorship rules"]
    J --> K
    K --> L["Write golden record and cross-reference"]
    L --> M["Publish change event"]
```

#### Standardization and Validation

| Technique | Example | Notes |
| --- | --- | --- |
| Case, whitespace and punctuation normalization | "ACME Corp." → "acme corp" | For matching keys, preserve original for display |
| Legal-form normalization | "GmbH", "G.m.b.H." → "gmbh" | Language- and jurisdiction-specific |
| Address standardization and geocoding | Parse street, city, postal code against postal reference data | Reference data coverage varies by country |
| Identifier validation | Format and checksum for IBAN, VAT number, GTIN | Format checks do not prove the entity exists |
| Phone and email validation | Normalize to E.164, syntax check | Deliverability needs separate verification |
| Unit and currency normalization | Convert to base units and ISO 4217 codes | Retain original and conversion factor |
| Code mapping | Map source codes to enterprise reference values | Maintain mapping tables under governance |

**Example: GTIN Check-Digit Validation**

GS1 identification keys use a modulo-10 check digit. Counting from the rightmost digit before the check digit, digits in odd positions are multiplied by 3 and digits in even positions by 1. The check digit is the value that brings the weighted sum up to the next multiple of 10.

For the 13-digit GTIN body `629104150021` (12 digits, check digit to be computed): positions from the right are 1 through 12.

Digits left to right: 6, 2, 9, 1, 0, 4, 1, 5, 0, 0, 2, 1. Positions from the right: the last digit (1) is position 1, giving weights 3, 1, 3, 1, … moving left.

$$\text{sum} = 1(3) + 2(1) + 0(3) + 0(1) + 5(3) + 1(1) + 4(3) + 0(1) + 1(3) + 9(1) + 2(3) + 6(1) = 3 + 2 + 0 + 0 + 15 + 1 + 12 + 0 + 3 + 9 + 6 + 6 = 57$$



$$\text{check digit} = (10 - (57 \bmod 10)) \bmod 10 = 3$$

so the full GTIN-13 is `6291041500213`.

```python
def gs1_check_digit(body: str) -> int:
    """body: digits without the check digit."""
    total = 0
    for i, ch in enumerate(reversed(body), start=1):
        total += int(ch) * (3 if i % 2 == 1 else 1)
    return (10 - total % 10) % 10

def is_valid_gs1(code: str) -> bool:
    return code.isdigit() and gs1_check_digit(code[:-1]) == int(code[-1])

print(gs1_check_digit("629104150021"))
print(is_valid_gs1("6291041500213"))
```

**Output**

```text
3
True
```

---

### Entity Resolution: Matching and Merging

#### Matching Approaches

| Approach | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Deterministic (rule-based) | Records match if specified attributes are equal after standardization (for example tax ID plus country) | Fast, explainable, auditable | Misses records with missing or mistyped keys |
| Probabilistic (Fellegi-Sunter) | Weights each attribute comparison by how much it favors a match versus a non-match, then sums | Handles partial agreement and missing data in a principled way | Needs training data or estimation of parameters |
| Fuzzy string similarity | Edit-distance and token-based measures on names and addresses | Tolerates typos and word-order changes | Threshold tuning, language effects |
| Machine-learning classification | A supervised model scores candidate pairs using many similarity features | Learns from steward decisions, adapts | Needs labeled data, drift monitoring, explainability work |
| Graph-based and collective resolution | Use relationships (shared addresses, bank accounts, parents) to infer matches | Resolves ambiguous pairs through context | Computationally heavier, harder to explain |
| Reference-data-anchored matching | Match records to an external authority (a business registry or commercial identifier) instead of to each other | Strong anchor, consistent hierarchy | Coverage gaps, licensing cost |

#### Blocking

Comparing every pair of $n$ records costs $\binom{n}{2} = \frac{n(n-1)}{2}$ comparisons, which is infeasible at scale. For $n = 1{,}000{,}000$ records that is about $5 \times 10^{11}$ pairs. *Blocking* partitions records using cheap keys (for example the first three characters of a normalized name plus postal code prefix, or a phonetic code) and compares only within blocks. If records are split into $b$ equally sized blocks, comparisons fall to roughly $b \cdot \binom{n/b}{2} \approx \frac{n^2}{2b}$. With $b = 10{,}000$ blocks, that is about $5 \times 10^{7}$ comparisons, a 10,000-fold reduction. Blocking can miss true matches that fall into different blocks, so production systems use several blocking passes with different keys and take the union of candidate pairs.

#### Probabilistic Scoring (Fellegi-Sunter)

For each compared field $k$, define $m_k = P(\text{agree} \mid \text{same entity})$ and $u_k = P(\text{agree} \mid \text{different entities})$. The log-likelihood weight when field $k$ agrees is $\log_2(m_k/u_k)$, and when it disagrees is $\log_2\big((1-m_k)/(1-u_k)\big)$. The pair score is the sum:

$$S = \sum_{k} w_k, \quad w_k = \begin{cases}\log_2\dfrac{m_k}{u_k} & \text{agree} \\[2mm] \log_2\dfrac{1-m_k}{1-u_k} & \text{disagree}\end{cases}$$

Two thresholds split outcomes: above the upper threshold the pair is a *match*, below the lower threshold a *non-match*, and in between a *possible match* sent to a steward.

**Example: Scoring a Candidate Supplier Pair**

| Field | $m$ | $u$ | Result | Weight |
| --- | --- | --- | --- | --- |
| Normalized legal name | 0.95 | 0.01 | Agree | $\log_2(0.95/0.01) \approx 6.57$ |
| Postal code | 0.90 | 0.02 | Agree | $\log_2(0.90/0.02) \approx 5.49$ |
| Tax ID | 0.80 | 0.001 | Missing in one record | 0 (neutral) |
| Country | 0.99 | 0.20 | Agree | $\log_2(0.99/0.20) \approx 2.31$ |
| Phone | 0.70 | 0.01 | Disagree | $\log_2(0.30/0.99) \approx -1.72$ |

$$S = 6.57 + 5.49 + 0 + 2.31 - 1.72 = 12.65$$

With thresholds of 15 (match) and 5 (non-match), 12.65 falls in the review band and goes to a steward. The $m$ and $u$ values here are illustrative. In practice they are estimated from data, for instance with an expectation-maximization procedure, and they vary by field, country and data source. Treating fields as conditionally independent, as the formula does, can overstate confidence when fields are correlated (for example postal code and city).

**Example: Name Similarity and Candidate Scoring (Python)**

```python
import re
from difflib import SequenceMatcher

LEGAL_FORMS = {"gmbh", "ltd", "llc", "inc", "sa", "bv", "ag", "co", "corp", "limited"}

def normalize(name: str) -> str:
    s = re.sub(r"[^\w\s]", " ", name.lower())
    tokens = [t for t in s.split() if t not in LEGAL_FORMS]
    return " ".join(tokens)

def token_jaccard(a: str, b: str) -> float:
    ta, tb = set(a.split()), set(b.split())
    return len(ta & tb) / len(ta | tb) if ta | tb else 0.0

def name_similarity(a: str, b: str) -> float:
    na, nb = normalize(a), normalize(b)
    seq = SequenceMatcher(None, na, nb).ratio()
    return 0.5 * seq + 0.5 * token_jaccard(na, nb)

pairs = [
    ("Northwind Precision Components GmbH", "Northwind Precision Components G.m.b.H."),
    ("Northwind Precision Components GmbH", "North Wind Precision Comp. Ltd"),
    ("Northwind Precision Components GmbH", "Acme Fasteners LLC"),
]
for a, b in pairs:
    print(f"{name_similarity(a, b):.2f}  {b}")
```

**Output** (approximate; exact values can vary slightly with library versions)

```text
1.00  Northwind Precision Components G.m.b.H.
0.62  North Wind Precision Comp. Ltd
0.11  Acme Fasteners LLC
```

The normalizer strips punctuation but cannot recognize that "G.m.b.H." tokenizes to separate letters, so a production normalizer handles legal forms with pattern rules before tokenizing. The example is a teaching sketch, not a production matcher.

#### Match Quality Metrics

Using a labeled sample of record pairs, with $TP$ true matches found, $FP$ false matches, and $FN$ missed matches:

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall} = \frac{TP}{TP + FN}, \qquad F_1 = \frac{2PR}{P + R}$$

The cost of the two error types differs. A false merge (combining two different suppliers) can misdirect payments or hide risk, and is usually harder to undo than a missed match (leaving a duplicate), so thresholds for automatic merging are typically set conservatively and borderline pairs are sent to stewards.

**Example: Threshold Trade-Off**

A labeled sample has 1,000 true duplicate pairs. At a loose threshold the matcher returns 950 true matches and 150 false matches. At a strict threshold it returns 800 true matches and 10 false matches.

| Threshold | $TP$ | $FP$ | $FN$ | Precision | Recall | $F_1$ |
| --- | --- | --- | --- | --- | --- | --- |
| Loose | 950 | 150 | 50 | 0.864 | 0.950 | 0.905 |
| Strict | 800 | 10 | 200 | 0.988 | 0.800 | 0.884 |

The strict setting is preferable for automatic merging because false merges are costly, while the loose setting suits a candidate list for steward review.

#### Survivorship

Survivorship decides each golden attribute's value when sources disagree.

| Rule | Logic | Typical Use |
| --- | --- | --- |
| Source priority (trusted source) | Prefer a ranked list of sources per attribute | Legal name from business registry, payment terms from ERP |
| Most recent | Take the latest updated value | Contact details, phone |
| Most frequent | Take the value held by most sources | Descriptive attributes |
| Most complete | Prefer non-empty or more detailed values | Addresses |
| Aggregation | Combine values from all sources | Multiple identifiers, certifications |
| Validated over unvalidated | Prefer values that passed external validation | Bank accounts, tax IDs |
| Steward override | Manual value locked against automatic change | Disputed or regulated data |

```yaml
survivorship:
  entity: supplier
  attributes:
    legalName:
      rule: trusted_source
      order: [BUSINESS_REGISTRY, ERP-EU, ERP-NA, S2P]
    paymentTerms:
      rule: most_recent
      sources: [ERP-EU, ERP-NA]
    bankAccounts:
      rule: validated_only
      require: [bank_verification_passed]
    identifiers:
      rule: aggregate
    phone:
      rule: most_recent_validated
  stewardOverride: lock_until_reviewed
```

Rule syntax is illustrative, and each product has its own configuration model.

#### Merge Safety: Unmerge and Auditability

Merges must be reversible, since incorrect merges are discovered later. A standard design keeps all source records and cross-reference links intact and treats the golden record as a *derived* object that can be recomputed. An *unmerge* removes a source record from a cluster and recomputes both resulting golden records, preserving transaction history under the correct identity.

---

### Data Quality Management

#### Quality Dimensions and Rules

| Dimension | Definition | Supplier Example | Item Example |
| --- | --- | --- | --- |
| Completeness | Required values are present | Tax ID and remit-to address filled | Dimensions and weight populated |
| Uniqueness | No unintended duplicates | One golden record per legal entity | One record per GTIN |
| Validity | Values conform to format and domain | Valid IBAN checksum | Unit code from approved list |
| Accuracy | Values reflect reality | Bank account belongs to the supplier | Weight matches measured weight |
| Consistency | Values agree across systems | Same payment terms in ERP and S2P | Same unit conversions in WMS and ERP |
| Timeliness | Values are current enough | Certificate not expired | Lead time updated in the last quarter |
| Integrity | Relationships resolve | Every item-source link points to an active supplier | Every BOM component exists |

A completeness score for a record set of $N$ records and $R$ required attributes:

$$\text{Completeness} = \frac{\sum_{i=1}^{N}\sum_{j=1}^{R} \mathbb{1}[a_{ij}\ \text{populated and valid}]}{N \cdot R}$$

**Example: Quality Rules (SQL)**

```sql
-- Completeness: active suppliers missing required attributes
SELECT golden_id
FROM supplier
WHERE status = 'ACTIVE'
  AND (tax_id IS NULL OR remit_country IS NULL OR payment_terms IS NULL);

-- Uniqueness: same tax ID and country on different golden records
SELECT tax_id, country, COUNT(*) AS n, STRING_AGG(golden_id, ',') AS ids
FROM supplier_identifier
WHERE id_type = 'VAT'
GROUP BY tax_id, country
HAVING COUNT(DISTINCT golden_id) > 1;

-- Integrity: item-source links pointing to inactive suppliers
SELECT i.item_id, i.supplier_id
FROM item_source i
JOIN supplier s ON s.golden_id = i.supplier_id
WHERE s.status <> 'ACTIVE';

-- Consistency: conflicting base unit across systems
SELECT item_id
FROM item_system_attribute
GROUP BY item_id
HAVING COUNT(DISTINCT base_uom) > 1;

-- Timeliness: expired certificates on active suppliers
SELECT c.supplier_id, c.cert_type, c.expiry_date
FROM supplier_certification c
JOIN supplier s ON s.golden_id = c.supplier_id
WHERE s.status = 'ACTIVE' AND c.expiry_date < CURRENT_DATE;
```

**Example: Cost of Poor Quality for Item Data**

A distribution center ships 400,000 cartons per year. Suppose 2% of items have item weights wrong by more than 10%, affecting 8,000 cartons per year, and each mis-rated carton incurs an average freight billing correction of $4.50 and 6 minutes of labor at $30 per hour ($3.00). The annual cost is

$$8000 \times (4.50 + 3.00) = \$60{,}000$$

before counting service failures. The numbers are illustrative, but the structure (affected volume × cost per defect) is the standard way to build a business case for data quality work.

#### Quality Monitoring

| Component | Description |
| --- | --- |
| Rule library | Versioned, owned quality rules per domain |
| Scorecards | Rule pass rates by domain, source system and business unit |
| Thresholds and alerts | Escalation when scores fall below targets |
| Issue management | Ticketing with root-cause categories and owners |
| Remediation | Source-system fixes first, hub-level corrections second |
| Trend analysis | Detects regressions after releases or mergers |

Fixing data only in the hub while the source keeps producing the same defect creates a recurring workload. Root-cause fixes at the source or in the creation workflow are the durable remedy.

---

### Data Governance

#### Roles

| Role | Responsibility |
| --- | --- |
| Executive sponsor | Funding, priority and cross-functional alignment |
| Data governance council | Policies, standards, escalation, domain prioritization |
| Data owner (domain) | Accountable for the domain's quality, definitions and access policy |
| Data steward | Day-to-day resolution of issues, approvals and rule maintenance |
| Data custodian (IT) | Technical operation, security and platform maintenance |
| Data architect | Models, standards, integration patterns |
| Data consumer | Reports defects, follows usage policies |
| Business process owner | Aligns process steps with data ownership |

#### Responsibility Matrix (RACI Example)

| Activity | Data Owner | Steward | Custodian | Governance Council |
| --- | --- | --- | --- | --- |
| Define attribute standard | A | R | C | I |
| Approve new supplier | A | R | I | I |
| Change survivorship rule | A | R | C | C |
| Operate matching engine | I | C | R | I |
| Resolve possible-match queue | I | R | I | I |
| Set quality thresholds | A | R | C | C |
| Grant access to bank data | A | C | R | I |

(R = responsible, A = accountable, C = consulted, I = informed.)

#### Policies and Standards

- **Data definitions and attribute standards:** each attribute has a definition, format, allowed values, owner and criticality classification.
- **Creation and change policies:** who may request, who approves, required evidence and turnaround targets.
- **Retention and archival:** legal and business retention periods, deactivation rules.
- **Access and privacy:** role-based access, field-level masking for sensitive attributes (bank accounts, personal contact data), alignment with applicable privacy regulation.
- **Change management for reference data:** versioned releases with notification to consumers.
- **Data sharing agreements:** terms for data exchanged with partners and external providers.

#### Governance Maturity

| Level | Characteristics |
| --- | --- |
| Ad hoc | Data managed locally per system, no common definitions |
| Repeatable | Some domain owners, basic quality checks, manual reconciliation |
| Defined | Enterprise standards, stewardship roles, MDM platform for priority domains |
| Managed | Quality measured and tied to business KPIs, automated workflows |
| Optimized | Continuous improvement, proactive quality, governance embedded in processes and products |

Maturity model names and levels vary across published frameworks, and this table is a generic simplification.

---

### Integration and Distribution

#### Ingestion and Publication Patterns

| Pattern | Description | Typical Use |
| --- | --- | --- |
| Batch (ETL or ELT) | Periodic bulk extract and load | Initial loads, nightly synchronization, legacy sources |
| Change data capture (CDC) | Capture database changes as events | Low-latency synchronization without modifying source applications |
| API (REST, GraphQL, OData) | Request-response for create, read, update | Onboarding workflows, lookups by consuming systems |
| Event streaming | Publish change events to subscribers | Near-real-time distribution to many consumers |
| Message queue | Reliable asynchronous delivery | Point-to-point guaranteed delivery |
| Data virtualization | Query-time federation across sources | Registry-style views |
| Partner network and EDI | Exchange master data with trading partners (for example catalogs, party data) | Item synchronization, supplier self-registration |

**Example: Master Data Change Event**

```json
{
  "eventType": "mdm.supplier.updated",
  "eventId": "7b21a0c8-3d1e-4f0a-8c55-91a5d7e2b304",
  "occurredAt": "2026-11-07T07:21:44Z",
  "entity": { "type": "SUPPLIER", "goldenId": "SUP-0001842", "version": 17 },
  "changes": [
    { "attribute": "paymentTerms", "old": "NET30", "new": "NET45", "source": "ERP-EU", "rule": "MOST_RECENT" }
  ],
  "schemaVersion": "1.1"
}
```

Consumers deduplicate on `eventId` and apply changes in `version` order per entity, so that a late or repeated message does not overwrite newer data.

#### Distribution Design Rules

- **Idempotent consumers:** repeated events produce the same end state.
- **Ordering per entity:** partition streams by golden ID so that updates for one entity are processed in order.
- **Contract-based schemas:** versioned and backward-compatible, with a registry and compatibility checks.
- **Reconciliation:** periodic comparison of hub and subscriber state to detect missed updates.
- **Subscriber-specific mapping:** each consumer receives the attributes and codes it needs, translated through governed mapping tables.
- **Write-back with conflict control:** in coexistence designs, define precedence (hub versus source), field-level ownership and loop prevention so that a change does not echo endlessly between systems.

**Example: Conflict Detection with Optimistic Versioning (SQL)**

```sql
UPDATE supplier_golden
SET payment_terms = :new_terms,
    version = version + 1,
    updated_at = now()
WHERE golden_id = :id
  AND version = :expected_version;
-- 0 rows updated means another change was applied first: re-read, re-evaluate survivorship, retry or route to a steward.
```

---

### Supply Chain Master Data Domains in Depth

#### Supplier Master Data

| Attribute Group | Examples | Quality Priority |
| --- | --- | --- |
| Legal identity | Legal name, registration number, tax ID, legal form, country | Very high |
| Hierarchy | Parent, ultimate parent, ownership percentage | High |
| Sites and addresses | Ordering, remit-to, manufacturing, shipping locations | High |
| Banking | Account numbers, bank identifiers, verification status | Very high (fraud sensitivity) |
| Commercial | Payment terms, currency, incoterms, minimum order | Medium |
| Compliance | Sanctions screening status, certifications, audit results | High |
| Classification | Commodity categories, diversity or sustainability classifications | Medium |
| Capability and capacity | Processes, equipment, declared capacity | Medium |
| Risk | Financial, geopolitical, cyber, ESG scores | High |
| Relationship (tier) | Upstream suppliers by item or commodity, with provenance | High for critical items |

**Supplier bank detail control:** account numbers should be validated for format, verified through an independent channel at creation and change, held under dual approval, and compared against other suppliers to detect shared accounts, which can indicate fraud or a duplicate (though legitimate cases such as shared-service centers or factoring exist).

#### Item and Product Master Data

| Attribute Group | Examples | Consumers |
| --- | --- | --- |
| Identification | Internal item number, GTIN, manufacturer part number, supplier part numbers | All systems |
| Description and classification | Short and long text, category, UNSPSC or GS1 GPC code | Catalog, spend analysis |
| Physical attributes | Dimensions, weight, volume, stackability, hazard class | WMS, TMS, OMS |
| Units and packaging | Base unit, conversion factors, pack hierarchy | All systems |
| Planning parameters | Lead time, lot size, safety stock policy, shelf life | Planning, ERP |
| Procurement | Approved suppliers, source priority, price conditions | S2P, ERP |
| Manufacturing | BOM, routing, yield, scrap | MES, ERP |
| Regulatory and trade | HS code, country of origin, dangerous goods data, certifications | TMS, customs, compliance |
| Quality | Inspection plan, specification, characteristics | Quality management, MES |
| Lifecycle | Introduction, change and end-of-life dates, revision | PLM, planning |

Dimensions and weights deserve special mention because they drive cartonization, pallet building, freight rating and slotting. Measurement at receiving, compared automatically to master values with an exception tolerance, keeps the data honest.

**Example: Dimensional Weight Impact of a Master Data Error**

An item master lists a carton as 40 × 30 × 25 cm (30,000 cm³) but the real carton is 60 × 40 × 30 cm (72,000 cm³). With a dimensional divisor of 5,000 cm³ per kg, volumetric weight is 6 kg in the master versus $72000 / 5000 = 14.4$ kg in reality. A shipment of 100 cartons is rated at 600 kg instead of 1,440 kg. If the carrier bills on actual measured values at $2.00 per kg, the shipper's estimate understates cost by $(1440 - 600) \times 2.00 = \$1{,}680$ for that shipment, and the carrier invoice appears to carry an unexplained surcharge. Divisors and rating rules vary by carrier and contract.

#### Location and Partner Master Data

GLN-based identification gives each location a globally unique ID that partners can reference in EDI and event messages. Master data should carry the *role* (ship-from, ship-to, bill-to, dock) and *operating attributes* (calendar, cut-off times, receiving constraints), because order promising, appointment scheduling and routing depend on them.

#### Reference Data Management

Reference data is the controlled vocabulary behind master data.

| Reference Data | Standard or Source | Notes |
| --- | --- | --- |
| Country and region | ISO 3166 | Version changes occasionally |
| Currency | ISO 4217 | Includes minor-unit digits |
| Units of measure | UN/ECE Recommendation 20, UCUM or internal list | Map between internal and external codes |
| Language | ISO 639 | Locale handling |
| Product classification | UNSPSC, GS1 GPC, eCl@ss, HS | Multiple taxonomies often coexist |
| Incoterms | ICC Incoterms 2020 | Rule list and meaning |
| Time zones | IANA tz database | Daylight-saving rules change over time |

Reference data changes should be released as versioned sets with effective dates and a mapping table per consuming system, so that a code change does not silently break integrations.

---

### Tiered Supply Chain Implications

#### Identity Across Organizations

Each company assigns its own supplier and item numbers, so partners need shared keys.

| Identifier | Scope | Use |
| --- | --- | --- |
| Tax or VAT number | Jurisdiction | Entity matching and compliance |
| D-U-N-S Number | Commercial registry | Corporate hierarchy, risk data |
| LEI | Financial legal entities | Legal entity identification |
| GLN | Party or location | Partner and location references in messages |
| GTIN | Trade item | Item identification across partners |
| Manufacturer part number | Manufacturer | Component identification |
| Internal numbers (ERP vendor ID, material number) | Single organization | Transactions inside that organization |

A *crosswalk* maps a partner's identifiers to internal golden IDs so that incoming documents are resolved without relying on names. For items, the crosswalk links the focal company's material number to supplier part numbers and GTINs, which allows an ASN or certificate from a Tier-1 to be tied to the correct internal item.

#### Modeling Tier Relationships

Tier is *relative to a chosen focal company and product*, so it should be derived by graph traversal, not stored as a fixed supplier attribute. The same legal entity can be Tier-1 for one component and Tier-3 for another.

| Attribute of a Supplier-to-Supplier Link | Purpose |
| --- | --- |
| Customer party, supplier party | Direction of supply |
| Item or commodity supplied | Link scope (a relationship is rarely uniform across all items) |
| Evidence source | Declared by supplier, observed in transactions, inferred from third-party data, regulatory disclosure |
| Confidence | Weight used by downstream risk and traceability analytics |
| Validity period | Relationships change, so every link has start and end dates |
| Site level | Which supplier site and which customer site |

**Example: Link Confidence by Evidence Type (illustrative scale)**

| Evidence Type | Example Confidence | Rationale |
| --- | --- | --- |
| Observed in own transactions | 1.00 | Direct record of purchase |
| Declared and attested by supplier | 0.80 | Self-reported, contractually attested |
| Declared, not attested | 0.60 | Self-reported only |
| Third-party inferred (multiple sources agree) | 0.50 | Algorithmic inference |
| Third-party inferred (single source) | 0.35 | Weaker corroboration |

The numeric scale is an organizational convention, not a standard. When confidence is propagated along a multi-hop path, a conservative choice is to take the minimum link confidence, while an independence-based estimate multiplies link confidences, which decays quickly with depth. For a path with links of 1.00, 0.80 and 0.50, the minimum is 0.50 and the product is 0.40.

**Example: Tier Traversal with Cycle Protection (PostgreSQL syntax)**

```sql
WITH RECURSIVE tiers AS (
    SELECT r.supplier_id,
           1 AS tier,
           ARRAY[r.supplier_id] AS path,
           r.confidence
    FROM supplier_link r
    WHERE r.customer_id = 'FOCAL-001'
      AND r.item_group = 'BRAKE-CASTINGS'
      AND r.valid_to IS NULL
  UNION ALL
    SELECT r.supplier_id,
           t.tier + 1,
           t.path || r.supplier_id,
           LEAST(t.confidence, r.confidence)
    FROM tiers t
    JOIN supplier_link r ON r.customer_id = t.supplier_id
    WHERE r.valid_to IS NULL
      AND r.item_group IN ('CASTING-HOUSING', 'INGOT-ALLOY')
      AND NOT r.supplier_id = ANY(t.path)
      AND t.tier < 5
)
SELECT tier, COUNT(DISTINCT supplier_id) AS suppliers, ROUND(AVG(confidence)::numeric, 2) AS avg_confidence
FROM tiers
GROUP BY tier
ORDER BY tier;
```

Item-group filters in the recursive step must reflect the real bill-of-materials logic: a Tier-2 link is only relevant if the Tier-2 item feeds the Tier-1 item. A production design joins to BOM or item-source data and does not rely on hard-coded group names. Recursive syntax varies across database engines, and very deep or dense networks are often handled in a graph database.

#### Coverage and Completeness at Depth

Master data completeness decreases with tier depth. Reporting should state coverage explicitly:

$$V_n = \frac{|S_n^{mapped}|}{|S_n^{total}|}$$

where $|S_n^{total}|$ is usually unknown and has to be estimated. [Inference: coverage values at deeper tiers are estimates, and are best reported as ranges or with stated assumptions.]

#### Shared and Federated Master Data Models

| Model | Description | Considerations |
| --- | --- | --- |
| Bilateral crosswalks | Each pair of partners maps identifiers directly | Quadratic growth with partner count |
| Neutral identifier standard | All partners reference GS1 or other open identifiers | Linear growth, depends on adoption |
| Shared registry or network | A third-party hub holds party and item data accessible to participants | Governance, cost and trust issues |
| Data pools and global data synchronization | Suppliers publish item data to a pool, and trading partners subscribe (for example through the GS1 Global Data Synchronization Network) | Strong in retail and healthcare, less so for industrial components |
| Federated MDM | Each organization keeps its own MDM and exchanges golden-record snapshots by agreement | Aligns with data sovereignty, requires agreed schemas |

With $n$ partners, bilateral mapping needs up to $\frac{n(n-1)}{2}$ crosswalks, whereas a neutral standard needs $n$ mappings (each partner to the standard). For 20 partners that is 190 versus 20.

#### Confidentiality in Tier Data

Suppliers may be reluctant to reveal their own suppliers, prices or capacities. Architectures typically share the minimum necessary fields, scope partner access to the partner's own transactions and items, and allow suppliers to attest relationships without exposing commercial terms. Data-sharing agreements should state permitted uses, retention and liability for inaccurate declarations.

---

### Technology Landscape

#### Platform Capability Checklist

| Capability | Description |
| --- | --- |
| Multi-domain modeling | Flexible entities, attributes, relationships and hierarchies across domains |
| Matching and merging | Configurable deterministic, probabilistic and ML-based matching with unmerge support |
| Survivorship | Attribute-level, rule-based, with lineage |
| Workflow | Visual approval flows, SLAs, escalations, delegation |
| Data quality | Profiling, validation, standardization, enrichment, monitoring |
| Hierarchy and graph management | Versioned hierarchies, relationship modeling, traversal queries |
| Integration | Batch, API, events, CDC, partner network connectors |
| Security | Role- and attribute-based access, field-level masking, audit logging |
| Stewardship interface | Queues, side-by-side comparison, bulk actions |
| Scalability | Volume, throughput, concurrent users |
| Deployment | Cloud, hybrid, on-premises, multi-region support |
| Metadata and lineage | Integration with data catalogs and lineage tools |

#### Build Versus Buy

| Option | Strengths | Trade-offs |
| --- | --- | --- |
| Commercial MDM platform | Mature matching, workflow, stewardship tooling | License cost, configuration effort, vendor dependence |
| ERP-embedded master data governance | Tight integration with the ERP's data model | Strongest for that ERP's objects, weaker for cross-ERP and non-ERP domains |
| Open-source components | Flexibility, cost control | Assembly and support effort |
| Custom build on data platform | Fit to unique needs | Long-term maintenance, need for specialized skills |
| Managed or data-as-a-service | Fast reference data and enrichment | Data licensing and dependency on provider coverage |

Representative products change with acquisitions and rebranding, so verify current offerings. The market includes dedicated MDM vendors, ERP vendors' governance products, data-integration and data-quality vendors, and open-source entity-resolution libraries.

#### Storage Choices

| Need | Typical Approach |
| --- | --- |
| Golden record store | Relational or document database with versioning |
| Candidate search and fuzzy lookup | Search index (inverted index, n-gram or phonetic keys) |
| Relationship and tier traversal | Graph store or recursive relational queries |
| History and audit | Append-only change log, slowly changing dimension patterns |
| Analytics | Replicated into lakehouse or warehouse with conformed dimensions |
| Large-scale batch matching | Distributed compute framework with blocking and partitioning |

---

### Metrics and Business Case

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Duplicate rate | $\dfrac{\text{records in duplicate clusters} - \text{clusters}}{\text{total records}}$ | Share of redundant records |
| Golden record coverage | $\dfrac{\text{source records linked to a golden ID}}{\text{total source records}}$ | Progress of consolidation |
| Rule pass rate | $\dfrac{\text{records passing rule}}{\text{records evaluated}}$ | Per-rule data quality |
| Completeness score | See quality section | Population of required attributes |
| Steward queue age | Median or 90th-percentile time in review queue | Stewardship capacity |
| Onboarding cycle time | Request date to approval date | Process speed |
| First-time-right rate | $\dfrac{\text{requests approved without rework}}{\text{requests submitted}}$ | Quality at creation |
| Auto-match rate | $\dfrac{\text{pairs resolved automatically}}{\text{pairs scored}}$ | Automation level |
| Downstream defect rate | Defects attributable to master data per 1,000 transactions | Business impact |
| Publication latency | Time from approval to availability in consumers | Distribution speed |

**Example: Duplicate Rate**

A supplier base has 12,000 source records. Matching groups them into 9,500 clusters (distinct real-world entities). The number of redundant records is $12000 - 9500 = 2500$, so the duplicate rate is $2500 / 12000 \approx 20.8\%$. Roughly one in five records is redundant, which fragments spend and complicates risk, contract compliance and payment control.

**Example: Spend Fragmentation**

A category's $10,000,000 annual spend is spread across 5 records of one corporate group: $4.0M, $2.5M, $1.8M, $1.2M and $0.5M. Without consolidation, no single record shows more than 40% of the spend, and tiered pricing thresholds (for example a volume rebate at $6M) are missed. Consolidated to the ultimate parent, the group is a single $10M relationship. The effect on negotiation depends on contract terms and market structure.

**Business Case Elements:** reduced duplicate payments and fraud exposure, lower manual rework and exception handling, faster onboarding, fewer shipping and invoicing errors, better spend leverage, improved audit and compliance posture, faster response to recalls and disruptions. Benefits should be tied to measured baseline defect volumes with conservative assumptions.

---

### Security, Privacy and Compliance

| Concern | Practice |
| --- | --- |
| Access control | Role-based and attribute-based controls by domain, entity type and attribute sensitivity |
| Segregation of duties | Requester, approver and bank-detail verifier are different people |
| Auditability | Immutable record of who changed what, when, why and from which source |
| Sensitive data | Field-level encryption or masking for bank details and personal data |
| Privacy | Contact persons and sole-proprietor suppliers may be personal data. Apply lawful basis, minimization, retention limits and subject-rights processes as applicable |
| Fraud prevention | Bank-change verification, shared-account detection, anomaly alerts on rapid master data changes |
| Sanctions and watchlist screening | Screening at creation and on an ongoing basis against current lists |
| Cross-border transfer | Regional hosting and transfer controls where regulations require |
| Partner access | Scoped, time-limited credentials for supplier self-service |

Regulations and sanctions lists change, so verify current requirements per jurisdiction.

---

### Implementation Approach

#### Phased Roadmap

| Phase | Focus | Representative Deliverables |
| --- | --- | --- |
| 1. Strategy and governance | Domain prioritization, ownership, policies, business case | Governance charter, data owner assignments, quality baseline |
| 2. Assessment | Profiling of sources, duplicate and quality estimates, process mapping | Profiling report, source inventory, target data model |
| 3. Foundation | Platform setup, reference data, canonical model, integration backbone | Hub environment, canonical schemas, crosswalk tables |
| 4. First domain (for example supplier) | Cleansing, matching, golden record, onboarding workflow | Golden records, stewardship queue, publication to ERP and S2P |
| 5. Expansion | Additional domains (item, location, customer), more sources | Domain rollouts, hierarchies, quality dashboards |
| 6. Extended network | Partner synchronization, sub-tier relationships, external data enrichment | Crosswalks, tier link model, partner portals |
| 7. Optimization | Automation, ML matching, proactive quality, continuous improvement | Auto-match rate gains, reduced steward effort |

#### Initial Load and Cutover

1. Profile each source: record counts, completeness, duplicate estimates, code distributions.
2. Define the canonical model and mapping from every source, including code translation tables.
3. Cleanse and standardize, then run matching in several passes with increasing tolerance.
4. Review a statistically meaningful sample of auto-merged and possible-match pairs, and calibrate thresholds.
5. Assign golden IDs and load cross-references. Keep source keys unchanged in operational systems.
6. Publish golden data to consumers in a staged order (read-only first, then write-back or enforcement).
7. Reconcile counts and referential integrity, then run in parallel with the legacy process for at least one business cycle.
8. Switch creation and change workflows to the hub, with decommissioning of local creation paths.

#### Sizing Stewardship Effort

If a load of 12,000 records produces 1,800 candidate pairs in the review band and a steward resolves about 40 pairs per hour, the effort is $1800 / 40 = 45$ hours, plus time for exception categories that need research. Review-band volume depends on thresholds, so threshold calibration directly sets human workload. Ongoing volume should be estimated from the monthly creation and change rate.

#### Selection Criteria

- Fit with the domain mix: multi-domain versus supplier-only or product-only.
- Matching quality and transparency: configurable rules, explainable scores, unmerge capability.
- Workflow and stewardship usability, because stewards use it daily.
- Integration with the ERP, S2P, PLM and execution landscape, including event and API support.
- Hierarchy and graph capabilities needed for tier modeling.
- Scalability for record volume and publication throughput.
- External data and registry connectors for enrichment.
- Governance features: lineage, audit, policy enforcement.
- Total cost of ownership: licensing, data subscriptions, integration and operating effort.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Starting with technology and no governance | New hub with the same inconsistent data and unclear accountability | Establish owners, policies and stewardship before or alongside platform deployment |
| Boiling the ocean (all domains at once) | Long time to value, fatigue | Start with a high-value domain and expand in waves |
| Cleansing without fixing creation processes | Data degrades again | Enforce validation and duplicate checks in onboarding workflows |
| Aggressive auto-merge thresholds | False merges, wrong payments or lost traceability | Conservative thresholds, steward review, reversible merges |
| Treating the ERP vendor ID as the entity identity | Fragmented view across systems and entities | Golden ID with crosswalk and ultimate-parent hierarchy |
| Storing tier as a fixed supplier attribute | Wrong tier for multi-product suppliers | Derive tier from item-level relationship graph |
| Ignoring effective dating | Historical reports use the wrong structure | Validity dates on hierarchies and relationships |
| No survivorship lineage | Disputes about data origin cannot be settled | Record source, rule and timestamp per attribute |
| Bi-directional sync without conflict rules | Update loops, lost changes | Field-level ownership, version checks, loop suppression |
| Under-resourced stewardship | Growing review queues, stale data | Capacity planning, threshold tuning, automation of routine cases |
| Poor unit-of-measure governance | Orders and shipments off by large factors | Controlled conversion tables and validation |
| Ignoring privacy in partner and contact data | Regulatory exposure | Classification, minimization, retention rules |
| Quality metrics without business linkage | Low executive support | Tie metrics to defects, cost and service outcomes |
| Over-reliance on external data without validation | Propagating provider errors or stale information | Confidence scoring, cross-checks, refresh policies |

---

### Emerging Directions

- **Machine learning for entity resolution:** supervised and active-learning matchers, embedding-based similarity for names and descriptions, and language-model-assisted record linkage. [Inference: accuracy gains over well-tuned rule-based matching depend on data and language coverage, and outputs need measurement against labeled samples.]
- **Knowledge graphs:** representing parties, items, locations and relationships as a graph to support multi-tier traversal, impact analysis and semantic search.
- **Data products and data mesh alignment:** domain-owned master data published as governed products with contracts and service levels, with a federated governance layer. [Inference: adoption patterns vary, and central MDM capabilities such as matching are often retained as shared services.]
- **Generative AI assistance:** drafting attribute descriptions, classifying items to taxonomies, proposing match decisions and answering questions about data. [Inference: model outputs require validation against rules and reference data, because they can be fluent but wrong.]
- **Real-time and event-driven MDM:** continuous publication and validation at the point of creation instead of batch consolidation.
- **Verifiable credentials and digital identity for organizations:** cryptographically verifiable legal-entity identifiers and attestations. [Speculation: scale of adoption in supply chain onboarding is uncertain.]
- **Product data for regulation and sustainability:** structured attributes for material composition, origin and carbon footprint, linked to digital product passport initiatives. [Inference: scope and timelines depend on product-specific regulations still being defined.]
- **Autonomous data quality:** anomaly detection and automated remediation proposals for routine issues, with human approval for high-impact changes.

---

**Key Points**

- MDM creates a governed, shared view of suppliers, items, locations and their relationships, so that ERP, S2P, SRM, planning and execution systems and trading partners use the same facts.
- Architecture style (registry, consolidation, coexistence, centralized) should be chosen per domain based on how data is created, how much source change is feasible and what the business needs most.
- Entity resolution combines standardization, blocking, scoring and survivorship, with conservative automatic merges, steward review of borderline pairs and reversible merges.
- Data quality is managed through explicit dimensions, owned rules, scorecards and source-level root-cause fixes, and duplicates are best prevented at creation.
- Governance (owners, stewards, policies, audit) determines whether the platform's output stays trustworthy.
- In tiered chains, tier is a derived, product-specific property of a relationship graph. Links need evidence, confidence and validity dates, and shared open identifiers (GLN, GTIN, LEI, tax ID) keep cross-organization integration tractable.

**Conclusion**

Master data management is the foundation that lets every other supply chain system agree on what it is talking about. Its technical core is a pipeline of standardization, matching, survivorship and publication, wrapped in governance that assigns accountability and measures quality. Its architectural choices determine how invasive it is and how quickly it pays back. In multi-tier supply chains, the discipline extends beyond attributes to relationships: modeling who supplies whom, for which items, with what evidence, and keeping that picture current across organizations that each run their own systems. Organizations that treat master data as a managed enterprise asset, with clear ownership, creation-time controls and measurable quality, reduce errors and fraud exposure, accelerate onboarding and planning, and gain the traceability and visibility needed to manage supply chain risk.

**Related Topics**

- Entity resolution algorithms and record linkage evaluation
- Data governance operating models and maturity assessment
- Reference data management and taxonomy governance (UNSPSC, GS1 GPC, eCl@ss)
- Supplier information management and onboarding workflows
- Product information management (PIM) and PLM integration
- GS1 standards: GTIN, GLN, SSCC, GDSN and EPCIS
- Data quality engineering and observability
- Graph databases and knowledge graphs for supply networks
- Data catalogs, lineage and metadata management
- Event-driven integration and change data capture
- Data contracts, schema registries and data products
- Privacy, retention and cross-border data governance
- Multi-tier supply chain mapping and confidence scoring
- Machine learning for classification and matching in master data
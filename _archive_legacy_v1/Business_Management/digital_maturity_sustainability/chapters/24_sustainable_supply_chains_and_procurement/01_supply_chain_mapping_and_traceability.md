## Supply Chain Mapping and Traceability


Supply chain mapping and traceability are the foundational data capabilities of sustainable procurement. **Mapping** builds a structured model of who supplies what, from where, and through which intermediaries. **Traceability** follows specific materials, lots, or products through that network over time. Together they let an organization measure value-chain emissions, meet due diligence obligations, verify sustainability claims, and respond to disruptions with evidence instead of assumptions.

### Core Definitions and Scope

| Term | Definition | Typical Output |
| --- | --- | --- |
| Supply chain mapping | Identifying and documenting entities (companies, facilities, plots) and the relationships between them across tiers | Network graph, supplier register, tier diagram |
| Traceability | The ability to follow the movement of an item through specified stages of production, processing, and distribution (ISO 22005 and GS1 Global Traceability Standard define it in these terms) | Event history per lot or product |
| Tracking | Following an item forward from origin to destination (downstream) | Shipment and custody history |
| Tracing | Identifying the origin and history of an item backward from a point in the chain (upstream) | Provenance record |
| Visibility | The degree to which an organization can see data about its supply network | Coverage metrics |
| Transparency | The degree to which that information is disclosed to stakeholders | Public supplier lists, reports |
| Chain of custody | Documented, auditable control of an item or claim as it changes hands | Certification records, transaction certificates |
| Provenance | Verified origin and history of a product or material | Origin attestations, geolocation data |

**Key Points**

- Mapping is a **structural** capability (the network model). Traceability is a **temporal and physical** capability (what moved, when, and in what quantity).
- Mapping depth (how many tiers) and traceability granularity (batch, lot, plot, serial item) are independent design choices.
- Both rely on stable identifiers, shared data standards, and verification. A map or trace record without verification is a claim, not evidence.

### Why It Matters for Digital Maturity and Sustainability

- **Emissions accounting:** Under the GHG Protocol Corporate Value Chain (Scope 3) Standard, purchased goods and services (Category 1) and upstream activities frequently dominate a company's footprint. Primary supplier data requires knowing who the suppliers are.
- **Due diligence:** Human rights, environmental, and deforestation regimes expect risk-based identification of impacts through the value chain. The OECD Due Diligence Guidance for Responsible Business Conduct expresses this as six steps: embed responsible conduct in policies, identify and assess impacts, cease/prevent/mitigate, track results, communicate, and provide for remediation.
- **Claims integrity:** Statements such as "deforestation-free," "recycled content," or "fair trade" require evidence linking claims to physical or accounted-for volumes.
- **Resilience:** Sub-tier concentration, single-source dependencies, and geographic hazards are invisible without a map.
- **Circularity:** Digital Product Passports and recycled-content verification depend on material-level traceability.

**Digital maturity of mapping and traceability** (a pragmatic model, not a formal standard [Inference]):

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Ad hoc | Spreadsheets, Tier 1 only, supplier self-declared, no identifiers |
| 2 | Defined | Central supplier master data, standard questionnaires, partial Tier 2 for priority categories |
| 3 | Integrated | ERP/PLM-linked bill of materials, standard identifiers (LEI, GLN), facility geolocation, risk overlays |
| 4 | Data-driven | Graph-based map, event-based lot traceability (e.g., EPCIS), continuous monitoring, verification (audits, satellite, reconciliation) |
| 5 | Ecosystem | Interoperable data sharing with partners, verifiable credentials, predictive risk analytics, product-level passports |

### Anatomy of a Supply Chain Map

A map is a directed graph. **Nodes** are entities or locations. **Edges** are supply relationships carrying product, volume, and period attributes. By convention, **Tier 0** is the focal company, **Tier 1** its direct suppliers, **Tier 2** their suppliers, and so on to the point of raw material origin.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 440" width="960" height="440" role="img" aria-labelledby="sc-title">
<title id="sc-title">Multi-Tier Supply Chain Map (svg_diagram)</title>
<rect width="960" height="440" fill="#ffffff" stroke="#cbd5e1" />
<text x="480" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#0f172a">Multi-Tier Supply Chain Map (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" font-weight="bold" fill="#475569" text-anchor="middle">
<text x="80" y="62">Tier 4 (origin)</text>
<text x="240" y="62">Tier 3</text>
<text x="400" y="62">Tier 2</text>
<text x="560" y="62">Tier 1</text>
<text x="720" y="62">Tier 0 (focal)</text>
<text x="880" y="62">Market</text>
</g>
<g stroke="#334155" stroke-width="1.5" fill="none" marker-end="url(#arr)">
<line x1="140" y1="115" x2="178" y2="160" />
<line x1="140" y1="185" x2="178" y2="170" />
<line x1="300" y1="165" x2="338" y2="165" />
<line x1="460" y1="165" x2="498" y2="215" />
<line x1="300" y1="275" x2="338" y2="275" />
<line x1="460" y1="275" x2="498" y2="235" />
<line x1="620" y1="225" x2="658" y2="275" />
<line x1="620" y1="345" x2="658" y2="295" />
<line x1="780" y1="285" x2="818" y2="285" />
<line x1="460" y1="345" x2="498" y2="345" stroke-dasharray="5,4" stroke="#94a3b8" />
</g>
<g font-family="sans-serif" text-anchor="middle" fill="#0f172a">
<rect x="20" y="90" width="120" height="50" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="80" y="112" font-size="12">Farm Coop A</text><text x="80" y="128" font-size="10" fill="#475569">geolocated</text>
<rect x="20" y="160" width="120" height="50" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="80" y="182" font-size="12">Farm Coop B</text><text x="80" y="198" font-size="10" fill="#475569">no plot data</text>
<rect x="180" y="140" width="120" height="50" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="240" y="162" font-size="12">Trader X</text><text x="240" y="178" font-size="10" fill="#475569">aggregator</text>
<rect x="180" y="250" width="120" height="50" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="240" y="272" font-size="12">Palm Mill R</text><text x="240" y="288" font-size="10" fill="#475569">no geolocation</text>
<rect x="340" y="140" width="120" height="50" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="400" y="162" font-size="12">Processor P</text><text x="400" y="178" font-size="10" fill="#475569">transformation</text>
<rect x="340" y="250" width="120" height="50" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="400" y="272" font-size="12">Refinery F</text><text x="400" y="288" font-size="10" fill="#475569">transformation</text>
<rect x="340" y="320" width="120" height="50" rx="6" fill="#f1f5f9" stroke="#64748b" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="400" y="342" font-size="11">Unmapped sub-tier</text><text x="400" y="358" font-size="10" fill="#475569">data gap</text>
<rect x="500" y="200" width="120" height="50" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="560" y="222" font-size="12">Manufacturer M</text><text x="560" y="238" font-size="10" fill="#475569">sole-path node</text>
<rect x="500" y="320" width="120" height="50" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="560" y="342" font-size="12">Packaging Co</text><text x="560" y="358" font-size="10" fill="#475569">Tier 2 unmapped</text>
<rect x="660" y="260" width="120" height="50" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="720" y="282" font-size="13" font-weight="bold">BrandCo</text><text x="720" y="298" font-size="10" fill="#475569">focal company</text>
<rect x="820" y="260" width="120" height="50" rx="6" fill="#f1f5f9" stroke="#475569" stroke-width="1.5" />
<text x="880" y="282" font-size="12">Retail / Customers</text><text x="880" y="298" font-size="10" fill="#475569">downstream</text>
</g>
<rect x="20" y="392" width="920" height="36" rx="6" fill="#f8fafc" stroke="#cbd5e1" />
<text x="480" y="414" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#334155">Solid border = documented node. Dashed border = data gap. Traceability events (shipping, receiving, transformation) travel along each edge.</text>
</svg>

#### Node Types and Core Attributes

| Node Type | Examples | Key Attributes |
| --- | --- | --- |
| Legal entity | Supplier company, trader, parent group | Legal name, registration number, LEI/DUNS, ownership |
| Facility | Factory, mill, smelter, warehouse | GLN, coordinates, country, sector code, certifications |
| Production unit | Farm plot, mine, forest concession | Polygon geometry, area, commodity, production year |
| Product/material | Raw material, intermediate, finished good | GTIN, material specification, HS code, composition |
| Logistics unit | Pallet, container, vessel | SSCC, container number, port (UN/LOCODE) |

#### Edge Attributes

Capture at minimum: supplier ID, buyer ID, product or material, HS code, volume and unit, period, relationship type (manufacturer, trader, agent, subcontractor), evidence source, confidence level, and last-verified date.

#### Persistent Identifiers

| Identifier | Scope | Notes |
| --- | --- | --- |
| LEI (ISO 17442) | Legal entity | Global, free to look up, mostly large and financial entities |
| DUNS | Legal entity and site | Commercial, widely used in procurement |
| GLN (GS1) | Party or physical location | Interoperates with GS1 event data |
| GTIN (GS1) | Trade item | Product-level identity |
| SSCC (GS1) | Logistics unit | Pallet and shipment tracking |
| HS code | Product classification | Customs and trade-data linkage |
| UN/LOCODE | Trade location | Ports and inland terminals |
| Geolocation polygon | Production plot | Required in regimes such as the EU Deforestation Regulation |

### Mapping Methodology

```mermaid
flowchart TD
    A["Define scope: products, commodities, regions"] --> B["Extract Tier 1 from ERP and AP vendor master"]
    B --> C["Decompose BOM and recipes into materials"]
    C --> D["Request sub-tier disclosure from suppliers"]
    D --> E["Enrich with trade, customs, certification and third-party data"]
    E --> F["Resolve entities and assign identifiers"]
    F --> G["Geolocate facilities and sourcing plots"]
    G --> H["Overlay risk: country, commodity, sector, impact"]
    H --> I{"Gaps or high risk?"}
    I -- Yes --> J["Prioritize: deep-dive, audit, satellite, engagement"]
    J --> D
    I -- No --> K["Publish map to procurement, sustainability and reporting"]
    K --> L["Continuous refresh and event-based traceability"]
    L --> H
```

1. **Scope and materiality.** Select product lines, commodities, and regions using spend, emissions contribution, and inherent risk (e.g., forest-risk commodities, minerals from conflict-affected areas, high-labor-intensity sectors). Mapping everything at once is rarely feasible, so staged scoping is standard practice.
2. **Tier 1 baseline.** Extract suppliers from the ERP, accounts payable, and procurement systems. Deduplicate vendor records and link them to legal entities.
3. **Material decomposition.** Use the bill of materials (BOM) or recipe to identify which inputs sit behind each product, since sub-tier relationships are driven by materials rather than by vendors.
4. **Supplier disclosure.** Request sub-tier names, sites, and sourcing countries through standardized templates or platforms. Disclosure quality varies widely, so treat it as a claim to be corroborated.
5. **Data enrichment.** Combine supplier declarations with customs and bill-of-lading data, corporate ownership registries, certification databases, sanctions and watchlists, and commercial supply chain intelligence providers.
6. **Entity resolution.** Merge records that refer to the same real-world entity (see the code example in a later section).
7. **Geolocation.** Assign coordinates to facilities and polygons to production plots.
8. **Risk overlay.** Join the map to country, sector, commodity, and facility-level risk indices.
9. **Verification and prioritization.** Direct audits, satellite analysis, and supplier engagement to nodes with high risk and low data confidence.
10. **Maintenance.** Maps decay as suppliers change, so set a refresh cadence and event triggers (new supplier onboarding, sourcing change, incident).

#### Mapping Approaches Compared

| Approach | Strengths | Limitations |
| --- | --- | --- |
| Supplier self-disclosure | Direct, includes non-public relationships | Inconsistent, burdens suppliers, hard to verify |
| Trade and customs data | Independent, volume-based | Coverage varies by country; typically shows only consignor and consignee, not full chains |
| Third-party supply chain databases | Fast breadth, entity-linked | Inferred relationships, uneven quality [Inference] |
| Industry collaborative platforms | Shared cost, common templates | Governance and confidentiality complexity |
| Certification and chain-of-custody records | Audited, standardized | Covers only certified volumes |
| Remote sensing and geospatial analysis | Verifies land use and plot boundaries | Does not identify commercial relationships |
| ML-based inference over documents and web data | Scales discovery | Needs human validation; false links possible [Inference] |

#### Entity Resolution Example

Supplier names appear in many variants. Normalizing before matching reduces duplicates:

**Example**

```python
import re
from difflib import SequenceMatcher

LEGAL_SUFFIXES = r"\b(ltd|limited|llc|inc|gmbh|sa|bv|co|corp|corporation|pte|pvt)\b"

def normalize(name: str) -> str:
    name = name.lower()
    name = re.sub(r"[^\w\s]", " ", name)
    name = re.sub(LEGAL_SUFFIXES, " ", name)
    return " ".join(name.split())

def similarity(a: str, b: str) -> float:
    return SequenceMatcher(None, normalize(a), normalize(b)).ratio()

print(normalize("Acme Palm Oil Co., Ltd."))
print(similarity("Acme Palm Oil Co., Ltd.", "ACME PALM OIL LIMITED"))
```

**Output**

```text
acme palm oil
1.0
```

Production systems typically combine blocking (comparing only plausible candidates), fuzzy matching, address and coordinate proximity, and authoritative identifiers (LEI, DUNS, tax ID), with human review of borderline matches. Match thresholds should be tuned against a labeled sample.

### Traceability Models

Traceability systems differ in how strictly physical material is linked to a sustainability claim.

| Model | How It Works | Physical Link | Typical Use |
| --- | --- | --- | --- |
| Identity preserved | Certified material is kept from a single identified source and never mixed | Full | High-assurance claims, single-origin products |
| Segregation | Certified material from multiple sources is kept apart from non-certified material | Certified-only, source may be pooled | Certified supply with pooled origins |
| Mass balance | Certified and non-certified material may be mixed, and bookkeeping ensures that sold certified volume does not exceed certified input | Accounting only | Commodities with commingled processing (e.g., palm, cocoa, cotton, bio-based chemicals) |
| Book and claim | Certificates or credits are traded separately from physical goods | None | Market-support mechanisms where physical segregation is impractical |

Specific standards define these models differently (RSPO, FSC, ISCC, Better Cotton, Fairtrade, and others), so confirm the exact rules of the relevant scheme.

#### Mass Balance Accounting

Within a defined accounting period and site, certified output claims are limited by certified input adjusted for conversion yield:

$$B_t = B_{t-1} + \eta \, Q^{cert}_{in,t} - Q^{cert}_{out,t}, \qquad B_t \ge 0$$

where $B_t$ is the certified balance at the end of period $t$, $\eta$ is the conversion (yield) factor, $Q^{cert}_{in,t}$ is certified input, and $Q^{cert}_{out,t}$ is certified output sold with a claim.

**Example**

A processor receives 100 t of certified beans in a period and the conversion factor is $\eta=0.8$. The certified credit is $0.8 \times 100 = 80$ t of product. If it sells 70 t as certified, then $B_t = 0 + 80 - 70 = 10$ t carries forward, subject to the scheme's balance expiry rules.

#### Plausibility Checks Against Fraud

Reconciliation compares claimed volumes against physical capacity. For a set of plots $P$ supplying a lot:

$$\sum_{p \in P} V_p \le \sum_{p \in P} A_p \cdot Y^{max}_p$$

where $V_p$ is volume attributed to plot $p$, $A_p$ is its area, and $Y^{max}_p$ is a defensible maximum yield per unit area for the crop and region. A violation flags possible laundering of uncertified or illegal material through a compliant plot.

### Data Standards and Technical Architecture

#### GS1 Standards for Event-Based Traceability

- **GTIN, GLN, SSCC:** Identify products, parties and locations, and logistics units.
- **GS1 Digital Link:** Expresses identifiers as web URIs, so a single code can resolve to product, lot, and sustainability information, for example `https://id.example.com/01/09506000134352/10/LOT-2026-001` (identifiers illustrative).
- **EPCIS 2.0 (ISO/IEC 19987) and the Core Business Vocabulary (ISO/IEC 19988):** Record supply chain events describing what happened, when, where, and why. Event types include `ObjectEvent`, `AggregationEvent`, `TransactionEvent`, and `TransformationEvent`. Version 2.0 adds JSON/JSON-LD bindings, sensor data, and certification information.

**Example**

A processor records a transformation (cocoa beans to cocoa mass) and then a shipment. Identifiers are illustrative:

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-03-01T10:00:00Z",
  "epcisBody": {
    "eventList": [
      {
        "type": "TransformationEvent",
        "eventTime": "2026-03-01T08:30:00Z",
        "eventTimeZoneOffset": "+00:00",
        "inputQuantityList": [
          { "epcClass": "urn:epc:class:lgtin:4012345.012345.BEANS-2026-014", "quantity": 1000, "uom": "KGM" }
        ],
        "outputQuantityList": [
          { "epcClass": "urn:epc:class:lgtin:4012345.067890.MASS-2026-007", "quantity": 800, "uom": "KGM" }
        ],
        "bizStep": "commissioning",
        "readPoint": { "id": "urn:epc:id:sgln:4012345.00001.0" }
      },
      {
        "type": "ObjectEvent",
        "eventTime": "2026-03-02T14:00:00Z",
        "eventTimeZoneOffset": "+00:00",
        "epcList": ["urn:epc:id:sscc:4012345.1234567890"],
        "action": "OBSERVE",
        "bizStep": "shipping",
        "disposition": "in_transit",
        "readPoint": { "id": "urn:epc:id:sgln:4012345.00001.0" },
        "bizTransactionList": [
          { "type": "po", "bizTransaction": "urn:epcglobal:cbv:bt:4012345000016:PO-88231" }
        ]
      }
    ]
  }
}
```

Field names and vocabulary values follow the EPCIS 2.0 and CBV specifications, but conformance should be validated against the current schema before production use.

#### UN/CEFACT Transparency Protocol (UNTP)

UNTP is an open specification for sharing verifiable sustainability and provenance data across supply chains. It defines credential types such as the Digital Product Passport, Digital Conformity Credential, Digital Facility Record, and Digital Traceability Event, built on W3C Verifiable Credentials and decentralized identifiers. Since the specification is still evolving, check the current version before adopting it [Unverified].

#### Product Carbon Footprint Exchange

The WBCSD PACT (Partnership for Carbon Transparency) Pathfinder Framework and its data exchange specification standardize how product-level carbon footprints are calculated and passed between companies. The product footprint accumulates along the supply chain:

$$PCF_{product} = \sum_{k} m_k \cdot PCF_{input,k} + E_{process}$$

where $m_k$ is the mass or quantity of input $k$ per unit of product, $PCF_{input,k}$ is the supplier-reported footprint of that input, and $E_{process}$ is the process emissions of the focal step. This is why mapping matters: without knowing the inputs and their suppliers, primary data cannot be requested or aggregated.

#### Reference Architecture

| Layer | Function | Typical Technologies |
| --- | --- | --- |
| Capture | Collect events and attributes at source | Barcode/QR/RFID scanning, WMS/MES/ERP integration, mobile apps for farm and mill data, IoT sensors |
| Identification | Assign and resolve persistent IDs | GS1 identifiers, LEI/DUNS crosswalk, GS1 Digital Link resolver |
| Event store | Persist immutable traceability events | EPCIS repositories, append-only event tables |
| Relationship graph | Model entities and supply links | Graph database (e.g., Neo4j), relational tables with recursive queries |
| Geospatial | Store and analyze plots and facilities | PostGIS, GeoJSON, remote sensing pipelines |
| Integration | Exchange data with partners and regulators | REST/GraphQL APIs, EPCIS capture/query interfaces, EDI |
| Trust | Verify authenticity and integrity | Digital signatures, verifiable credentials, optionally a distributed ledger |
| Analytics | Risk scoring, KPIs, scenario analysis | Data warehouse, ML models, dashboards |
| Governance | Access control, consent, retention | Role-based access, data-sharing agreements, audit logs |

```mermaid
sequenceDiagram
    participant P as Producer
    participant T as Trader
    participant X as Processor
    participant B as Brand
    participant R as Shared Event Repository
    P->>R: Commissioning event (lot, plot IDs, harvest date)
    P->>T: Ship lot with digital link
    T->>R: Receiving and shipping events
    T->>X: Ship lot with digital link
    X->>R: Receiving and transformation events (input and output lots)
    X->>B: Ship product with digital link
    B->>R: Query upstream events for product lot
    R-->>B: Linked chain of events and plot geolocations
```

#### Role and Limits of Distributed Ledgers

A distributed ledger can provide tamper-evident, shared event logs among parties that do not trust a single operator. It does not verify that the physical world matches the record (the "garbage in, garbage out" or oracle problem), so it complements, and does not replace, audits, sensors, reconciliation, and strong identity. For many use cases a signed-event repository with open standards achieves the same integrity goals at lower complexity [Inference].

### Practical Examples

#### Example 1: Tier Assignment, Coverage, and Sole-Path Detection

This script builds a small multi-tier graph with `networkx`, assigns tiers, computes geolocation coverage, finds nodes whose removal disconnects part of the network, and traces upstream.

**Example**

```python
import networkx as nx

focal = "BrandCo"

# Edge direction: supplier -> buyer
supply_edges = [
    ("Farm Coop A", "Trader X"),
    ("Farm Coop B", "Trader X"),
    ("Trader X", "Processor P"),
    ("Processor P", "Manufacturer M"),
    ("Palm Mill R", "Refinery F"),
    ("Refinery F", "Manufacturer M"),
    ("Manufacturer M", "BrandCo"),
    ("Packaging Co", "BrandCo"),
]
geolocated = {"Farm Coop A", "Trader X", "Processor P",
              "Manufacturer M", "Refinery F", "Packaging Co"}

G = nx.DiGraph(supply_edges)

# 1. Tier assignment: BFS from the focal company over reversed edges
tier_of = nx.single_source_shortest_path_length(G.reverse(), focal)
by_tier = {}
for node, tier in tier_of.items():
    if node != focal:
        by_tier.setdefault(tier, []).append(node)
for tier in sorted(by_tier):
    print(f"Tier {tier}: {sorted(by_tier[tier])}")

# 2. Geolocation coverage across all suppliers
suppliers = [n for n in G.nodes if n != focal]
coverage = len(geolocated & set(suppliers)) / len(suppliers)
print(f"Geolocation coverage: {coverage:.1%}")

# 3. Sole-path nodes (articulation points of the undirected graph)
sole_path = sorted(set(nx.articulation_points(G.to_undirected())) - {focal})
print(f"Sole-path nodes: {sole_path}")

# 4. Upstream trace for one intermediate
print(f"Upstream of Manufacturer M: {sorted(nx.ancestors(G, 'Manufacturer M'))}")
```

**Output**

```text
Tier 1: ['Manufacturer M', 'Packaging Co']
Tier 2: ['Processor P', 'Refinery F']
Tier 3: ['Palm Mill R', 'Trader X']
Tier 4: ['Farm Coop A', 'Farm Coop B']
Geolocation coverage: 75.0%
Sole-path nodes: ['Manufacturer M', 'Processor P', 'Refinery F', 'Trader X']
Upstream of Manufacturer M: ['Farm Coop A', 'Farm Coop B', 'Palm Mill R', 'Processor P', 'Refinery F', 'Trader X']
```

Articulation points identify structural chokepoints in the recorded graph. Real analysis should also weigh volume share and the availability of alternative suppliers.

#### Example 2: Graph Query for Risk Exposure

In a graph database such as Neo4j, variable-length path queries find every facility within six hops upstream of a focal company that sits in a high-risk country:

**Example**

```cypher
MATCH path = (s:Facility)-[:SUPPLIES*1..6]->(f:Company {name: "BrandCo"})
WHERE s.country IN $high_risk_countries
  AND (s.geolocated = false OR s.verified = false)
RETURN s.name AS facility,
       s.country AS country,
       length(path) AS tier
ORDER BY tier, facility;
```

This returns a prioritized verification worklist, combining a risk filter with a data-confidence filter.

#### Example 3: Coverage and Risk Metrics

**Tier coverage** for tier $k$:

$$C_k = \frac{S_k^{mapped}}{S_k^{total}}$$

**Spend-weighted coverage** across suppliers $i$ with spend $s_i$ and indicator $m_i \in \{0,1\}$ for mapped status:

$$C^{spend} = \frac{\sum_i s_i m_i}{\sum_i s_i}$$

**Volume traced to origin**:

$$TR = \frac{V_{traced}}{V_{total}}$$

**Weighted supplier risk score** with risk dimensions $j$ (country, sector, commodity, governance, incident history), weights $w_j$ where $\sum_j w_j = 1$, and scores $r_{ij}\in[0,1]$:

$$R_i = \sum_j w_j \, r_{ij}$$

**Residual risk** after controls, with control effectiveness $c_i \in [0,1]$:

$$R_i^{residual} = R_i \cdot (1 - c_i)$$

Weights and scales are organization-specific design choices and should be documented and periodically recalibrated.

#### Example 4: Regulatory Data Requirements for Deforestation-Free Commodities

The EU Deforestation Regulation (Regulation (EU) 2023/1115) covers cattle, cocoa, coffee, oil palm, rubber, soya, and wood, plus certain derived products. Operators must collect geolocation of production plots, apply a 31 December 2020 deforestation cut-off date, assess and mitigate risk, and submit due diligence statements through the EU information system. Plots larger than 4 hectares require polygon geometry, while smaller plots may use a single point.

On timing, the main obligations for most operators and traders apply from 30 December 2026, with a later start of 30 June 2027 for certain micro and small operators, and the Commission was required to complete a simplification review by 30 April 2026. Confirm the outcome of that review and any subsequent delegated or implementing acts before finalizing compliance data models. [vinciworks](https://vinciworks.com/?p=36558)

A minimal plot record for such a regime might be:

```json
{
  "plotId": "PLOT-GH-004821",
  "commodity": "cocoa",
  "countryOfProduction": "GH",
  "areaHectares": 3.2,
  "geometry": { "type": "Point", "coordinates": [-1.6244, 6.6885] },
  "productionDate": "2026-02-10",
  "producerId": "FARMER-77120",
  "evidence": ["land-title-ref-2231", "satellite-check-2026-03"]
}
```

Personal data about smallholders (names, locations) engages privacy law such as GDPR, so apply data minimization, purpose limitation, and access controls.

### Regulatory and Standards Landscape

Dates and scope change frequently, so verify current text and timing from primary sources.

| Instrument | Relevance to Mapping and Traceability |
| --- | --- |
| EU Deforestation Regulation (EU) 2023/1115 | Plot-level geolocation and due diligence for forest-risk commodities |
| CSRD and ESRS (value chain disclosures, e.g., ESRS S2, E1) | Disclosure of value chain impacts, risks, and emissions; scope and timing subject to the EU Omnibus simplification process [Unverified] |
| EU Corporate Sustainability Due Diligence Directive (EU) 2024/1760 | Risk-based due diligence across chains of activities; scope and timing being revised through the Omnibus process [Unverified] |
| German Supply Chain Due Diligence Act (LkSG) | Risk analysis of direct and, where substantiated knowledge exists, indirect suppliers |
| EU Forced Labour Regulation (EU) 2024/3015 | Product ban linked to forced labour; applies from late 2027 (verify) |
| US Uyghur Forced Labor Prevention Act | Rebuttable presumption on goods linked to the Xinjiang region; requires origin evidence |
| EU Conflict Minerals Regulation (EU) 2017/821 and US Dodd-Frank Section 1502 | Smelter and refiner due diligence for tin, tantalum, tungsten, gold (3TG) |
| EU Battery Regulation (EU) 2023/1542 | Battery due diligence and battery passport, with passport obligations scheduled from February 2027 |
| EU Ecodesign for Sustainable Products Regulation (ESPR) | Digital Product Passport framework, rolled out through product-specific delegated acts |
| EU CBAM | Embedded emissions data for covered goods; definitive period starts in 2026 |
| US FDA Food Traceability Rule (FSMA Section 204) | Key Data Elements and Critical Tracking Events for listed foods; compliance date was extended (verify current date) |
| ISO 20400, ISO 22005 | Sustainable procurement guidance and traceability principles for feed and food chains |

### Verification Techniques

| Technique | What It Verifies | Limitation |
| --- | --- | --- |
| Documentary audit | Contracts, invoices, certificates, transaction records | Documents can be falsified |
| On-site audit | Facility existence, processes, labor conditions | Point-in-time; announced audits may be staged |
| Volume reconciliation | Input-output consistency, yield plausibility | Needs reliable conversion factors |
| Satellite and geospatial analysis | Land-cover change, plot boundaries, overlap with protected areas | No information on commercial relationships |
| Isotopic and DNA-based testing | Physical origin or material identity (e.g., tagged cotton, timber species) | Costly, limited to some materials |
| Cross-source triangulation | Consistency between self-reports, trade data, and certification data | Requires entity-resolved data |
| Grievance and worker-voice channels | Impacts not visible in documents | Dependent on trust and access |

### Challenges and Mitigations

| Challenge | Why It Occurs | Mitigation |
| --- | --- | --- |
| Sub-tier opacity | Suppliers regard sub-suppliers as confidential or do not know them | Contractual disclosure clauses, third-party attestation, privacy-preserving sharing |
| Commingling | Material pooled at aggregation points | Mass balance accounting, segregation where risk justifies it, collection-point mapping |
| Poor entity data | Name variants, missing IDs | Entity resolution, mandatory identifiers at onboarding |
| Supplier fatigue | Duplicate questionnaires from many buyers | Standard templates, shared platforms, capacity building |
| Smallholder inclusion | Low digital access and literacy | Cooperative-level aggregation, mobile and offline tools, cost sharing |
| Data trust | Self-reported data is easy to inflate | Verification, spot checks, anomaly detection |
| Interoperability | Proprietary formats | Open standards (EPCIS, UNTP, PACT), APIs |
| Data sovereignty and competition law | Fear of exposing commercial terms | Access tiers, data clean rooms, aggregation, legal review |
| Cost and complexity | Breadth of chains | Risk-based prioritization, phased rollout |
| Staleness | Networks change continuously | Event-driven updates, refresh SLAs |

### Implementation Roadmap

| Phase | Focus | Representative Deliverables |
| --- | --- | --- |
| 0. Foundation | Governance, scope, policy | Steering group, sourcing policy, materiality assessment, data ownership model |
| 1. Baseline | Tier 1 map | Clean supplier master, identifiers, risk screening of Tier 1 |
| 2. Deepen | Priority commodities to origin | Sub-tier mapping, geolocation, supplier data-sharing agreements |
| 3. Trace | Lot-level event capture | EPCIS or equivalent, traceability model selection, reconciliation controls |
| 4. Verify and automate | Assurance and analytics | Satellite checks, anomaly detection, dashboards, third-party assurance |
| 5. Share | Ecosystem interoperability | Verifiable credentials, passports, regulator and customer interfaces |

**Governance roles** commonly include procurement (owner of supplier relationships), sustainability (risk and impact methodology), legal and compliance (regulatory interpretation), IT and data (platform and integration), and internal audit or assurance (control testing).

**Core KPIs:**

- Tier coverage $C_k$ and spend-weighted coverage $C^{spend}$
- Share of volume traced to origin $TR$
- Share of facilities and plots geolocated and verified
- Percentage of suppliers with persistent identifiers
- Median data age and refresh compliance
- Number of high-risk nodes with completed verification
- Time to trace a product lot upstream (hours or days)

### Best Practices and Common Pitfalls

**Best Practices**

- Start from risk and regulation, not from a desire to map everything.
- Use persistent, standard identifiers from the start so data can be linked and shared.
- Record the evidence source and confidence for every node and edge.
- Separate declared data from verified data in the model.
- Design for data minimization and confidentiality, and use contractual data-sharing terms.
- Test traceability with mock recalls or trace exercises, measuring time and completeness.
- Pair mapping with action: engagement, capability building, and sourcing decisions.

**Common Pitfalls**

- Treating a one-time supplier survey as a living map.
- Equating a certificate with traceability to origin.
- Mapping entities but not facilities or plots, which loses the geospatial layer that environmental regimes require.
- Over-relying on blockchain or software tooling without controlling input data quality.
- Ignoring non-material flows such as subcontracted processing, which hide steps in the chain.
- Failing to resource supplier support, so data quality degrades at the tiers where risk is highest.

**Conclusion**

Supply chain mapping provides the structural model of a value chain, while traceability supplies the event-level evidence of what moved through it. Mature programs integrate persistent identifiers, graph-based network models, standardized event data, geospatial verification, and risk-based prioritization. The goal is a continuously maintained, verifiable evidence base that supports emissions accounting, regulatory due diligence, and credible sustainability claims, rather than a static diagram.

**Related Topics**

- Scope 3 Category 1 Data Collection and Supplier Engagement
- Sustainable Procurement Criteria and Supplier Scorecards
- Human Rights and Environmental Due Diligence Processes
- Digital Product Passports and Product Carbon Footprints
- Chain-of-Custody Certification Schemes
- Geospatial and Remote Sensing for Land-Use Monitoring
- Supply Chain Risk Analytics and Scenario Planning
- Data Sharing Agreements and Privacy-Preserving Collaboration
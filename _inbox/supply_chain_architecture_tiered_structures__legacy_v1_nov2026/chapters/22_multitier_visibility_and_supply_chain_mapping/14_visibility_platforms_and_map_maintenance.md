## Visibility Platforms and Map Maintenance


### Scope and Definitions

A **supply chain map** is a structured model of the entities (legal entities and sites), products and materials, and relationships (who supplies what to whom, in what share) that make up a multitier supply network. **Multitier visibility** is the ability to see that map beyond Tier 1, down to Tier 2, Tier 3, and raw-material origin.

A **visibility platform** is the software and data infrastructure that builds, stores, enriches, analyses, and shares the map. It typically combines data ingestion, entity resolution, a graph or relational store, risk and concentration analytics, monitoring and alerting, supplier collaboration workflows, and access control.

**Map maintenance** is the continuous process of keeping the map accurate, complete, and fresh as the real network changes. A map is a snapshot of a moving system. Suppliers change, sourcing shifts, plants move, companies are acquired, and products are redesigned. Without maintenance, a map decays: edges become stale, identities drift, and analytics built on the map quietly become wrong while still looking authoritative.

Two ideas from related work are used throughout:

- **Look-through exposure** is the share of a product's supply that traces to each upstream entity at each tier, computed by propagating sourcing shares up the graph.
- **Entity resolution** is the process of determining which records refer to the same real-world legal entity or site, and linking entities to their ultimate parent.

This topic covers platform architecture and categories, standards and interoperability, the map data model, ingestion, maintenance mechanics and metrics, governance and security, selection criteria, and a worked example.

---

### Platform Reference Architecture

Most visibility platforms, whether bought or built, can be described by the same layers. Naming the layers helps compare products and plan integration.

1. **Source layer.** Internal systems (ERP, procure-to-pay, PLM, quality systems), supplier-provided data (portals, surveys, attestations), external data (trade and customs data, corporate registries, ownership databases, hazard and geospatial feeds, news and event feeds), and event streams (traceability events, data-space exchanges).
2. **Ingestion layer.** Connectors, APIs, file loaders, and event consumers, governed by data contracts that define schema, units, identifiers, and quality checks.
3. **Entity resolution and master data layer.** Normalisation, matching, golden records, identifier crosswalks, ownership linkage, and geocoding.
4. **Map store.** A graph (property graph or RDF) or relational model of entities, sites, products, and relationships, with provenance, confidence, and time dimensions.
5. **Analytics and monitoring layer.** Look-through exposure, concentration metrics, scenario analysis, risk scoring, change detection, and alert rules.
6. **Collaboration and workflow layer.** Supplier requests, attestations, issue tracking, approvals, and review queues.
7. **Consumption layer.** UI, dashboards, APIs, exports, and integrations to procurement, risk, compliance, and planning systems.
8. **Cross-cutting governance.** Identity and access control, field-level policies, audit logs, retention, encryption, and data-residency controls.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<title>Visibility Platform Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Visibility Platform Reference Architecture (svg_diagram)</text>
<line x1="18" y1="50" x2="18" y2="368" stroke="#555555" stroke-width="2" />
<polygon points="12,366 24,366 18,378" fill="#555555" />
<rect x="40" y="50" width="540" height="56" rx="6" fill="#e8f0fe" stroke="#1a73e8" stroke-width="2" />
<text x="310" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">1. Sources</text>
<text x="310" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ERP and P2P | Supplier portals | Trade and registry data | Event streams | Hazard and news feeds</text>
<rect x="40" y="116" width="540" height="44" rx="6" fill="#d2e3fc" stroke="#1a73e8" stroke-width="2" />
<text x="310" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111"><tspan font-weight="bold">2. Ingestion</tspan> (connectors, APIs, data contracts, quality gates)</text>
<rect x="40" y="170" width="540" height="44" rx="6" fill="#d2e3fc" stroke="#1a73e8" stroke-width="2" />
<text x="310" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111"><tspan font-weight="bold">3. Entity resolution and master data</tspan> (golden records, parents, sites)</text>
<rect x="40" y="224" width="540" height="44" rx="6" fill="#aecbfa" stroke="#1a73e8" stroke-width="2" />
<text x="310" y="251" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111"><tspan font-weight="bold">4. Map store</tspan> (graph, provenance, confidence, bitemporal)</text>
<rect x="40" y="278" width="540" height="44" rx="6" fill="#aecbfa" stroke="#1a73e8" stroke-width="2" />
<text x="310" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111"><tspan font-weight="bold">5. Analytics and monitoring</tspan> (look-through, concentration, alerts)</text>
<rect x="40" y="332" width="540" height="44" rx="6" fill="#fbbc04" stroke="#b06000" stroke-width="2" />
<text x="310" y="359" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111"><tspan font-weight="bold">6. Workflow and consumers</tspan> (procurement, risk, compliance, suppliers)</text>
<rect x="600" y="50" width="130" height="326" rx="6" fill="#fce8e6" stroke="#c5221f" stroke-width="2" />
<text x="665" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Governance</text>
<text x="665" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Access control</text>
<text x="665" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Field-level policy</text>
<text x="665" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Audit and lineage</text>
<text x="665" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Retention</text>
<text x="665" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Encryption</text>
<text x="380" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Data flows downward through layers; governance applies to every layer</text>
</svg>

---

### Platform Categories

Real products often blend several approaches, so the categories below describe design patterns more than vendors. The trade-offs are generalisations that vary by product and implementation [Inference].

| Category | Primary data source | Typical strengths | Typical limits |
| --- | --- | --- | --- |
| ERP and procure-to-pay derived | Internal purchasing and master data | Accurate on Tier 1 identity, spend, and volumes; already in use | Little or no sub-tier visibility; vendor master data often duplicated or dirty |
| Supplier-collaboration portals | Supplier self-reported surveys and attestations | Can reach beyond Tier 1; captures evidence and certifications | Depends on supplier participation; self-reported data goes stale; survey fatigue |
| Risk-intelligence and outside-in platforms | Third-party data: trade flows, registries, ownership, news, and inference | Broad coverage without supplier effort; fast monitoring of events | Inferred links vary in accuracy; limited to what is observable externally |
| Traceability and event platforms | Product and batch events (for example, EPCIS events) | Strong provenance at item or batch level; supports compliance evidence | Needs partner adoption of identifiers and event capture; effort concentrates on specific product flows |
| Data-space and federated approaches | Peer-to-peer exchange under agreed rules (for example, Catena-X) | Data stays with its owner; standardised semantics; fine-grained usage control | Onboarding complexity, especially for smaller firms; sector-specific coverage |
| Ledger-based provenance | Shared, append-only records | Tamper-evident history among participants | Does not fix bad input data; participation and integration cost [Inference] |
| In-house graph build | Any, assembled by the firm | Full control and tailoring | Build and maintenance cost; scarce skills; slow to reach broad external coverage |

A practical architecture usually combines an internal master-data core, an outside-in feed for breadth and monitoring, supplier-provided data for depth and evidence, and standardised event data where traceability is required.

---

### Standards and Interoperability

Interoperability determines how easily data moves between platforms, partners, and regulators, and how painful it is to switch tools.

#### Identifiers

- **Legal entity identifiers.** The ISO-standardised Legal Entity Identifier (LEI) and commercial identifiers such as DUNS-type numbers, plus national registration numbers, support entity resolution. No single identifier covers all suppliers, so platforms keep a **crosswalk** of identifiers per entity.
- **Location identifiers.** Standardised location identifiers (for example, GS1 Global Location Numbers) and geocoordinates identify sites.
- **Product identifiers.** Product, batch, and serial identifiers allow events to attach to specific items.

#### Event Data and Traceability

GS1's EPCIS (Electronic Product Code Information Services) describes what happened to which objects, when, where, and why. EPCIS 2.0, released in June 2022, added JSON and JSON-LD formats, a REST API, GS1 Digital Link URIs, and detailed sensor data, and the standard is also published as ISO/IEC 19987. EPCIS defines event types such as object, aggregation, transaction, transformation, and association events. The companion Core Business Vocabulary (CBV) standardises terms such as business steps and dispositions, so events from different partners mean the same thing. Event-based data supports map maintenance because it records real flows continuously rather than relying on periodic declarations. [dcvmn](https://dcvmn.org/wp-content/uploads/2022/07/4_gs1_2022-06-24_epcis_for_dcvmn.pdf)

#### Data Spaces

Data spaces let participants exchange data under their own policies without handing it to a central platform. Eclipse Tractus-X hosts the reference implementations used in Catena-X and several Manufacturing-X initiatives. Catena-X releases bundle specific Tractus-X releases. For example, the CX-Titan release combines the Tractus-X releases 25.12 and 26.03. Release names and versions change, so check current documentation before planning an integration. Reaching smaller suppliers is a stated challenge: scaling sovereign data exchange beyond large enterprises to include SMEs is described as one of the most relevant ambitions in Catena-X and Manufacturing-X, and adoption of a virtual connector (EDC-V) within Tractus-X depends on community contribution. This is relevant for map maintenance because deep-tier suppliers are often the smallest and least equipped. [Eclipse Tractus-X +2](https://projects.eclipse.org/projects/automotive.tractusx/governance)

#### Digital Product Passports

A digital product passport is a structured set of data linked to a specific product and reachable through a standardised identifier and data carrier such as a QR code, DataMatrix, RFID, or NFC. The EU's Ecodesign for Sustainable Products Regulation (Regulation (EU) 2024/1781) provides the legal basis for product passports. Which product groups are covered and when is set through product-specific delegated acts, so timelines should be confirmed per product group [Unverified for specific dates]. Where a platform aligns to open identifiers and event standards, it can reuse the same data for several regimes. [cleverence](https://www.cleverence.com/articles/business-blogs/digital-product-passports-preparing-your-operational-architecture-4827)

#### Other Useful Interfaces

- **Verifiable credentials** for supplier attestations that a recipient can check without contacting the issuer.
- **Open APIs and bulk export** in documented formats, to avoid lock-in.
- **Asset Administration Shell** and similar digital-twin metadata models in manufacturing contexts.

---

### The Map Data Model

#### Core Entities

- **Organisation:** a legal entity, with identifiers, jurisdiction, and ownership links.
- **Parent or group:** the ultimate controlling owner.
- **Site:** a facility with location, capabilities, and certifications.
- **Product, part, or material:** with identifiers and classification.
- **Process or capability:** a manufacturing or processing step.
- **Relationship (edge):** supplies, owns, operates, certifies, and similar.

#### Edge Attributes

A maintainable map stores more than "A supplies B." Useful edge attributes include:

- **Share or volume** of the buyer's input from the supplier, with unit and period.
- **Product or material scope** of the relationship.
- **Source and evidence** (document, attestation, trade record, inference rule).
- **Confidence** (a numeric or graded value).
- **Valid time** (when the relationship was true in the real world).
- **Transaction time** (when the platform recorded or changed it).
- **Verification date and verifier.**

#### Bitemporal Modelling

Two time dimensions matter. **Valid time** is when a fact was true in reality. **Transaction time** is when the platform learned it. Storing both allows "as-of" questions, for example "what did we believe about this supplier on the day we shipped this lot?" and supports correcting past errors without losing the history. This matters for audits, regulatory evidence, and incident post-mortems.

An illustrative edge record:

```json
{
  "edge_id": "E2",
  "type": "SUPPLIES",
  "from_entity": "ORG-F1",
  "to_entity": "ORG-A",
  "material": "module-substrate",
  "share_of_buyer_input": 0.90,
  "evidence": [
    {"kind": "supplier_attestation", "ref": "DOC-1182", "date": "2026-03-14"},
    {"kind": "trade_record", "ref": "BOL-55821", "date": "2026-02-02"}
  ],
  "confidence": 0.65,
  "valid_from": "2024-07-01",
  "valid_to": null,
  "recorded_at": "2026-03-15T09:30:00Z",
  "superseded_at": null,
  "last_verified": "2026-03-14",
  "verified_by": "steward:procurement-eu"
}
```

#### Competing Assertions and Provenance

When sources disagree, keep both assertions with their provenance and confidence, and compute a resolved view by explicit rules (source precedence, recency, confidence weighting). Overwriting the older value discards evidence and makes mistakes hard to trace. Every derived value (such as a parent roll-up) should link back to the facts that produced it.

---

### Ingestion and Integration Patterns

| Pattern | Use | Considerations |
| --- | --- | --- |
| Scheduled batch extract | ERP vendor and spend data, BOMs | Simple; latency of the batch interval; watch for schema drift |
| Change data capture | Near-real-time vendor master or BOM changes | Requires source-system support; reduces latency |
| API integration | Third-party data, supplier systems | Rate limits, authentication, versioning |
| Event streaming | Traceability events, alerts | Needs idempotency and ordering handling |
| Supplier portal and forms | Attestations, sub-tier declarations | Participation and data quality vary |
| Document ingestion | Certificates, contracts, audit reports | Extraction errors; needs human review for critical fields |
| Data-space connector | Federated exchange with partners | Onboarding, policy management, identity |

**Data contracts.** For each feed, define schema, units, identifier types, update frequency, and quality expectations, and reject or quarantine records that violate them. Detecting a schema or unit change at the boundary prevents silent corruption of the map.

**Quality gates.** Validate formats and ranges, check referential integrity (every edge endpoint exists), enforce share sums within tolerance, and flag outliers before data reaches the map store.

**AI-assisted extraction.** Language models and other machine learning can propose entities and relationships from unstructured sources such as filings, news, and certificates. Treat outputs as **candidate assertions** that must carry evidence pointers and confidence, and apply human review for high-criticality edges. Extraction errors, including fabricated relationships, are a known risk and should be measured against a labelled sample rather than assumed away [Inference].

---

### Entity Resolution and Master Data

Entity resolution is the foundation of the map. Duplicates understate concentration, and wrong merges overstate it.

#### Pipeline

1. **Normalise** names, addresses, and identifiers.
2. **Block** candidate pairs to avoid comparing every record with every other record.
3. **Score** pairs with deterministic keys (shared registration or legal entity identifiers) and probabilistic comparison of names, addresses, phone numbers, and domains. A common probabilistic framework is the Fellegi-Sunter model, which weighs agreement and disagreement across fields.
4. **Decide** using thresholds: auto-merge above a high threshold, send mid-range pairs to human review, reject below a low threshold.
5. **Create golden records** using survivorship rules (which source wins per field).
6. **Link** entities to ultimate parents and sites to entities.
7. **Retain lineage** so a bad merge can be undone ("unmerge") without losing downstream references.

Match quality is typically tracked with precision and recall against a labelled sample:

$$P = \frac{TP}{TP + FP}, \qquad R = \frac{TP}{TP + FN}$$

Where false merges are more damaging than missed matches (or the reverse), the thresholds should reflect that asymmetry.

#### Maintenance Aspects

Corporate structures change. Mergers, name changes, and spin-offs need to be propagated as **events on the entity**, with effective dates, so the roll-up to a parent reflects the right period.

---

### Map Maintenance

#### Why Maps Decay

- **Supplier churn:** suppliers are added, dropped, or re-qualified.
- **Sourcing shifts:** shares change with price, capacity, and disruptions.
- **Corporate events:** acquisitions, divestitures, name changes, insolvencies.
- **Site changes:** relocations, expansions, closures.
- **Product changes:** engineering changes alter the BOM and the inputs needed.
- **Source drift:** upstream data providers change coverage or definitions.
- **Human factors:** stale supplier contacts, one-time surveys never repeated.

#### A Simple Decay Model

Suppose each edge independently changes at rate $\lambda$ (per year). The probability that an edge verified $t$ years ago is still valid is:

$$P_{\text{valid}}(t) = e^{-\lambda t}$$

The probability it is stale is $1 - e^{-\lambda t}$. To keep the expected stale fraction at or below a tolerance $\epsilon$, the refresh interval is:

$$t^{*} = \frac{-\ln(1 - \epsilon)}{\lambda}$$

With an assumed $\lambda = 0.15$ per year and $\epsilon = 0.05$, $t^{*} \approx 0.342$ years, or about 125 days. The independence and constant-rate assumptions are simplifications [Inference]. Real change rates differ by tier, category, region, and criticality, and should be estimated from the firm's own history of verified changes.

#### Confidence Decay

Rather than a binary "fresh or stale," attach a confidence that decays with time since verification and is reset when the edge is re-verified:

$$c(t) = c_0 \cdot 0.5^{\,t / h}$$

Here $c_0$ is the confidence immediately after verification and $h$ is the half-life, which can differ by edge type or tier. Refresh rules then compare $c(t)$ with a threshold that depends on criticality, so critical edges are refreshed sooner.

#### Maintenance Triggers

| Trigger type | Examples |
| --- | --- |
| Scheduled | Attestation cycle by tier and criticality; periodic registry and ownership refresh |
| Event-driven | Acquisition or ownership change; sanctions or watch-list update; site incident; supplier insolvency; certificate expiry |
| Transactional | A purchase order or invoice to a vendor not in the map; a new part number in the BOM; an engineering change |
| Data-quality-driven | Confidence below threshold; conflicting sources; failed reconciliation; anomalous change in a feed |
| Process-driven | New product introduction; supplier onboarding or offboarding; sourcing decision |

#### Change Detection and Reconciliation

- **Spend-to-map reconciliation:** compare ERP spend by vendor against mapped Tier 1 suppliers. Spend to unmapped vendors indicates map leakage.
- **BOM-to-map reconciliation:** check that each part in a current BOM has at least one mapped source, and that engineering changes trigger map updates.
- **Trade-data cross-check:** compare declared sub-tier relationships with observed shipments where available. Coverage and naming consistency vary by country [Inference].
- **Snapshot diffing:** compare map versions to detect unexpected additions, disappearances, or share shifts, and review large jumps.
- **Anomaly detection:** flag supplier records that change identifiers, addresses, or ownership suddenly, which may indicate real change or data errors.
- **Event monitoring:** match news, filings, and hazard feeds to mapped entities and sites, with human triage to filter false positives.

#### Versioning and Release Management

Treat the map like a product with controlled releases:

1. **Stage** proposed changes in a working version.
2. **Validate** schema, referential integrity, reconciliation checks, and the impact on key metrics (for example, a large change in look-through concentration needs review).
3. **Approve** according to criticality (steward approval for routine changes, additional review for high-impact changes).
4. **Publish** with as-of dating and an audit trail.
5. **Notify** downstream consumers and update monitoring rules.
6. **Roll back** if a release causes errors, which versioning and bitemporal storage make possible.

#### Supplier Self-Service and Attestation

Suppliers are often the best source for current information but need low-effort ways to provide it: pre-filled forms showing what the buyer currently believes, simple confirm-or-correct actions, expiry reminders, and reuse of data across customers. Incentives that make suppliers willing to keep data current (benefits, non-retaliation, reciprocity) are a prerequisite, and without them self-reported data decays quickly.

#### Handling Unknowns and Gaps

Report an explicit **unknown** share per tier rather than dropping it. Track visibility coverage and confidence as first-class metrics. Where data is inferred (from industry structure or trade data), label it as inferred so that analytics can show ranges and decision-makers can see which conclusions rest on weak evidence.

#### Retiring Data

Do not delete obsolete relationships. Set an end of validity, retain the record for audit, and exclude it from current-state analytics.

---

### Maintenance Workflow

```mermaid
flowchart TD
    A["Change signal: event, schedule, or data-quality alert"] --> B["Triage and scope: affected entities, edges, products"]
    B --> C["Collect evidence: supplier attestation, trade data, registry, documents"]
    C --> D["Entity resolution and conflict handling"]
    D --> E{"Confidence and evidence sufficient?"}
    E -- No --> F["Escalate: supplier outreach or analyst review"]
    F --> C
    E -- Yes --> G["Stage change in new map version"]
    G --> H["Validate: schema, reconciliation, impact on concentration metrics"]
    H --> I{"Approved?"}
    I -- No --> F
    I -- Yes --> J["Publish version with as-of dating and audit trail"]
    J --> K["Notify consumers and update monitoring rules"]
    K --> A
```

---

### Metrics for Platform and Map Health

| Metric | Definition | Why it matters |
| --- | --- | --- |
| Spend coverage by tier | Share of spend mapped to Tier $n$ | Shows breadth of visibility |
| Critical-part coverage | Share of critical parts with mapped sources to a defined depth | Focuses on what can stop production |
| Mean confidence | Average edge confidence, weighted by criticality | Shows reliability, not just presence |
| Staleness | Share of edges older than a threshold, by criticality | Shows maintenance backlog |
| Update latency | Time from a real-world change signal to the map reflecting it | Shows responsiveness |
| Edge accuracy | Precision and recall of edges against an audited sample | Tests whether the map matches reality |
| Entity match quality | Precision and recall of entity resolution on a labelled sample | Protects concentration metrics |
| Reconciliation gap | Spend or BOM items without mapped counterparts | Finds leakage |
| Alert precision | Share of alerts judged relevant after triage | Controls analyst workload |
| Supplier response rate | Share of requests answered on time | Predicts future staleness |
| Cost per maintained edge | Total operating cost divided by edges kept current | Supports resource decisions |

A confidence-weighted, criticality-weighted coverage figure combines several of these:

$$C_{\text{eff}} = \frac{\sum_{e} w_e \cdot c_e(t)}{\sum_{e \in \text{required}} w_e}$$

The numerator sums over mapped edges and the denominator over all edges required for the map to be considered complete. Here $w_e$ is a criticality weight and $c_e(t)$ is the current confidence. The measure falls when edges are missing or when mapped edges lose confidence through age.

---

### Governance, Security, and Access Control

The map itself is sensitive. It reveals sole-source dependencies, sourcing strategy, and supplier identities, and so is valuable to competitors and attackers.

- **Access control.** Use role-based or attribute-based access with **field-level policies**, so different audiences see different views of the same record (for example, a pseudonymised supplier reference for broad audiences, and full identity only for authorised roles). Default to deny for unclassified fields.
- **Audit and lineage.** Log who accessed or changed what and when, and keep provenance for derived values.
- **Data stewardship.** Assign owners by category, region, or tier, with defined responsibilities for approval, quality, and supplier contact.
- **Legal and contractual constraints.** Supplier data may be subject to confidentiality terms, trade-secret protections, competition-law limits on exchanging competitively sensitive information, privacy rules for personal data, and cross-border data restrictions. Platform design should support classification, consent tracking, purpose limitation, and regional data handling. Specific rules vary by jurisdiction, so counsel should review the design.
- **Security.** Encrypt data at rest and in transit, use single sign-on and multi-factor authentication, manage secrets securely, segregate tenants in multi-tenant platforms, test for vulnerabilities, and assess the platform vendor's own supply chain and security posture.
- **Retention and deletion.** Define retention periods that balance audit needs against privacy and contractual limits.
- **Data-use charter.** State what supplier data is used for, who may see it, and that it will not be used for purposes suppliers did not agree to, since misuse reduces future participation.

---

### Platform Selection and Build-Versus-Buy

#### Evaluation Criteria

| Criterion | Questions to ask |
| --- | --- |
| Coverage and depth | Which tiers, regions, and categories are covered? What share is observed versus inferred? |
| Transparency of method | How are inferred links produced and labelled? Are evidence and confidence visible per edge? |
| Entity resolution | Which identifiers and ownership sources are used? Can matches be reviewed, corrected, and undone? |
| Freshness | How often is each data source updated? What is the latency from event to map change? |
| Maintenance tooling | Are there staleness rules, review queues, versioning, and reconciliation against ERP and BOM data? |
| Data model | Does it support bitemporal data, competing assertions, and custom attributes? |
| Interoperability | Support for open identifiers, event standards, APIs, and data-space connectors? |
| Export and exit | Can the firm export the full map, with provenance, in open formats? |
| Security and governance | Field-level access, audit logs, data residency, certifications, vendor security practices? |
| Supplier experience | Effort required from suppliers; reuse across customers; support and languages? |
| Analytics | Look-through, concentration, scenario analysis, and alerting that match the firm's needs? |
| Cost and effort | Licence, integration, data, and staffing costs over several years? |

#### Build, Buy, or Blend

- **Buy** when speed, breadth of external data, and monitoring are priorities and the vendor's methods are transparent enough to trust.
- **Build** when the map is a strategic asset, requirements are unusual, or data sensitivity prevents sharing with external platforms. Expect significant effort in entity resolution, ingestion, and ongoing maintenance.
- **Blend** by keeping an internal master-data and map core (with open-format export) and consuming external feeds and monitoring from vendors through APIs. This limits lock-in and keeps ownership of the map.

#### Proof of Concept

Test candidate platforms on a defined sample: a set of critical products with known (verified) sub-tier structure. Measure edge precision and recall against the verified sample, entity-resolution accuracy, time to reflect a seeded change, and the effort needed from suppliers. Vendor-reported coverage figures are not a substitute for measurement on your own network.

---

### Operating Model and Roles

| Role | Responsibilities |
| --- | --- |
| Product owner | Scope, priorities, roadmap, and alignment with business needs |
| Data stewards | Quality, approvals, resolution of conflicts, supplier contact in their domain |
| Data engineers | Pipelines, connectors, data contracts, platform reliability |
| Entity-resolution specialists | Match rules, review queues, parent linkage |
| Risk and analytics team | Metrics, scenarios, alert rules, use of the map in decisions |
| Supplier-engagement team | Requests, attestations, incentives, escalation |
| Legal and compliance | Confidentiality, privacy, competition-law, and regulatory review |
| Security | Access control, monitoring, vendor assessment |

Define service levels for the maintenance process (for example, maximum time to process a high-priority change) and review them on a regular cadence. Tie map maintenance to existing business processes (supplier onboarding, new product introduction, engineering change) so updates are a by-product of normal work and not a separate chore.

---

### Example

**Example**

This sketch combines three maintenance checks on a small map: (1) confidence decay with criticality-based refresh thresholds and a prioritised refresh queue, (2) reconciliation of ERP spend against mapped Tier 1 vendors, and (3) a refresh interval derived from an assumed change rate. All data and parameters are illustrative.

```python
import math

C0 = 0.95  # confidence immediately after verification
THRESHOLD = {3: 0.70, 2: 0.60, 1: 0.50}  # refresh threshold by criticality

# (edge_id, buyer, supplier, tier, criticality, age_days, half_life_days)
EDGES = [
    ("E1", "P",  "A",  1, 3,  30, 365),
    ("E2", "A",  "F1", 2, 3, 200, 365),
    ("E3", "F1", "S1", 3, 3, 400, 730),
    ("E4", "P",  "D",  1, 1, 100, 365),
    ("E5", "C",  "F3", 2, 2, 500, 365),
]

def confidence(age_days, half_life_days, c0=C0):
    return c0 * 0.5 ** (age_days / half_life_days)

queue = []
for eid, buyer, sup, tier, crit, age, hl in EDGES:
    c = confidence(age, hl)
    due = c < THRESHOLD[crit]
    priority = crit * (1 - c)
    print(f"{eid} {buyer}->{sup} tier={tier} crit={crit} age={age}d conf={c:.3f} due={due}")
    if due:
        queue.append((priority, eid))

queue.sort(key=lambda t: (-t[0], t[1]))
print("Refresh queue:", [(eid, round(p, 3)) for p, eid in queue])

# Reconcile ERP spend against mapped Tier 1 vendors
spend = {"A": 4_000_000, "B": 3_000_000, "C": 2_000_000, "D": 1_000_000,
         "X": 800_000, "Y": 200_000}
mapped_tier1 = {"A", "B", "C", "D"}
total = sum(spend.values())
unmapped = {v: s for v, s in spend.items() if v not in mapped_tier1}
print(f"Unmapped vendors: {sorted(unmapped)} spend={sum(unmapped.values()):,} "
      f"({100 * sum(unmapped.values()) / total:.2f}% of {total:,})")

# Refresh interval that keeps expected stale fraction under epsilon
lam_per_year = 0.15   # assumed fraction of edges changing per year (rate)
eps = 0.05
t_years = -math.log(1 - eps) / lam_per_year
print(f"Refresh interval for eps={eps}: {t_years * 365:.1f} days")
```

**Output**

```text
E1 P->A tier=1 crit=3 age=30d conf=0.897 due=False
E2 A->F1 tier=2 crit=3 age=200d conf=0.650 due=True
E3 F1->S1 tier=3 crit=3 age=400d conf=0.650 due=True
E4 P->D tier=1 crit=1 age=100d conf=0.786 due=False
E5 C->F3 tier=2 crit=2 age=500d conf=0.368 due=True
Refresh queue: [('E5', 1.265), ('E2', 1.051), ('E3', 1.051)]
Unmapped vendors: ['X', 'Y'] spend=1,000,000 (9.09% of 11,000,000)
Refresh interval for eps=0.05: 124.8 days
```

#### Interpreting the Result

- **E1 is fresh** (30 days old) and well above its threshold, so no action is needed.
- **E2 and E3 are critical and have decayed to 0.650**, below the 0.70 threshold for criticality 3, so both are due. E3 has a longer half-life (730 days) because deeper-tier relationships are assumed to change more slowly, but its greater age brings it to the same confidence.
- **E5 is the most urgent.** At 0.368 confidence it is the lowest in the map, and although its criticality is only 2, its staleness gives it the highest priority score (1.265), so it is first in the queue.
- **E4 is low criticality and still above its lower threshold**, so it is not due.
- **Reconciliation finds a leak.** Vendors X and Y account for 1,000,000 of 11,000,000 in spend (9.09%) but are not mapped. They should be added or explained, and the cause (for example, a missing onboarding step) investigated.
- **The decay model suggests a refresh interval of about 125 days** if 15% of edges change per year and no more than 5% may be stale. This is an illustration, since real change rates should be estimated from verified history.

The example uses a simple exponential model. Production systems add source-specific half-lives, reinforcement when independent evidence arrives, and event-driven overrides that lower confidence immediately when a risk event (such as an ownership change) affects an entity.

---

### Common Pitfalls

- **Treating the map as a project instead of a product.** An initial mapping exercise with no maintenance budget produces a map that is stale within months.
- **Ignoring entity resolution quality.** Duplicates and wrong merges distort concentration and risk results.
- **No provenance or confidence.** Without evidence and confidence per edge, the firm cannot tell verified facts from guesses.
- **Overwriting history.** Replacing old values destroys evidence for audits and post-incident analysis.
- **Relying only on one source type.** Supplier surveys go stale, outside-in inference can be wrong, and ERP data lacks depth. Combine and reconcile.
- **Trusting inferred links as facts.** Inferred edges are useful for screening but should be labelled and treated with ranges.
- **Alert overload.** Unfiltered event feeds produce noise, and teams learn to ignore alerts. Measure alert precision and tune.
- **Weak linkage to business processes.** If onboarding, engineering change, and sourcing decisions do not update the map, it drifts.
- **Lock-in.** Platforms that cannot export the full map with provenance in open formats make switching costly.
- **Vendor coverage claims taken at face value.** Test on a verified sample from your own network.
- **Neglecting security and access control.** A consolidated map of dependencies is a high-value target and a competitive-sensitivity risk.
- **Burdening suppliers.** Duplicate or complex requests reduce response quality, and low response drives staleness.
- **Standard adoption assumed.** Interoperability standards help only if partners adopt them, and smaller suppliers may need support to do so.

---

### Key Points

- A visibility platform consists of sources, ingestion, entity resolution, a map store, analytics and monitoring, workflow, consumption, and cross-cutting governance. Product categories differ mainly in where their data comes from and how current and deep it is.
- Platforms in practice are blends. A common pattern combines an internal master-data core, outside-in feeds for breadth and monitoring, supplier-provided data for depth and evidence, and standardised events where traceability is required.
- Standards reduce integration cost and lock-in. EPCIS 2.0 (also ISO/IEC 19987) supports event-based traceability, identifiers and crosswalks support entity resolution, and data-space approaches such as Catena-X and Tractus-X support federated exchange. Versions and timelines change, so verify current documentation.
- The map data model should carry evidence, confidence, and two time dimensions (valid time and transaction time) so history is preserved and "as-of" questions can be answered.
- Maps decay. Model the decay (for example, exponential confidence decay with criticality-based thresholds), and set refresh intervals from measured change rates.
- Maintenance is driven by scheduled, event-driven, transactional, data-quality, and process triggers, and by reconciliation of the map against ERP spend, BOMs, and external data.
- Control changes with versioned releases: stage, validate, approve, publish, notify, and roll back when needed.
- Measure coverage, confidence, staleness, update latency, edge and entity-match accuracy, reconciliation gaps, alert precision, and cost per maintained edge.
- The map is sensitive data. Use field-level access control, audit trails, data-use commitments, and legal review for confidentiality, privacy, competition law, and cross-border limits.
- Select platforms by testing on a verified sample, check transparency of inference methods and export rights, and plan for supplier participation and operating roles. Behaviour varies by product, industry, and network.

**Conclusion**

A visibility platform is only as valuable as the freshness and accuracy of the map it holds. Building a map once is the smaller task. Keeping it correct as suppliers, ownership, sites, and products change is the larger, ongoing one, and it needs the same engineering discipline as any critical data product: clear data contracts, entity resolution with lineage, versioned releases, measurable quality, and defined ownership. Firms that combine standards-based data exchange, evidence-backed edges with decaying confidence, event-driven triggers, and reconciliation against their own transactions can keep multitier visibility current enough to support real decisions rather than decaying into a static diagram.

**Related Topics**

- Entity resolution, ownership graphs, and identifier crosswalks for supplier data
- Bitemporal and graph data modelling for supply networks
- EPCIS event capture, Core Business Vocabulary, and GS1 Digital Link implementation
- Data spaces, connectors, and federated exchange in industrial supply chains
- Digital product passports and product-level data requirements
- Supplier data quality management and data contracts
- Event monitoring, risk-signal triage, and alert tuning
- Supplier engagement, attestation workflows, and incentives for transparency
- Access control, field-level policy, and privacy-enhancing technologies for shared supplier data
- Concentration and hidden dependency analytics on the maintained map
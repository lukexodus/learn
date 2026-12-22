## Master Data Management


### Overview

**Master Data Management (MDM)** is the set of disciplines, processes, governance structures, and technologies that create and maintain a single, consistent, trusted version of an organization's core business entities. These are the "nouns" many systems share: assets, materials, products, locations, suppliers, personnel, and the relationships among them.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, MDM connects the IT world (ERP, PLM, CMMS) to the OT world (PLCs, SCADA, edge gateways). It gives every physical thing and every logical concept one unambiguous identity, one agreed description, and one governed lifecycle. Without it, telemetry from a vibration sensor cannot be reliably tied to the pump it measures, the maintenance record for that pump, or the product batch it affected.

**Key Points**

- Master data is slowly changing, shared, business-critical data that describes the entities around which transactions and telemetry occur.
- The output of MDM is the **golden record**: the best-known, governed representation of an entity, assembled from multiple sources with documented rules.
- MDM is about governance and process at least as much as software. A hub without owners and stewards becomes another silo.
- In CPS, MDM must bridge **type vs. instance**, **IT vs. OT namespaces**, and **cloud vs. edge** deployments.
- Standards (ISA-95, Asset Administration Shell, OPC UA information models, ECLASS/IEC CDD, ISO 8000) supply the semantic backbone so that master data is interoperable across companies, not only within one plant.

### Why It Matters for CPS and Industry 4.0

| Problem without MDM | Consequence | MDM response |
| --- | --- | --- |
| The same pump has three IDs (ERP equipment number, CMMS asset tag, SCADA tag path) | Analytics cannot join vibration data to work orders | Global ID plus a **crosswalk** linking source keys |
| Free-text manufacturer names ("Grundfos", "GRUNDFOS A/S") | Fleet-wide failure analysis undercounts | Standardization and matching rules |
| Equipment hierarchy differs by system | KPIs such as OEE roll up inconsistently | A governed, versioned **hierarchy** (for example ISA-95 levels) |
| Parameter or recipe sets edited ad hoc | Quality drift, safety risk | Controlled **configuration master data** with approval workflow |
| Digital twin built per project | Twins cannot be reused or federated | Shared identity and semantic IDs (AAS, property dictionaries) |
| Supplier data duplicated | Procurement risk, compliance gaps | Consolidated supplier master and stewardship |

### Data Taxonomy

Master data is one of several data categories in an industrial data landscape. Mixing them up leads to wrong storage and governance choices.

| Category | Description | Change rate | Example | Typical home |
| --- | --- | --- | --- | --- |
| **Master data** | Core entities shared across systems | Low | Asset "Pump P-101", material "M-4471" | MDM hub |
| **Reference data** | Controlled code lists and classifications | Very low | Units of measure, country codes, failure codes | MDM or reference service |
| **Transactional data** | Business events that reference master data | Medium–high | Work orders, purchase orders, production orders | ERP, MES, CMMS |
| **Time-series/telemetry** | Sensor measurements | Very high | Temperature at 1 Hz | Historian, TSDB |
| **Event/alarm data** | Discrete state changes | High | "Motor overload tripped" | SCADA, event store |
| **Metadata** | Data about data | Low | Schema, lineage, tag descriptions | Catalog |
| **Configuration data** | Settings that govern machine behavior | Low–medium | Recipes, setpoint sets, PLC parameter blocks | Controlled repository, often a master data domain |

Telemetry and transactions refer to master data by key. Context enrichment (a later section) is the mechanism that attaches master data attributes to high-rate streams without moving master data through the hot path.

### Master Data Domains in Manufacturing

| Domain | Typical attributes | Typical sources | CPS relevance |
| --- | --- | --- | --- |
| **Asset / Equipment** | Global asset ID, class, manufacturer, serial number, install date, criticality | ERP/EAM, CMMS, commissioning data | Anchor for digital twin and condition monitoring |
| **Functional location / Site hierarchy** | Enterprise → Site → Area → Line → Cell → Unit | EAM, MES | Namespace backbone for telemetry |
| **Material / Product (type)** | Part number, description, classification, units, dimensions | ERP, PLM | Traceability, genealogy |
| **Bill of Materials (BOM)** | Parent-child structure, quantities, effectivity | PLM, ERP | Product structure, change impact |
| **Routing / Recipe / Process segment** | Operations, work centers, parameters, tolerances | MES, PLM | Defines how machines are driven |
| **Work center / Resource** | Capacity, calendar, capabilities | MES, APS | Scheduling |
| **Supplier / Customer** | Legal name, identifiers, addresses, certifications | ERP, procurement | Supply-chain risk, compliance |
| **Personnel / Skills** | Role, qualifications, authorizations | HR, MES | Operator authorization, safety |
| **Characteristic / Property dictionary** | Property definitions, units, value domains | Standards bodies (ECLASS, IEC CDD) | Semantic interoperability |
| **Tag / Signal registry** | Tag name, data type, engineering unit, source node | SCADA, OPC UA servers | Binds signals to assets |

### Standards and Reference Models

| Standard / Model | Role in MDM |
| --- | --- |
| **ISA-95 / IEC 62264** | Object models for equipment, physical assets, material, personnel, and process segments, and the hierarchy levels (Enterprise, Site, Area, Work Center, Work Unit). Commonly used as the logical model for equipment hierarchies. |
| **RAMI 4.0 (DIN SPEC 91345)** | Three-dimensional reference model. Its life-cycle axis distinguishes *Type* from *Instance*, which maps to type masters vs. serialized-asset masters. |
| **Asset Administration Shell (IEC 63278)** | Standardized digital representation of an asset, composed of **submodels** such as the Digital Nameplate. The Industrial Digital Twin Association (IDTA) publishes submodel templates. |
| **OPC UA (IEC 62541) + Companion Specifications** | Information modeling and transport. Device Integration (OPC 10000-100) and Machinery (OPC 40001-1) define standard identification properties (manufacturer, model, serial number). |
| **IEC 61360 / ISO 13584 / ECLASS / IEC CDD** | Property and classification dictionaries with unique identifiers (IRDIs), used for semantic IDs. |
| **ISO 8000-110 and ISO 22745** | Master data quality (syntax, semantic encoding, conformance to a data specification) and open technical dictionaries. |
| **ISO 14224** | Equipment taxonomy and reliability/maintenance data conventions, widely used in asset-intensive industries. |
| **GS1 identifiers (GTIN, GLN, GIAI)** | Globally unique identification of trade items, locations, and individual assets. |
| **DAMA-DMBOK2** | Vendor-neutral framework describing reference and master data management as a data management knowledge area. |
| **IEC 62443** | Industrial automation security. It informs where hubs and replicas sit relative to OT zones. |

### Type vs. Instance

A recurring CPS modeling decision is separating the **type** (the catalog definition) from the **instance** (the physical, serialized thing).

- **Type master**: "Grundfos CR 32-2 pump": datasheet properties, spare-parts BOM, supported operating range. One record serves thousands of instances.
- **Instance master**: "pump with serial SN-8841-A installed at Line 2": install date, location, firmware, calibration status. Created at commissioning.
- Instance records reference their type. Type properties are inherited, so they are not copied into every instance, which avoids drift.

### Reference Architecture

(svg_diagram) The following diagram shows a generic MDM hub bridging IT and OT sources to downstream CPS consumers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="960" height="470" role="img" aria-labelledby="mdmTitle">
<title id="mdmTitle">MDM Hub Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="960" height="470" fill="#fafafa" stroke="#cccccc" />
<text x="480" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222">MDM Hub Reference Architecture (svg_diagram)</text>
<text x="110" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333">Source Systems (IT + OT)</text>
<text x="480" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333">MDM Hub</text>
<text x="850" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333">Consumers</text>
<rect x="20" y="70" width="180" height="44" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="110" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">ERP (materials, BOM)</text>
<rect x="20" y="130" width="180" height="44" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="110" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">PLM / CAD (product types)</text>
<rect x="20" y="190" width="180" height="44" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="110" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">CMMS / EAM (assets)</text>
<rect x="20" y="250" width="180" height="44" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="110" y="277" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">MES (routings, work centers)</text>
<rect x="20" y="310" width="180" height="44" rx="6" fill="#fde8e8" stroke="#a54a4a" />
<text x="110" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">SCADA / OPC UA (tags)</text>
<rect x="20" y="370" width="180" height="44" rx="6" fill="#e8f0fe" stroke="#4a6fa5" />
<text x="110" y="397" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Supplier / vendor portals</text>
<line x1="200" y1="92" x2="268" y2="92" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="200" y1="152" x2="268" y2="152" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="200" y1="212" x2="268" y2="212" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="200" y1="272" x2="268" y2="272" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="200" y1="332" x2="268" y2="332" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="200" y1="392" x2="268" y2="392" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="270" y="52" width="420" height="388" rx="8" fill="#f3f9f1" stroke="#4a8a4a" stroke-width="2" />
<rect x="290" y="70" width="380" height="44" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="480" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">1. Ingest and Stage (batch / CDC / API)</text>
<rect x="290" y="130" width="380" height="44" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="480" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">2. Standardize and Validate (DQ, units, classes)</text>
<rect x="290" y="190" width="380" height="44" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="480" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">3. Match and Merge (deterministic + probabilistic)</text>
<rect x="290" y="250" width="380" height="44" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="480" y="277" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">4. Survivorship to Golden Record</text>
<rect x="290" y="310" width="380" height="44" rx="5" fill="#ffffff" stroke="#4a8a4a" />
<text x="480" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">5. Crosswalk, Hierarchies, Versioning, Publish</text>
<line x1="480" y1="114" x2="480" y2="128" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="480" y1="174" x2="480" y2="188" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="480" y1="234" x2="480" y2="248" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="480" y1="294" x2="480" y2="308" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="290" y="375" width="380" height="50" rx="5" fill="#fff8e1" stroke="#b8860b" />
<text x="480" y="396" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Stewardship and Governance Workflow</text>
<text x="480" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Audit, Lineage, Access Control</text>
<line x1="690" y1="92" x2="758" y2="92" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="690" y1="162" x2="758" y2="162" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="690" y1="232" x2="758" y2="232" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="690" y1="302" x2="758" y2="302" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="690" y1="372" x2="758" y2="372" stroke="#444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="760" y="70" width="180" height="44" rx="6" fill="#f0e8fe" stroke="#6a4aa5" />
<text x="850" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Digital Twin / AAS</text>
<rect x="760" y="140" width="180" height="44" rx="6" fill="#f0e8fe" stroke="#6a4aa5" />
<text x="850" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Unified Namespace (MQTT)</text>
<rect x="760" y="210" width="180" height="44" rx="6" fill="#f0e8fe" stroke="#6a4aa5" />
<text x="850" y="237" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Data Lake / Analytics</text>
<rect x="760" y="280" width="180" height="44" rx="6" fill="#f0e8fe" stroke="#6a4aa5" />
<text x="850" y="307" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">ERP / MES / CMMS sync</text>
<rect x="760" y="350" width="180" height="44" rx="6" fill="#f0e8fe" stroke="#6a4aa5" />
<text x="850" y="377" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">ML Feature Store</text>
</svg>

### MDM Implementation Styles

| Style | Where the golden record lives | Write-back to sources | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| **Registry** | Virtual: the hub stores only identifiers and match links; data stays in sources | No | Least intrusive, fast to start | Query-time federation latency, limited cleansing |
| **Consolidation** | Hub holds a read-optimized golden copy | No | Good for analytics and reporting | Sources remain inconsistent |
| **Coexistence** | Hub holds golden record and publishes it back; authoring is allowed in both hub and sources | Yes | Pragmatic for brownfield plants | Conflict resolution complexity |
| **Centralized (transactional hub)** | Hub is the sole system of record; sources consume | Yes (hub-authored) | Strongest consistency and governance | Highest organizational change, availability becomes critical |

Brownfield industrial environments often start with registry or consolidation and move toward coexistence [Inference]. Real programs frequently mix styles by domain, for example centralized for the property dictionary and coexistence for assets.

### Core Capabilities

#### Data Modeling

- Model **entities, attributes, relationships, hierarchies, and value domains** explicitly. Prefer standard semantics (ISA-95 object models, AAS submodels, ECLASS/IEC CDD properties) over inventing local vocabularies.
- Use a **hybrid** structure: typed core columns for identity and lifecycle, plus extensible attribute storage (for example JSONB or an attribute table) for class-specific properties. This is a design trade-off, not a rule.
- Attach **semantic identifiers** (for example IRDIs) to properties so that "rated power" means the same thing in every system.

#### Identification and Keys

- Assign each entity an immutable **surrogate key** (for example a UUID) and, where relevant, a **globally unique business identifier** (a URN/IRI, GS1 GIAI, or the AAS `globalAssetId`).
- Keep source-system keys in a **crosswalk** (cross-reference) table rather than overwriting them.
- Never reuse retired identifiers. Historical telemetry and records still point to them.
- Avoid encoding meaning in keys (for example "L2-P101" for line 2, pump 101). Meaning changes when the plant is reorganized, so keys then lie.

#### Standardization and Data Quality Rules

- **Normalization**: case, whitespace, punctuation, legal suffixes (A/S, GmbH), unit conversion to canonical units.
- **Validation**: mandatory attributes, data types, value-domain checks, cross-field rules (install date not before manufacture date).
- **Enrichment**: classification assignment, geocoding, supplier identifier lookup.

#### Matching (Entity Resolution)

Matching decides whether two source records describe the same real-world entity.

1. **Deterministic matching**: exact rules on normalized keys (for example manufacturer + serial number).
2. **Probabilistic matching**: weighted evidence across fields using the **Fellegi–Sunter** model.
3. **Blocking**: partition records into candidate groups so that only plausible pairs are compared. Comparing all pairs among $n$ records costs

$$\binom{n}{2} = \frac{n(n-1)}{2}$$

comparisons. For $n = 100{,}000$ this is roughly $5.0 \times 10^{9}$ pairs, which is why blocking is essential.

For a field $i$ with probability $m_i$ that the field agrees given a true match and probability $u_i$ that it agrees given a non-match, the log-likelihood weights are:

$$w_i^{\text{agree}} = \log_2\frac{m_i}{u_i}, \qquad w_i^{\text{disagree}} = \log_2\frac{1-m_i}{1-u_i}$$

The pair score is $W = \sum_i w_i$. Two thresholds partition outcomes: above the upper threshold the pair is linked automatically, below the lower threshold it is declared a non-match, and in between it goes to a **steward review** queue.

**Example** (the $m$ and $u$ values below are illustrative):

| Field | $m$ | $u$ | Agree weight | Disagree weight |
| --- | --- | --- | --- | --- |
| Serial number (normalized) | 0.95 | 0.001 | $\log_2(950) \approx 9.89$ | $\log_2(0.05/0.999) \approx -4.32$ |
| Manufacturer (normalized) | 0.98 | 0.05 | $\log_2(19.6) \approx 4.29$ | $\log_2(0.02/0.95) \approx -5.57$ |

If both fields agree, $W \approx 9.89 + 4.29 = 14.18$, strong evidence for a match.

Common string similarity measures used for fuzzy fields:

- Normalized Levenshtein similarity: $1 - \dfrac{d_{\text{lev}}(a,b)}{\max(|a|,|b|)}$
- Jaro similarity: $\text{sim}_j = \dfrac{1}{3}\left(\dfrac{m}{|s_1|} + \dfrac{m}{|s_2|} + \dfrac{m-t}{m}\right)$, where $m$ is the number of matching characters and $t$ is half the number of transpositions
- Jaro–Winkler: $\text{sim}_w = \text{sim}_j + \ell p\,(1 - \text{sim}_j)$, where $\ell$ is the common prefix length (capped at 4) and $p$ is a scaling factor (commonly 0.1)

#### Survivorship

Survivorship rules decide which source value wins for each attribute of the golden record.

| Rule | Description | Typical use |
| --- | --- | --- |
| Source trust ranking | Highest-trust source wins | Legal name from ERP, location from CMMS |
| Most recent | Latest update wins | Physical location, status |
| Most complete | Longest or most populated value wins | Descriptions |
| Most frequent | Value agreed by most sources | Manufacturer name |
| Steward override | Manual decision persists over automation | Disputed values |
| Authoritative-for-attribute | Source designated owner of that attribute | Calibration date from the calibration system |

Record **attribute-level lineage** (value, source, rule, timestamp) so that every golden value is explainable.

#### Hierarchies and Relationships

- Hierarchies are first-class master data. A single asset may appear in several: **functional location** (where it works), **equipment/physical** (what it consists of), **organizational** (who owns it), and **BOM** (what it is made of).
- Version hierarchy edges with validity dates so historical reports reflect the structure at the time.
- ISA-95's equipment levels (Enterprise, Site, Area, Work Center, Work Unit) are a common canonical hierarchy for plant structure.

#### Versioning and History

| Slowly Changing Dimension type | Behavior | Use |
| --- | --- | --- |
| Type 1 | Overwrite old value | Corrections where history is irrelevant |
| Type 2 | Add a new row with validity dates | Default for governed master data needing history |
| Type 3 | Keep previous value in an extra column | Limited "before/after" cases |

For regulated or safety-relevant data, a **bitemporal** model tracks both **valid time** (when a fact is true in the real world) and **recorded time** (when the system learned it). This allows both "what was the configuration on 1 March?" and "what did we believe on 1 March?"

### Data Model Implementation

**Example** (PostgreSQL 13+, where `gen_random_uuid()` is built in; adapt for other databases):

```sql
CREATE TABLE md_entity (
    entity_uid  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    entity_kind TEXT NOT NULL CHECK (entity_kind IN ('asset','location','material','supplier')),
    global_id   TEXT NOT NULL UNIQUE,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE md_entity_version (
    entity_uid   UUID NOT NULL REFERENCES md_entity(entity_uid),
    version_no   INTEGER NOT NULL,
    state        TEXT NOT NULL CHECK (state IN ('draft','in_review','active','deprecated','retired')),
    class_irdi   TEXT,
    display_name TEXT NOT NULL,
    attributes   JSONB NOT NULL DEFAULT '{}',
    valid_from   TIMESTAMPTZ NOT NULL,
    valid_to     TIMESTAMPTZ,              -- NULL = current version
    recorded_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    recorded_by  TEXT NOT NULL,
    PRIMARY KEY (entity_uid, version_no)
);

CREATE TABLE md_crosswalk (
    source_system TEXT NOT NULL,
    source_key    TEXT NOT NULL,
    entity_uid    UUID NOT NULL REFERENCES md_entity(entity_uid),
    match_method  TEXT NOT NULL,           -- 'deterministic', 'probabilistic', 'manual'
    match_score   NUMERIC(6,3),
    link_status   TEXT NOT NULL CHECK (link_status IN ('auto','steward_confirmed','candidate')),
    PRIMARY KEY (source_system, source_key)
);

CREATE TABLE md_hierarchy_edge (
    hierarchy_type TEXT NOT NULL,          -- 'ISA95_EQUIPMENT', 'FUNCTIONAL_LOCATION', 'BOM'
    parent_uid     UUID NOT NULL REFERENCES md_entity(entity_uid),
    child_uid      UUID NOT NULL REFERENCES md_entity(entity_uid),
    valid_from     TIMESTAMPTZ NOT NULL,
    valid_to       TIMESTAMPTZ,
    PRIMARY KEY (hierarchy_type, parent_uid, child_uid, valid_from),
    CHECK (parent_uid <> child_uid)
);

-- Resolve an OT tag source key to the current active golden record
SELECT v.display_name, v.attributes
FROM md_crosswalk x
JOIN md_entity_version v
  ON v.entity_uid = x.entity_uid AND v.valid_to IS NULL AND v.state = 'active'
WHERE x.source_system = 'SCADA' AND x.source_key = 'ns=2;s=Line2.P101';
```

Behavior of constraints, indexing, and `JSONB` querying varies by database engine and version. Validate performance against your own data volumes.

### Matching and Survivorship Implementation

The following is a deliberately simplified, standard-library Python illustration of deterministic matching, steward routing, and rule-based survivorship. Production systems add probabilistic scoring, blocking, and persistence.

**Example**

```python
import re

TRUST = {"ERP": 3, "CMMS": 2, "SCADA": 1}   # higher number wins on "trust" rule

RULES = {                                    # survivorship rule per attribute
    "name": "trust",
    "manufacturer": "trust",
    "serial": "trust",
    "location": "recent",
}

records = [
    {"src": "ERP",   "key": "EQ-100234", "name": "Centrifugal Pump P-101",
     "manufacturer": "Grundfos", "serial": "SN-8841-A",
     "location": "Plant1/Line2", "updated": "2026-08-01"},
    {"src": "CMMS",  "key": "A-77", "name": "PUMP CENTRIFUGAL P101",
     "manufacturer": "GRUNDFOS A/S", "serial": "SN8841A",
     "location": "Plant1/Line2/Cell3", "updated": "2026-09-10"},
    {"src": "SCADA", "key": "ns=2;s=Line2.P101", "name": "P101",
     "manufacturer": None, "serial": None,
     "location": "Plant1/Line2", "updated": "2026-09-30"},
]

def norm_serial(s):
    return re.sub(r"[^A-Z0-9]", "", s.upper()) if s else None

def norm_mfr(s):
    if not s:
        return None
    s = re.sub(r"\b(A/S|GMBH|INC|LTD|CO)\b\.?", "", s.upper())
    return re.sub(r"[^A-Z0-9]", "", s)

def match_key(r):
    return (norm_mfr(r["manufacturer"]), norm_serial(r["serial"]))

def survive(cluster):
    golden = {}
    for attr, rule in RULES.items():
        cands = [r for r in cluster if r.get(attr)]
        if not cands:
            golden[attr] = None
            continue
        if rule == "trust":
            best = max(cands, key=lambda r: TRUST[r["src"]])
        else:  # "recent": ISO dates compare correctly as strings
            best = max(cands, key=lambda r: r["updated"])
        golden[attr] = best[attr]
    golden["sources"] = sorted(f'{r["src"]}:{r["key"]}' for r in cluster)
    return golden

clusters, steward_queue = {}, []
for r in records:
    k = match_key(r)
    if None in k:                 # insufficient evidence: route to a human
        steward_queue.append(r)
        continue
    clusters.setdefault(k, []).append(r)

for c in clusters.values():
    print(survive(c))
print("Steward queue:", [f'{r["src"]}:{r["key"]}' for r in steward_queue])
```

**Output**

```text
{'name': 'Centrifugal Pump P-101', 'manufacturer': 'Grundfos', 'serial': 'SN-8841-A', 'location': 'Plant1/Line2/Cell3', 'sources': ['CMMS:A-77', 'ERP:EQ-100234']}
Steward queue: ['SCADA:ns=2;s=Line2.P101']
```

The ERP and CMMS records merge because the normalized manufacturer and serial agree. The location comes from the more recent CMMS record, and the descriptive attributes come from the higher-trust ERP record. The SCADA tag lacks a serial number and manufacturer, so it goes to a steward who confirms the link and creates a crosswalk entry. This is the typical OT-to-IT binding step.

### Publishing and Synchronization

#### Patterns

| Pattern | Mechanism | Latency | Notes |
| --- | --- | --- | --- |
| Batch export | Scheduled files or ETL | Hours | Simple, suitable for analytics |
| **Change Data Capture (CDC)** | Reads the database log and streams row changes | Seconds | Captures source-side changes into the hub |
| **Event-driven publish/subscribe** | Hub emits change events to a broker | Sub-second to seconds | Preferred for propagating golden record changes |
| Request/response API | REST/GraphQL lookup | Per call | Good for on-demand reads, needs caching at the edge |

#### Event Example

Change events can follow a standard envelope such as CloudEvents 1.0:

```json
{
  "specversion": "1.0",
  "id": "b7f1c6e2-3b1a-4f0e-9a52-0d7c1f9a1e11",
  "source": "urn:mdm:hub:plant1",
  "type": "com.example.md.asset.updated",
  "subject": "urn:uuid:3f2b8a64-5c1d-4e7a-9b0f-2a6d8c41e9b7",
  "time": "2026-10-06T08:15:30Z",
  "datacontenttype": "application/json",
  "data": {
    "entity_uid": "3f2b8a64-5c1d-4e7a-9b0f-2a6d8c41e9b7",
    "version_no": 4,
    "changed_attributes": ["location"],
    "state": "active"
  }
}
```

When using Apache Kafka, a **log-compacted topic** keyed by `entity_uid` retains the latest event per entity. New or recovering consumers can rebuild current state from it. Compaction semantics depend on topic configuration and broker version.

#### Consistency and Edge Considerations

- Downstream copies are **eventually consistent**. Define an SLA for propagation latency $L = t_{\text{applied at consumer}} - t_{\text{committed in hub}}$.
- Edge gateways and plants with intermittent connectivity need **local replicas**. Use monotonically increasing `version_no` values so replicas can detect stale or out-of-order updates.
- Master data changes that affect control behavior (recipes, setpoint sets, tag mappings used by safety functions) should pass through **management-of-change** approval. Do not auto-write hub changes into control logic. Publish the change, then let a controlled deployment process apply it.

### Context Enrichment of Telemetry

Telemetry is high-rate and master data is slow-changing, so enrichment joins them at ingest using a locally cached crosswalk and golden attributes, kept fresh by change events. This keeps the hub out of the hot path.

**Example**

```python
from types import SimpleNamespace

cache = SimpleNamespace(
    crosswalk={("SCADA", "Line2.P101.Vib"): "uid-001"},
    golden={"uid-001": {"name": "Centrifugal Pump P-101",
                        "location": "Plant1/Line2/Cell3"}},
)

def enrich(sample, cache):
    uid = cache.crosswalk.get(("SCADA", sample["tag"]))
    if uid is None:
        return {**sample, "md_status": "unmapped"}   # feeds the mapping-coverage KPI
    g = cache.golden[uid]
    return {**sample, "entity_uid": uid, "asset": g["name"],
            "location": g["location"], "md_status": "ok"}

sample = {"tag": "Line2.P101.Vib", "value": 4.2, "unit": "mm/s",
          "ts": "2026-10-06T08:15:30Z"}
print(enrich(sample, cache))
```

**Output**

```text
{'tag': 'Line2.P101.Vib', 'value': 4.2, 'unit': 'mm/s', 'ts': '2026-10-06T08:15:30Z', 'entity_uid': 'uid-001', 'asset': 'Centrifugal Pump P-101', 'location': 'Plant1/Line2/Cell3', 'md_status': 'ok'}
```

### Integration with OT Interfaces

| Interface | Role | MDM integration point |
| --- | --- | --- |
| **OPC UA information models** | Models devices and machines with standard identification properties. The Device Integration companion specification's vendor nameplate type includes manufacturer, model, serial number, and revisions. | Populate or validate hub attributes from the server's identification nodes. Store the OPC UA `NodeId` in the crosswalk. |
| **Asset Administration Shell (AAS)** | A standardized digital representation of an asset, with submodels such as the Digital Nameplate. | Generate or synchronize AAS from golden records. The `globalAssetId` is the global identity. |
| **Unified Namespace (UNS)** | An architecture where a shared, hierarchical MQTT topic namespace is the real-time source of truth for plant data (for example `enterprise/site/area/line/cell/...`). | Master hierarchy data drives topic naming, so topics are generated and not hand-typed. |
| **Sparkplug B (MQTT)** | A payload and topic convention (`spBv1.0/<group>/<message_type>/<edge_node>[/<device>]`) adding state management. | Map group, edge node, and device identifiers to hub entities via the crosswalk. |
| **ERP/EAM/CMMS APIs** | Transactional systems of record for many attributes. | CDC or API ingestion, and write-back under coexistence. |

**Example** (an abbreviated AAS-style JSON representation; submodel semantic IDs and structure depend on the AAS metamodel version and the specific IDTA template version, so verify against the current published template):

```json
{
  "assetAdministrationShells": [{
    "modelType": "AssetAdministrationShell",
    "id": "https://example.com/aas/pump-p101",
    "idShort": "PumpP101",
    "assetInformation": {
      "assetKind": "Instance",
      "globalAssetId": "https://example.com/assets/SN-8841-A"
    },
    "submodels": [{
      "type": "ModelReference",
      "keys": [{"type": "Submodel", "value": "https://example.com/sm/nameplate/P101"}]
    }]
  }],
  "submodels": [{
    "modelType": "Submodel",
    "id": "https://example.com/sm/nameplate/P101",
    "idShort": "Nameplate",
    "submodelElements": [
      {"modelType": "Property", "idShort": "SerialNumber",
       "valueType": "xs:string", "value": "SN-8841-A"}
    ]
  }]
}
```

### Data Quality Management

Data quality is measured per dimension and tracked over time.

| Dimension | Question | Metric |
| --- | --- | --- |
| Completeness | Are required attributes populated? | $C = \dfrac{N_{\text{populated required}}}{N_{\text{required}}}$ |
| Validity | Do values conform to type, format, and domain? | $V = \dfrac{N_{\text{valid}}}{N_{\text{checked}}}$ |
| Uniqueness | Is each real-world entity represented once? | $U = \dfrac{N_{\text{entities}}}{N_{\text{records}}}$ |
| Consistency | Do copies across systems agree? | Share of matched pairs with equal values |
| Timeliness | Is the value current enough? | $T = \max\left(0,\ 1 - \dfrac{\text{age}}{\text{SLA window}}\right)$ (one common formulation) |
| Accuracy | Does it match physical reality? | Sampled field verification |

A composite score can weight dimensions by business impact:

$$Q = \sum_{k} w_k\, q_k, \qquad \sum_k w_k = 1$$

Industrial-specific checks include unit-of-measure consistency (a pressure property must resolve to a pressure unit), tag-to-asset mapping coverage, orphan detection (assets with no parent in any hierarchy), and plausibility ranges (rated power within the class's typical range).

### Governance and Operating Model

| Role | Responsibility |
| --- | --- |
| **Data Owner** | Accountable executive for a domain. Approves policies, definitions, and quality targets. |
| **Data Steward** | Day-to-day quality: resolves match exceptions, approves changes, maintains definitions. |
| **Data Custodian** | Technical operation of hub, integrations, backups, access. |
| **MDM Architect** | Models, integration patterns, standards alignment. |
| **Domain Contributors** | Engineers, maintenance planners, and procurement staff who author or request changes. |
| **Consumers** | Systems and teams that rely on golden records and report defects. |

Governance artifacts include a data dictionary, naming conventions, a classification scheme, a change-request process with defined approval levels, source-of-authority declarations per attribute, and quality SLAs.

#### Entity Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> InReview: submit
    InReview --> Active: approve
    InReview --> Draft: reject
    Active --> Deprecated: supersede
    Deprecated --> Retired: archive
    Retired --> [*]
```

#### Stewardship Workflow

```mermaid
flowchart TD
    A[Change Request or Source Feed] --> B[Standardize and Validate]
    B -->|Rules pass| C[Match Against Existing Entities]
    B -->|Rules fail| R[Reject or Return to Originator]
    C -->|High confidence match| D[Merge and Apply Survivorship]
    C -->|Grey zone| S[Steward Review Queue]
    C -->|No match| N[Create New Entity]
    S -->|Approve merge| D
    S -->|Reject merge| N
    D --> G[Approve Golden Record Version]
    N --> G
    G --> P[Publish Event to Subscribers]
    P --> M[Monitor DQ KPIs]
    M -->|Drift detected| A
```

### Security and Compliance

- **Access control**: role- and attribute-based control down to attribute level (for example only reliability engineers edit criticality). Separate authoring, approval, and read roles.
- **Audit and provenance**: record who changed what, when, and why. Keep immutable history for regulated or safety-relevant entities.
- **Network architecture**: IEC 62443 organizes control environments into **zones** connected by controlled **conduits**. A common design places the authoritative hub in the IT or DMZ zone and exposes OT-side replicas or read-only caches through a conduit. Specific zoning decisions depend on a site's risk assessment.
- **Integrity**: consider signing published events or enforcing authenticated broker topics so consumers can trust their origin.
- **Intellectual property and supplier data**: classify attributes (public, internal, confidential) before sharing through AAS or supplier portals.

### Tooling Landscape

This list is non-exhaustive, and capabilities vary by product and version, so verify current features against vendor documentation.

| Category | Examples |
| --- | --- |
| Commercial MDM platforms | SAP Master Data Governance, Informatica MDM, Stibo Systems STEP, Reltio, Profisee, Semarchy xDM, TIBCO EBX |
| Open-source entity resolution | Splink (probabilistic linkage based on Fellegi–Sunter), Zingg, dedupe |
| Open-source product/master data | Pimcore |
| AAS and digital twin frameworks | Eclipse BaSyx, Eclipse Ditto, AASX Package Explorer |
| Messaging and storage building blocks | Apache Kafka, MQTT brokers, Eclipse Tahu (Sparkplug), PostgreSQL, graph databases for hierarchies |
| Catalog and lineage (adjacent) | OpenMetadata, DataHub |

### Implementation Roadmap

1. **Scope narrowly**: choose one domain (often assets or materials) tied to a concrete use case such as predictive maintenance.
2. **Identify systems of record** and authoritative sources per attribute.
3. **Profile existing data** to measure duplicates, gaps, and inconsistencies.
4. **Define the canonical model** and identifiers, aligned to ISA-95, AAS, and a property dictionary where possible.
5. **Establish governance**: owners, stewards, policies, change process.
6. **Build ingestion, standardization, matching, and survivorship**, starting with deterministic rules and adding probabilistic matching where evidence justifies it.
7. **Publish and integrate**: event streams, APIs, crosswalk exposure to OT enrichment.
8. **Measure and iterate** with KPIs, then expand to the next domain.

### Common Pitfalls

- **Boiling the ocean**: modeling every domain before delivering value.
- **Tool-first, governance-later**: a hub without stewards decays quickly.
- **Semantic keys**: encoding location or function into identifiers that later change.
- **Ignoring type vs. instance**: copying type properties into every instance and letting them diverge.
- **Pushing master data through the telemetry path**: use cached enrichment instead.
- **Silent auto-merge**: merging records without a review path for ambiguous matches, which is hard to undo.
- **No retirement policy**: reusing IDs or deleting records that historical data still references.
- **Unit and language drift**: unmanaged units of measure and multilingual descriptions.
- **Unmanaged OT mappings**: tag renames in SCADA that silently break crosswalk links.

### Worked Example: Golden Record for a Pump

The result of the earlier matching and survivorship pass, represented with attribute-level lineage:

```json
{
  "entity_uid": "3f2b8a64-5c1d-4e7a-9b0f-2a6d8c41e9b7",
  "entity_kind": "asset",
  "global_id": "urn:example:asset:grundfos:SN-8841-A",
  "state": "active",
  "version_no": 4,
  "class": {"scheme": "ECLASS", "irdi": "IRDI-PLACEHOLDER"},
  "attributes": {
    "name":         {"value": "Centrifugal Pump P-101", "source": "ERP:EQ-100234",  "rule": "trust",  "as_of": "2026-08-01"},
    "manufacturer": {"value": "Grundfos",               "source": "ERP:EQ-100234",  "rule": "trust",  "as_of": "2026-08-01"},
    "serial":       {"value": "SN-8841-A",              "source": "ERP:EQ-100234",  "rule": "trust",  "as_of": "2026-08-01"},
    "location":     {"value": "Plant1/Line2/Cell3",     "source": "CMMS:A-77",      "rule": "recent", "as_of": "2026-09-10"}
  },
  "crosswalk": [
    {"system": "ERP",   "key": "EQ-100234",          "status": "auto"},
    {"system": "CMMS",  "key": "A-77",               "status": "auto"},
    {"system": "SCADA", "key": "ns=2;s=Line2.P101",  "status": "steward_confirmed"}
  ],
  "hierarchies": {"ISA95_EQUIPMENT": "Enterprise/Plant1/Area-A/Line2/Cell3"}
}
```

Downstream, the golden record drives the AAS for the pump, the UNS topic path, the enrichment cache used on the edge, and the asset dimension in analytics. A change to the location emits one event, and every consumer converges on the new value.

### Maturity and KPIs

An illustrative maturity scale (not a formal standard):

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Ad hoc | Per-system masters, spreadsheets, no ownership |
| 2 | Managed | Per-domain rules, some stewardship, manual reconciliation |
| 3 | Defined | Enterprise model, hub, formal governance and workflows |
| 4 | Measured | KPIs, SLAs, automated quality monitoring |
| 5 | Optimized | Event-driven propagation, ML-assisted matching and classification, continuous improvement |

Useful KPIs:

| KPI | Definition |
| --- | --- |
| Duplicate rate | $1 - U$ for each domain |
| Global-ID coverage | Share of entities with a governed global identifier |
| Tag mapping coverage | $\dfrac{N_{\text{mapped tags}}}{N_{\text{total tags}}}$ |
| Steward queue age | Median time from queue entry to resolution |
| Time-to-publish | Time from approved change to consumer availability |
| Composite DQ score | $Q$ as defined above |
| Rework rate | Share of golden records corrected after publication |

**Conclusion**

Master Data Management gives Industry 4.0 architectures a shared identity and vocabulary. It links physical assets, product definitions, locations, and suppliers across ERP, PLM, MES, SCADA, edge, and cloud. Technically, it combines standardization, entity resolution, survivorship, versioned hierarchies, a crosswalk to source and OT namespaces, and event-driven publication. Organizationally, it depends on clear ownership and stewardship. Aligning with ISA-95, AAS, OPC UA information models, and property dictionaries turns the hub from a local cleanup project into an interoperable foundation for digital twins, a unified namespace, and analytics.

**Related Topics**

- Data Governance and Data Stewardship Frameworks
- Entity Resolution and Probabilistic Record Linkage
- ISA-95 Equipment Hierarchy and Object Models
- Asset Administration Shell and IDTA Submodel Templates
- OPC UA Information Modeling and Companion Specifications
- Unified Namespace and Sparkplug B Topic Design
- Property Dictionaries, ECLASS, and IEC CDD Semantic IDs
- Data Quality Management and ISO 8000
- Change Data Capture and Event-Driven Architecture
- Digital Twin Data Architecture
- Data Catalogs, Lineage, and Metadata Management
- Management of Change for Control System Configuration Data
## Master and Reference Data Management


**Master data** is the set of core, relatively stable business entities that are shared across systems and processes and that describe the "nouns" of an organization: residents, customers, suppliers, employees, products, locations, assets, and accounts. **Reference data** is the controlled set of permitted values used to classify or categorize other data: country codes, status codes, currency codes, permit types, and administrative boundaries. **Master Data Management (MDM)** is the combination of governance, processes, architecture, and technology used to create and maintain a single, trusted, shared view of master entities. **Reference Data Management (RDM)** does the same for controlled value sets. In a Digital Maturity & Sustainability context, these disciplines are the connective tissue between systems. They determine whether analytics, automation, and cross-agency services can rely on a consistent definition of "who" and "what," and they reduce the duplicate records, redundant integrations, and repeated reconciliation that consume staff time, storage, and compute.

### Foundations

**Key Points**

- Master data answers "who, what, and where" for the business. Transactional data records "what happened" and references master data.
- Reference data is a distinct category. It has a small number of values, changes slowly, and is used to constrain and classify other data.
- Without MDM, each application holds its own version of core entities. These versions diverge, and the same real-world entity appears under different identifiers and spellings.
- MDM does not mean one giant database. It means a governed, authoritative representation of each entity and a reliable way to link and distribute it. Implementation styles range from a physical hub to a lightweight cross-reference registry.
- MDM is a program, not a product. Tooling helps, but ownership, definitions, matching rules, survivorship rules, and stewardship determine success.
- The goal is not a perfect record. It is a fit-for-purpose record with known provenance, measurable quality, and clear accountability.
- Master and reference data are usually the highest-leverage targets for data quality investment, because every downstream report, model, and integration inherits their defects.

**Core Terminology**

| Term | Definition |
| --- | --- |
| Master data | Shared core business entities that change infrequently relative to transactions |
| Reference data | Controlled value sets used to classify or constrain other data |
| Transactional data | Records of events or activities (payments, applications, inspections) that reference master data |
| Metadata | Data describing other data: definitions, lineage, ownership, classification |
| Golden record | The consolidated, best-known representation of a master entity, assembled from one or more source records |
| Source record | A record about an entity as held in a contributing system |
| Cross-reference (xref) | A mapping linking a source system's local identifier to the enterprise identifier |
| Enterprise (master) identifier | A persistent key uniquely identifying a master entity across systems |
| Entity resolution | The process of determining which records refer to the same real-world entity |
| Matching | Comparing records to decide whether they refer to the same entity |
| Survivorship | Rules that determine which attribute values are retained in the golden record |
| Blocking | Reducing the number of record pairs compared by grouping candidates on shared keys |
| Hierarchy | A structured relationship among entities (organization trees, product categories, administrative boundaries) |
| Code set / value set | A defined list of permitted values with meanings |
| Crosswalk (mapping) | A mapping between two code sets or versions of a code set |
| Data steward | The role responsible for definitions, quality, and policy adherence for a set of data |
| Domain | A subject area of master data (for example, person, organization, location, product, asset) |
| Authoritative source / system of record | The system recognized as the origin of truth for a given attribute or entity |

### Master Data versus Reference Data versus Transactional Data

| Characteristic | Master data | Reference data | Transactional data |
| --- | --- | --- | --- |
| Purpose | Describes core business entities | Classifies and constrains other data | Records events and activities |
| Volume | Moderate to large | Small (tens to thousands of values) | Very large and growing |
| Rate of change | Low to moderate | Very low | High |
| Lifespan | Long, often persistent | Long, versioned | Event-bound |
| Examples | Resident, supplier, parcel, asset | Country code, permit type, status list, barangay list | Payment, permit application, inspection record |
| Typical ownership | Business domain owner | Business owner plus standards body or regulator | Process owner |
| Typical failure | Duplicates, conflicting attributes | Divergent code lists across systems | Missing or invalid values |
| Primary management disciplines | MDM, entity resolution, stewardship | RDM, versioning, mapping, distribution | Data quality controls, integration |

The boundary is not always sharp. A product catalog may be reference data in one context and master data in another. Decide classification based on how the data is used, how it changes, and who governs it. [Inference]

### Why MDM and RDM Matter

Typical symptoms of unmanaged master and reference data:

- **Duplicate entities:** the same resident, supplier, or asset appears several times, inflating counts and creating inconsistent service.
- **Conflicting attributes:** different systems hold different addresses, statuses, or classifications for the same entity.
- **No common identifier:** cross-system analysis requires fragile, manual matching.
- **Divergent code lists:** one system uses "A/I/D" for status, another "Active/Inactive/Deceased," and reports silently miscount.
- **Integration sprawl:** every pair of systems builds its own point-to-point mapping.
- **Slow change:** adding a new category or boundary requires coordinated edits across many systems.
- **Weak accountability:** nobody can state who owns the definition of "customer" or "resident."
- **Compliance exposure:** subject rights requests and deletions are hard to fulfill when an individual's data is scattered and unlinked.
- **Sustainability cost:** duplicate records, redundant extracts, and repeated reconciliation jobs consume storage and compute with no added value.

**Point-to-point mapping growth.** For $n$ systems that each need to exchange data with every other, the number of bilateral mappings is:

$$M_{p2p} = \frac{n(n-1)}{2}$$

When each system instead maps once to a shared master or canonical model, the number of mappings is:

$$M_{hub} = n$$

For $n = 12$ systems, point-to-point requires $66$ mappings and a hub requires $12$. This illustrates why shared master and reference data reduce integration complexity, although a hub introduces its own governance and availability dependencies. [Inference]

### Master Data Domains

| Domain | Typical entities | Common challenges |
| --- | --- | --- |
| Person (resident, citizen, customer, employee) | Identity attributes, contact data, relationships | Name variants, transliteration, re-registration, privacy sensitivity, life-event changes |
| Organization (supplier, partner, agency, business) | Legal name, registration number, hierarchy | Mergers, aliases, parent-child structures |
| Location / geography | Addresses, parcels, administrative boundaries, coordinates | Free-text addresses, boundary changes, geocoding accuracy |
| Product / service | Service catalog, goods, categories | Classification differences, versioning |
| Asset | Equipment, facilities, vehicles, infrastructure | Inconsistent asset identifiers, lifecycle tracking |
| Account / contract | Accounts, agreements, entitlements | Status synchronization, relationships to persons and organizations |
| Finance structures | Chart of accounts, cost centers | Reorganizations, mapping to reporting hierarchies |

Start with one or two domains that have clear business pain and measurable benefit. Multi-domain programs are possible, but each domain has its own matching logic and governance. [Inference]

### Reference Data in Detail

#### Types of Reference Data

| Type | Description | Examples |
| --- | --- | --- |
| Simple code lists | Code and description pairs | Gender or sex codes as defined by the applicable standard, marital status, record status |
| Hierarchical classifications | Codes in a tree | Industry classifications, administrative divisions (region, province, city, barangay), disease or occupation classifications |
| External standard sets | Codes defined and maintained by an outside body | Country codes (ISO 3166), currency codes (ISO 4217), language codes (ISO 639), date and time formats |
| Internal business classifications | Codes defined by the organization | Permit types, service categories, priority levels |
| Mapping tables (crosswalks) | Relations between code sets | Legacy code to current code, local code to national standard |
| Geographic and temporal reference | Postal codes, boundary versions, calendars | Fiscal calendars, holiday calendars |

#### Reference Data Properties

Well-managed reference data entries typically carry:

| Attribute | Purpose |
| --- | --- |
| Code | Stable, machine-readable identifier |
| Label / description | Human-readable meaning, possibly multilingual |
| Effective-from / effective-to dates | Validity period for versioning and history |
| Status | Active, deprecated, retired |
| Parent code | Hierarchy support |
| Source / authority | Standard or body that defines the value |
| Owner and steward | Accountable roles |
| Version | Release identifier for the code set |

**Example: a versioned reference data table (SQL)**

```sql
CREATE TABLE ref_permit_type (
    code            VARCHAR(10)  NOT NULL,
    label           VARCHAR(120) NOT NULL,
    parent_code     VARCHAR(10),
    status          VARCHAR(12)  NOT NULL CHECK (status IN ('active','deprecated','retired')),
    effective_from  DATE         NOT NULL,
    effective_to    DATE,
    source          VARCHAR(120),
    version         VARCHAR(20)  NOT NULL,
    PRIMARY KEY (code, effective_from)
);

-- Query the values valid on a given date
SELECT code, label
FROM ref_permit_type
WHERE DATE '2026-10-02' >= effective_from
  AND (effective_to IS NULL OR DATE '2026-10-02' < effective_to)
  AND status = 'active';
```

Syntax such as `CHECK` constraints and `DATE` literals varies across database engines, so adapt to the target system.

#### Reference Data Principles

1. **Use stable codes, change labels as needed.** Do not reuse a retired code for a new meaning.
2. **Never delete values that history depends on.** Deprecate and retire with effective dates.
3. **Adopt external standards where available** rather than inventing local variants.
4. **Keep a single authoritative source** for each code set and distribute it, instead of letting each system maintain a copy.
5. **Version every change** and record who approved it.
6. **Publish crosswalks** whenever systems must keep local codes.

**Example: a crosswalk (mapping) table**

```sql
CREATE TABLE xwalk_status (
    source_system   VARCHAR(40) NOT NULL,
    source_code     VARCHAR(20) NOT NULL,
    target_code     VARCHAR(20) NOT NULL,
    mapping_type    VARCHAR(12) NOT NULL CHECK (mapping_type IN ('exact','broader','narrower','manual')),
    effective_from  DATE NOT NULL,
    approved_by     VARCHAR(80),
    PRIMARY KEY (source_system, source_code, effective_from)
);

INSERT INTO xwalk_status VALUES
 ('legacy_registry','A','ACTIVE','exact','2026-01-01','registry-steward'),
 ('legacy_registry','I','INACTIVE','exact','2026-01-01','registry-steward'),
 ('legacy_registry','D','DECEASED','exact','2026-01-01','registry-steward'),
 ('permits_app','X','INACTIVE','broader','2026-01-01','permits-steward');
```

Mapping type documents information loss. A "broader" mapping signals that the source distinguishes more cases than the target.

#### Reference Data Change Workflow

```mermaid
flowchart TD
    A["Change request: add, modify, or retire value"] --> B["Steward reviews: standard, impact, duplicates"]
    B --> C{"Impact analysis: which systems and reports use this code?"}
    C -->|"Low impact"| D["Owner approves"]
    C -->|"High impact or cross-domain"| E["Governance council approves"]
    D --> F["Publish new version with effective date"]
    E --> F
    F --> G["Distribute to subscribing systems"]
    G --> H["Update crosswalks and validation rules"]
    H --> I["Notify consumers and verify adoption"]
```

#### Distributing Reference Data

| Method | Description | Considerations |
| --- | --- | --- |
| Central service / API | Systems query the authoritative source | Always current, adds runtime dependency |
| Scheduled replication | Subscribers pull versioned snapshots | Simple, risk of lag between systems |
| Event-driven publish/subscribe | Changes are pushed to subscribers | Timely, needs messaging infrastructure |
| File or package distribution | Versioned files published to a repository | Low tech, suited for small estates |

### Master Data Management Architecture Styles

Several implementation styles exist, and they are often combined or phased. Names vary between vendors and authors.

| Style | Description | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- | --- |
| Registry | Master identifiers and cross-references are stored centrally. Attribute data stays in sources and is assembled on demand | Low disruption, quick to start | Real-time assembly can be slow, sources remain inconsistent | Early maturity, many untouchable legacy systems |
| Consolidation | A central hub aggregates and cleanses data from sources for analytics. Sources are not updated | Trusted data for reporting | Operational systems remain uncorrected | Analytics-driven programs |
| Coexistence | A hub holds the golden record and synchronizes changes both to and from sources | Balances central quality with local autonomy | Complex synchronization, conflict handling | Heterogeneous estates |
| Centralized (transactional hub) | The hub is the system of record. Source applications read and write master data through it | Strongest consistency | Highest change effort, requires application changes | Greenfield or modernization |

```mermaid
flowchart LR
    subgraph Sources["Source systems"]
        S1["Civil registry"]
        S2["Permits system"]
        S3["Social services"]
        S4["Tax system"]
    end
    subgraph MDM["MDM capability"]
        I["Ingest and standardize"]
        M["Match and merge"]
        G["Golden record store and cross-reference"]
        ST["Steward workbench"]
    end
    subgraph Consumers["Consumers"]
        BI["Analytics and reporting"]
        OPS["Operational apps via API"]
        ML["ML and AI features"]
    end
    S1 --> I
    S2 --> I
    S3 --> I
    S4 --> I
    I --> M --> G
    M -->|"Uncertain matches"| ST
    ST -->|"Decisions"| M
    G --> BI
    G --> OPS
    G --> ML
    G -.->|"Synchronize corrections (coexistence / centralized)"| S1
    G -.->|"Synchronize corrections (coexistence / centralized)"| S2
```

#### Registry-style Implementation: Cross-Reference Model

**Example: core MDM tables (SQL)**

```sql
-- Enterprise entity
CREATE TABLE mdm_person (
    master_id      VARCHAR(20) PRIMARY KEY,
    created_at     TIMESTAMP NOT NULL,
    status         VARCHAR(12) NOT NULL CHECK (status IN ('active','merged','retired'))
);

-- Cross-reference linking each source record to a master entity
CREATE TABLE mdm_xref (
    source_system  VARCHAR(40)  NOT NULL,
    source_key     VARCHAR(60)  NOT NULL,
    master_id      VARCHAR(20)  NOT NULL REFERENCES mdm_person(master_id),
    match_score    NUMERIC(5,4),
    match_method   VARCHAR(20),         -- 'rule','probabilistic','steward'
    linked_at      TIMESTAMP    NOT NULL,
    linked_by      VARCHAR(60),
    PRIMARY KEY (source_system, source_key)
);

-- Merge history (supports unmerge and audit)
CREATE TABLE mdm_merge_log (
    log_id         BIGINT PRIMARY KEY,
    surviving_id   VARCHAR(20) NOT NULL,
    absorbed_id    VARCHAR(20) NOT NULL,
    merged_at      TIMESTAMP   NOT NULL,
    decided_by     VARCHAR(60) NOT NULL,
    reason         VARCHAR(200)
);
```

Keep merge history so that incorrect merges can be reversed. A system that cannot unmerge is dangerous, because a wrong merge can attach one person's records to another.

### The MDM Process

```mermaid
flowchart LR
    A["1. Identify sources and attributes"] --> B["2. Profile and assess quality"]
    B --> C["3. Standardize and cleanse"]
    C --> D["4. Match: find candidate duplicates"]
    D --> E["5. Merge: apply survivorship to build golden record"]
    E --> F["6. Steward review of uncertain cases"]
    F --> G["7. Publish and distribute master data"]
    G --> H["8. Monitor, measure, and maintain"]
    H -->|"New and changed records"| C
```

#### Step 1 to 3: Profile, Standardize, Cleanse

Matching quality depends on input quality. Standardization typically includes trimming whitespace, normalizing case and punctuation, parsing composite fields, validating against reference data, and converting date and phone formats.

**Example: standardization before matching (Python)**

```python
import re
import unicodedata
import pandas as pd

def strip_accents(s: str) -> str:
    return "".join(c for c in unicodedata.normalize("NFKD", s) if not unicodedata.combining(c))

def norm_name(s):
    if pd.isna(s):
        return s
    s = strip_accents(str(s)).lower()
    s = re.sub(r"[^a-z\s'-]", " ", s)
    s = re.sub(r"\s+", " ", s).strip()
    return s

def prepare(df: pd.DataFrame) -> pd.DataFrame:
    out = df.copy()
    out["first_norm"] = out["first_name"].map(norm_name)
    out["last_norm"] = out["last_name"].map(norm_name)
    out["birth_date"] = pd.to_datetime(out["birth_date"], errors="coerce")
    return out
```

Preserve original values in a raw layer. Normalized values are for comparison only, because aggressive transformation (for example, stripping accents) can destroy legitimate information.

#### Step 4: Matching

Matching approaches fall into three families.

| Approach | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Deterministic (rule-based) | Exact or defined-rule agreement on key attributes (for example, same national ID, or same normalized name and birth date) | Transparent, easy to explain | Misses fuzzy variants, brittle to missing data |
| Probabilistic | Weighted comparison scores combined into a match likelihood (Fellegi-Sunter style) | Handles noise and partial data | Needs tuning and training data, harder to explain |
| Machine-learning assisted | Learned similarity and classification models | Can capture complex patterns | Needs labeled data, risk of bias, governance and explainability overhead |

Production programs often combine deterministic rules for high-confidence links with probabilistic scoring for the rest, and route the uncertain band to human stewards.

**Blocking and pair growth.** Comparing every record with every other requires:

$$\text{Pairs} = \binom{N}{2} = \frac{N(N-1)}{2}$$

For $N = 1{,}000{,}000$, this is about $5 \times 10^{11}$ pairs. Blocking restricts comparisons to records sharing a key, such as a normalized last-name prefix plus birth year, and multiple blocking passes reduce the chance of missing true matches.

**Normalized edit similarity.** With Levenshtein distance $d(a,b)$:

$$\text{sim}(a,b) = 1 - \frac{d(a,b)}{\max(|a|,|b|)}$$

**Fellegi-Sunter weights.** For each compared field $k$, let $m_k = P(\text{agree} \mid \text{match})$ and $u_k = P(\text{agree} \mid \text{non-match})$. The log-likelihood weight for agreement or disagreement is:

$$w_k^{agree} = \log_2\frac{m_k}{u_k}, \qquad w_k^{disagree} = \log_2\frac{1 - m_k}{1 - u_k}$$

The total score for a record pair is the sum of per-field weights:

$$W = \sum_{k} w_k$$

Pairs above an upper threshold $T_{upper}$ are classified as matches, pairs below a lower threshold $T_{lower}$ as non-matches, and pairs in between go to clerical review.

**Example: probabilistic scoring in Python**

```python
import math
from difflib import SequenceMatcher

# Illustrative m and u probabilities per field (must be estimated from data in practice)
PARAMS = {
    "last_name":  {"m": 0.95, "u": 0.01},
    "first_name": {"m": 0.92, "u": 0.02},
    "birth_date": {"m": 0.98, "u": 0.003},
    "barangay":   {"m": 0.90, "u": 0.05},
}

def field_agree(field, a, b):
    if a is None or b is None:
        return None  # missing: contribute no evidence
    if field in ("last_name", "first_name"):
        return SequenceMatcher(None, a, b).ratio() >= 0.88
    return a == b

def pair_score(rec_a: dict, rec_b: dict) -> float:
    total = 0.0
    for field, p in PARAMS.items():
        agree = field_agree(field, rec_a.get(field), rec_b.get(field))
        if agree is None:
            continue
        m, u = p["m"], p["u"]
        total += math.log2(m / u) if agree else math.log2((1 - m) / (1 - u))
    return total

T_UPPER, T_LOWER = 12.0, 4.0

def classify(score: float) -> str:
    if score >= T_UPPER:
        return "match"
    if score <= T_LOWER:
        return "non-match"
    return "review"

a = {"last_name": "dela cruz", "first_name": "maria", "birth_date": "1988-04-12", "barangay": "poblacion"}
b = {"last_name": "de la cruz", "first_name": "maria", "birth_date": "1988-04-12", "barangay": "poblacion"}
s = pair_score(a, b)
print(round(s, 2), classify(s))
```

**Output** (illustrative)

```text
27.84 match
```

The `m` and `u` values above are placeholders. In practice they are estimated from labeled samples or iterative methods, thresholds are tuned against a measured error budget, and `SequenceMatcher.ratio()` is a convenient heuristic that is not identical to normalized Levenshtein similarity. [Unverified: threshold values are dataset-specific]

**Evaluating matching performance.** With $TP$ true pairs found, $FP$ false pairs linked, and $FN$ true pairs missed:

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall} = \frac{TP}{TP + FN}, \qquad F_1 = \frac{2 \cdot \text{Precision} \cdot \text{Recall}}{\text{Precision} + \text{Recall}}$$

For person data, a false merge (low precision) is usually more harmful than a missed duplicate (low recall), because it can attach one person's records, benefits, or obligations to another. Many programs therefore set conservative auto-merge thresholds and send borderline pairs to stewards. [Inference]

#### Step 5: Survivorship and Golden Record Construction

Survivorship defines which value wins when matched records disagree.

| Strategy | Description | Best used for |
| --- | --- | --- |
| Source priority | Prefer the value from the most trusted source | Attributes with a clear authoritative system (for example, legal name from the civil registry) |
| Most recent | Prefer the latest updated value | Volatile attributes (contact details) |
| Most frequent | Prefer the value occurring most often across sources | Attributes confirmed by several systems |
| Most complete | Prefer the longest or most fully populated value | Free-text fields where truncation occurs |
| Verified over unverified | Prefer values with a verification flag | Attributes validated by a service or a person |
| Steward override | Manual decision, recorded with reason | Disputed or high-impact cases |

Survivorship is defined **per attribute**, not per record. A golden record commonly assembles its name from one source, its address from another, and its phone number from a third.

**Example: attribute-level survivorship in Python**

```python
from datetime import datetime

SOURCE_RANK = {"civil_registry": 1, "tax_system": 2, "permits_app": 3, "social_services": 4}  # 1 = most trusted

def pick_by_source(records, field):
    candidates = [r for r in records if r.get(field)]
    return min(candidates, key=lambda r: SOURCE_RANK[r["source"]])[field] if candidates else None

def pick_most_recent(records, field):
    candidates = [r for r in records if r.get(field)]
    return max(candidates, key=lambda r: r["updated_at"])[field] if candidates else None

def build_golden(records: list[dict]) -> dict:
    return {
        "last_name":  pick_by_source(records, "last_name"),
        "first_name": pick_by_source(records, "first_name"),
        "birth_date": pick_by_source(records, "birth_date"),
        "address":    pick_most_recent(records, "address"),
        "phone":      pick_most_recent(records, "phone"),
        "sources":    sorted({r["source"] for r in records}),
    }

recs = [
    {"source": "civil_registry",  "last_name": "Dela Cruz", "first_name": "Maria", "birth_date": "1988-04-12",
     "address": "12 Rizal St", "phone": None, "updated_at": datetime(2024, 3, 1)},
    {"source": "permits_app",     "last_name": "De la Cruz", "first_name": "Maria", "birth_date": None,
     "address": "45 Mabini Ave", "phone": "0917-000-0000", "updated_at": datetime(2026, 6, 15)},
]
print(build_golden(recs))
```

**Output** (illustrative)

```text
{'last_name': 'Dela Cruz', 'first_name': 'Maria', 'birth_date': '1988-04-12', 'address': '45 Mabini Ave', 'phone': '0917-000-0000', 'sources': ['civil_registry', 'permits_app']}
```

Record attribute-level **lineage** (which source supplied each surviving value and why) so that stewards and auditors can explain any value in the golden record.

#### Step 6: Stewardship Workflow

```mermaid
sequenceDiagram
    participant M as Match engine
    participant Q as Review queue
    participant S as Data steward
    participant G as Golden record store
    participant O as Source owner
    M->>Q: Pair with score between lower and upper thresholds
    Q->>S: Present candidate records side by side
    S->>S: Compare attributes and evidence
    alt Same entity
        S->>G: Approve merge and record reason
        G->>G: Apply survivorship, log merge
    else Different entities
        S->>G: Record "not a match" to suppress re-proposal
    else Insufficient evidence
        S->>O: Request verification at source
    end
    G-->>M: Feedback for threshold and rule tuning
```

Recording "not a match" decisions is important. Without it, the engine re-proposes the same pair on every run and stewards lose trust in the queue.

#### Step 7: Publishing and Distribution

| Pattern | Description |
| --- | --- |
| Query API | Consumers request a master entity by identifier or by search |
| Event publication | Changes (created, updated, merged, retired) are published for subscribers |
| Batch extract | Periodic file or table delivery for analytics |
| Write-back | Corrections are returned to source systems (coexistence and centralized styles) |

Merge and unmerge events must propagate to consumers. Otherwise a downstream system keeps referencing an identifier that no longer survives.

### Hierarchies and Relationships

Master data gains value from relationships: household membership, organizational parent-child structures, asset-to-location links, and administrative boundaries.

| Concern | Guidance |
| --- | --- |
| Multiple hierarchies | The same entities may need different hierarchies for different purposes (legal, operational, reporting). Manage each as a named, versioned hierarchy |
| Time variance | Hierarchies change (boundary changes, reorganizations). Store effective dates so historical reports use the structure valid at the time |
| Cycles | Prevent a node from being its own ancestor |
| Ragged or unbalanced trees | Support variable depth rather than forcing a fixed number of levels |

**Example: a versioned hierarchy and a recursive query (SQL)**

```sql
CREATE TABLE ref_admin_unit (
    unit_code      VARCHAR(12) NOT NULL,
    unit_name      VARCHAR(120) NOT NULL,
    parent_code    VARCHAR(12),
    level_name     VARCHAR(20) NOT NULL,   -- region, province, city, barangay
    effective_from DATE NOT NULL,
    effective_to   DATE,
    PRIMARY KEY (unit_code, effective_from)
);

-- All descendants of a city on a given date
WITH RECURSIVE tree AS (
    SELECT unit_code, unit_name, parent_code, level_name, 0 AS depth
    FROM ref_admin_unit
    WHERE unit_code = 'CITY-001'
      AND DATE '2026-10-02' >= effective_from
      AND (effective_to IS NULL OR DATE '2026-10-02' < effective_to)
    UNION ALL
    SELECT c.unit_code, c.unit_name, c.parent_code, c.level_name, t.depth + 1
    FROM ref_admin_unit c
    JOIN tree t ON c.parent_code = t.unit_code
    WHERE DATE '2026-10-02' >= c.effective_from
      AND (c.effective_to IS NULL OR DATE '2026-10-02' < c.effective_to)
)
SELECT * FROM tree ORDER BY depth, unit_code;
```

Recursive CTE syntax differs between engines (for example, whether `RECURSIVE` is required). The unit codes shown are placeholders.

### Identifiers and Keys

| Practice | Rationale |
| --- | --- |
| Use a surrogate enterprise identifier with no embedded meaning | Meaningful keys (such as ones embedding birth year or location) leak information and break when the underlying fact changes |
| Never reuse an identifier | Reuse silently attaches new meaning to old records |
| Keep national or external IDs as attributes, not as the master key | External IDs can be missing, wrong, shared, or changed by the issuing authority |
| Keep merged identifiers resolvable | Maintain a redirect from absorbed ID to surviving ID |
| Apply privacy controls to identifying attributes | Restrict, mask, or tokenize sensitive identifiers |

Identity and civil-registration data are highly sensitive, and legal requirements for collecting, linking, and sharing them vary by jurisdiction and sector. Organizations must consult their privacy and legal officers. This material is not legal advice.

### Governance, Roles, and Decision Rights

| Role | Responsibility in MDM and RDM |
| --- | --- |
| Executive sponsor | Funding, cross-domain conflict resolution, mandate for shared definitions |
| Governance council | Approves enterprise definitions, domain scope, match and survivorship policy, and thresholds for sensitive domains |
| Domain data owner | Accountable for the entity definition, quality targets, and risk acceptance for the domain |
| Master data steward | Resolves match review cases, maintains attribute rules, handles quality issues |
| Reference data steward | Maintains code sets, approves changes, publishes versions and crosswalks |
| MDM architect / engineer | Designs and operates the matching, merge, and distribution platform |
| Source system owner | Fixes capture defects at source and consumes corrected data |
| Privacy and security officers | Advise on identity linking, access, and retention |
| Data consumer | Uses master data per policy, reports discrepancies |

**Decisions that need explicit ownership**

- The business definition of each master entity (for example, what exactly is a "resident").
- The authoritative source per attribute.
- Match thresholds, auto-merge policy, and unmerge procedure.
- Survivorship rules per attribute.
- Who may create, change, and retire master records.
- Reference data change approval and effective-date policy.

**Example: master data policy decisions (YAML)**

```yaml
master_data_policy:
  domain: person
  entity_definition: >
    A natural person registered as a resident of the city, identified by one
    enterprise master_id regardless of how many source records exist.
  owner: city-civil-registrar
  steward_group: registry-data-stewards
  authoritative_sources:
    legal_name: civil_registry
    birth_date: civil_registry
    address: most_recent_verified
    contact_phone: most_recent
  matching:
    auto_merge_min_score: 14.0
    review_band: [5.0, 14.0]
    non_match_max_score: 5.0
    require_steward_for: [merge_involving_minor, merge_across_sensitive_programs]
  unmerge:
    allowed: true
    approval: domain_owner
    audit_retention_years: 10
  identifiers:
    master_id_format: opaque
    reuse_allowed: false
```

Values such as thresholds and retention years are illustrative and must be set by the accountable owner and legal advisers.

### Quality Metrics and KPIs

| Category | Metric | What it shows |
| --- | --- | --- |
| Duplicate control | Duplicate rate before and after matching | Effectiveness of entity resolution |
| Matching accuracy | Precision and recall on a labeled sample | Reliability of links |
| Completeness | Percentage of golden records with all required attributes | Fitness for use |
| Consistency | Cross-system attribute conflict rate | Alignment between sources |
| Steward workload | Review queue size, median age, resolution time | Operational health and staffing fit |
| Timeliness | Median lag from source change to golden-record update | Freshness |
| Reference data currency | Percentage of systems on the current code-set version | Distribution effectiveness |
| Code conformance | Percentage of values in transactional data that are valid reference codes | Reference data adoption |
| Coverage | Percentage of source records linked to a master identifier | Reach of the MDM capability |
| Reuse | Number of consuming systems and reports using master identifiers | Value realized |

$$\text{Duplicate rate} = \frac{\text{Records identified as duplicates of another record}}{\text{Total records}} \times 100\%$$



$$\text{Linkage coverage} = \frac{\text{Source records with a master identifier}}{\text{Total source records}} \times 100\%$$



$$\text{Reference conformance} = \frac{\text{Values found in the current valid code set}}{\text{Total values in the field}} \times 100\%$$

**Example: reference conformance check (SQL)**

```sql
SELECT
  100.0 * SUM(CASE WHEN r.code IS NOT NULL THEN 1 ELSE 0 END) / COUNT(*) AS conformance_pct
FROM permits p
LEFT JOIN ref_permit_type r
  ON r.code = p.permit_type
 AND p.submitted_at::date >= r.effective_from
 AND (r.effective_to IS NULL OR p.submitted_at::date < r.effective_to);
```

The `::date` cast is PostgreSQL-specific. Use the equivalent cast or function for other engines.

### MDM and RDM Tooling Landscape

| Category | Capability | Notes |
| --- | --- | --- |
| MDM platforms | Matching, survivorship, golden records, stewardship workbench, hierarchy management | Commercial and open-source options exist. Capabilities and licensing change frequently |
| Reference data management tools | Code set versioning, workflows, mapping, distribution | Sometimes bundled with MDM or governance suites |
| Entity resolution libraries | Probabilistic and ML-based linkage | Useful for building custom pipelines or prototyping |
| Data catalog and governance platforms | Glossary, ownership, lineage for master and reference assets | Provide the business context for definitions |
| Data quality tools | Profiling, standardization, address validation | Feed clean input to matching |
| Integration platforms | APIs, messaging, ETL/ELT for publishing and synchronization | Carry master data to consumers |
| Address and geocoding services | Standardize and locate addresses against authoritative registers | Value depends on coverage for the country |

Evaluate tools against requirements such as explainable matching, unmerge support, audit trails, scalability, privacy controls, and integration patterns. A tool does not replace ownership, defined policies, and stewardship.

### Linking MDM to AI, Analytics, and Data Products

- **Analytics** gain consistent dimensions (person, location, organization) and a trustworthy count of entities.
- **Machine learning** benefits from deduplicated entities and consistent categorical encodings. Duplicate entities across training and test splits can inflate measured accuracy.
- **Data products** use master identifiers as join keys so consumers can combine them without bespoke matching.
- **Reference data** supplies consistent categorical features and prevents silent label drift when code meanings change.
- **Entity resolution on people** can introduce bias if match quality differs across groups (for example, name transliteration differences). Measure match accuracy by subgroup where lawful and appropriate, and review for disparate impact. [Inference]

### Sustainability Considerations

- **Fewer duplicates, less storage.** Resolving duplicates and retiring redundant copies reduce storage, backup, and replication footprint.
- **Fewer one-off integrations.** Shared identifiers and canonical code sets reduce bespoke mapping jobs and the compute they consume.
- **Efficient matching.** Blocking, incremental matching of only new or changed records, and avoiding full recomputation reduce energy and cost. Tier matching frequency by domain criticality.
- **Lifecycle discipline.** Retire master records that are no longer needed under retention rules, and avoid indefinite accumulation of inactive entities.
- **Resilient stewardship.** Fund steward time, define deputies, and document rules so the capability survives staff turnover.
- **Right-sized architecture.** A registry-style approach may meet needs at lower cost and change effort than a full transactional hub. Choose the lightest style that satisfies the business requirement. [Inference]

### Common Anti-Patterns

| Anti-pattern | Why it fails | Remedy |
| --- | --- | --- |
| Buying an MDM tool before defining ownership and definitions | Technology cannot decide business meaning | Establish owners, entity definitions, and policy first |
| Boiling the ocean across all domains | Overwhelms capacity and delays value | Start with one or two high-pain domains |
| Aggressive auto-merge | False merges harm individuals and are hard to undo | Conservative thresholds, steward review, and unmerge capability |
| No unmerge or audit trail | Errors become permanent | Log merges and decisions; support reversal |
| Using external IDs (such as a national ID) as the only key | IDs may be missing, duplicated, or changed | Use an opaque enterprise identifier; keep external IDs as attributes |
| Fixing duplicates only in the hub | Source systems keep creating them | Prevent at capture with search-before-create and fix sources |
| Survivorship at record level only | Loses the best value per attribute | Define survivorship per attribute with lineage |
| Reference data copied into every system | Divergent versions and silent miscounts | Single authoritative source with versioned distribution |
| Reusing or deleting codes | Breaks historical meaning and reporting | Deprecate and retire with effective dates |
| Ignoring hierarchy history | Historical reports use the wrong structure | Version hierarchies with effective dates |
| Treating MDM as an IT project | Business meaning and risk are unowned | Business owners and stewards accountable |
| Ignoring privacy in linking | Linking can create new sensitivity and legal exposure | Privacy impact assessment, purpose limitation, access controls |
| One-time cleanup | Duplicates reappear | Continuous matching, monitoring, and source fixes |

### Implementation Roadmap

1. **Secure sponsorship and scope.** Tie the program to concrete business outcomes (for example, fewer duplicate service records, faster inter-department data sharing).
2. **Select initial domains.** Choose one or two domains with clear pain, accessible sources, and a willing owner.
3. **Define entities and ownership.** Agree the business definition, authoritative sources, owner, and stewards.
4. **Inventory and profile sources.** Document systems, attributes, identifiers, and baseline quality and duplicate rates.
5. **Inventory reference data.** Identify code sets in use, their divergences, and authoritative sources. Consolidate and publish versioned code sets with crosswalks.
6. **Design the architecture style.** Choose registry, consolidation, coexistence, or centralized based on source flexibility and urgency. Plan for phased evolution.
7. **Build standardization and matching.** Implement cleansing, blocking, matching, and conservative thresholds. Label a sample to measure precision and recall.
8. **Define survivorship and golden record rules** per attribute with lineage.
9. **Stand up stewardship.** Provide a review queue, decision recording, and feedback into rule tuning.
10. **Publish and integrate.** Expose master identifiers and golden records through APIs, events, or extracts. Propagate merges and unmerges.
11. **Prevent at source.** Add search-before-create checks, picklists backed by reference data, and validation at capture.
12. **Measure and report.** Track duplicate rate, coverage, conformance, steward workload, and consumer adoption.
13. **Extend and mature.** Add domains, hierarchies, and automation, and review policy and thresholds regularly.

### Worked Example: Municipal Resident and Reference Data Consolidation

**Scenario:** A local government operates a civil registry, a permits system, a social services system, and a tax system. Each holds its own resident records and its own list of barangays and status codes. Monthly reports require manual reconciliation, and residents are sometimes counted two or three times.

**Step 1: Ownership and definitions.** The Civil Registrar is named data owner for the resident domain. A governance council approves one definition of "resident" and designates the civil registry as the authoritative source for legal name and birth date.

**Step 2: Reference data first.** The team inventories code lists and finds four different barangay lists and three status code schemes.

| Code set | Systems using it | Variants found | Action |
| --- | --- | --- | --- |
| Barangay | 4 | 4 lists, 212 distinct spellings | Publish one authoritative list with codes and effective dates; add crosswalks |
| Resident status | 3 | 3 schemes (letters, words, numbers) | Adopt one scheme; map others through a crosswalk |
| Permit type | 2 | 2 lists with overlapping meanings | Merge with steward review; deprecate overlaps |

**Step 3: Profile and baseline.** The team profiles 480,000 source records across four systems.

| Metric | Baseline (illustrative) |
| --- | --- |
| Source records | 480,000 |
| Estimated distinct residents | 312,000 |
| Estimated duplicate rate across sources | 35.0% |
| Records with valid barangay code | 88.8% |

**Step 4: Architecture choice.** Because the source systems are hard to modify, the team starts with a **registry** style. It creates an enterprise `master_id`, a cross-reference table, and a golden-record view for reporting. It plans a later move toward coexistence for the registry system.

**Step 5: Matching.** The team standardizes names, defines blocking on a name prefix plus birth year, and combines deterministic rules (same registry ID) with probabilistic scoring. A labeled sample of 2,000 pairs gives illustrative measured performance.

| Measure | Result (illustrative) |
| --- | --- |
| Precision | 99.3% |
| Recall | 96.8% |
| Pairs routed to steward review | 2.4% of candidate pairs |

Auto-merge is set conservatively. Merges involving minors, and merges across programs with sensitive eligibility, always go to a steward.

**Step 6: Survivorship.** Legal name and birth date come from the civil registry. Address comes from the most recent verified update. Phone comes from the most recent value. Lineage records the origin of each value.

**Step 7: Distribution.** The golden record view and a lookup API are published. Merge events are published so subscribers can update references. Source systems add a search-before-create check against the master and replace free-text barangay with a picklist from the reference service.

**Step 8: Measure.**

**Output** (illustrative KPI movement after two quarters)

| Metric | Baseline | After 2 quarters |
| --- | --- | --- |
| Duplicate rate across sources | 35.0% | 6.5% |
| Source records linked to a master identifier | 0% | 96.0% |
| Valid barangay code conformance | 88.8% | 99.6% |
| Systems on current code-set version | 0 of 4 | 4 of 4 |
| Monthly reconciliation effort (staff hours) | 120 | 30 |
| Median steward review resolution time | n/a | 3 days |

These figures are hypothetical and illustrate the shape of improvement. Actual results depend on source data quality, system flexibility, steward capacity, privacy constraints, and adoption. The outcome holds because ownership and definitions were set first, reference data was consolidated before matching, merges are auditable and reversible, and duplicates are prevented at capture rather than only cleaned afterward.

**Conclusion**

Master and Reference Data Management give an organization a shared, trustworthy vocabulary of entities and codes. The essentials are:

- Distinguish master data (shared core entities), reference data (controlled value sets), and transactional data, and govern each appropriately.
- Establish business ownership, entity definitions, authoritative sources, and decision rights before choosing technology.
- Manage reference data with stable codes, effective dates, versioning, crosswalks, and a single distributed authoritative source.
- Choose the lightest MDM architecture style (registry, consolidation, coexistence, centralized) that meets the need, and plan phased evolution.
- Standardize before matching, use layered matching with blocking and measured precision and recall, and favor conservative merges with steward review and full unmerge capability.
- Define survivorship per attribute with lineage, use opaque enterprise identifiers, and propagate merges to consumers.
- Prevent duplicates and invalid codes at capture, and monitor duplicate rate, coverage, and conformance.
- Account for privacy, bias, and sustainability, tiering effort by criticality and keeping stewardship funded and resilient.

Organizations that manage master and reference data deliberately gain consistent counts, simpler integration, safer data sharing, and a reliable foundation for analytics and AI.

**Related Topics**

- Entity resolution and probabilistic record linkage
- Golden record design and survivorship rule engineering
- MDM architecture styles and implementation patterns
- Reference data standards (ISO 3166, ISO 4217, ISO 639) and code set versioning
- Hierarchy management and time-variant dimensions
- Data stewardship workbenches and review queue design
- Data quality management for critical data elements
- Data governance operating models and roles
- Identity resolution, privacy, and linking risk assessment
- Customer, citizen, and single-view-of-entity programs
- Geospatial master data and address management
- Canonical data models and integration patterns
- Data catalog and business glossary management
- Entity resolution fairness and bias evaluation
- Master data lifecycle, retention, and retirement
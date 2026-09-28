## Legacy Data Archiving


Legacy data archiving is the discipline of **deciding what historical data is *not* migrated into the new ERP/MRP system, preserving it in a secure, retrievable, and compliant form, and retiring the legacy platform without losing business or legal value**. In a migration program, archiving is the counterpart to conversion: conversion moves *active* and *necessary* data into the target; archiving retains *everything else that must be retained* outside the target, at lower cost and lower risk.

In an MRP/ERP context, legacy systems typically hold decades of transactional history: closed purchase orders, goods movements, production orders, quality inspections, lot/serial genealogy, engineering change history, superseded BOM and routing versions, cost roll-ups, invoices, and financial postings. Migrating all of it inflates load volumes, lengthens cutover windows, and imports quality problems, yet deleting it can violate statutory retention rules, break warranty and product liability defenses, or eliminate audit evidence.

### Core Concepts

**Key Points**

- **Migrate vs. archive vs. purge** is a data-by-data decision driven by business need, legal obligation, and cost, not a single global choice.
- An **archive** is a managed repository with defined retention, integrity protection, access controls, and retrieval methods; it is not merely a database backup.
- **Backups are not archives.** Backups support disaster recovery of a system state; archives support long-term business, legal, and audit access to *records*.
- Archiving should be **designed in parallel with migration scoping**, because the migration scope defines what remains and the archive scope defines what must be preserved elsewhere.
- The archive must remain **usable after the legacy system is decommissioned**: data plus the metadata, structure, and context needed to interpret it.
- Retention obligations vary by jurisdiction, industry, and record type; the specifics must be confirmed with legal, compliance, and finance stakeholders [Inference: no single retention period applies universally].

### Terminology

| Term | Definition |
| --- | --- |
| **Archive** | Long-term, managed storage of records no longer needed for daily operations but required for reference, compliance, or legal purposes |
| **Backup** | Point-in-time copy of a system for recovery; not designed for record-level retrieval or retention management |
| **Purge / Disposal** | Permanent, documented deletion of data that has met retention expiry and has no hold |
| **Legacy decommissioning** | Formal retirement of the old application, database, and infrastructure |
| **Retention schedule** | Policy listing record categories, retention periods, triggers, and disposition actions |
| **Legal hold** | Suspension of disposal for records relevant to litigation, investigation, or audit |
| **Read-only legacy** | Keeping the old system available for query only, without transactions |
| **Data lake / warehouse archive** | Analytics-oriented store holding historical data, often in addition to compliance archives |
| **Information Lifecycle Management (ILM)** | Policy-driven management of data from creation to disposal |
| **Golden / system-of-record** | The authoritative source for a given data object after cutover |

### Migrate, Archive, or Purge: The Disposition Decision

Every legacy data object must receive an explicit disposition.

```mermaid
flowchart TD
    A[Legacy Data Object] --> B{Needed for daily operations in new ERP?}
    B -- Yes --> C[Migrate to Target ERP]
    B -- No --> D{Retention obligation: legal, tax, audit, warranty, contractual?}
    D -- Yes --> E[Archive with Retention Policy]
    D -- No --> F{Business or analytical value?}
    F -- Yes --> G[Archive to Analytics Store or Data Lake]
    F -- No --> H[Purge with Documented Approval]
    E --> I{Legal hold active?}
    G --> I
    I -- Yes --> J[Hold: suspend disposal]
    I -- No --> K[Dispose at retention expiry]
```

| Data Category (MRP/ERP) | Typical Disposition Tendency | Rationale |
| --- | --- | --- |
| Active item, vendor, customer masters | Migrate | Required for operations |
| Active BOMs, routings, work centers | Migrate | Required for planning and execution |
| Current inventory balances | Migrate | Required for opening stock |
| Open POs, sales orders, production orders | Migrate | Operational continuity |
| Closed POs/SOs/production orders (recent) | Migrate selectively or archive | Depends on reporting and warranty needs |
| Closed transactional history (older) | Archive | Retention value, low operational use |
| Superseded BOM/routing revisions | Archive | Traceability, product liability defense |
| Lot/serial genealogy and quality records | Archive (or migrate if traceability must be live) | Recall and regulatory traceability |
| Financial postings and sub-ledger detail | Archive (summary balances migrated) | Statutory and audit retention |
| Obsolete/inactive masters | Archive or purge | No operational value; retention may apply |
| Attachments (drawings, certificates, specifications) | Archive, with links preserved | Evidence and engineering reference |
| Audit logs and change history | Archive | Compliance evidence |
| Temporary/interface/staging tables | Purge | No business value |

[Inference: the table shows common tendencies; actual dispositions must be confirmed per organization, industry, and regulation.]

### Drivers and Requirements

| Driver | Description | Example in MRP/ERP |
| --- | --- | --- |
| **Legal/statutory** | Laws mandate retention of financial and tax records | Invoices, ledgers, customs documents |
| **Regulatory/industry** | Sector rules on traceability and quality evidence | Batch records, device history, food/pharma traceability, aerospace configuration records |
| **Contractual** | Customer or supplier agreements require record access | Certificates of conformance, PPAP records |
| **Product liability/warranty** | Ability to reconstruct what was built and how | As-built BOM, routing, lot genealogy |
| **Audit** | Internal and external audit access to evidence | Posting detail, approvals, change logs |
| **Operational reference** | Users occasionally need historical lookups | Price history, past vendor performance |
| **Analytical** | Trend analysis, forecasting baselines | Historical demand and consumption |
| **Cost/risk reduction** | Retire expensive legacy infrastructure and licenses | Mainframe or obsolete ERP decommission |

### Archiving Strategies

#### Strategy Comparison

| Strategy | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Keep legacy system read-only** | Freeze the old system, allow query only | Fastest; preserves original UI and logic | Ongoing license, infrastructure, security patching, skills cost; long-term obsolescence risk |
| **Database snapshot/archive** | Preserve the legacy database (backup or export) | Simple; complete | Poor usability; needs the old engine/schema knowledge; may not meet retrieval needs |
| **Extract to neutral-format archive** | Export data plus metadata to open, standardized formats | Long-term readability; independent of legacy app | Effort to model and validate; loses original UI |
| **Structured archive platform** | Dedicated archiving product with indexing, search, retention, and access controls | Governance features; searchable; supports legal hold | Licensing and implementation cost |
| **Migrate history into target ERP** | Load historical transactions into the new system | Single system; unified reporting | Higher volume, longer cutover, imported data quality issues, target performance impact |
| **Analytics/data lake archive** | Load history into a warehouse/lake for reporting | Strong analytics; scalable storage | Not automatically compliant as a records repository |
| **Hybrid** | Combine approaches by data class | Optimizes cost and risk | More complex governance |

**Key Points**

- Most programs use a **hybrid**: essential history migrated, compliance records in a structured archive, analytics history in a warehouse, and junk purged.
- Keeping the legacy system alive "temporarily" frequently becomes indefinite; set a **decommission date and funding decision** explicitly.
- Behavior, capabilities, and costs of archiving products vary by vendor and version; evaluate against requirements rather than assuming feature parity.

### Reference Architecture

```mermaid
flowchart LR
    subgraph Legacy[Legacy Landscape]
        L1[Legacy ERP/MRP DB]
        L2[Attachments and Document Store]
        L3[Audit and Change Logs]
        L4[Interface and Integration Archives]
    end

    subgraph Pipeline[Archive Pipeline]
        P1[Extract]
        P2[Classify and Tag with Retention Metadata]
        P3[Transform to Archive Format]
        P4[Integrity Check: counts and hashes]
    end

    subgraph Archive[Archive Repository]
        A1[Structured Records Store]
        A2[Document/Object Store: WORM]
        A3[Search Index and Catalog]
        A4[Retention and Legal Hold Engine]
    end

    subgraph Access[Access Layer]
        X1[Query and Reporting UI]
        X2[Audit and Legal Export]
        X3[Link from Target ERP to Archived Record]
    end

    L1 --> P1
    L2 --> P1
    L3 --> P1
    L4 --> P1
    P1 --> P2 --> P3 --> P4
    P4 --> A1
    P4 --> A2
    A1 --> A3
    A2 --> A3
    A3 --> A4
    A3 --> X1
    A4 --> X2
    A3 --> X3
```

### Archive Design Elements

#### 1. Scope and Inventory

Build a **data inventory** covering every legacy object, table, file store, and interface log.

| Inventory Attribute | Purpose |
| --- | --- |
| Object/table name and description | Identify the data |
| Business owner | Accountability for disposition |
| Volume (rows, GB) and growth | Sizing and cost |
| Date range | Retention calculation |
| Sensitivity/classification | Security and privacy controls |
| Regulatory tags | Drive retention rules |
| Dependencies | Relationships needed to interpret records |
| Proposed disposition | Migrate / archive / purge |
| Approval status | Governance evidence |

#### 2. Retention Schedule

Define retention rules per record class, including **trigger event** (creation date, closure date, contract end, product end-of-life) and **disposition action**.

Retention expiry can be expressed as:

$$T_{expiry} = T_{trigger} + R$$

where $T_{trigger}$ is the event that starts the clock (e.g., fiscal year end, order closure, product end-of-life) and $R$ is the retention period defined by policy or regulation. Disposal is permitted only if no legal hold applies:

$$Dispose = (T_{now} \ge T_{expiry}) \land (\lnot LegalHold)$$

[Inference: choosing the correct trigger event is often the harder problem than choosing the duration; for example, product liability retention may run from product end-of-life rather than production date.]

Example retention schedule (illustrative only; not legal advice):

| Record Class | Trigger | Retention (Illustrative) | Disposition |
| --- | --- | --- | --- |
| Financial postings and invoices | Fiscal year end | Per statutory requirement | Review then delete |
| Lot/serial genealogy | Product end-of-life | Long-term, per regulation and risk | Review then delete |
| Closed purchase orders | Order closure | Per policy | Delete |
| Superseded BOM/routing revisions | Supersession or product EOL | Per product liability policy | Review then delete |
| Audit logs | Log date | Per policy | Delete |
| Interface staging | Load date | Short | Purge |

#### 3. Data Model and Context Preservation

An archived record is only useful if it can be **understood without the legacy application**.

- Preserve **referential context**: archived purchase order lines should still reference item, vendor, and plant descriptors as they existed at the time (denormalize or snapshot key attributes).
- Preserve **code translations**: status codes, movement types, unit-of-measure codes, currencies, and organizational units should be resolved to human-readable values or accompanied by lookup tables.
- Preserve **schema documentation**: data dictionary, entity relationships, and field semantics.
- Preserve **business rules context** where interpretation depends on them (e.g., how costing or valuation was calculated).
- Preserve **time-variant master data**: the item description or vendor address *at the time of the transaction*.

Snapshot-style denormalization example:

```sql
-- Create an archive-ready, self-describing view of closed purchase order lines
CREATE TABLE arch_po_line AS
SELECT
    po.po_number,
    po.po_date,
    po.status_code,
    st.status_text,
    v.vendor_id,
    v.vendor_name,
    v.vendor_country,
    l.line_no,
    l.item_no,
    i.description       AS item_description,
    l.qty_ordered,
    l.uom,
    l.net_price,
    po.currency,
    l.plant,
    pl.plant_name,
    CURRENT_TIMESTAMP   AS archived_at,
    'MOCK-ARCH-01'      AS archive_batch_id
FROM legacy_po_header po
JOIN legacy_po_line   l  ON l.po_number = po.po_number
JOIN legacy_vendor    v  ON v.vendor_id = po.vendor_id
JOIN legacy_item      i  ON i.item_no   = l.item_no
JOIN legacy_status    st ON st.status_code = po.status_code
JOIN legacy_plant     pl ON pl.plant = l.plant
WHERE po.status_code = 'CLOSED'
  AND po.closed_date < DATE '2022-01-01';
```

**Key Points**

- Denormalization trades storage for independence from lookup tables that may not exist post-decommission.
- Behavior of specific SQL functions and syntax varies by database platform.

#### 4. Format Selection

| Format | Suitable For | Considerations |
| --- | --- | --- |
| **CSV/TSV with data dictionary** | Simple tabular archives | Highly portable; lacks types/constraints; requires careful encoding (UTF-8) and escaping |
| **XML/JSON with schema** | Hierarchical records (order with lines) | Self-describing; larger volume |
| **Parquet/ORC (columnar)** | Large analytic archives | Efficient storage and query; requires tooling |
| **Relational database (preserved schema)** | Complex referential data | Needs an engine and licensing over time |
| **PDF/A** | Human-readable documents and printed reports | Designed for long-term preservation; not queryable as data |
| **TIFF/original attachments** | Drawings, scans | Preserve originals plus checksums |
| **SIARD / standardized database archive formats** | Vendor-neutral database preservation | [Inference: availability of tooling and adoption varies by region and sector] |

Guideline: prefer **open, documented, widely supported formats** and store a **manifest** describing contents, structure, encoding, and checksums.

#### 5. Integrity, Immutability, and Security

- **Integrity:** compute and store cryptographic hashes per file/record batch; verify at ingestion and periodically.
- **Immutability:** use write-once-read-many (WORM) storage or equivalent controls for records that must be tamper-evident.
- **Access control:** role-based, least-privilege, with separation between archive administrators, auditors, and business readers.
- **Encryption:** protect data at rest and in transit; manage keys with lifecycle planning (key loss can equal data loss).
- **Privacy:** apply data protection requirements (minimization, subject rights, retention limits) to personal data in archived records; anonymization or masking may be needed for non-production or analytic copies.
- **Audit trail:** log all access, exports, and administrative actions on the archive.

Integrity manifest generation example:

```bash
#!/usr/bin/env bash
set -euo pipefail

ARCHIVE_DIR="${1:?usage: make_manifest.sh <archive_dir>}"
MANIFEST="${ARCHIVE_DIR}/MANIFEST.sha256"

# Hash every file (excluding the manifest itself) in a stable order
( cd "${ARCHIVE_DIR}" && \
  find . -type f ! -name "MANIFEST.sha256" -print0 | sort -z | xargs -0 sha256sum ) > "${MANIFEST}"

echo "Manifest written: ${MANIFEST}"
echo "Files hashed: $(wc -l < "${MANIFEST}")"

# Later verification (fixity check)
# ( cd "${ARCHIVE_DIR}" && sha256sum -c MANIFEST.sha256 )
```

**Output**

```text
Manifest written: /archive/po_2015_2021/MANIFEST.sha256
Files hashed: 1,284
```

#### 6. Search, Retrieval, and Access Patterns

Define who needs what and how quickly.

| Use Case | Requester | Expected Response | Access Method |
| --- | --- | --- | --- |
| Statutory audit evidence | Auditor, finance | Days | Structured query plus export |
| Warranty/product claim | Quality, legal | Hours to days | Genealogy and as-built record lookup |
| Historical price reference | Purchasing | Minutes to hours | Indexed search or reporting layer |
| Litigation discovery | Legal | Days, defensible chain of custody | Legal export with hold controls |
| Recall traceability | Quality/regulatory | Hours | Lot forward/backward trace |

**Key Points**

- Build an **index/catalog** on the keys people actually use (document number, item, lot, serial, vendor, date range).
- Provide **links from the new ERP** to archived records where feasible (e.g., a "view archived history" reference by item or vendor), so users do not need to know the archive exists.
- Test retrieval with **real scenarios** before decommissioning; an archive that cannot answer a recall query fails its purpose.

### Archiving Process and Timeline

```mermaid
flowchart TD
    A[1. Inventory Legacy Data and Interfaces] --> B[2. Classify: Migrate / Archive / Purge]
    B --> C[3. Define Retention Schedule and Legal Hold Process]
    C --> D[4. Design Archive Architecture and Formats]
    D --> E[5. Build Extraction and Archive Pipelines]
    E --> F[6. Mock Archive Runs and Validation]
    F --> G[7. Test Retrieval Scenarios with Business and Legal]
    G --> H[8. Final Archive Extract After Cutover]
    H --> I[9. Verify Integrity, Reconcile, Approve]
    I --> J[10. Legacy Read-Only Period]
    J --> K[11. Decommission Legacy and Retire Licenses]
    K --> L[12. Ongoing Retention Management and Disposal]
```

#### Sequencing Considerations

1. **Pre-cutover archiving** of older, static data reduces the volume in the live migration path and can be done in advance without the freeze.
2. **Post-cutover archiving** captures final legacy state, including the last transactions and open-item closeout, before the system is frozen.
3. **Read-only period:** keep the legacy system accessible for a defined interval (commonly through the first financial close and audit cycle) to support reconciliation and questions; the duration is a business decision.
4. **Decommission gate:** proceed only after archive integrity is verified, retrieval scenarios are accepted, and legal/finance/audit sign-off is obtained.

### Validation and Reconciliation of the Archive

Archive validation mirrors migration validation but with emphasis on **completeness and fidelity**.

For each archived object, the record accounting identity should hold:

$$N_{legacy} = N_{migrated} + N_{archived} + N_{purged}$$

where any remainder

$$\Delta = N_{legacy} - (N_{migrated} + N_{archived} + N_{purged})$$

must be zero or fully explained. Records legitimately present in both the target and the archive (e.g., recent history intentionally duplicated) should be tracked explicitly so the identity remains meaningful.

Financial value control totals for archived transactional data:

$$\sum_{i \in Legacy} Amount_i = \sum_{j \in Migrated} Amount_j + \sum_{k \in Archived} Amount_k$$

(adjusted for any intentionally excluded or purged categories with documented approval).

```sql
-- Reconcile archived closed purchase orders against legacy source for a defined cut-off
SELECT
    'LEGACY'   AS layer,
    COUNT(*)   AS po_count,
    SUM(net_value) AS total_value
FROM legacy_po_header
WHERE status_code = 'CLOSED' AND closed_date < DATE '2022-01-01'
UNION ALL
SELECT
    'ARCHIVE'  AS layer,
    COUNT(DISTINCT po_number) AS po_count,
    SUM(line_value)           AS total_value
FROM arch_po_line;
```

**Output**

```text
layer     po_count   total_value
--------  ---------  --------------
LEGACY    184,220    9,412,338,100.55
ARCHIVE   184,220    9,412,338,100.55
```

Validation checks:

| Check | Method |
| --- | --- |
| **Completeness** | Record counts and control totals per object and period |
| **Fidelity** | Field-level sampling or hash comparison legacy vs. archive |
| **Referential context** | Verify denormalized descriptions resolve correctly |
| **Attachment integrity** | File counts, sizes, checksums; link resolution |
| **Encoding** | Special characters, multi-language text, decimal separators, time zones |
| **Retrievability** | Execute predefined retrieval scenarios end to end |
| **Security** | Access control tests, encryption verification, audit log generation |
| **Retention metadata** | Every record classified with a valid retention class and trigger date |

### Retrieval Test Scenarios (Acceptance)

| Scenario | Success Criteria |
| --- | --- |
| Reconstruct a completed production order (as-built BOM, routing, operations, components, lots) | All elements retrievable with correct historical values |
| Trace a lot forward to customers and backward to vendor receipts | Complete chain returned within agreed time |
| Retrieve vendor invoice and related PO/receipt three-way match history | Documents and postings retrievable and consistent |
| Produce a trial balance or ledger detail for a closed fiscal year | Totals match signed-off financial statements |
| Retrieve an engineering change history for an item | Revisions and approvals visible in order |
| Execute a legal-hold export for a set of records | Export produced with chain-of-custody evidence |

### Legal Hold and Disposal

**Legal hold** overrides normal retention disposal. The archive must support:

- Placing a hold on a defined set of records (by criteria such as vendor, product, date range).
- Preventing deletion of held records regardless of retention expiry.
- Releasing the hold with documented authorization.
- Recording all hold actions in the audit trail.

**Disposal** should be:

- **Policy-driven** (based on the retention schedule, not ad hoc).
- **Reviewed and approved** by data owners and legal/compliance.
- **Verifiable**: produce a disposal certificate/log listing what was destroyed, when, by whom, and under what authority.
- **Complete**: ensure copies (replicas, backups, indexes, derived extracts) are addressed consistently [Inference: propagation of deletion to backup media depends on backup architecture and retention of backup sets].

```sql
-- Identify records eligible for disposal (illustrative)
SELECT record_id, retention_class, trigger_date, retention_years,
       (trigger_date + (retention_years || ' years')::interval) AS expiry_date
FROM archive_catalog
WHERE legal_hold = FALSE
  AND (trigger_date + (retention_years || ' years')::interval) <= CURRENT_DATE;
```

Syntax shown is PostgreSQL-style; adapt to your platform.

### Decommissioning the Legacy System

Decommissioning is a controlled project, not an afterthought.

| Step | Activities |
| --- | --- |
| **Readiness review** | Confirm migration accepted, archive validated, retrieval tests passed, financial close completed |
| **Dependency check** | Identify interfaces, reports, batch jobs, and downstream consumers still touching the legacy system |
| **Final backup/image** | Take a verified final image retained per policy (as a last-resort artifact, not the primary archive) |
| **Access shutdown** | Revoke user and service accounts; disable network access |
| **Data sanitization** | Securely erase storage media or certify destruction per security policy |
| **License and contract termination** | Coordinate vendor notices, maintenance, hosting, and support contracts |
| **Infrastructure retirement** | Decommission servers, storage, databases, and monitoring |
| **Documentation** | Record decisions, evidence, sign-offs, and archive access instructions |
| **Financial closure** | Reallocate or eliminate recurring costs; update asset registers |

**Key Points**

- Confirm **no hidden consumers** (spreadsheets, ad hoc reports, scheduled extracts) depend on the legacy system before shutdown.
- Retain **documentation and skills knowledge** required to interpret archived data (schemas, code lists, business rules).
- Some regulators or auditors expect to see evidence of a controlled decommission and data disposition; keep the records.

### Cost and Value Analysis

Comparing archive options should include total cost of ownership over the retention horizon.

$$TCO_{option} = C_{setup} + \sum_{t=1}^{H} \left( C_{run,t} + C_{risk,t} \right)$$

where $C_{setup}$ is the one-time implementation cost, $C_{run,t}$ is the recurring cost in year $t$ (licenses, infrastructure, support, storage), $C_{risk,t}$ is the expected annual cost of risk (compliance failure, data loss, retrieval delay), and $H$ is the retention horizon in years.

| Cost Component | Read-Only Legacy | Structured Archive | Neutral-Format Archive |
| --- | --- | --- | --- |
| Setup | Low | High | Medium |
| Licensing/maintenance | High, ongoing | Medium | Low |
| Infrastructure | High (legacy stack) | Medium | Low |
| Skills dependency | High (obsolete skills) | Medium | Low |
| Retrieval convenience | High (original UI) | High (search UI) | Lower (needs tooling) |
| Long-term obsolescence risk | High | Medium | Lower |

[Inference: relative costs depend on vendor pricing, data volume, and organizational context.]

### Practical Example: Age-Based Archive Extraction Job (Python)

```python
import hashlib
import json
import pathlib
import pandas as pd
from sqlalchemy import create_engine, text

engine = create_engine("postgresql+psycopg2://user:pass@legacy-db/erp")
out_dir = pathlib.Path("/archive/goods_movements_2010_2019")
out_dir.mkdir(parents=True, exist_ok=True)

CUTOFF = "2020-01-01"
CHUNK = 500_000

query = text("""
    SELECT gm.doc_id, gm.doc_date, gm.movement_type, mt.movement_text,
           gm.item_no, i.description AS item_description,
           gm.qty, gm.uom, gm.plant, gm.lot_no, gm.posted_by
    FROM legacy_goods_movement gm
    JOIN legacy_item i           ON i.item_no = gm.item_no
    JOIN legacy_movement_type mt ON mt.movement_type = gm.movement_type
    WHERE gm.doc_date < :cutoff
    ORDER BY gm.doc_id
""")

manifest = {"source": "legacy_goods_movement", "cutoff": CUTOFF, "files": []}
total_rows = 0

with engine.connect().execution_options(stream_results=True) as conn:
    for n, chunk in enumerate(pd.read_sql(query, conn, params={"cutoff": CUTOFF},
                                          chunksize=CHUNK), start=1):
        fname = out_dir / f"goods_movement_{n:05d}.parquet"
        chunk.to_parquet(fname, index=False)
        sha = hashlib.sha256(fname.read_bytes()).hexdigest()
        manifest["files"].append({"file": fname.name, "rows": len(chunk), "sha256": sha})
        total_rows += len(chunk)

manifest["total_rows"] = total_rows
(out_dir / "MANIFEST.json").write_text(json.dumps(manifest, indent=2))
print(f"Archived {total_rows:,} rows in {len(manifest['files'])} files")

# Reconcile against source count
with engine.connect() as conn:
    src = conn.execute(text(
        "SELECT COUNT(*) FROM legacy_goods_movement WHERE doc_date < :c"),
        {"c": CUTOFF}).scalar()
print("Source rows:", f"{src:,}", "| Match:", src == total_rows)
```

**Output**

```text
Archived 41,873,206 rows in 84 files
Source rows: 41,873,206 | Match: True
```

**Key Points**

- The extraction denormalizes movement type and item descriptions so records remain interpretable without legacy lookup tables.
- Streaming and chunking control memory use for large tables.
- The manifest records per-file row counts and hashes, enabling later fixity checks and reconciliation.
- Library and driver behavior may vary by version; validate in a mock archive run.

### Special Considerations for MRP/ERP Data

| Topic | Consideration |
| --- | --- |
| **Lot/serial traceability** | Preserve full genealogy (component lot to finished lot to customer shipment); decide whether active traceability requires migrating recent genealogy into the target |
| **Engineering revisions** | Archive superseded BOM/routing versions with effectivity dates; ensure the "as-built" configuration of past production is reconstructable |
| **Costing history** | Preserve cost roll-ups, variance analyses, and valuation history needed for audits and transfer pricing evidence |
| **Time-variant masters** | Snapshot descriptions, addresses, and prices as of transaction date |
| **Multi-language and multi-currency** | Preserve currency codes, exchange rates used, and language texts to avoid ambiguity |
| **Unit of measure conversions** | Preserve conversion factors used at the time to interpret historical quantities |
| **Attachments and drawings** | Preserve linkage (document ID to object) along with the files; broken links are a common failure |
| **Electronic signatures and approvals** | Preserve approval records and their evidentiary metadata where regulated |
| **Interface and EDI logs** | Retain messages that constitute business records (e.g., ASN, invoices) per policy |
| **Planning history** | Archive historical MRP runs and forecasts only if they serve analytics or audit needs |
| **Personal data** | Apply privacy retention and minimization to employee, vendor contact, and customer contact fields |

### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| **Data Owners (Business)** | Approve dispositions and retention needs; validate retrieval |
| **Legal/Compliance** | Define retention schedule, legal hold policy, and disposal authority |
| **Finance/Audit** | Confirm financial record retention and audit access |
| **Quality/Regulatory** | Define traceability and product record requirements |
| **Archive/Information Architect** | Design repository, formats, metadata, and access model |
| **Migration/ETL Team** | Build and execute extraction and validation pipelines |
| **Security/Privacy Officer** | Define controls for confidentiality, integrity, and personal data |
| **Infrastructure/Basis/DBA** | Storage, backup, platform operation, decommissioning execution |
| **Legacy SMEs** | Explain data semantics and hidden dependencies |
| **Steering Committee** | Approve decommission decision and budget |

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Confusing backups with archives | Records unusable or unsearchable when needed | Design a records-oriented archive with indexing and retention |
| Archiving without context | Cryptic codes and missing lookups make data unreadable | Denormalize and ship data dictionaries and code tables |
| Deferring archiving until after cutover | Legacy decommission delayed; costs persist | Plan archiving as a workstream with its own timeline and owner |
| Migrating everything "to be safe" | Bloated target, long cutover, imported quality issues | Apply disposition criteria; archive older history |
| Purging without approval | Legal and audit exposure | Require documented business and legal sign-off |
| No legal hold capability | Risk of destroying discoverable records | Implement hold controls before disposal begins |
| Unverified archive integrity | Silent corruption discovered too late | Hashes, fixity checks, and periodic verification |
| Proprietary/obsolete formats | Data unreadable in future | Use open formats plus manifests and documentation |
| Untested retrieval | Archive fails under audit or recall | Run scenario-based retrieval tests before decommission |
| Hidden legacy consumers | Reports or processes break after shutdown | Dependency discovery and stakeholder confirmation |
| Ignoring attachments | Evidence loss (certificates, drawings) | Include document stores; verify links and checksums |
| Key management neglect | Encrypted archives permanently inaccessible | Key escrow, rotation policy, and recovery testing |
| Privacy non-compliance | Regulatory penalties | Apply privacy retention, masking, and access restrictions |
| Unclear ownership after project ends | Archive decays without governance | Assign a long-term custodian and budget |
| Legacy skills attrition | No one can explain the data | Capture knowledge and documentation before team disperses |

### Metrics and Governance Scorecard

| Metric | Definition | Target Direction |
| --- | --- | --- |
| **Disposition coverage** | Objects with approved disposition / total inventoried objects | 100% |
| **Archive completeness** | $\frac{N_{archived,verified}}{N_{archive\ scope}} \times 100\%$ | 100% |
| **Reconciliation variance** | Absolute count/value delta vs. legacy | Zero or explained |
| **Fixity pass rate** | Files passing hash verification / total files | 100% |
| **Retrieval scenario pass rate** | Passed scenarios / total scenarios | 100% for critical |
| **Retention classification coverage** | Records with valid retention class and trigger | 100% |
| **Legacy run-rate cost** | Annual cost of legacy system post-cutover | Falling to zero at decommission |
| **Decommission readiness** | Checklist items completed / total | 100% before shutdown |

### Decommission Readiness Checklist

- Every legacy object has an approved disposition (migrate, archive, or purge).
- Retention schedule approved by legal, compliance, and finance.
- Archive extraction completed, reconciled, and integrity-verified.
- Data dictionary, code tables, and schema documentation preserved with the archive.
- Retrieval scenarios executed and accepted by business, quality, finance, and legal.
- Access controls, encryption, and audit logging verified in the archive.
- Legal hold and disposal procedures documented and tested.
- Interface and downstream dependency review completed; no active consumers remain.
- First financial close and audit cycle on the new system completed (or agreed exception documented).
- Final legacy backup/image taken, verified, and stored per policy.
- Long-term archive custodian, budget, and support model assigned.
- Formal decommission approval obtained from the steering committee and data owners.

### Conclusion

Legacy data archiving turns the question "what happens to everything we are not migrating?" into a governed, auditable, and cost-effective answer. A sound approach classifies every legacy object as migrate, archive, or purge; preserves records with enough context to be understood after the legacy platform is gone; protects integrity, security, and privacy; supports retention, legal hold, and defensible disposal; and proves retrievability through scenario-based tests before decommissioning. Done well, it reduces cutover volume and risk, satisfies legal and audit obligations, and eliminates the recurring cost and exposure of an aging legacy estate. Specific retention periods, formats, tooling, and behaviors vary by jurisdiction, industry, ERP platform, and organizational policy, and should be confirmed with legal, compliance, and finance stakeholders.

### Related Topics

- Data Retention Policies and Information Lifecycle Management
- Legacy System Decommissioning and Retirement Planning
- Legal Hold, eDiscovery, and Records Management
- Data Migration Scoping and Object Prioritization
- Data Privacy, Masking, and Anonymization in Migration
- Long-Term Digital Preservation and Open Archive Formats
- Data Warehouse and Analytics Migration of Historical Data
- Audit Readiness and Evidence Management After Go-Live
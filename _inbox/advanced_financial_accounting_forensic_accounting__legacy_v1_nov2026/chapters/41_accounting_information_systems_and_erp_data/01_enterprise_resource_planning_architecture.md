## Enterprise Resource Planning Architecture


### Purpose and Forensic Context

An **Enterprise Resource Planning (ERP) system** is an integrated suite of software modules that supports core business processes (finance, procurement, sales, inventory, manufacturing, human resources) on a shared data model and a common technical platform. **ERP architecture** describes how that suite is organized: the layers (presentation, application, database), the modules and their integration points, the master and transactional data structures, the security and control framework, the deployment model (on-premises, cloud, hybrid), and the interfaces to external systems.

For accounting and forensic professionals, ERP architecture matters because the ERP is usually the **system of record** for financial reporting and the primary source of electronic evidence. Understanding it enables:

1. **Data acquisition.** Knowing which tables, logs, and interfaces hold the relevant evidence, and how to extract them completely and defensibly.
2. **Control evaluation.** Assessing application controls (configuration, workflow, segregation of duties) and IT general controls (access, change management, operations) that underpin the reliability of financial data.
3. **Fraud and error detection.** Identifying where manipulation can occur (master data changes, manual journal entries, interface overrides, configuration changes, direct database updates) and which audit trails would reveal it.
4. **Reconstruction of events.** Tracing a transaction from source document through subledger to general ledger, and reconstructing who did what, when, and from where.
5. **Data integrity and completeness testing.** Reconciling extracted data to ledger control totals and confirming that nothing was omitted or altered in extraction.
6. **Scoping of electronic discovery and preservation.** Determining custodians, systems, retention settings, and archive locations.
7. **Evaluating migration and implementation risk.** Assessing data conversion, cut-over, and interface problems that distort balances or break audit trails.

**Key Points**

- The ERP is both the object of control evaluation and the source of evidence. Weaknesses in architecture and configuration directly affect the reliability of any analysis based on its data.
- Table names, module structures, and logging capabilities differ by vendor, product, and version; the specifics below are representative, and behavior may vary by release and configuration.
- Always verify a vendor-specific detail against current documentation and the client's actual configuration before relying on it.

---

### Core Architectural Concepts

#### Integrated Data Model

The defining feature of an ERP is a **single, shared database (or tightly coupled set of data stores)** in which a business event is recorded once and reflected across modules. A goods receipt, for example, updates inventory quantity, inventory valuation, accounts payable accruals, and the general ledger from one posting event.

#### Real-Time vs. Batch Integration

| Mode | Description | Forensic Implication |
| --- | --- | --- |
| Real-time (online) | Subledger postings update the general ledger immediately or via synchronous update | Fewer timing differences; logs capture precise timestamps |
| Batch | Postings accumulate and are transferred on a schedule | Timing lags; batch job logs and error queues become evidence |
| Event-driven / message-based | Services publish events consumed by other components | Reconstruction requires message queue and event logs |

#### Master Data vs. Transactional Data

| Category | Examples | Characteristics | Risk |
| --- | --- | --- | --- |
| **Master data** | Vendor, customer, employee, material, chart of accounts, bank account, pricing | Relatively static, reused across transactions | Unauthorized changes enable fictitious vendors, payment diversion, price manipulation |
| **Transactional data** | Purchase orders, invoices, journal entries, goods movements, payments | Created by business events, high volume | Manipulation of amounts, dates, or coding |
| **Configuration (customizing) data** | Posting rules, tolerance limits, approval workflows, number ranges | Controls system behavior | Changes alter outcomes of all downstream processing |
| **Reference/organizational data** | Company codes, plants, cost centers, fiscal calendars | Defines the enterprise structure | Misconfiguration affects consolidation and reporting |

#### Document Principle

Most ERP systems store each business event as a **document** with a header (date, user, document type, reference) and **line items** (account, amount, cost object). Documents are generally **immutable after posting**: corrections occur through reversal and re-posting, leaving an audit trail. Where documents can be directly altered (through configuration, privileged access, or direct database updates), the integrity guarantee is weakened.

---

### Technical Architecture Layers

#### Three-Tier Architecture

```mermaid
flowchart TD
    subgraph Presentation["Presentation Tier"]
        A1["Desktop client / GUI"]
        A2["Web browser / portal"]
        A3["Mobile app"]
    end
    subgraph Application["Application Tier"]
        B1["Business logic and transaction engine"]
        B2["Workflow and approval engine"]
        B3["Batch job scheduler"]
        B4["Integration / API gateway"]
        B5["Authorization and authentication service"]
    end
    subgraph Data["Data Tier"]
        C1["Relational / in-memory database"]
        C2["Change logs and audit tables"]
        C3["Data warehouse / reporting replica"]
        C4["Archive storage"]
    end
    A1 --> B1
    A2 --> B4
    A3 --> B4
    B1 --> C1
    B2 --> C1
    B3 --> C1
    B4 --> B1
    B5 --> B1
    C1 --> C2
    C1 --> C3
    C1 --> C4
```

| Tier | Function | Forensic Relevance |
| --- | --- | --- |
| Presentation | User interface; collects input and displays output | Client logs and session records can show device and location; screenshots and browser history may corroborate activity |
| Application | Executes business logic, validations, workflow, batch jobs, authorizations | Application logs, job logs, workflow history, and transaction codes reveal how data was created |
| Database | Persists data and logs | Source of truth for extraction; direct database access can bypass application controls |

#### Two-Tier and Legacy Variants

Older systems may combine presentation and application logic on a client (fat client) with a central database. Mainframe-based ERPs use terminal sessions and batch processing, with logs stored in system-specific formats.

#### Application Server Landscape

Production environments are typically accompanied by separate **development, quality assurance/test, and production** systems connected by a **transport or release management** mechanism. A well-controlled landscape ensures that changes are built in development, tested, and then promoted to production through a controlled path.

```mermaid
flowchart LR
    DEV["Development"] -->|"Change request / transport"| QA["Quality assurance / test"]
    QA -->|"Approval and release"| PRD["Production"]
    PRD -->|"Periodic refresh / copy"| QA
    EMERG["Emergency change path"] -.->|"Direct change (high risk)"| PRD
```

Forensic relevance: **emergency or direct production changes** bypass the standard path and should be reviewed; transport logs and change tickets provide the evidence trail.

---

### Deployment Models

| Model | Description | Control and Evidence Considerations |
| --- | --- | --- |
| On-premises | Customer hosts and administers servers and database | Full access to database and OS logs; customer responsible for all controls |
| Private/hosted cloud | Dedicated environment managed by a provider | Contractual access to logs; shared responsibility |
| Public cloud SaaS (multi-tenant) | Vendor runs shared platform; customer configures and uses | Limited or no direct database access; evidence via vendor APIs, audit exports, and service organization reports (e.g., SOC 1/SOC 2) |
| Hybrid | Core on-premises plus cloud extensions | Evidence spread across environments; integration logs essential |
| Two-tier ERP | Corporate ERP plus lighter subsidiary ERP | Consolidation interfaces are a risk point for manipulation |

**Key Points**

- In SaaS deployments, the customer cannot generally read database tables directly. Data acquisition depends on vendor-provided reports, APIs, exports, and retention features, so preservation requests should be made early.
- Service organization (SOC 1 Type II) reports describe the vendor's controls but do not replace testing of the customer's own configuration and user access.

---

### ERP Module Architecture

#### Typical Module Map

| Module Area | Core Functions | Key Data Objects | Typical Fraud/Error Exposure |
| --- | --- | --- | --- |
| General Ledger (GL) | Chart of accounts, journal entries, period close, consolidation | GL accounts, journal documents, balances | Manual journals, period-end adjustments, suspense accounts |
| Accounts Payable (AP) / Procure-to-Pay | Requisition, purchase order, goods receipt, invoice verification, payment | Vendor master, PO, invoice, payment run | Fictitious vendors, duplicate payments, invoice splitting, kickbacks |
| Accounts Receivable (AR) / Order-to-Cash | Sales order, delivery, billing, cash application | Customer master, billing documents, credit memos | Fictitious revenue, improper credit memos, lapping, channel stuffing |
| Inventory and Materials Management | Stock movements, valuation, costing | Material master, stock ledgers, valuation records | Phantom inventory, valuation manipulation, theft concealment |
| Fixed Assets | Acquisition, depreciation, disposal | Asset master, depreciation areas | Capitalization of expenses, ghost assets |
| Payroll and Human Resources | Employee data, time, pay calculation | Employee master, payroll results | Ghost employees, unauthorized pay changes |
| Manufacturing / Production | Bills of material, routings, production orders, costing | BOM, work orders, cost variances | Cost shifting, variance manipulation |
| Treasury and Cash Management | Bank accounts, payments, forecasts | Bank master, payment files | Payment redirection, unauthorized transfers |
| Project and Cost Accounting | Cost centers, internal orders, project billing | Cost objects, allocations | Misallocation of costs, revenue recognition errors |
| Tax and Compliance | Tax codes, reporting | Tax determination tables | Misclassification, evasion |

#### Process Flows

**Procure-to-Pay (P2P):**

```mermaid
flowchart LR
    R["Purchase requisition"] --> PO["Purchase order"]
    PO --> GR["Goods receipt"]
    GR --> IV["Invoice verification (3-way match)"]
    IV --> PAY["Payment run"]
    PAY --> GL["General ledger posting"]
    VM["Vendor master"] -.-> PO
    VM -.-> IV
    VM -.-> PAY
```

The **three-way match** compares the purchase order, the goods receipt, and the vendor invoice (quantity and price) within configured tolerances before payment. Tolerance settings and match overrides are control-relevant configuration.

**Order-to-Cash (O2C):**

```mermaid
flowchart LR
    SO["Sales order"] --> DL["Delivery / shipment"]
    DL --> BI["Billing / invoice"]
    BI --> AR["Accounts receivable"]
    AR --> CA["Cash application"]
    BI --> GL["Revenue posting to GL"]
    CM["Customer master / credit limit"] -.-> SO
```

**Record-to-Report (R2R):** subledger postings and manual journals feed the general ledger; period-end close, accruals, intercompany eliminations, and consolidation then produce financial statements.

#### Integration Points

Posting from a subledger to the GL typically occurs through **automatic account determination**, a configuration table mapping transaction types, material groups, or tax codes to GL accounts. Changes to account determination can silently redirect postings, so configuration change logs are essential evidence.

---

### Data Architecture

#### Database Platforms

| Type | Characteristics |
| --- | --- |
| Traditional relational database (row-oriented) | Normalized tables, indexes, strong transaction support; separate reporting layer often used |
| In-memory / columnar database | Combines transactional and analytical processing; reduces need for redundant aggregate tables |
| Cloud-native distributed data stores | Scalability, API-centric access; evidence via exports and service logs |

#### Typical Table Structures (Representative)

Table names vary by vendor. The following is a generic illustration of the header-line pattern.

| Object | Header Table (generic) | Line Table (generic) |
| --- | --- | --- |
| Journal entry | `JE_HEADER` (id, date, period, user, source, document type, reversal flag) | `JE_LINE` (id, line number, account, debit/credit, amount, currency, cost object, text) |
| Purchase order | `PO_HEADER` (vendor, created by, date, approval status) | `PO_LINE` (item, quantity, price, delivery date) |
| Invoice | `INV_HEADER` (vendor, invoice date, posting date, payment terms, reference) | `INV_LINE` (item, amount, tax code, GL account) |
| Vendor master | `VENDOR_GENERAL` (name, tax ID, address) | `VENDOR_BANK` (bank account, routing), `VENDOR_COMPANY` (payment terms, reconciliation account) |

In specific products, well-known examples include SAP's general ledger tables (BKPF/BSEG header and item, ACDOCA in the universal journal of S/4HANA), vendor master tables (LFA1, LFB1, LFBK), and change document tables (CDHDR/CDPOS); Oracle EBS uses tables such as GL_JE_HEADERS and GL_JE_LINES; Microsoft Dynamics and NetSuite use their own structures. Names and structure differ by version, so confirm against the documentation of the specific release.

#### Key Fields for Forensic Analysis

| Field | Why It Matters |
| --- | --- |
| Document date, posting date, entry (system) date and time | Reveals backdating, late postings, and period-end activity |
| Created-by user and changed-by user | Attribution; segregation of duties testing |
| Document type / source | Distinguishes automated from manual entries |
| Reference and reversal indicators | Traces corrections and reversals |
| Approval/release status and approver | Evidence of workflow compliance |
| Vendor/customer/bank key | Linkage to master data; detection of shared attributes |
| Currency and exchange rate | Detect manipulation via rates |
| Text/description fields | Free-text clues; often blank or generic in manipulated entries |
| Terminal / IP / session identifier (where logged) | Location and device attribution |

#### Data Warehouses and Reporting Layers

Many organizations replicate ERP data to a **data warehouse** or **business intelligence** platform. Extracts, transformations, and aggregations can introduce differences from the source. Reporting layers may omit fields (such as entry timestamps) or hold only summarized data. Where possible, acquire data from the **source system** and reconcile.

---

### Security and Access Architecture

#### Authentication and Authorization

- **Authentication** verifies identity (password, multi-factor authentication, single sign-on, certificates).
- **Authorization** determines what an authenticated user may do, typically through **roles** (collections of permissions) assigned to users. Permissions are granular, controlling transaction codes, organizational units (company codes, plants), and value limits.

| Concept | Description |
| --- | --- |
| Role-based access control (RBAC) | Permissions grouped into roles aligned with job functions |
| Segregation of duties (SoD) | Incompatible permissions (e.g., create vendor and approve payment) must not be held by one user |
| Privileged / super-user access | Emergency or administrator access that bypasses normal restrictions; must be monitored |
| Service and interface accounts | Non-human accounts used for integrations; often shared and poorly monitored |
| Generic / shared accounts | Prevent attribution; a significant control weakness |
| Access provisioning lifecycle | Request, approval, assignment, periodic review, removal on termination |

#### Common Segregation-of-Duties Conflicts

| Conflict | Risk |
| --- | --- |
| Maintain vendor master and process payments | Fictitious vendor payments |
| Create purchase order and approve goods receipt | Fraudulent procurement |
| Post journal entries and approve journal entries | Unauthorized financial reporting adjustments |
| Maintain customer master and apply cash | Lapping |
| Maintain employee master and run payroll | Ghost employees |
| Develop code and migrate to production | Unauthorized changes |
| Database administrator access and application user | Bypass of application controls |

SoD analysis compares user-role assignments against a **conflict matrix**, ideally validating actual *usage* of conflicting access, not just its existence.

#### Application Controls vs. IT General Controls

| Category | Examples |
| --- | --- |
| **Application controls** (embedded in processes) | Three-way match, credit limit checks, duplicate invoice check, mandatory fields, automated accruals, approval workflows, tolerance limits, input validation |
| **IT general controls (ITGC)** | Access management, change management, computer operations (backup, job scheduling), program development/implementation |
| **Interface controls** | Reconciliation of batch totals, error queue management, completeness and accuracy checks on transfers |
| **Reporting controls** | Report logic validation, access to report definitions |

The reliability of application controls depends on effective ITGCs: if configuration or access can be changed without control, automated controls may be neutralized.

---

### Logging, Audit Trails, and Evidence Sources

| Log / Evidence Source | Typical Content | Forensic Use |
| --- | --- | --- |
| Transaction (business) data | Documents with user and timestamps | Primary dataset for analytics |
| Change logs for master data | Old and new values, user, timestamp, field | Detects vendor bank changes, credit limit changes, pricing changes |
| Change logs for configuration | Changes to tolerances, account determination, workflows | Detects control override |
| Security / access logs | Logons, failed logons, role changes, privilege use | Attribution; detect unauthorized access |
| System / application logs | Errors, job executions, interface failures | Reconstruction of processing events |
| Batch job logs | Job names, runtime, user, outcomes | Detect unusual jobs or reruns |
| Workflow history | Approvals, rejections, delegation | Verify authorization and substitution |
| Database logs / transaction logs | Low-level inserts, updates, deletes | Detect direct database manipulation |
| Interface and integration logs | Messages, files, API calls | Trace data between systems |
| Operating system and network logs | Remote sessions, file transfers | Detect off-system activity |
| Backups and archives | Historical snapshots | Recover deleted or altered data; compare versions |
| Email and chat | Communications around the transactions | Context and intent evidence |

**Key Points**

- **Logging is configurable.** Table-level change logging may be switched off for performance reasons, retention may be short, and some logs may be overwritten. Determine early what is enabled and for how long it is retained.
- Direct database changes, privileged accounts, and interface manipulation may leave no record in application-level logs; database logs, backups, and OS logs become critical.
- Preservation notices should specify system logs and backups, because routine rotation can destroy evidence.

---

### Integration and Interface Architecture

#### Integration Patterns

| Pattern | Description | Risk |
| --- | --- | --- |
| Point-to-point interface | Direct connection between two systems | Proliferation, inconsistent controls |
| Middleware / enterprise service bus | Central hub transforms and routes messages | Single point of failure; logs essential |
| API-based integration | REST/SOAP/OData services | Authentication, rate limits, token misuse |
| File-based (flat file, EDI) | Scheduled file drops via SFTP | File tampering between creation and load |
| Database link / direct SQL | Systems read or write directly | Bypasses application validation |
| Robotic process automation (RPA) | Bots mimic user actions | Shared bot credentials; weak attribution |

#### Common External Integrations

Banks (payment files, statements), payroll providers, tax authorities, e-commerce platforms, point-of-sale systems, customer relationship management, supply chain partners (EDI), expense management, consolidation tools, and spreadsheets.

#### Spreadsheet and End-User Computing Risk

Many "last-mile" processes (journal upload templates, allocations, consolidation adjustments) run outside the ERP in spreadsheets. These are outside system change control, vulnerable to formula errors and manipulation, and should be inventoried and reconciled to posted data.

**Interface reconciliation principle:** control totals (record counts, hash totals, value totals) at the source, in transit, and at the destination should agree, and exceptions should be investigated.

$$\sum_{i\in\text{source}}A_i=\sum_{j\in\text{target}}A_j+\sum_{k\in\text{rejected/pending}}A_k$$



---

### Journal Entry Architecture and Period Close

#### Journal Entry Sources

| Source | Description | Forensic Risk |
| --- | --- | --- |
| Subledger (automated) | Generated by operational transactions | Lower manual-manipulation risk; check configuration |
| Manual entries | Keyed directly by users | Highest risk; common site of management override |
| Uploaded entries (spreadsheet, batch) | Mass journal upload | Bulk manipulation; template control |
| Recurring entries | Scheduled templates | Stale or inappropriate templates |
| Allocation/cycle entries | Automated cost allocations | Rule changes affect results |
| Consolidation and top-side adjustments | Entries outside entity ledgers | Management override |

#### Period-End Close Controls

Period (or posting-period) controls open and close accounting periods to specific users and entry types. Weaknesses include periods that remain open indefinitely, special adjustment periods used without approval, and privileged users able to post to closed periods.

#### Journal Entry Testing Attributes (Illustrative)

- Posted by privileged or infrequent users, or by users who rarely post.
- Posted on weekends, holidays, or outside normal hours.
- Round-dollar or repeated amounts; amounts just below approval thresholds.
- Unusual account pairings (e.g., revenue and cash directly, bypassing receivables).
- Posted to seldom-used or suspense accounts.
- Entry date materially later than document date or after period close.
- Missing or generic descriptions; no supporting reference.
- Debits and credits that do not match typical business flows for the document type.
- Reversal of entries shortly after period end.

These are *risk indicators*, not proof of wrongdoing; most have benign explanations.

---

### Configuration and Change Management

ERP behavior is governed by configuration. Control-relevant configuration includes:

- Tolerance limits for invoice matching and payment differences.
- Approval workflow rules and thresholds.
- Automatic account determination.
- Number ranges and document types (e.g., gaps in numbering).
- Posting period controls.
- Field status (mandatory/optional/hidden fields).
- Credit management and pricing procedures.
- User authorization objects and role definitions.

#### Change Management Process

```mermaid
flowchart TD
    A["Change request raised"] --> B["Business and risk assessment"]
    B --> C["Approval by change authority"]
    C --> D["Build in development"]
    D --> E["Testing in QA with documented results"]
    E --> F["Approval for release"]
    F --> G["Transport to production"]
    G --> H["Post-implementation review"]
    G -.-> X["Emergency path: documented retroactive approval"]
```

Testing of change management compares the population of changes recorded in **transport/release logs** with approved change requests, looking for changes **without** corresponding authorization and for **developer access to production**.

#### Data Conversion and Migration

Implementations and upgrades involve extracting legacy data, transforming it, and loading it into the new ERP. Risks include incomplete or duplicated records, mis-mapped accounts, altered historical balances, loss of audit trail fields (original entry dates, user IDs), and unreconciled opening balances. Evidence includes migration mapping documents, reconciliation sign-offs, and load logs.

---

### Data Extraction and Reconciliation for Forensic Work

#### Extraction Approaches

| Approach | Description | Considerations |
| --- | --- | --- |
| Standard reports | Vendor-provided reports | Convenient; may be filtered, aggregated, or incomplete |
| Table extracts (direct query / export) | Raw tables through approved access | Most complete; requires knowledge of schema and joins |
| Database backups / snapshots | Full copies restored in a forensic environment | Preserve state at a point in time; useful for comparison |
| API / export services | Programmatic access | Subject to rate limits, version differences, and scope |
| Data warehouse extracts | Replicated and transformed data | Verify transformation logic and completeness |

#### Reconciliation Checks (Completeness and Accuracy)

1. **Record counts** compared with source-system counts.
2. **Control totals** (sum of debits, sum of credits, by period and account) agree to the ledger and to trial balance.
3. **Debits equal credits** within each document and in total.
4. **Document number sequence** gaps and duplicates examined.
5. **Opening balance plus period activity equals closing balance** by account.
6. **Subledger to general ledger** reconciliation for AP, AR, inventory, and fixed assets.
7. **Field validation** (date formats, null values, currency codes, truncated text).

$$\text{Opening balance}_{a}+\sum_{t\in P}\left(\text{Debits}_{a,t}-\text{Credits}_{a,t}\right)=\text{Closing balance}_{a}$$

#### Chain of Custody and Defensibility

- Record who extracted the data, when, with what query or tool, and from which environment.
- Compute and store cryptographic hashes (e.g., SHA-256) of extracted files.
- Work from copies; keep originals read-only.
- Document the extraction parameters (date ranges, company codes, filters) and any exclusions.

---

### Worked Example: Journal Entry Completeness and Risk Screening

**Scenario.** A forensic analyst receives header and line extracts of journal entries for a fiscal year and must (1) validate completeness, and (2) screen for risk indicators.

**Validation results (illustrative):**

| Check | Result | Conclusion |
| --- | --- | --- |
| Header count | 412,860 | Matches system count |
| Line count | 1,964,230 | Matches system count |
| Sum of debits | $2,418,330,115.40 | Equals sum of credits |
| Trial balance agreement (ending) | Differences on 2 accounts totaling $18,250 | Investigate; possible missing documents or cut-off |
| Document number gaps | 37 gaps in one document type | Investigate voided or deleted documents |

**Screening query concept (SQL-style):**

```sql
-- Manual journals posted on weekends or after period end by non-finance users
SELECT h.doc_id, h.posting_date, h.entry_timestamp, h.created_by,
       SUM(CASE WHEN l.dc = 'D' THEN l.amount ELSE 0 END) AS total_debit
FROM   je_header h
JOIN   je_line   l  ON l.doc_id = h.doc_id
JOIN   users     u  ON u.user_id = h.created_by
WHERE  h.source_type = 'MANUAL'
  AND  (EXTRACT(DOW FROM h.entry_timestamp) IN (0, 6)
        OR h.entry_timestamp > h.period_close_date)
  AND  u.department <> 'FINANCE'
GROUP  BY h.doc_id, h.posting_date, h.entry_timestamp, h.created_by
HAVING SUM(CASE WHEN l.dc = 'D' THEN l.amount ELSE 0 END) > 50000
ORDER  BY total_debit DESC;
```

**Interpretation notes**

- Date functions, column names, and weekday numbering differ across database platforms; adapt the query to the actual schema.
- Each result is a lead requiring corroboration (supporting documents, approvals, interviews). Weekend postings can be legitimate during close.
- The gaps in document numbers should be traced to numbering configuration (some systems skip numbers by design, for example after rollbacks) before concluding that records were deleted. [Inference: gaps with matching log entries of deletion or reversal are more probative than unexplained gaps alone.]

---

### Worked Example: Python Reconciliation and Screening

```python
import hashlib
import pandas as pd
import numpy as np

# --- 0. Evidence handling: hash the source files before analysis ---
def sha256(path, chunk=1 << 20):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(chunk), b""):
            h.update(block)
    return h.hexdigest()

print("header hash:", sha256("je_header.csv"))
print("line hash  :", sha256("je_line.csv"))

hdr = pd.read_csv("je_header.csv", parse_dates=["posting_date", "entry_timestamp"])
lin = pd.read_csv("je_line.csv")

# --- 1. Completeness: counts and debit/credit balance ---
print("headers:", len(hdr), " lines:", len(lin))
lin["signed"] = np.where(lin["dc"] == "D", lin["amount"], -lin["amount"])
doc_balance = lin.groupby("doc_id")["signed"].sum().round(2)
unbalanced = doc_balance[doc_balance != 0]
print("Unbalanced documents:", len(unbalanced))

# --- 2. Orphan checks: lines without headers and vice versa ---
orphan_lines = set(lin["doc_id"]) - set(hdr["doc_id"])
orphan_hdrs = set(hdr["doc_id"]) - set(lin["doc_id"])
print("Orphan lines:", len(orphan_lines), " Orphan headers:", len(orphan_hdrs))

# --- 3. Sequence gaps (numeric document ids within a document type) ---
def find_gaps(ids):
    ids = np.sort(ids.astype(np.int64))
    diffs = np.diff(ids)
    return [(ids[i], ids[i + 1]) for i in np.where(diffs > 1)[0]]

for dtype, grp in hdr.groupby("doc_type"):
    gaps = find_gaps(grp["doc_id"].values)
    print(dtype, "gaps:", len(gaps))

# --- 4. Risk-attribute screening on manual entries ---
df = lin.merge(hdr, on="doc_id")
manual = df[df["source_type"] == "MANUAL"].copy()
manual["weekend"] = manual["entry_timestamp"].dt.dayofweek >= 5
manual["round_amt"] = (manual["amount"] % 1000 == 0) & (manual["amount"] >= 10000)
manual["backdated_days"] = (manual["entry_timestamp"].dt.normalize()
                            - manual["posting_date"]).dt.days

doc_flags = manual.groupby("doc_id").agg(
    weekend=("weekend", "max"),
    round_amt=("round_amt", "max"),
    max_backdate=("backdated_days", "max"),
    total=("amount", "sum"),
    user=("created_by", "first"),
)
doc_flags["score"] = (doc_flags["weekend"].astype(int)
                      + doc_flags["round_amt"].astype(int)
                      + (doc_flags["max_backdate"] > 30).astype(int))
print(doc_flags.sort_values(["score", "total"], ascending=False).head(25))
```

**Notes**

- The score is a simple additive heuristic for prioritization; it has no probabilistic interpretation and should be tuned and validated against known patterns. Most flagged entries will have benign explanations.
- Sequence-gap tests are meaningful only where the system issues sequential, gap-free numbers; behavior varies by product and configuration.
- Retain the code, input hashes, and outputs in the workpapers.

---

### Forensic Red Flags Specific to ERP Architecture

| Area | Red Flag |
| --- | --- |
| Master data | Vendor bank account changed shortly before large payment, then changed back; vendor address or bank account matching an employee; vendors with no tax ID; many vendors sharing a single bank account |
| Access | Shared or generic accounts posting transactions; dormant accounts suddenly active; users with conflicting roles who actually exercised both; superuser use without ticket |
| Configuration | Tolerance limits increased; approval thresholds changed; duplicate-invoice check disabled; auto-posting rules altered near period end |
| Journal entries | Large manual entries to revenue or reserves near quarter-end; entries by senior management or IT users; entries posted then reversed after the reporting date |
| Interfaces | Interface error queues ignored for long periods; manual overrides of interface data; direct database writes |
| Change management | Production changes without tickets; developers with production access; emergency changes without retroactive approval |
| Logging | Change logging disabled for sensitive tables; log retention shortened; log gaps coincide with transactions of interest |
| Data migration | Opening balances adjusted manually; legacy audit fields lost; unexplained differences at cut-over |
| Reporting | Reports that suppress certain accounts, vendors, or entities; custom reports with hard-coded filters |
| Payments | Payment runs initiated outside the normal schedule; manual payments bypassing approval; payments to newly created vendors |

---

### Cloud, Modern, and Emerging Architectural Trends

- **In-memory and unified ledger designs** reduce redundant aggregate tables and may merge financial and management accounting data into a single journal, simplifying reconciliation but changing which tables hold the evidence.
- **Microservices and API-first designs** distribute processing across services; evidence resides in service logs and message brokers in addition to the core database.
- **Low-code extensions and custom apps** built on the ERP platform may bypass standard controls; inventory extensions and review their authorizations.
- **Embedded analytics and machine learning** (automatic invoice matching, anomaly detection, predictive accruals) affect how entries are generated; model configuration and training data become part of the control environment.
- **Robotic process automation and bots** execute transactions with service credentials; attribution requires bot logs and credential-vault records.
- **Continuous controls monitoring** automates control testing and exception detection using ERP data feeds.
- **Blockchain and distributed ledger integrations** appear in some supply-chain and intercompany use cases; data from them requires separate acquisition and validation. [Inference: adoption in core ERP financial processing remains limited relative to conventional databases.]
- **Multi-tenant SaaS** limits customer access to infrastructure; audit evidence depends on vendor-provided logs and attestations, contractual rights, and retention.

---

### Common Pitfalls and Limitations

- **Assuming standard reports are complete.** Reports may apply default filters, exclude certain document types, or aggregate data.
- **Ignoring configuration.** Examining only transactions without checking the configuration that generated them misses control override.
- **Relying on user IDs alone.** Shared credentials, stolen credentials, and service accounts weaken attribution.
- **Extracting from a replica or warehouse without validation.** Transformations may alter, omit, or restate data.
- **Overlooking time-zone and timestamp semantics.** System, user, and database time zones may differ; entry timestamps may reflect server rather than local time.
- **Misreading schema.** Table semantics change across versions (for example, consolidation of ledger tables), and fields may be reused for different purposes.
- **Treating absence of logs as absence of activity.** Logging may be disabled, truncated, or incomplete.
- **Confusing document date, posting date, and entry date.** These serve different purposes; backdating analysis depends on distinguishing them.
- **Failing to preserve volatile evidence.** Logs rotate; backups expire; cloud retention windows close.
- **Treating risk indicators as conclusions.** Statistical or rule-based flags require corroboration.

---

### Documentation and Evidentiary Considerations

- Document the system landscape: versions, modules in use, deployment model, interfaces, and data flows.
- Record the extraction method, parameters, tool versions, hashes, and reconciliation results.
- Identify which logs were available, their retention, and any gaps.
- Describe configuration settings relied upon, with the date captured and the source.
- Separate **facts** (data as extracted), **analytical findings** (results of tests), and **inferences** (explanations and attribution of intent).
- Preserve the original data and all intermediate transformations so that an independent expert can replicate the work.
- Note that admissibility standards (e.g., *Daubert*, Federal Rule of Evidence 702, and business-records foundations such as FRE 803(6) and 902(13)/(14) for certified electronic records) generally consider reliability, methodology, and authentication; application varies by jurisdiction.

---

### Method Selection Guide

| Situation | Suggested Approach |
| --- | --- |
| Understand where evidence resides | Map system landscape, modules, interfaces, logs, and retention |
| Evaluate whether automated controls can be relied upon | Test ITGCs (access, change management, operations) first, then application controls |
| Detect fictitious vendors or payment diversion | Vendor master change logs, bank account matching, payment analytics |
| Detect management override via journals | Journal entry testing with risk attributes, user and timing analysis |
| Assess segregation of duties | Role-to-permission conflict matrix, validated against actual usage |
| Suspected direct database manipulation | Database transaction logs, backups, snapshots, OS and privileged-access logs |
| Cloud/SaaS ERP | Vendor-provided audit logs and APIs, SOC reports, contractual preservation requests |
| Data migration concerns | Reconcile legacy closing to new opening balances; examine mapping and load logs |
| Interface integrity concerns | Control-total reconciliation, error queue and middleware log review |
| Completeness of extracted data | Counts, control totals, balance proofs, orphan and gap checks |

---

**Key Points**

- ERP architecture (tiers, modules, shared data model, interfaces, security, and logging) determines where evidence lives and how reliably it was produced.
- Reliability of application controls depends on IT general controls; both must be evaluated.
- Master data, configuration, and journal entry processes are the highest-leverage points for manipulation and require focused testing.
- Data extraction must be complete, reconciled, hashed, and documented to withstand challenge; extracting from the source system is preferred over derived layers.
- Logging and retention are configurable; early identification and preservation of logs is critical, particularly in cloud deployments.
- Specific table names, features, and behaviors vary by vendor and release; verify against the client's actual environment.

**Conclusion**

Enterprise Resource Planning architecture defines how financial data are created, controlled, stored, and traced. A forensic accountant who understands the layered technical structure, the integrated module and document model, the master and configuration data that govern processing, the security and segregation-of-duties framework, and the logging and interface landscape can locate reliable evidence, test controls meaningfully, and reconstruct events defensibly. Because configuration, deployment model, and logging differ across organizations and versions, every analysis should begin with a documented understanding of the specific environment and end with reconciled, reproducible results that distinguish observed data from inference.

**Related Topics**

- Segregation of Duties and Access Control Analysis
- IT General Controls and Application Controls Testing
- Journal Entry Testing and Management Override Analysis
- Master Data Governance and Vendor Master Analytics
- Change Management and Configuration Audit
- ERP Data Extraction, Reconciliation, and Chain of Custody
- Database Forensics and Transaction Log Analysis
- Cloud ERP, SOC Reports, and Service Organization Controls
- Data Migration and Conversion Risk Assessment
- Continuous Controls Monitoring and Audit Analytics
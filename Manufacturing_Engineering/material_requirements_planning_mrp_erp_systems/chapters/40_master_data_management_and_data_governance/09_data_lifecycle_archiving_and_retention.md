## Data Lifecycle, Archiving, and Retention


### Overview

Data lifecycle management governs how data moves through defined stages — from creation through active use, reduced relevance, archival, and eventual destruction — and archiving/retention are the specific technical and policy disciplines that manage data once it leaves active transactional use. In ERP/MRP contexts, this matters for two often-competing reasons: unmanaged data growth directly degrades transactional system performance (query times, MRP run duration, backup windows), while regulatory and legal requirements often mandate that certain data be retained and retrievable for years after its transactional relevance has ended. Lifecycle management is the discipline that reconciles these pressures without violating either.

### The Data Lifecycle Model

```mermaid
flowchart LR
    A[Creation (svg_diagram)] --> B[Active Use]
    B --> C[Reduced Relevance / Aging]
    C --> D[Archival]
    D --> E[Retention Period]
    E --> F{Legal Hold?}
    F -->|Yes| E
    F -->|No| G[Destruction / Disposal]
```



```
**Key Points**
- **Creation**: the record enters the system via the governed creation workflows discussed earlier.
- **Active Use**: the record is regularly referenced in transactions (an open sales order, a material actively planned in MRP).
- **Reduced Relevance/Aging**: the record's transactional activity drops (an order closed and fully invoiced, a material discontinued from production) but it remains in the live database.
- **Archival**: the record is moved out of the live transactional database into a separate archive store, typically because it no longer needs to be accessed at transactional speed.
- **Retention**: the archived record is retained for a policy- or law-defined period, remaining retrievable but not actively processed.
- **Destruction/Disposal**: once retention requirements are satisfied and no legal hold applies, the record is permanently and irrecoverably deleted.

### Distinguishing Master Data vs. Transactional Data Lifecycle

**Key Points**
- Transactional data (orders, goods movements, invoices) has a relatively predictable lifecycle tied to business process completion — an invoice becomes archival-eligible once paid, reconciled, and past any open dispute window.
- Master data (material, vendor, customer — as covered earlier) has a fundamentally different lifecycle: it is rarely "completed" in the same sense, and its archival eligibility depends on whether *any* transaction still references it, not on the master record's own age.
- A material master cannot be archived or deleted while open transactions (unfulfilled orders, open purchase requisitions, unclosed production orders) reference it — this referential dependency is why master data archival is typically the last step, not the first, in a broader archiving initiative.

### Why Archiving Matters Operationally

- **Performance**: MRP runs, availability checks, and other planning calculations scan transactional tables; excessive historical data inflates table size and directly slows these time-sensitive processes.
- **Cost**: high-performance transactional storage (often in-memory, as in S/4HANA's HANA database) is markedly more expensive per gigabyte than archive-tier storage; archiving moves cold data to appropriately-priced storage.
- **Backup/Recovery Windows**: smaller live databases mean faster backup and disaster-recovery restore times, which is a meaningful operational risk factor independent of day-to-day performance.
- **System Upgrade/Migration Complexity**: less live data reduces the time and risk of technical upgrades, migrations, and data conversions (e.g., an ECC-to-S/4HANA migration).

### Archiving vs. Deletion vs. Deactivation

| Action | Definition | When Used |
|---|---|---|
| Deactivation/Blocking | Record flagged inactive but remains in the live database, fully queryable | Master data no longer usable in new transactions but still referenced by existing ones (as discussed under master data lifecycle) |
| Archiving | Record moved out of the live transactional database to a separate store, still retrievable on demand | Data past its active-use phase but within its retention period |
| Deletion/Destruction | Record permanently and irrecoverably removed | Only after retention period expires and no legal hold exists |

**Key Points**
- Deletion is frequently confused with archiving, but they are operationally distinct: archived data remains retrievable (typically via a dedicated archive-browsing transaction or report) even though it is no longer in the live operational tables; deleted data is gone.
- Irreversibility makes deletion the highest-risk action in this lifecycle — retention policy and legal hold checks exist specifically to prevent premature or non-compliant deletion.

### Retention Policy Design

```mermaid
flowchart TD
    A[Data Category (svg_diagram)] --> B{Regulatory Requirement?}
    B -->|Yes| C[Retention = Max of Legal Minimums Across Jurisdictions]
    B -->|No| D[Retention = Business Policy Based on Operational Need]
    C --> E[Documented Retention Schedule]
    D --> E
    E --> F[Applied at Archiving Time]
```
```

**Key Points**

- Retention periods are driven by the more restrictive of two forces: legal/regulatory minimums (tax law, financial audit requirements, industry-specific regulations) and internal business policy (how long a business genuinely needs to reference historical data for operational decisions).
- Multi-jurisdictional organizations often must apply the longest applicable retention requirement across all jurisdictions in which a given transaction has legal relevance, rather than a single uniform global policy, since local law typically cannot be superseded by a shorter corporate default.
- Retention schedules should be documented at the data-category level (e.g., "Accounts Payable invoices: 7 years," "Production order execution data: 5 years") and approved by both the data owner and legal/compliance stakeholders — this documentation is itself an artifact auditors typically request.

### Legal Hold

- A legal hold suspends normal retention/destruction processing for specific data implicated in litigation, investigation, or audit, regardless of what the standard retention schedule would otherwise permit.
- **Key Point**: legal hold status must be checked and enforced at the point of destruction, not merely at archiving — a record correctly archived under normal policy can still become subject to a legal hold later in its lifecycle, and the archiving/destruction process must be able to detect and honor that hold.

### Technical Archiving Approaches

#### 1. Native ERP Archiving Tools

- Most mature ERP platforms provide purpose-built archiving frameworks (e.g., SAP's Archive Development Kit/ADK with transaction codes like SARA) that handle referential integrity checks, write records to archive files, and remove them from live tables in a controlled, auditable sequence.
- **Key Point**: native archiving tools typically enforce dependency ordering automatically — e.g., refusing to archive a sales order still referenced by an open delivery — which is a substantial safety advantage over ad hoc deletion scripts.

#### 2. Information Lifecycle Management (ILM) Frameworks

- A more policy-driven layer built atop basic archiving, explicitly linking retention rules, legal holds, and destruction authorization into a governed workflow rather than leaving archiving as a purely technical/performance-driven IT activity.
- Typically the mechanism used to formally document and enforce the retention schedules discussed above, providing an auditable record of *why* and *when* data was destroyed.

#### 3. Third-Party Archiving Platforms

- Used particularly for long-term, cross-system archival (e.g., archiving data that must remain accessible even after a source ERP system itself is decommissioned during a migration).
- **Key Point**: this scenario — archiving data independently of the originating application's lifecycle — is increasingly relevant given how often organizations undergo ERP replacements or major version migrations; data outlives the system that created it more often than governance planning sometimes assumes.

### Archiving Order and Dependency Management

```mermaid
flowchart TD
    A[Financial Documents Closed & Reconciled (svg_diagram)] --> B[Archive Financial Documents]
    C[Sales/Delivery Documents Fully Processed] --> D[Archive Sales Documents]
    B --> E[Archive Material Master - only if no open references remain]
    D --> E
    E --> F[Archive Vendor/Customer Master - only if no open references remain]
```



```
**Key Points**
- Archiving generally proceeds from the "leaf" transactional data outward toward master data, since master records cannot be archived while any dependent transaction remains live — this mirrors the referential integrity principle discussed under master data lifecycle.
- Archiving object dependencies must be mapped before execution (which document types reference which master records, and in what sequence they close) — attempting to archive out of dependency order typically results in the archiving job rejecting the record rather than corrupting referential integrity, but this still wastes processing time and requires re-sequencing.

### Interaction with Data Lineage and Metadata

- Archived data should retain its lineage metadata (as covered in the metadata/lineage discussion) even after leaving the live system, so that if an archived record is later retrieved for audit or litigation, its origin and transformation history remain traceable.
- **Key Point**: a common gap is archiving the data values themselves while losing the associated lineage/metadata context, leaving a retrieved archive record technically present but stripped of the traceability that made it trustworthy in the first place.

### Data Minimization and Privacy Regulation Intersection

- Privacy regulations in various jurisdictions (e.g., data protection laws governing personal data) can impose *maximum* retention limits for personal data (customer contact details, employee records) — the inverse pressure of financial/tax retention *minimums*.
- **Key Point**: organizations operating under both financial retention minimums and privacy-driven retention maximums must reconcile the two per data category; this sometimes requires anonymizing or pseudonymizing personal identifiers within a record while retaining the transactional/financial data itself for the required minimum period.

### Common Pitfalls

**Key Points**
- Treating archiving purely as an IT performance initiative disconnected from legal/compliance-approved retention schedules, resulting in either premature destruction (regulatory exposure) or indefinite retention (unnecessary cost and privacy risk).
- Attempting to archive master data before all dependent transactional data is closed and archived, causing failed archiving runs due to referential integrity checks.
- Confusing archiving with deletion in project planning, leading stakeholders to believe data is permanently gone (raising unwarranted access concerns) or retrievable indefinitely (creating false confidence about audit readiness).
- Failing to check for legal holds at the point of scheduled destruction, risking spoliation of data relevant to ongoing or reasonably anticipated litigation.
- Losing lineage/metadata context during the archiving process, undermining the trustworthiness of retrieved archive data during audits.
- Applying a single global retention policy without accounting for jurisdiction-specific legal minimums, creating compliance exposure in stricter jurisdictions.

### Related Topics
- SAP Archive Development Kit (ADK) and Information Lifecycle Management (ILM) implementation patterns
- Legal hold management processes and their integration with archiving workflows
- Privacy regulation retention limits and their intersection with financial/tax retention minimums
- Archiving object dependency mapping for multi-domain ERP landscapes
- Data migration strategies for archiving data independent of source system decommissioning
- Backup, disaster recovery, and system performance implications of unmanaged data growth


```
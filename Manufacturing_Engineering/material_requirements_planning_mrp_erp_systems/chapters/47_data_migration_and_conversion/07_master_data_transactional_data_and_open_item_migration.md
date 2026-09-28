## Master Data, Transactional Data, and Open Item Migration


### Definition and Purpose

Master Data, Transactional Data, and Open Item Migration is the applied discipline of executing data migration differently across three fundamentally distinct data categories, each carrying its own volume profile, quality risk, sequencing dependency, and business continuity implication. While Data Migration Strategy and Scope introduced these categories at a planning level and Extract, Transform, and Load Processes established the generic technical mechanics, this topic addresses the category-specific practices and risks that distinguish migrating a relatively static customer record from migrating a live, in-flight purchase order with a partial goods receipt already posted against it.

Treating these three categories with undifferentiated technique is a common source of migration risk, since each carries materially different tolerance for error, different validation approaches, and different consequences when something goes wrong at cutover.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Data Migration Strategy and Scope: Object Categorization] --> B[Master Data Migration]
    B --> C[Transactional Data Migration]
    C --> D[Open Item Migration]
    D --> E[Cutover Reconciliation]
```

### The Three Data Categories

```mermaid
flowchart TD
    Categories[Data Migration Categories] --> Master[Master Data]
    Categories --> Trans[Historical Transactional Data]
    Categories --> Open[Open Item / In-Flight Transactional Data]
```

### Master Data Migration

Master data — customer, vendor, material/item, chart of accounts, and similar relatively static reference data — forms the foundational layer that both transactional and open item migration depend upon, consistent with the dependency sequencing established in Legacy Data Inventory and Analysis.

**Key Characteristics:**

| Characteristic | Implication |
| --- | --- |
| Relatively Low Volume | Compared to transactional data, allows more thorough manual review and validation per record |
| Long Operational Lifespan | Errors persist and compound over the system's entire operational life, unlike a single transaction's limited impact window |
| High Downstream Dependency | Nearly every transactional and open item record references master data, making master data migration accuracy foundational to everything migrated afterward |
| Governance-Intensive | Warrants the highest data cleansing and enrichment rigor discussed in Data Cleansing and Enrichment, given its long-lived, foundational role |

**Key Points**

- Master data migration should be completed and validated first, both chronologically and in terms of confidence level, before transactional or open item migration proceeds, since any error in master data propagates forward into every dependent record — a duplicate customer record migrated inaccurately, for example, fragments that customer's transaction history across two system identities indefinitely
- Given its lower relative volume, master data migration is often where the most extensive manual business review and sign-off effort is concentrated, even though the technical ETL execution itself may be simpler than for high-volume transactional objects

### Historical Transactional Data Migration

Completed, closed transactions from prior periods — historical sales orders, closed purchase orders, prior-year journal entries — that, per the scope boundaries established in Data Migration Strategy and Scope, are frequently excluded from full live-system migration in favor of archive-based access.

**Key Characteristics:**

| Characteristic | Implication |
| --- | --- |
| High Volume | Often the largest data category by record count, given accumulated history over years of legacy system operation |
| No Ongoing Process Dependency | Closed transactions require no further business process action, reducing the urgency and risk profile relative to open items |
| Reporting/Audit Value Only | Primary value is historical reference and statutory retention compliance, not operational continuation |
| Common Migration Alternative | Archival access (read-only reporting layer or legacy system retained in read-only mode) rather than full live-system migration |

**Key Points**

- The decision of how much historical depth to migrate into the live system (e.g., current fiscal year only vs. multiple years) versus archive is a scope decision requiring business input, balancing statutory retention requirements, user expectation for historical lookup convenience, and migration effort/system performance considerations
- Where historical data is archived rather than fully migrated, users should be clearly informed of how to access archived history post-go-live (e.g., a defined reporting tool or retained read-only legacy access), since ambiguity here is a common source of post-go-live support tickets and user frustration

### Open Item / In-Flight Transactional Data Migration

The most operationally sensitive category: transactions that are not yet complete at the moment of cutover — open purchase orders awaiting delivery, partially invoiced sales orders, production orders mid-execution, unpaid customer invoices — requiring faithful representation of their exact in-process state to allow the business to continue the transaction seamlessly in the new system.

**Common Open Item Categories:**

| Category | Example |
| --- | --- |
| Open Procurement Documents | Purchase orders with pending or partial goods receipt |
| Open Sales Documents | Sales orders with pending or partial delivery/billing |
| Open Production Documents | Production orders in progress, partially confirmed |
| Open Financial Items | Unpaid customer invoices, unpaid vendor invoices, uncleared bank items |

```mermaid
flowchart TD
    A[Legacy Open Purchase Order: 100 units ordered, 60 received] --> B{Migration Approach}
    B --> C[Migrate as New Open PO for Remaining 40 Units]
    B --> D[Migrate Full Original PO with Historical Receipt Recorded]
    C --> E[Simpler, but loses full original document history]
    D --> F[Preserves full history, more complex transformation logic required]
```

**Key Points**

- Open item migration requires an explicit design decision, documented in Data Mapping and Transformation Rules, on whether to migrate the full original document with its complete history (more faithful but more technically complex) or to migrate only the remaining open portion as a new document (simpler but loses some historical traceability) — this decision should be made consciously per document type rather than defaulted inconsistently across objects
- Open items carry the highest cutover timing sensitivity of the three categories: their "as-of" state must be captured as close to the actual cutover moment as possible, since any transaction processed in the legacy system between the open item extract and final cutover creates a synchronization gap that must be separately reconciled

### Cutover Timing and the "Freeze Window"

Open item migration in particular requires careful coordination with a defined transaction freeze period in the legacy system, ensuring the extracted open item snapshot accurately reflects the true state at cutover.

```mermaid
flowchart LR
    A[Legacy System Normal Operation] --> B[Transaction Freeze Begins]
    B --> C[Final Open Item Extract]
    C --> D[Open Item Migration Execution]
    D --> E[Legacy System Retired/Read-Only]
    E --> F[New System Go-Live: Continue Open Items]
```

**Key Points**

- The freeze window duration directly trades off against business continuity: a longer freeze provides more buffer for migration execution but extends the period during which the business cannot process new legacy transactions, making freeze window length a coordinated decision between migration technical teams and business operations rather than a purely technical parameter
- Any legitimate business transaction occurring during the freeze window (e.g., an emergency purchase order that cannot wait) requires a defined manual handling process, since it falls outside the extracted open item snapshot and must be separately captured and entered post-go-live

### Category-Specific Reconciliation

Each category requires a distinct reconciliation approach reflecting its different risk profile, extending the general reconciliation accuracy concept introduced in Data Migration Strategy and Scope.

| Category | Reconciliation Focus |
| --- | --- |
| Master Data | Record count match, duplicate rate post-cleansing, field completeness against target requirements |
| Historical Transactional Data | Control total match against legacy financial reports (if migrated) or archive completeness confirmation (if archived) |
| Open Items | Line-item level quantity/value match between legacy open balance and migrated open balance — the highest-scrutiny reconciliation given direct impact on ongoing operational continuity |

$$\text{Open Item Reconciliation Variance} = \left| \text{Legacy Open Balance} - \text{Migrated Open Balance} \right|$$

A non-zero variance in open item reconciliation is typically treated as a blocking cutover issue requiring resolution before go-live proceeds, given the direct operational disruption an inaccurate open balance would cause (e.g., a vendor being paid incorrectly, or a customer order failing to fulfill correctly).

### Sequencing Across All Three Categories

```mermaid
flowchart TD
    A[Master Data Migration - Validated First] --> B[Historical Transactional Data Migration or Archive Setup]
    A --> C[Open Item Migration - Final, Closest to Cutover]
    B -.independent of open item timing.-> D[Go-Live]
    C --> D
```

**Key Points**

- While master data must be validated first given its foundational dependency role, historical and open item migration do not necessarily need to occur in strict sequence relative to each other — historical data (if migrated at all) is often loaded earlier and with more schedule flexibility, given its lack of ongoing process dependency, while open item migration is deliberately scheduled as close to the actual cutover moment as the freeze window allows, to minimize the synchronization gap

### Common Pitfalls

- Applying uniform migration technique and validation rigor across all three data categories rather than recognizing their genuinely different risk profiles and requirements
- Underestimating the technical complexity of preserving full document history for open items, defaulting to a simplified "remaining balance only" approach without conscious business decision
- Insufficient freeze window planning, either disrupting business operations unnecessarily with an overly long freeze or creating unreconciled synchronization gaps with too short a window
- Treating open item reconciliation variance as a non-blocking issue given cutover schedule pressure, when unresolved variance directly risks operational disruption post-go-live
- Failing to clearly communicate historical data access methods to end users when historical transactional data is archived rather than fully migrated

**Next Steps**

- Data Migration Strategy and Scope
- Extract, Transform, and Load Processes
- Cutover Planning and Execution
- Legacy Data Inventory and Analysis
- Data Cleansing and Enrichment
- Master Data Configuration and Governance
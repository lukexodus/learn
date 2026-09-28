## Master Data Synchronization


### Overview

Master data synchronization ensures that core reference data — items/materials, customers, vendors, BOMs, locations, chart of accounts — remains consistent and accurate across all systems integrated with the MRP/ERP landscape (MES, WMS, TMS, PLM, CRM, e-commerce, banking). Poor master data synchronization is one of the most common root causes of integration failures, inaccurate planning, and reporting discrepancies across an ERP ecosystem.

### The Master Data Problem

**Key Points**

- Master data (relatively static, foundational reference data) differs from transactional data (orders, receipts, shipments) in that it is **shared across many processes and systems simultaneously**, making inconsistency far more damaging
- In a typical MRP/ERP landscape, the same conceptual entity (e.g., "Item 10045") may be represented with different keys, attributes, or even different definitions across ERP, PLM, WMS, CRM, and e-commerce systems
- Without governance, each system tends to become a partial, potentially conflicting source of truth for overlapping data — a phenomenon often called **data silo proliferation**

### Core Master Data Domains in MRP/ERP

| Domain | Owning System (Typical) | Consuming Systems |
| --- | --- | --- |
| Item/Material Master | ERP (or PLM for engineering attributes) | MES, WMS, e-commerce, CRM |
| Bill of Materials (BOM) | PLM (eBOM) → ERP (mBOM) | MES, MRP |
| Customer Master | CRM (pre-sale) → ERP (post-sale/financial) | E-commerce, TMS |
| Vendor/Supplier Master | ERP (Procurement) | WMS (receiving), TMS |
| Location/Warehouse Master | ERP | WMS, TMS |
| Chart of Accounts | ERP (Finance) | All financially-posting systems |
| Units of Measure | ERP | All transactional systems |

### Master Data Management (MDM) Architecture Patterns

#### Registry Pattern (Federated)

Each source system retains its own data; the MDM layer maintains only a registry of cross-references (keys/IDs) mapping equivalent records across systems, without physically consolidating the data itself.

```mermaid
flowchart TB
    MDM[MDM Registry<br/>Cross-Reference Keys Only]
    ERP[ERP: Item 10045] -.->|Key Mapping| MDM
    PLM[PLM: PART-A-5521] -.->|Key Mapping| MDM
    WMS[WMS: SKU-88210] -.->|Key Mapping| MDM
    MDM -.->|Resolves Identity Across Systems| QUERY[Cross-System Query/Report]
```

- **Advantages**: lower implementation cost, less disruption to source systems, faster to deploy
- **Disadvantages**: does not resolve attribute-level conflicts (e.g., differing item descriptions); data quality still fragmented at the source

#### Consolidation/Hub Pattern

A central MDM hub physically stores the golden, authoritative version of master records, sourced from and distributed to connected systems via ETL/integration processes.

```mermaid
flowchart TB
    ERP[ERP] -->|Extract| HUB[MDM Hub:<br/>Golden Record Store]
    PLM[PLM] -->|Extract| HUB
    HUB -->|Distribute Golden Record| ERP2[ERP - Synced]
    HUB -->|Distribute Golden Record| WMS[WMS - Synced]
    HUB -->|Distribute Golden Record| ECOM[E-Commerce - Synced]
```

- **Advantages**: single physical source of truth; strong consistency; supports rich data quality/governance workflows
- **Disadvantages**: higher implementation complexity and cost; requires careful conflict resolution logic when source systems disagree

#### Coexistence Pattern

A hybrid approach: an MDM hub holds and governs a subset of critical attributes (the "golden" fields), while source systems retain ownership and autonomy over other attributes, with bidirectional synchronization for the shared subset.

**Key Points**

- Most large enterprise MRP/ERP landscapes adopt some form of coexistence pattern in practice, since full consolidation is often impractical given the number of specialized systems each requiring distinct system-specific attributes
- Requires explicit **field-level ownership mapping**: for each attribute of an item record, a clear answer to "which system is authoritative for this field?"

### Item Master Synchronization Example

```mermaid
flowchart LR
    A[PLM: Creates New Part<br/>Engineering Attributes] -->|New Item Event| B[MDM/Integration Layer]
    B -->|Core Item Record| C[ERP: Item Master Created<br/>Costing, Planning Attributes Added]
    C -->|Enriched Item Record| D[WMS: Item Synced<br/>Storage/Handling Attributes]
    C -->|Enriched Item Record| E[E-Commerce/PIM: Item Synced<br/>Marketing Attributes Added]
    F[Any System: Attribute Change] -->|Change Event| B
    B -->|Propagate Update| C
    B -->|Propagate Update| D
    B -->|Propagate Update| E
```

### Synchronization Timing Strategies

**Key Points**

- **Batch synchronization**: scheduled full or delta extracts (nightly, hourly) — suitable for relatively stable master data domains like chart of accounts or unit of measure tables
- **Event-driven synchronization**: real-time propagation triggered by create/update/delete events in the owning system — necessary for domains where staleness causes operational failures (e.g., an item not yet visible in WMS blocking a receipt transaction)
- **Change Data Capture (CDC)**: database-level change tracking (Debezium, Oracle GoldenGate, native CDC features) that captures row-level changes without requiring the source application to explicitly publish events, often used to feed both real-time sync and batch reconciliation from a single change stream

### Data Quality and Governance Mechanisms

#### Match/Merge and Deduplication

- **Deterministic matching**: exact-match rules on key fields (e.g., tax ID, exact name + address) to identify duplicate customer/vendor records
- **Probabilistic/fuzzy matching**: algorithms (e.g., Levenshtein distance, phonetic matching) that identify likely duplicates despite minor variations (typos, formatting differences, abbreviations) — commonly used for customer and vendor deduplication where exact-match rules miss too many true duplicates
- **Survivorship rules**: when merging duplicate records, explicit rules determine which source's value "survives" for each conflicting field (e.g., most recently updated, or a designated authoritative source per field)

#### Data Stewardship

- **Data steward roles**: business-side owners assigned per master data domain (e.g., an Item Data Steward) responsible for approving new records, resolving quality issues, and maintaining governance standards
- **Approval workflows**: many organizations implement formal request/approval processes for new item or customer master creation, preventing uncontrolled proliferation of duplicate or low-quality records
- **Data quality scorecards**: ongoing measurement (completeness, accuracy, consistency, timeliness) against defined master data KPIs, often reviewed in regular governance forums

### Reconciliation and Drift Detection

**Key Points**

- Even well-architected synchronization can drift over time due to failed messages, manual overrides in downstream systems, or integration bugs
- **Periodic reconciliation jobs** (typically batch, run nightly or weekly) compare master data across systems and flag discrepancies for review — a necessary safety net even in predominantly real-time architectures
- **Checksum/hash comparison**: an efficient reconciliation technique computing a hash of key attribute sets per record, allowing rapid identification of changed/divergent records without comparing every field individually

```mermaid
flowchart TD
    A[Extract Item Master<br/>from ERP] --> C{Compare Hash/Checksum}
    B[Extract Item Master<br/>from WMS] --> C
    C -->|Match| D[No Action - In Sync]
    C -->|Mismatch| E[Flag for Reconciliation Review]
    E --> F[Data Steward Investigates<br/>and Corrects]
```

### Comparative Summary of MDM Patterns

| Pattern | Data Ownership | Complexity | Best Fit |
| --- | --- | --- | --- |
| Registry (Federated) | Fully distributed | Low | Cross-system reporting/lookup needs only |
| Consolidation (Hub) | Centralized golden record | High | Highly regulated, high-value master data (financial COA) |
| Coexistence | Hybrid, field-level | Medium-High | Most enterprise MRP/ERP landscapes with many specialized systems |

### Common Pitfalls

- **No single field-level ownership model**: ambiguity about which system is authoritative for a given attribute leads to circular overwrites, where each system's sync "corrects" the other's legitimate update
- **Treating MDM as a one-time cleanup project**: master data quality degrades continuously as new records are created; sustained governance (stewardship, approval workflows) is required, not a single remediation effort
- **Ignoring reconciliation as unnecessary in "real-time" architectures**: even event-driven systems experience message loss, consumer failures, or race conditions; periodic reconciliation remains a necessary safety net
- **Underestimating deduplication complexity**: naive exact-match deduplication misses a substantial fraction of true duplicates in customer/vendor data; fuzzy matching and manual review workflows are typically necessary for acceptable data quality [Inference: the exact miss rate depends heavily on data entry practices and source data quality, and will vary by organization]
- **Synchronizing without validating referential integrity**: propagating an item master update without checking downstream dependencies (e.g., an item deactivation while open orders still reference it) can create orphaned or inconsistent transactional records

**Related Topics**

- Change Data Capture (CDC) Implementation Patterns
- Data Stewardship and Governance Frameworks
- Fuzzy Matching and Deduplication Algorithms
- eBOM-to-mBOM Master Data Transformation
- Golden Record Design and Survivorship Rules
- Reference and Code Table Management (UOM, Currency, COA)
- API-Led vs File-Based Master Data Distribution
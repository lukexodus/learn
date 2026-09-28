## Data Warehousing and Data Lake Concepts


### Overview

A **data warehouse (DW)** is a subject-oriented, integrated, time-variant, and non-volatile collection of curated data organized to support analysis and decision-making (Inmon's classic definition). A **data lake** is a large-scale repository that stores data in its native or minimally processed form, including structured, semi-structured, and unstructured data, with the schema typically applied when the data is read rather than when it is written. A **lakehouse** combines the two: open-format storage on inexpensive object storage, with warehouse-style table management, transactions, and governance layered on top.

In ERP and MRP environments, these platforms exist because the transactional system (OLTP) is optimized for fast, consistent, concurrent updates, not for multi-year trend analysis, cross-system integration, or large-scale scans. The ERP overwrites state: a material's safety stock, a vendor's lead time, or a planning file entry holds only its current value. Warehouses and lakes **preserve history**, **integrate** ERP data with MES, WMS, CRM, supplier, IoT, and external data, and **standardize** business definitions so that a metric such as inventory turnover or supplier on-time-in-full means the same thing everywhere.

**Key Points**

- A warehouse favors *schema-on-write*, governed structure, and consistent metrics; a lake favors *schema-on-read*, flexibility, scale, and support for diverse data types and data science; a lakehouse aims to provide both on shared storage.
- The choice is rarely either-or. Most mature architectures use layered zones (raw, cleansed, curated) that blend lake storage with warehouse-style modeling.
- Success depends less on the storage technology than on **modeling discipline, data quality, metadata and lineage, security, and metric governance**. An ungoverned lake degrades into a "data swamp."
- ERP-sourced data has specific extraction challenges: complex normalized schemas, business logic embedded in the application layer, cluster/pool tables in some systems, delta and change-tracking mechanisms, unit and currency conversions, and authorization models that must be preserved downstream.
- Product capabilities, table formats, pricing, and performance characteristics vary by vendor and release; treat vendor-specific statements as illustrative and verify against current documentation.

---

### Foundational Concepts

#### Comparison of Warehouse, Lake, and Lakehouse

| Dimension | Data Warehouse | Data Lake | Lakehouse |
| --- | --- | --- | --- |
| Primary data types | Structured, relational | Structured, semi-structured, unstructured (logs, JSON, images, IoT streams) | All types, with structured tables managed transactionally |
| Schema approach | Schema-on-write, modeled up front | Schema-on-read, applied at query time | Open table formats with enforced and evolvable schema |
| Typical storage | Proprietary or columnar warehouse storage (MPP or cloud) | Object storage or distributed file systems | Object storage plus table-format metadata layer |
| Data state | Cleansed, conformed, integrated | Raw to curated, multiple zones | Raw to curated with ACID guarantees |
| Primary users | Business analysts, managers, BI developers | Data engineers, data scientists, advanced analysts | Broad: BI, engineering, data science, ML |
| Strengths | Consistent metrics, performance, governance, SQL maturity | Low-cost scale, flexibility, ML workloads, retains raw fidelity | Unified platform, reduced duplication, open formats |
| Weaknesses | Rigid, costlier at extreme scale, slow to onboard new sources | Governance, quality, and performance challenges if unmanaged | Newer tooling, operational complexity, feature maturity varies |
| Typical ERP use | Financial and supply chain KPIs, statutory and management reporting | Sensor and machine data, clickstreams, document archives, feature stores for forecasting | Integrated supply chain analytics plus ML on the same data |

#### Core Properties of a Data Warehouse

| Property | Meaning | ERP/MRP Illustration |
| --- | --- | --- |
| Subject-oriented | Organized around business subjects, not applications | "Inventory", "Procurement", "Production" subject areas rather than ERP module tables |
| Integrated | Consistent naming, coding, units, and keys across sources | One material key across ERP, MES, and WMS; standard unit-of-measure and currency |
| Time-variant | Keeps history and supports point-in-time analysis | Month-end inventory snapshots, historical planning results |
| Non-volatile | Data is added, not overwritten, once loaded | Corrections handled via new versions or adjustments, preserving audit trail |

#### Storage and Processing Foundations

- **Row vs. columnar storage**: row stores excel at retrieving whole records (OLTP); columnar stores read only the referenced columns and compress well, making them dominant for analytics.
- **MPP (Massively Parallel Processing)**: data and queries are distributed across nodes for parallel execution.
- **Separation of storage and compute**: object storage holds data durably and cheaply while compute clusters scale independently, allowing workload isolation and elastic cost control.
- **Partitioning and clustering**: physically organizing data (commonly by date) so queries skip irrelevant files or blocks (*partition pruning*).
- **Compression and encoding**: dictionary, run-length, and delta encodings reduce storage and I/O.

Approximate scan cost for a columnar analytical query can be reasoned about as:

$$T_{scan} \approx \frac{N_{rows} \cdot B_{cols}}{P \cdot \theta}$$

where $N_{rows}$ is rows scanned after partition pruning, $B_{cols}$ bytes per row for referenced columns only, $P$ the degree of parallelism, and $\theta$ per-worker effective throughput. [Inference] Real performance depends on compression ratio, caching, data skew, concurrency, and network, so benchmark with representative workloads rather than relying on the formula.

---

### Reference Architecture

```mermaid
flowchart LR
    subgraph SRC[Source Systems]
        ERP[(ERP)]
        MES[(MES / WMS)]
        CRM[(CRM / SRM)]
        IOT[(IoT / Machine Data)]
        EXT[(External: Market, Weather, Supplier Feeds)]
        DOC[(Documents, Emails, Images)]
    end
    subgraph ING[Ingestion]
        BAT[Batch Extract]
        CDC[Change Data Capture]
        STR[Streaming / Event Bus]
        API[API / File Drop]
    end
    subgraph LAKE[Lake / Lakehouse Storage]
        BRZ[(Bronze / Raw Zone<br/>Immutable, As-received)]
        SLV[(Silver / Cleansed Zone<br/>Validated, Conformed)]
        GLD[(Gold / Curated Zone<br/>Business-ready Marts)]
    end
    subgraph WH[Warehouse Layer]
        STG[(Staging)]
        CORE[(Core / Integration Layer<br/>Enterprise Model)]
        MART[(Data Marts<br/>Star Schemas)]
    end
    subgraph SERVE[Semantic and Serving]
        SEM[Semantic Layer<br/>Governed Metrics]
        FS[Feature Store]
    end
    subgraph CONS[Consumption]
        BI[BI and Dashboards]
        ADH[Ad hoc SQL / Notebooks]
        ML[Forecasting and ML]
        APP[Applications / APIs / Write-back]
    end
    ERP --> BAT
    ERP --> CDC
    MES --> STR
    CRM --> BAT
    IOT --> STR
    EXT --> API
    DOC --> API
    BAT --> BRZ
    CDC --> BRZ
    STR --> BRZ
    API --> BRZ
    BRZ --> SLV --> GLD
    BRZ --> STG
    SLV --> CORE
    STG --> CORE --> MART
    GLD --> SEM
    MART --> SEM
    SLV --> FS
    SEM --> BI
    GLD --> ADH
    FS --> ML
    SEM --> APP
    CAT[[Catalog, Lineage, Quality, Security, Governance]] -.-> LAKE
    CAT -.-> WH
    CAT -.-> SEM
```

**Layer responsibilities (medallion-style naming is a convention, not a standard)**

| Layer | Purpose | Characteristics |
| --- | --- | --- |
| Landing / Bronze | Preserve data exactly as received for replay and audit | Append-only, minimal transformation, source metadata (load time, batch ID, source system) |
| Cleansed / Silver | Validate, deduplicate, standardize types, apply basic conformance | Data quality rules enforced, keys standardized, history handled |
| Curated / Gold | Business-ready, modeled for consumption | Dimensional marts, aggregates, KPI-ready tables |
| Serving / Semantic | Consistent metrics and secure access | Governed definitions, row and column security, caching |

---

### Data Warehouse Architecture Approaches

| Approach | Description | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Inmon (Corporate Information Factory) | Build a normalized, enterprise-wide integrated warehouse first, then derive dependent marts | Single integrated source of truth, strong consistency | Longer time to first value, heavier modeling effort |
| Kimball (Dimensional / Bus Architecture) | Build conformed dimensional marts incrementally, integrated via shared (conformed) dimensions | Faster delivery, business-friendly, strong query performance | Requires discipline in conformed dimensions to avoid silos |
| Data Vault 2.0 | Hubs (business keys), links (relationships), satellites (descriptive history) as an agile integration layer, with marts on top | Auditability, parallel loading, resilience to source change, full history | More tables and joins; needs a presentation layer for consumption |
| Hybrid | Data Vault or normalized core plus Kimball-style marts | Balances agility, auditability, and usability | Additional layers to build and govern |
| Data mesh (organizational approach) | Domain teams own and publish data products under federated governance | Scales ownership, reduces central bottlenecks | Needs mature platform capabilities and strong standards |
| Data fabric (architectural approach) | Metadata-driven integration and automation across distributed data | Reduces manual integration, uniform governance | Depends on metadata quality and tooling maturity |

**Data Vault essentials**

| Component | Contains | Example |
| --- | --- | --- |
| Hub | Unique business keys | `hub_material` (material number + plant), `hub_vendor` |
| Link | Relationships between hubs | `link_po_line` (vendor, material, PO item) |
| Satellite | Descriptive attributes with load timestamps and change history | `sat_material_mrp` (safety stock, lot size, MRP type over time) |

Data Vault stores every change with load timestamps, which suits audit-heavy and change-prone ERP sources, but consumers usually query star-schema marts built on top.

---

### Dimensional Modeling for ERP and MRP

Dimensional modeling structures data as **fact tables** (measurements at a declared grain) and **dimension tables** (descriptive context). The design sequence commonly follows four steps: choose the business process, declare the grain, identify the dimensions, and identify the facts.

#### Example Star Schema: Inventory and Planning

```mermaid
erDiagram
    FACT_INVENTORY_SNAPSHOT }o--|| DIM_DATE : "snapshot_date_key"
    FACT_INVENTORY_SNAPSHOT }o--|| DIM_MATERIAL : "material_key"
    FACT_INVENTORY_SNAPSHOT }o--|| DIM_PLANT : "plant_key"
    FACT_INVENTORY_SNAPSHOT }o--|| DIM_STORAGE_LOC : "storage_loc_key"
    FACT_PO_DELIVERY }o--|| DIM_DATE : "delivery_date_key"
    FACT_PO_DELIVERY }o--|| DIM_VENDOR : "vendor_key"
    FACT_PO_DELIVERY }o--|| DIM_MATERIAL : "material_key"
    FACT_PO_DELIVERY }o--|| DIM_PLANT : "plant_key"
    FACT_PLANNING_SNAPSHOT }o--|| DIM_DATE : "planning_run_date_key"
    FACT_PLANNING_SNAPSHOT }o--|| DIM_MATERIAL : "material_key"
    FACT_PLANNING_SNAPSHOT }o--|| DIM_PLANT : "plant_key"
    FACT_PLANNING_SNAPSHOT }o--|| DIM_MRP_CONTROLLER : "mrp_controller_key"
    FACT_INVENTORY_SNAPSHOT {
        int snapshot_date_key
        int material_key
        int plant_key
        int storage_loc_key
        decimal qty_on_hand
        decimal value_on_hand
        decimal qty_in_transit
        decimal qty_blocked
    }
    FACT_PO_DELIVERY {
        int delivery_date_key
        int vendor_key
        int material_key
        int plant_key
        decimal ordered_qty
        decimal received_qty
        int days_late
        boolean on_time_flag
        boolean in_full_flag
    }
    FACT_PLANNING_SNAPSHOT {
        int planning_run_date_key
        int material_key
        int plant_key
        int mrp_controller_key
        decimal planned_requirements
        decimal planned_receipts
        decimal projected_stock
        int exception_count
    }
    DIM_MATERIAL {
        int material_key
        string material_number
        string material_group
        string mrp_type
        string abc_class
        date valid_from
        date valid_to
        boolean is_current
    }
    DIM_VENDOR {
        int vendor_key
        string vendor_number
        string vendor_name
        string country
        string vendor_class
    }
    DIM_PLANT {
        int plant_key
        string plant_code
        string plant_name
        string region
    }
    DIM_DATE {
        int date_key
        date calendar_date
        string fiscal_period
        string calendar_month
    }
    DIM_STORAGE_LOC {
        int storage_loc_key
        string storage_loc_code
    }
    DIM_MRP_CONTROLLER {
        int mrp_controller_key
        string controller_code
        string controller_name
    }
```

#### Fact Table Types

| Type | Grain | ERP/MRP Example | Additivity |
| --- | --- | --- | --- |
| Transaction fact | One row per event | Each goods movement line, each confirmation | Fully additive measures common |
| Periodic snapshot | One row per entity per period | Inventory per material-plant per day or month-end | Semi-additive (do not sum across time; use period-end or average) |
| Accumulating snapshot | One row per process instance, updated at milestones | Purchase order lifecycle: requisition, PO, receipt, invoice, payment dates and lags | Lag measures are non-additive; average with care |
| Factless fact | Records events or coverage with no numeric measure | Which materials were covered by a planning run, promotion coverage | Count-based |

**Measure additivity rules**

- *Additive*: sum across all dimensions (quantity shipped).
- *Semi-additive*: sum across some dimensions but not time (inventory balance).
- *Non-additive*: ratios and percentages, recomputed from additive components:

$$\text{OTIF}_{group} = \frac{\sum \text{on-time-and-in-full lines}}{\sum \text{lines due}} \quad\text{(not the average of per-vendor OTIF values)}$$

#### Dimension Design Practices

| Practice | Guidance |
| --- | --- |
| Surrogate keys | Use warehouse-generated integer keys rather than ERP natural keys to insulate from source changes and support history |
| Conformed dimensions | Share identical dimensions (material, plant, vendor, date) across marts so results drill across consistently |
| Degenerate dimensions | Keep identifiers such as PO number or delivery number on the fact when they have no descriptive attributes |
| Role-playing dimensions | One date dimension reused for order date, promised date, and receipt date |
| Junk dimensions | Combine low-cardinality flags into one dimension to keep facts narrow |
| Hierarchies | Model product, organization, and geography hierarchies (flattened or bridged) |
| Unknown members | Provide explicit "Unknown" or "Not Applicable" rows to avoid dropping facts with missing keys |

#### Slowly Changing Dimensions (SCD)

Attributes that change over time must be handled deliberately to keep historical reports correct.

| Type | Behavior | Use Case |
| --- | --- | --- |
| Type 0 | Retain original value; never change | Original acquisition date |
| Type 1 | Overwrite; no history | Correcting a typo in a name |
| Type 2 | Insert a new row with validity dates and a current flag | ABC class, MRP type, vendor classification, plant region |
| Type 3 | Keep a limited "previous value" column | One prior value is sufficient |
| Type 4/6 (mini-dimension / hybrid) | Split volatile attributes or combine types | High-change attributes such as credit rating bands |

```sql
-- Illustrative Type 2 SCD merge for a material dimension (syntax differs by platform).
-- 1) Close out changed current rows
UPDATE dim_material d
SET    valid_to   = CURRENT_DATE - 1,
       is_current = 0
FROM   stg_material s
WHERE  d.material_number = s.material_number
  AND  d.is_current = 1
  AND  (d.mrp_type <> s.mrp_type OR d.abc_class <> s.abc_class OR d.material_group <> s.material_group);

-- 2) Insert new current versions (for changed and brand-new materials)
INSERT INTO dim_material (material_key, material_number, mrp_type, abc_class, material_group,
                          valid_from, valid_to, is_current)
SELECT NEXT VALUE FOR seq_material_key,
       s.material_number, s.mrp_type, s.abc_class, s.material_group,
       CURRENT_DATE, DATE '9999-12-31', 1
FROM   stg_material s
LEFT JOIN dim_material d
       ON d.material_number = s.material_number AND d.is_current = 1
WHERE  d.material_number IS NULL;   -- no current row exists (new or just closed out)
```

Facts should reference the surrogate key valid *at the transaction or snapshot date* so that historical analysis reflects the attributes as they were then.

---

### Data Lake Concepts

#### Zones and Data Organization

| Zone | Content | Practices |
| --- | --- | --- |
| Raw / landing | Unaltered source extracts, files, and events | Immutable, partitioned by source and ingestion date, retain for replay and audit |
| Cleansed / conformed | Validated, typed, deduplicated, standardized | Enforce schemas, quarantine bad records, apply keys and units |
| Curated / consumption | Business-ready, modeled datasets and marts | Optimized for query, documented, certified |
| Sandbox / exploration | Analyst and data science workspaces | Time-limited, isolated, governed access to production copies |
| Archive | Cold, low-cost, long-term retention | Lifecycle policies and legal-hold support |

**Path and partition design (illustrative)**

```plaintext
lake/
  raw/erp/purchase_order_item/ingest_date=2026-09-24/part-0001.parquet
  raw/mes/machine_events/event_date=2026-09-24/hour=13/part-0007.json.gz
  cleansed/procurement/po_item/po_date=2026-09/
  curated/supply_chain/fact_po_delivery/delivery_month=2026-09/
  sandbox/planning_team/forecast_experiments/
```

Partition on columns that appear in common filters (typically date) with moderate cardinality; over-partitioning creates many tiny files and hurts performance.

#### File and Table Formats

| Format | Type | Characteristics | Typical Use |
| --- | --- | --- | --- |
| CSV / JSON | Row-oriented text | Human-readable, schema-less or loose, larger and slower | Interchange, raw landing |
| Avro | Row-oriented binary with embedded schema | Compact, strong schema evolution | Streaming and ingestion |
| Parquet | Columnar binary | Efficient compression and column pruning, wide ecosystem support | Analytical storage |
| ORC | Columnar binary | Similar advantages, common in certain ecosystems | Analytical storage |
| Delta Lake, Apache Iceberg, Apache Hudi | Open table formats over columnar files | ACID transactions, snapshots and time travel, schema evolution, upserts and deletes, metadata-driven pruning | Lakehouse tables |

Table formats add a metadata layer that tracks which files belong to a table version, enabling atomic commits, concurrent readers and writers, and time travel. Feature sets and maturity differ among these formats and among the engines that support them, so check compatibility with the chosen query engines.

#### Lakehouse Capabilities and Considerations

- **ACID transactions** on object storage via transaction logs or metadata snapshots.
- **Upserts and deletes** (`MERGE`) to apply CDC streams from ERP and to honor deletion requests.
- **Time travel** to query prior versions for audit, reproducibility of reports, and rollback.
- **Schema enforcement and evolution** to prevent silent corruption while permitting controlled change.
- **Compaction and clustering (data layout optimization)** to merge small files and co-locate frequently filtered data.
- **Governance integration**: unified catalog, fine-grained access control, and lineage.

```sql
-- Illustrative MERGE (upsert) applying ERP change records to a lakehouse table.
MERGE INTO silver.po_item AS t
USING bronze.po_item_changes AS c
   ON t.po_number = c.po_number AND t.po_item = c.po_item
WHEN MATCHED AND c.op = 'D' THEN DELETE
WHEN MATCHED AND c.op IN ('U','I') AND c.change_ts > t.last_change_ts THEN
     UPDATE SET t.open_quantity = c.open_quantity,
                t.delivery_date = c.delivery_date,
                t.vendor_id     = c.vendor_id,
                t.last_change_ts = c.change_ts
WHEN NOT MATCHED AND c.op <> 'D' THEN
     INSERT (po_number, po_item, vendor_id, material_id, open_quantity, delivery_date, last_change_ts)
     VALUES (c.po_number, c.po_item, c.vendor_id, c.material_id, c.open_quantity, c.delivery_date, c.change_ts);
```

---

### ETL vs ELT and Ingestion Patterns

| Approach | Description | Fit |
| --- | --- | --- |
| ETL | Extract, transform in a separate engine, then load conformed data | Complex cleansing before load, legacy warehouses, limited target compute |
| ELT | Extract, load raw data, transform inside the scalable target platform (SQL or engine-based) | Cloud warehouses and lakehouses, flexibility, replay from raw |
| Streaming ingestion | Continuous event processing into lake or warehouse | Machine data, near-real-time dashboards |
| Reverse ETL / write-back | Push curated outputs back to operational systems | Approved parameter recommendations, scores, segments |

**Extraction strategies from ERP**

| Strategy | Mechanism | Notes |
| --- | --- | --- |
| Full extract | Reload the entire table | Simple; expensive for large tables; useful for small reference tables and periodic reconciliation |
| Timestamp / delta extract | Select rows changed since the last watermark | Requires reliable change timestamps; can miss physical deletes |
| Application-level delta queues / extractors | ERP-provided change tracking (for example, business content extractors or change pointers) | Preserves business logic; product-specific |
| Log-based CDC | Read database transaction logs | Low source impact, captures inserts, updates, and deletes; needs licensing and operational care |
| API / OData / event-based | Service or event interfaces of the ERP | Cloud ERP; subject to rate limits and payload design |
| File-based | Scheduled file exports | Common for legacy and partner data |

**Design rules for robust pipelines**

1. **Idempotency**: reprocessing the same batch must not create duplicates (use natural keys plus load IDs and `MERGE`).
2. **Watermark management**: store last successful extract markers transactionally with the load.
3. **Late-arriving and out-of-order data**: use event time plus processing time, and allow correction windows.
4. **Deletes**: capture deletions (log-based CDC, tombstone flags, or periodic full-key comparison).
5. **Schema drift handling**: detect and alert on new or changed source columns; evolve schemas under change control.
6. **Reconciliation**: compare record counts and control totals (sums of quantities and values) between source and target on each load.
7. **Backfill and replay**: keep raw data so that transformation logic changes can be re-run over history.
8. **Load orchestration**: dependency-aware scheduling with retries, alerting, and SLA tracking.

**Example reconciliation control (illustrative)**

```plaintext
Load: fact_po_delivery for 2026-09-23
  Source (ERP) row count:      48,212
  Target (warehouse) row count: 48,212     -> PASS
  Source sum(received_qty):    1,204,331.500
  Target sum(received_qty):    1,204,331.500 -> PASS
  Source sum(net_value):       9,884,120.75 (document currency)
  Target sum(net_value_local): 9,884,120.75 * fx_applied -> PASS with documented conversion
  Rejected rows (quarantine):  0
```

The reconciliation tolerance is typically:

$$\left|\sum_{src} x - \sum_{tgt} x\right| \le \varepsilon$$

with $\varepsilon$ set to zero for quantities and counts, and to a documented rounding tolerance where currency conversion applies.

---

### ERP-Specific Data Considerations

| Topic | Challenge | Recommended Handling |
| --- | --- | --- |
| Normalized, wide schemas | Hundreds of tables per process; cryptic technical names | Use vendor-provided semantic extractors or views where available; build a documented mapping layer |
| Business logic in the application | Derived values (statuses, valuations, pricing) not stored as-is | Extract through application-aware interfaces, or replicate logic once in governed transformations |
| Status and flag semantics | "Open", "released", "completed" derived from multiple fields | Centralize in reusable transformation logic and document |
| Organizational structures | Company code, plant, storage location, purchasing organization hierarchies | Model as conformed dimensions; preserve hierarchy versions |
| Unit of measure conversion | Base, order, and issue units differ by material | Store conversion factors as reference data; normalize measures to a standard unit in curated layers |
| Currency handling | Document, local, and group currencies; exchange-rate types and dates | Define rate types and effective dates once; keep both original and converted amounts |
| Calendar handling | Fiscal year variants, factory calendars, time zones | Build a robust date dimension with fiscal and factory attributes |
| History gaps | ERP overwrites master data and planning results | Snapshot regularly (for example, after each MRP run and at period end) and apply SCD Type 2 |
| Deletions and archiving | Records archived or flagged deleted in the ERP | Capture archive events; decide whether to keep or tombstone downstream |
| Multi-system landscapes | Several ERP instances, acquired systems | Standardize master data keys, use crosswalk tables, add a source-system attribute |
| Authorization mapping | ERP authorization objects restrict data by org unit | Reimplement as row-level security in warehouse and semantic layer, kept in sync through governed processes |
| Cloud ERP constraints | API rate limits, limited direct database access | Use provided data-extraction services, bulk APIs, and event feeds; plan for throttling |

**MRP-specific history worth capturing**

| Data | Why Snapshot | Typical Frequency |
| --- | --- | --- |
| Planning results (requirements, planned orders, projected stock) | The ERP recalculates and overwrites; needed for plan stability and accuracy analysis | After each planning run or daily |
| MRP parameters (safety stock, lot size, planned delivery time, MRP type) | Parameter effectiveness analysis and audit of changes | On change, via SCD Type 2 |
| Inventory balances | Turnover, days on hand, trend, and write-down analysis | Daily or period-end |
| Vendor confirmations and promised dates | Supplier reliability and reschedule behavior | Each confirmation change |
| Forecast versions | Forecast accuracy and bias by version and lag | Each forecast cycle |
| Exception messages | Workload and root-cause analysis | Each planning run |

---

### Metadata, Catalog, Lineage, and Data Quality

#### Metadata and Catalog

| Metadata Type | Content | Value |
| --- | --- | --- |
| Technical | Schemas, formats, partitions, sizes, refresh times | Operations and optimization |
| Business | Definitions, owners, glossary terms, KPI formulas | Shared understanding, discovery |
| Operational | Job runs, durations, row counts, failures | Reliability and SLA monitoring |
| Social / usage | Popular datasets, ratings, query history | Prioritization and cleanup |

A **data catalog** makes datasets discoverable and links them to owners, definitions, quality scores, and access policies.

#### Data Lineage

Lineage traces each field from source through every transformation to the consuming report. It supports impact analysis before changing an ERP field, root-cause analysis of wrong numbers, regulatory evidence, and privacy obligations such as locating personal data.

#### Data Quality Dimensions and Rules

| Dimension | Example Rule (ERP/MRP) |
| --- | --- |
| Completeness | Every active material has a base unit, plant assignment, and MRP type |
| Validity | Unit codes and currency codes belong to reference lists; quantities are non-negative where required |
| Uniqueness | No duplicate purchase order item keys in a conformed table |
| Consistency | Material master attributes match between ERP and MES; inventory value reconciles to the ledger |
| Timeliness | Daily load completed before 06:00 local; latest record age within SLA |
| Accuracy | Sampled records agree with source documents; lead times in master data compare plausibly to observed actual lead times |
| Referential integrity | Every fact key resolves to a dimension row or the "Unknown" member |

**Example data quality check pipeline (pseudocode)**

```plaintext
FOR each incoming batch:
    run schema_check(batch, expected_schema)            -> fail fast on incompatible drift
    run null_and_domain_checks(batch, rules)            -> quarantine violating rows
    run duplicate_key_check(batch, business_key)        -> deduplicate by latest change timestamp
    run referential_check(batch, dimension_keys)        -> map to "Unknown" and log
    run reconciliation(batch, source_control_totals)    -> block publish if outside tolerance
    publish quality_scorecard(batch)                    -> failures notify data steward
    IF critical_rule_failed: hold downstream marts, alert on-call, keep prior day's data visible with freshness banner
```

---

### Governance, Security, and Privacy

| Control Area | Practice |
| --- | --- |
| Ownership and stewardship | Assign business owners and data stewards per domain; publish escalation paths |
| Access control | Role-based and attribute-based access; row-level security by org unit; column masking for sensitive fields (prices, salaries, personal data) |
| Segregation of environments | Separate development, test, and production; controlled promotion of pipelines and models |
| Encryption | In transit and at rest with managed keys; separate key administration from data administration |
| Classification | Tag data by sensitivity (public, internal, confidential, regulated) and apply policies automatically |
| Privacy compliance | Support retention limits, deletion and correction requests, pseudonymization, purpose limitation, and data residency requirements where applicable (for example, GDPR-type obligations) |
| Auditability | Log access and changes; retain lineage and load history |
| Retention and lifecycle | Tiered storage and expiry policies aligned to legal and business requirements; legal-hold capability |
| Change management | Versioned transformation code, peer review, automated testing, and documented release |
| Cost governance | Tagging, budgets, workload isolation, and lifecycle policies to control compute and storage spend |

**Security parity risk**: replicating ERP data into a warehouse or lake can silently widen access if the ERP's authorization model is not reproduced. Governance should include periodic comparison of who can see what in the source versus the analytical platform.

**Delete and correction handling in immutable layers**: privacy deletion requests conflict with append-only raw zones. Design for this with pseudonymization or tokenization at ingestion, crypto-shredding (destroying the encryption key of a data subject's records), or table formats that support physical deletion and vacuum, following legal counsel's guidance.

---

### Performance, Cost, and Operations

**Query performance techniques**

| Technique | Benefit |
| --- | --- |
| Partition pruning and clustering on common filters | Reads fewer files or blocks |
| Columnar formats with compression | Less I/O; column pruning |
| Pre-aggregation (aggregate tables, materialized views, cube aggregates) | Fast common roll-ups |
| Compaction of small files | Reduces metadata and open overhead |
| Statistics and adaptive execution | Better join ordering and skew handling |
| Result and metadata caching | Speeds repeated dashboard queries |
| Workload management and query queues | Prevents ad hoc queries from starving scheduled reports |
| Denormalized wide tables for hot paths | Avoids repeated joins for stable, high-use queries |

**Cost levers**

- Separate storage from compute; auto-suspend or auto-scale compute; use lifecycle tiers (hot, warm, cold, archive).
- Avoid unnecessary full reloads; use incremental processing.
- Retain raw data long enough for replay, but define expiry for derived and sandbox data.
- Monitor query patterns and retire unused datasets and dashboards.

A simple monthly cost model can help compare options:

$$C_{month} \approx S \cdot c_s + \sum_{w} H_w \cdot c_w + D_{out} \cdot c_n$$

where $S$ is stored volume, $c_s$ unit storage price, $H_w$ compute hours for workload $w$ at price $c_w$, and $D_{out}$ data transferred out at network price $c_n$. [Inference] Prices, tiers, and billing granularity differ by provider; use actual price lists and observed usage.

**Operations**

- Monitor pipeline latency, failure rate, data freshness, row-count anomalies, and cost per workload.
- Define SLAs and SLOs per dataset tier (for example, executive KPI marts more stringent than exploratory sandboxes).
- Maintain runbooks for failed loads, late source data, and schema changes.
- Test restores and disaster recovery for the platform (ties to business continuity planning).

---

### Choosing an Architecture

```mermaid
flowchart TD
    S[Start: analytical platform requirement] --> Q1{Primary data structured<br/>and well understood?}
    Q1 -- Yes --> Q2{Need strict governance,<br/>consistent KPIs, SQL BI?}
    Q1 -- No --> Q3{Need ML, semi-structured or<br/>unstructured data at scale?}
    Q2 -- Yes --> Q4{Also need ML or<br/>raw data retention?}
    Q2 -- No --> LAKE[Data lake with<br/>curated zones]
    Q4 -- Yes --> LH[Lakehouse:<br/>open tables plus governance]
    Q4 -- No --> DW[Data warehouse<br/>Kimball or Data Vault + marts]
    Q3 -- Yes --> LH
    Q3 -- No --> LAKE
    DW --> G[Add semantic layer,<br/>catalog, lineage, DQ]
    LH --> G
    LAKE --> G
```

| Situation | Suggested Direction |
| --- | --- |
| Mostly ERP financial and supply chain KPIs; strong SQL/BI culture | Governed warehouse with dimensional marts, possibly on a cloud MPP platform |
| Heavy IoT, machine, and log data plus forecasting and predictive maintenance | Lake or lakehouse with streaming ingestion and feature engineering |
| Both, with desire to avoid duplicated copies | Lakehouse with curated star-schema tables and a semantic layer |
| Frequent source changes and stringent audit needs | Data Vault core with dimensional presentation layer |
| Large decentralized organization with strong domain teams | Data mesh principles on a shared platform with federated governance |
| Need real-time operational visibility only | Operational reporting layer (ODS, embedded analytics) rather than a full warehouse |

---

### Worked Example: Building a Supply Chain Analytics Foundation

**Goal**: Provide trusted, consistent supplier performance, inventory, and planning-effectiveness analytics across three plants running two ERP instances, with machine data from shop-floor systems for predictive maintenance.

**Design decisions**

1. **Platform**: lakehouse on object storage using an open table format, with a SQL warehouse engine for BI and a notebook environment for data science.
2. **Ingestion**: log-based CDC from both ERP instances for high-volume transactional tables; nightly full loads for small reference tables; streaming ingestion for machine events; all landing in immutable raw tables with source-system and batch metadata.
3. **Conformance**: cross-reference tables map material, vendor, and plant keys across ERP instances to enterprise surrogate keys; unit-of-measure and currency conversion applied once in the silver layer with documented rate types.
4. **Modeling**: Data Vault hubs and satellites in the integration layer capture change history for materials and vendors; Kimball-style star schemas in the gold layer provide `fact_po_delivery`, `fact_inventory_snapshot`, `fact_planning_snapshot`, and conformed dimensions.
5. **History capture**: daily inventory snapshots; planning results captured after each MRP run; SCD Type 2 on material planning attributes.
6. **Semantic layer**: OTIF, inventory turnover, days on hand, forecast accuracy (WAPE and bias), and schedule adherence defined once, with owners and versioning.
7. **Security**: row-level security by plant and purchasing organization synchronized from ERP authorization data; masking of price and cost fields for non-procurement roles.
8. **Quality and reconciliation**: automated control totals per load, inventory value reconciled to the general ledger monthly, quality scorecards visible in the catalog.
9. **ML enablement**: feature tables (lead-time statistics, demand variability, supplier reliability scores) computed from silver and gold layers, feeding forecasting and safety-stock recommendation models. Approved parameter recommendations return to the ERP through a governed change workflow rather than direct database writes.

**Illustrative load schedule and freshness tiers**

| Dataset | Refresh | Freshness Target |
| --- | --- | --- |
| Machine events (bronze) | Continuous | Minutes |
| PO deliveries and goods movements | Every 15 to 60 minutes via CDC | Under 1 hour |
| Inventory snapshot | Daily after close of business | By 06:00 local |
| Planning snapshot | After each MRP run | Within 30 minutes of run completion |
| Financial reconciliation marts | Daily, plus period-end runs | By 08:00 local; period-end per close calendar |
| Executive KPI scorecards | Daily | By 07:00 local |

These targets are examples and should be set from the decisions each dataset supports.

---

### Common Pitfalls

**Key Points**

- **Data swamp**: loading everything into a lake without cataloging, ownership, quality rules, or retention, so nobody trusts or can find anything.
- **Skipping modeling** because "schema-on-read" is flexible, leading to inconsistent joins and metric definitions across teams.
- **Full reloads as the default**, causing long windows, source impact, and missed SLAs; lack of CDC or delta design.
- **Ignoring deletes and late-arriving data**, so warehouse totals drift from the ERP.
- **No history strategy**: relying on the ERP for trends when it overwrites planning results, master data, and balances.
- **Fan-out and grain errors**: joining facts at different grains and double-counting measures.
- **Averaging non-additive measures** such as ratios and percentages instead of recomputing from components.
- **Inconsistent business definitions** embedded separately in each dashboard rather than in a shared semantic layer.
- **Security parity gaps**: analytical platforms exposing data that ERP authorizations would restrict, or retaining personal data beyond permitted periods.
- **Small-file and over-partitioning problems** degrading lake performance and inflating cost.
- **Treating ELT as "no transformation design"**, leaving unmanaged SQL sprawl with no testing, versioning, or lineage.
- **Underestimating ERP semantics**: extracting raw tables without replicating application logic (statuses, valuations, conversions), producing numbers that do not match ERP reports.
- **No reconciliation to source or ledger**, so discrepancies surface only when executives notice.
- **Over-buying real-time**, building streaming pipelines where hourly refresh meets the need.
- **Tool-first thinking**: selecting a platform before defining use cases, ownership, and governance.
- **Neglecting operations**: no monitoring of freshness, cost, and failures; no runbooks or ownership for pipeline support.

---

### Conclusion

Data warehouses, data lakes, and lakehouses are complementary answers to the same underlying need: a governed, historized, integrated analytical foundation separate from the transactional ERP. Warehouses contribute structured, conformed, performance-tuned models and consistent metrics; lakes contribute low-cost scale, raw-data retention, and support for machine data and data science; lakehouses unify storage and governance on open formats. For ERP and MRP analytics, the decisive design elements are conformed dimensional models with correct grain and slowly changing dimension handling, snapshotting of data the ERP overwrites (planning results, master data attributes, inventory balances), robust incremental ingestion with idempotency, delete handling, and reconciliation, and a governance layer covering catalog, lineage, quality, security parity, and a single semantic definition of metrics. Technology choices (formats, engines, vendors, and price models) evolve quickly, so architectures should favor open formats, modular layers, and replayable raw data, and each requirement should be justified by the decisions it supports. Figures, schedules, and thresholds shown here are illustrative and should be validated against actual workloads and platform documentation.

**Next Steps**

- Dimensional modeling deep dive: star schemas, fact grains, and conformed dimensions
- Data Vault 2.0 modeling patterns and loading templates
- Slowly changing dimension implementation and testing
- Change data capture design for ERP sources
- Open table formats (Delta Lake, Apache Iceberg, Apache Hudi): transactions, time travel, compaction
- Semantic layers and governed metric stores
- Data quality frameworks, reconciliation, and observability
- Data catalog, lineage, and metadata management
- Streaming architectures for machine and event data
- Feature stores and ML pipelines for demand forecasting and safety stock optimization

**Related Topics**

- Operational vs Analytical Reporting
- Master Data Management and data governance
- Fraud Detection and Continuous Controls Monitoring
- Business Continuity and Cyber Resilience
- Encryption, Network Security, and Identity Management
- Data privacy and retention in analytics platforms
- Process mining for procure-to-pay and order-to-cash
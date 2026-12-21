## Data Architecture


**Data architecture** is the set of models, policies, standards, and structural decisions that govern how data is collected, stored, integrated, organized, and served to consumers. It defines the *shape* of the data estate: where data lives, in what format, under what controls, and how it flows between systems. Three storage-and-analytics patterns dominate analytical architecture: the **data warehouse** (curated, structured, schema-on-write), the **data lake** (raw, flexible, schema-on-read, low-cost object storage), and the **lakehouse** (open table formats that add warehouse-style management, transactions, and governance on top of lake storage). In a Digital Maturity & Sustainability context, architecture decisions determine long-run cost, energy consumption, agility, and trust. Duplicated copies, unmanaged raw dumps, and over-provisioned compute accumulate cost and carbon footprint, while a deliberately designed architecture supports reuse, governance, and efficient analytics and AI.

### Foundations

**Key Points**

- Architecture is a set of **trade-offs**, not a product choice. Warehouse, lake, and lakehouse each optimize different properties: consistency, flexibility, cost, and openness.
- The central design questions are: *what workloads must be served* (BI, ad hoc SQL, data science, streaming, operational analytics), *what data types exist* (structured, semi-structured, unstructured), *what governance is required*, and *what skills and budget are available*.
- **Separation of storage and compute** is the defining shift of modern analytical architecture. It allows each to scale and be paid for independently.
- A lake without governance and cataloging becomes a "data swamp." A warehouse without flexibility becomes a bottleneck. A lakehouse without discipline becomes both.
- Open table formats (such as Apache Iceberg, Delta Lake, and Apache Hudi) bring ACID transactions, schema evolution, and time travel to lake storage. Their features and maturity evolve, so verify current capabilities in each project's documentation. [Unverified]
- Architecture should be **layered** (raw, cleaned, curated, served) so quality and governance improve at each step and consumers know what they are reading.
- Most real organizations run a **hybrid**: for example, a lakehouse for broad analytics and ML plus a specialized warehouse or serving layer for latency-sensitive BI. [Inference]
- Architecture must be governed: ownership, classification, quality, retention, and cost allocation apply to every layer.

**Core Terminology**

| Term | Definition |
| --- | --- |
| Data warehouse | A central repository of integrated, curated, structured data modeled for analytics and reporting |
| Data lake | A large-scale store of raw data in native or open formats, typically on object storage, with structure applied at read time |
| Lakehouse | An architecture that layers warehouse-style management (transactions, schema enforcement, governance, SQL performance) on open-format lake storage |
| Data mart | A subject-focused subset of a warehouse serving a business function |
| Schema-on-write | Data is validated and structured before it is stored |
| Schema-on-read | Data is stored as-is and structure is applied when it is queried |
| ETL | Extract, Transform, Load: transform data before loading it into the target |
| ELT | Extract, Load, Transform: load raw data first, then transform inside the target platform |
| Object storage | Scalable, low-cost, API-accessed storage for files and blobs |
| Open table format | A specification that adds table semantics (metadata, snapshots, transactions) over files in object storage |
| ACID | Atomicity, Consistency, Isolation, Durability: transactional guarantees |
| Columnar format | A file layout storing values by column (for example, Parquet, ORC), optimized for analytics |
| Partitioning | Dividing a table into segments by a key (such as date) so queries scan less data |
| Medallion architecture | A layered pattern commonly named bronze (raw), silver (cleaned), gold (curated) |
| Dimensional model | A modeling approach using fact tables (measurements) and dimension tables (context) |
| Data vault | A modeling approach using hubs, links, and satellites, designed for auditability and agility |
| Time travel | Querying a table as it existed at an earlier point in time |
| Compaction | Rewriting many small files into fewer larger files to improve performance |
| Data virtualization / federation | Querying data in place across sources without copying it |
| Semantic layer | A governed layer defining business metrics and dimensions consistently for all consumers |

### Why Architecture Matters

Without deliberate architecture, organizations typically show these symptoms:

- **Silos and extracts:** each team builds its own database or spreadsheet extract, producing conflicting numbers.
- **Brittle point-to-point pipelines:** every new consumer requires a custom integration.
- **Swamps:** raw files accumulate with no catalog, owner, or retention rule.
- **Slow analytics:** BI queries scan huge unpartitioned tables and runtimes grow.
- **Cost surprises:** storage and compute grow faster than the value delivered.
- **Weak governance:** nobody knows where personal data resides or who may access it.
- **Unreliable AI:** models are trained on inconsistent, unversioned copies of data.
- **Environmental waste:** redundant copies, always-on idle clusters, and full reloads consume energy without adding value.

### Pattern 1: The Data Warehouse

A data warehouse integrates data from operational systems into a consistent, modeled, historical store optimized for reporting and analysis.

**Characteristics**

| Property | Description |
| --- | --- |
| Data types | Primarily structured (tables) |
| Schema | Schema-on-write; defined and enforced before or during load |
| Modeling | Dimensional (star or snowflake), normalized (third normal form), or data vault |
| Workloads | BI, dashboards, standard reports, SQL analytics |
| Quality | High, because data is cleansed and conformed before use |
| Consistency | Strong, with transactions and constraints |
| Users | Analysts, business users, finance, regulatory reporting |
| Strengths | Performance, reliability, governance, well-understood modeling practices |
| Limitations | Less suited to unstructured data and exploratory ML on raw data; rigid when requirements change quickly; can be costly at scale depending on platform and pricing model |

**Two classic design philosophies**

| Approach | Core idea | Trade-off |
| --- | --- | --- |
| Inmon (enterprise warehouse first) | Build a normalized, integrated enterprise warehouse, then derive marts | Strong integration and consistency; slower initial delivery |
| Kimball (dimensional, bottom-up) | Build business-process-focused dimensional marts conformed through shared dimensions | Faster value and user-friendly models; requires discipline in conformed dimensions |

Many organizations blend both approaches in practice. [Inference]

#### Dimensional Modeling

A **fact table** records measurable events at a declared grain (for example, one row per permit application). **Dimension tables** describe the context (date, resident, location, permit type).

```mermaid
erDiagram
    FACT_PERMIT_APPLICATION {
        bigint application_key PK
        int date_key FK
        int resident_key FK
        int location_key FK
        int permit_type_key FK
        int days_to_decision
        decimal fee_amount
    }
    DIM_DATE {
        int date_key PK
        date full_date
        int year
        int month
        string fiscal_period
    }
    DIM_RESIDENT {
        int resident_key PK
        string resident_id
        string age_group
        string barangay
        date effective_from
        date effective_to
        boolean is_current
    }
    DIM_LOCATION {
        int location_key PK
        string barangay_code
        string city
        string province
    }
    DIM_PERMIT_TYPE {
        int permit_type_key PK
        string permit_type_code
        string permit_type_label
    }
    FACT_PERMIT_APPLICATION }o--|| DIM_DATE : "submitted on"
    FACT_PERMIT_APPLICATION }o--|| DIM_RESIDENT : "filed by"
    FACT_PERMIT_APPLICATION }o--|| DIM_LOCATION : "located in"
    FACT_PERMIT_APPLICATION }o--|| DIM_PERMIT_TYPE : "of type"
```

**Example: star schema DDL and a typical analytical query (SQL)**

```sql
CREATE TABLE dim_permit_type (
    permit_type_key   INTEGER PRIMARY KEY,
    permit_type_code  VARCHAR(10)  NOT NULL,
    permit_type_label VARCHAR(120) NOT NULL
);

CREATE TABLE dim_date (
    date_key     INTEGER PRIMARY KEY,   -- e.g., 20261002
    full_date    DATE NOT NULL,
    year         SMALLINT NOT NULL,
    month        SMALLINT NOT NULL,
    fiscal_period VARCHAR(10)
);

CREATE TABLE fact_permit_application (
    application_key  BIGINT PRIMARY KEY,
    date_key         INTEGER NOT NULL REFERENCES dim_date(date_key),
    permit_type_key  INTEGER NOT NULL REFERENCES dim_permit_type(permit_type_key),
    days_to_decision INTEGER,
    fee_amount       NUMERIC(12,2)
);

-- Average turnaround by permit type and month
SELECT d.year, d.month, p.permit_type_label,
       COUNT(*)                      AS applications,
       AVG(f.days_to_decision)       AS avg_days_to_decision
FROM fact_permit_application f
JOIN dim_date d        ON d.date_key = f.date_key
JOIN dim_permit_type p ON p.permit_type_key = f.permit_type_key
GROUP BY d.year, d.month, p.permit_type_label
ORDER BY d.year, d.month, p.permit_type_label;
```

Constraint enforcement and DDL syntax differ across platforms. Some cloud analytical warehouses treat primary and foreign keys as informational rather than enforced, so verify the behavior of the target platform. [Unverified]

#### Slowly Changing Dimensions (SCD)

Dimensions change over time (a resident moves). **SCD Type 2** preserves history by adding a new row with effective dates and a current flag.

```sql
-- SCD Type 2: close the old row and insert the new version when address changes
UPDATE dim_resident
SET effective_to = CURRENT_DATE, is_current = FALSE
WHERE resident_id = 'R-1001' AND is_current = TRUE
  AND barangay <> 'Poblacion';

INSERT INTO dim_resident (resident_key, resident_id, age_group, barangay, effective_from, effective_to, is_current)
SELECT NEXT_KEY, 'R-1001', '30-39', 'Poblacion', CURRENT_DATE, NULL, TRUE
WHERE EXISTS (
    SELECT 1 FROM dim_resident
    WHERE resident_id = 'R-1001' AND is_current = FALSE AND effective_to = CURRENT_DATE
);
```

`NEXT_KEY` is a placeholder for the surrogate key generator, which differs by platform. In production, use a tested `MERGE` or the platform's native change-handling feature.

| SCD type | Behavior | Use when |
| --- | --- | --- |
| Type 1 | Overwrite old value | History is not needed (correcting a typo) |
| Type 2 | Add new row with effective dates | History must be preserved for accurate past reporting |
| Type 3 | Add a column for previous value | Only one prior value is needed |

#### Warehouse Layers

```mermaid
flowchart LR
    A["Operational sources"] --> B["Staging: raw copy, minimal change"]
    B --> C["Integration: cleansed, conformed, historized"]
    C --> D["Presentation: marts, star schemas"]
    D --> E["BI, reports, dashboards"]
    C -.->|"Governed metrics"| F["Semantic layer"]
    F --> E
```

### Pattern 2: The Data Lake

A data lake stores large volumes of raw data in native or open formats on inexpensive, scalable object storage. Structure is applied when data is read.

**Characteristics**

| Property | Description |
| --- | --- |
| Data types | Structured, semi-structured (JSON, logs), and unstructured (documents, images, audio) |
| Schema | Schema-on-read |
| Storage | Object storage with open file formats (Parquet, ORC, Avro, JSON, CSV) |
| Workloads | Data science, machine learning, exploratory analysis, large-scale batch processing, archival |
| Strengths | Low storage cost, flexibility, supports any data type, keeps raw history |
| Limitations | No built-in transactions or consistency on plain files, weak governance by default, performance varies, risk of swamp |

**Why plain lakes struggle**

- **No atomic updates.** Two writers can leave a directory in an inconsistent state. A reader can see partial writes.
- **No schema enforcement.** Incompatible files accumulate silently.
- **Small-files problem.** Many tiny files degrade scan performance.
- **No updates or deletes at record level.** Correcting or deleting individual records (including privacy deletion requests) requires rewriting files.
- **Poor discoverability.** Without a catalog and ownership, data cannot be found or trusted.

#### Lake Zones

Zones separate data by refinement level and by who may use it.

| Zone | Content | Typical consumers | Governance |
| --- | --- | --- | --- |
| Landing / raw | Immutable copy of source data, as received | Pipelines, auditors | Strict access, retention rules, lineage to source |
| Cleansed / standardized | Validated, typed, deduplicated, consistently formatted | Data engineers, scientists | Quality rules applied |
| Curated / conformed | Business-aligned, joined, documented datasets | Analysts, applications | Ownership, certification, glossary links |
| Sandbox | Experimental workspace | Data scientists | Budget caps, expiry, no production dependency |
| Archive | Cold, rarely accessed history | Compliance, rare analysis | Retention and disposal schedules |

#### Storage Layout and Formats

**Columnar formats** (Parquet, ORC) store each column contiguously. They compress well and let a query read only the columns it needs. **Row formats** (CSV, JSON, Avro) suit write-heavy and streaming scenarios. Avro is commonly used for schema-evolving record streams.

| Format | Layout | Strengths | Considerations |
| --- | --- | --- | --- |
| CSV | Row, text | Universal, human readable | No types, no compression by default, ambiguous parsing |
| JSON | Row, text | Flexible nesting | Verbose, slower scans |
| Avro | Row, binary | Schema embedded, good for streaming and evolution | Less efficient for column-selective analytics |
| Parquet | Columnar, binary | Efficient compression and column pruning, widely supported | Poor fit for frequent small updates on its own |
| ORC | Columnar, binary | Efficient compression and indexes | Ecosystem support varies by engine |

**Partitioning and layout example (conceptual)**

```text
s3://city-data-lake/curated/permits/
    year=2026/month=09/part-0000.parquet
    year=2026/month=10/part-0000.parquet
```

Partition by columns that queries commonly filter on and that have moderate cardinality. Over-partitioning (for example, by a high-cardinality ID) creates millions of tiny files and slows queries. [Inference]

**Example: writing partitioned Parquet in Python (pandas with PyArrow)**

```python
import pandas as pd

df = pd.DataFrame({
    "application_id": ["A-1", "A-2", "A-3"],
    "submitted_at": pd.to_datetime(["2026-09-03", "2026-09-17", "2026-10-01"]),
    "status": ["approved", "rejected", "under_review"],
    "fee_amount": [1500.0, 800.0, 1200.0],
})
df["year"] = df["submitted_at"].dt.year
df["month"] = df["submitted_at"].dt.month

df.to_parquet(
    "curated/permits",
    engine="pyarrow",
    partition_cols=["year", "month"],
    index=False,
)
```

The path above is a local directory for illustration. Object storage paths and credentials depend on the provider and library configuration. Never place credentials in source code.

**Output** (resulting layout)

```text
curated/permits/year=2026/month=9/<file>.parquet
curated/permits/year=2026/month=10/<file>.parquet
```

#### The Data Swamp Problem

A swamp is a lake that has lost its usefulness. Typical causes: no ownership, no catalog, no quality checks, no retention rules, and ingestion without purpose. Prevention requires metadata and ownership at ingestion, zones with defined quality levels, and lifecycle rules.

### Pattern 3: The Lakehouse

A lakehouse combines low-cost, open-format lake storage with the management features of a warehouse by adding a **table format and metadata layer** that provides transactions, schema management, and efficient queries.

**Characteristics**

| Property | Description |
| --- | --- |
| Data types | All types, with managed tables for structured and semi-structured data |
| Storage | Object storage with open file formats, typically Parquet |
| Table layer | Open table format (Apache Iceberg, Delta Lake, Apache Hudi) providing ACID transactions, snapshots, schema evolution |
| Compute | Multiple engines can read the same tables (SQL engines, Spark, streaming, ML frameworks), depending on the format and engine support |
| Workloads | BI, SQL analytics, data engineering, streaming, data science, and ML on one copy of data |
| Strengths | Fewer copies, open formats, unified governance, supports both BI and ML |
| Limitations | Younger ecosystem, operational complexity (compaction, maintenance), BI latency may trail dedicated warehouses for some workloads, engine and format compatibility varies |

**How open table formats work (conceptual)**

Data files (Parquet) sit in object storage. A **metadata layer** (manifests, transaction logs, snapshots) records which files make up each version of a table. Writers commit a new snapshot atomically by updating the metadata pointer, and readers see a consistent snapshot. This gives:

- **ACID transactions** on object storage.
- **Schema enforcement and evolution** (add, rename, or reorder columns in a controlled way).
- **Time travel** (query an earlier snapshot, roll back mistakes).
- **Row-level updates, deletes, and merges** (by rewriting or marking files).
- **Partition evolution and hidden partitioning** in some formats, so users do not need to know physical layout.
- **Efficient pruning** using file-level statistics.

Specific capabilities differ by format and version, so confirm details in current documentation. [Unverified]

```mermaid
flowchart TD
    subgraph Compute["Compute engines (interchangeable)"]
        E1["SQL engine"]
        E2["Spark / batch processing"]
        E3["Streaming engine"]
        E4["ML framework"]
    end
    subgraph Table["Open table format layer"]
        M["Metadata: snapshots, manifests, transaction log"]
        S["Schema and statistics"]
    end
    subgraph Storage["Object storage"]
        F1["Parquet data files"]
        F2["Delete files / change files"]
    end
    subgraph Gov["Governance and catalog"]
        C["Catalog, access policies, lineage, quality"]
    end
    E1 --> M
    E2 --> M
    E3 --> M
    E4 --> M
    M --> F1
    M --> F2
    S --> M
    C -.-> M
    C -.-> E1
```

#### Medallion Architecture

A common lakehouse organization uses three refinement layers. Names (bronze, silver, gold) are conventional, and some organizations use different layer names or more layers.

| Layer | Content | Typical operations | Consumers |
| --- | --- | --- | --- |
| Bronze (raw) | Append-only, source-faithful copy with ingestion metadata | Ingest, minimal parsing, retain history | Pipelines, audit |
| Silver (cleaned) | Validated, deduplicated, typed, conformed, standardized | Quality rules, joins to reference and master data, SCD handling | Data engineers, scientists, analysts |
| Gold (curated) | Business-level aggregates, dimensional models, feature tables, data products | Aggregation, metric definition, certification | BI, applications, ML, external consumers |

```mermaid
flowchart LR
    S1["Operational databases"] --> B["Bronze: raw, append-only"]
    S2["Files and logs"] --> B
    S3["Event streams"] --> B
    B -->|"Validate, deduplicate, standardize"| SV["Silver: cleaned and conformed"]
    SV -->|"Model, aggregate, certify"| G["Gold: curated data products"]
    G --> BI["BI and dashboards"]
    G --> ML["ML features and models"]
    G --> API["APIs and data sharing"]
    SV -.->|"Failed records"| Q["Quarantine"]
```

#### Lakehouse Example: Incremental Upsert (SQL)

Many table formats support a `MERGE` statement for upserts. The example below uses generic syntax. Exact keywords, supported clauses, and options differ among engines and formats. [Unverified]

```sql
MERGE INTO silver.residents AS t
USING bronze_changes.residents_latest AS s
   ON t.resident_id = s.resident_id
WHEN MATCHED AND s.change_type = 'DELETE' THEN DELETE
WHEN MATCHED THEN UPDATE SET
     t.first_name   = s.first_name,
     t.last_name    = s.last_name,
     t.birth_date   = s.birth_date,
     t.barangay     = s.barangay,
     t.updated_at   = s.change_ts
WHEN NOT MATCHED AND s.change_type <> 'DELETE' THEN INSERT
     (resident_id, first_name, last_name, birth_date, barangay, updated_at)
VALUES
     (s.resident_id, s.first_name, s.last_name, s.birth_date, s.barangay, s.change_ts);
```

#### Time Travel and Rollback (generic illustration)

```sql
-- Query a table as of an earlier time (syntax varies by engine and format)
SELECT COUNT(*) FROM silver.residents TIMESTAMP AS OF '2026-09-30 00:00:00';

-- Compare current and prior snapshot to investigate an unexpected change
SELECT c.resident_id
FROM silver.residents c
LEFT JOIN (SELECT * FROM silver.residents TIMESTAMP AS OF '2026-09-30 00:00:00') p
       ON p.resident_id = c.resident_id
WHERE p.resident_id IS NULL;
```

Time travel retention is limited by configured snapshot expiry and cleanup, so it is not a substitute for backups or long-term audit archives. Behavior may vary by format and configuration.

#### Table Maintenance

Lakehouse tables need ongoing maintenance:

| Task | Purpose |
| --- | --- |
| Compaction | Rewrite many small files into larger ones to improve read performance |
| Snapshot expiry | Remove old snapshots to reclaim storage and limit metadata growth |
| Orphan file cleanup | Delete unreferenced data files left by failed writes |
| Clustering / sorting | Co-locate related rows to improve data skipping |
| Statistics refresh | Keep file and column statistics current for the query planner |

Maintenance consumes compute, so schedule it by table activity and criticality rather than uniformly. [Inference]

### Comparison: Warehouse, Lake, and Lakehouse

| Dimension | Warehouse | Lake | Lakehouse |
| --- | --- | --- | --- |
| Primary data | Structured | All types, raw | All types, managed |
| Schema | On write | On read | On write for managed tables; on read for raw zones |
| Storage | Proprietary or managed internal | Object storage, open files | Object storage, open files and table format |
| Transactions (ACID) | Yes | No (plain files) | Yes (via table format) |
| BI and SQL performance | Typically strong and predictable | Variable | Strong and improving, workload dependent |
| ML and data science | Limited without export | Strong | Strong |
| Streaming support | Platform dependent | Possible with additional tooling | Native or well supported in many table formats |
| Governance | Strong | Weak by default | Strong if catalog and policies are applied |
| Cost profile | Often higher per TB for compute and storage, depends on platform | Lowest storage cost | Low storage cost, compute varies |
| Openness / lock-in | Often proprietary formats | Open | Open formats, but catalog and engine lock-in can remain |
| Operational complexity | Lower (managed) | Medium | Higher (maintenance, multiple components) |
| Typical risk | Rigidity, cost growth | Swamp | Complexity, immature governance |

Cost and performance comparisons depend heavily on workload, vendor, pricing model, and tuning. Benchmark with your own data before drawing conclusions. [Unverified]

### Choosing an Architecture

Select by scoring candidate architectures against weighted criteria. Let $w_k$ be the weight of criterion $k$ with $\sum_k w_k = 1$, and let $s_{a,k}$ be the fit score (for example, 1 to 5) of architecture $a$ on criterion $k$:

$$S_a = \sum_{k} w_k \, s_{a,k}$$

**Example (illustrative):** A municipal government evaluates three options.

| Criterion | Weight $w_k$ | Warehouse $s$ | Lake $s$ | Lakehouse $s$ |
| --- | --- | --- | --- | --- |
| Structured BI and regulatory reporting | 0.30 | 5 | 2 | 4 |
| Unstructured data and ML needs | 0.15 | 2 | 5 | 5 |
| Governance and auditability | 0.25 | 5 | 2 | 4 |
| Staff skills and operational simplicity | 0.20 | 4 | 3 | 3 |
| Openness and avoiding lock-in | 0.10 | 2 | 5 | 4 |

$$S_{warehouse} = 0.30(5) + 0.15(2) + 0.25(5) + 0.20(4) + 0.10(2) = 4.05$$



$$S_{lake} = 0.30(2) + 0.15(5) + 0.25(2) + 0.20(3) + 0.10(5) = 3.05$$



$$S_{lakehouse} = 0.30(4) + 0.15(5) + 0.25(4) + 0.20(3) + 0.10(4) = 4.15$$

The scores are a structured discussion aid, not an objective verdict. Weights encode judgment and should be agreed by leadership before scoring. A small organization with mostly structured reporting and limited engineering capacity may rationally choose a managed warehouse even when a lakehouse scores slightly higher, because operational simplicity can dominate.

**Decision guide**

| Situation | Leaning |
| --- | --- |
| Mostly structured data, BI and regulatory reporting dominate, small platform team | Managed warehouse |
| Large volumes of diverse raw data, exploratory data science, low budget for storage | Lake (with strong governance), moving toward lakehouse |
| Need both BI and ML on shared data, want open formats and multiple engines | Lakehouse |
| Strict low-latency dashboards for many concurrent users | Warehouse or a serving layer on top of the lakehouse |
| Existing warehouse works well, new ML and unstructured needs emerge | Hybrid: keep the warehouse, add lake or lakehouse |
| Domain teams own data and need autonomy | Lakehouse or warehouse platform with domain-oriented data products |

### Ingestion and Transformation Patterns

#### ETL versus ELT

| Aspect | ETL | ELT |
| --- | --- | --- |
| Transform location | Separate processing engine before load | Inside the target platform after load |
| Raw data retained | Often not | Yes, raw data stored then transformed |
| Flexibility to reprocess | Lower | Higher |
| Best fit | Strict pre-load validation, constrained target, sensitive masking before load | Scalable platforms, analytics engineering, evolving requirements |

Many organizations use both: mask or filter sensitive fields before loading, then transform inside the platform. [Inference]

#### Batch, Micro-Batch, and Streaming

| Mode | Latency | Typical use | Considerations |
| --- | --- | --- | --- |
| Batch | Minutes to hours | Reporting, nightly loads | Simple, efficient, higher latency |
| Micro-batch | Seconds to minutes | Near-real-time dashboards | Balance of simplicity and freshness |
| Streaming | Sub-second to seconds | Fraud detection, operational alerts, IoT | Higher complexity and always-on compute cost |

Choose the **least frequent refresh that satisfies the requirement**. Real-time everywhere increases cost and energy use with little benefit when decisions are made daily. [Inference]

#### Change Data Capture (CDC)

CDC reads a source database's change log to replicate inserts, updates, and deletes incrementally instead of reloading entire tables. It reduces load on sources and reduces data movement.

```mermaid
flowchart LR
    A["Source database"] -->|"Transaction log"| B["CDC connector"]
    B --> C["Event stream / change files"]
    C --> D["Bronze: change log (append-only)"]
    D -->|"MERGE: apply inserts, updates, deletes"| E["Silver: current-state tables"]
    E --> F["Gold: marts and data products"]
```

**Example: incremental load with a watermark (Python)**

```python
import pandas as pd
import sqlalchemy as sa

def incremental_extract(engine_url: str, last_watermark: str) -> tuple[pd.DataFrame, str]:
    engine = sa.create_engine(engine_url)
    query = sa.text("""
        SELECT application_id, status, updated_at
        FROM permits
        WHERE updated_at > :wm
        ORDER BY updated_at
    """)
    df = pd.read_sql(query, engine, params={"wm": last_watermark})
    new_wm = df["updated_at"].max().isoformat() if len(df) else last_watermark
    return df, new_wm

# df, wm = incremental_extract("postgresql+psycopg2://readonly@host/db", "2026-10-01T00:00:00")
```

A timestamp watermark misses hard deletes and can miss rows when clocks or commit ordering differ. Log-based CDC is generally more complete. Behavior depends on the source system, so test with realistic update patterns. Use a read-only account and a secrets manager for credentials.

### Data Modeling Approaches Across Layers

| Layer | Common modeling approach | Rationale |
| --- | --- | --- |
| Raw / bronze | Source-shaped, append-only | Preserve fidelity and history |
| Integration / silver | Normalized, conformed entities; data vault in some organizations | Integration, auditability, reuse |
| Presentation / gold | Dimensional models, wide denormalized tables, feature tables | Query speed and usability |

**Data vault in brief.** *Hubs* hold business keys, *links* hold relationships, and *satellites* hold descriptive attributes with history. It supports auditable, parallel loading and tolerates source change, but it needs a presentation layer on top because it is not designed for direct end-user querying. [Inference]

### Performance and Cost Engineering

#### Scan Cost and Pruning

For a table of size $T$ (bytes) where a query filters on a partitioned column and selects $c$ of $C$ equal-width columns in a columnar format, a first-order estimate of bytes scanned is:

$$B_{scan} \approx T \times p \times \frac{c}{C}$$

where $p$ is the fraction of partitions or files that survive pruning. This is a simplification, because compression, column widths, and statistics skip differ by data and engine, but it shows why partitioning and columnar storage reduce scanned data, compute time, and energy. [Inference]

**Example (illustrative):** A 2 TB table, a query reading 4 of 40 equal columns, and a filter pruning to 10% of partitions:

$$B_{scan} \approx 2 \times 0.10 \times \frac{4}{40} = 0.02 \text{ TB} \approx 20 \text{ GB}$$

versus a full scan of 2 TB, roughly a 100-fold reduction under these assumptions.

#### Storage Cost

For monthly storage cost with data volume $V$ (GB) and tier price $P_{tier}$ (cost per GB-month):

$$C_{storage} = \sum_{tier} V_{tier} \times P_{tier}$$

Tiering infrequently accessed data to cheaper classes lowers cost, but retrieval fees, minimum storage durations, and access latency differ by provider, so check current pricing. [Unverified]

#### Optimization Levers

| Lever | Effect |
| --- | --- |
| Columnar formats and compression | Less storage and fewer bytes scanned |
| Partitioning and clustering | Data skipping and pruning |
| File size management (compaction) | Fewer tiny files, faster scans |
| Materialized views and aggregates in gold | Avoid recomputing common joins |
| Caching and result reuse | Avoid repeated heavy queries |
| Right-sized, auto-suspending compute | Pay only when needed |
| Workload isolation | Prevent heavy jobs from starving BI users |
| Incremental processing | Process only changes, not full reloads |
| Lifecycle policies | Tier or delete data according to retention rules |

**Example: lifecycle rule for lake zones (generic JSON, adapt to the provider)**

```json
{
  "rules": [
    {
      "id": "tier-raw-zone",
      "filter": { "prefix": "bronze/app-logs/" },
      "transitions": [
        { "days": 30,  "storageClass": "INFREQUENT_ACCESS" },
        { "days": 180, "storageClass": "ARCHIVE" }
      ],
      "expiration": { "days": 730 }
    },
    {
      "id": "expire-sandbox",
      "filter": { "prefix": "sandbox/" },
      "expiration": { "days": 30 }
    }
  ]
}
```

Property names and storage classes differ between providers. Confirm legal retention requirements before configuring expiration, and note that expiring files managed by a table format should go through the format's own maintenance operations, not raw object deletion, to avoid corrupting table metadata.

### Governance Across the Architecture

| Concern | Practice |
| --- | --- |
| Ownership | Every dataset, zone, and data product has a named owner and steward |
| Catalog and lineage | Register every table and file set. Capture lineage from ingestion to consumption |
| Quality | Rules at ingestion and at each layer boundary. Quarantine failures |
| Access control | Least privilege, role- or attribute-based access, column and row-level security, masking of sensitive fields |
| Classification | Tag sensitive data at ingestion. Use tags to drive policies |
| Retention | Zone-specific retention, with deletion workflows that cover derived copies |
| Privacy deletion | Design for record-level delete (table formats help). Verify deletion propagates to derived layers, backups, and snapshots within legal timeframes |
| Data sharing | Controlled sharing of curated products rather than ad hoc extracts |
| Cost allocation | Tag storage and compute by domain and team for showback |
| Environment separation | Development, test, and production separated with promotion controls |

**Example: role-based access aligned to layers (SQL)**

```sql
-- Engineers can read bronze and silver; analysts read gold only
CREATE ROLE role_data_engineer;
CREATE ROLE role_analyst;
CREATE ROLE role_steward;

GRANT SELECT ON SCHEMA bronze TO role_data_engineer;
GRANT SELECT, INSERT, UPDATE ON SCHEMA silver TO role_data_engineer;

GRANT SELECT ON SCHEMA gold TO role_analyst;

-- Sensitive columns exposed to analysts only through a masked view
CREATE VIEW gold.residents_masked AS
SELECT resident_id,
       SUBSTR(last_name, 1, 1) || '***' AS last_name_masked,
       EXTRACT(YEAR FROM birth_date)    AS birth_year,
       barangay_code
FROM silver.residents;

GRANT SELECT ON gold.residents_masked TO role_analyst;
```

Privilege syntax and masking features vary by platform. Many platforms offer native dynamic masking and row-level policies, which are generally preferable to hand-built views when available.

### Data Quality at Layer Boundaries

Quality improves as data moves through layers. A common pattern is to check at the boundary between each layer and stop or quarantine on critical failures.

**Example: layer-boundary quality gate (Python)**

```python
import pandas as pd

def silver_gate(df: pd.DataFrame) -> dict:
    n = len(df)
    checks = {
        "resident_id_not_null": df["resident_id"].notna().mean(),
        "resident_id_unique":   1 - df["resident_id"].duplicated(keep=False).mean(),
        "birth_date_valid":     df["birth_date"].between("1900-01-01", pd.Timestamp.today()).mean(),
    }
    thresholds = {"resident_id_not_null": 0.995, "resident_id_unique": 0.999, "birth_date_valid": 0.999}
    failed = {k: round(v, 4) for k, v in checks.items() if v < thresholds[k]}
    return {"rows": n, "failed_checks": failed, "pass": not failed}

# result = silver_gate(df)
# if not result["pass"]:
#     raise RuntimeError(f"Quality gate failed: {result['failed_checks']}")
```

Thresholds are examples and must be agreed with data owners. Missing values are treated as failures of the specific check in this simplified sketch.

### Architecture for Analytics, BI, and AI

| Consumer | Architecture needs |
| --- | --- |
| BI and dashboards | Stable, performant gold-layer models, a semantic layer for consistent metrics, workload isolation, caching |
| Ad hoc SQL analysis | Discoverable silver and gold tables with documentation and quality signals |
| Data science and ML | Access to cleansed data at scale, reproducible dataset versions, feature stores or feature tables |
| Streaming and operational analytics | Low-latency ingestion, incremental tables, serving layers |
| AI and generative applications | Governed unstructured data (documents), embeddings stored with lineage to source, access controls inherited from source data |
| External sharing and open data | Curated, de-identified, documented products with clear license and terms |

**ML reproducibility.** Record the table version or snapshot identifier used for training, so a model can be reproduced and audited. Table formats with snapshots make this practical. Duplicate records across train and test splits inflate measured accuracy, so deduplicate before splitting.

**Semantic layer.** A governed layer defines metrics (for example, "average days to decision") once, so every dashboard and notebook computes them identically, reducing the conflicting-number problem.

### Related Architecture Patterns

| Pattern | Description | Relationship |
| --- | --- | --- |
| Data mesh | Domain-owned data products with federated computational governance and a self-serve platform | An organizational pattern that can sit on a warehouse, lake, or lakehouse |
| Data fabric | Metadata-driven integration and automation across distributed sources | Relies on strong catalog and lineage metadata |
| Data virtualization / federation | Query across sources without copying | Reduces copies but depends on source performance and availability |
| Lambda architecture | Parallel batch and speed layers merged at query time | Largely superseded by unified streaming and table formats in many designs, but still encountered |
| Kappa architecture | Streaming-only processing with replay from a log | Simplifies code paths, depends on a durable event log |
| Operational data store (ODS) | Integrated, near-current operational data for tactical reporting | Often sits between sources and the warehouse |
| Reverse ETL | Syncing curated data back into operational applications | Closes the loop from analytics to action |

Data mesh is commonly described around four principles: domain-oriented ownership, data as a product, self-serve data platform, and federated computational governance. Whether it suits an organization depends on size, maturity, and culture. [Inference]

### Reference Architecture

```mermaid
flowchart TB
    subgraph Sources["Sources"]
        A1["Operational databases"]
        A2["SaaS applications"]
        A3["Files and documents"]
        A4["Sensors and event streams"]
    end
    subgraph Ingest["Ingestion"]
        B1["Batch and CDC connectors"]
        B2["Streaming ingestion"]
    end
    subgraph Platform["Lakehouse platform on object storage"]
        C1["Bronze: raw"]
        C2["Silver: cleaned and conformed"]
        C3["Gold: curated products"]
    end
    subgraph Serve["Serving"]
        D1["SQL and BI"]
        D2["Semantic layer"]
        D3["ML and feature tables"]
        D4["APIs and data sharing"]
    end
    subgraph Cross["Cross-cutting capabilities"]
        E1["Catalog, glossary, lineage"]
        E2["Access control and masking"]
        E3["Quality monitoring"]
        E4["Orchestration and observability"]
        E5["Cost allocation and FinOps"]
    end
    A1 --> B1
    A2 --> B1
    A3 --> B1
    A4 --> B2
    B1 --> C1
    B2 --> C1
    C1 --> C2 --> C3
    C3 --> D1
    C3 --> D2
    C3 --> D3
    C3 --> D4
    D2 --> D1
    E1 -.-> Platform
    E2 -.-> Platform
    E3 -.-> Platform
    E4 -.-> Ingest
    E4 -.-> Platform
    E5 -.-> Platform
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img">
<title>Warehouse, Lake, and Lakehouse Concept Comparison (svg_diagram)</title>
<rect width="800" height="330" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Warehouse, Lake, and Lakehouse Concept Comparison (svg_diagram)</text>
<rect x="20" y="46" width="240" height="250" rx="10" fill="#e8f1fb" stroke="#2f6fb5" stroke-width="2" />
<text x="140" y="72" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1d4a7a">Warehouse</text>
<rect x="40" y="86" width="200" height="40" rx="6" fill="#ffffff" stroke="#2f6fb5" />
<text x="140" y="111" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Structured, curated tables</text>
<rect x="40" y="136" width="200" height="40" rx="6" fill="#ffffff" stroke="#2f6fb5" />
<text x="140" y="161" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Schema-on-write, ACID</text>
<rect x="40" y="186" width="200" height="40" rx="6" fill="#ffffff" stroke="#2f6fb5" />
<text x="140" y="211" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Strong BI and governance</text>
<text x="140" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Watch: rigidity, cost growth</text>
<rect x="280" y="46" width="240" height="250" rx="10" fill="#fff4e0" stroke="#c77c0e" stroke-width="2" />
<text x="400" y="72" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#7a4a06">Lake</text>
<rect x="300" y="86" width="200" height="40" rx="6" fill="#ffffff" stroke="#c77c0e" />
<text x="400" y="111" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">All data types, raw files</text>
<rect x="300" y="136" width="200" height="40" rx="6" fill="#ffffff" stroke="#c77c0e" />
<text x="400" y="161" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Schema-on-read, low cost</text>
<rect x="300" y="186" width="200" height="40" rx="6" fill="#ffffff" stroke="#c77c0e" />
<text x="400" y="211" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Flexible for data science</text>
<text x="400" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Watch: swamp, weak governance</text>
<rect x="540" y="46" width="240" height="250" rx="10" fill="#eaf7ec" stroke="#2e8b45" stroke-width="2" />
<text x="660" y="72" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1e5e2f">Lakehouse</text>
<rect x="560" y="86" width="200" height="40" rx="6" fill="#ffffff" stroke="#2e8b45" />
<text x="660" y="111" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Open files plus table format</text>
<rect x="560" y="136" width="200" height="40" rx="6" fill="#ffffff" stroke="#2e8b45" />
<text x="660" y="161" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">ACID, time travel, evolution</text>
<rect x="560" y="186" width="200" height="40" rx="6" fill="#ffffff" stroke="#2e8b45" />
<text x="660" y="211" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">BI and ML on one copy</text>
<text x="660" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Watch: maintenance, complexity</text>
<text x="400" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Most organizations run a hybrid of these patterns</text>
</svg>

### Migration and Evolution Paths

| Starting point | Typical path | Key considerations |
| --- | --- | --- |
| Legacy on-premises warehouse | Offload cold data and new workloads to a lake or lakehouse, migrate marts incrementally | Preserve semantic consistency, dual-run period, retire legacy jobs to avoid paying twice |
| Unmanaged data lake | Introduce table format and catalog for the most-used datasets, add ownership and quality gates, retire unused data | Prioritize by usage, do not migrate everything |
| Cloud warehouse with growing ML needs | Add lake storage and open formats for ML data, or use warehouse-supported external tables | Avoid unnecessary duplicate copies |
| Spreadsheet and extract culture | Establish a first curated gold layer for the highest-value reports | Win trust with a few reliable data products before broad rollout |

**Migration principles**

- Migrate by **business value and usage**, using catalog usage metadata to skip unused assets.
- Run old and new in parallel with **reconciliation checks** until results match, then decommission the old path.
- Keep open formats and documented interfaces to preserve optionality.
- Budget for **dual-running cost** and plan the retirement date up front.

**Example: reconciliation between legacy and new platform (SQL)**

```sql
SELECT
    l.report_month,
    l.total_applications AS legacy_total,
    n.total_applications AS new_total,
    n.total_applications - l.total_applications AS diff
FROM legacy.monthly_permits l
JOIN gold.monthly_permits n ON n.report_month = l.report_month
WHERE n.total_applications <> l.total_applications
ORDER BY l.report_month;
```

An empty result means the two platforms agree for the compared measure. Differences should be traced with lineage and resolved before cutover.

### Metrics and KPIs

| Category | Metric | What it indicates |
| --- | --- | --- |
| Adoption | Active users and queries by layer | Whether the platform is used |
| Reuse | Number of downstream consumers per gold data product | Value of curated products |
| Reliability | Pipeline success rate, freshness SLO attainment | Operational health |
| Performance | Median and p95 query latency for BI workloads | User experience |
| Quality | Rule pass rate at layer boundaries | Trust |
| Cost | Cost per query, per TB scanned, per data product | Efficiency |
| Duplication | Number of redundant copies of the same dataset | Architectural discipline |
| Waste | Share of storage with no reads in a defined period | Cleanup opportunity |
| Governance | Percentage of tables with owner, classification, and lineage | Control |
| Time to deliver | Lead time to onboard a new source or publish a new data product | Agility |
| Sustainability | Compute-hours and storage growth versus value-bearing data growth | Environmental and cost efficiency |

$$\text{Cold data share} = \frac{\text{Storage with no access in the last } N \text{ days}}{\text{Total storage}} \times 100\%$$



$$\text{Cost per data product consumer} = \frac{\text{Monthly platform cost allocated to the product}}{\text{Active consumers of the product}}$$

**Example: finding cold tables from query logs (SQL)**

```sql
SELECT t.table_name,
       t.size_gb,
       MAX(q.query_time) AS last_accessed
FROM catalog.table_inventory t
LEFT JOIN catalog.query_access_log q ON q.table_name = t.table_name
GROUP BY t.table_name, t.size_gb
HAVING MAX(q.query_time) IS NULL
    OR MAX(q.query_time) < CURRENT_TIMESTAMP - INTERVAL '365 days'
ORDER BY t.size_gb DESC;
```

The tables `catalog.table_inventory` and `catalog.query_access_log` are hypothetical. Real platforms expose access history through their own system views, and retention of those logs is often limited.

### Roles and Responsibilities

| Role | Contribution to data architecture |
| --- | --- |
| Enterprise / data architect | Defines reference architecture, standards, and patterns |
| Data engineer | Builds and operates pipelines, tables, and maintenance jobs |
| Analytics engineer | Models gold-layer data and semantic definitions |
| Platform / DevOps engineer | Operates infrastructure, security, and environments |
| Data owner | Accountable for domain data, classification, and access decisions |
| Data steward | Maintains definitions, quality rules, and issue resolution |
| FinOps / cost owner | Tracks cost allocation, budgets, and optimization |
| Security and privacy officers | Define controls, review exposure and retention |
| Data consumers | Use data per policy and give feedback on products |

### Maturity Progression

Frameworks define maturity stages differently. The staged view below is a generic synthesis and not any single published model.

| Stage | Characteristics | Typical focus |
| --- | --- | --- |
| Ad hoc | Spreadsheets and direct database access, many extracts | Identify critical reports and sources |
| Reactive | A first warehouse or lake pilot, inconsistent models, manual pipelines | Establish ownership, a basic layered structure, and a catalog |
| Defined | Layered architecture, orchestrated pipelines, documented models, governed access | Standardize patterns, quality gates, and cost tagging |
| Managed | Open table formats, semantic layer, automated quality and lineage, workload isolation, FinOps in place | Optimize performance and cost; shift governance into platform automation |
| Optimized | Domain-owned data products on a self-serve platform, policy as code, AI-ready governed data, continuous improvement | Innovation, ecosystem sharing, sustainability optimization |

Assess maturity per capability (ingestion, modeling, governance, performance, cost) rather than as a single score, because capabilities advance unevenly.

### Sustainability Considerations

- **Minimize copies.** Each additional copy increases storage, backup, replication, and governance burden. Prefer one governed copy with multiple engines over parallel copies per tool.
- **Process incrementally.** Incremental loads and CDC avoid recomputing unchanged data and reduce energy and cost.
- **Prune and compress.** Columnar formats, partitioning, and data skipping reduce bytes scanned and compute time.
- **Right-size and auto-suspend compute.** Idle always-on clusters are a common source of waste. Match capacity to demand and shut down what is not in use.
- **Match freshness to need.** Streaming and frequent refresh cost more energy and money. Use the slowest cadence that still serves the decision.
- **Tier and expire.** Apply lifecycle policies by zone, retire unused and unowned datasets, and use catalog usage metadata to find candidates.
- **Schedule flexible workloads thoughtfully.** Where latency and data residency permit, scheduling batch jobs in regions or at times with lower grid carbon intensity may reduce emissions. The benefit depends on provider data and grid conditions. [Inference]
- **Measure.** Include compute-hours, storage growth, and cost per data product in governance reporting so environmental and financial cost are visible.
- **Resilient operations.** Documented patterns, automation, and trained staff prevent architectures that depend on a few individuals.

### Common Anti-Patterns

| Anti-pattern | Why it fails | Remedy |
| --- | --- | --- |
| Choosing a platform before defining workloads and governance | Technology cannot supply ownership or requirements | Start with use cases, data types, and governance needs |
| Data lake with no catalog or owners | Becomes a swamp | Require metadata, owner, and classification at ingestion |
| Treating the lake as a dumping ground | Cost and risk grow without value | Ingest with purpose, and apply retention rules |
| Copying data into every tool | Divergent versions, cost, governance gaps | Share one governed copy through open formats and multiple engines |
| No layering | Consumers cannot tell raw from trusted data | Adopt zones or medallion layers with defined quality levels |
| Gold layer built per dashboard | Duplicated, inconsistent logic | Build reusable data products and a semantic layer |
| Ignoring table maintenance | Small files and metadata bloat degrade performance | Schedule compaction, snapshot expiry, and cleanup |
| Over-partitioning | Millions of tiny files, slow queries | Partition on commonly filtered, moderate-cardinality keys |
| Real-time everywhere | High cost and complexity for little benefit | Match refresh frequency to decision needs |
| Lift-and-shift of a legacy warehouse | Carries inefficiency into a new platform | Rationalize and retire unused assets while migrating |
| Big-bang migration | High risk and long time to value | Migrate incrementally by value with reconciliation |
| Assuming open format means no lock-in | Catalog, governance, and engine dependencies can still lock in | Evaluate catalog and engine portability explicitly |
| No cost allocation | Nobody owns spend | Tag by domain and team, and report showback |
| Deleting raw files directly under a table format | Corrupts table metadata | Use the format's maintenance operations |
| Privacy deletion only in the primary table | Copies, snapshots, and derived layers retain personal data | Design deletion to propagate and verify across layers |

### Implementation Roadmap

1. **Clarify outcomes and workloads.** Identify priority decisions, reports, and ML use cases, with required freshness and concurrency.
2. **Inventory data and constraints.** Document sources, data types, volumes, sensitivity, regulatory and residency requirements, and existing skills.
3. **Establish ownership and governance.** Name owners and stewards, define classification, retention, and access principles.
4. **Select the architecture pattern.** Score warehouse, lake, lakehouse, and hybrid options against agreed weighted criteria, and plan for evolution.
5. **Define layers and standards.** Specify zone or medallion layers, naming, file formats, table format, partitioning guidelines, and quality gates.
6. **Select the platform and catalog.** Evaluate against requirements, openness, security, cost model, and operational capacity.
7. **Build the foundations.** Environments, identity and access, networking, object storage, catalog, orchestration, monitoring, and cost tagging.
8. **Ingest priority sources.** Use batch or CDC, land in bronze with ingestion metadata, and register assets in the catalog.
9. **Build silver and gold for the first use cases.** Apply quality rules, join to reference and master data, define a semantic layer, and certify first data products.
10. **Deliver and measure.** Publish products, gather consumer feedback, track KPIs including cost and adoption.
11. **Operationalize.** Schedule table maintenance, lifecycle rules, backup and recovery tests, and incident procedures.
12. **Migrate and retire.** Move legacy workloads incrementally, reconcile, and decommission to stop dual-running costs.
13. **Scale and automate.** Add domains, policy as code, and automated lineage and quality, and review the architecture regularly.

### Worked Example: Municipal Lakehouse with a Serving Layer

**Scenario:** A local government has a civil registry, permits, social services, and tax systems, plus a legacy on-premises reporting database. Monthly reports take days to reconcile. The government wants dashboards for permit turnaround, an analytics team exploring eligibility targeting for assistance, and archival of scanned permit documents. Platform staff is small, and the budget is constrained.

**Step 1: Clarify workloads.**

| Workload | Data | Freshness | Users |
| --- | --- | --- | --- |
| Permit turnaround dashboards | Structured permits and workflow data | Daily | Department heads, analysts |
| Eligibility analytics and ML | Registry, benefits, geography, some documents | Weekly retraining | Data scientists |
| Document archive and search | Scanned PDFs and images | On demand | Records staff, auditors |
| Regulatory reports | Structured, audited | Monthly | Finance and compliance |

**Step 2: Choose the pattern.** Using weighted scoring, leadership selects a **lakehouse on object storage** with a managed SQL engine for BI, and keeps unstructured documents in a governed lake zone linked from curated tables. A pure warehouse scored well on BI but poorly on unstructured data and ML. A plain lake scored poorly on governance.

**Step 3: Define layers and standards.**

| Layer | Content | Standards |
| --- | --- | --- |
| Bronze | Raw CDC feeds and file drops | Append-only, ingestion timestamp and source recorded, restricted access |
| Silver | Conformed residents, permits, parcels | Quality gates, master and reference data joins, SCD Type 2 for resident address |
| Gold | `permit_turnaround`, `population_summary`, `eligibility_features` | Dimensional models, semantic layer metrics, owner and certification |

Parquet files with an open table format are used for all structured tables. Partitioning uses submission month for permits. Raw documents sit in object storage with metadata records in a table.

**Step 4: Ingestion.** Log-based CDC feeds the registry and permits databases. Nightly batch loads the tax system, whose database does not expose change logs. Streaming is deliberately not used because every consumer works on daily or slower cycles.

**Step 5: Governance.** The council approves classification (restricted for resident data), access roles by layer, retention rules per zone, and masking of birth dates and names in analyst-facing views. All tables are registered in the catalog with owners, and lineage is captured from the orchestrator.

**Step 6: Build and measure.** The first gold products go live. A parallel run reconciles new totals against the legacy database each month.

**Output** (illustrative reconciliation after the second month)

| Measure | Legacy | New gold | Difference |
| --- | --- | --- | --- |
| Applications submitted | 18,422 | 18,422 | 0 |
| Approved | 11,904 | 11,904 | 0 |
| Average days to decision | 14.7 | 14.7 | 0.0 |
| Residents counted (regulatory report) | 312,080 | 308,415 | -3,665 |

The last difference is traced through lineage to duplicate resident records that the legacy report double counted. The duplicates were resolved in the silver layer using master data matching, and the owner approved the corrected figure. The discrepancy is documented so that future comparisons are explained.

**Step 7: Operate and optimize.** Weekly compaction runs on the busiest silver tables only. Compute auto-suspends outside working hours. Snapshot expiry is configured, and lifecycle rules tier raw bronze data after 90 days. Usage metadata identifies 410 unused legacy tables, which are archived or deleted under retention rules.

**Step 8: Measure outcomes.**

**Output** (illustrative KPI movement after two quarters)

| Metric | Baseline | After 2 quarters |
| --- | --- | --- |
| Monthly report preparation (staff hours) | 120 | 30 |
| Median dashboard query time | 48 s | 4 s |
| Unplanned report breakages per year | 3 | 0 |
| Redundant copies of resident data | 6 | 2 |
| Share of storage with no reads in 12 months | 38% | 11% |
| Tables with owner, classification, and lineage | 6% | 78% |
| Idle compute hours per month (estimated) | 410 | 90 |

These figures are hypothetical and illustrate the shape of improvement. Actual results depend on source systems, engine performance, steward capacity, pricing model, and adoption. The outcome holds because workloads and governance were defined before choosing technology, layers gave consumers clear quality expectations, incremental ingestion matched actual freshness needs, migration was reconciled and retired the legacy path, and cost and usage were measured from the start.

**Conclusion**

Data architecture is the set of structural decisions that determine whether a data estate is trustworthy, flexible, affordable, and sustainable. The essentials are:

- Treat warehouse, lake, and lakehouse as patterns with different trade-offs, and choose by workloads, data types, governance needs, skills, and budget rather than by trend.
- Warehouses excel at governed, structured BI. Lakes excel at flexible, low-cost storage of diverse raw data but need governance to avoid becoming swamps. Lakehouses add transactions, schema management, and time travel to open lake storage, at the price of greater operational complexity.
- Organize data in layers (raw, cleaned, curated) so consumers know the quality they are reading, and place quality gates at layer boundaries.
- Use open file and table formats, but evaluate catalog and engine portability explicitly, because openness at the file level does not guarantee freedom from lock-in.
- Engineer for efficiency: columnar formats, partitioning, incremental processing, right-sized and auto-suspending compute, and match refresh frequency to real decision needs.
- Govern every layer with ownership, catalog, lineage, classification, access control, retention, and privacy deletion that propagates to copies and derived data.
- Run table maintenance, measure cost and usage, and retire unused data to control both spend and environmental footprint.
- Migrate incrementally by value, reconcile old and new results, and decommission the legacy path.

Organizations that design their data architecture deliberately gain reliable analytics, faster delivery of data products, safer AI, lower cost, and a lighter, more sustainable data estate.

**Related Topics**

- Dimensional modeling, star schemas, and slowly changing dimensions
- Data vault modeling
- Apache Iceberg, Delta Lake, and Apache Hudi table formats
- Medallion architecture design patterns
- Columnar file formats (Parquet, ORC) and partitioning strategies
- ELT, analytics engineering, and transformation frameworks
- Change data capture and streaming ingestion
- Semantic layers and metrics stores
- Data mesh and domain-oriented data products
- Data fabric and data virtualization
- Lakehouse table maintenance: compaction, clustering, and snapshot management
- Warehouse and lakehouse performance tuning and workload management
- Data platform security: access control, masking, and encryption
- Data platform FinOps and cost allocation
- Architecture for AI: feature stores, vector storage, and training data lineage
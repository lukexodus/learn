## Data Lakes, Warehouses, and Lakehouses


### Overview

Industrial data management must serve two audiences with conflicting needs. Operations and engineering teams need cheap, flexible storage for raw, high-volume, heterogeneous machine data. Business and analytics teams need governed, consistent, fast-to-query tables. Three architectural paradigms address this tension:

| Paradigm | Core Idea | Origin |
| --- | --- | --- |
| **Data warehouse** | Curated, structured, schema-enforced analytical store optimized for SQL | 1980s-90s (Inmon, Kimball) |
| **Data lake** | Low-cost object storage holding raw data in native formats, with schema applied at read time | 2010s (Hadoop, then cloud object stores) |
| **Data lakehouse** | Lake storage plus a transactional metadata layer (open table formats) that provides warehouse-like guarantees | Late 2010s to present (Delta Lake, Apache Iceberg, Apache Hudi) |

This topic covers the definitions, internal mechanics, trade-offs, and reference architectures for each paradigm, with emphasis on Cyber-Physical Systems (CPS) and Industry 4.0 workloads such as sensor telemetry, PLC/SCADA event streams, MES/ERP records, quality inspection images, and digital twin state.

### Data Characteristics in Industry 4.0

CPS data differs from typical enterprise data, and these differences drive architectural choices.

| Characteristic | Industrial Manifestation | Architectural Implication |
| --- | --- | --- |
| **Volume** | kHz-rate vibration, current, and acoustic signals | Cheap, scalable storage; columnar compression |
| **Velocity** | Continuous streams from edge gateways | Streaming ingestion, micro-batching |
| **Variety** | Time series, logs, images, CAD/PLM files, relational ERP/MES data | Support for structured, semi-structured, and unstructured data |
| **Veracity** | Sensor drift, dropouts, clock skew, duplicate messages | Validation layers, deduplication, quality rules |
| **Temporality** | Late-arriving and out-of-order events | Event-time semantics, upserts, time travel |
| **Longevity** | Equipment lifecycles of 10-30 years; regulatory retention | Open formats, tiered storage, schema evolution |
| **OT/IT convergence** | Data originates in OT networks (ISA-95 Levels 0-2) and is consumed at IT levels (3-4) | Secure edge-to-cloud pipelines, protocol translation |

A first-order sizing estimate for raw telemetry is:

$$V_{day} = N_s \cdot f_s \cdot b \cdot 86400$$

where $N_s$ is the number of sensor channels, $f_s$ the sampling rate in Hz, $b$ the bytes per sample, and 86400 the seconds per day.

**Example:** 2,000 channels sampled at 1,000 Hz with 8 bytes per sample gives $2000 \times 1000 \times 8 = 16\,\text{MB/s}$, or about $1.38\,\text{TB/day}$ uncompressed. Columnar compression typically reduces this, but the ratio depends heavily on signal characteristics, so [Unverified] any specific ratio should be benchmarked on real data.

### Data Warehouses

#### Definition

A **data warehouse** is a centralized repository of integrated, subject-oriented, time-variant, non-volatile data designed for analytical queries (OLAP) rather than transactions (OLTP). Data is cleaned and modeled before it is loaded.

#### Key Characteristics

- **Schema-on-write:** Structure is defined and enforced at load time. Non-conforming data is rejected or transformed.
- **ETL/ELT:** Extract, Transform, Load (or Extract, Load, Transform, where transformation occurs inside the warehouse engine).
- **Columnar storage and MPP:** Massively Parallel Processing engines distribute queries across nodes and scan only the needed columns.
- **ACID transactions and strong consistency:** Reliable for financial and compliance reporting.
- **Dimensional modeling:** Fact tables (measurable events) surrounded by dimension tables (descriptive context).

#### Dimensional Model for Manufacturing

A **star schema** places a central fact table, such as machine downtime events or production counts, at the center, joined to dimensions such as asset, product, shift, and time.

```sql
-- Dimension: equipment hierarchy (ISA-95 style)
CREATE TABLE dim_asset (
    asset_key      BIGINT PRIMARY KEY,
    asset_id       VARCHAR(64) NOT NULL,
    asset_name     VARCHAR(128),
    line_id        VARCHAR(32),
    area_id        VARCHAR(32),
    site_id        VARCHAR(32),
    manufacturer   VARCHAR(64),
    commissioned   DATE,
    valid_from     TIMESTAMP,       -- SCD Type 2 tracking
    valid_to       TIMESTAMP,
    is_current     BOOLEAN
);

-- Dimension: time
CREATE TABLE dim_time (
    time_key   INT PRIMARY KEY,     -- e.g., 2026100614 for hour grain
    ts_hour    TIMESTAMP,
    day_of_week SMALLINT,
    shift_id   VARCHAR(8)
);

-- Fact: hourly production and quality
CREATE TABLE fact_production_hourly (
    asset_key        BIGINT REFERENCES dim_asset(asset_key),
    time_key         INT    REFERENCES dim_time(time_key),
    product_key      BIGINT,
    units_produced   INT,
    units_rejected   INT,
    downtime_seconds INT,
    avg_cycle_time_s DECIMAL(10,3)
);

-- Typical analytical query: scrap rate by line and shift
SELECT a.line_id,
       t.shift_id,
       SUM(f.units_rejected) * 1.0 / NULLIF(SUM(f.units_produced), 0) AS scrap_rate
FROM   fact_production_hourly f
JOIN   dim_asset a ON f.asset_key = a.asset_key AND a.is_current
JOIN   dim_time  t ON f.time_key  = t.time_key
GROUP  BY a.line_id, t.shift_id
ORDER  BY scrap_rate DESC;
```

**Slowly Changing Dimension (SCD) Type 2** preserves history when an asset attribute changes (for example, a machine moves to another line), so historical facts remain attributed to the correct context.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Predictable, fast SQL performance | High cost per TB for large raw volumes |
| Strong governance and consistency | Rigid schema; slow to onboard new data types |
| Mature BI tool integration | Poor fit for images, waveforms, and unstructured data |
| Well-understood modeling methodology | Often proprietary storage formats (vendor lock-in) |
|  | Limited native support for ML workloads on raw data |

### Data Lakes

#### Definition

A **data lake** is a storage repository, typically built on object storage (for example S3-compatible, Azure Blob/ADLS, or Google Cloud Storage) or distributed file systems like HDFS, that holds data in its native format until it is needed.

#### Key Characteristics

- **Schema-on-read:** Structure is interpreted when the data is queried, not when it is stored.
- **Decoupled storage and compute:** Storage scales independently from processing engines (Spark, Trino, Presto, Flink, Dask).
- **Open file formats:** Parquet, ORC (columnar); Avro (row-oriented, good for streaming); JSON/CSV (interchange); binary formats for images, video, and CAD.
- **Low cost:** Object storage is substantially cheaper per TB than warehouse-managed storage.
- **Multi-workload:** Supports SQL, streaming, machine learning, and data science on the same data.

#### Common File Formats

| Format | Layout | Typical Use in CPS |
| --- | --- | --- |
| **Parquet** | Columnar, compressed, with min/max statistics per row group | Analytical tables, sensor history |
| **ORC** | Columnar, with indexes | Hive-centric ecosystems |
| **Avro** | Row-based with embedded schema | Kafka messages, schema evolution in transit |
| **JSON / JSON Lines** | Text, semi-structured | OPC UA / MQTT payload landing zone |
| **CSV** | Text, flat | Legacy historian exports |
| **Binary (PNG, TIFF, WAV)** | Opaque objects | Vision inspection, acoustic monitoring |

#### Partitioning

**Partitioning** organizes files into directory hierarchies keyed by column values so that query engines can skip irrelevant data (partition pruning).



```
s3://plant-lake/silver/telemetry/
    site=ph-north/
        year=2026/month=10/day=06/
            part-0000.snappy.parquet
            part-0001.snappy.parquet
```

Guidelines for partition design:

1. Partition on columns that are commonly used in filters, usually event date and sometimes site.
2. Avoid high-cardinality partition keys such as `sensor_id`. They create millions of tiny files.
3. Target file sizes in the range of roughly 128 MB to 1 GB [Inference: optimal size varies by engine and workload].

The **small-file problem** arises when streaming ingestion writes many tiny files. The approximate file count per partition per day is:

$$N_{files} = \frac{T_{day}}{T_{flush}} \cdot P$$

where $T_{day}$ is 86400 s, $T_{flush}$ is the write-trigger interval, and $P$ is the number of parallel writers. With a 10-second flush and 8 writers, that is 69,120 files per day for a single table, which degrades listing and query performance and motivates compaction.

#### Example: Reading Raw Telemetry with Schema-on-Read

```python
from pyspark.sql import SparkSession
from pyspark.sql.types import StructType, StructField, StringType, DoubleType, TimestampType

spark = SparkSession.builder.appName("lake-read").getOrCreate()

schema = StructType([
    StructField("asset_id", StringType(), False),
    StructField("tag", StringType(), False),
    StructField("value", DoubleType(), True),
    StructField("event_ts", TimestampType(), False),
])

# Schema is applied only at read time
raw = (spark.read
       .schema(schema)
       .json("s3a://plant-lake/bronze/opcua_raw/2026/10/06/"))

raw.groupBy("asset_id", "tag").count().show()
```

#### The Data Swamp Risk

Without governance, a lake degrades into a **data swamp**: undocumented, duplicate, untrusted data that no one can find or use. Causes include no catalog, no ownership, inconsistent naming, no quality checks, and no retention policy. Plain lakes also lack transactional guarantees, so concurrent writers can leave readers with partial or inconsistent results, and updates or deletes require rewriting entire partitions manually.

### Data Lakehouses

#### Definition

A **data lakehouse** combines low-cost, open-format lake storage with a **transactional metadata layer** that adds warehouse capabilities: ACID transactions, schema enforcement and evolution, versioning, and efficient indexing. The same copy of the data can serve BI, streaming, and ML workloads.

#### Enabling Technology: Open Table Formats

An **open table format** is a specification, plus libraries, that tracks which data files belong to a table at a given point in time, usually by maintaining a metadata or transaction log alongside Parquet data files.

| Feature | Delta Lake | Apache Iceberg | Apache Hudi |
| --- | --- | --- | --- |
| Metadata mechanism | Ordered JSON transaction log plus Parquet checkpoints | Hierarchical metadata: table metadata file, manifest lists, manifests | Timeline of commits (instants) plus indexes |
| ACID transactions | Yes (optimistic concurrency) | Yes (optimistic concurrency, atomic catalog swap) | Yes |
| Time travel | By version or timestamp | By snapshot ID or timestamp | By commit instant |
| Schema evolution | Add, rename, and drop columns, with mode-dependent behavior | Full evolution tracked by column IDs, including safe renames | Supported |
| Partition evolution | Limited, with liquid clustering as an alternative in newer versions | Native (hidden partitioning, evolvable layout) | Supported with constraints |
| Upsert/delete | `MERGE`, `UPDATE`, `DELETE` | `MERGE`, `UPDATE`, `DELETE`, row-level deletes | Strong record-level upserts (Copy-on-Write / Merge-on-Read) |
| Streaming integration | Strong with Spark Structured Streaming | Flink, Spark, and others | Strong incremental-pull model |
| Engine breadth | Spark-centric, with growing connectors | Broad: Spark, Flink, Trino, Snowflake, and more | Spark, Flink, Presto/Trino |

Feature sets evolve quickly, and exact capabilities **vary by version and engine**, so verify against current documentation before committing to a design.

#### How a Transaction Log Works

Each commit atomically records which files were added and removed. Readers reconstruct table state by replaying the log up to a chosen version, which provides snapshot isolation and time travel.

```mermaid
sequenceDiagram
    participant W as Writer (Spark/Flink)
    participant S as Object Storage
    participant L as Transaction Log / Metadata
    participant R as Reader (SQL Engine)

    W->>S: 1. Write new Parquet data files
    W->>L: 2. Attempt atomic commit (add files, remove files)
    L-->>W: 3. Commit succeeds (or conflict, so retry)
    R->>L: 4. Read latest snapshot version
    L-->>R: 5. List of valid data files
    R->>S: 6. Scan only those files
```

#### Example: Delta Lake with Upserts and Time Travel

```python
from delta.tables import DeltaTable
from pyspark.sql import functions as F

path = "s3a://plant-lake/silver/telemetry_delta"

# Initial write
(spark.read.parquet("s3a://plant-lake/bronze/telemetry_batch/")
      .withColumn("event_date", F.to_date("event_ts"))
      .write.format("delta")
      .partitionBy("event_date")
      .mode("overwrite")
      .save(path))

# Idempotent upsert: late or duplicate sensor messages
updates = spark.read.parquet("s3a://plant-lake/bronze/telemetry_late/") \
                    .withColumn("event_date", F.to_date("event_ts"))

target = DeltaTable.forPath(spark, path)
(target.alias("t")
       .merge(updates.alias("u"),
              "t.asset_id = u.asset_id AND t.tag = u.tag AND t.event_ts = u.event_ts")
       .whenMatchedUpdateAll()
       .whenNotMatchedInsertAll()
       .execute())

# Time travel: reproduce the dataset used to train a model last week
old = spark.read.format("delta").option("versionAsOf", 42).load(path)

# Inspect history (audit trail)
target.history().select("version", "timestamp", "operation").show()
```

#### Example: Apache Iceberg with SQL

```sql
CREATE TABLE lake.silver.telemetry (
    asset_id  STRING,
    tag       STRING,
    value     DOUBLE,
    event_ts  TIMESTAMP,
    quality   TINYINT
)
USING iceberg
PARTITIONED BY (days(event_ts), bucket(16, asset_id));  -- hidden partitioning

-- Time travel by snapshot or timestamp
SELECT * FROM lake.silver.telemetry TIMESTAMP AS OF '2026-10-01 00:00:00';

-- Partition evolution without rewriting history
ALTER TABLE lake.silver.telemetry
  REPLACE PARTITION FIELD days(event_ts) WITH hours(event_ts);
```

SQL syntax for time travel and partition operations **varies by engine and version**.

#### Lakehouse Benefits and Costs

| Benefits | Costs / Considerations |
| --- | --- |
| One copy of data for BI, ML, and streaming | Operational complexity (compaction, snapshot expiry, catalog management) |
| Open formats reduce lock-in | Format and catalog interoperability is still maturing |
| ACID and time travel enable reproducibility and audit | Query performance on small, highly concurrent BI workloads may trail a tuned warehouse [Inference: depends on engine and workload] |
| Schema evolution suits changing sensor configurations | Requires skills across storage, engines, and governance |
| Cost-efficient scaling | Metadata growth must be managed |

### Side-by-Side Comparison

| Dimension | Warehouse | Lake | Lakehouse |
| --- | --- | --- | --- |
| Data types | Structured | All (structured, semi-structured, unstructured) | All, with table semantics for structured data |
| Schema | On write (strict) | On read (flexible) | Enforced and evolvable on write, flexible at the raw layer |
| Storage | Proprietary or managed columnar | Object store / HDFS, open files | Object store, open files plus metadata layer |
| ACID | Yes | No (file-level only) | Yes |
| Cost per TB | Higher | Lowest | Low |
| BI performance | Excellent | Variable | Good to excellent, depending on engine and tuning |
| ML / data science | Limited | Strong | Strong |
| Governance | Mature | Needs added tooling | Improved via catalog and table-level controls |
| Streaming support | Limited or via connectors | Via custom pipelines | Native table-level streaming read/write |
| Typical user | Analysts, finance, compliance | Data engineers, data scientists | All of the above |

### Reference Architecture for an Industrial Lakehouse

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Industrial Lakehouse Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold">Industrial Lakehouse Reference Architecture (svg_diagram)</text>


<text x="85" y="52" text-anchor="middle" font-weight="bold">Sources (OT / IT)</text>

<rect x="20" y="64" width="130" height="50" rx="6" fill="`#e8f1fb`" stroke="`#2b6cb0`" />

<text x="85" y="86" text-anchor="middle">PLC / SCADA</text>

<text x="85" y="102" text-anchor="middle">OPC UA, Modbus</text>

<rect x="20" y="130" width="130" height="50" rx="6" fill="`#e8f1fb`" stroke="`#2b6cb0`" />

<text x="85" y="152" text-anchor="middle">IIoT Sensors</text>

<text x="85" y="168" text-anchor="middle">MQTT</text>

<rect x="20" y="196" width="130" height="50" rx="6" fill="`#e8f1fb`" stroke="`#2b6cb0`" />

<text x="85" y="218" text-anchor="middle">MES / ERP / QMS</text>

<text x="85" y="234" text-anchor="middle">Relational, CDC</text>

<rect x="20" y="262" width="130" height="50" rx="6" fill="`#e8f1fb`" stroke="`#2b6cb0`" />

<text x="85" y="284" text-anchor="middle">Vision / Files</text>

<text x="85" y="300" text-anchor="middle">Images, CAD, logs</text>



<text x="235" y="52" text-anchor="middle" font-weight="bold">Ingestion</text>

<rect x="180" y="64" width="110" height="248" rx="6" fill="`#fff4e0`" stroke="`#c77700`" />

<text x="235" y="150" text-anchor="middle">Edge Gateway</text>

<text x="235" y="168" text-anchor="middle">+ Broker</text>

<text x="235" y="190" text-anchor="middle">(Kafka / MQTT)</text>

<text x="235" y="212" text-anchor="middle">Stream Processor</text>



<text x="470" y="52" text-anchor="middle" font-weight="bold">Lakehouse (Object Storage + Table Format)</text>

<rect x="320" y="64" width="300" height="248" rx="8" fill="`#f4f4f4`" stroke="#555" />

<rect x="335" y="80" width="270" height="52" rx="6" fill="`#f3d9c4`" stroke="`#8a4b1f`" />

<text x="470" y="102" text-anchor="middle" font-weight="bold">Bronze</text>

<text x="470" y="120" text-anchor="middle">Raw, immutable, as received</text>

<rect x="335" y="144" width="270" height="52" rx="6" fill="`#dfe3e8`" stroke="`#4a5568`" />

<text x="470" y="166" text-anchor="middle" font-weight="bold">Silver</text>

<text x="470" y="184" text-anchor="middle">Cleaned, deduplicated, conformed</text>

<rect x="335" y="208" width="270" height="52" rx="6" fill="`#fdf3c4`" stroke="`#a08400`" />

<text x="470" y="230" text-anchor="middle" font-weight="bold">Gold</text>

<text x="470" y="248" text-anchor="middle">KPIs, features, business marts</text>

<text x="470" y="288" text-anchor="middle" font-size="11">Catalog | Governance | Lineage | Access Control</text>



<text x="705" y="52" text-anchor="middle" font-weight="bold">Consumption</text>

<rect x="650" y="64" width="115" height="50" rx="6" fill="`#e6f6ea`" stroke="`#2f855a`" />

<text x="707" y="94" text-anchor="middle">BI / OEE Dashboards</text>

<rect x="650" y="130" width="115" height="50" rx="6" fill="`#e6f6ea`" stroke="`#2f855a`" />

<text x="707" y="160" text-anchor="middle">ML / Predictive Maint.</text>

<rect x="650" y="196" width="115" height="50" rx="6" fill="`#e6f6ea`" stroke="`#2f855a`" />

<text x="707" y="226" text-anchor="middle">Digital Twin</text>

<rect x="650" y="262" width="115" height="50" rx="6" fill="`#e6f6ea`" stroke="`#2f855a`" />

<text x="707" y="292" text-anchor="middle">Ad hoc SQL / APIs</text>


<line x1="150" y1="188" x2="178" y2="188" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="290" y1="188" x2="318" y2="188" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="620" y1="188" x2="648" y2="188" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="470" y1="132" x2="470" y2="143" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="470" y1="196" x2="470" y2="207" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />

<text x="390" y="360" text-anchor="middle" font-size="11" fill="#444">Edge-to-cloud flow: sources, then buffered ingestion, then layered tables, then analytics and AI consumers</text>

</svg>

The same flow in text-diagram form:

```mermaid
flowchart LR
    subgraph OT[OT Sources]
        PLC[PLC / SCADA]
        IOT[IIoT Sensors]
    end
    subgraph IT[IT Sources]
        MES[MES / ERP / QMS]
        FILES[Images / CAD / Logs]
    end
    PLC --> GW[Edge Gateway]
    IOT --> GW
    GW --> BUS[(Kafka / MQTT Broker)]
    MES -->|CDC| BUS
    FILES --> BR
    BUS --> BR[Bronze: raw]
    BR --> SI[Silver: cleaned]
    SI --> GO[Gold: curated]
    GO --> BI[BI / OEE]
    SI --> ML[ML / Predictive Maintenance]
    GO --> DT[Digital Twin]
    SI --> SQL[Ad hoc SQL]
```

### Medallion Architecture

The **medallion architecture** is a layered design pattern, common in lakehouses, that progressively refines data quality.

| Layer | Content | Typical Operations | Consumers |
| --- | --- | --- | --- |
| **Bronze** | Raw, append-only data exactly as received, plus ingestion metadata (source, arrival time, batch ID) | Minimal parsing; schema capture; no business logic | Data engineers, replay and reprocessing |
| **Silver** | Validated, deduplicated, type-cast, unit-normalized, enriched with asset context | Quality checks, timestamp normalization, `MERGE` upserts, joins to asset dimension | Data scientists, analysts |
| **Gold** | Business-level aggregates and feature tables | OEE computation, KPI rollups, windowed features, star-schema marts | BI tools, executives, ML serving |

Keeping Bronze immutable allows Silver and Gold to be rebuilt after a logic bug is fixed, which is a key advantage in regulated or audited manufacturing environments.

#### Example: Bronze to Silver Streaming Pipeline

```python
from pyspark.sql import functions as F
from pyspark.sql.types import *

payload_schema = StructType([
    StructField("asset_id", StringType()),
    StructField("tag", StringType()),
    StructField("value", DoubleType()),
    StructField("unit", StringType()),
    StructField("ts", StringType()),     # ISO-8601 from edge device
    StructField("quality", IntegerType())
])

# Bronze: ingest from Kafka, preserve raw payload
bronze = (spark.readStream
    .format("kafka")
    .option("kafka.bootstrap.servers", "broker:9092")
    .option("subscribe", "plant.telemetry")
    .option("startingOffsets", "latest")
    .load()
    .select(F.col("value").cast("string").alias("raw"),
            F.col("timestamp").alias("kafka_ts"),
            F.col("topic"), F.col("partition"), F.col("offset")))

(bronze.writeStream.format("delta")
    .option("checkpointLocation", "s3a://plant-lake/_chk/bronze_telemetry")
    .outputMode("append")
    .start("s3a://plant-lake/bronze/telemetry"))

# Silver: parse, validate, deduplicate by event-time watermark
silver = (spark.readStream.format("delta").load("s3a://plant-lake/bronze/telemetry")
    .withColumn("j", F.from_json("raw", payload_schema))
    .select("j.*", "kafka_ts")
    .withColumn("event_ts", F.to_timestamp("ts"))
    .filter(F.col("quality") >= 192)                       # keep only 'good' quality (OPC-style threshold)
    .filter(F.col("event_ts").isNotNull())
    .withWatermark("event_ts", "10 minutes")
    .dropDuplicates(["asset_id", "tag", "event_ts"]))

(silver.writeStream.format("delta")
    .option("checkpointLocation", "s3a://plant-lake/_chk/silver_telemetry")
    .outputMode("append")
    .start("s3a://plant-lake/silver/telemetry"))
```

Streaming semantics such as exactly-once delivery depend on the source, sink, and checkpointing configuration, and behavior **may vary by engine version**.

### Modeling Industrial Data

#### Unified Namespace and ISA-95 Alignment

Organizing topics and tables by the **ISA-95 hierarchy** (Enterprise, Site, Area, Line, Cell) makes context explicit. An example MQTT topic is `enterprise/site/area/line/cell/tag`. Carrying this hierarchy into table columns allows consistent joins between telemetry and the asset dimension.

#### Time-Series Table Patterns

| Pattern | Layout | Best For |
| --- | --- | --- |
| **Narrow (long)** | One row per `(asset, tag, ts, value)` | Heterogeneous tags, schema stability, sparse signals |
| **Wide** | One row per `(asset, ts)` with a column per tag | Analytics and ML feature extraction on fixed tag sets |
| **Array/blob per window** | One row per `(asset, tag, window)` with a packed array of samples | High-frequency waveforms (vibration), lower row counts |

The narrow pattern is the most common landing format. Silver or Gold layers pivot to wide form for modeling.

#### Handling Late and Out-of-Order Events

Edge buffering during network outages causes late arrivals. Practical measures:

- Use **event time** (device timestamp) rather than ingestion time for analytics.
- Apply **watermarks** to bound state in streaming jobs.
- Use **idempotent `MERGE` upserts** keyed on `(asset_id, tag, event_ts)` to absorb replays.
- Retain the arrival timestamp for lateness diagnostics.

#### Downsampling and Aggregation

Retain raw data in Bronze or cold storage and publish pre-aggregated rollups in Gold. For a window of width $\Delta t$ with samples $x_i$, the mean is:

$$\bar{x}_{\Delta t} = \frac{1}{n}\sum_{i=1}^{n} x_i$$

Storing min, max, mean, and standard deviation per window preserves most diagnostic value while drastically reducing row counts.

### Table Maintenance and Performance Optimization

| Task | Purpose | Typical Command Pattern |
| --- | --- | --- |
| **Compaction** | Merge small files into larger ones | Delta: `OPTIMIZE table`; Iceberg: `rewrite_data_files` procedure |
| **Clustering / Z-order** | Co-locate related rows to improve data skipping | Delta: `OPTIMIZE ... ZORDER BY (cols)`; Iceberg: sort-order rewrite |
| **Snapshot expiry / Vacuum** | Remove obsolete files and old metadata | Delta: `VACUUM`; Iceberg: `expire_snapshots` |
| **Statistics collection** | Help the query planner and data skipping | Engine-specific |
| **Partition tuning** | Balance pruning against file counts | Design-time, revisited as volume grows |

```sql
-- Delta example (syntax varies by platform and version)
OPTIMIZE silver.telemetry WHERE event_date >= current_date() - INTERVAL 7 DAYS
ZORDER BY (asset_id);

VACUUM silver.telemetry RETAIN 168 HOURS;   -- 7 days; shortening can break time travel and concurrent readers
```

**Caution:** Aggressive snapshot expiry reduces storage cost but removes the ability to time travel to those versions, which may conflict with audit or reproducibility requirements.

### Governance, Security, and Quality

#### Catalog and Metadata

A **data catalog** (such as Hive Metastore, AWS Glue, Unity Catalog, Apache Polaris, or Nessie) registers tables, schemas, locations, and permissions. Engines query through the catalog, so a consistent catalog is central to preventing data swamps.

#### Governance Controls

- **Access control:** Role-based or attribute-based policies at table, column, and row level (for example, restricting a supplier-sensitive recipe column).
- **Lineage:** Track which sources and transformations produced each Gold table.
- **Data contracts:** Formal agreements on schema, semantics, freshness, and quality between producers (plant teams) and consumers.
- **Retention and lifecycle:** Tiered storage (hot, warm, cold, archive) and deletion policies aligned with regulation and cost.
- **Encryption:** At rest (storage-level keys) and in transit (TLS).

#### Data Quality Checks

| Check | Example Rule |
| --- | --- |
| Completeness | Expected samples per minute received for each critical asset |
| Validity | Temperature within physical bounds (for example, $-50 \le T \le 1500\,°C$) |
| Uniqueness | No duplicate `(asset_id, tag, event_ts)` |
| Timeliness | Event-to-availability latency below a threshold |
| Consistency | Units normalized (for example, all pressures in kPa) |

#### OT/IT Security Considerations

- Do not expose Level 0-2 control networks directly to the lake. Use a DMZ, unidirectional gateways, or outbound-only edge connectors where appropriate.
- Separate credentials for ingestion (write-only to Bronze) and for consumers (read-only to Silver/Gold).
- Log and audit access to production data, especially where it feeds control-affecting analytics.

### Compute Engines and Separation of Storage

Decoupling storage from compute lets multiple engines work on one dataset.

| Workload | Typical Engines |
| --- | --- |
| Batch ETL, large-scale transformation | Apache Spark |
| Streaming | Apache Flink, Spark Structured Streaming, Kafka Streams |
| Interactive SQL, BI | Trino/Presto, warehouse-style SQL engines, DuckDB (single-node, embedded) |
| ML / data science | Spark MLlib, Python (pandas, scikit-learn, PyTorch) reading Parquet/Delta/Iceberg |

Elastic, workload-isolated compute clusters prevent a heavy model-training job from slowing executive dashboards.

### Cost and Performance Considerations

A simple monthly cost model for storage is:

$$C_{month} = V_{TB} \cdot \left(p_{hot} \cdot r_{hot} + p_{cold} \cdot r_{cold}\right) + C_{compute} + C_{requests}$$

where $V_{TB}$ is total volume, $p$ and $r$ are the fraction of data and the unit price for each storage tier, and $C_{requests}$ covers API and listing operations (which grow with small-file counts).

Cost levers:

1. Use columnar compression (Parquet with Snappy or Zstandard).
2. Apply lifecycle rules to tier aged Bronze data to cheaper storage.
3. Downsample high-frequency signals for long-term retention.
4. Right-size and auto-suspend compute.
5. Compact files to reduce request overhead.

### Choosing an Architecture

| Situation | Suggested Direction |
| --- | --- |
| Primarily structured ERP/MES data, strong SQL and compliance reporting needs, modest volume | Data warehouse |
| Massive raw telemetry, images, exploratory ML, limited need for strict transactions | Data lake |
| Mixed structured and unstructured data, streaming plus BI plus ML, need for auditability and open formats | Lakehouse |
| Existing warehouse investment plus new sensor data | Hybrid: lakehouse for raw/curated data, warehouse for finance-critical marts |
| Real-time control loops with millisecond latency | Not a lakehouse role. Use edge/historian/stream processing and send results to the lakehouse for analytics |

[Inference] In practice, many organizations run hybrid or federated patterns, so the choice is rarely a pure one.

### Common Pitfalls

- **Treating the lake as a dump:** No catalog, ownership, or quality rules leads to a data swamp.
- **Over-partitioning:** Partitioning by high-cardinality keys yields millions of tiny files.
- **Ignoring time semantics:** Using ingestion time instead of event time distorts analytics and ML labels.
- **Skipping Bronze immutability:** Overwriting raw data removes the ability to reprocess after fixing a logic error.
- **No schema evolution plan:** New sensors or firmware changes break pipelines.
- **Underestimating maintenance:** Without compaction and snapshot expiry, metadata and file counts grow unbounded.
- **Mixing OT and IT security zones carelessly:** Direct lake connectivity to control networks creates risk.
- **Assuming format interoperability is seamless:** Engine and catalog support for table-format features varies, so test combinations before committing.
- **Using the lakehouse for hard real-time control:** Analytical latency is not suited to closed-loop control.

**Key Points**

- A **warehouse** offers curated, schema-on-write, high-performance SQL at higher storage cost and lower flexibility.
- A **lake** offers cheap, flexible, schema-on-read storage for all data types but lacks transactions and governance by default.
- A **lakehouse** adds a transactional table layer (Delta Lake, Iceberg, Hudi) on lake storage, giving ACID, time travel, schema evolution, and unified workloads.
- The **medallion** pattern (Bronze, Silver, Gold) structures progressive refinement and enables reprocessing.
- Industrial data demands **event-time handling**, **idempotent upserts**, **watermarks**, and **context enrichment** via asset hierarchies such as ISA-95.
- **Maintenance** (compaction, clustering, snapshot expiry) and **governance** (catalog, lineage, access control, data contracts) determine long-term success.
- Real-time control stays at the **edge**; the lakehouse serves analytics, ML, and reporting.

**Conclusion**

Data warehouses, lakes, and lakehouses represent an evolution in addressing the same goal: turning industrial data into reliable decisions. Warehouses emphasize trust and speed, lakes emphasize scale and flexibility, and lakehouses combine open, low-cost storage with transactional guarantees. For CPS and Industry 4.0 environments, where high-velocity sensor streams, relational enterprise records, and unstructured artifacts must coexist, the lakehouse with a medallion layout is a common, well-supported foundation. Its success depends as much on disciplined modeling, governance, and table maintenance as on the choice of technology.

**Related Topics**

- Open table format internals (Delta Lake log protocol, Iceberg manifests, Hudi timelines)
- Streaming architectures (Kafka, Flink, exactly-once processing, event-time semantics)
- Industrial time-series databases and historians (OSIsoft PI, InfluxDB, TimescaleDB) and their integration with lakehouses
- Unified Namespace (UNS) and MQTT Sparkplug B
- OPC UA information modeling and edge data collection
- Data mesh and data product thinking in manufacturing
- Data catalogs, lineage, and metadata standards (OpenLineage, DCAT)
- Feature stores and MLOps for predictive maintenance
- Data quality frameworks (Great Expectations, Deequ, Soda)
- Digital twin data architectures
- OT/IT cybersecurity architecture (IEC 62443, Purdue Model)
- Cost optimization and FinOps for industrial data platforms
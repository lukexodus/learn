## ETL and ELT Pipelines


### Overview

A **data pipeline** moves data from where it is produced to where it is consumed, usually changing its shape, quality, and meaning along the way. In Cyber-Physical Systems (CPS) and Industry 4.0 environments, the producers are PLCs, SCADA systems, IIoT sensors, historians, MES/ERP/QMS applications, and vision systems. The consumers are dashboards, analytics, machine learning models, digital twins, and reporting systems.

Two canonical patterns define *when* data is transformed:

| Pattern | Sequence | Where Transformation Runs | Core Idea |
| --- | --- | --- | --- |
| **ETL** (Extract, Transform, Load) | Extract, then Transform, then Load | In a separate processing engine before the target | Load only cleaned, modeled data into the target |
| **ELT** (Extract, Load, Transform) | Extract, then Load, then Transform | Inside the target platform (warehouse, lakehouse) | Land raw data first, then transform it with the target's scalable compute |
| **ETLT** (hybrid) | Light transform, load, then heavy transform | Edge or ingestion tier, then target | Contextualize at the edge, model in the platform |
| **Reverse ETL** | Extract curated data, then load into operational systems | Target to source or operational tool | Push analytical results (for example risk scores) back into MES, CMMS, or ERP |

Both patterns share the same three logical stages. They differ in the location, timing, and ownership of the transformation, and therefore in flexibility, cost, latency, and governance.

### Why Pipelines Matter in Industrial Settings

Industrial data has properties that make pipeline design harder than in typical enterprise IT.

| Characteristic | Industrial Manifestation | Pipeline Consequence |
| --- | --- | --- |
| **High velocity** | Continuous streams from edge gateways | Streaming or micro-batch ingestion; backpressure handling |
| **High volume** | Sampling from 1 Hz to kHz and beyond | Columnar storage, partitioning, downsampling |
| **Heterogeneity** | Time series, events, relational records, images, files | Multiple extractors and formats |
| **Dirty data** | Sensor drift, dropouts, flatlines, spikes, duplicates | Validation, cleansing, and quarantine stages |
| **Clock problems** | Skew between devices, time zones, DST changes | Timestamp normalization to UTC, event-time semantics |
| **Late and out-of-order data** | Edge buffering during network outages | Watermarks, idempotent upserts, reprocessing |
| **Semantic gaps** | Raw tags such as `DB10.DBD24` have no meaning on their own | Contextualization with asset hierarchy and units |
| **OT/IT boundary** | Control networks must be protected | Outbound-only connectors, DMZ, least privilege |
| **Long lifecycles** | Equipment runs for decades; regulations require retention | Immutable raw storage, lineage, reproducibility |

A first-order estimate of daily record volume for periodic sampling is:

$$N_{rec} = N_{tags} \cdot f_s \cdot 86400$$

where $N_{tags}$ is the number of tags, $f_s$ the sampling rate in Hz, and 86400 the seconds per day.

**Example:** 5,000 tags at 1 Hz produce $5000 \times 1 \times 86400 = 432{,}000{,}000$ records per day. At roughly 50 bytes per row in a naive row-oriented layout, that is about 21.6 GB per day uncompressed. Report-by-exception (publishing only on change) and columnar compression reduce this, but [Unverified] the actual ratio depends on signal behavior and should be benchmarked on real data.

### ETL: Extract, Transform, Load

#### Definition

In **ETL**, data is extracted from sources, transformed in an intermediate processing environment (an ETL server, a Spark cluster, or an integration tool), and only then loaded into the target, typically a structured data warehouse with a predefined schema.

#### Characteristics

- **Schema-on-write:** The target schema is defined in advance, and the transform stage produces conforming records.
- **Curated-only landing:** Raw data may not be retained in the target, which reduces storage but limits reprocessing.
- **Early data protection:** Sensitive fields (for example operator identifiers or recipe parameters) can be masked or removed before reaching the target.
- **Compute outside the target:** Transformation capacity must be provisioned and scaled independently.
- **Tight coupling to the target model:** A change in the business logic often requires re-extracting from sources.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Only validated data enters the target | Raw data may be lost, so reprocessing requires re-extraction |
| Early masking and compliance filtering | Transformation tier is a scaling bottleneck and an extra system to operate |
| Smaller, cleaner target storage | Slow to adapt when requirements change |
| Works with legacy warehouses that have limited compute | Long development cycles for new data types |
| Predictable target workload | Hard to support exploratory and ML use cases on raw data |

### ELT: Extract, Load, Transform

#### Definition

In **ELT**, data is extracted and loaded in raw or near-raw form into scalable storage and compute (a cloud warehouse, a data lake, or a lakehouse). Transformations are then executed inside that platform, typically as SQL or distributed dataframe jobs.

A **data lakehouse** is a platform that combines low-cost object storage with a transactional table layer (for example Delta Lake, Apache Iceberg, or Apache Hudi) so that lake data gains ACID transactions, schema enforcement, and time travel. ELT fits naturally on such platforms.

#### The Medallion Pattern

ELT on a lakehouse commonly organizes data into refinement layers called the **medallion architecture**:

| Layer | Content | Typical Transformations |
| --- | --- | --- |
| **Bronze** | Raw, append-only data exactly as received, plus ingestion metadata | Minimal: capture schema, add `ingested_at`, `source`, `batch_id` |
| **Silver** | Validated, deduplicated, type-cast, unit-normalized, asset-enriched | Quality filters, UTC timestamps, `MERGE` upserts, dimension joins |
| **Gold** | Business-level aggregates and feature tables | OEE, KPI rollups, windowed features, star-schema marts |

#### Characteristics

- **Schema-on-read for raw data:** Raw layers tolerate change, and structure is imposed progressively.
- **Replayability:** Because raw data is retained, bugs in transformation logic are fixed by re-running transformations rather than re-extracting.
- **Elastic compute:** Transformation scales with the platform and can be isolated per workload.
- **SQL-centric tooling:** Transformations are often managed as versioned, tested SQL models.
- **Broader audience:** Analysts and data scientists can contribute transformations.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Raw data preserved for audit, reprocessing, and ML | Raw sensitive data lands in the platform, requiring strong access control and masking |
| Faster onboarding of new sources | Platform compute costs can grow if transformations are inefficient |
| Transformation logic is versioned and testable | Raw zones can degrade into unmanaged swamps without governance |
| Scales with platform elasticity | Requires a capable target engine |
| Supports exploratory and ML workloads | Row-level transformations at very high rates may still belong at the edge |

### ETL versus ELT

| Dimension | ETL | ELT |
| --- | --- | --- |
| Transformation location | External engine before the target | Inside the target platform |
| Raw data retention | Often discarded or kept elsewhere | Retained as a first-class layer |
| Schema approach | Schema-on-write | Schema-on-read for raw, schema-on-write for curated |
| Flexibility to change logic | Lower (often needs re-extraction) | Higher (re-run from raw) |
| Typical latency | Batch, sometimes streaming | Batch, micro-batch, or streaming |
| Compute scaling | Scale the ETL tier separately | Scale with the platform |
| Data protection | Filter or mask before loading | Must mask or restrict after landing |
| Typical targets | Traditional warehouses, operational databases | Cloud warehouses, lakehouses |
| Typical tooling | Integration suites, Spark jobs, custom services | Orchestrators plus SQL transformation frameworks, Spark |
| Best fit | Strict compliance, constrained targets, small stable schemas | Large, varied, evolving data and mixed analytics/ML workloads |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>ETL versus ELT Flow (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold">ETL versus ELT Flow (svg_diagram)</text>
<text x="20" y="56" font-weight="bold">ETL</text>

<rect x="20" y="70" width="120" height="56" rx="6" fill="`#e8f1fb`" stroke="`#2b6cb0`" />

<text x="80" y="102" text-anchor="middle">Sources</text>

<rect x="170" y="70" width="120" height="56" rx="6" fill="`#fff4e0`" stroke="`#c77700`" />

<text x="230" y="102" text-anchor="middle">Extract</text>

<rect x="320" y="70" width="120" height="56" rx="6" fill="`#fdf3c4`" stroke="`#a08400`" />

<text x="380" y="94" text-anchor="middle">Transform</text>

<text x="380" y="112" text-anchor="middle" font-size="11">(external engine)</text>

<rect x="470" y="70" width="120" height="56" rx="6" fill="`#fff4e0`" stroke="`#c77700`" />

<text x="530" y="102" text-anchor="middle">Load</text>

<rect x="620" y="70" width="150" height="56" rx="6" fill="`#e6f6ea`" stroke="`#2f855a`" />

<text x="695" y="94" text-anchor="middle">Warehouse</text>

<text x="695" y="112" text-anchor="middle" font-size="11">(curated only)</text>

<line x1="140" y1="98" x2="168" y2="98" stroke="#333" stroke-width="1.5" marker-end="url(#arrow1)" />

<line x1="290" y1="98" x2="318" y2="98" stroke="#333" stroke-width="1.5" marker-end="url(#arrow1)" />

<line x1="440" y1="98" x2="468" y2="98" stroke="#333" stroke-width="1.5" marker-end="url(#arrow1)" />

<line x1="590" y1="98" x2="618" y2="98" stroke="#333" stroke-width="1.5" marker-end="url(#arrow1)" />

<text x="400" y="152" text-anchor="middle" font-size="11" fill="#444">Transformation happens before the target; raw data is typically not retained there</text>



<text x="20" y="196" font-weight="bold">ELT</text>

<rect x="20" y="210" width="120" height="56" rx="6" fill="`#e8f1fb`" stroke="`#2b6cb0`" />

<text x="80" y="242" text-anchor="middle">Sources</text>

<rect x="170" y="210" width="120" height="56" rx="6" fill="`#fff4e0`" stroke="`#c77700`" />

<text x="230" y="242" text-anchor="middle">Extract</text>

<rect x="320" y="210" width="120" height="56" rx="6" fill="`#fff4e0`" stroke="`#c77700`" />

<text x="380" y="242" text-anchor="middle">Load</text>

<rect x="470" y="210" width="120" height="56" rx="6" fill="`#f3d9c4`" stroke="`#8a4b1f`" />

<text x="530" y="234" text-anchor="middle">Raw Storage</text>

<text x="530" y="252" text-anchor="middle" font-size="11">(Bronze)</text>

<rect x="620" y="210" width="150" height="56" rx="6" fill="`#fdf3c4`" stroke="`#a08400`" />

<text x="695" y="234" text-anchor="middle">In-Platform Transform</text>

<text x="695" y="252" text-anchor="middle" font-size="11">(Silver, Gold)</text>

<line x1="140" y1="238" x2="168" y2="238" stroke="#333" stroke-width="1.5" marker-end="url(#arrow1)" />

<line x1="290" y1="238" x2="318" y2="238" stroke="#333" stroke-width="1.5" marker-end="url(#arrow1)" />

<line x1="440" y1="238" x2="468" y2="238" stroke="#333" stroke-width="1.5" marker-end="url(#arrow1)" />

<line x1="590" y1="238" x2="618" y2="238" stroke="#333" stroke-width="1.5" marker-end="url(#arrow1)" />

<text x="400" y="292" text-anchor="middle" font-size="11" fill="#444">Raw data lands first; transformations run inside the platform and can be replayed from raw</text>

</svg>

### Hybrid ETLT in Industrial Practice

Industrial architectures rarely use a pure pattern. Many use **ETLT**: a *light* transformation at the edge, then a *heavy* transformation in the platform.

| Tier | Transformations | Rationale |
| --- | --- | --- |
| **Edge (the "T" before load)** | Protocol translation, scaling to engineering units, tag-to-asset naming, deadband filtering, quality-code mapping, store-and-forward buffering | Reduces bandwidth, adds meaning early, and survives network outages |
| **Platform (the "T" after load)** | Deduplication, cross-source joins, windowed aggregation, KPI computation, feature engineering, SCD handling | Needs history, scale, and cross-system context |

```mermaid
flowchart LR
    subgraph EDGE["Edge (light transform)"]
        S1["PLC / Sensors"] --> E1["Protocol translation"]
        E1 --> E2["Scale, name, deadband"]
    end
    E2 --> BUS[("Broker / Stream")]
    BUS --> L1["Load raw"]
    L1 --> RAW[("Bronze: raw")]
    RAW --> T1["Transform: validate, dedupe, conform"]
    T1 --> SIL[("Silver")]
    SIL --> T2["Transform: aggregate, model"]
    T2 --> GLD[("Gold")]
    T1 -. rejects .-> Q[("Quarantine")]
    GLD --> BI["Dashboards / OEE"]
    SIL --> ML["ML / Predictive Maintenance"]
```

### Extract Stage

#### Extraction Patterns

| Pattern | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Full snapshot** | Read the entire source on every run | Simple; captures deletes | Expensive for large sources; heavy load on the source |
| **Incremental (watermark)** | Read rows newer than a stored high-water mark (for example `updated_at`) | Efficient; simple to implement | Requires a reliable monotonic column; misses hard deletes; vulnerable to late-committing transactions |
| **Log-based CDC** | Read the database transaction log and emit insert/update/delete events | Low source impact; captures deletes; near-real-time | More infrastructure; log retention and permissions required |
| **Event/stream subscription** | Subscribe to a broker (MQTT, Kafka) | Real-time; decoupled from sources | Needs durable consumers and replay strategy |
| **File drop / batch export** | Pick up CSV, Parquet, or logs from a directory or object store | Works with legacy systems | Latency; file-format inconsistencies; partial-file hazards |
| **API polling** | Call REST or SOAP endpoints | Works with SaaS and some MES products | Rate limits; pagination; polling overhead |

**Change Data Capture (CDC)** is a technique that detects row-level changes in a source database, usually by reading its transaction log, and publishes them as an ordered stream of change events. Tools such as Debezium implement log-based CDC for several databases, and support varies by database and version.

#### Industrial Source Types

| Source | Typical Extraction Method | Notes |
| --- | --- | --- |
| PLC / controller | OPC UA client, Modbus, vendor drivers, via an edge gateway | Poll or subscribe; avoid overloading controllers |
| Sensor / IIoT device | MQTT subscription | Often already event-driven |
| SCADA / historian | Historian API, OPC UA HA (historical access), SQL export | Backfill typically through historian interfaces |
| MES / ERP / QMS | Database CDC, incremental SQL, REST APIs | Business keys and `updated_at` columns vary by vendor |
| Vision / acoustic | File or object-store drops with metadata sidecars | Binary payloads; store the metadata in tables and the blobs in object storage |
| Maintenance (CMMS) | API or database extract | Work orders join to asset dimension |

#### Watermark-Based Incremental Extraction

A watermark-based job stores the largest value of a monotonic column seen so far. Let $w_k$ be the watermark after run $k$ and $t_k$ the run's end time. A naive extraction window is $(w_{k-1}, t_k]$. Transactions that commit late can carry an `updated_at` older than $w_{k-1}$ and be missed, so a safe design uses an **overlap**:

$$\text{window}_k = (w_{k-1} - \delta,\; t_k]$$

where $\delta$ is a lookback margin. Overlap re-extracts some rows, so the load stage must be idempotent (for example, an upsert on a business key).

**Example:** Incremental extract from an MES table with overlap, writing a deterministic Bronze file so that retries overwrite rather than duplicate.

```python
import pandas as pd
from datetime import datetime, timedelta, timezone
from sqlalchemy import create_engine, text

OVERLAP = timedelta(minutes=10)

def extract_incremental(engine, last_watermark: datetime, run_end: datetime) -> pd.DataFrame:
    start = last_watermark - OVERLAP
    sql = text("""
        SELECT event_id, asset_id, tag, value, unit, event_ts, quality, updated_at
        FROM   mes.production_events
        WHERE  updated_at >  :start
          AND  updated_at <= :end
    """)
    df = pd.read_sql(sql, engine, params={"start": start, "end": run_end})
    df["ingested_at"] = datetime.now(timezone.utc)
    df["source"] = "mes.production_events"
    return df

def load_bronze(df: pd.DataFrame, run_end: datetime) -> str:
    # Deterministic path: a retried run for the same window overwrites the same file
    path = (f"s3://plant-lake/bronze/mes_events/"
            f"load_date={run_end:%Y-%m-%d}/run={run_end:%Y%m%dT%H%M}.parquet")
    df.to_parquet(path, index=False)   # requires pyarrow and s3fs (or equivalent) for object storage
    return path
```

Library APIs and connection parameters change between versions, so verify them against the installed versions.

### Transform Stage

#### Transformation Categories

| Category | Purpose | Industrial Example |
| --- | --- | --- |
| **Parsing and typing** | Convert raw text or binary into typed columns | Cast string timestamps and numeric strings |
| **Timestamp normalization** | Make time comparable across sources | Convert to UTC; reject impossible or far-future timestamps |
| **Unit normalization** | Make values comparable | Fahrenheit to Celsius, psi to kPa |
| **Cleansing** | Remove or flag bad data | Drop `bad` quality values, remove duplicates |
| **Validation** | Enforce expected ranges and rules | Temperature must lie within physical bounds |
| **Contextualization** | Add meaning | Join tag to asset dimension (line, area, site) |
| **Resampling and aggregation** | Reduce volume, align time bases | 1-minute min/max/mean/std per tag |
| **Derivation** | Compute new signals | Convert a cumulative counter into per-interval counts; compute machine state |
| **Feature engineering** | Prepare model inputs | Rolling RMS of vibration, spectral features |
| **Dimensional modeling** | Shape data for analytics | Build star schema facts and dimensions |

#### Common Industrial Transform Problems

**Unit conversions** follow exact relationships:

$$T_{^\circ C} = (T_{^\circ F} - 32) \cdot \frac{5}{9}, \qquad P_{kPa} = 6.894757 \cdot P_{psi}$$

**Counter rollover:** A cumulative PLC counter with modulus $M$ wraps to zero after reaching its maximum. The per-interval count is:

$$\Delta c_t = \begin{cases} c_t - c_{t-1} & \text{if } c_t \ge c_{t-1} \\ c_t + M - c_{t-1} & \text{otherwise} \end{cases}$$

This assumes a true rollover. A counter that was *reset* (for example after a power cycle or order change) is indistinguishable from a rollover by value alone, so [Inference] robust pipelines also use a reset flag, a plausibility bound on $\Delta c_t$, or an order-change event to disambiguate.

**Spike detection (Hampel filter):** A value $x_i$ is flagged as an outlier when it deviates from the window median $\tilde{x}$ by more than $k$ scaled median absolute deviations:

$$|x_i - \tilde{x}| > k \cdot 1.4826 \cdot \text{MAD}$$

where $\text{MAD} = \text{median}(|x_j - \tilde{x}|)$ and the constant 1.4826 scales MAD to approximate the standard deviation for normally distributed data. A typical choice is $k = 3$.

**Flatline detection:** A signal that reports exactly the same value for longer than a plausible duration may indicate a stuck sensor or a stale gateway, and should be flagged rather than silently trusted.

**Example:** A Silver-layer transform in pandas that parses, validates, normalizes units, deduplicates, and separates rejects.

```python
import pandas as pd

def normalize_units(df: pd.DataFrame) -> pd.DataFrame:
    df = df.copy()
    f = df["unit"] == "degF"
    df.loc[f, "value"] = (df.loc[f, "value"] - 32) * 5 / 9
    df.loc[f, "unit"] = "degC"
    p = df["unit"] == "psi"
    df.loc[p, "value"] = df.loc[p, "value"] * 6.894757
    df.loc[p, "unit"] = "kPa"
    return df

def clean_telemetry(raw: pd.DataFrame) -> tuple[pd.DataFrame, pd.DataFrame]:
    df = raw.copy()
    df["event_ts"] = pd.to_datetime(df["event_ts"], utc=True, errors="coerce")
    df["value"] = pd.to_numeric(df["value"], errors="coerce")

    bad = df["event_ts"].isna() | df["value"].isna() | (df["quality"] != "good")
    rejects = df[bad].assign(reject_reason="null_or_bad_quality")
    df = df[~bad]

    df = normalize_units(df)

    # Keep the most recently ingested copy of any duplicate (asset, tag, event time)
    df = (df.sort_values("ingested_at")
            .drop_duplicates(["asset_id", "tag", "event_ts"], keep="last"))
    return df, rejects

def counter_delta(series: pd.Series, modulus: int = 65536) -> pd.Series:
    d = series.diff()
    return d.where(d >= 0, d + modulus)      # assumes rollover, not reset

def resample_1min(df: pd.DataFrame) -> pd.DataFrame:
    return (df.set_index("event_ts")
              .groupby(["asset_id", "tag"])["value"]
              .resample("1min")
              .agg(["mean", "min", "max", "std", "count"])
              .reset_index())
```

#### Transformations as SQL (ELT Style)

In ELT, transformations are commonly expressed as SQL models executed in the platform, with each model reading from a lower layer and writing to a higher one. Syntax for `MERGE`, `CREATE OR REPLACE`, and date functions varies by engine.

```sql
-- Idempotent upsert from a staging batch into Silver
MERGE INTO silver.telemetry AS t
USING staging.telemetry_batch AS s
   ON  t.asset_id = s.asset_id
   AND t.tag      = s.tag
   AND t.event_ts = s.event_ts
WHEN MATCHED THEN
  UPDATE SET value = s.value, quality = s.quality, ingested_at = s.ingested_at
WHEN NOT MATCHED THEN
  INSERT (asset_id, tag, event_ts, value, unit, quality, ingested_at)
  VALUES (s.asset_id, s.tag, s.event_ts, s.value, s.unit, s.quality, s.ingested_at);
```

An incremental model in a SQL transformation framework such as dbt processes only new data after the first run. The `unique_key` and `incremental_strategy` options and their behavior depend on the adapter and version.

```sql
-- models/silver/telemetry_clean.sql
{{ config(
    materialized = 'incremental',
    unique_key   = 'reading_id',
    incremental_strategy = 'merge'
) }}

select
    md5(concat(asset_id, '|', tag, '|', cast(event_ts as varchar))) as reading_id,
    asset_id,
    tag,
    value,
    unit,
    event_ts,
    quality,
    ingested_at
from {{ source('bronze', 'telemetry_raw') }}
where quality = 'good'
{% if is_incremental() %}
  -- Pick up by arrival time so late events are not missed
  and ingested_at > (select coalesce(max(ingested_at), cast('1970-01-01' as timestamp)) from {{ this }})
{% endif %}
```

Incremental selection by **ingestion (arrival) time** rather than event time ensures late-arriving records are processed, while the `unique_key` merge prevents duplicates.

#### Gold Layer: OEE Calculation

**Overall Equipment Effectiveness (OEE)** is a standard manufacturing KPI defined as the product of availability, performance, and quality:

$$A = \frac{T_{run}}{T_{planned}}, \qquad P = \frac{N_{total} \cdot t_{ideal}}{T_{run}}, \qquad Q = \frac{N_{good}}{N_{total}}$$



$$\text{OEE} = A \cdot P \cdot Q$$

where $T_{run}$ is run time, $T_{planned}$ is planned production time, $N_{total}$ is total units produced, $t_{ideal}$ is the ideal cycle time per unit, and $N_{good}$ is the count of good units.

**Example:** In one hour, $T_{planned} = 3600$ s, $T_{run} = 3240$ s, $N_{total} = 1000$, $t_{ideal} = 3.0$ s, and $N_{good} = 980$. Then $A = 0.90$, $P = \frac{1000 \times 3.0}{3240} \approx 0.926$, $Q = 0.98$, so OEE $\approx 0.817$, or about 81.7%.

```sql
CREATE OR REPLACE TABLE gold.oee_hourly AS
WITH base AS (
    SELECT asset_id,
           hour_ts,
           planned_s,
           run_s,
           total_count,
           good_count,
           ideal_cycle_s
    FROM   silver.production_hourly
)
SELECT asset_id,
       hour_ts,
       run_s / NULLIF(planned_s, 0)                                   AS availability,
       (total_count * ideal_cycle_s) / NULLIF(run_s, 0)               AS performance,
       good_count * 1.0 / NULLIF(total_count, 0)                      AS quality,
       (run_s / NULLIF(planned_s, 0))
         * ((total_count * ideal_cycle_s) / NULLIF(run_s, 0))
         * (good_count * 1.0 / NULLIF(total_count, 0))                AS oee
FROM   base;
```

A computed performance factor above 1.0 usually signals a wrong ideal cycle time or a counting error, so it is a useful data quality check rather than a valid result.

### Load Stage

#### Load Strategies

| Strategy | Behavior | Use Case | Idempotent? |
| --- | --- | --- | --- |
| **Full refresh** | Truncate and reload the whole table | Small dimensions, reference data | Yes |
| **Append** | Add new rows | Immutable event logs, Bronze | No, unless deduplicated or keyed by batch |
| **Upsert / MERGE** | Insert new keys, update existing keys | Silver tables, late and duplicate data | Yes (keyed) |
| **Partition overwrite** | Replace complete partitions | Time-partitioned facts, reprocessing | Yes |
| **SCD Type 2** | Close old row version, insert new version with validity dates | Asset hierarchy and attribute history | Yes (with correct keys) |
| **Bulk load** | Engine-native high-throughput ingest from files | Large batch backfills | Depends on design |

A **Slowly Changing Dimension (SCD) Type 2** keeps history by giving each version of a dimension row `valid_from`, `valid_to`, and `is_current` columns, so historical facts remain attributed to the context that applied at the time (for example, a machine that moved to a different production line).

#### Idempotency

A pipeline step is **idempotent** if running it multiple times with the same input produces the same final state as running it once. Idempotency is the foundation of safe retries, backfills, and recovery. Common techniques:

- Write to deterministic paths or partitions so that a retry overwrites rather than appends.
- Use `MERGE` on a business key instead of blind inserts.
- Use dynamic partition overwrite so a rerun replaces only the affected partitions (in Spark, the setting `spark.sql.sources.partitionOverwriteMode=dynamic` controls this for supported sinks).
- Store checkpoint and offset state with the output where the platform supports transactional writes.
- Derive keys from data (such as a hash of asset, tag, and event time) instead of from run-time counters.

#### Delivery Semantics

| Semantics | Meaning | Typical Handling |
| --- | --- | --- |
| **At-most-once** | Messages may be lost, never duplicated | Acceptable only for non-critical telemetry |
| **At-least-once** | Messages are never lost, but duplicates are possible | Most common; pair with idempotent sinks |
| **Exactly-once (effectively-once)** | Each message affects the result once | Achieved through transactional sinks, checkpoints, or idempotent writes; support depends on source, engine, and sink |

Claims of exactly-once processing apply only within specific system boundaries and configurations, so verify them for the exact combination of source, engine, and sink in use.

### Batch, Micro-Batch, and Streaming Pipelines

| Mode | Description | Typical Latency | Typical Use |
| --- | --- | --- | --- |
| **Batch** | Process accumulated data on a schedule | Minutes to hours | Daily reports, historical backfill, finance-grade reconciliation |
| **Micro-batch** | Process small batches at short intervals | Seconds to minutes | Near-real-time dashboards, quality monitoring |
| **Streaming** | Process each event or small window continuously | Sub-second to seconds | Alerting, anomaly detection, live OEE |

For a scheduled batch pipeline, worst-case data freshness is approximately:

$$L_{max} \approx T_{interval} + T_{proc}$$

where $T_{interval}$ is the schedule interval and $T_{proc}$ is the processing time. For the job to be sustainable, $T_{proc}$ must be comfortably smaller than $T_{interval}$. If $V_{interval}$ is the data volume per interval and $\theta$ is the sustained processing throughput, the requirement is:

$$\theta \ge \frac{V_{interval}}{T_{proc,target}}$$

#### Streaming Concepts

- **Event time versus processing time:** Event time is when the measurement occurred at the device; processing time is when the pipeline handles it. Analytics should use event time.
- **Window:** A bounded grouping of events by time (tumbling, sliding, or session windows).
- **Watermark:** A moving threshold, derived from the maximum event time seen minus an allowed lateness, below which windows are considered complete and state can be released. Events later than the watermark may be dropped or handled separately.
- **Checkpoint:** Persisted progress and state that allow a streaming job to resume after failure.

**Example:** A Spark Structured Streaming job that reads telemetry from Kafka, applies a watermark, and writes one-minute aggregates. It requires the Spark Kafka connector package, and API details vary by Spark version.

```python
from pyspark.sql import SparkSession, functions as F, types as T

spark = SparkSession.builder.appName("telemetry-stream").getOrCreate()

schema = T.StructType([
    T.StructField("asset_id", T.StringType()),
    T.StructField("tag",      T.StringType()),
    T.StructField("value",    T.DoubleType()),
    T.StructField("unit",     T.StringType()),
    T.StructField("ts",       T.StringType()),
    T.StructField("quality",  T.StringType()),
])

parsed = (spark.readStream.format("kafka")
    .option("kafka.bootstrap.servers", "broker:9092")
    .option("subscribe", "plant.telemetry")
    .option("startingOffsets", "latest")
    .load()
    .select(F.from_json(F.col("value").cast("string"), schema).alias("j"))
    .select("j.*")
    .withColumn("event_ts", F.to_timestamp("ts"))
    .filter((F.col("quality") == "good") & F.col("event_ts").isNotNull()))

agg = (parsed
    .withWatermark("event_ts", "10 minutes")
    .groupBy(F.window("event_ts", "1 minute"), "asset_id", "tag")
    .agg(F.avg("value").alias("mean"),
         F.min("value").alias("min"),
         F.max("value").alias("max"),
         F.count("*").alias("n")))

out = agg.select(F.col("window.start").alias("window_start"),
                 F.col("window.end").alias("window_end"),
                 "asset_id", "tag", "mean", "min", "max", "n")

(out.writeStream
    .format("parquet")
    .outputMode("append")      # with a watermark, a window is emitted once it is finalized
    .option("path", "s3a://plant-lake/silver/telemetry_1min")
    .option("checkpointLocation", "s3a://plant-lake/_chk/telemetry_1min")
    .trigger(processingTime="30 seconds")
    .start())
```

#### Lambda and Kappa Architectures

A **Lambda architecture** runs a batch path (accurate, high-latency) and a speed path (approximate, low-latency) in parallel and merges their results. A **Kappa architecture** uses a single streaming path over a replayable log and reprocesses by replaying the log. Modern lakehouse platforms that support unified batch and streaming over the same tables reduce the need for two separate code paths, though [Inference] the practical benefit depends on the engine and workload.

```mermaid
flowchart TB
    subgraph LAMBDA["Lambda"]
        LS["Sources"] --> LB["Batch path: accurate, delayed"]
        LS --> LF["Speed path: fast, approximate"]
        LB --> LV["Serving view merges both"]
        LF --> LV
    end
    subgraph KAPPA["Kappa"]
        KS["Sources"] --> KL[("Replayable log")]
        KL --> KP["Single streaming path"]
        KP --> KV["Serving tables"]
        KL -. "replay to reprocess" .-> KP
    end
```

### Orchestration

An **orchestrator** schedules tasks, enforces dependencies, retries failures, and exposes run state. Pipelines are typically modeled as a **Directed Acyclic Graph (DAG)** of tasks.

| Trigger Type | Description | Example |
| --- | --- | --- |
| **Time-based** | Run at fixed intervals | Hourly telemetry rollup |
| **Data-aware / event-driven** | Run when upstream data arrives or a dataset updates | Start Silver build after Bronze file lands |
| **Sensor/poll-based** | Wait on an external condition | Wait for MES export file |
| **Manual / backfill** | Operator-initiated reprocessing of date ranges | Recompute last month after a logic fix |

```mermaid
flowchart LR
    A["extract_window"] --> B["load_bronze"]
    B --> C["validate"]
    C --> D["transform_silver"]
    D --> E["build_gold"]
    E --> F["publish_freshness_metric"]
    C -. "validation fails" .-> Q["quarantine_and_alert"]
```

**Example:** An hourly Airflow DAG using the TaskFlow API. Import paths and parameter names vary between Airflow versions (for example, Airflow 3 moves several decorators into `airflow.sdk`), so verify against the installed version.

```python
from datetime import datetime, timedelta
from airflow.decorators import dag, task

default_args = {
    "owner": "data-eng",
    "retries": 3,
    "retry_delay": timedelta(minutes=5),
}

@dag(
    dag_id="telemetry_elt",
    schedule="@hourly",
    start_date=datetime(2026, 1, 1),
    catchup=True,            # allow backfill of missed intervals
    max_active_runs=1,       # avoid overlapping runs competing for the same partitions
    default_args=default_args,
    tags=["cps", "telemetry"],
)
def telemetry_elt():

    @task
    def extract(data_interval_start=None, data_interval_end=None) -> str:
        # Pull exactly the window [start, end); the result is deterministic per interval
        return f"s3://plant-lake/bronze/telemetry/hour={data_interval_start:%Y%m%d%H}/"

    @task
    def validate(path: str) -> str:
        # Row-count, null-rate, and range checks; raise to fail the run and trigger alerts
        return path

    @task
    def transform_silver(path: str) -> str:
        # Idempotent MERGE or partition overwrite
        return "silver.telemetry"

    @task
    def build_gold(table: str) -> None:
        # Recompute affected hourly KPIs
        pass

    build_gold(transform_silver(validate(extract())))

telemetry_elt()
```

Key orchestration practices:

- Parameterize every task by its **data interval**, not by "now", so reruns and backfills reproduce the same result.
- Keep tasks small and idempotent so that a failed task can be retried in isolation.
- Set retries with backoff for transient failures, and fail fast on validation errors.
- Limit concurrency per table to prevent conflicting writes.
- Alert on SLA misses and freshness breaches, not only on task failures.

### Data Quality and Validation

Validation belongs between layers, so that bad data is stopped or quarantined before it contaminates downstream tables.

| Check | Example Rule | Action on Failure |
| --- | --- | --- |
| **Completeness** | Expected sample count per minute for a critical asset | Alert; flag gap |
| **Validity (range)** | Temperature within $-50 \le T \le 1500\,^\circ C$ | Reject row to quarantine |
| **Uniqueness** | No duplicate `(asset_id, tag, event_ts)` | Deduplicate or fail |
| **Timeliness** | Newest event not older than a threshold | Alert on staleness |
| **Consistency** | One standard unit per tag | Convert or reject |
| **Referential integrity** | Every `asset_id` exists in the asset dimension | Route to quarantine; alert data steward |
| **Schema conformance** | Expected columns and types | Fail or evolve under contract |
| **Distribution drift** | Sudden shift in mean or null rate | Alert for review |

The **quarantine** (dead-letter) pattern writes rejected records, with a reject reason and original payload, to a separate table so that they can be inspected, corrected, and replayed instead of silently dropped.

**Example:** A lightweight pytest unit test for the counter rollover transform.

```python
import pandas as pd
from transforms import counter_delta

def test_counter_delta_handles_rollover():
    s = pd.Series([65530, 65535, 4])          # wraps from 65535 to 0, then counts to 4
    d = counter_delta(s, modulus=65536)
    assert d.iloc[1:].tolist() == [5, 5]
```

Testing layers for pipelines:

| Test Type | Scope |
| --- | --- |
| **Unit tests** | Pure transformation functions on small synthetic frames |
| **Data tests** | Assertions on real tables (uniqueness, not-null, accepted ranges) |
| **Contract tests** | Producer and consumer agree on schema and semantics |
| **Integration tests** | Run the pipeline end to end on a sample dataset |
| **Regression tests** | Compare outputs before and after a logic change on fixed inputs |

### Reprocessing, Backfill, and Schema Evolution

**Backfill and reprocessing:**

- With ELT and immutable Bronze data, a transformation bug is corrected by fixing the logic and recomputing Silver and Gold for the affected time range.
- Late data is handled by selecting on arrival time, upserting on keys, and recomputing the affected aggregates (for example, the hourly KPI rows touched by a late batch).
- With pure ETL that discards raw data, correction requires re-extraction from sources, which may no longer hold the original data (for example, historian retention limits).

**Schema evolution:**

| Change | Typical Handling |
| --- | --- |
| Add a column | Usually safe; consumers ignore unknown fields |
| Rename a column | Treat as add plus deprecate; dual-publish during migration |
| Change a type | Breaking; version the dataset or the schema |
| Remove a column | Breaking; deprecate with notice |
| New tag or sensor | Narrow (one row per asset, tag, timestamp, value) layouts absorb it with no schema change |

A **data contract** is a formal, versioned agreement between data producers and consumers about schema, semantics, freshness, and quality. Contracts turn silent breakage into explicit change management.

### Performance Optimization

| Technique | Benefit |
| --- | --- |
| **Columnar formats (Parquet, ORC) with compression** | Smaller storage; column pruning |
| **Partitioning by event date (and site if useful)** | Partition pruning; targeted reprocessing |
| **Avoiding high-cardinality partition keys** | Prevents the small-file problem |
| **File compaction** | Fewer, larger files; lower listing and read overhead |
| **Predicate and projection pushdown** | Read only needed rows and columns |
| **Incremental processing** | Process only new or changed data |
| **Broadcast joins for small dimensions** | Avoids shuffling large tables for asset-dimension joins |
| **Report-by-exception at the edge** | Reduces ingest volume |
| **Downsampling for long-term retention** | Lower storage cost; retain raw data in cold storage if needed |
| **Pre-aggregated Gold tables** | Fast dashboards |

The approximate number of files written per partition per day by a streaming writer is:

$$N_{files} = \frac{86400}{T_{flush}} \cdot P$$

where $T_{flush}$ is the write interval in seconds and $P$ is the number of parallel writers. With a 10-second interval and 8 writers, this is 69,120 files per day for one table, which motivates periodic compaction. [Inference] Target file sizes in the range of roughly 128 MB to 1 GB are common, but the optimum varies by engine and workload.

### Observability, Lineage, and Reliability

| Signal | What It Reveals |
| --- | --- |
| **Freshness** | Time since the newest event in each table |
| **Volume** | Row counts per run compared with expected baselines |
| **Latency** | End-to-end delay from event time to availability |
| **Failure rate** | Task failures, retries, and dead-letter volume |
| **Schema drift** | Unexpected column or type changes |
| **Data quality scores** | Null rates, range violations, duplicate rates |
| **Cost** | Compute and storage consumption per pipeline |

End-to-end latency decomposes into stage delays:

$$L_{e2e} = L_{edge} + L_{transport} + L_{load} + L_{transform} + L_{queue}$$

Monitoring each term separately isolates the stage responsible for a freshness breach.

**Lineage** records which sources and transformations produced each table, which supports audits, impact analysis, and debugging. Open specifications such as OpenLineage define common lineage event formats, and support varies by tool.

Reliability practices:

- Buffer at the edge (store-and-forward) so network outages do not lose data.
- Use durable queues or logs between stages to decouple producer and consumer rates.
- Apply backpressure handling so that bursts do not overwhelm downstream systems.
- Keep runbooks for common failures (stuck consumer, schema break, late bulk delivery).

### Security and OT/IT Considerations

| Area | Practice |
| --- | --- |
| **Network segmentation** | Place ingestion components in a DMZ between OT and IT networks, following zone-and-conduit principles (for example IEC 62443) |
| **Connection direction** | Prefer outbound-only connections from OT to IT, so no inbound path into control networks is required |
| **Least privilege** | Separate credentials for ingestion (write to raw), transformation (read raw, write curated), and consumption (read curated) |
| **Secrets** | Keep credentials in a secrets manager, not in code or DAG files |
| **Encryption** | TLS in transit; platform-managed keys at rest |
| **Sensitive fields** | Mask or tokenize operator identities, proprietary recipes, and customer data, either before loading (ETL style) or through column-level controls after landing (ELT style) |
| **Auditability** | Log pipeline runs and data access |
| **Read-only extraction** | Extract connectors should not hold write permissions on production systems |

Reverse ETL and any write-back path toward operational systems deserve extra caution. Results from analytics may inform maintenance or scheduling systems, but closed-loop and safety-critical control remains in PLCs and safety controllers. Treat any pipeline-originated command as advisory, validated, and authorized at the edge.

### Tooling Landscape

[Inference] Product capabilities change quickly, so verify features and versions against current documentation before selecting tools.

| Function | Example Tools |
| --- | --- |
| **Edge collection and light transform** | Node-RED, Telegraf, Ignition Edge, HighByte Intelligence Hub, custom services |
| **Messaging / streaming transport** | MQTT brokers, Apache Kafka |
| **Log-based CDC** | Debezium |
| **Batch and streaming processing** | Apache Spark, Apache Flink, Kafka Streams |
| **Orchestration** | Apache Airflow, Dagster, Prefect |
| **SQL transformation frameworks** | dbt, SQLMesh |
| **Dataflow routing** | Apache NiFi, Kafka Connect |
| **Managed connectors** | Airbyte and commercial ELT services |
| **Storage / table formats** | Parquet, Delta Lake, Apache Iceberg, Apache Hudi |
| **Data quality** | Great Expectations, Soda, Deequ |
| **Lineage / metadata** | OpenLineage, data catalogs |

### Choosing Between ETL and ELT

| Situation | Suggested Direction |
| --- | --- |
| Strict regulatory rules prohibit raw sensitive data in the target | ETL (or ETLT with masking before load) |
| Target system has limited compute or is a fixed-schema operational database | ETL |
| Large volumes of varied data, exploratory analytics, and machine learning | ELT on a lakehouse or cloud warehouse |
| Need to reprocess history after fixing logic | ELT with immutable raw layer |
| Bandwidth-constrained plant sites | ETLT: contextualize and filter at the edge, then ELT in the platform |
| Real-time alerting on streams | Streaming pipeline with windowed transformations |
| Hard real-time control loops | Not a pipeline role; keep in controllers and edge systems |

[Inference] In practice, most industrial platforms combine the approaches, so the decision is usually *where each transformation belongs* rather than a single global choice.

### Worked End-to-End Example

**Example:** Predictive maintenance feed for a packaging line.

1. **Edge:** An edge gateway reads vibration and temperature from sensors using OPC UA, scales raw counts to engineering units, tags each value with the asset path (for example `site/area/line1/filler`), applies a deadband, and publishes JSON messages with value, unit, UTC timestamp, and quality to a broker. It buffers locally during outages.
2. **Extract and load (Bronze):** A consumer subscribes to the broker and appends raw messages, plus `ingested_at` and source metadata, to a Bronze table partitioned by event date.
3. **Transform (Silver):** An hourly job parses and types fields, rejects bad-quality or implausible values to a quarantine table, converts units, deduplicates on `(asset_id, tag, event_ts)`, and upserts into Silver.
4. **Transform (Gold):** The job resamples vibration to one-minute RMS, joins to the asset dimension, derives run-state and counts from the PLC counter (handling rollover), and computes hourly OEE.
5. **Serve:** Dashboards read Gold; an ML job reads Silver features to train a failure-prediction model; a scoring job writes risk scores back to the maintenance system as work-order recommendations (reverse ETL), subject to human approval.
6. **Operate:** The orchestrator monitors freshness and row counts, alerts on quarantine spikes, and supports backfill by date interval.

**Output** (illustrative Gold row):



```
asset_id | hour_ts              | availability | performance | quality | oee
filler01 | 2026-10-06T08:00:00Z | 0.900        | 0.926       | 0.980   | 0.817
```

### Common Pitfalls

- **Transforming at the edge without keeping raw data:** A later logic fix becomes impossible without re-extraction.
- **Appending blindly:** Retries and overlaps create duplicates, so use keys, deterministic paths, or merges.
- **Using processing time as event time:** Late or buffered data distorts aggregates and ML labels.
- **Incremental extraction on a non-monotonic column:** Late commits and clock skew cause silent data loss; use an overlap and an arrival-time watermark.
- **Ignoring deletes:** Watermark extraction cannot see hard deletes, so use CDC or periodic reconciliation where deletes matter.
- **Counter rollover versus reset confusion:** Incorrect handling produces large false production counts.
- **Dropping rejects silently:** Without a quarantine table, data quality problems stay invisible.
- **Over-partitioning:** High-cardinality keys create millions of tiny files and slow queries.
- **Scheduling by "now":** Non-parameterized jobs cannot be rerun or backfilled reliably.
- **No schema contract:** Firmware or tag changes break downstream jobs without warning.
- **Landing sensitive raw data without controls:** ELT requires column-level security and masking policies.
- **Unmonitored freshness:** A pipeline can succeed technically while delivering stale or empty data.
- **Routing control actions through analytics pipelines:** Control and safety functions must stay in deterministic control systems.

**Key Points**

- **ETL** transforms data before loading into the target; **ELT** loads raw data first and transforms inside a scalable platform; **ETLT** combines light edge transformation with in-platform modeling.
- ELT with an immutable raw layer (Bronze) enables replay, auditing, and ML on raw data, while ETL offers early filtering and masking.
- Extraction patterns include full snapshot, watermark-incremental, log-based CDC, stream subscription, file drop, and API polling, each with distinct trade-offs.
- Industrial transforms must handle **timestamp normalization, unit conversion, counter rollover, spike and flatline detection, deduplication, and contextualization**.
- **Idempotency** (deterministic outputs, keyed merges, partition overwrite) is the foundation of safe retries and backfills; delivery guarantees depend on the source, engine, and sink.
- Use **event time**, **watermarks**, and **arrival-time incremental selection** to tolerate late and out-of-order data.
- **Orchestration** by data interval, with retries, concurrency limits, and SLA alerts, makes pipelines reproducible.
- **Validation, quarantine, lineage, and freshness monitoring** keep pipelines trustworthy.
- **Security** relies on segmentation, outbound-only OT connections, least privilege, and masking of sensitive fields.
- Real-time control and safety functions remain at the edge and in controllers, not in analytical pipelines.

**Conclusion**

ETL and ELT are two answers to a single question: where should data be shaped, and when? ETL front-loads transformation to protect and curate the target, while ELT preserves raw data and uses the target's elastic compute to transform it, which supports reprocessing, exploration, and machine learning. Industrial environments typically combine both through a hybrid ETLT design, with lightweight contextualization at the edge and layered, replayable modeling in the platform. Whatever the pattern, reliable CPS data pipelines depend on the same disciplines: idempotent loads, event-time awareness, explicit validation and quarantine, parameterized orchestration, observability, and a secure OT/IT boundary.

**Related Topics**

- Change Data Capture internals and log-based replication
- Streaming engines (Apache Flink, Spark Structured Streaming, Kafka Streams) and stateful processing
- Windowing semantics, watermarks, and late-data handling strategies
- Data lakehouse table formats (Delta Lake, Apache Iceberg, Apache Hudi) and table maintenance
- Medallion architecture design and data modeling for time series
- Orchestration frameworks (Airflow, Dagster, Prefect) and data-aware scheduling
- SQL transformation frameworks and analytics engineering workflows
- Data quality frameworks (Great Expectations, Soda, Deequ) and data contracts
- Lineage and metadata standards (OpenLineage) and data catalogs
- Edge data collection, OPC UA, MQTT, and store-and-forward design
- Time-series feature engineering for predictive maintenance
- OEE and manufacturing KPI modeling (ISA-95 aligned)
- Pipeline CI/CD, testing strategies, and infrastructure as code
- OT/IT security architecture (IEC 62443, DMZ patterns)
- Cost optimization (FinOps) for data pipelines
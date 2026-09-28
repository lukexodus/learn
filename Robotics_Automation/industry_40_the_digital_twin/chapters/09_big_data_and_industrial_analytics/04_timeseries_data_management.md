## Time-Series Data Management


### Overview

Time-series data — sequential values indexed by timestamp — is the dominant data shape in industrial environments, originating from sensors, PLCs, and control systems. Managing it effectively requires specialized storage engines, compression techniques, and query patterns distinct from general-purpose relational databases, due to the append-heavy, high-cardinality, and temporally ordered nature of the workload.

### Characteristics of Time-Series Workloads

**Key Points**

- **Write-heavy, append-only**: New data points arrive continuously and are rarely updated after ingestion
- **Time-ordered access**: Queries almost always filter or aggregate by time range
- **High cardinality**: Thousands to millions of unique tag/sensor identifiers, each producing its own series
- **Downsampling-friendly**: Older data is commonly aggregated (rolled up) to save space while recent data retains full resolution
- **Regular or quasi-regular intervals**: Many industrial tags sample at fixed rates, enabling gap detection and interpolation

### Time-Series Database Architecture

```mermaid
flowchart TD
    A[Ingestion API/Protocol] --> B[Write-Ahead Log]
    B --> C[In-Memory Buffer]
    C --> D[Compression Engine]
    D --> E[(Columnar/Chunked Storage)]
    E --> F[Retention Policy Engine]
    F --> G[Downsampled/Rolled-Up Storage]
    E --> H[Query Engine]
    G --> H
    H --> I[Dashboards/Alerts/API]
```

Time-series databases (InfluxDB, TimescaleDB, Prometheus, AWS Timestream, OSIsoft PI) typically organize data by partitioning storage into time-based chunks and indexing on tag/series identifiers plus timestamp, allowing queries scoped to a time range to skip irrelevant chunks entirely.

### Data Model

**Key Points**

- **Measurement/metric**: The name of the thing being measured (e.g., `temperature`, `vibration_rms`)
- **Tags**: Indexed, low-cardinality metadata used for filtering (e.g., `line=3`, `machine=motor7`)
- **Fields**: The actual numeric/string values recorded (e.g., `value=78.4`)
- **Timestamp**: The point in time the reading corresponds to

**Example**



```
measurement: motor_temperature
tags: {plant: "A", line: "3", asset: "motor7"}
fields: {value: 78.4, quality: "good"}
timestamp: 2026-09-25T14:32:01.500Z
```

This tag/field separation matters for query performance: tags are indexed and used for `WHERE` clause filtering, while fields are the raw values retrieved and aggregated, so misclassifying a high-cardinality identifier as a field instead of a tag (or vice versa) can significantly degrade query or write performance depending on the engine.

### Compression Techniques

Time-series databases achieve high compression ratios by exploiting the predictable structure of sequential numeric data:

| Technique | Mechanism | Typical Use |
| --- | --- | --- |
| Delta encoding | Store differences between consecutive values instead of absolute values | Slowly changing values |
| Delta-of-delta | Store second-order differences, effective for near-constant sample intervals | Regularly sampled tags |
| Gorilla compression | XOR-based encoding for floating-point values, bit-packing based on leading/trailing zero patterns | High-frequency float sensor data |
| Swinging door / boxcar-backslash | Discard points within a configured deadband of a linear trend | Process historians |
| Run-length encoding | Collapse repeated identical values into a count | Discrete/digital signals |

**Example**

Swinging-door retention decision for a new point relative to the last stored point and current trend line:

$$|v_{actual}(t) - v_{trend}(t)| > \delta \implies \text{store point, reset trend}$$

### Downsampling and Retention Policies

**Key Points**

- Raw, full-resolution data is retained for a limited window (e.g., 30 days) due to storage cost
- Continuous aggregation jobs compute rollups (1-minute, 1-hour, 1-day averages/min/max) for long-term retention
- Retention policies define automatic expiration of raw data once rollups are computed and validated
- This tiered approach balances query fidelity for recent operational analysis against cost efficiency for long-term trend analysis

```mermaid
flowchart LR
    A[Raw Data
Full resolution, 30 days] -->|Continuous Aggregate| B[1-min Rollup
1 year]
    B -->|Continuous Aggregate| C[1-hour Rollup
5 years]
    C -->|Continuous Aggregate| D[1-day Rollup
Indefinite]
```

**Example**

TimescaleDB continuous aggregate for hourly rollups:

```sql
CREATE MATERIALIZED VIEW motor_temp_hourly
WITH (timescaledb.continuous) AS
SELECT
  time_bucket('1 hour', timestamp) AS bucket,
  asset_id,
  AVG(value) AS avg_temp,
  MAX(value) AS max_temp,
  MIN(value) AS min_temp
FROM motor_temperature
GROUP BY bucket, asset_id;
```

### Handling Irregular Sampling and Gaps

Industrial sensors do not always sample at perfectly regular intervals due to network jitter, edge buffering delays, or exception-based reporting (deadband filtering that only forwards changed values). Common handling strategies:

- **Forward-fill / last-observation-carried-forward**: Assume the last known value persists until a new reading arrives — appropriate for slowly changing physical quantities
- **Linear interpolation**: Estimate intermediate values between known points — appropriate when trend continuity is a reasonable physical assumption
- **Gap flagging**: Explicitly mark periods of missing data rather than silently interpolating, preserving veracity for downstream models

The correct strategy is domain-dependent: forward-filling a discrete machine state (running/stopped) is generally invalid, since the last known state may not hold throughout a gap, whereas forward-filling or interpolating a continuous physical quantity (temperature) is often reasonable within a bounded gap duration.

### Query Patterns

**Example**

Typical time-series query shapes:

```sql
-- Time-range trend query
SELECT time_bucket('5m', ts), AVG(value)
FROM sensor_data
WHERE asset_id = 'motor7' AND ts BETWEEN '2026-09-25' AND '2026-09-26'
GROUP BY 1 ORDER BY 1;

-- Latest value per tag (common for dashboards)
SELECT DISTINCT ON (asset_id) asset_id, value, ts
FROM sensor_data
ORDER BY asset_id, ts DESC;

-- Anomaly window query
SELECT ts, value FROM sensor_data
WHERE asset_id = 'motor7' AND value > 85.0
ORDER BY ts;
```

### Time-Series Databases vs. General-Purpose Relational Databases

| Aspect | Time-Series DB | General RDBMS |
| --- | --- | --- |
| Write pattern | Append-heavy, rarely updated | Mixed read/write/update |
| Indexing | Time + tag-optimized | General-purpose B-tree/hash |
| Compression | Specialized (Gorilla, delta) | General-purpose |
| Retention/downsampling | Native support | Requires manual implementation |
| Cardinality handling | Optimized for high tag cardinality | Can degrade with very high cardinality |

### Integration with the Digital Twin

A digital twin's real-time state layer is typically backed by a time-series store for historical playback and trend analysis, while the twin's live state cache holds only the most recent value per tag (often in-memory or a fast key-value store) to avoid querying the full time-series engine for every real-time state read. Historical queries against the twin (e.g., "replay this asset's behavior over the last failure event") are served by the time-series database's range-query capability.

### Common Pitfalls

- Storing high-cardinality identifiers as fields instead of tags (or vice versa), degrading indexing efficiency depending on the specific database engine's data model
- Retaining full-resolution raw data indefinitely without a downsampling strategy, leading to unsustainable storage growth
- Applying a single gap-filling strategy (e.g., blanket forward-fill) uniformly across both continuous and discrete signal types
- Ignoring clock synchronization across distributed data sources, producing misleading cross-asset correlation results

**Related Topics**

- Gorilla and delta-of-delta compression algorithms
- Continuous aggregation and materialized views for rollups
- OPC UA historical access (HDA) for time-series queries
- Process historian compression (swinging door algorithm)
- Anomaly detection on time-series sensor data
- Digital twin state synchronization and temporal drift
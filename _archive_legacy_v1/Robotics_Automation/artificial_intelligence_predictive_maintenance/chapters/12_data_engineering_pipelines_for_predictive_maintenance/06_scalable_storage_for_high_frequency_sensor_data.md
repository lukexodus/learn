## Scalable Storage for High Frequency Sensor Data


### Overview

Scalable storage for high-frequency sensor data addresses the specific technical challenges of persisting, organizing, and efficiently retrieving vibration and other condition-monitoring signals sampled at rates commonly in the 10–100 kHz range per channel, across potentially large fleets of monitored assets. Unlike typical business time-series data (e.g., hourly sales figures), high-frequency waveform data generates extremely large data volumes even for a single sensor over a short period, requiring deliberate choices around file formats, compression, database technology, and storage tiering to remain both queryable and cost-effective at scale.

### Motivation: The Scale of High-Frequency Vibration Data

A single vibration channel sampled at 25.6 kHz, recorded continuously, generates approximately 2.2 billion samples per day. At common data widths (e.g., 4 bytes per sample for 32-bit floating point), this is roughly 8.8 GB per day, per channel, uncompressed. A modest fleet of assets — each with several accelerometer channels — can rapidly accumulate into the terabyte range monthly, well before considering multi-year retention or a larger fleet. This scale motivates storage architecture decisions fundamentally different from those used for lower-frequency operational or business data:

- Standard row-oriented relational databases are generally poorly suited to storing and querying such high-volume, append-heavy time-series data directly.
- Storage cost, not just query performance, becomes a first-order architectural concern.
- Compression efficiency and file format choice have an outsized impact on both storage cost and query/reprocessing performance.

### Storage Technology Categories

```mermaid
flowchart TD
    A[High-Frequency Sensor Data] --> B{Storage Technology Choice}
    B --> C[Time-Series Databases]
    B --> D[Object Storage with Columnar Files]
    B --> E[Specialized Binary Waveform Formats]
    C --> F[Downsampled / Feature Data, Recent Raw Data]
    D --> G[Bulk Raw Waveform Archival]
    E --> H[Instrument-Native or Domain-Specific Storage]
    F --> I[Query and Dashboard Layer]
    G --> I
    H --> I
```

#### Time-Series Databases (TSDBs)

Purpose-built time-series databases are optimized for time-ordered, append-heavy data with efficient time-range queries and often built-in downsampling/retention policies:

| Database | Notable Characteristics |
| --- | --- |
| InfluxDB | Widely used TSDB with a query language tailored to time-series operations; supports retention policies and continuous downsampling queries |
| TimescaleDB | Built as a PostgreSQL extension, providing full SQL compatibility alongside time-series-optimized storage (via automatic partitioning into "chunks") |
| Apache Druid | Column-oriented, designed for both real-time ingestion and fast OLAP-style aggregation queries at scale |
| Amazon Timestream / Azure Time Series Insights | Managed cloud-native time-series database offerings with automated tiering between recent (hot) and historical (cold) storage |

[Inference] Purpose-built TSDBs are generally well suited to storing derived condition-indicator features (RMS, kurtosis, envelope peak amplitude) computed at a much lower rate than the raw waveform itself, since these engines are optimized for time-range queries and aggregation over comparatively modest data volumes, but they are less commonly used to store the full raw high-frequency waveform directly due to the sheer sample-level volume involved.

#### Object Storage with Columnar File Formats

For raw waveform data, object storage (Amazon S3, Azure Blob Storage, Google Cloud Storage, or on-premises MinIO/HDFS) combined with efficient file formats is generally the more scalable and cost-effective approach:

- **Apache Parquet**: A columnar storage format supporting efficient compression and predicate pushdown (skipping irrelevant data during queries); widely used as the standard format for data lake storage of both structured and semi-structured/time-series data.
- **Apache ORC (Optimized Row Columnar)**: Similar in purpose to Parquet, with somewhat different internal indexing and compression trade-offs; more common within Hadoop/Hive-centric ecosystems.
- **HDF5 (Hierarchical Data Format)**: A format historically common in scientific and engineering domains (including vibration and signal analysis instrumentation) for storing large, structured multi-dimensional array data, sometimes used for raw waveform storage prior to or alongside conversion into more data-lake-native formats such as Parquet.

### Compression Considerations

**Key Points**

- **General-purpose compression codecs** (Snappy, Zstandard/zstd, Gzip) are commonly applied within columnar file formats; Zstandard often provides a favorable balance of compression ratio and decompression speed for large-scale analytical workloads.
- **Specialized time-series compression algorithms**, such as delta encoding (storing differences between successive values) and Gorilla-style compression (originally developed by Facebook/Meta for time-series monitoring data), can achieve significantly higher compression ratios for smoothly varying or slowly changing signals than general-purpose codecs, though their effectiveness on genuinely high-frequency, noise-rich vibration waveforms specifically depends on the signal's own characteristics.
- [Inference] Because raw vibration signals often contain substantial genuine high-frequency content (rather than smooth, slowly varying trends), compression ratios achievable on raw waveform data are typically more modest than those achieved on smoother business or environmental time-series data, making storage-volume reduction strategies beyond compression alone (such as tiered retention) particularly important.

### Storage Tiering Strategy

Given the cost implications of retaining full-resolution high-frequency data indefinitely, a tiered storage strategy is commonly employed:

| Tier | Typical Retention | Storage Medium | Access Pattern |
| --- | --- | --- | --- |
| Hot | Days to a few weeks | High-performance object storage or local NVMe/SSD | Frequent, low-latency access for active monitoring and recent-fault investigation |
| Warm | Weeks to months | Standard object storage tier | Occasional access for trend analysis and recent historical comparison |
| Cold | Months to years | Archival object storage tier (e.g., S3 Glacier, Azure Archive Storage) | Rare access, primarily for algorithm reprocessing, audits, or long-term trend studies; typically higher retrieval latency and cost |
| Downsampled/Aggregated | Indefinite | Time-series database or data warehouse | Long-term trend queries at reduced resolution, without needing to retrieve full-resolution archival data |

This tiering strategy typically pairs full-resolution raw retention only for a limited recent window with indefinite retention of downsampled or feature-extracted summaries, balancing the flexibility of raw-data reprocessing against long-term storage cost.

### Partitioning and File Organization

Efficient querying of large-scale sensor archives depends heavily on partition design:

- **Time-based partitioning**: Organizing files by date/hour, enabling query engines to prune irrelevant time ranges without scanning the full dataset.
- **Asset/sensor-based partitioning**: Further subdividing by asset ID or sensor ID, since most PdM queries target a specific asset or small group of assets rather than the entire fleet simultaneously.
- **File size considerations**: Extremely small files (from overly granular partitioning) create excessive metadata overhead and slow distributed query performance; extremely large files reduce parallelism and can force unnecessary data scanning. [Inference] A commonly cited general guideline in data-lake design is to target file sizes in the range of roughly 100 MB to a few GB, balancing per-file overhead against effective parallel processing, though the ideal size depends on the specific query engine and workload.

### Practical Implementation Sketch (Writing Partitioned Parquet Waveform Data)

```python
import pandas as pd
import numpy as np
import pyarrow as pa
import pyarrow.parquet as pq

def write_waveform_partition(waveform_df, base_path):
    """
    Write raw waveform data to a partitioned Parquet dataset,
    partitioned by asset_id and date for efficient downstream querying.
    """
    waveform_df = waveform_df.copy()
    waveform_df['date'] = pd.to_datetime(waveform_df['timestamp']).dt.date

    table = pa.Table.from_pandas(waveform_df)

    pq.write_to_dataset(
        table,
        root_path=base_path,
        partition_cols=['asset_id', 'date'],
        compression='zstd'
    )

def read_waveform_range(base_path, asset_id, start_date, end_date):
    """
    Efficiently read only the relevant partitions for a given
    asset and date range, leveraging partition pruning.
    """
    import pyarrow.dataset as ds

    dataset = ds.dataset(base_path, format='parquet', partitioning='hive')
    filter_expr = (
        (ds.field('asset_id') == asset_id) &
        (ds.field('date') >= start_date) &
        (ds.field('date') <= end_date)
    )
    result_table = dataset.to_table(filter=filter_expr)
    return result_table.to_pandas()

# Example usage
# write_waveform_partition(raw_waveform_df, 's3://pdm-data-lake/bronze/vibration/')
# subset = read_waveform_range(
#     's3://pdm-data-lake/bronze/vibration/',
#     asset_id='pump_042', start_date='2026-09-01', end_date='2026-09-07'
# )
```

### Downsampling and Aggregation Strategies

To reduce long-term storage burden while preserving diagnostic value, several downsampling approaches are commonly applied to raw waveform archives before cold-tier transition:

- **Statistical summarization**: Reducing each raw waveform window to a small set of engineered features (RMS, peak, kurtosis, envelope spectrum peak amplitudes) rather than retaining every raw sample long-term.
- **Reduced sample-rate retention**: Storing a decimated (lower sampling rate) version of the waveform for long-term trend visualization, while discarding or archiving the full-resolution version.
- **Event-triggered full-resolution retention**: Retaining full-resolution raw data only around detected anomalies or alerts, while more aggressively downsampling or discarding routine "normal condition" raw data — a common cost-optimization pattern, though it requires care to avoid inadvertently discarding data that might later prove relevant to a slowly developing fault not yet flagged as anomalous.

### Applications in Predictive Maintenance

- **Enabling historical algorithm reprocessing**: Sufficiently retained raw waveform archives allow retroactive application of newly developed diagnostic techniques (e.g., a refined envelope analysis band-selection method) across historical operating periods.
- **Supporting root cause investigations**: When a failure occurs, engineers often need access to full-resolution raw waveform data from the period immediately preceding the failure, motivating adequate hot/warm tier retention windows.
- **Feeding ML training pipelines at scale**: Efficient partitioned, columnar storage of both raw waveforms and engineered features enables scalable, parallel data loading for training fault-classification and RUL models across large historical datasets.
- **Cost-effective long-term fleet monitoring**: Tiered storage and downsampling strategies make continuous, long-term monitoring of large asset fleets economically sustainable, compared to naively retaining all raw data at full resolution indefinitely.

### Limitations and Trade-offs

- Aggressive downsampling or short retention windows for full-resolution raw data can permanently limit the ability to apply newly developed diagnostic algorithms retroactively to older data.
- Specialized time-series compression techniques that work well on smooth, slowly varying signals may provide limited benefit on genuinely high-frequency, noise-rich vibration data, meaning storage volume reduction often depends more on tiering and downsampling strategy than on compression algorithm choice alone.
- Overly fine-grained partitioning schemes can degrade distributed query performance through excessive small-file metadata overhead, while overly coarse partitioning can force unnecessary full-partition scans for narrowly targeted queries.
- [Inference] The appropriate balance between storage cost minimization and data retention flexibility is deployment-specific, generally depending on how frequently new diagnostic algorithms are expected to be developed and how significant the cost of a missed historical reprocessing opportunity would be relative to ongoing storage expense.

### Next Steps

- Time-Series Database Selection and Query Optimization (InfluxDB, TimescaleDB, Druid)
- Data Lake and Data Warehouse Design for PdM — Medallion Architecture Integration
- Compression Algorithm Trade-offs for Vibration Waveform Data
- Event-Triggered Data Retention Policies for Cost-Optimized Fleet Monitoring
- Data Versioning and Lineage Tracking for Reprocessed Historical Archives
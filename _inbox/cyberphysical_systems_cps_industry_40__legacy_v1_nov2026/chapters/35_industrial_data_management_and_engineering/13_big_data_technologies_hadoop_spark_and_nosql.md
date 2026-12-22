## Big Data Technologies: Hadoop, Spark, and NoSQL


### Overview

**Key Points**

- **Big data technologies** are distributed storage and processing systems designed for data whose volume, velocity, or variety exceeds what a single server or a conventional relational database can handle economically. In Cyber-Physical Systems (CPS) and Industry 4.0, the sources are sensors, PLCs, CNC and robot controllers, vision systems, MES/ERP records, logs, and digital-twin simulations.
- **Hadoop** is an ecosystem for distributed storage (HDFS), resource management (YARN), and batch processing (MapReduce), with surrounding tools such as Hive, HBase, Kafka, and Oozie/Airflow.
- **Apache Spark** is a distributed, in-memory-capable compute engine for batch, SQL, streaming, machine learning, and graph workloads. It commonly replaces MapReduce as the compute layer while still reading from HDFS or object storage.
- **NoSQL** databases trade some relational guarantees for horizontal scalability, flexible schemas, or specialized access patterns. The main families are key-value, wide-column, document, graph, and time-series stores.
- No single technology fits every workload. A typical industrial platform combines a streaming backbone, a lake or lakehouse for history, a time-series or wide-column store for hot telemetry, and Spark or an equivalent engine for large-scale processing.
- Modern deployments often replace on-premises HDFS with cloud object storage and open table formats (Delta Lake, Apache Iceberg, Apache Hudi). Hadoop concepts remain foundational, but the share of new greenfield projects that use a full Hadoop stack has declined [Inference].

| Term | Definition |
| --- | --- |
| Big data | Data characterized by high volume, velocity, variety (and often veracity and value) that requires distributed systems |
| Distributed file system | A file system spanning many machines that presents one namespace and replicates or erasure-codes blocks |
| Data locality | Scheduling computation on or near the node that stores the data to reduce network transfer |
| Shuffle | Redistribution of data across nodes by key, typically the most expensive stage of a distributed job |
| Partition | A subset of a dataset processed by one task or stored as one unit |
| Data lake | Repository of raw and curated data in open file formats on cheap scalable storage |
| Lakehouse | Lake storage plus a transactional table layer providing ACID, schema enforcement, and time travel |
| Schema-on-read / schema-on-write | Applying structure when data is queried versus when it is stored |
| Eventual consistency | Replicas converge to the same value if no new updates arrive; reads may be stale in the meantime |

### The Big Data Problem in Industry 4.0

**The classic dimensions**

| Dimension | Industrial Meaning | Example |
| --- | --- | --- |
| Volume | Total data size | 5,000 sensors at 1 kHz for a year |
| Velocity | Arrival rate and required latency | Vibration streams that must be analyzed within seconds |
| Variety | Structural diversity | Time series, images, point clouds, alarms, work orders, PDFs, 3D models |
| Veracity | Data quality and trustworthiness | Sensor drift, clock skew, bad-quality flags |
| Value | Business usefulness | Predictive maintenance, yield improvement, energy savings |

**Volume arithmetic.** For $n_{tags}$ signals at sample rate $f_s$ with $b$ bytes per sample over time $T$:

$$V = n_{tags} \cdot f_s \cdot b \cdot T$$

Example: 5,000 tags, 1,000 Hz, 8 bytes per sample, one year ($T = 31{,}536{,}000$ s):

$$V = 5000 \times 1000 \times 8 \times 31{,}536{,}000 \approx 1.26 \times 10^{15} \text{ bytes} \approx 1.26 \text{ PB (decimal)}$$

This is raw payload only. Real storage differs because of timestamps, metadata, replication, indexes, and compression. Columnar compression of numeric telemetry often reduces size substantially, but the ratio depends on signal characteristics and must be measured [Inference].

**Edge versus central processing.** Not all data should reach the big data platform at full rate. Edge filtering, downsampling, feature extraction, or report-by-exception reduces volume. Vibration analysis, for example, often computes spectral features at the edge and ships features plus short raw windows around anomalies.

**The CAP and PACELC trade-offs.** The CAP theorem states that during a network partition, a distributed data store must choose between consistency (C) and availability (A). PACELC extends this: if there is a Partition, choose Availability or Consistency; Else (normal operation), choose Latency or Consistency. These explain many design differences between systems in the sections below.

**Scale-up versus scale-out**

| Approach | Description | Limits |
| --- | --- | --- |
| Scale-up (vertical) | Bigger server with more CPU, RAM, and disks | Hardware ceiling, cost grows faster than capacity, single point of failure |
| Scale-out (horizontal) | Add commodity nodes and distribute data and work | Requires partitioning, replication, and tolerance of partial failure |

**Amdahl's law** bounds parallel speedup. With parallelizable fraction $p$ and $N$ processors:

$$S(N) = \frac{1}{(1-p) + \frac{p}{N}}$$

If 95% of a job parallelizes ($p = 0.95$), the maximum speedup as $N \to \infty$ is $1/0.05 = 20$. Serial stages such as final aggregation, skewed partitions, and driver-side work limit gains, so avoiding them matters as much as adding nodes.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 520" width="820" height="520" font-family="sans-serif" font-size="12">
<title>Industrial Big Data Platform (svg_diagram)</title>
<text x="410" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Industrial Big Data Platform (svg_diagram)</text>
<rect x="20" y="40" width="780" height="56" rx="6" fill="#808080" fill-opacity="0.15" stroke="#808080" />
<text x="32" y="60" font-weight="bold" fill="currentColor">Sources</text>
<text x="32" y="82" fill="currentColor">Sensors · PLC/SCADA · CNC · Vision · MES · ERP · CMMS · Logs</text>
<rect x="20" y="108" width="780" height="50" rx="6" fill="#808080" fill-opacity="0.15" stroke="#808080" />
<text x="32" y="128" font-weight="bold" fill="currentColor">Edge and Ingestion</text>
<text x="32" y="148" fill="currentColor">OPC UA · MQTT · Kafka Connect · NiFi · Edge filtering and aggregation</text>
<rect x="20" y="170" width="780" height="50" rx="6" fill="#3b82c4" fill-opacity="0.15" stroke="#3b82c4" />
<text x="32" y="190" font-weight="bold" fill="currentColor">Streaming Backbone</text>
<text x="32" y="210" fill="currentColor">Apache Kafka (topics, partitions, replication) · Schema Registry</text>
<rect x="20" y="236" width="380" height="132" rx="6" fill="#e08a1e" fill-opacity="0.15" stroke="#e08a1e" />
<text x="32" y="256" font-weight="bold" fill="currentColor">Processing</text>
<text x="32" y="280" fill="currentColor">Spark Structured Streaming (near real time)</text>
<text x="32" y="300" fill="currentColor">Spark batch / SQL (history, features)</text>
<text x="32" y="320" fill="currentColor">Flink (optional, low-latency stateful)</text>
<text x="32" y="340" fill="currentColor">MLlib / ML training pipelines</text>
<rect x="420" y="236" width="380" height="132" rx="6" fill="#8a5cc4" fill-opacity="0.15" stroke="#8a5cc4" />
<text x="432" y="256" font-weight="bold" fill="currentColor">Storage</text>
<text x="432" y="280" fill="currentColor">Data lake: HDFS or object store + Parquet</text>
<text x="432" y="300" fill="currentColor">Table formats: Delta / Iceberg / Hudi</text>
<text x="432" y="320" fill="currentColor">NoSQL: Cassandra / HBase / MongoDB / Redis</text>
<text x="432" y="340" fill="currentColor">Time-series DB · Graph DB</text>
<rect x="20" y="380" width="780" height="50" rx="6" fill="#2e9e6b" fill-opacity="0.15" stroke="#2e9e6b" />
<text x="32" y="400" font-weight="bold" fill="currentColor">Serving and Consumption</text>
<text x="32" y="420" fill="currentColor">SQL engines (Hive, Trino, Spark SQL) · BI and dashboards · ML serving · APIs · Digital twin</text>
<rect x="20" y="442" width="780" height="50" rx="6" fill="#808080" fill-opacity="0.15" stroke="#808080" />
<text x="32" y="462" font-weight="bold" fill="currentColor">Cross-cutting</text>
<text x="32" y="482" fill="currentColor">Security and access control · Catalog and lineage · Orchestration · Monitoring · Retention policies</text>
<g stroke="currentColor" stroke-width="1.5" fill="none" marker-end="url(#arrBd)">
<line x1="410" y1="96" x2="410" y2="108" />
<line x1="410" y1="158" x2="410" y2="170" />
<line x1="410" y1="220" x2="410" y2="236" />
<line x1="410" y1="368" x2="410" y2="380" />
</g>
</svg>

**Lambda versus Kappa architectures**

| Aspect | Lambda | Kappa |
| --- | --- | --- |
| Structure | Separate batch layer and speed layer, merged at serving | Single streaming path; reprocessing by replaying the log |
| Strength | Batch layer can recompute accurate views | One codebase, simpler operations |
| Weakness | Two code paths must stay consistent | Replay of long history can be heavy; requires long log retention or tiered storage |
| Modern variant | Lakehouse with unified batch/stream tables (for example Spark Structured Streaming into Delta or Iceberg) reduces the need for two paths |  |

```mermaid
flowchart LR
    S["Machines and sensors"] --> K["Kafka topics"]
    K --> SS["Spark Structured Streaming"]
    SS --> B["Bronze: raw Parquet/Delta"]
    B --> SV["Silver: cleaned, contextualized"]
    SV --> G["Gold: KPIs and features"]
    G --> BI["BI and dashboards"]
    G --> ML["ML training"]
    SV --> NS["NoSQL serving store"]
    NS --> API["Low-latency APIs"]
    K --> HOT["Alert rules (stateful stream)"]
```

The **medallion pattern** (bronze raw, silver cleaned and conformed, gold business-ready) organizes lakehouse data by refinement level.

### Hadoop

#### Origins and Components

Hadoop grew from Google's published designs for GFS (distributed file system) and MapReduce (batch programming model). Core modules:

| Component | Role |
| --- | --- |
| HDFS | Distributed, replicated file system optimized for large sequential reads |
| YARN | Cluster resource manager that schedules containers for applications |
| MapReduce | Batch processing framework (map, shuffle, reduce) |
| Hadoop Common | Shared libraries and utilities |

Ecosystem tools commonly deployed alongside it include Hive (SQL over files), HBase (wide-column store on HDFS), ZooKeeper (coordination), Oozie (workflow scheduler), Sqoop (relational import/export, now retired as an Apache project), Flume and NiFi (ingestion), Ranger and Kerberos (security), and Atlas (metadata and lineage).

#### HDFS Architecture

- **NameNode** holds the namespace and the file-to-block mapping in memory, persisted via an fsimage and an edit log. High availability uses an active and standby NameNode with shared journal nodes (QJM) and ZooKeeper-based failover.
- **DataNodes** store blocks and report to the NameNode through heartbeats and block reports.
- **Blocks**: files are split into large blocks (default 128 MB in Hadoop 2.x/3.x configurations), which reduces metadata and seek overhead.
- **Replication**: the default replication factor is 3. A common rack-aware placement puts one replica on the writer's node, a second on a different rack, and a third on another node of that second rack, balancing rack-failure tolerance and write bandwidth.
- **Erasure coding** (Hadoop 3.x) stores data with parity blocks instead of full replicas. With Reed-Solomon RS(6,3), six data blocks plus three parity blocks tolerate loss of any three, at 1.5x overhead versus 3x for triple replication.
- **Small files problem**: each file, directory, and block consumes NameNode heap (commonly estimated around 150 bytes each, a rule of thumb that varies by version). Millions of tiny sensor files overload the NameNode, so compact small files into large Parquet files, SequenceFiles, or HAR archives.

**Storage overhead.** Raw capacity needed for $D$ bytes of data:

$$C_{replication} = r \cdot D, \qquad C_{EC(k,m)} = \frac{k+m}{k} \cdot D$$

For $D = 100$ TB: triple replication needs 300 TB, whereas RS(6,3) needs 150 TB.

**NameNode heap estimate** for $N_{files}$ files averaging $B$ blocks each, using $\approx 150$ bytes per namespace object:

$$M \approx 150 \cdot \left(N_{files} + N_{files} \cdot B\right) \text{ bytes}$$

For 50 million single-block files, $M \approx 150 \times 100{,}000{,}000 = 15$ GB. This is an order-of-magnitude estimate, not a sizing guarantee.

**Write path**

```mermaid
sequenceDiagram
    participant C as Client
    participant NN as NameNode
    participant D1 as DataNode 1
    participant D2 as DataNode 2
    participant D3 as DataNode 3
    C->>NN: create(file)
    NN-->>C: block locations (D1, D2, D3)
    C->>D1: stream packets
    D1->>D2: forward packets
    D2->>D3: forward packets
    D3-->>D2: ack
    D2-->>D1: ack
    D1-->>C: ack
    C->>NN: complete(file)
```

**Example** (common HDFS shell operations)

```bash
hdfs dfs -mkdir -p /data/plant/telemetry/dt=2026-10-06
hdfs dfs -put telemetry_0001.parquet /data/plant/telemetry/dt=2026-10-06/
hdfs dfs -ls -h /data/plant/telemetry/dt=2026-10-06
hdfs dfs -du -s -h /data/plant/telemetry
hdfs dfs -setrep -w 2 /data/plant/archive/2024      # change replication on cold data
hdfs ec -setPolicy -path /data/plant/archive -policy RS-6-3-1024k
hdfs fsck /data/plant/telemetry -files -blocks -locations
```

#### MapReduce Model

A job transforms key-value pairs through map, shuffle/sort, and reduce:

$$\text{map}: (k_1, v_1) \rightarrow \text{list}(k_2, v_2), \qquad \text{reduce}: (k_2, \text{list}(v_2)) \rightarrow \text{list}(k_3, v_3)$$

An optional **combiner** performs local partial aggregation on map output to reduce shuffle volume. It is valid only for associative and commutative operations (sum, count, max). A mean must be carried as a (sum, count) pair, not as a mean of means.

```mermaid
flowchart LR
    I["Input splits (HDFS blocks)"] --> M1["Map task 1"]
    I --> M2["Map task 2"]
    I --> M3["Map task 3"]
    M1 --> C1["Combiner + partition + spill"]
    M2 --> C2["Combiner + partition + spill"]
    M3 --> C3["Combiner + partition + spill"]
    C1 --> SH["Shuffle and sort by key"]
    C2 --> SH
    C3 --> SH
    SH --> R1["Reduce task 1"]
    SH --> R2["Reduce task 2"]
    R1 --> O["Output files in HDFS"]
    R2 --> O
```

**Example** (Hadoop Streaming in Python: per-machine mean temperature from lines `machine_id,timestamp,temperature`)

`mapper.py`:

```python
#!/usr/bin/env python3
import sys

for line in sys.stdin:
    parts = line.strip().split(",")
    if len(parts) != 3:
        continue
    machine_id, _, temp = parts
    try:
        t = float(temp)
    except ValueError:
        continue
    print(f"{machine_id}\t{t}\t1")
```

`reducer.py` (input arrives sorted by key; the reducer accumulates sum and count):

```python
#!/usr/bin/env python3
import sys

current, total, count = None, 0.0, 0

def emit():
    if current is not None and count > 0:
        print(f"{current}\t{total / count:.3f}")

for line in sys.stdin:
    key, s, c = line.rstrip("\n").split("\t")
    if key != current:
        emit()
        current, total, count = key, 0.0, 0
    total += float(s)
    count += int(c)
emit()
```

```bash
hadoop jar $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-*.jar \
  -files mapper.py,reducer.py \
  -mapper mapper.py -reducer reducer.py \
  -input /data/plant/raw/temps -output /data/plant/out/mean_temp
```

**Output** (illustrative)

```text
filler01	84.113
capper01	61.402
```

MapReduce writes intermediate results to disk between stages, which gives fault tolerance and works for very large jobs but makes iterative algorithms (machine learning, graph processing) slow. This is the main motivation for Spark.

#### YARN

- **ResourceManager** (cluster-wide scheduling), **NodeManager** (per-node container management), and a per-application **ApplicationMaster** that negotiates containers.
- Schedulers: **Capacity Scheduler** (hierarchical queues with guaranteed capacity, common in enterprise clusters) and **Fair Scheduler**.
- Multi-tenant industrial clusters should separate queues for ingestion, ETL, ad hoc analytics, and model training, so that a heavy training job cannot starve ingestion.

#### Hive and SQL on Hadoop

Hive provides a SQL-like language (HiveQL) and a metastore of table schemas over files in HDFS or object storage. Execution engines include Tez (typical) and others. Hive's **metastore** is widely reused as the shared catalog by Spark, Trino, and other engines.

**Example** (external partitioned Parquet table)

```sql
CREATE EXTERNAL TABLE telemetry (
  asset_id   STRING,
  property   STRING,
  ts         TIMESTAMP,
  value      DOUBLE,
  unit       STRING,
  quality    STRING
)
PARTITIONED BY (dt DATE)
STORED AS PARQUET
LOCATION '/data/plant/telemetry';

MSCK REPAIR TABLE telemetry;     -- register partitions found on storage

SELECT asset_id, dt, avg(value) AS avg_temp
FROM telemetry
WHERE dt BETWEEN DATE '2026-10-01' AND DATE '2026-10-06'
  AND property = 'product_temperature'
  AND quality = 'good'
GROUP BY asset_id, dt;
```

The `dt` predicate triggers **partition pruning**, so only matching directories are read. Partition on columns with moderate cardinality (date, site, line). Partitioning on `asset_id` with thousands of values creates too many small partitions.

#### HBase

HBase is a distributed, sorted, wide-column store modeled on Google Bigtable and built on HDFS. Rows are sorted by row key, columns are grouped into column families, and cells are versioned by timestamp. Writes go to a write-ahead log and an in-memory **MemStore**, which flushes to immutable **HFiles** that are periodically compacted (an LSM-tree design). Regions (row-key ranges) are served by RegionServers.

Row-key design determines performance. Monotonically increasing keys (plain timestamps) create a **hotspot**, since all writes hit the last region. A common pattern for telemetry is `salt + asset_id + reversed_timestamp`:

```text
rowkey = <hash(asset_id) mod 16> | <asset_id> | <Long.MAX_VALUE - epoch_ms>
```

Salting spreads writes, and reversed timestamps place the latest data first within an asset. The trade-off is that range scans across assets must fan out over all salt buckets.

#### Hadoop in Practice Today

| Aspect | Traditional Hadoop | Modern Trend |
| --- | --- | --- |
| Storage | HDFS on data nodes with local disks (compute and storage co-located) | Object storage (S3-compatible, ADLS, GCS) with compute decoupled |
| Table layer | Hive tables over files | Delta, Iceberg, Hudi with ACID and time travel |
| Compute | MapReduce, Tez | Spark, Trino, Flink |
| Scheduling | YARN | Kubernetes in many new deployments |
| Operations | Self-managed distributions | Managed cloud services or lakehouse platforms |

Reasons for on-premises HDFS in industry still include data sovereignty, plant-network isolation, existing investments, and high sustained throughput. Decoupling compute from storage trades data locality for elasticity and simpler operations, which is acceptable on modern networks for many workloads [Inference].

### Apache Spark

#### Architecture

| Concept | Description |
| --- | --- |
| Driver | Process running the application's main program; builds the plan and schedules tasks |
| Executors | Worker processes that run tasks and hold cached data |
| Cluster manager | Standalone, YARN, Kubernetes (Mesos support is deprecated or removed in recent versions) |
| Job, Stage, Task | A job is triggered by an action; stages are separated by shuffle boundaries; tasks are the per-partition unit of work |
| RDD | Resilient Distributed Dataset: immutable partitioned collection with lineage |
| DataFrame / Dataset | Distributed table with a schema, optimized by the Catalyst optimizer and executed by Tungsten |

```mermaid
flowchart TD
    A["Application code (DataFrame/SQL)"] --> B["Unresolved logical plan"]
    B --> C["Analysis (catalog, types)"]
    C --> D["Optimized logical plan (Catalyst rules)"]
    D --> E["Physical plans and cost-based selection"]
    E --> F["Whole-stage code generation (Tungsten)"]
    F --> G["DAG of stages and tasks"]
    G --> H["Executors run tasks over partitions"]
```

**Transformations and actions.** Transformations (`select`, `filter`, `groupBy`, `join`) are lazy and only build a plan. Actions (`count`, `collect`, `write`, `show`) trigger execution. **Narrow** transformations (map, filter) operate within a partition. **Wide** transformations (groupBy, join, repartition) require a shuffle and create a new stage.

**Fault tolerance.** Spark records the lineage of each dataset, so lost partitions are recomputed from their parents. Long lineage in iterative jobs can be truncated with checkpointing.

**Why Spark is faster than MapReduce for many workloads.** Intermediate data can stay in memory across stages, DAG scheduling avoids unnecessary materialization, and the optimizer plus code generation reduces CPU overhead. The speedup depends on workload, memory, and data size and has to be measured case by case [Inference].

#### Spark SQL and DataFrames

**Example** (PySpark batch job: contextualize telemetry, compute hourly aggregates, write partitioned Parquet)

```python
from pyspark.sql import SparkSession, functions as F

spark = (SparkSession.builder
         .appName("telemetry-hourly")
         .config("spark.sql.session.timeZone", "UTC")
         .config("spark.sql.adaptive.enabled", "true")
         .getOrCreate())

telemetry = spark.read.parquet("s3a://plant-lake/silver/telemetry/")   # or hdfs://...
assets = spark.read.parquet("s3a://plant-lake/dim/asset/")             # small dimension table

hourly = (telemetry
    .filter((F.col("quality") == "good") & (F.col("property") == "product_temperature"))
    .join(F.broadcast(assets), "asset_id")                              # broadcast small side
    .groupBy("line_id", "asset_id", F.window("ts", "1 hour").alias("w"))
    .agg(F.avg("value").alias("avg_v"),
         F.min("value").alias("min_v"),
         F.max("value").alias("max_v"),
         F.count("*").alias("n"))
    .select("line_id", "asset_id",
            F.col("w.start").alias("hour_start"),
            "avg_v", "min_v", "max_v", "n")
    .withColumn("dt", F.to_date("hour_start")))

(hourly.write
    .mode("overwrite")
    .partitionBy("dt")
    .parquet("s3a://plant-lake/gold/telemetry_hourly/"))
```

Notes:

- `F.broadcast` hints that the small `assets` table should be sent to all executors, avoiding a shuffle of the large table. Spark can also choose a broadcast join automatically below `spark.sql.autoBroadcastJoinThreshold`.
- `spark.sql.adaptive.enabled` activates Adaptive Query Execution (AQE), which can coalesce shuffle partitions, switch join strategies, and mitigate skew at runtime. It is enabled by default in recent Spark versions.
- With dynamic partition overwrite configured (`spark.sql.sources.partitionOverwriteMode=dynamic`), `overwrite` replaces only the partitions being written. Without it, the whole target path is replaced. Verify this setting before running against production data.

**Example** (the same logic in Spark SQL)

```sql
SELECT a.line_id, t.asset_id,
       window.start AS hour_start,
       avg(t.value) AS avg_v, min(t.value) AS min_v, max(t.value) AS max_v, count(*) AS n
FROM telemetry t
JOIN assets a ON a.asset_id = t.asset_id
WHERE t.quality = 'good' AND t.property = 'product_temperature'
GROUP BY a.line_id, t.asset_id, window(t.ts, '1 hour');
```

**Example** (window functions: rolling mean and z-score per asset for simple anomaly flags)

```python
from pyspark.sql import Window, functions as F

w = (Window.partitionBy("asset_id", "property")
           .orderBy(F.col("ts").cast("long"))
           .rangeBetween(-900, 0))                     # previous 15 minutes in seconds

scored = (telemetry
    .withColumn("mean_15m", F.avg("value").over(w))
    .withColumn("std_15m", F.stddev_samp("value").over(w))
    .withColumn("z", (F.col("value") - F.col("mean_15m")) / F.col("std_15m"))
    .withColumn("is_anomaly", F.abs(F.col("z")) > 3))
```

The z-score is

$$z = \frac{x - \mu_{15}}{\sigma_{15}}$$

where $\mu_{15}$ and $\sigma_{15}$ are the rolling mean and sample standard deviation. Rolling windows chase drift, so a slowly degrading signal can hide inside its own window. Use a defined baseline period for control-limit style detection.

#### Partitioning, Shuffle, and Skew

**Partition sizing.** A common guideline is to target partitions of roughly 100 to 200 MB after reading, giving enough parallelism without scheduler overhead [Inference]. Total partitions $P$ for input size $D$ and target partition size $s$:

$$P \approx \left\lceil \frac{D}{s} \right\rceil$$

Parallelism should also be at least a small multiple (commonly 2 to 4) of total executor cores to keep cores busy.

**Shuffle cost.** The data moved by a shuffle is bounded by the size of the shuffled dataset. Minimize it by filtering and selecting columns early, using broadcast joins for small tables, pre-partitioning by the join key (bucketing), and using `reduceByKey` or DataFrame aggregations (which do map-side partial aggregation) rather than `groupByKey`.

**Data skew.** If one key (for example one very chatty sensor) holds a large share of rows, one task becomes a straggler. For a key with fraction $f$ of total data over $P$ partitions, the slowest task is approximately $f \cdot D$ versus the ideal $D/P$. Remedies:

- Enable AQE skew-join handling.
- **Salting**: append a random suffix to hot keys, aggregate partially, then aggregate again.
- Broadcast the smaller side when possible.
- Filter or separately process known hot keys.

**Example** (two-stage salted aggregation)

```python
from pyspark.sql import functions as F

N = 16
salted = (telemetry
    .withColumn("salt", (F.rand() * N).cast("int"))
    .groupBy("asset_id", "salt")
    .agg(F.sum("value").alias("s"), F.count("*").alias("c")))

result = (salted.groupBy("asset_id")
    .agg((F.sum("s") / F.sum("c")).alias("mean_value")))
```

The mean is computed from summed partial sums and counts, which stays correct. Averaging per-salt means would give wrong results when the counts differ.

#### Caching and Memory

- `df.cache()` or `df.persist(StorageLevel.MEMORY_AND_DISK)` retains a dataset that is reused by multiple actions. Cache only when reused, because caching consumes executor memory. Release with `df.unpersist()`.
- Spark's unified memory model shares an execution and storage region. Typical tuning parameters are `spark.executor.memory`, `spark.executor.cores`, `spark.memory.fraction`, and `spark.sql.shuffle.partitions` (superseded in effect by AQE coalescing when enabled).
- Out-of-memory failures commonly come from `collect()` on large data, skewed partitions, too few partitions, or oversized broadcast variables.
- **Python UDFs** serialize rows between the JVM and Python and are slow. Prefer built-in functions, then pandas (vectorized) UDFs using Arrow, then plain Python UDFs.

#### Structured Streaming

Structured Streaming treats a stream as an unbounded table that is processed incrementally. It runs in micro-batches by default, and continuous processing exists as an experimental mode in some versions [Unverified: check your Spark version]. Key concepts:

| Concept | Meaning |
| --- | --- |
| Source | Kafka, files, sockets (test), others |
| Trigger | When to run a micro-batch (processing time, available-now, or once) |
| Output mode | Append, update, or complete |
| Event time | Timestamp from the data itself (the machine's time), not the processing time |
| Watermark | Threshold for how late data may arrive before state is dropped |
| Checkpoint | Stored offsets and state that enable restart and recovery |
| Sink | Parquet, Delta, Kafka, a custom `foreachBatch` writer |

**Watermark logic.** For maximum observed event time $t_{max}$ and a tolerated delay $\delta$, the watermark is

$$W = t_{max} - \delta$$

Windows ending before $W$ are finalized, and later events for them are dropped. Large $\delta$ tolerates late data (for example edge buffering after a network outage) at the cost of more state and delayed results.

**Delivery semantics.** Kafka source plus a replayable offset checkpoint provides at-least-once processing. End-to-end **exactly-once** results require an idempotent or transactional sink (for example Delta or Iceberg tables, or `foreachBatch` writes keyed by batch ID) together with checkpointing. Exact guarantees depend on source, sink, and configuration.

**Example** (Kafka to Parquet with 1-minute event-time windows and a 2-minute watermark)

```python
from pyspark.sql import SparkSession, functions as F
from pyspark.sql.types import (StructType, StructField, StringType,
                               DoubleType, TimestampType)

spark = SparkSession.builder.appName("telemetry-stream").getOrCreate()

schema = StructType([
    StructField("asset_id", StringType()),
    StructField("property", StringType()),
    StructField("value", DoubleType()),
    StructField("unit", StringType()),
    StructField("quality", StringType()),
    StructField("source_ts", TimestampType()),
])

raw = (spark.readStream.format("kafka")
       .option("kafka.bootstrap.servers", "kafka:9092")
       .option("subscribe", "plant.telemetry")
       .option("startingOffsets", "latest")
       .load())

parsed = (raw.select(F.from_json(F.col("value").cast("string"), schema).alias("j"))
          .select("j.*")
          .filter(F.col("quality") == "good"))

agg = (parsed
       .withWatermark("source_ts", "2 minutes")
       .groupBy(F.window("source_ts", "1 minute"), "asset_id", "property")
       .agg(F.avg("value").alias("avg_v"),
            F.max("value").alias("max_v"),
            F.count("*").alias("n")))

query = (agg.writeStream
         .outputMode("append")                       # emits a window after the watermark passes it
         .format("parquet")
         .option("path", "s3a://plant-lake/silver/telemetry_1m/")
         .option("checkpointLocation", "s3a://plant-lake/_chk/telemetry_1m/")
         .trigger(processingTime="30 seconds")
         .start())
query.awaitTermination()
```

The Kafka connector is an external package, for example `--packages org.apache.spark:spark-sql-kafka-0-10_2.12:<spark_version>` (artifact suffix depends on the Scala and Spark versions). In append mode with watermarking, results for a window appear only after the watermark passes the window end, so output is delayed by up to $\delta$ plus the window length.

**Latency budget**

$$L_{e2e} = L_{acq} + L_{transport} + L_{trigger} + L_{compute} + L_{sink}$$

The micro-batch trigger interval adds up to one trigger period of waiting. For hard latency requirements below a second, or complex stateful event processing, evaluate Apache Flink or Kafka Streams. Actual figures depend on hardware, network, and configuration and must be measured.

#### MLlib for Industrial Analytics

MLlib provides distributed implementations of classification, regression, clustering, and feature engineering, plus the `Pipeline` abstraction. Deep learning is usually trained with dedicated frameworks (PyTorch, TensorFlow) on distributed infrastructure, with Spark preparing the features.

**Example** (predictive maintenance classifier: label = failure within the next 24 hours)

```python
from pyspark.ml import Pipeline
from pyspark.ml.feature import VectorAssembler, StandardScaler
from pyspark.ml.classification import GBTClassifier
from pyspark.ml.evaluation import BinaryClassificationEvaluator

features = ["rms_vib", "kurtosis_vib", "temp_mean", "temp_max", "current_std", "hours_since_service"]

assembler = VectorAssembler(inputCols=features, outputCol="raw_features", handleInvalid="skip")
scaler = StandardScaler(inputCol="raw_features", outputCol="features")
gbt = GBTClassifier(labelCol="fails_24h", featuresCol="features", maxIter=50, maxDepth=5)

pipeline = Pipeline(stages=[assembler, scaler, gbt])

# Split by TIME, not randomly, to avoid leakage of future information into training
train = df.filter("ts < '2026-08-01'")
test  = df.filter("ts >= '2026-08-01'")

model = pipeline.fit(train)
pred = model.transform(test)

auc = BinaryClassificationEvaluator(labelCol="fails_24h", metricName="areaUnderPR").evaluate(pred)
print(f"PR AUC: {auc:.3f}")
```

Failure data is typically heavily imbalanced, so precision-recall metrics are more informative than accuracy. With precision $\frac{TP}{TP+FP}$ and recall $\frac{TP}{TP+FN}$, a model that never predicts failure can reach high accuracy yet zero recall. Handle imbalance with class weights (`weightCol`), resampling, or cost-sensitive thresholds. Random splits on time-series leak future context, so split chronologically and group by asset where appropriate.

#### Lakehouse Table Formats

Plain Parquet directories lack transactions: concurrent writers can corrupt a table, schema changes are unsafe, and updates require rewriting partitions. Table formats add a transaction log or metadata layer over Parquet.

| Feature | Delta Lake | Apache Iceberg | Apache Hudi |
| --- | --- | --- | --- |
| ACID transactions | Yes (transaction log) | Yes (snapshot and manifest metadata) | Yes (timeline) |
| Time travel | Yes | Yes | Yes |
| Schema evolution | Supported | Supported, including partition evolution | Supported |
| Upserts and deletes | `MERGE INTO` | `MERGE INTO` | Strong record-level upsert focus |
| Multi-engine support | Spark primary, growing connectors | Broad (Spark, Trino, Flink, others) | Spark, Flink, Presto/Trino |

Capabilities evolve quickly, so verify the current feature matrix for the engines you use.

**Example** (Delta Lake upsert of late-arriving corrections and time travel)

```python
from delta.tables import DeltaTable

target = DeltaTable.forPath(spark, "s3a://plant-lake/silver/telemetry_delta")

(target.alias("t")
 .merge(updates.alias("u"),
        "t.asset_id = u.asset_id AND t.property = u.property AND t.ts = u.ts")
 .whenMatchedUpdateAll()
 .whenNotMatchedInsertAll()
 .execute())

# Read a past version for audit or reproducibility of an ML training set
old = spark.read.format("delta").option("versionAsOf", 12).load("s3a://plant-lake/silver/telemetry_delta")
```

Idempotent merges keyed by (asset, property, timestamp) make replays safe. Run compaction (`OPTIMIZE` in Delta, rewrite data files in Iceberg) regularly to counter small files from streaming writes, and apply retention (`VACUUM` or snapshot expiry) deliberately, since it limits time travel.

#### File Formats

| Format | Layout | Typical Use | Notes |
| --- | --- | --- | --- |
| CSV / JSON | Row, text | Interchange, landing zone | Large, slow, no strong typing |
| Avro | Row, binary, embedded schema | Streaming messages, Kafka with Schema Registry, write-heavy ingest | Good schema evolution |
| Parquet | Columnar, binary | Analytics on lakes | Column pruning, predicate pushdown via min/max statistics, efficient compression |
| ORC | Columnar, binary | Hive-centric analytics | Similar benefits to Parquet |

Columnar formats read only the columns a query touches and skip row groups by statistics, so they suit "average of one signal over a date range" queries. Row formats suit "write one whole record quickly".

**Compression codecs** trade CPU for size: Snappy and LZ4 are fast with moderate ratios, Zstd offers good ratios at moderate speed, and gzip compresses well but is slower. Choose based on measurement of your data.

#### Spark Submission and Operations

**Example**

```bash
spark-submit \
  --master yarn \
  --deploy-mode cluster \
  --num-executors 10 \
  --executor-cores 4 \
  --executor-memory 8g \
  --driver-memory 4g \
  --conf spark.sql.adaptive.enabled=true \
  --conf spark.sql.shuffle.partitions=200 \
  --conf spark.sql.sources.partitionOverwriteMode=dynamic \
  telemetry_hourly.py
```

Use the Spark UI (stages, task time distribution, shuffle read/write, spill, GC time) to diagnose slow jobs. Large differences between median and maximum task duration indicate skew. Heavy "spill" columns indicate memory pressure. Dynamic allocation scales executors with load but needs a shuffle-tracking or external shuffle service setup.

### NoSQL

#### Why NoSQL and the Data Model Families

Relational databases provide ACID transactions, joins, and a mature SQL ecosystem, and they remain the right default for many industrial systems (MES, ERP, asset registers). NoSQL stores become attractive when a workload needs horizontal write scaling, flexible or evolving schemas, very high ingest rates, or an access pattern that fits a specialized data model.

| Family | Data Model | Strength | Typical Industrial Use | Examples |
| --- | --- | --- | --- | --- |
| Key-value | Key to opaque value | Very low latency, simple scaling | Last-known-value cache, sessions, feature serving | Redis, Valkey, DynamoDB, Riak |
| Wide-column | Row key, column families, sorted storage | High write throughput, time-ordered partitions | Telemetry, event logs, device state history | Apache Cassandra, ScyllaDB, HBase |
| Document | JSON-like documents with nested structure | Flexible schema, rich queries | Asset metadata, digital twin documents, configuration, work reports | MongoDB, CouchDB, Couchbase |
| Graph | Nodes and edges with properties | Relationship traversal | Plant topology, dependency and impact analysis, knowledge graphs | Neo4j, JanusGraph, Amazon Neptune |
| Time-series | Timestamped values with tags | Compression, downsampling, time functions | Sensor telemetry, metrics | InfluxDB, TimescaleDB (a PostgreSQL extension), QuestDB, Prometheus |
| Search | Inverted index | Full-text and log search | Alarm and log analysis | Elasticsearch, OpenSearch |

**ACID versus BASE.** Relational transactions follow ACID (Atomicity, Consistency, Isolation, Durability). Many NoSQL systems follow BASE: Basically Available, Soft state, Eventually consistent. Many NoSQL stores now also offer tunable consistency or limited transactions, so the contrast is less sharp than the labels suggest.

**Polyglot persistence** means using several stores, each for what it does best. The cost is operational complexity and the need to keep data synchronized, so add a store only when a measured requirement justifies it.

#### Partitioning, Replication, and Consistency

**Consistent hashing.** Keys are hashed onto a ring, and each node owns ranges of the ring. Adding or removing a node moves only a fraction of keys, approximately $1/N$ of data for $N$ nodes, instead of reshuffling everything as `hash(key) mod N` would. **Virtual nodes** give each physical node many ring positions, smoothing load and speeding rebalancing.

**Quorum consistency.** For replication factor $N$, read quorum $R$, and write quorum $W$:

$$R + W > N$$

guarantees that every read overlaps at least one replica holding the latest acknowledged write (assuming no concurrent conflicting writes and no failures beyond the quorum). For $N = 3$: $W = 2, R = 2$ is strongly consistent in this sense; $W = 1, R = 1$ favors latency and availability but permits stale reads.

**Conflict resolution.** Concurrent writes to replicas require a policy: last-write-wins by timestamp (simple but dependent on synchronized clocks and can silently lose updates), vector clocks, or CRDTs. Clock skew between plant devices makes last-write-wins risky for device state, so use source timestamps with care and synchronized time (NTP or PTP).

**Bloom filters** let LSM-based stores avoid reading files that cannot contain a key. For $n$ items, $m$ bits, and $k$ hash functions, the false-positive rate is approximately

$$p \approx \left(1 - e^{-kn/m}\right)^k$$

There are no false negatives. LSM-tree writes (memtable, then immutable sorted files, then compaction) give fast sequential writes at the cost of read and write amplification during compaction.

#### Apache Cassandra

Cassandra is a masterless, peer-to-peer wide-column store with tunable consistency. Data is modeled **query-first**: tables are designed around the queries, with denormalization instead of joins.

- **Primary key** = partition key (determines the node via hashing) + clustering columns (sort order within a partition).
- Keep partitions bounded. A commonly cited guideline is to stay well under a few hundred MB and about 100,000 cells per partition, but limits depend on version and workload [Inference]. Use **time bucketing** in the partition key so a partition cannot grow without limit.
- **Consistency levels** include `ONE`, `QUORUM`, `LOCAL_QUORUM`, and `ALL`. Multi-datacenter deployments commonly use `LOCAL_QUORUM`.
- **TTL** (time to live) expires data automatically, which suits retention windows. **TimeWindowCompactionStrategy (TWCS)** is designed for time-series data with TTL.
- Avoid heavy deletes and updates on the same cells (tombstones degrade reads).

**Example** (CQL schema for telemetry with day bucketing)

```sql
CREATE KEYSPACE plant
WITH replication = {'class': 'NetworkTopologyStrategy', 'dc1': 3};

CREATE TABLE plant.telemetry_by_asset_day (
  asset_id   text,
  property   text,
  day        date,
  ts         timestamp,
  value      double,
  quality    text,
  PRIMARY KEY ((asset_id, property, day), ts)
) WITH CLUSTERING ORDER BY (ts DESC)
  AND compaction = {'class': 'TimeWindowCompactionStrategy',
                    'compaction_window_unit': 'DAYS',
                    'compaction_window_size': 1}
  AND default_time_to_live = 7776000;      -- 90 days

INSERT INTO plant.telemetry_by_asset_day (asset_id, property, day, ts, value, quality)
VALUES ('filler01', 'product_temperature', '2026-10-06', '2026-10-06 08:00:01+0000', 84.11, 'good');

SELECT ts, value FROM plant.telemetry_by_asset_day
WHERE asset_id = 'filler01' AND property = 'product_temperature' AND day = '2026-10-06'
  AND ts >= '2026-10-06 08:00:00+0000' AND ts < '2026-10-06 09:00:00+0000';
```

**Partition size estimate** for sampling interval $\Delta t$ over a one-day bucket:

$$\text{rows per partition} = \frac{86{,}400}{\Delta t}$$

For $\Delta t = 1$ s this is 86,400 rows, which is comfortable. At 1 kHz the same schema produces 86.4 million rows per day per partition, so use hourly or finer buckets (or send windowed features instead of raw samples).

Queries must provide the full partition key. Arbitrary filtering (`WHERE value > 90`) is not supported efficiently, so complex analytics are done in Spark (via the Spark Cassandra connector) or after export to a lake.

#### MongoDB

MongoDB stores BSON documents in collections and provides a rich query language, secondary indexes, aggregation pipelines, replica sets (high availability), and sharding (horizontal scaling). Multi-document ACID transactions are available in recent versions, but they cost performance and should not be the primary pattern.

**Schema design.** Choose **embedding** (nested documents) when data is accessed together and bounded in size, and **referencing** when data is shared, large, or unbounded. Documents have a size limit (16 MB). Do not embed unbounded arrays such as "all readings of a sensor".

**Example** (asset document for a digital twin, with embedded components and references)

```json
{
  "_id": "filler01",
  "type": "RotaryFiller",
  "line": "line1",
  "site": "planta",
  "nameplate": { "manufacturer": "Example Machines Ltd.", "serial": "FL-7781", "year": 2021 },
  "components": [
    { "id": "tt101", "kind": "sensor", "property": "product_temperature", "unit": "degC", "range": [0, 150] },
    { "id": "mtr01", "kind": "motor", "ratedKw": 7.5 }
  ],
  "limits": { "product_temperature": { "warn": 85, "alarm": 95 } },
  "updatedAt": { "$date": "2026-10-06T08:00:00Z" }
}
```

**Example** (index and aggregation)

```javascript
db.assets.createIndex({ line: 1, type: 1 });

db.work_orders.aggregate([
  { $match: { closedAt: { $gte: ISODate("2026-09-01"), $lt: ISODate("2026-10-01") } } },
  { $group: { _id: "$assetId", repairHours: { $sum: "$hours" }, failures: { $sum: 1 } } },
  { $project: { assetId: "$_id", failures: 1, repairHours: 1,
                mttrHours: { $divide: ["$repairHours", "$failures"] } } },
  { $sort: { failures: -1 } }
]);
```

**Time series collections** (MongoDB 5.0 and later) store measurements with a `timeField` and `metaField` in an optimized bucketed layout:

```javascript
db.createCollection("telemetry", {
  timeseries: { timeField: "ts", metaField: "meta", granularity: "seconds" },
  expireAfterSeconds: 7776000
});
```

Choose a shard key with high cardinality and even distribution. A monotonically increasing key (plain timestamp) creates a hot shard, so combine with an asset identifier or use a hashed key. Feature availability depends on the MongoDB version.

#### Redis (Key-Value, In-Memory)

Redis is an in-memory data structure store (strings, hashes, lists, sets, sorted sets, streams) with optional persistence (RDB snapshots, append-only file) and replication. Licensing for recent Redis versions changed, and compatible forks such as Valkey exist, so check licensing before adoption [Unverified: confirm current terms].

Industrial uses: last-known-value cache for dashboards, rate limiting, deduplication, distributed locks, short-lived feature serving for ML, and lightweight stream processing with Redis Streams.

**Example** (last-known value and a recent-window sorted set)

```text
HSET lkv:filler01 product_temperature 84.11 ts 1760000001123 quality good
EXPIRE lkv:filler01 300

ZADD recent:filler01:product_temperature 1760000001123 "84.11"
ZREMRANGEBYSCORE recent:filler01:product_temperature 0 1759999701123    # trim older than 5 minutes
ZRANGEBYSCORE recent:filler01:product_temperature 1759999701123 +inf WITHSCORES
```

Because data resides in RAM, size memory carefully and define an eviction policy. Do not treat a cache as the system of record unless persistence and replication are designed for that role.

#### Graph Databases

Graph stores represent entities as nodes and relationships as edges, with properties on both. Traversals that need many joins in SQL (for example "everything downstream of this pump") are natural in graph query languages such as Cypher (Neo4j and others), Gremlin, and the emerging ISO GQL standard.

**Example** (Cypher: impact analysis of a failing pump)

```cypher
MATCH (p:Asset {id: 'pump07'})-[:FEEDS*1..4]->(d:Asset)
RETURN DISTINCT d.id AS affectedAsset, d.line AS line
ORDER BY line, affectedAsset;
```

```cypher
MATCH (a:Asset)-[:HAS_FAILURE]->(f:FailureMode)<-[:HAS_FAILURE]-(b:Asset)
WHERE a.id = 'pump07' AND a <> b
RETURN b.id, f.name, count(*) AS sharedFailureModes
ORDER BY sharedFailureModes DESC;
```

Keep high-rate time-series values out of the graph and link by identifier to a time-series store. Graph stores are generally not optimized for dense numeric samples.

#### Time-Series Databases

Purpose-built time-series stores add time-based partitioning, columnar or delta-of-delta compression, retention policies, continuous aggregates or downsampling, and time-aware functions. Common choices are TimescaleDB, InfluxDB, QuestDB, and Prometheus-compatible systems. Compression techniques exploit regular timestamps through **delta-of-delta encoding** (store the change of the change in timestamp, often zero) and **XOR-based encoding** of floating-point values (as in Gorilla), which can reduce numeric telemetry substantially, depending on signal characteristics [Inference].

#### Choosing a Store

| Requirement | Suitable Choice | Reason |
| --- | --- | --- |
| Millions of writes/s of sensor samples, time-range queries | Cassandra, ScyllaDB, or a time-series database | LSM write path, time-ordered partitions |
| Joins between telemetry and asset or order tables | TimescaleDB (PostgreSQL) | SQL and relational joins on time-series |
| Flexible asset and twin descriptions with nested attributes | MongoDB or another document store | Schema flexibility, rich queries |
| Latest value per tag for dashboards | Redis or a retained UNS topic | In-memory speed |
| Dependency and topology queries | Graph database | Native traversal |
| Full-text search of alarms and logs | Elasticsearch or OpenSearch | Inverted index |
| Cheap long-term history and ML training data | Data lake with Parquet and a table format | Low cost per TB, open formats |
| Strict transactions (work orders, inventory) | Relational database | ACID, constraints |

```mermaid
flowchart TD
    A["Workload"] --> B{"Strict multi-row transactions or complex joins?"}
    B -- Yes --> R["Relational database"]
    B -- No --> C{"Primary access pattern?"}
    C -- "Time-ordered telemetry" --> D{"Need SQL joins with master data?"}
    D -- Yes --> T["TimescaleDB"]
    D -- No --> W["Cassandra / ScyllaDB / time-series DB"]
    C -- "Nested flexible records" --> M["Document store"]
    C -- "Latest value, cache" --> K["Key-value store"]
    C -- "Relationship traversal" --> G["Graph database"]
    C -- "Text search" --> S["Search engine"]
    C -- "Bulk history, ML, batch analytics" --> L["Lake or lakehouse with Spark"]
```

### Putting It Together: Industrial Pipeline Design

**Example scenario**: 200 machines across three plants, 20 tags each, mixed rates (most at 1 Hz, vibration at 10 kHz summarized at the edge into 1-second features).

**Design decisions**

| Layer | Choice | Rationale |
| --- | --- | --- |
| Edge | Filter, downsample, compute vibration features, buffer during outages | Reduces volume; tolerates network loss |
| Transport | MQTT at the edge, bridged to Kafka | Lightweight devices, durable replayable log in the data center |
| Streaming | Kafka partitioned by `asset_id` hash; Spark Structured Streaming | Ordering per asset, parallelism by partition |
| Hot store | Time-series DB or Cassandra with 90-day TTL | Fast recent queries, bounded cost |
| Lake | Parquet with Delta or Iceberg, partitioned by date and site | Cheap history, ACID corrections, training data |
| Metadata | Document store or relational catalog | Flexible asset descriptions and master data |
| Serving | Dashboards via SQL on hot and gold tables; REST API with Redis cache | Separate latency tiers |
| Processing | Daily Spark jobs for KPIs and feature tables; model training on gold features | Scale-out batch |
| Governance | Retention, lineage, access control, schema registry | Trust and compliance |

**Kafka sizing sketch.** Message rate $\lambda$ and mean message size $s$ give ingest bandwidth $B = \lambda s$. With $r$ replicas the cluster writes $r \cdot B$ and stores $r \cdot B \cdot T_{ret}$ over retention $T_{ret}$:

$$S_{Kafka} = r \cdot \lambda \cdot s \cdot T_{ret}$$

For 4,000 tags at 1 Hz, 200-byte messages, replication 3, and 7-day retention: $\lambda = 4000$ msg/s, $B = 800$ KB/s, and $S = 3 \times 800{,}000 \times 604{,}800 \approx 1.45$ TB before compression. Real sizing needs headroom for peaks, indexes, and retention overhead, and should be validated by load testing.

**Partitions as the parallelism ceiling.** A consumer group cannot use more active consumers than the topic has partitions. Choose the partition count with future growth in mind, because increasing it later changes key-to-partition mapping and can break per-key ordering.

### Governance, Security, and Operations

**Security**

- Authenticate with Kerberos or OIDC and encrypt in transit (TLS) and at rest.
- Authorize at table, column, and row level (Apache Ranger, cloud IAM, or engine-native controls). Recipes, process parameters, and cost data are commercially sensitive.
- Segment networks following the IEC 62443 zone and conduit model. The big data platform sits outside the control zone, with data flowing outward through controlled conduits and no write path back into control networks.
- Audit access and keep immutable logs of configuration and schema changes.

**Data quality and lineage**

- Validate schema and ranges at ingestion (schema registry, expectations frameworks) and quarantine failures in a dead-letter location instead of dropping them silently.
- Carry units, quality flags, source timestamps, and model versions with every record.
- Record lineage from raw to gold with a catalog (for example Apache Atlas, DataHub, or OpenLineage-based tools).

**Operations**

- Monitor consumer lag (Kafka), micro-batch duration versus trigger interval (Spark), HDFS capacity and under-replicated blocks, compaction backlog (Cassandra, LSM stores), and pending small files.
- Plan retention and tiering: hot (days to months), warm (aggregates, a year or more), and cold (compressed Parquet or erasure-coded archive).
- Test disaster recovery, including restoring from backup and replaying from Kafka.
- **Cost control**: columnar formats, compaction, lifecycle policies, right-sized clusters, and avoiding full scans via partitioning and pruning.

### Common Pitfalls and Anti-Patterns

1. **Using big data tools for small data.** A single PostgreSQL or TimescaleDB instance handles many industrial workloads. Distributed systems add operational cost and should be justified by measured scale.
2. **Millions of small files.** They overload HDFS NameNode memory, object-store listing, and Spark task scheduling. Compact files and batch streaming writes.
3. **Over-partitioning.** Partitioning by a high-cardinality column creates huge numbers of tiny partitions. Prefer coarse partition keys and rely on file statistics for the rest.
4. **Ignoring skew.** One hot sensor or an `unknown` key can dominate a stage. Inspect task time distributions and salt or isolate hot keys.
5. **`collect()` on large data.** It pulls all results to the driver and causes out-of-memory failures.
6. **Python UDFs for simple logic.** Use built-in functions or vectorized UDFs.
7. **Averaging averages.** Combine partial aggregates as sums and counts, not as means of means.
8. **Hot-spotting keys.** Monotonic row keys (plain timestamps) in HBase, Cassandra partition keys, or MongoDB shard keys concentrate writes on one node.
9. **Unbounded partitions or documents.** Time-bucket partitions and avoid unbounded embedded arrays.
10. **Treating eventual consistency as consistency.** Choose consistency levels deliberately and design for stale reads where they are possible.
11. **No schema governance.** Ungoverned JSON "schema on read" leads to inconsistent units and names that break every downstream consumer.
12. **Random train/test splits on time series.** They leak future information and overstate model quality. Split chronologically.
13. **Mixing event time and processing time.** Use event time with watermarks, and keep both timestamps for diagnosing latency.
14. **A lake without a table format or catalog.** Plain files without transactions, schema tracking, or lineage become an unmanageable "data swamp".
15. **Coupling real-time control to the analytics platform.** Closed-loop control stays in PLCs and deterministic control systems, and the big data layer observes and advises.

### Practice Lab

**Lab 1: HDFS and MapReduce.** Start a single-node Hadoop container, load a CSV of telemetry with `hdfs dfs -put`, run the Streaming job above, and inspect block placement with `hdfs fsck`.

**Lab 2: Spark batch.** Generate 50 million synthetic telemetry rows, write them as Parquet partitioned by date, then run the hourly aggregation. Compare run time and bytes read for a query with and without a partition filter, and compare CSV against Parquet.

**Lab 3: Skew.** Generate data in which one `asset_id` holds 60 percent of rows. Observe the straggler task in the Spark UI, then apply AQE and salting and compare stage times.

**Lab 4: Structured Streaming.** Publish JSON messages to a Kafka topic from a simulator, run the streaming job, and introduce late events beyond the watermark to observe dropped windows.

**Lab 5: Cassandra.** Create the telemetry table with day bucketing, insert a day of data, test queries with different partition keys, and observe why a query without the partition key is rejected.

**Lab 6: Delta or Iceberg.** Write a table, merge corrections for late data, use time travel to read an earlier version, and run compaction.

**Self-check questions**

- Why is the shuffle usually the dominant cost in distributed jobs, and what techniques reduce it?
- What does the condition $R + W > N$ guarantee, and what does it not guarantee?
- Why can a MapReduce combiner not compute a mean directly?
- When would you choose Cassandra over TimescaleDB, and when the reverse?
- What problems does a table format such as Delta or Iceberg solve compared with plain Parquet files?
- How does a watermark trade completeness for latency and state size?
- Why is a plain timestamp a poor row key or shard key?

**Conclusion**

Hadoop established the principles of scale-out storage and processing: replicated distributed storage, moving computation to data, and tolerance of failure by design. Spark generalized and accelerated those ideas with an optimizing engine that unifies batch, SQL, streaming, and machine learning. NoSQL stores complement them by serving specific access patterns at scale, including high-rate telemetry, flexible asset documents, low-latency caches, relationship traversals, and time-series queries. For CPS and Industry 4.0, an effective platform is rarely a single product: it is a deliberately layered design, with edge reduction, a replayable streaming backbone, a transactional lakehouse for history and ML, and purpose-fit serving stores. Success depends on correct partitioning and key design, careful handling of time and late data, data quality and governance, security zoning, and measured sizing, and on choosing the simplest technology that meets the scale and latency requirements.

**Related Topics**

- Apache Kafka internals: partitions, replication, consumer groups, exactly-once semantics
- Apache Flink and stateful stream processing
- Delta Lake, Apache Iceberg, and Apache Hudi internals
- Spark performance tuning: AQE, bucketing, join strategies, memory model
- Cassandra and ScyllaDB data modeling and operations
- Time-series database internals: compression, chunking, and continuous aggregates
- Query engines over lakes: Trino, Presto, and Dremio
- Data catalog, lineage, and governance tooling
- Feature stores and MLOps pipelines for industrial machine learning
- Kubernetes-based deployment of data platforms
- Edge computing and edge-to-cloud data reduction strategies
- Data contracts and schema evolution in streaming systems
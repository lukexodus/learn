## Time-Series Databases and Data Historians


### Overview

Industrial systems continuously generate time-stamped measurements: pressures, temperatures, speeds, currents, counters, states, and alarms. Storing, compressing, querying, and retaining this data over months and years is the job of two related families of software:

- **Data historians** are industrial-domain products, designed around plant data collection (OPC and vendor interfaces), per-tag data reduction, asset models, and long-term process records. They have been the backbone of process industries for decades.
- **Time-series databases (TSDBs)** are general-purpose engines optimized for append-heavy, time-ordered data. They come from IT monitoring, IoT, and analytics, with open query languages (SQL and others), horizontal scaling, and rich ecosystems.

The two overlap increasingly, and many Industry 4.0 architectures use both: a historian close to the plant, and a TSDB or data platform for enterprise analytics.

**Key Points**

- Time-series workloads are append-mostly, time-ordered, high-ingest, and queried by time range plus identity. They also need aggregates, retention rules, and tolerance for late or out-of-order data.
- Historians combine collection, buffering, data reduction (exception and compression filters), an archive, and an asset or context model. TSDBs combine a write-optimized storage engine, lossless compression, a tag or label index, and a query engine.
- Two compression layers are easy to confuse. Lossy data reduction (deadband, swinging door) decides which points to keep. Lossless encoding (delta-of-delta timestamps, XOR floating-point encoding) shrinks the points that are kept.
- Series cardinality (the number of distinct series) is the main scaling hazard for TSDBs. Put bounded identifiers in tags or labels, and keep unbounded values (batch ID, serial number) elsewhere.
- Aggregation must respect irregular sampling. A plain arithmetic mean of exception-reported values can be badly biased, while a time-weighted mean is correct. Means also hide excursions, so rollups should keep min, max, and count.
- Capacity planning is arithmetic: ingest rate × bytes per point × retention × replication, with headroom for indexes and compaction.
- Product names, ownership, and feature sets change frequently. Verify current capabilities before selecting a product.

### Why Time-Series Data Needs Specialized Storage

A time-series workload has a distinctive profile:

| Property | Consequence for storage |
| --- | --- |
| Append-mostly, rarely updated | Log-structured and immutable-block designs fit well, in-place updates are rare |
| Naturally ordered by time | Time partitioning gives cheap range scans and cheap retention (drop whole partitions) |
| Many series, each small | A tag-to-series index is needed, and per-series overhead matters |
| High ingest rates, steady | Batching and write-ahead logging are needed to keep up without per-row transactions |
| Queries by time range plus identity | Data is clustered by series and time, with columnar layout for scans |
| Aggregation-heavy reads | Downsampling and pre-aggregation (rollups) are core features |
| Late and out-of-order data | Store-and-forward collectors and backfills require tolerant ingestion |
| Value decays with age | Tiered retention: full resolution recently, aggregates later |
| Highly compressible | Neighboring values and timestamps are strongly correlated |

**Scale arithmetic.** The ingest rate is $R = N_{tags} \cdot f_s$. For 100,000 tags sampled at 1 Hz, $R = 100{,}000$ points per second, or $8.64 \times 10^{9}$ points per day. At 16 bytes per point raw (an 8-byte timestamp plus an 8-byte value), that is about 138 GB per day before any compression. A general-purpose relational database with a B-tree index per row typically struggles with this pattern because of write amplification and index maintenance, which is why purpose-built engines exist. Dedicated engines or well-tuned extensions of relational databases can handle it, but only with appropriate partitioning, batching, and compression.

### Data Historians

#### Concept and Architecture

A historian records process data from many sources and keeps it available for trending, reporting, troubleshooting, and analysis. Typical components:

| Component | Role |
| --- | --- |
| Interfaces / collectors | Read from OPC (DA, UA, HDA), fieldbus gateways, PLC drivers, SCADA, databases, and files. Apply timestamps and quality. Often run near the source |
| Exception filtering (collector side) | Drop values that have not changed enough since the last reported one (a deadband) before they reach the server |
| Store-and-forward buffering | Hold data locally during a network or server outage, then forward in order |
| Snapshot (current value) | Latest value per tag, used for compression decisions and live reads |
| Compression (server side) | Decide which points are archived, commonly with a swinging-door style algorithm |
| Archive | Time-partitioned long-term storage, usually with its own compact binary format |
| Context or asset model | Hierarchy of assets, attributes, units, and templates over raw tags |
| Event and batch records | Time-bounded records of equipment states, batches, downtime, and alarms |
| Clients and APIs | Trend tools, web APIs, SQL or OLE DB interfaces, OPC UA Historical Access, export |
| Security and redundancy | Authentication, audit, replicated servers or collectives, interface failover |

Terminology varies by product. In PI System terminology, for instance, "exception" is the collector-side filter and "compression" is the server-side filter. Other products use different names for similar steps.

```mermaid
flowchart LR
    F["Field devices and PLCs"] --> I["Collector interface: timestamp, quality, exception filter"]
    I --> B["Local buffer: store and forward"]
    B --> S["Snapshot: latest value per tag"]
    S --> C["Compression filter: swinging door or similar"]
    C --> A["Archive: time-partitioned storage"]
    M["Asset model and tag metadata"] --- A
    A --> Q["Query layer: trends, aggregates, SQL, OPC UA HA"]
    Q --> U["Operators, engineers, analytics, reports"]
```

#### Tag-Centric versus Asset-Centric Models

- **Tag (point) model:** every signal is a named tag with configuration (data type, engineering units, range, sampling and compression settings). Simple and fast, but naming conventions carry the structure, and cross-asset comparison depends on discipline.
- **Asset-centric model:** a hierarchy of assets (site, line, machine) with attributes bound to tags. Templates let one definition apply to many similar machines, so analytics and displays can be reused across assets.

Stable internal identifiers should be separate from display names and device addresses. Renaming a tag or replacing a sensor then does not break history.

#### Historian Data Reduction

Historians reduce data at two points.

**Exception filtering (deadband).** The collector reports a value only if it differs from the last reported value by at least $\delta$, or a maximum interval has elapsed. This is cheap, stateless per tag, and trims traffic.

**Swinging-door compression.** The server retains only points needed to reconstruct the signal within a tolerance $\varepsilon$ by linear interpolation. From the last archived point (the pivot $(t_0, v_0)$), track the range of slopes of straight lines that pass within $\pm\varepsilon$ of every point seen so far:

$$s_{min} = \max_i \frac{v_i - \varepsilon - v_0}{t_i - t_0}, \qquad s_{max} = \min_i \frac{v_i + \varepsilon - v_0}{t_i - t_0}$$

While $s_{min} \le s_{max}$, a single line from the pivot fits all points, so none need to be stored. When a new point makes $s_{min} > s_{max}$ (the "door" closes), the previous point is archived and becomes the new pivot. Data is reconstructed by linear interpolation between archived points. Discrete or step-like signals (states, setpoints) should be configured with step (hold) interpolation instead.

The exact error guarantee depends on the implementation (see the measurements in the example below), so treat the compression tolerance as a parameter to be validated on real signals.

#### Interface Standards

**OPC UA Historical Access** defines a standard way to read stored data through the `HistoryRead` service with several modes: raw data (`ReadRaw`), processed or aggregated data (`ReadProcessed`), values at specified timestamps (`ReadAtTime`), and modified history (`ReadModified`, which exposes edits and supports audit needs). Standard aggregate definitions (for example, interpolative, time-average, minimum, maximum, count, start, end) are specified separately and give consistent semantics across vendors. Support for individual aggregates varies by product.

### Time-Series Database Architecture

#### Data Model

Most TSDBs use a variation of one of these models:

| Model | Structure | Example identity |
| --- | --- | --- |
| Metric / tags / fields | A named measurement, tags (indexed key-value identity), fields (values), timestamp | `pressure{site=plant1, line=line2, asset=press07}` with field `value` |
| Narrow table | One row per sample: `(ts, series_id, value, quality)` | Join to a metadata table by `series_id` |
| Wide table | One row per timestamp per asset, one column per signal | Compact when signals are sampled together, rigid when sensors change |

Industrial data usually also needs a **quality** per sample (for example, an OPC UA status code) and sometimes a source timestamp separate from the ingestion timestamp.

#### Storage Engine Design

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-labelledby="tsdbTitle">
<title id="tsdbTitle">Typical time-series database write and read path (svg_diagram)</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" />
<text x="360" y="24" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">TSDB Write and Read Path (svg_diagram)</text>
<rect x="20" y="70" width="110" height="60" rx="6" fill="#eef3fb" stroke="#555555" stroke-width="2" />
<text x="75" y="96" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">Batched</text>
<text x="75" y="112" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">ingest</text>
<rect x="170" y="40" width="120" height="45" rx="6" fill="#fff8e6" stroke="#555555" stroke-width="2" />
<text x="230" y="67" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">Write-ahead log</text>
<rect x="170" y="115" width="120" height="45" rx="6" fill="#fff8e6" stroke="#555555" stroke-width="2" />
<text x="230" y="142" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">In-memory buffer</text>
<rect x="340" y="115" width="150" height="45" rx="6" fill="#eaf7ee" stroke="#555555" stroke-width="2" />
<text x="415" y="135" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">Immutable blocks</text>
<text x="415" y="151" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">time-partitioned, compressed</text>
<rect x="540" y="115" width="160" height="45" rx="6" fill="#e6e0f5" stroke="#555555" stroke-width="2" />
<text x="620" y="135" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">Compaction and tiering</text>
<text x="620" y="151" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">merge, rollups, cold storage</text>
<rect x="340" y="40" width="150" height="45" rx="6" fill="#fde0dc" stroke="#555555" stroke-width="2" />
<text x="415" y="60" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">Series index</text>
<text x="415" y="76" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">tags to series IDs</text>
<rect x="250" y="220" width="220" height="50" rx="6" fill="#dbe9ff" stroke="#555555" stroke-width="2" />
<text x="360" y="242" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222222">Query engine</text>
<text x="360" y="258" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">time range, aggregates, downsampling</text>
<line x1="130" y1="100" x2="168" y2="62" stroke="#333333" stroke-width="2" marker-end="url(#tarr)" />
<line x1="130" y1="100" x2="168" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#tarr)" />
<line x1="290" y1="137" x2="338" y2="137" stroke="#333333" stroke-width="2" marker-end="url(#tarr)" />
<line x1="490" y1="137" x2="538" y2="137" stroke="#333333" stroke-width="2" marker-end="url(#tarr)" />
<line x1="290" y1="150" x2="340" y2="220" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#tarr)" />
<line x1="415" y1="160" x2="390" y2="218" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#tarr)" />
<line x1="415" y1="85" x2="415" y2="113" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#tarr)" />
<text x="640" y="245" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#555555">dashed: read path</text>
</svg>

Common design elements:

- **Write-ahead log (WAL) and in-memory buffer.** Incoming batches are appended to a log for durability and held in memory, where they can be sorted and encoded. The buffer is flushed periodically to immutable blocks.
- **Time-partitioned immutable blocks (chunks, shards).** Each block covers a time range. Range queries touch only relevant blocks, and retention deletes whole blocks cheaply.
- **Columnar layout within blocks.** Timestamps and values are stored in separate compressed columns, so scans read only what the query needs and each column compresses well.
- **Compaction.** Small blocks are merged into larger, better-compressed ones. It also resolves late and out-of-order data and applies deletions.
- **Series index.** An inverted index maps tag values to series IDs so queries filtering on tags find the right series quickly.
- **Query engine.** Executes time-range scans, aggregates by time bucket, gap filling, and joins to metadata.
- **Replication and sharding.** Data is split by time and by series hash across nodes, with replicas for availability.

LSM-tree-based engines and columnar chunk-based engines both implement variants of this pattern, with different tradeoffs for write throughput, query latency, and compaction cost.

### Lossless Compression Techniques

After the system decides which points to keep, encoding determines the bytes per point. A widely cited scheme from Facebook's in-memory TSDB paper ("Gorilla") exploits regularity in timestamps and similarity in values:

**Timestamps: delta-of-delta.** With $D_n = (t_n - t_{n-1}) - (t_{n-1} - t_{n-2})$, regular sampling yields $D_n = 0$, which can be stored in a single bit. Small jitter uses short variable-length codes.

**Values: XOR encoding.** Consecutive floating-point values are XORed:

$$x_n = \text{bits}(v_n) \oplus \text{bits}(v_{n-1})$$

If the value is unchanged, $x_n = 0$ (one bit). Otherwise only the "meaningful" middle bits of the XOR result are stored, with leading and trailing zero counts. The authors reported an average on the order of 1.37 bytes per point on their production monitoring workload. That result is workload-specific and not a general expectation.

Other techniques include integer delta and packing codecs, run-length and dictionary encoding (strings, enumerations, quality codes), and general-purpose codecs such as ZSTD or LZ4 applied on top. Compressibility depends strongly on the signal. Slowly varying or quantized values compress well, while full-precision noise in low-order bits compresses poorly. Quantizing at the source to the sensor's real resolution is often the cheapest gain.

### Cardinality

A **series** is one unique combination of identity (tags or labels). The number of series is bounded by the product of the number of distinct values of each identity dimension:

$$C \le \prod_k |V_k|$$

**Example:** 50 sites × 40 lines × 25 machines × 200 signals = 10,000,000 series. That is manageable for engines designed for it, but adding a tag with unbounded values (a batch ID, serial number, or request ID) multiplies the series count by the number of distinct values and can exhaust memory in the index.

Guidelines:

- Tags (indexed identity) should have bounded, slowly changing sets of values: site, line, asset, signal name, unit.
- Unbounded or fast-changing identifiers belong in a field, an event record, or a relational table joined by time range.
- Keep a metadata (dimension) table keyed by series ID, with names, units, ranges, asset hierarchy, and sensor lineage.
- Monitor series count growth as an operational metric.

### Querying Time-Series Data

| Query type | Purpose |
| --- | --- |
| Last value (snapshot) | Current state of a tag or asset |
| Time-range scan | Raw samples for troubleshooting, between two timestamps |
| As-of lookup | Value at a specified timestamp (with interpolation or last-known value) |
| Bucketed aggregates | Min, max, mean, count, first, last, standard deviation per time bucket |
| Time-weighted aggregates | Averages and integrals that respect irregular sampling |
| Gap filling, resampling | Align series to a common time grid |
| Window functions | Moving averages, rates, differences, counters |
| Event and batch queries | Find intervals where a condition held and fetch data for those intervals |
| Joins with master data | Combine with asset, product, order, and quality records |

**Time-weighted mean.** When data is reported by exception (stored only on change), samples are irregularly spaced. The correct average over a period weights each value by how long it held:

$$\bar{x} = \frac{\sum_i x_i\,\Delta t_i}{\sum_i \Delta t_i}, \qquad \Delta t_i = t_{i+1} - t_i$$

This applies to step (hold) interpolation. For linear interpolation, each segment contributes its trapezoid area, $\frac{(x_i + x_{i+1})}{2}\Delta t_i$. A plain arithmetic mean of stored points is biased toward whatever changes most often.

**Downsampling for display.** Plotting millions of points is neither possible nor useful. Visualization layers typically reduce points per pixel with min/max-preserving or shape-preserving downsampling so that spikes remain visible.

### Ingestion Considerations

- **Batching.** Writing points in batches of hundreds to thousands per request improves throughput, at the cost of slightly higher latency.
- **Idempotent writes.** Retries after failures must not create duplicates. Use a unique key of (series, timestamp), and define how a repeated key is handled (ignore, overwrite, or reject).
- **Late and out-of-order data.** Store-and-forward collectors send older timestamps after an outage, when newer values already exist. Verify how the engine handles out-of-order inserts (for example, accepted within a time window, or requiring a backfill path), and how compression behaves on backfilled data. Behavior varies by product.
- **Timestamps.** Store in UTC with a defined resolution (millisecond, microsecond, or nanosecond). Keep the source timestamp, and optionally the ingestion timestamp, to measure latency. Time synchronization (NTP, or PTP where tight alignment matters) underpins cross-source comparison.
- **Quality.** Preserve the quality of each sample. Aggregations should specify how bad or uncertain values are treated.
- **Transport.** Typical paths include OPC UA subscriptions and history, MQTT with payload conventions, Kafka connectors, vendor collector interfaces, native line protocols, and SQL bulk inserts.
- **Schema and metadata changes.** Sensor replacements, unit changes, and recalibration should be recorded as metadata versions so that changes in values can be explained.

### Retention, Rollups, and Tiering

Raw high-resolution data is expensive to keep forever and rarely needed at full resolution. A common pattern:

| Tier | Resolution | Typical retention | Purpose |
| --- | --- | --- | --- |
| Hot | Raw (as stored) | Days to months | Troubleshooting, detailed analysis |
| Warm | Rollups (for example 1 minute, 1 hour) | Months to years | Trends, reporting, model training |
| Cold | Aggregates or compacted files in object storage | Years, or as required by regulation | Compliance, long-term studies |

**Rollups** (continuous aggregates, materialized downsamples) should store several statistics per interval, not just the mean: minimum, maximum, count, and ideally first, last, and a spread measure. Retaining the raw data surrounding significant events (alarms, quality failures) even after routine data is downsampled preserves forensic value.

### High Availability and Deployment Topologies

```mermaid
flowchart TB
    subgraph SITE["Plant site (OT)"]
        P["PLCs and SCADA"] --> C["Collectors with store and forward"]
        C --> H["Site historian or edge TSDB"]
        H -. "local trends, operators" .-> O["Plant users"]
    end
    subgraph DMZ["Industrial DMZ"]
        R["Replicated historian or gateway, read-only"]
    end
    subgraph ENT["Enterprise or cloud (IT)"]
        T["Central TSDB or data platform"]
        A["Analytics, ML, BI, digital twin"]
        T --> A
    end
    H --> R
    R --> T
```

Typical patterns:

- **Local site historian with enterprise replication.** The plant keeps operating and recording during WAN outages. Data is forwarded to a central store for cross-site analytics.
- **Edge TSDB plus cloud platform.** Edge nodes buffer and pre-aggregate. The cloud holds long-term data and runs analytics.
- **Collectives or redundant servers.** Two or more historian servers receive the same data, and clients fail over.
- **DMZ mirror.** Data crosses the OT/IT boundary through a replication or gateway component that is read-only toward the plant side, which reduces the exposure of control networks (aligned with zone and conduit thinking from IEC 62443).

### Historians versus Time-Series Databases

| Aspect | Typical data historian | Typical TSDB |
| --- | --- | --- |
| Origin | Process industries, plant data collection | IT monitoring, IoT, analytics |
| Collection | Mature industrial interfaces (OPC, vendor drivers), buffering | Collectors and connectors (often via agents, brokers, or integration tools) |
| Data reduction | Built-in exception and compression per tag | Usually lossless compression, lossy reduction done upstream or in pipelines |
| Context model | Asset frameworks, event frames, batch records | Tags or labels, plus separate metadata tables |
| Query access | Vendor APIs, OPC UA HA, SQL-like interfaces, trend tools | SQL, specialized languages, HTTP APIs |
| Scale model | Large per-server tag counts, scale-out varies by product | Designed for horizontal scale and high cardinality (varies by product) |
| Licensing | Commonly commercial, often tag- or server-based | Open-source, source-available, and commercial options |
| Ecosystem | Industrial vendors, integrators, plant displays | Data engineering, observability, cloud and ML tooling |
| Regulated environments | Long track record, audit features | Depends on product and surrounding controls |

Neither category is universally better. The right choice depends on existing infrastructure, required integrations, operational skills, scale, licensing model, and the analytic workloads.

#### Product Landscape (Examples, Not Exhaustive)

Names, ownership, and editions change, so verify current offerings.

| Category | Examples | Notes |
| --- | --- | --- |
| Industrial historians | AVEVA PI System (formerly OSIsoft PI), AVEVA Historian, GE Vernova Proficy Historian, Honeywell Uniformance PHD, AspenTech InfoPlus.21, Siemens SIMATIC Process Historian, Rockwell FactoryTalk Historian, Emerson DeltaV Continuous Historian, Ignition Historian, Canary | Strong industrial interfaces and context models |
| General TSDBs and extensions | InfluxDB (recent major versions rebuilt on columnar open formats, version-dependent), TimescaleDB (PostgreSQL extension), QuestDB, TDengine, Apache IoTDB, kdb+ | Differ in query languages, scale model, and licensing |
| Columnar analytics engines used for time series | ClickHouse, Apache Druid, Apache Pinot | Excellent for large analytical scans, with different update and retention semantics |
| Metrics systems | Prometheus and compatible long-term stores (for example VictoriaMetrics, Thanos, Mimir) | Designed around infrastructure metrics with a pull-based model. Not typically a first choice for raw industrial event streams |
| Managed cloud services | Offered by major cloud providers | Availability and positioning change over time, verify before committing |

### Selection Criteria

| Question | Why it matters |
| --- | --- |
| How many tags or series, at what rates? | Sizing, ingest architecture, cardinality limits |
| Which collection interfaces are needed? | Native OPC and vendor driver support reduces integration effort |
| Is a per-tag asset model required? | Asset frameworks accelerate reuse across similar equipment |
| What query languages and tools must be supported? | SQL support simplifies BI and data science integration |
| What retention, rollup, and tiering is needed? | Storage cost and compliance |
| Latency and availability requirements? | Replication, failover, edge versus central |
| Regulatory needs (audit trail, integrity)? | Immutability, change history, access control |
| Operational skills and total cost? | Licensing, support, upgrade effort, staffing |
| Integration with the analytics and ML stack? | Export paths, open formats, APIs |

### Capacity Planning

Storage requirement over a retention period:

$$S = R \cdot b \cdot T_{ret} \cdot r$$

where $R$ is points per second, $b$ the average stored bytes per point after compression, $T_{ret}$ the retention in seconds, and $r$ the replication factor. Indexes, write-ahead logs, compaction headroom, and rollups add more. A rough planning margin of tens of percent is common, though the right figure depends on the engine.

**Example:** 100,000 points per second at an average of 3.6 bytes per point (the quantized-signal estimate in the example below) is about 31 GB per day, roughly 11.5 TB per year, and about 23 TB with two replicas. Applying a historian-style reduction first (for example, retaining one point in ten) would cut those figures by a similar factor, at the cost of detail.

### Implementation Example

The script below demonstrates four behaviors with simulated data: swinging-door compression and its measured interpolation error, a bit-level size estimate of Gorilla-style lossless encoding for different signal types, the bias of an arithmetic mean on exception-reported data versus a time-weighted mean, and a rollup in which the mean hides a short excursion.

```python
import math, random, struct

# ---------- 1) Swinging-door compression ----------
def swinging_door(pts, eps):
    kept = [pts[0]]
    t0, v0 = pts[0]
    smin, smax = -math.inf, math.inf
    prev = pts[0]
    for t, v in pts[1:]:
        dt = t - t0
        lo = (v - eps - v0) / dt
        hi = (v + eps - v0) / dt
        nmin, nmax = max(smin, lo), min(smax, hi)
        if nmin > nmax:                       # door closed: archive previous point
            kept.append(prev)
            t0, v0 = prev
            dt = t - t0
            smin = (v - eps - v0) / dt
            smax = (v + eps - v0) / dt
        else:
            smin, smax = nmin, nmax
        prev = (t, v)
    if kept[-1] != pts[-1]:
        kept.append(pts[-1])
    return kept

def interp_error(pts, kept):
    # max abs error of linear interpolation through kept points
    err, j = 0.0, 0
    for t, v in pts:
        while j + 1 < len(kept) - 1 and kept[j + 1][0] <= t:
            j += 1
        (ta, va), (tb, vb) = kept[j], kept[j + 1]
        est = va + (vb - va) * (t - ta) / (tb - ta) if tb != ta else va
        err = max(err, abs(est - v))
    return err

rng = random.Random(11)
N = 7200
raw = [(t, 70 + 3*math.sin(2*math.pi*t/900) + 0.5*math.sin(2*math.pi*t/97)
        + rng.gauss(0, 0.05)) for t in range(N)]
print("Swinging-door compression (1 Hz, 2 h)")
for eps in (0.05, 0.1, 0.25, 0.5):
    kept = swinging_door(raw, eps)
    print(f"  eps={eps:4.2f}  kept={len(kept):4d}/{N}  ratio={N/len(kept):5.1f}x  "
          f"max_interp_err={interp_error(raw, kept):.3f}")

# ---------- 2) Gorilla-style lossless encoding size estimate ----------
def f2b(x):
    return struct.unpack(">Q", struct.pack(">d", x))[0]

def ts_bits(ts):
    bits = 64 + 14                       # first timestamp + first delta
    prev_delta = ts[1] - ts[0]
    for i in range(2, len(ts)):
        delta = ts[i] - ts[i-1]
        d = delta - prev_delta
        if d == 0: bits += 1
        elif -63 <= d <= 64: bits += 9
        elif -255 <= d <= 256: bits += 12
        elif -2047 <= d <= 2048: bits += 16
        else: bits += 36
        prev_delta = delta
    return bits

def val_bits(vs):
    bits = 64
    prev = f2b(vs[0]); plz = ptz = None
    for v in vs[1:]:
        cur = f2b(v); x = cur ^ prev
        if x == 0:
            bits += 1
        else:
            lz = min(64 - x.bit_length(), 31)
            tz = (x & -x).bit_length() - 1
            if plz is not None and lz >= plz and tz >= ptz:
                bits += 2 + (64 - plz - ptz)
            else:
                bits += 2 + 5 + 6 + (64 - lz - tz)
                plz, ptz = lz, tz
        prev = cur
    return bits

rng = random.Random(5)
n = 100_000
# timestamps: 1 Hz with ~3% one-second jitter
ts, t = [], 1_759_700_000
for _ in range(n):
    ts.append(t)
    t += 1 + (rng.choice((-1, 1)) if rng.random() < 0.03 else 0)
# quantized temperature (0.1 C) vs unquantized noisy float vs steady integer-valued
quant = [round(70 + 3*math.sin(2*math.pi*i/900) + rng.gauss(0, 0.05), 1) for i in range(n)]
noisy = [70 + 3*math.sin(2*math.pi*i/900) + rng.gauss(0, 0.05) for i in range(n)]
steady = [round(1500 + (0 if rng.random() < 0.95 else rng.choice((-1, 1))), 0) for _ in range(n)]
tb = ts_bits(ts)
print("\nGorilla-style lossless size estimate (raw = 16 B/point)")
for name, vs in (("quantized 0.1 C", quant), ("unquantized float", noisy), ("steady integer-valued", steady)):
    total = (tb + val_bits(vs)) / 8 / n
    print(f"  {name:22s} ts={tb/8/n:5.2f} B  value={val_bits(vs)/8/n:5.2f} B  "
          f"total={total:5.2f} B/pt  ratio={16/total:5.1f}x")

# ---------- 3) Arithmetic vs time-weighted mean for report-by-exception data ----------
rng = random.Random(21)
T = 86_400
levels = (40.0, 60.0, 80.0)
truth, cur, hold = [], 40.0, 0
change = [(0, cur)]
for t in range(T):
    if hold == 0:
        new = rng.choice(levels)
        if new != cur:
            cur = new
            change.append((t, cur))
        hold = int(rng.expovariate(1/1800)) + 1 if cur != 40.0 else int(rng.expovariate(1/300)) + 1
    hold -= 1
    truth.append(cur)
true_mean = sum(truth) / T
arith = sum(v for _, v in change) / len(change)
tw, ends = 0.0, [t for t, _ in change[1:]] + [T]
for (t, v), e in zip(change, ends):
    tw += v * (e - t)
tw /= T
print("\nReport-by-exception data, 24 h, step signal")
print(f"  stored points      : {len(change)}")
print(f"  true mean (1 Hz)   : {true_mean:.2f}")
print(f"  arithmetic mean    : {arith:.2f}")
print(f"  time-weighted mean : {tw:.2f}")

# ---------- 4) Rollups: mean hides a spike, max keeps it ----------
rng = random.Random(8)
series = [70 + rng.gauss(0, 0.1) for _ in range(3600)]
series[1805] += 25; series[1806] += 25      # 2 s excursion in minute 30
rows = []
for m in range(60):
    w = series[m*60:(m+1)*60]
    rows.append((m, min(w), max(w), sum(w)/len(w), len(w)))
base = sum(r[3] for i, r in enumerate(rows) if i != 30) / 59
print("\nRollup: 3600 raw points -> 60 rows (min, max, mean, count)")
print(f"  typical minute mean : {base:.2f}")
print(f"  minute 30  mean={rows[30][3]:.2f}  max={rows[30][2]:.2f}  min={rows[30][1]:.2f}")
```

**Output**

```plaintext
Swinging-door compression (1 Hz, 2 h)
  eps=0.05  kept=2673/7200  ratio=  2.7x  max_interp_err=0.092
  eps=0.10  kept= 587/7200  ratio= 12.3x  max_interp_err=0.191
  eps=0.25  kept= 151/7200  ratio= 47.7x  max_interp_err=0.430
  eps=0.50  kept=  80/7200  ratio= 90.0x  max_interp_err=0.896

Gorilla-style lossless size estimate (raw = 16 B/point)
  quantized 0.1 C        ts= 0.18 B  value= 3.45 B  total= 3.64 B/pt  ratio=  4.4x
  unquantized float      ts= 0.18 B  value= 6.50 B  total= 6.68 B/pt  ratio=  2.4x
  steady integer-valued  ts= 0.18 B  value= 0.17 B  total= 0.36 B/pt  ratio= 44.8x

Report-by-exception data, 24 h, step signal
  stored points      : 36
  true mean (1 Hz)   : 70.05
  arithmetic mean    : 57.78
  time-weighted mean : 70.05

Rollup: 3600 raw points -> 60 rows (min, max, mean, count)
  typical minute mean : 70.00
  minute 30  mean=70.86  max=95.09  min=69.78
```

**Reading the results**

- **Swinging door:** compression ratios ranged from 2.7× to 90× as the tolerance grew. At a tolerance of 0.05 (about the noise level) compression is poor, because the algorithm must keep points to follow the noise. In this implementation variant, which archives the last actual in-corridor point, the measured maximum interpolation error was roughly 1.8 to 1.9 times the configured tolerance, not at most the tolerance. Products define and document this behavior differently, so validate the guarantee of a specific product against its documentation and your own signals, and choose the tolerance as a fraction of the accuracy actually needed.
- **Lossless encoding:** the size estimate counts encoded bits for the published delta-of-delta and XOR scheme, ignoring block headers and index overhead, so real engines differ. Timestamps cost almost nothing here (0.18 bytes per point). Values dominate, and their cost depends on the signal: about 3.5 bytes for values quantized to 0.1 °C, about 6.5 bytes for unquantized noisy floats, and about 0.17 bytes for a steady value. Compression ratios of 4.4×, 2.4×, and 44.8× follow. Quantizing to real sensor resolution is therefore a cheap way to improve compression.
- **Time-weighted versus arithmetic mean:** only 36 points were stored for the 24-hour step signal. The arithmetic mean of those stored points (57.78) was off by about 12 units from the true mean, because the signal spent short intervals at some levels and long intervals at others while each change produced exactly one stored point. The time-weighted mean (70.05) matched the true mean exactly, because hold interpolation reconstructs a step signal reported on each change.
- **Rollups:** compressing 3,600 raw points to 60 rows kept the bulk of the information. Minute 30 contained a 2-second excursion of +25 units. Its mean (70.86) rose by less than one unit above typical (70.00), while its max (95.09) clearly exposes it. A mean-only rollup would have hidden the event.
- All data is synthetic. Real signals vary in noise, quantization, and sampling behavior, so measure on representative data before sizing.

### Illustrative Configuration

The snippets below show typical shapes of TSDB configuration. They were not executed here. Syntax, option names, and defaults are version-dependent, and some vendors have been reworking compression terminology and APIs in recent releases, so check the documentation of the product and version in use.

```sql
-- TimescaleDB-style (PostgreSQL extension)
CREATE TABLE readings (
  ts      timestamptz      NOT NULL,
  tag_id  integer          NOT NULL,
  value   double precision,
  quality integer          NOT NULL DEFAULT 0   -- OPC UA StatusCode, 0 = Good
);
SELECT create_hypertable('readings', 'ts', chunk_time_interval => INTERVAL '1 day');
CREATE UNIQUE INDEX ON readings (tag_id, ts);   -- idempotent writes by (series, time)

-- Metadata kept relational, keyed by tag_id
CREATE TABLE tags (
  tag_id   integer PRIMARY KEY,
  name     text    NOT NULL,
  unit     text,
  asset    text,
  eng_lo   double precision,
  eng_hi   double precision
);

-- Rollup that keeps min, max, mean and count
CREATE MATERIALIZED VIEW readings_1m
WITH (timescaledb.continuous) AS
SELECT time_bucket('1 minute', ts) AS bucket, tag_id,
       min(value) AS v_min, max(value) AS v_max, avg(value) AS v_avg, count(*) AS n
FROM readings
GROUP BY bucket, tag_id;

-- Compression and retention policies
ALTER TABLE readings SET (timescaledb.compress,
                          timescaledb.compress_segmentby = 'tag_id',
                          timescaledb.compress_orderby   = 'ts DESC');
SELECT add_compression_policy('readings', INTERVAL '7 days');
SELECT add_retention_policy('readings', INTERVAL '2 years');
```

```plaintext
# InfluxDB line protocol: measurement, bounded tags, fields, nanosecond timestamp
pressure,site=plant1,line=line2,asset=press07,signal=hydraulic value=182.4,quality=0i 1759738530250000000
```

### Operations and Observability

| Signal | What it reveals |
| --- | --- |
| Ingest rate and write latency | Whether the store keeps up with sources |
| Write rejections, out-of-order and duplicate counts | Data quality and collector behavior |
| Collector buffer depth and forward lag | Network or server outages, recovery progress |
| Series count and growth rate | Cardinality problems before they become outages |
| Disk usage, compaction backlog | Storage planning, compaction falling behind |
| Query latency by type (percentiles) | User experience, need for rollups or indexes |
| Replication lag, failover events | Availability and data-loss risk |
| Compression ratio over time | Changes in signal character or configuration drift |
| Data freshness per tag (age of last sample) | Silent source failures, distinguishing "unchanged" from "stopped reporting" |

Backup and restore should be tested, including point-in-time recovery where required. Upgrades should be rehearsed, since storage format and index changes can be significant.

### Security and Governance

- **Network segmentation.** Place replication and access components in a DMZ, and keep control networks isolated, in line with IEC 62443-style zone and conduit practice.
- **Authentication, authorization, and audit.** Enforce least privilege per tag, asset, or tenant. Log reads of sensitive data and all configuration changes.
- **Data integrity.** In regulated industries, electronic records may need immutability or audited change history (for example, as expected under 21 CFR Part 11 and data-integrity principles such as ALCOA+). Use features that expose edits (such as modified-history reads) and restrict who may alter stored data.
- **Retention and deletion.** Align retention with regulation, contract, and privacy requirements. Time-partitioned designs make retention enforcement cheap.
- **Intellectual property.** Process parameters and recipes embedded in tag data can be sensitive. Apply access control and encryption in transit and at rest where supported.
- **Lineage and metadata versioning.** Track unit changes, scaling changes, and sensor replacements so that historical data remains interpretable.

### Common Pitfalls

- Using high-cardinality values (batch ID, serial number) as indexed tags, which explodes the series index.
- Averaging exception-reported data with a plain mean, or rolling up only the mean and losing excursions.
- Assuming the configured compression tolerance is a hard error bound without verifying the product's definition.
- Applying lossy compression suited to trending to data needed for spectral or forensic analysis.
- Using linear interpolation for discrete, state-like tags (or step interpolation for continuous ones).
- Ignoring out-of-order and backfilled data from store-and-forward collectors, which then reject, overwrite, or leave gaps.
- Storing local time without time zones, or mixing source and ingestion timestamps.
- Dropping quality codes, so bad readings are averaged with good ones.
- Treating "no new value" as "unchanged" when the collector may have failed. Use heartbeats or freshness monitoring.
- No stable series identifier, so a rename or sensor swap breaks history continuity.
- Sizing from raw averages and ignoring index, compaction, replication, and rollup overhead.
- Forgetting that dashboards and ad hoc queries can overload the same store that ingests production data. Use query limits, caches, and rollups.

### Conclusion

Data historians and time-series databases solve the same core problem, storing and serving large volumes of time-stamped industrial data, from different starting points. Historians contribute mature plant connectivity, per-tag data reduction, and asset context. TSDBs contribute scalable storage engines, open query interfaces, and a broad analytics ecosystem. In either case, good results depend on the same disciplines: bounded identity design and cardinality control, deliberate separation of lossy reduction from lossless encoding, time-aware aggregation, rollups that preserve extremes, tolerant ingestion of late data, tiered retention, tested availability, and governance that keeps the data trustworthy and interpretable over its lifetime.

**Related Topics**

- Contextualization, asset models, and unified namespace design
- OPC UA Historical Access and aggregate definitions
- Stream processing and event-time windowing for industrial data
- Data lakes, lakehouse formats, and cold storage for sensor data
- Downsampling and visualization techniques for large time series
- Anomaly detection and feature extraction on stored time series
- Edge computing architectures with store-and-forward replication
- Data quality engineering for sensor data
- Regulatory data integrity (21 CFR Part 11, ALCOA+) for process records
- Capacity planning and cost modeling for industrial data platforms
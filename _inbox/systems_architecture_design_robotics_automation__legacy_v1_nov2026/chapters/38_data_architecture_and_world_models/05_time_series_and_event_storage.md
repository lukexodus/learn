## Time Series and Event Storage


### Overview

Robotic and automation systems continuously produce two fundamentally different kinds of records:

- **Time series**: ordered samples of a quantity over time (joint angles, motor currents, battery voltage, IMU readings, pose estimates, camera frames).
- **Events**: discrete, semantically meaningful occurrences with an identity and a cause (task started, gripper closed, obstacle detected, fault latched, operator override, behavior-tree node changed status).

Both must be captured with trustworthy timestamps, stored durably under tight edge constraints (limited disk, power loss, intermittent connectivity), and later queried for monitoring, debugging, replay, analytics, compliance, and model training. A **world model** (the system's structured, time-varying representation of itself and its environment) is only as auditable as the history behind it. Storage design determines whether you can answer questions like "what did the robot believe at the moment it decided to stop?"

**Key Points**

- Time series favor append-only, time-partitioned, compressed storage. Events favor ordered, immutable, uniquely identified records.
- Timestamps are the backbone: clock choice, synchronization, and the distinction between event time and ingestion time determine whether history is usable.
- No single technology fits every stream. A typical architecture uses indexed log files at the edge, a time-series database for scalar metrics, an event log for discrete facts, and columnar/object storage for long-term analytics.
- Edge reliability (buffering, durability, flash wear, backpressure, store-and-forward) is often harder than the database choice.
- Retention, downsampling, and cataloging are design requirements from day one, not afterthoughts.

### Data Taxonomy and Characteristics

| Category | Examples | Typical Rate | Typical Size | Access Pattern | Suggested Store |
| --- | --- | --- | --- | --- | --- |
| **Scalar metrics** | Battery %, temperatures, CPU load, motor current | 0.1 Hz to 1 kHz | Bytes | Windowed aggregates, last value, alerts | TSDB |
| **High-rate signals** | IMU, joint states, encoder ticks, force/torque | 100 Hz to several kHz | Tens to hundreds of bytes | Range scan, plotting, replay | MCAP / columnar files |
| **Bulk sensor data** | Camera frames, lidar scans, depth maps | 5 to 60 Hz | 100 KB to many MB | Time-range extraction, replay, ML | MCAP / video container + object store |
| **State snapshots** | Pose estimates, object tracks, occupancy summaries | 1 to 100 Hz | Bytes to KB | As-of lookup, history | TSDB or bitemporal table |
| **Events** | Task lifecycle, faults, mode changes, operator actions | Bursty, 0 to 100 Hz | 100 B to few KB | Filter by type/run, causal tracing | Event log + queryable index |
| **Logs** | Text diagnostics, `/rosout`-style messages | Bursty | 100 B to KB | Text search, severity filter | Log store or event log |
| **Traces** | Latency spans across components | High | 100 B | Latency analysis | Tracing backend |
| **Commands / setpoints** | Velocity commands, goals, parameters | 10 to 1000 Hz | Bytes to KB | Correlate with state for debugging | Same store as signals |

#### Data volume arithmetic

For a set of streams with rates $f_i$ (Hz) and message sizes $s_i$ (bytes), the raw daily volume with compression ratio $\kappa$ is:

$$V_{day} = \frac{86400}{\kappa}\sum_i f_i\, s_i$$

| Stream | Rate | Message Size | Raw Throughput |
| --- | --- | --- | --- |
| 1080p RGB camera, uncompressed (1920 × 1080 × 3 B) | 30 Hz | 6,220,800 B | about 186.6 MB/s |
| 3D lidar, 100,000 points × 16 B | 10 Hz | 1.6 MB | 16 MB/s |
| IMU (7 doubles including stamp) | 400 Hz | 56 B | 22.4 kB/s |
| 7-DOF joint state (position, velocity, effort + stamp) | 1 kHz | 176 B | 176 kB/s |
| Battery and thermal telemetry | 1 Hz | 64 B | 64 B/s |

Uncompressed lidar alone is about 1.38 TB/day, and the raw camera is about 16.1 TB/day. This is why bulk streams are almost never stored raw continuously. They are encoded (H.264/H.265, point-cloud compression), triggered, or tiered, whereas scalar and event data is cheap enough to keep indefinitely.

### Reference Architecture

(svg_diagram) The following diagram shows a typical edge-to-cloud pipeline.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="800" height="450" role="img" aria-label="Time Series and Event Storage Pipeline (svg_diagram)">
<title>Time Series and Event Storage Pipeline (svg_diagram)</title>
<rect width="800" height="450" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Time Series and Event Storage Pipeline (svg_diagram)</text>
<rect x="10" y="40" width="230" height="290" rx="10" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="125" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Edge (robot)</text>
<rect x="25" y="70" width="200" height="50" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="125" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Sensors and control loop</text>
<rect x="25" y="135" width="200" height="50" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="125" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Ring buffer / lock-free queue</text>
<rect x="25" y="200" width="200" height="50" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="125" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Local recorder (MCAP / WAL)</text>
<rect x="25" y="265" width="200" height="50" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="125" y="295" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Store-and-forward queue</text>
<line x1="125" y1="120" x2="125" y2="135" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="125" y1="185" x2="125" y2="200" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="125" y1="250" x2="125" y2="265" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="280" y="40" width="240" height="290" rx="10" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="400" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Ingest</text>
<rect x="295" y="90" width="210" height="70" rx="6" fill="#ffffff" stroke="#f9a825" />
<text x="400" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Message bus / gateway</text>
<text x="400" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">MQTT, Kafka, NATS, DDS</text>
<rect x="295" y="190" width="210" height="70" rx="6" fill="#ffffff" stroke="#f9a825" />
<text x="400" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Stream processing</text>
<text x="400" y="238" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">validate, dedupe, enrich</text>
<line x1="400" y1="160" x2="400" y2="190" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="550" y="40" width="240" height="290" rx="10" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="670" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Storage tiers</text>
<rect x="565" y="70" width="210" height="50" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="670" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Hot: time-series DB (days)</text>
<rect x="565" y="135" width="210" height="50" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="670" y="165" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Warm: Parquet in object store</text>
<rect x="565" y="200" width="210" height="50" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="670" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Cold: MCAP archive</text>
<rect x="565" y="265" width="210" height="50" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="670" y="295" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Event log and run catalog</text>
<line x1="670" y1="120" x2="670" y2="135" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="670" y1="185" x2="670" y2="200" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="240" y1="175" x2="280" y2="175" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="520" y1="175" x2="550" y2="175" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="150" y="375" width="500" height="55" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="1.5" />
<text x="400" y="407" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Consumers: dashboards, replay, analytics, ML training</text>
<line x1="400" y1="330" x2="400" y2="375" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="330" x2="600" y2="375" stroke="#37474f" stroke-width="1.5" marker-end="url(#arr)" />
<text x="410" y="355" font-family="sans-serif" font-size="11" fill="#111111">live</text>
<text x="610" y="355" font-family="sans-serif" font-size="11" fill="#111111">queries</text>
</svg>

#### Store-and-forward interaction

A robot cannot assume continuous connectivity. The edge keeps a durable local queue and advances a cursor only after the ingest side acknowledges persistence.

```mermaid
sequenceDiagram
    participant C as Control and Sensors
    participant R as Edge Recorder
    participant Q as Local Durable Queue
    participant G as Ingest Gateway
    participant S as Storage
    C->>R: stamped samples and events
    R->>Q: append record with sequence n
    loop while link is up
        Q->>G: batch of records n to m
        G->>S: idempotent write, dedupe by key
        S-->>G: ack
        G-->>Q: ack m, advance cursor
    end
    Note over Q,G: link down, queue grows, low priority data dropped at cap
    Q->>G: resume from cursor, backfill
```

### Time Fundamentals

#### Clock types

| Clock | Properties | Appropriate Use |
| --- | --- | --- |
| **Monotonic (steady)** | Never jumps backward, arbitrary epoch, local to one host | Durations, ages, timeouts, scheduling |
| **Wall clock (UTC)** | Human-meaningful, can step when synchronized (NTP) | Cross-machine stamps, audit, catalogs |
| **Hardware / sensor clock** | Stamped at acquisition by sensor, FPGA, or NIC | Best estimate of true measurement time |
| **Simulated clock** | Driven by a simulator or replay tool | Simulation, deterministic replay |
| **Logical / hybrid logical clock** | Counters that capture causality | Ordering across nodes without perfect sync |

Recommendations:

- Store timestamps as **signed 64-bit integer nanoseconds since the Unix epoch (UTC)**. This avoids floating-point precision loss, and $2^{63}$ ns is roughly 292 years, so the range extends to about the year 2262.
- Record **both** a monotonic stamp and a wall-clock stamp for critical records, so you can detect clock steps after the fact.
- Never mix simulated and real time in one store without a `clock_domain` tag.

#### Event time vs. ingestion time vs. processing time

| Time | Meaning | Source |
| --- | --- | --- |
| **Event (acquisition) time** | When the phenomenon occurred or was measured | Sensor or producing node |
| **Ingestion time** | When the storage layer received the record | Gateway/database |
| **Processing time** | When a consumer handled the record | Consumer |

Always persist event time as the primary ordering key and ingestion time as metadata. If only the receive time is available, the event time estimate is $t_{event} \approx t_{rx} - \ell_{pipeline}$, where $\ell_{pipeline}$ is the transport and processing latency. That latency varies, so the error appears as jitter in the data.

#### Clock offset and drift

A local clock relates to a reference clock as:

$$\theta(t) = \theta_0 + \rho\,(t - t_0)$$

Here $\theta_0$ is the initial offset and $\rho$ is the drift rate (dimensionless, often quoted in ppm). A free-running crystal oscillator at 50 ppm can drift up to $50\times10^{-6} \times 86400 = 4.32$ s per day, which is enough to scramble cross-robot event ordering. Typical mitigations are NTP (usually millisecond-class accuracy over a LAN or WAN, depending on conditions) and PTP/IEEE 1588 with hardware timestamping (sub-microsecond is achievable on suitable hardware and networks). Store the synchronization status (offset estimate, sync source, lock state) as a time series itself, so data collected while unsynchronized can be flagged.

#### Out-of-order and late data

Distributed producers deliver records out of order. A **watermark** declares how far event time is considered complete:

$$W_t = \max_i\, t^{evt}_i - \delta_{late}$$

Records with event time below $W_t$ are *late*. The tolerance $\delta_{late}$ trades result latency against completeness. Late data policy options:

1. Accept and merge (re-open the affected time bucket and recompute rollups).
2. Accept into a "late" side table and reconcile in batch.
3. Reject and log (acceptable only for non-critical metrics).

#### Alignment, interpolation, and as-of semantics

Different streams are sampled at different instants. Common alignment operations for a query time $t_q$:

- **Zero-order hold / as-of** (latest value at or before $t_q$), appropriate for discrete or slowly varying state: $x(t_q) = x(t_k),\ t_k=\max\{t_i \le t_q\}$
- **Linear interpolation** between neighbors $(t_0, x_0)$ and $(t_1, x_1)$, appropriate for smooth continuous scalars:

$$x(t_q) = x_0 + \frac{t_q - t_0}{t_1 - t_0}\,(x_1 - x_0)$$

- **Spherical linear interpolation (slerp)** for orientations (quaternions). Component-wise linear interpolation of rotations is incorrect.
- **Time-weighted average** for irregular samples under zero-order hold:

$$\bar{x} = \frac{1}{T}\sum_i x_i\,\Delta t_i$$

Do not interpolate across large gaps. Return a gap marker when $t_1 - t_0$ exceeds a per-stream maximum.

**Key Points**

- Persist event time and ingestion time separately, and keep sync-quality metadata.
- Use integer nanoseconds in UTC. Document the clock domain for every stream.
- Alignment is a query-time decision. Store raw samples with their native stamps.

### Storage Technology Landscape

| Option | Model | Strengths | Weaknesses | Robotics Fit |
| --- | --- | --- | --- | --- |
| **rosbag2 + MCAP / SQLite3 plugin** | Append-only indexed log files | Records heterogeneous topics, preserves schemas, direct replay | Not a query engine, large files need catalog | Primary edge recording and replay |
| **MCAP (standalone)** | Self-describing container with chunks and indexes | Random access by time/topic, compression, ROS-independent | Needs tooling for analytics | Archives, cross-framework logging |
| **TimescaleDB** | PostgreSQL extension (hypertables, chunking) | Full SQL, joins with relational metadata, compression, continuous aggregates | Operational weight, tuning for high-cardinality | Fleet telemetry, hot tier |
| **InfluxDB** | Purpose-built TSDB (measurement, tags, fields) | Easy ingest (line protocol), retention policies | Query language and architecture differ across major versions | Metrics, dashboards |
| **QuestDB / ClickHouse** | Columnar, high-ingest analytical stores | Very fast scans and aggregates | Less suited to point updates | Large-scale analytics |
| **Prometheus / VictoriaMetrics** | Pull-based metrics (labels + samples) | Excellent for alerting and fleet health | Not for high-rate signals or events | Operational monitoring |
| **Parquet + object storage** | Columnar files partitioned by time/robot | Cheap, scalable, engine-agnostic (DuckDB, Spark) | No transactions by itself, small-file problems | Warm/cold analytics, ML datasets |
| **Kafka / Redpanda / NATS JetStream** | Partitioned, replicated commit log | Durable ordered streams, replay, fan-out | Operational complexity, not a query store | Event backbone |
| **Dedicated event stores (e.g., EventStoreDB)** | Stream-per-aggregate append-only log | Native event-sourcing semantics, optimistic concurrency | Specialized skillset | Mission and task audit trails |
| **SQLite (WAL mode)** | Embedded relational | Zero administration, transactional, tiny footprint | Single writer, limited scale | Edge event store and metadata |
| **RocksDB / LMDB** | Embedded key-value (LSM / B+tree) | High write rate, ordered keys | You build the query layer | Edge buffering, custom indexes |

#### Selection guide

| Requirement | Prefer |
| --- | --- |
| Record everything for debugging and replay | MCAP via rosbag2 (chunk compression enabled) |
| Dashboards and alerts over fleet metrics | Prometheus-style or TSDB |
| SQL joins between telemetry and mission/robot metadata | TimescaleDB or a columnar store with relational catalog |
| Large-scale analytics and ML training sets | Parquet on object storage |
| Auditable, ordered, replayable decisions | Event log (Kafka-style) and/or event store |
| Embedded, power-fail-safe local store | SQLite WAL or RocksDB |

### Time-Series Database Internals

Understanding internals explains tuning knobs and failure modes regardless of the product chosen.

#### Data model

| Concept | Meaning | Examples |
| --- | --- | --- |
| **Series** | A unique combination of metric name and identifying dimensions | `joint_temp{robot=amr-01, joint=3}` |
| **Sample / point** | (timestamp, value) pair within a series | `(1700000000000000000, 41.7)` |
| **Tags / labels** | Indexed, low-cardinality dimensions | robot, site, joint, software version |
| **Fields / columns** | Non-indexed measured values | temperature, current |

#### Write path (typical)

1. Append to a **write-ahead log (WAL)**: a sequential on-disk log that makes acknowledged writes recoverable after a crash.
2. Insert into an in-memory structure (memtable/cache), organized by series and time.
3. Periodically flush to immutable, time-partitioned, compressed segments (chunks, shards, TSM files, parts).
4. Background compaction merges small segments, applies retention, and builds rollups.

Because recent data is hot and old data is immutable, writes are sequential and reads on recent ranges hit memory or recently written blocks.

#### Compression techniques

| Technique | Applies To | Idea |
| --- | --- | --- |
| **Delta-of-delta** | Timestamps | Store second differences, which are zero for regular sampling |
| **XOR / Gorilla-style** | Floats | XOR consecutive values and encode only the meaningful bits |
| **Run-length encoding** | Repeated or boolean values | Store value plus run count |
| **Dictionary encoding** | Strings with few distinct values | Replace by integer codes |
| **General-purpose codecs (zstd, lz4)** | Whole blocks | Final entropy/dictionary compression stage |

For timestamps $t_i$, define the delta $\Delta_i = t_i - t_{i-1}$ and the delta-of-delta:

$$D_i = \Delta_i - \Delta_{i-1} = t_i - 2t_{i-1} + t_{i-2}$$

At a perfectly regular 1 kHz rate, $\Delta_i = 10^6$ ns and $D_i = 0$, which an encoder can represent in about one bit. Real clocks jitter, so $D_i$ is small but non-zero. The Gorilla paper (Facebook, 2015) reports an average around 1.37 bytes per point (from 16 bytes uncompressed) on its production workload. Robotic data with noisy floating-point sensor values will typically compress less well. [Inference] Expect meaningfully lower ratios for noisy high-bit-depth signals than for slowly changing metrics, and benchmark with your own data.

#### Series cardinality

The number of active series is bounded by the product of distinct tag values:

$$N_{series} \le \prod_{j} |V_j|$$

For example, 200 robots × 50 metrics × 10 joints gives at most 100,000 series, which most TSDBs handle comfortably. Adding a tag with unbounded values (task ID, request ID, random UUID) multiplies this without bound and degrades index memory, ingest, and query performance. Put unbounded identifiers in **fields** or in an event store, not in tags.

#### Chunking and partitioning

Time-partitioned chunks make retention an inexpensive operation (drop whole chunks) and let queries prune by time range. Common guidance is to choose a chunk interval so that the most recent chunks, including their indexes, fit comfortably in memory. Exact recommendations vary by product and version, so verify against vendor documentation.

#### Rollups and downsampling

Downsampling reduces storage by the ratio of window length to sample period. Store **multiple aggregates** (min, max, mean, count), not only the mean, because averaging hides transient spikes such as current peaks or shocks.

| Tier | Resolution | Retention | Contents |
| --- | --- | --- | --- |
| Raw | Native (e.g., 1 kHz) | 7 days | All samples |
| Rollup 1 | 1 second | 90 days | min, max, mean, count |
| Rollup 2 | 1 minute | Years | min, max, mean, count |

Arithmetic for one 1 kHz double-precision channel:

- Raw: $1000 \times 8 = 8000$ B/s, which is 691.2 MB/day and about 4.84 GB for a 7-day window (before compression).
- 1-minute rollup with three aggregates: $3 \times 8 = 24$ B per minute, 34,560 B/day, about 12.6 MB/year.
- Reduction factor per day: $691{,}200{,}000 / 34{,}560 = 20{,}000$.

For visualization of long ranges, use a shape-preserving downsampler such as **Largest-Triangle-Three-Buckets (LTTB)** instead of averaging.

### File-Based Recording: rosbag2 and MCAP

#### MCAP structure

**MCAP** is an open container format for timestamped, multi-channel message logs. It is self-describing (schemas are embedded), supports multiple message encodings, and is designed for append-friendly writing with indexes for efficient time-range reads.

| Record | Purpose |
| --- | --- |
| **Header / Footer** | File identification, summary offsets |
| **Schema** | Message type definition (e.g., ROS 2 message definition, JSON Schema, Protobuf descriptor) |
| **Channel** | A topic bound to a schema and message encoding |
| **Message** | Payload with `log_time` and `publish_time` |
| **Chunk** | Compressed batch of messages (zstd or lz4 supported) |
| **Message Index / Chunk Index** | Per-chunk and per-file indexes enabling seek by time and channel |
| **Attachment / Metadata** | Calibration files, configuration, run descriptors |
| **Statistics / Summary section** | Message counts, time ranges for quick inspection |

Chunk-level compression keeps the file randomly accessible by time, because only the needed chunks are decompressed.

#### Recording with rosbag2

**Example**

```bash
# Record selected topics to MCAP, splitting files every 5 minutes
ros2 bag record -s mcap -o run_0007 \
  --max-bag-duration 300 \
  --storage-config-file mcap_options.yaml \
  /tf /joint_states /imu/data /events

# Inspect metadata (duration, message counts per topic)
ros2 bag info run_0007

# Replay at half speed starting 30 s into the recording
ros2 bag play run_0007 --rate 0.5 --start-offset 30
```

```yaml
# mcap_options.yaml
# Key names and accepted values depend on the rosbag2_storage_mcap version.
# Verify against the plugin documentation for your ROS 2 distribution.
chunkSize: 4194304
compression: "Zstd"
compressionLevel: "Fast"
```

Practical notes (behavior may vary by distribution and plugin version):

- Specify the storage plugin explicitly (`-s mcap` or `-s sqlite3`), because the default has differed across ROS 2 releases.
- With MCAP, prefer chunk-level compression over whole-file compression (`--compression-mode file`). File-level compression requires decompressing the entire file before reading and discards the benefit of the index.
- Sensor topics are often published with `BEST_EFFORT` reliability. Use `--qos-profile-overrides-path` so the recorder's subscription is compatible and does not silently record nothing.
- Run the recorder in a **separate process** from the control loop and give it enough disk bandwidth margin. Dropped messages in a bag usually indicate the recorder fell behind.

#### Writing and reading MCAP directly (Python)

**Example**

```python
import json
from mcap.reader import make_reader
from mcap.writer import Writer

BASE_NS = 1_700_000_000_000_000_000
schema_def = json.dumps({
    "type": "object",
    "properties": {"battery_pct": {"type": "number"}},
}).encode()

with open("telemetry.mcap", "wb") as f:
    writer = Writer(f)
    writer.start(profile="", library="example-recorder")
    schema_id = writer.register_schema(
        name="Battery", encoding="jsonschema", data=schema_def
    )
    channel_id = writer.register_channel(
        topic="/robot/battery", message_encoding="json", schema_id=schema_id
    )
    for i in range(5):
        t = BASE_NS + i * 1_000_000_000
        writer.add_message(
            channel_id=channel_id,
            log_time=t,
            publish_time=t,
            data=json.dumps({"battery_pct": 80 - i}).encode(),
        )
    writer.finish()

with open("telemetry.mcap", "rb") as f:
    reader = make_reader(f)
    for schema, channel, message in reader.iter_messages(
        topics=["/robot/battery"],
        start_time=BASE_NS + 1_000_000_000,
        end_time=BASE_NS + 3_000_000_000,
    ):
        print(channel.topic, message.log_time, json.loads(message.data))
```

**Output** (illustrative; the inclusive/exclusive treatment of `end_time` should be verified against your library version)

```plaintext
/robot/battery 1700000001000000000 {'battery_pct': 79}
/robot/battery 1700000002000000000 {'battery_pct': 78}
```

The `pip install mcap` package provides the reader and writer. Decoding ROS 2 CDR messages is handled by the companion `mcap-ros2-support` package.

#### Crash and power-loss behavior

A file that was not closed cleanly lacks its summary section and footer. Indexed readers may fail or fall back to slower scanning. The MCAP command-line tool provides a recovery command for rebuilding indexes from a truncated file (availability and options depend on tool version). Mitigate by splitting files into short segments (minutes, not hours), so a crash loses at most one open segment's index, not an entire mission.

### Event Storage and Event Sourcing

#### What qualifies as an event

An event is an **immutable fact** stating that something happened, expressed in the past tense, with an identity, time, source, and enough context to interpret it independently.

| Event Class | Examples |
| --- | --- |
| **Lifecycle** | `task.accepted`, `task.started`, `task.completed`, `task.aborted` |
| **State transition** | `mode.changed(AUTO→MANUAL)`, `bt.node.status_changed`, `gripper.closed` |
| **Perception** | `object.detected`, `object.lost`, `localization.degraded` |
| **Fault / diagnostic** | `motor.overcurrent`, `sensor.timeout`, `safety.protective_stop` |
| **Human interaction** | `operator.override`, `operator.goal_set`, `estop.pressed` |
| **System** | `software.updated`, `config.changed`, `clock.stepped` |

Sources in ROS 2 stacks include diagnostic aggregators, behavior-tree status-change loggers (BehaviorTree.CPP offers file and SQLite loggers, subject to version), custom event topics, and mission executives.

#### Event envelope

**Example**

```json
{
  "event_id": "01J9Z3K8Q2X5V7M4N6P8R0T2WY",
  "type": "robot.task.state_changed",
  "schema_version": 2,
  "source": "amr-01/mission_executor",
  "run_id": "run-2026-10-24-0007",
  "seq": 1842,
  "event_time_ns": 1700000002000000000,
  "ingest_time_ns": 1700000002004100000,
  "correlation_id": "task-pick-17",
  "causation_id": "01J9Z3K8P9A1B3C5D7E9F1G3HJ",
  "severity": "INFO",
  "payload": {
    "task_id": "pick-17",
    "from": "NAVIGATING",
    "to": "GRASPING"
  }
}
```

| Field | Purpose |
| --- | --- |
| `event_id` | Globally unique, sortable ID (ULID/UUIDv7-style) used for deduplication |
| `type` + `schema_version` | Routing and safe schema evolution |
| `source`, `run_id` | Provenance and grouping |
| `seq` | Per-source monotonically increasing counter, which exposes gaps and reordering |
| `event_time_ns` / `ingest_time_ns` | Event vs. ingestion time |
| `correlation_id` | Groups all events belonging to one task or transaction |
| `causation_id` | Points to the event that directly triggered this one, enabling causal graph reconstruction |
| `payload` | Type-specific body |

The CloudEvents specification defines a similar standardized envelope that can be adopted instead of a bespoke format.

#### Event sourcing

In **event sourcing**, the append-only event log is the source of truth and the current state is a **left fold** of the events with a pure transition function $f$:

$$S_n = f(\,\cdots f(f(S_0, e_1), e_2)\cdots, e_n)$$

Requirements and consequences:

- $f$ must be deterministic and free of side effects (no clock reads, no I/O). Otherwise replay diverges.
- Replay cost grows as $O(n)$. **Snapshots** every $N$ events reduce rebuild cost to $O(N)$ from the latest snapshot.
- Corrections are made by appending compensating events, never by editing history.
- Event schemas become a long-lived contract. Upcasters (version converters) translate old events to the current schema on read.

**CQRS** (Command Query Responsibility Segregation) pairs the write-optimized event log with read-optimized projections, such as the current-state table, a per-task timeline, or an alerting view, rebuilt from events at any time.

```mermaid
flowchart LR
    CMD[Command or Observation] --> V{Validate}
    V -->|accepted| EV[(Append-only Event Log)]
    V -->|rejected| ERR[Rejection event]
    EV --> P1[Projection: current state]
    EV --> P2[Projection: task timeline]
    EV --> P3[Projection: alert rules]
    EV --> ARC[Archive to cold storage]
    P1 --> Q[Queries and dashboards]
    P2 --> Q
```

#### Ordering, delivery, and idempotency

| Concern | Guidance |
| --- | --- |
| **Ordering** | Total order across a fleet is expensive and rarely needed. Guarantee order **per source/robot** (partition key = robot or aggregate ID) and use `seq` plus causation links elsewhere. |
| **Delivery** | Assume **at-least-once** delivery. |
| **Duplicates** | Make writes idempotent via `event_id` or the key `(source, seq)`. The effect is "exactly-once" processing built from at-least-once delivery plus deduplication. |
| **Gaps** | Detect missing `seq` values and request backfill from the edge queue. |
| **Poison events** | Route unparseable events to a dead-letter store, keeping the bytes for later reprocessing. |

Kafka-style topic configuration illustrates the two retention styles: an event history topic (time-based deletion) and a latest-state topic (compaction keeps the most recent value per key).

**Example**

```bash
# Event history: keep 7 days, ordered per robot (key = robot_id)
kafka-topics.sh --bootstrap-server broker:9092 --create \
  --topic robot.events --partitions 12 --replication-factor 3 \
  --config cleanup.policy=delete --config retention.ms=604800000

# Latest state per robot: log compaction retains the newest record per key
kafka-topics.sh --bootstrap-server broker:9092 --create \
  --topic robot.state.latest --partitions 12 --replication-factor 3 \
  --config cleanup.policy=compact
```

**Key Points**

- Events are immutable, uniquely identified, timestamped, and causally linked.
- Idempotent writes plus at-least-once delivery is the practical path to correct, duplicate-free storage.
- Use event-time ordering within a source, and avoid relying on global ordering.

### Bitemporal History for World Models

A world model's history involves two independent timelines:

| Time Axis | Question Answered | Example |
| --- | --- | --- |
| **Valid time** | When was the fact true in the world (or when does the observation apply)? | The pallet was at pose P from 10:00:00 to 10:04:30 |
| **Transaction (recorded) time** | When did the system learn and record it? | The system recorded that pose at 10:00:02, then corrected it at 10:05:10 |

Single-timeline storage cannot distinguish "what was true" from "what the robot believed when it acted." Bitemporal storage can, which is essential for incident analysis and for training/evaluation that must avoid using information the robot did not yet have (data leakage).

**Example**

```sql
CREATE TABLE object_pose_history (
  object_id      TEXT    NOT NULL,
  pose_x         REAL,
  pose_y         REAL,
  pose_yaw       REAL,
  confidence     REAL,
  source         TEXT    NOT NULL,
  valid_from_ns  INTEGER NOT NULL,  -- when the observation applies in the world
  recorded_ns    INTEGER NOT NULL,  -- when the system wrote the record
  PRIMARY KEY (object_id, valid_from_ns, recorded_ns)
);

-- What did the system believe at decision time :td about the object's pose at :tv?
SELECT *
FROM object_pose_history
WHERE object_id = :id
  AND valid_from_ns <= :tv
  AND recorded_ns   <= :td
ORDER BY valid_from_ns DESC, recorded_ns DESC
LIMIT 1;
```

Corrections append a new row with a later `recorded_ns`, so earlier beliefs remain reconstructable.

### Worked Example: Embedded Time Series and Event Store

The following self-contained script builds a minimal edge store with SQLite (standard library only). It demonstrates idempotent keyed time-series storage, time-bucketed rollups, an as-of join between events and telemetry, and event-sourced state reconstruction.

**Example**

```python
import json
import sqlite3
from functools import reduce

NS = 1_000_000_000
ROBOT = "amr-01"

db = sqlite3.connect(":memory:")
db.executescript("""
CREATE TABLE ts (
    robot_id TEXT    NOT NULL,
    metric   TEXT    NOT NULL,
    t_ns     INTEGER NOT NULL,
    value    REAL    NOT NULL,
    PRIMARY KEY (robot_id, metric, t_ns)
) WITHOUT ROWID;

CREATE TABLE events (
    seq      INTEGER PRIMARY KEY AUTOINCREMENT,
    robot_id TEXT    NOT NULL,
    t_ns     INTEGER NOT NULL,
    type     TEXT    NOT NULL,
    payload  TEXT    NOT NULL
);
CREATE INDEX ix_events_robot_time ON events (robot_id, t_ns);
""")

# Ingest 1 Hz battery telemetry (10 samples)
rows = [(ROBOT, "battery", i * NS, 80.0 - 0.5 * i) for i in range(10)]
db.executemany("INSERT INTO ts VALUES (?, ?, ?, ?)", rows)

# Ingest events (append-only)
events = [
    (ROBOT, 2 * NS, "task_started", {"task_id": "pick-17"}),
    (ROBOT, 5_500_000_000, "obstacle_detected", {"range_m": 0.8}),
    (ROBOT, 7 * NS, "task_completed", {"task_id": "pick-17"}),
]
db.executemany(
    "INSERT INTO events (robot_id, t_ns, type, payload) VALUES (?, ?, ?, ?)",
    [(r, t, ty, json.dumps(p)) for r, t, ty, p in events],
)
db.commit()

# 1) Time-bucketed rollup (5 s windows) with min/max/mean/count
print("== 5 s rollup ==")
q = """
SELECT (t_ns / :w) * :w AS bucket,
       AVG(value), MIN(value), MAX(value), COUNT(*)
FROM ts
WHERE robot_id = :r AND metric = 'battery' AND t_ns >= :a AND t_ns < :b
GROUP BY bucket ORDER BY bucket
"""
for bucket, avg, lo, hi, n in db.execute(
    q, {"w": 5 * NS, "r": ROBOT, "a": 0, "b": 10 * NS}
):
    print(f"t={bucket / NS:4.1f}s avg={avg:.2f} min={lo:.1f} max={hi:.1f} n={n}")

# 2) As-of join: battery value at or before each event's time
print("== events with as-of battery ==")
q = """
SELECT e.type, e.t_ns,
       (SELECT s.value FROM ts s
         WHERE s.robot_id = e.robot_id AND s.metric = 'battery'
           AND s.t_ns <= e.t_ns
         ORDER BY s.t_ns DESC LIMIT 1) AS battery
FROM events e WHERE e.robot_id = ? ORDER BY e.seq
"""
for etype, t_ns, batt in db.execute(q, (ROBOT,)):
    print(f"{etype:<18} t={t_ns / NS:4.1f}s battery={batt:.1f}")

# 3) Event-sourced state reconstruction (pure fold over events)
def apply(state, ev):
    kind = ev["type"]
    if kind == "task_started":
        return {**state, "task": "RUNNING"}
    if kind == "obstacle_detected":
        return {**state, "obstacles": state["obstacles"] + 1}
    if kind == "task_completed":
        return {**state, "task": "DONE"}
    return state

def state_at(t_ns):
    cur = db.execute(
        "SELECT type FROM events WHERE robot_id = ? AND t_ns <= ? ORDER BY seq",
        (ROBOT, t_ns),
    )
    return reduce(apply, ({"type": r[0]} for r in cur),
                  {"task": "IDLE", "obstacles": 0})

print("== replay ==")
print("state @ 1.0s:", state_at(1 * NS))
print("state @ 6.0s:", state_at(6 * NS))
print("state @ 9.0s:", state_at(9 * NS))
```

**Output**

```plaintext
== 5 s rollup ==
t= 0.0s avg=79.00 min=78.0 max=80.0 n=5
t= 5.0s avg=76.50 min=75.5 max=77.5 n=5
== events with as-of battery ==
task_started       t= 2.0s battery=79.0
obstacle_detected  t= 5.5s battery=77.5
task_completed     t= 7.0s battery=76.5
== replay ==
state @ 1.0s: {'task': 'IDLE', 'obstacles': 0}
state @ 6.0s: {'task': 'RUNNING', 'obstacles': 1}
state @ 9.0s: {'task': 'DONE', 'obstacles': 1}
```

Design notes:

- The composite primary key `(robot_id, metric, t_ns)` makes retried inserts fail or be ignored, which is a basic form of idempotency. Production code should use `INSERT OR IGNORE` or an upsert, and decide how to treat two different values at the same timestamp.
- The `events.seq` autoincrement provides a local total order, while `t_ns` carries event time. These can disagree if clocks step, which is why both are stored.
- For durability on a robot, enable WAL mode (`PRAGMA journal_mode=WAL;`). With `PRAGMA synchronous=NORMAL;`, SQLite remains uncorrupted after power loss but the most recent commits may be rolled back. Use `FULL` where losing the last transactions is unacceptable, at a write-throughput cost.

### Server-Side Examples

#### TimescaleDB (hypertable, compression, rollups, retention)

**Example**

```sql
CREATE EXTENSION IF NOT EXISTS timescaledb;

CREATE TABLE telemetry (
  time     TIMESTAMPTZ      NOT NULL,
  robot_id TEXT             NOT NULL,
  metric   TEXT             NOT NULL,
  value    DOUBLE PRECISION NOT NULL
);

-- Newer releases offer a by_range() form of this call; syntax is version-dependent.
SELECT create_hypertable('telemetry', 'time', chunk_time_interval => INTERVAL '1 day');

CREATE INDEX ON telemetry (robot_id, metric, time DESC);

-- Columnar compression of older chunks (setting names are version-dependent)
ALTER TABLE telemetry SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'robot_id, metric',
  timescaledb.compress_orderby   = 'time DESC'
);
SELECT add_compression_policy('telemetry', INTERVAL '7 days');
SELECT add_retention_policy('telemetry', INTERVAL '90 days');

-- Continuous aggregate: 1-minute min/max/mean
CREATE MATERIALIZED VIEW telemetry_1m
WITH (timescaledb.continuous) AS
SELECT time_bucket('1 minute', time) AS bucket,
       robot_id, metric,
       avg(value) AS avg_v, min(value) AS min_v, max(value) AS max_v
FROM telemetry
GROUP BY bucket, robot_id, metric;

SELECT add_continuous_aggregate_policy('telemetry_1m',
  start_offset      => INTERVAL '1 hour',
  end_offset        => INTERVAL '1 minute',
  schedule_interval => INTERVAL '1 minute');
```

`segmentby` should be low-cardinality columns that queries filter on, so compressed segments can be pruned efficiently. Note that newer product versions have renamed some of these features, so consult the documentation for your release.

#### InfluxDB line protocol

```plaintext
telemetry,robot_id=amr-01,metric=battery_pct value=78.2 1700000002000000000
telemetry,robot_id=amr-01,metric=joint_temp_c,joint=3 value=41.7 1700000002000000000
```

The format is `measurement,tag=value,... field=value ... timestamp`. Tags are indexed. Fields are not. Query languages and storage engines differ across major versions of the product.

#### Parquet data lake with DuckDB

**Example**

```sql
-- Export raw telemetry to Hive-partitioned Parquet (partition by robot and day)
COPY (
    SELECT robot_id, CAST(ts AS DATE) AS day, ts, metric, value
    FROM telemetry_raw
) TO 'lake/telemetry'
  (FORMAT PARQUET, PARTITION_BY (robot_id, day), COMPRESSION ZSTD);

-- Query with partition pruning and predicate pushdown
SELECT robot_id,
       time_bucket(INTERVAL '1 minute', ts) AS bucket,
       avg(value) AS avg_v
FROM read_parquet('lake/telemetry/*/*/*.parquet', hive_partitioning = true)
WHERE metric = 'battery_pct' AND day = DATE '2026-10-24'
GROUP BY robot_id, bucket
ORDER BY bucket;
```

Avoid the **small-file problem**: many tiny Parquet files degrade scan performance. Batch writes into files of tens to hundreds of megabytes, or run periodic compaction jobs.

### Edge Concerns: Buffering, Triggered Recording, and Durability

#### Decouple the control loop from storage

Disk and network latency are unbounded relative to a real-time control cycle. Therefore:

- Publish data through a bounded, lock-free queue or shared-memory channel to a dedicated recorder thread/process.
- Never perform blocking I/O, heap allocation, or unbounded locking in the control thread.
- Monitor queue depth and dropped-message counters as first-class metrics.

#### Backpressure and buffer sizing

For a producer with burst arrival rate $\lambda_{burst}$ and a sink service rate $\mu$ (bytes/s), a burst of duration $T_{burst}$ requires a buffer of at least:

$$B \ge (\lambda_{burst} - \mu)\,T_{burst}$$

Sustained stability requires the long-run average arrival rate to stay below $\mu$. Define an explicit **overload policy** per stream class: block (never for control paths), drop oldest, drop newest, or downsample.

#### Triggered recording with pre-roll

Recording bulk sensors continuously is often infeasible. Instead, keep the last $T_{pre}$ seconds in a ring buffer and flush it, plus a post-roll, when a trigger fires (fault, operator marker, anomaly score, safety stop). Memory required is $M = R \cdot T_{pre}$, where $R$ is the byte rate of the buffered streams.

**Example**

```python
from collections import deque

NS = 1_000_000_000

class PreRollBuffer:
    """Keeps the most recent pre_roll_ns of records; flush() hands them off."""

    def __init__(self, pre_roll_ns):
        self.pre_roll_ns = pre_roll_ns
        self.buf = deque()

    def push(self, t_ns, topic, data):
        self.buf.append((t_ns, topic, data))
        cutoff = t_ns - self.pre_roll_ns
        while self.buf and self.buf[0][0] < cutoff:
            self.buf.popleft()

    def flush(self):
        out = list(self.buf)
        self.buf.clear()
        return out

pb = PreRollBuffer(pre_roll_ns=3 * NS)
for i in range(10):                       # one record per second
    pb.push(i * NS, "/camera/image", b"frame")
print([t / NS for t, _, _ in pb.flush()])  # trigger fires at t = 9 s
```

**Output**

```plaintext
[6.0, 7.0, 8.0, 9.0]
```

The flushed segment covers the three seconds before the trigger plus the trigger instant. The recorder then continues writing for the configured post-roll duration.

```mermaid
flowchart TD
    A[Incoming sample or event] --> B{Priority class}
    B -->|Critical safety and faults| C[Persist immediately and replicate first]
    B -->|Operational telemetry| D[Persist with rollups]
    B -->|Bulk sensor data| E[Write to ring buffer]
    E --> F{Trigger fired}
    F -->|yes| G[Flush pre-roll and record post-roll]
    F -->|no| H[Overwrite oldest data]
    C --> I[Store-and-forward queue]
    D --> I
    G --> I
```

#### Durability levels

| Mechanism | Guarantee | Cost |
| --- | --- | --- |
| Buffered write, no sync | Survives process crash only if OS flushes. May lose seconds of data on power loss | Lowest latency |
| `fsync` per batch | Data durable after batch boundary | Moderate |
| `fsync` per record | Strongest per-record durability | Very high write cost |
| WAL + periodic checkpoint | Crash-recoverable with bounded replay | Moderate, sequential I/O |
| Replication to a second device or host | Survives device failure | Network and complexity |

Choose per data class. Safety events deserve stronger durability than 1 kHz joint data, where losing the last 100 ms in a power failure is usually acceptable.

#### Flash wear

Embedded flash (eMMC, SD cards, consumer SSDs) has a finite write endurance, usually rated as terabytes written (TBW). Estimated lifetime in days is:

$$L_{days} = \frac{TBW}{W_{day}\cdot WA}$$

where $W_{day}$ is the logical data written per day (TB) and $WA$ is the write amplification factor. For example, a 150 TBW device with 0.5 TB/day of logical writes and $WA = 2$ lasts about $150/(0.5 \times 2) = 150$ days. Mitigate by compressing before writing, writing sequentially and in large batches, using industrial-grade storage, and recording only what you need.

### Retention, Tiering, and Lifecycle

| Tier | Content | Typical Retention | Medium | Query Latency |
| --- | --- | --- | --- | --- |
| **Edge local** | Raw streams, ring buffers, recent events | Hours to days (capacity-bound) | Local SSD/eMMC | Immediate |
| **Hot** | Recent raw scalars, rollups, recent events | Days to weeks | TSDB, event broker | Milliseconds to seconds |
| **Warm** | Compressed history, rollups, curated bulk segments | Months | Columnar files / object store | Seconds |
| **Cold / archive** | Incident bundles, regulatory records, training datasets | Years | Archive object storage | Minutes to hours |

Policies to define explicitly:

1. **What is never deleted**: safety events, incident bundles, audit trails, configuration changes.
2. **Eviction order on a full disk**: lowest-priority bulk data first. Alert before the disk fills.
3. **Legal and privacy retention**: camera and audio data may contain personal information, so retention limits and deletion obligations vary by jurisdiction.
4. **Rehydration**: archived bundles must remain readable years later, so embed schemas (self-describing containers) and record the software version.

### Schemas, Serialization, and Evolution

| Format | Self-Describing | Evolution Support | Typical Use |
| --- | --- | --- | --- |
| **ROS 2 CDR** | Via message definition stored in the container | Limited, type-hash/definition changes break compatibility | Native ROS 2 messages |
| **Protobuf** | With descriptors | Strong, add optional fields, never reuse tag numbers | Cross-language messaging, events |
| **Avro** | Schema carried or via registry | Strong, defined resolution rules | Streaming pipelines |
| **JSON (+ JSON Schema)** | Human-readable | Flexible, weak guarantees | Low-rate events, configs |
| **Parquet / Arrow** | Columnar schema embedded | Column add/remove with care | Analytics |

Rules of thumb:

- Embed or register the schema **with the data** (MCAP schemas, Avro/Protobuf registry). A recording without its schema is often unreadable years later.
- Encode **units and coordinate frames** in field names or schema metadata (`pose_map_m`, `yaw_rad`).
- Follow compatibility rules: add optional fields freely, never repurpose a field or change its type or unit in place, and bump `schema_version` when semantics change.
- Version event types explicitly and maintain upcasters for stored history.

### Cataloging, Provenance, and Reproducibility

Raw files alone are not discoverable. A **run catalog** indexes every recording and links it to the context needed to interpret it.

```mermaid
erDiagram
    ROBOT ||--o{ RUN : executes
    SOFTWARE_BUILD ||--o{ RUN : used_by
    RUN ||--o{ CHANNEL : records
    RUN ||--o{ EVENT : emits
    RUN ||--o{ ARTIFACT : stores
    RUN {
        string run_id
        string robot_id
        int start_ns
        int end_ns
        string site
        string map_version
        string config_hash
    }
    CHANNEL {
        string topic
        string schema_name
        int message_count
    }
    ARTIFACT {
        string uri
        string kind
        string sha256
    }
```

Record at least: robot ID, software build (git SHA, container digest), configuration hash, calibration version, map version, sync status, start/end times, operator or mission ID, storage URIs, and checksums. This enables questions such as "show all runs on software build X where the gripper faulted" and supports deterministic replay and regression testing.

### Query Patterns

| Pattern | Example | Typical Implementation |
| --- | --- | --- |
| **Range scan** | IMU between $t_a$ and $t_b$ | Time index / MCAP chunk index |
| **Last value** | Current battery level | Latest-value cache, compacted topic, `last()` aggregate |
| **Windowed aggregate** | 1-minute mean motor current | Rollup / continuous aggregate |
| **As-of join** | Pose at the moment of a fault | Backward search on the time index |
| **Event-window extraction** | 10 s before and after a protective stop | Event time ± window, then range scan in bulk store |
| **Causal trace** | All events caused by one operator command | `correlation_id` / `causation_id` traversal |
| **Cross-run comparison** | Compare cycle times across software builds | Catalog filter + columnar scan |
| **Predicate search** | Cycles where torque exceeded a limit | Columnar predicate pushdown |
| **Time-travel / bitemporal** | Belief at decision time vs. actual state | Bitemporal tables or event replay |

Edge cases to handle explicitly: gaps and dropouts, duplicate timestamps, non-monotonic timestamps after clock steps, leap-second handling (Unix time does not represent them directly, so document your convention), and daylight-saving confusion (always store UTC).

### Integrity, Security, and Privacy

**Tamper evidence.** For audit-grade event logs, chain records with a cryptographic hash so any modification or deletion becomes detectable:

$$h_n = H(h_{n-1} \,\Vert\, e_n)$$

Periodically anchor the latest $h_n$ to an external system (a separate service, signed checkpoint, or trusted timestamping authority). A hash chain detects tampering. It does not prevent it, so combine it with access control.

**Security and privacy practices**

- Encrypt data at rest on the robot (stolen devices) and in transit (TLS/mTLS, DDS Security for ROS 2).
- Apply least-privilege access: ingest services can write, analysts can read, only retention jobs can delete.
- Treat camera, microphone, and location data as personal data. Consider on-device blurring or redaction before upload, and maintain access logs.
- Sign recordings or store checksums to verify archive integrity.
- Rate-limit and validate remote writes to prevent flooding and injection.

**Safety note.** Recording infrastructure is typically not safety-rated. Safety functions must not depend on the recorder, queue, or database being healthy. Conversely, recording safety-related events and their context (an "event data recorder" or black-box function) is valuable for post-incident analysis. Applicable standards and obligations depend on robot type and jurisdiction.

### Testing and Validation

| Test | Purpose |
| --- | --- |
| **Replay determinism** | Feed recorded inputs through the same software and compare outputs and event sequences. Nondeterministic nodes, threading, or external I/O can still cause divergence. |
| **Idempotency / property tests** | Applying the same batch twice yields the same stored state |
| **Fault injection** | Power cut during write, disk full, link flap, clock step, corrupted chunk |
| **Load tests** | Verify sustained write rate $\ge \sum f_i s_i$ with margin, including compaction and flush periods |
| **Schema compatibility tests** | Old data readable by new code and vice versa |
| **Retention tests** | Confirm that protected data survives eviction and expired data is removed |
| **Golden datasets** | Small curated recordings that serve as regression fixtures in CI |

### Design Patterns and Anti-Patterns

#### Recommended patterns

1. **Segregate by data class**: separate stores or channels for scalars, bulk sensors, events, and logs, each with its own retention and durability.
2. **Record raw, derive later**: persist raw samples and compute rollups and projections as reproducible derived data.
3. **Immutable append-only records** with idempotent keys.
4. **Short file segments** with self-describing, indexed containers.
5. **Edge-first durability**: local WAL/queue with cursor-based store-and-forward.
6. **Catalog everything**: run metadata, software build, config, checksums.
7. **Event envelopes** with correlation and causation IDs from the start.
8. **Bitemporal records** for world-model history that must be auditable.

#### Anti-patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| **High-cardinality tags** (task IDs, UUIDs as tags) | Index blow-up, slow ingest and queries | Store as fields or in an event store |
| **Averaging-only rollups** | Peaks and faults vanish | Keep min, max, count, and mean |
| **Receive-time as the only timestamp** | Jitter and wrong causal order | Persist acquisition time and ingestion time |
| **Mixed clock domains** | Meaningless ages and ordering | Tag clock domain, normalize to UTC ns |
| **Single giant log file** | One crash loses the index, hard to ship | Rotate by time/size |
| **Blocking disk I/O in the control loop** | Missed deadlines | Bounded queue to a separate recorder |
| **Uncontrolled raw bulk logging** | Fills disks, wears flash | Trigger-based recording, encoding, tiering |
| **No schema stored with data** | Unreadable archives | Self-describing containers or registry |
| **Mutable history** | Lost audit trail | Append corrections as new records |
| **Assuming global event order** | False causal conclusions | Per-source order plus causation links |
| **Retention as an afterthought** | Cost blowups or lost evidence | Define tiers and protected classes up front |

### Design Checklist

1. Classify every stream (rate, size, criticality, access pattern, retention).
2. Choose clock domains, timestamp format (UTC ns), and synchronization method. Record sync quality.
3. Select a store per data class using the selection guide.
4. Define key design: series identity, tag cardinality budget, event IDs, idempotency keys.
5. Specify edge buffering, overload policy, durability level, and recovery behavior.
6. Define rollups (with min/max), retention tiers, and protected data classes.
7. Standardize schemas, units, frames, versioning, and upcasters.
8. Build the run catalog with provenance and checksums.
9. Add security (encryption, access control, privacy handling) and integrity checks.
10. Test with fault injection, load, replay, and schema-compatibility suites.

**Conclusion**

Time series and event storage turns the transient behavior of a robot into durable, queryable evidence. The core ideas are consistent across technologies: capture precise and well-documented timestamps, separate signals (continuous samples) from events (immutable facts), match each data class to an appropriately specialized store, and engineer the edge for the realities of power loss, limited disk, and unreliable networks. Add disciplined schema management, retention tiers, cataloging, and bitemporal history, and the same recordings support live monitoring, incident forensics, deterministic replay, analytics, and model training. Specific product features and configuration keys named here (rosbag2 storage options, MCAP tool commands, TimescaleDB settings, InfluxDB capabilities, Kafka options) change between releases, so verify them against the documentation for the versions you deploy.

**Related Topics**

- MCAP and rosbag2 internals, indexing, and recovery tooling
- Time synchronization: PTP, NTP, hardware timestamping, and hybrid logical clocks
- Event sourcing, CQRS, and projections for mission and task management
- Stream processing and windowing semantics (watermarks, late data handling)
- Columnar formats and lakehouse patterns (Parquet, Arrow, partitioning, compaction)
- TSDB tuning: chunk sizing, compression, continuous aggregates, cardinality control
- Bitemporal modeling and time-travel queries for world models
- Observability: metrics, logs, and traces for robot fleets (Prometheus, OpenTelemetry)
- Visualization and replay tools (Foxglove, PlotJuggler, rqt)
- Data pipelines for ML: dataset curation, labeling, and dataset versioning
- Edge reliability engineering: flash endurance, power-fail safety, filesystem choices
- Data governance for robotics: privacy, retention, auditability, and incident forensics
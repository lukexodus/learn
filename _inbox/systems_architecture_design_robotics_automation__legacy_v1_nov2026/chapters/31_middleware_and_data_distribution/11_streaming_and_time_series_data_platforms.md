## Streaming and Time Series Data Platforms


### Overview

Robotic and automation systems continuously produce ordered, timestamped data: joint encoders, force/torque sensors, IMUs, LiDAR scans, PLC tag changes, battery telemetry, fault events, and fleet-management state. A **streaming and time series data platform** is the middleware stack that moves this data from producers (robots, edge gateways, PLCs) to consumers (controllers, analytics, dashboards, ML pipelines) and stores it efficiently for later query.

Two complementary concerns are involved:

- **Streaming (data in motion):** transport, buffering, routing, and continuous computation over unbounded sequences of events with low latency.
- **Time series storage (data at rest):** append-optimized storage with time-based partitioning, compression, downsampling, and retention, queried by time range, series identity, and aggregation.

Behavior, defaults, and APIs of the tools below vary by version and configuration. Verify against the documentation of the version you deploy.

### Why Robotics and Automation Need These Platforms

| Use Case | Data Pattern | Typical Requirement |
| --- | --- | --- |
| Closed-loop supervision and safety monitoring | High-rate state streams | Low latency, bounded jitter |
| Predictive maintenance | Vibration, current, temperature trends | Long retention, windowed features |
| Fleet management (AMRs, AGVs, drones) | Pose, battery, task state | Many producers, last-known-value |
| Digital twins | State + event streams | Consistent ordering, replay |
| Quality traceability | Per-unit process parameters | Correlation by key, auditability |
| Machine learning and simulation replay | Sensor logs (bags) | Lossless capture, time alignment |
| Remote operations and OEE analytics | Aggregated KPIs | Rollups, multi-site federation |

### Core Concepts

#### Characteristics of Time Series Data

- **Append-mostly:** new points arrive in roughly time order; updates and deletes are rare.
- **Time is the primary axis:** queries are almost always range scans plus aggregations (`avg`, `max`, `percentile`, `last`).
- **Series identity:** a series is identified by a measurement plus a set of dimensions (tags), for example `joint_state{robot_id=amr-017, joint=3}`.
- **Regular or irregular sampling:** periodic sensors are regular. Event-driven signals (faults, state changes) are irregular.
- **Out-of-order and late arrival:** network delays, retries, and edge buffering reorder data.
- **Value of data decays:** recent data needs full resolution. Older data is typically downsampled.

Series cardinality is the product of distinct tag values:

$$N_{series} = N_{robots} \times N_{joints} \times N_{metrics}$$

For example, $500 \times 12 \times 6 = 36{,}000$ series. Placing unbounded values (request IDs, trace IDs, free text) in tags causes a **cardinality explosion**, which inflates indexes and memory in many time series databases.

#### Event Streams vs. State

| Concept | Meaning | Platform Feature |
| --- | --- | --- |
| Event stream | Immutable log of occurrences (a fault happened) | Kafka topic with time-based retention |
| State / last known value | Latest value per key (current battery level) | MQTT retained messages, Kafka compacted topics, DDS TRANSIENT_LOCAL durability |
| Metric | Numeric sample at a time | TSDB point |
| Log / trace | Text or causal records | Log store, tracing backend |

#### Event Time vs. Processing Time

- **Event time** is when the measurement was taken at the source.
- **Processing time** is when the platform observes it.

For control-relevant analytics, compute on event time. Otherwise a network stall changes the meaning of a window.

#### Windows and Watermarks

A **window** groups an unbounded stream into finite sets for aggregation:

- **Tumbling:** fixed, non-overlapping (for example every 1 s).
- **Sliding (hopping):** fixed length, overlapping (10 s window every 1 s).
- **Session:** gap-based, closing after inactivity (useful for task or mission segments).

A **watermark** is the system's estimate that no events with an earlier event time will arrive. A common heuristic is bounded out-of-orderness:

$$W(t) = \max_{e \le t}(\tau_e) - \delta$$

where $\tau_e$ is the event time of event $e$ and $\delta$ is the allowed out-of-orderness. A window ending at $t_{end}$ fires when $W \ge t_{end}$. Events arriving behind the watermark are *late* and are dropped, sent to a side output, or used to emit corrections.

#### Delivery Semantics

| Guarantee | Meaning | Typical Mechanism |
| --- | --- | --- |
| At-most-once | May lose, never duplicates | MQTT QoS 0, DDS best-effort |
| At-least-once | No loss, may duplicate | MQTT QoS 1, Kafka `acks=all` plus consumer retries |
| Exactly-once (effect) | Each event affects the result once | Idempotent producers, transactions, idempotent sinks (upsert by key) |

Exactly-once is generally achieved as *effectively once* by combining at-least-once delivery with idempotent or transactional writes. It is not a property of the network alone.

#### Backpressure and Queueing

If the arrival rate $\lambda$ exceeds a stage's service rate $\mu$, queues grow without bound. Stability requires $\lambda < \mu$. Little's Law relates the average queue length $L$ to arrival rate and time in the system $W$:

$$L = \lambda W$$

Use it to size buffers: at $\lambda = 5{,}000$ msg/s and a tolerated 4 s outage, the buffer must hold about $20{,}000$ messages, plus headroom.

#### Ordering and Partitioning

Ordering is typically guaranteed only *within a partition or topic*. Choose a partition key (for example `robot_id`) so all samples of one entity stay ordered while load spreads across entities.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 420" width="100%" role="img" aria-labelledby="t1">
<title id="t1">Edge-to-Cloud Streaming and Time Series Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="960" height="420" fill="#ffffff" />
<text x="480" y="30" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Edge-to-Cloud Streaming and Time Series Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="160" height="110" rx="8" fill="#e8f1fb" stroke="#4a7fb5" />
<text x="100" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Robots &amp; Sensors</text>
<text x="100" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Joint states, LiDAR,</text>
<text x="100" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">PLC tags, events</text>
<rect x="210" y="60" width="160" height="110" rx="8" fill="#e8f1fb" stroke="#4a7fb5" />
<text x="290" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Edge Gateway</text>
<text x="290" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Buffer, filter,</text>
<text x="290" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">downsample, protocol</text>
<text x="290" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">bridge (DDS/OPC UA)</text>
<rect x="400" y="60" width="160" height="110" rx="8" fill="#fdf1e0" stroke="#c98a2b" />
<text x="480" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Streaming Broker</text>
<text x="480" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">MQTT / Kafka / NATS</text>
<text x="480" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Partitions, retention</text>
<text x="480" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Consumer groups</text>
<rect x="590" y="60" width="160" height="110" rx="8" fill="#fdf1e0" stroke="#c98a2b" />
<text x="670" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Stream Processor</text>
<text x="670" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Windows, joins,</text>
<text x="670" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">anomaly detection,</text>
<text x="670" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">enrichment</text>
<rect x="780" y="60" width="160" height="110" rx="8" fill="#eaf6ea" stroke="#4f9a4f" />
<text x="860" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Consumers</text>
<text x="860" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Alerts, control</text>
<text x="860" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">feedback, digital twin,</text>
<text x="860" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">ML pipelines</text>
<line x1="180" y1="115" x2="208" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="370" y1="115" x2="398" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="560" y1="115" x2="588" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="750" y1="115" x2="778" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="250" width="350" height="110" rx="8" fill="#f5eefa" stroke="#8a5cb0" />
<text x="195" y="278" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Edge Resilience</text>
<text x="195" y="302" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Local ring buffer / WAL on disk</text>
<text x="195" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Store-and-forward during link loss</text>
<text x="195" y="334" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Ordered replay on reconnect</text>
<rect x="400" y="250" width="160" height="110" rx="8" fill="#f2f2f2" stroke="#777777" />
<text x="480" y="278" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Raw Archive (Cold)</text>
<text x="480" y="302" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Parquet / MCAP in</text>
<text x="480" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">object storage</text>
<rect x="590" y="250" width="160" height="110" rx="8" fill="#e8f1fb" stroke="#4a7fb5" />
<text x="670" y="278" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Time Series DB</text>
<text x="670" y="302" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Hot + warm tiers,</text>
<text x="670" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">rollups, retention</text>
<rect x="780" y="250" width="160" height="110" rx="8" fill="#eaf6ea" stroke="#4f9a4f" />
<text x="860" y="278" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Dashboards &amp; Query</text>
<text x="860" y="302" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Grafana, SQL,</text>
<text x="860" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">replay &amp; analysis</text>
<line x1="290" y1="170" x2="290" y2="248" stroke="#555555" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#arr)" />
<line x1="480" y1="170" x2="480" y2="248" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="670" y1="170" x2="670" y2="248" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="750" y1="305" x2="778" y2="305" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="380" width="920" height="28" rx="6" fill="#fafafa" stroke="#bbbbbb" />
<text x="480" y="399" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Cross-cutting: time sync (PTP/NTP) · security (mTLS, ACLs) · schema registry · observability</text>
</svg>

**Key Points (architecture)**

- The **edge gateway** isolates the real-time domain (DDS, fieldbus, OPC UA) from the IT domain. It buffers, filters, and normalizes.
- The **broker** decouples producers from consumers in time and space, enabling replay and fan-out.
- **Stream processing** converts raw signals into features, aggregates, and alerts before or while they are stored.
- **Tiered storage** keeps recent data hot and fast, mid-term data compressed and downsampled, and cold data cheap and replayable.

### Transport Layer

#### Protocol and Platform Comparison

| Technology | Model | Strengths | Typical Robotics/Automation Role |
| --- | --- | --- | --- |
| **MQTT (3.1.1 / 5)** | Broker-based pub/sub, hierarchical topics | Lightweight, QoS 0/1/2, retained messages, last-will, wide device support | Device-to-cloud telemetry, fleet state |
| **DDS / ROS 2 middleware** | Brokerless pub/sub with rich QoS | Real-time, discovery, per-topic QoS (reliability, durability, deadline, liveliness) | On-robot and LAN communication |
| **Zenoh** | Pub/sub + query + storage over many topologies | Efficient across constrained and WAN links, bridges to DDS | Robot-to-cloud, edge routing |
| **OPC UA PubSub** | Standardized industrial information model | Semantic interoperability, MQTT or UDP transport mappings | PLC and machine data |
| **Apache Kafka / Redpanda** | Partitioned, replicated commit log | High throughput, durable retention, replay, consumer groups, ecosystem | Backbone for telemetry and event streaming |
| **NATS JetStream** | Lightweight messaging with persistence | Simple ops, low latency, key-value and object stores | Edge-to-cloud messaging |
| **Apache Pulsar** | Segmented log with separate compute/storage | Multi-tenancy, geo-replication | Large multi-site deployments |

#### MQTT QoS Mapping

| QoS | Guarantee | Cost | Suitable For |
| --- | --- | --- | --- |
| 0 | At most once | Lowest | High-rate, loss-tolerant samples |
| 1 | At least once (duplicates possible) | Moderate | Telemetry, events (consumer should be idempotent) |
| 2 | Exactly once (protocol level between hops) | Highest | Rare, critical commands |

Useful MQTT 5 features include shared subscriptions (load balancing consumers), message expiry, topic aliases (smaller headers), and user properties (metadata such as schema version).

**Topic design example:**

```text
factory/{site}/{line}/{robot_id}/telemetry/joints      # high-rate stream
factory/{site}/{line}/{robot_id}/status                 # retained, last known state
factory/{site}/{line}/{robot_id}/events/fault           # discrete events
```

#### Example: MQTT Telemetry Publisher (Python)

```python
import json
import time
import paho.mqtt.client as mqtt

ROBOT_ID = "amr-017"
TOPIC = f"factory/line1/{ROBOT_ID}/telemetry/joints"
STATUS_TOPIC = f"factory/line1/{ROBOT_ID}/status"

# paho-mqtt 2.x style constructor; the signature differs in 1.x
client = mqtt.Client(
    mqtt.CallbackAPIVersion.VERSION2,
    client_id=ROBOT_ID,
    protocol=mqtt.MQTTv5,
)
client.tls_set(ca_certs="ca.pem", certfile="client.pem", keyfile="client.key")
# Last-will: broker publishes "offline" (retained) if the robot disconnects ungracefully
client.will_set(STATUS_TOPIC, payload=b"offline", qos=1, retain=True)
client.connect("broker.plant.local", 8883, keepalive=30)
client.loop_start()
client.publish(STATUS_TOPIC, b"online", qos=1, retain=True)

def read_joint_state():
    # Replace with real driver reads; use a disciplined (PTP/NTP-synced) clock
    return {
        "ts_ns": time.time_ns(),
        "robot_id": ROBOT_ID,
        "joint": 1,
        "pos_rad": 0.12,
        "vel_rad_s": 0.01,
        "torque_nm": 1.8,
    }

try:
    while True:
        client.publish(TOPIC, json.dumps(read_joint_state()), qos=1)
        time.sleep(0.01)  # 100 Hz
finally:
    client.publish(STATUS_TOPIC, b"offline", qos=1, retain=True)
    client.loop_stop()
    client.disconnect()
```

JSON is convenient but verbose. At high rates, prefer compact binary encodings (Protocol Buffers, CBOR, FlatBuffers, Avro), batch multiple samples per message, and register schemas.

#### Example: Kafka Topic and Producer

```bash
kafka-topics.sh --bootstrap-server kafka-1:9092 --create \
  --topic robot.telemetry.v1 \
  --partitions 12 --replication-factor 3 \
  --config min.insync.replicas=2 \
  --config retention.ms=604800000 \
  --config compression.type=producer
```

```python
from confluent_kafka import Producer
import json, time

conf = {
    "bootstrap.servers": "kafka-1:9092",
    "client.id": "edge-gateway-01",
    "enable.idempotence": True,   # prevents duplicates from producer retries
    "acks": "all",                # wait for in-sync replicas
    "compression.type": "zstd",   # compress batches
    "linger.ms": 20,              # small delay to build larger batches
    "batch.size": 131072,
}
producer = Producer(conf)

def on_delivery(err, msg):
    if err is not None:
        print(f"delivery failed: {err}")

def send(sample: dict):
    producer.produce(
        topic="robot.telemetry.v1",
        key=sample["robot_id"].encode(),     # same robot -> same partition -> ordered
        value=json.dumps(sample).encode(),
        timestamp=int(sample["ts_ns"] // 1_000_000),  # event time in ms
        on_delivery=on_delivery,
    )
    producer.poll(0)

# ... call send(...) in the loop, then producer.flush() on shutdown
```

Recent Kafka releases run in KRaft mode (without ZooKeeper). Verify the exact behavior for your version.

**Partition sizing rule of thumb:** choose partitions $P \ge \max(T/T_p,\ T/T_c)$, where $T$ is the target throughput and $T_p$, $T_c$ are the measured per-partition producer and consumer throughputs. This is a heuristic and should be validated by load testing.

#### ROS 2 and DDS QoS Considerations

| Data Type | Reliability | Durability | History | Rationale |
| --- | --- | --- | --- | --- |
| High-rate sensors (LiDAR, camera) | Best effort | Volatile | Keep last, small depth | Freshness beats completeness |
| Commands and mission goals | Reliable | Volatile | Keep last N | Must arrive |
| Latched state (map, configuration) | Reliable | Transient local | Keep last 1 | Late joiners receive last value |

DDS typically stays on the robot or LAN. A **gateway node** subscribes to selected ROS 2 topics, downsamples or batches them, and republishes to MQTT, Zenoh, or Kafka. Recording for replay is commonly done with rosbag2 (storage plugins such as MCAP or SQLite3).

### Stream Processing

#### Engines and Tools

| Tool | Notes |
| --- | --- |
| **Apache Flink** | Event-time semantics, watermarks, stateful operators, checkpointing, SQL and DataStream APIs |
| **Kafka Streams / ksqlDB** | Library or SQL layer tightly coupled to Kafka |
| **Spark Structured Streaming** | Micro-batch and continuous modes, strong batch/stream unification |
| **Redpanda Connect / Benthos, Telegraf, Vector** | Lightweight pipelines for routing, parsing, transforming |
| **Custom edge processors (Python, Rust, C++)** | Latency-critical filtering and feature extraction on the gateway |

#### Example: Flink SQL Tumbling Window with Watermark

```sql
CREATE TABLE joint_state (
  robot_id   STRING,
  joint_id   INT,
  torque_nm  DOUBLE,
  temp_c     DOUBLE,
  event_time TIMESTAMP_LTZ(3),
  WATERMARK FOR event_time AS event_time - INTERVAL '2' SECOND
) WITH (
  'connector' = 'kafka',
  'topic' = 'robot.telemetry.v1',
  'properties.bootstrap.servers' = 'kafka-1:9092',
  'properties.group.id' = 'flink-1s-agg',
  'scan.startup.mode' = 'latest-offset',
  'format' = 'json'
);

SELECT
  window_start, window_end, robot_id, joint_id,
  AVG(torque_nm) AS torque_avg,
  MAX(torque_nm) AS torque_max,
  MAX(temp_c)    AS temp_max
FROM TABLE(
  TUMBLE(TABLE joint_state, DESCRIPTOR(event_time), INTERVAL '1' SECOND)
)
GROUP BY window_start, window_end, robot_id, joint_id;
```

The `WATERMARK` clause sets $\delta = 2$ s of tolerated out-of-orderness.

#### Example: Event-Time Window Aggregator with Late-Data Handling (Python)

This is a minimal illustration of what stream engines do internally.

```python
from collections import defaultdict
import math

class TumblingWindowAggregator:
    """Per-key tumbling windows on event time with a bounded-out-of-orderness watermark."""

    def __init__(self, window_s: float, max_out_of_order_s: float):
        self.window_s = window_s
        self.delta = max_out_of_order_s
        self.max_event_ts = -math.inf
        self.windows = defaultdict(lambda: {"n": 0, "sum": 0.0, "min": math.inf, "max": -math.inf})
        self.late_events = []

    @property
    def watermark(self) -> float:
        return self.max_event_ts - self.delta

    def add(self, key: str, ts: float, value: float):
        start = math.floor(ts / self.window_s) * self.window_s
        end = start + self.window_s

        # Late relative to the watermark that existed BEFORE this event
        if end <= self.watermark:
            self.late_events.append((key, ts, value))  # side output
            return []

        w = self.windows[(key, start)]
        w["n"] += 1
        w["sum"] += value
        w["min"] = min(w["min"], value)
        w["max"] = max(w["max"], value)

        self.max_event_ts = max(self.max_event_ts, ts)
        return self._emit_closed()

    def _emit_closed(self):
        closed = []
        for (key, start) in list(self.windows.keys()):
            if start + self.window_s <= self.watermark:
                w = self.windows.pop((key, start))
                closed.append({
                    "key": key, "window_start": start, "window_end": start + self.window_s,
                    "count": w["n"], "avg": w["sum"] / w["n"], "min": w["min"], "max": w["max"],
                })
        return closed
```

#### Stream Anomaly Detection

Lightweight statistics are often sufficient at the edge. An exponentially weighted moving average (EWMA) tracks a baseline:

$$s_t = \alpha x_t + (1 - \alpha) s_{t-1}, \quad 0 < \alpha \le 1$$

An exponentially weighted variance $v_t$ can be maintained likewise, and a deviation score computed as:

$$z_t = \frac{x_t - s_{t-1}}{\sqrt{v_{t-1}} + \epsilon}$$

Raise an alert when $|z_t|$ exceeds a threshold for $k$ consecutive samples, which reduces false positives from single-sample spikes. Thresholds and $\alpha$ must be tuned per signal.

```python
class EwmaDetector:
    def __init__(self, alpha=0.05, threshold=4.0, consecutive=3):
        self.alpha, self.threshold, self.consecutive = alpha, threshold, consecutive
        self.mean = None
        self.var = 0.0
        self.count = 0

    def update(self, x: float) -> bool:
        if self.mean is None:
            self.mean = x
            return False
        std = (self.var ** 0.5) + 1e-9
        z = (x - self.mean) / std
        # Update baseline after scoring
        diff = x - self.mean
        self.mean += self.alpha * diff
        self.var = (1 - self.alpha) * (self.var + self.alpha * diff * diff)
        self.count = self.count + 1 if abs(z) > self.threshold else 0
        return self.count >= self.consecutive
```

Heavier models (autoencoders, isolation forests) typically run downstream on windowed feature vectors rather than raw samples.

### Time Series Storage

#### Database Options

| System | Architecture | Notes |
| --- | --- | --- |
| **TimescaleDB** | PostgreSQL extension; hypertables chunked by time | Full SQL, joins with relational metadata, compression, continuous aggregates |
| **InfluxDB** | Purpose-built TSDB; line protocol ingest | Tags/fields model; query languages and engine differ across major versions |
| **QuestDB** | Columnar, SQL-oriented, high ingest | Designated timestamp, time-partitioned storage |
| **ClickHouse** | Columnar OLAP | Strong for large analytical scans; time series via partitioning and ordering keys |
| **Prometheus / VictoriaMetrics** | Pull-based metrics (Prometheus), long-term storage (VictoriaMetrics) | Best for numeric metrics and alerting, less suited to high-rate raw event payloads |
| **Apache IoTDB / TDengine** | IoT-oriented TSDBs | Device-centric hierarchies, built-in downsampling |
| **Industrial historians (for example AVEVA PI)** | Plant-floor data archives | Deep OT integration, proprietary ecosystems |
| **Lakehouse (Parquet + Iceberg/Delta)** | Columnar files on object storage | Cheap long-term storage, batch analytics, ML training sets |

Selection depends on ingest rate, query patterns, cardinality, SQL/join needs, operational skills, and existing OT/IT ecosystem. Benchmarks vary widely with workload, so test with representative data.

#### Data Modeling

- **Tags (dimensions):** low-cardinality identifiers used for filtering and grouping (`robot_id`, `line`, `joint`).
- **Fields (values):** the measured numeric data (`pos_rad`, `torque_nm`).
- **Narrow vs. wide schema:**
  - *Wide* (one row per timestamp, one column per metric) is storage-efficient and convenient for correlated signals sampled together.
  - *Narrow* (one row per metric sample) is flexible for sparse or heterogeneous signals but increases row count.
- **Timestamps:** store UTC with the finest justified resolution (microseconds or nanoseconds). Keep source time and ingest time separately when debugging latency.
- **Units and metadata:** keep units, calibration, and firmware versions in a relational metadata table joined by key rather than repeated on every point.

#### Example: TimescaleDB Schema, Compression, Rollups, Retention

```sql
CREATE TABLE robot_telemetry (
  time           TIMESTAMPTZ      NOT NULL,
  robot_id       TEXT             NOT NULL,
  joint_id       SMALLINT         NOT NULL,
  position_rad   DOUBLE PRECISION,
  velocity_rad_s DOUBLE PRECISION,
  torque_nm      DOUBLE PRECISION,
  temperature_c  REAL
);

SELECT create_hypertable('robot_telemetry', 'time', chunk_time_interval => INTERVAL '1 day');

CREATE INDEX ON robot_telemetry (robot_id, joint_id, time DESC);

-- Compression (older versions use this syntax; newer versions may use columnstore naming)
ALTER TABLE robot_telemetry SET (
  timescaledb.compress,
  timescaledb.compress_segmentby = 'robot_id, joint_id',
  timescaledb.compress_orderby   = 'time DESC'
);
SELECT add_compression_policy('robot_telemetry', INTERVAL '7 days');

-- Drop raw data after 90 days
SELECT add_retention_policy('robot_telemetry', INTERVAL '90 days');

-- 1-minute rollups maintained incrementally
CREATE MATERIALIZED VIEW telemetry_1min
WITH (timescaledb.continuous) AS
SELECT
  time_bucket('1 minute', time) AS bucket,
  robot_id,
  joint_id,
  avg(torque_nm)      AS torque_avg,
  max(torque_nm)      AS torque_max,
  max(temperature_c)  AS temp_max,
  count(*)            AS samples
FROM robot_telemetry
GROUP BY bucket, robot_id, joint_id;

SELECT add_continuous_aggregate_policy('telemetry_1min',
  start_offset      => INTERVAL '1 hour',
  end_offset        => INTERVAL '1 minute',
  schedule_interval => INTERVAL '1 minute');
```

**Typical queries:**

```sql
-- Last known value per robot/joint
SELECT DISTINCT ON (robot_id, joint_id) robot_id, joint_id, time, torque_nm, temperature_c
FROM robot_telemetry
WHERE time > now() - INTERVAL '5 minutes'
ORDER BY robot_id, joint_id, time DESC;

-- Gap-filled 10-second series for one joint
SELECT time_bucket_gapfill('10 seconds', time) AS bucket,
       locf(avg(torque_nm)) AS torque
FROM robot_telemetry
WHERE robot_id = 'amr-017' AND joint_id = 3
  AND time >= now() - INTERVAL '1 hour' AND time < now()
GROUP BY bucket
ORDER BY bucket;
```

#### Example: InfluxDB Line Protocol and Telegraf Ingest

Line protocol format is `measurement,tag=value field=value timestamp_ns`:

```text
joint_state,robot_id=amr-017,joint=1 pos_rad=0.12,vel_rad_s=0.01,torque_nm=1.8 1791244800000000000
```

```toml
[[inputs.mqtt_consumer]]
  servers = ["ssl://broker.plant.local:8883"]
  topics = ["factory/+/+/telemetry/#"]
  qos = 1
  persistent_session = true
  client_id = "telegraf-ingest-01"
  data_format = "json_v2"

  [[inputs.mqtt_consumer.json_v2]]
    measurement_name = "joint_state"
    timestamp_path = "ts_ns"
    timestamp_format = "unix_ns"

    [[inputs.mqtt_consumer.json_v2.tag]]
      path = "robot_id"
    [[inputs.mqtt_consumer.json_v2.tag]]
      path = "joint"

    [[inputs.mqtt_consumer.json_v2.field]]
      path = "pos_rad"
      type = "float"
    [[inputs.mqtt_consumer.json_v2.field]]
      path = "torque_nm"
      type = "float"

[[outputs.influxdb_v2]]
  urls = ["http://influxdb:8086"]
  token = "$INFLUX_TOKEN"
  organization = "plant"
  bucket = "telemetry"
```

Plugin option names can change between Telegraf versions. Check the plugin documentation for your version.

#### Compression Techniques

Time series have regular structure that specialized codecs exploit:

- **Delta-of-delta timestamps:** for regularly sampled data, the second difference of timestamps is usually 0 and can be stored in about one bit:

$$D_n = (t_n - t_{n-1}) - (t_{n-1} - t_{n-2})$$

- **XOR encoding of floats:** consecutive values are XORed, and only the differing bits are stored (the approach popularized by Facebook's Gorilla paper, which reported strong compression on monitoring data).
- **Run-length and dictionary encoding** for repeated or categorical values.
- **General-purpose codecs** (LZ4, ZSTD) layered on columnar blocks.

Achieved ratios are strongly data-dependent. Noisy high-resolution sensor signals compress much less than slowly varying metrics [Inference].

#### Downsampling, Retention, and Tiering

| Tier | Resolution | Retention (example) | Storage |
| --- | --- | --- | --- |
| Hot | Raw (for example 100 Hz–1 kHz) | Hours to days | TSDB, uncompressed or recent chunks |
| Warm | 1 s to 1 min aggregates | Weeks to months | TSDB compressed, continuous aggregates |
| Cold | Raw archive or hourly rollups | Years | Parquet/MCAP in object storage |

Downsample with multiple statistics (`min`, `max`, `avg`, `count`, optionally percentiles). Averages alone hide the transient peaks that matter for fault diagnosis.

### Time Synchronization

Correct correlation across robots, sensors, and PLCs depends on a shared clock:

- **NTP** (for example via chrony) typically gives millisecond-class accuracy on a LAN.
- **PTP (IEEE 1588)** with hardware timestamping can reach sub-microsecond accuracy [Inference: depends on network hardware and topology]. Time-Sensitive Networking (IEEE 802.1AS, a PTP profile) is used in deterministic industrial networks.
- **Monotonic vs. wall clocks:** use monotonic clocks to measure durations and wall clocks (synced) for event timestamps.
- **Clock offset estimation:** for a request/response exchange with timestamps $t_1$ (client send), $t_2$ (server receive), $t_3$ (server send), $t_4$ (client receive), the offset is:

$$\theta = \frac{(t_2 - t_1) + (t_3 - t_4)}{2}$$

Always record both **event time** (source) and **ingest time** (platform). The difference is a direct measure of pipeline lag.

### Capacity Planning and Latency Budgets

Per-robot data rate with sensor frequencies $f_i$ and sample sizes $s_i$:

$$R_{robot} = \sum_i f_i \, s_i$$

**Example:** 6 joints, each sampled at 1 kHz with 40-byte records:

$$R_{robot} = 6 \times 1000 \times 40 = 240{,}000 \text{ B/s} = 240 \text{ kB/s}$$

For 100 robots, $R = 24$ MB/s, which is about $2.07$ TB/day uncompressed. With an assumed 5:1 compression the stored volume would be roughly 415 GB/day [Inference: the real ratio depends on signal characteristics]. This is why edge downsampling and tiered retention matter.

Sampling frequency must respect the Nyquist criterion for the phenomenon of interest:

$$f_s \ge 2 f_{max}$$

End-to-end latency is the sum of its stages:

$$L_{e2e} = L_{sense} + L_{serialize} + L_{network} + L_{broker} + L_{process} + L_{sink}$$

Hard real-time control loops stay on the robot (DDS, fieldbus, real-time OS). Brokered streaming platforms are generally used for supervisory, analytic, and fleet-level loops with latencies in the range of milliseconds to seconds, depending on configuration [Inference].

### Reliability and Edge Patterns

- **Store-and-forward:** the edge gateway writes to a local durable buffer (disk-backed queue, SQLite, embedded log) and replays in order when the uplink returns. Size the buffer using $L = \lambda W$ for the longest tolerated outage.
- **Idempotent writes:** include a deterministic key (`robot_id`, `signal`, `ts_ns`, `seq`) so duplicates from at-least-once delivery overwrite rather than double-count (`INSERT ... ON CONFLICT DO NOTHING/UPDATE`, or TSDB-native dedup on identical series and timestamp).
- **Sequence numbers:** a per-producer monotonic `seq` lets consumers detect gaps and reordering.
- **Schema management:** version topics (`robot.telemetry.v1`) and use a schema registry with compatibility rules (backward/forward) so producers and consumers evolve independently.
- **Dead-letter and late-data topics:** route malformed or too-late events to a separate topic for inspection and reconciliation rather than dropping silently.
- **Replay:** use broker retention plus the cold archive to reprocess history after fixing a bug or deploying a new model.
- **Multi-site topology:** run local brokers per site and replicate selected topics to a central cluster (for example MirrorMaker 2, MQTT bridging, NATS leaf nodes) so local operation survives WAN outages.

### Security

- **Transport encryption:** TLS everywhere; mutual TLS (mTLS) with per-device certificates for robots and gateways.
- **Authorization:** topic-level ACLs (for example a robot may publish only to its own `.../{robot_id}/...` subtree and subscribe only to its command topics).
- **Segmentation:** keep OT networks separated from IT networks with the gateway as the controlled crossing point (zone and conduit model, as in IEC 62443).
- **Secrets and identity:** rotate credentials and certificates, and avoid hard-coded tokens in images.
- **Integrity and audit:** log administrative access and retain signed provenance for data used in safety or compliance decisions.

### Observability of the Platform Itself

Monitor the pipeline as a first-class system:

- **Ingest lag:** $\text{lag} = t_{ingest} - t_{event}$, per robot and per stage.
- **Broker health:** consumer-group lag, under-replicated partitions, disk usage, request latency.
- **Throughput and drop counters:** produced vs. consumed vs. stored message counts.
- **Data quality signals:** missing-sample rate, out-of-order ratio, clock-skew alarms, schema-validation failures.
- **Backpressure indicators:** growing queue depth, edge buffer fill level.

### Event-Time Processing Flow

```mermaid
flowchart LR
    S[Sensor sample<br/>event_time = t_e] --> G[Edge gateway<br/>timestamp + local buffer]
    G --> B[(Broker partition<br/>keyed by robot_id)]
    B --> P{Compare t_e<br/>with watermark}
    P -- on time --> W[Update window state]
    P -- late but within allowed lateness --> U[Update window<br/>emit correction]
    P -- too late --> D[Side output:<br/>late-data topic]
    W --> E[Emit window result when<br/>watermark passes window end]
    U --> E
    E --> T[(Time series DB<br/>idempotent upsert)]
    D --> R[Batch reconciliation job]
    R --> T
    T --> V[Dashboards, alerts,<br/>ML features]
```

### Design Trade-offs and Decision Guide

| Question | Guidance |
| --- | --- |
| Need sub-millisecond deterministic delivery on the robot? | Use DDS or fieldbus and keep it off the brokered path |
| Constrained devices, intermittent links, many fleets? | MQTT (or Zenoh) with QoS 1, retained state, last-will |
| High throughput, replay, multiple independent consumers? | Kafka or Redpanda (or Pulsar) |
| Small footprint, simple operations at the edge? | NATS JetStream or a single-node broker |
| Need joins with relational metadata and SQL? | TimescaleDB or ClickHouse |
| Mostly numeric metrics and alerting? | Prometheus-compatible stack |
| Massive history for ML training? | Parquet/MCAP in object storage with a table format |
| Strict event-time correctness and complex stateful logic? | Flink (or Kafka Streams for Kafka-centric stacks) |

**Common trade-offs:**

- **Latency vs. durability:** `acks=all` and fsync policies raise durability while increasing latency.
- **Resolution vs. cost:** full-rate retention is expensive. Decide per signal what must be kept raw.
- **Push vs. pull collection:** pull (Prometheus) simplifies discovery and health, while push (MQTT/Kafka) suits NAT-ed, intermittent edge devices.
- **Centralization vs. autonomy:** more edge processing reduces bandwidth and dependence on connectivity but complicates fleet management.

### Common Pitfalls

1. **Using processing time for analytics** and getting wrong windows after network delays.
2. **Unbounded tag cardinality** (IDs or free text as tags), which degrades TSDB performance.
3. **Single hot partition** caused by a poorly chosen key (for example a constant site ID).
4. **Ignoring clock drift,** so cross-device correlations are misaligned.
5. **Averaging away anomalies** in downsampling by storing only `avg`.
6. **No edge buffering,** causing data loss during every WAN interruption.
7. **Unversioned schemas,** breaking consumers during firmware updates.
8. **Treating at-least-once as exactly-once** without idempotent sinks, producing duplicates.
9. **Putting control loops through the broker,** which cannot provide hard real-time guarantees.
10. **No retention policy,** leading to unplanned storage growth.

**Key Points**

- Streaming platforms handle data in motion (transport, buffering, continuous computation). Time series stores handle data at rest (compression, rollups, retention).
- Use **event time**, **watermarks**, and **windows** for correct analytics on out-of-order data.
- Choose delivery semantics deliberately and pair at-least-once delivery with **idempotent writes** to achieve effectively-once results.
- Partition by entity key to preserve per-robot ordering while scaling horizontally.
- Control cardinality, model tags vs. fields carefully, and apply **tiered retention with multi-statistic downsampling**.
- Keep hard real-time loops on the robot. Use brokered streaming for supervisory, analytic, and fleet-level workloads.
- Treat time synchronization, schema evolution, security, and pipeline observability as part of the platform design, not afterthoughts.

**Conclusion**

A robust streaming and time series platform for robotics layers a protocol-appropriate transport (DDS on the robot, MQTT/Zenoh/Kafka toward the enterprise), an event-time-aware stream processor, and tiered time series storage, all anchored by synchronized clocks, resilient edge buffering, versioned schemas, and strong security. The result supports real-time supervision, predictive maintenance, digital twins, and reproducible ML datasets without compromising the determinism of on-robot control.

**Related Topics**

- Publish/subscribe patterns and DDS QoS tuning for ROS 2
- MQTT 5 broker clustering and bridging for multi-site fleets
- Kafka internals: replication, ISR, log compaction, and exactly-once transactions
- Flink state management, checkpointing, and savepoints
- Schema registries and serialization formats (Protobuf, Avro, CBOR, FlatBuffers)
- OPC UA information models and PubSub
- Zenoh and edge-to-cloud routing
- Time-Sensitive Networking (TSN) and PTP deployment
- Lakehouse table formats (Iceberg, Delta) for robotics datasets
- rosbag2 and MCAP recording, indexing, and replay
- Digital twin synchronization architectures
- Streaming anomaly detection and predictive-maintenance feature pipelines
- Industrial cybersecurity (IEC 62443) for data pipelines
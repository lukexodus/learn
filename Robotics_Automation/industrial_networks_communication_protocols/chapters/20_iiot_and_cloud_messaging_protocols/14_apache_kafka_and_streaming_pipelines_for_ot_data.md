## Apache Kafka and Streaming Pipelines for OT Data


### Overview

**Apache Kafka** is a distributed, partitioned, replicated commit log. Producers append records to **topics**, and consumers read them independently at their own pace. Records are retained on disk for a configurable period, so the same data can be consumed in real time, replayed for backfill, or re-processed after a bug fix.

In Operational Technology (OT) environments, Kafka serves as the **streaming backbone** between data acquisition layers (PLCs, SCADA, historians, OPC UA servers, MQTT brokers) and the consumers of that data (time-series databases, data lakes, analytics, MES/ERP integration, digital twins, alarm pipelines, ML inference).

Kafka differs from the field-level and lightweight messaging protocols used in industrial networks:

- **Field protocols** (Modbus, PROFINET, EtherNet/IP) move process values cyclically or on request between devices and controllers.
- **MQTT** is a lightweight publish/subscribe protocol for constrained devices and unreliable links. Its broker typically does not retain history for replay.
- **Kafka** is a durable, high-throughput log built for many independent consumers, stream processing, and replay. It is heavier than MQTT and is normally deployed at the plant-server, data-center, or cloud tier, not on field devices.

Kafka is **not** a real-time control technology. Closed-loop control stays in PLCs, DCS controllers, or deterministic fieldbus and TSN networks. Kafka handles the monitoring, analytics, integration, and supervisory data tiers.

### Why Streaming Pipelines for OT Data

| OT Data Challenge | How a Kafka-Based Pipeline Addresses It |
| --- | --- |
| Many protocols and vendors | Protocol adapters normalize data into a common, schema-governed envelope |
| Bursty data (alarm floods, batch starts, startups) | The log absorbs bursts. Consumers drain at their own rate |
| Many downstream consumers | Each consumer group reads the same topic independently |
| Need to reprocess after a bug or model change | Replay from an offset or timestamp within the retention window |
| Intermittent connectivity between sites and central systems | Edge clusters buffer locally and mirror upstream when links recover |
| Point-to-point integration sprawl | A hub-and-spoke topic model decouples producers from consumers |
| Time-series ordering and late arrivals | Partition ordering plus event-time processing in stream engines |
| Auditability | An append-only log with retention provides an ordered record |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 400" width="880" height="400" font-family="sans-serif" font-size="12">
<title>Kafka OT Streaming Pipeline (svg_diagram)</title>
<rect width="880" height="400" fill="#ffffff" />
<text x="440" y="24" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">Kafka OT Streaming Pipeline (svg_diagram)</text>
<rect x="15" y="50" width="150" height="300" rx="8" fill="#eef3fa" stroke="#445566" />
<text x="90" y="74" text-anchor="middle" font-weight="bold" fill="#111111">OT Sources</text>
<text x="90" y="110" text-anchor="middle" fill="#111111">PLCs / DCS</text>
<text x="90" y="140" text-anchor="middle" fill="#111111">Sensors / Drives</text>
<text x="90" y="170" text-anchor="middle" fill="#111111">OPC UA servers</text>
<text x="90" y="200" text-anchor="middle" fill="#111111">Historians / SCADA</text>
<text x="90" y="230" text-anchor="middle" fill="#111111">MQTT / Sparkplug B</text>
<text x="90" y="260" text-anchor="middle" fill="#111111">Machine vision / CNC</text>
<rect x="205" y="50" width="160" height="300" rx="8" fill="#f2eefa" stroke="#5a4a8a" />
<text x="285" y="74" text-anchor="middle" font-weight="bold" fill="#111111">Ingestion Layer</text>
<text x="285" y="110" text-anchor="middle" fill="#111111">Kafka Connect</text>
<text x="285" y="140" text-anchor="middle" fill="#111111">OPC UA / PLC4X</text>
<text x="285" y="170" text-anchor="middle" fill="#111111">MQTT bridge</text>
<text x="285" y="200" text-anchor="middle" fill="#111111">Sparkplug B decoder</text>
<text x="285" y="230" text-anchor="middle" fill="#111111">Normalize + validate</text>
<text x="285" y="260" text-anchor="middle" fill="#111111">Schema Registry check</text>
<rect x="405" y="50" width="200" height="300" rx="8" fill="#eaf6ee" stroke="#3a6b4a" />
<text x="505" y="74" text-anchor="middle" font-weight="bold" fill="#111111">Kafka Cluster (KRaft)</text>
<rect x="420" y="95" width="170" height="36" rx="5" fill="#ffffff" stroke="#3a6b4a" />
<text x="505" y="118" text-anchor="middle" fill="#111111">telemetry.raw.v1</text>
<rect x="420" y="145" width="170" height="36" rx="5" fill="#ffffff" stroke="#3a6b4a" />
<text x="505" y="168" text-anchor="middle" fill="#111111">telemetry.clean.v1</text>
<rect x="420" y="195" width="170" height="36" rx="5" fill="#ffffff" stroke="#3a6b4a" />
<text x="505" y="218" text-anchor="middle" fill="#111111">telemetry.agg1m.v1</text>
<rect x="420" y="245" width="170" height="36" rx="5" fill="#ffffff" stroke="#3a6b4a" />
<text x="505" y="268" text-anchor="middle" fill="#111111">asset.state.v1 (compacted)</text>
<rect x="420" y="295" width="170" height="36" rx="5" fill="#ffffff" stroke="#3a6b4a" />
<text x="505" y="318" text-anchor="middle" fill="#111111">events.alarms.v1</text>
<rect x="645" y="50" width="220" height="300" rx="8" fill="#fbf1e6" stroke="#8a5a2b" />
<text x="755" y="74" text-anchor="middle" font-weight="bold" fill="#111111">Processing and Sinks</text>
<text x="755" y="110" text-anchor="middle" fill="#111111">Kafka Streams / Flink</text>
<text x="755" y="140" text-anchor="middle" fill="#111111">Time-series DB</text>
<text x="755" y="170" text-anchor="middle" fill="#111111">Data lake (Parquet/Iceberg)</text>
<text x="755" y="200" text-anchor="middle" fill="#111111">Alarm / notification service</text>
<text x="755" y="230" text-anchor="middle" fill="#111111">ML feature and inference</text>
<text x="755" y="260" text-anchor="middle" fill="#111111">MES / ERP integration</text>
<text x="755" y="290" text-anchor="middle" fill="#111111">Dashboards / digital twin</text>
<line x1="165" y1="200" x2="203" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="365" y1="200" x2="403" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="605" y1="200" x2="643" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<text x="440" y="385" text-anchor="middle" fill="#111111" font-size="11">Stream processors also write derived topics back into the cluster</text>
</svg>

```mermaid
flowchart LR
    subgraph L1[Purdue Level 0-2: Field and Control]
        PLC[PLC / DCS]
        SENS[Sensors / Drives]
    end
    subgraph L2[Purdue Level 3: Site Operations]
        OPC[OPC UA Server]
        MQ[MQTT Broker]
        EDGEK[Edge Kafka Cluster]
    end
    subgraph L3[DMZ / Level 3.5]
        MM2[MirrorMaker 2 or Replicator]
    end
    subgraph L4[Enterprise / Cloud]
        CK[Central Kafka Cluster]
        FL[Flink / Kafka Streams]
        TSDB[(Time-Series DB)]
        LAKE[(Data Lake)]
    end
    PLC --> OPC
    SENS --> MQ
    OPC -->|Connect source| EDGEK
    MQ -->|Bridge| EDGEK
    EDGEK --> MM2
    MM2 --> CK
    CK --> FL
    FL --> TSDB
    CK --> LAKE
```

The diagram shows a typical hierarchy. Protocol-specific collection happens near the process. A site-level Kafka cluster buffers and normalizes data. Controlled replication crosses the network security boundary, and a central cluster feeds analytics and storage.

### Kafka Core Concepts

#### Brokers, Topics, Partitions, and Offsets

- A **broker** is a Kafka server process that stores partitions and serves client requests.
- A **topic** is a named stream of records.
- A **partition** is an ordered, append-only sequence of records within a topic. Kafka guarantees ordering **only within a partition**.
- An **offset** is a record's position in its partition. Consumers track offsets to know what they have read.
- A **record** has an optional key, a value, a timestamp, and optional headers.
- **Replication:** each partition has a leader and followers. The **in-sync replica (ISR)** set contains replicas that are caught up with the leader.

```mermaid
flowchart TB
    P1[Producer: gateway A] --> T
    P2[Producer: gateway B] --> T
    subgraph T[Topic: telemetry.raw.v1 - 3 partitions]
        direction LR
        PA[Partition 0<br/>offsets 0..n]
        PB[Partition 1<br/>offsets 0..n]
        PC[Partition 2<br/>offsets 0..n]
    end
    T --> G1[Consumer group: tsdb-writer]
    T --> G2[Consumer group: anomaly-detector]
    T --> G3[Consumer group: lake-archiver]
```

#### KRaft Mode

Kafka historically depended on Apache ZooKeeper for cluster metadata. **KRaft** (Kafka Raft) moves metadata management into Kafka itself through a Raft-based controller quorum. ZooKeeper support was removed in Kafka 4.0, so new deployments use KRaft. This reduces the number of components to operate, which matters at small industrial sites.

**Example:** KRaft node configuration (3-node combined broker/controller, suited to a site-level edge cluster)

```properties
process.roles=broker,controller
node.id=1
controller.quorum.voters=1@edge-k1:9093,2@edge-k2:9093,3@edge-k3:9093
listeners=SASL_SSL://:9092,CONTROLLER://:9093
advertised.listeners=SASL_SSL://edge-k1:9092
controller.listener.names=CONTROLLER
inter.broker.listener.name=SASL_SSL
log.dirs=/var/lib/kafka/data
num.partitions=6
default.replication.factor=3
min.insync.replicas=2
offsets.topic.replication.factor=3
transaction.state.log.replication.factor=3
transaction.state.log.min.isr=2
```

Property names, security-protocol mappings for the controller listener, and the preferred quorum bootstrap settings vary between Kafka versions. Verify against the documentation for your release. Small sites sometimes use combined broker/controller nodes. Larger clusters usually separate roles.

#### Durability Model

A write is durable when it has been acknowledged by enough in-sync replicas. The safe baseline for OT data is:

$$\text{replication.factor}=3,\quad \text{min.insync.replicas}=2,\quad \text{acks}=\text{all}$$

With these settings, the cluster tolerates one broker failure without losing acknowledged writes or blocking producers. A single-node edge cluster (replication factor 1) has no broker-level redundancy. Decide explicitly whether the site's data justifies that risk.

### Producer Design for OT Data

#### Key Producer Settings

| Setting | Recommended for OT Telemetry | Purpose |
| --- | --- | --- |
| `acks` | `all` | Wait for all in-sync replicas |
| `enable.idempotence` | `true` | Prevent duplicates from producer retries (per partition, per producer session) |
| `compression.type` | `zstd` or `lz4` | Reduce bandwidth and storage. Numeric telemetry often compresses well |
| `linger.ms` | 20–100 | Wait briefly to form larger batches |
| `batch.size` | 64 KiB–512 KiB | Upper bound per partition batch |
| `delivery.timeout.ms` | Sized to the expected outage tolerance | Total time to retry before failing |
| `max.in.flight.requests.per.connection` | ≤ 5 with idempotence | Preserves ordering with retries |
| `buffer.memory` | Sized for burst absorption | In-memory buffer only |

The producer buffer is **memory-only**. If the producing process crashes during an outage, unsent records are lost. For durable offline buffering, use a local write-ahead log, an edge Kafka cluster, or a durable queue in the collection layer.

**Example:** Python producer with delivery callbacks (using `confluent-kafka`)

```python
import json, time
from confluent_kafka import Producer

conf = {
    "bootstrap.servers": "edge-k1:9092,edge-k2:9092,edge-k3:9092",
    "security.protocol": "SASL_SSL",
    "sasl.mechanism": "SCRAM-SHA-512",
    "sasl.username": "gw-017",
    "sasl.password": "<from secret store>",
    "ssl.ca.location": "/etc/pki/ca.pem",
    "acks": "all",
    "enable.idempotence": True,
    "compression.type": "zstd",
    "linger.ms": 50,
    "batch.size": 262144,
    "delivery.timeout.ms": 120000,
}
producer = Producer(conf)

def on_delivery(err, msg):
    if err is not None:
        # Route to a retry queue or local WAL; do not silently drop
        print(f"delivery failed: {err}")

def publish(asset_id, tag, value, quality, source_time_iso):
    payload = {
        "asset_id": asset_id,
        "tag": tag,
        "value": value,
        "quality": quality,
        "source_time": source_time_iso,
        "ingest_time": time.time_ns() // 1_000_000,
    }
    producer.produce(
        topic="ot.plant1.line3.telemetry.raw.v1",
        key=asset_id.encode(),                      # keeps an asset's records ordered
        value=json.dumps(payload).encode(),
        headers=[("source", b"opcua://plc-07")],
        on_delivery=on_delivery,
    )
    producer.poll(0)                                # serve delivery callbacks

# At shutdown: producer.flush(30)
```

JSON is used here for readability. Production pipelines typically use a schema-governed binary format (see Serialization and Schema Governance).

### Consumer Design

#### Consumer Groups and Parallelism

Consumers sharing a `group.id` divide a topic's partitions among themselves. Each partition is read by at most one consumer in a group, so the **maximum useful parallelism of a group equals the number of partitions**. Different groups read the same data independently.

#### Offset Commits and Delivery Semantics

| Pattern | Behavior | OT Suitability |
| --- | --- | --- |
| Auto-commit | Commits periodically, possibly before processing finishes | Risk of data loss on crash. Avoid for critical sinks |
| Commit after processing | At-least-once. Duplicates are possible after a crash | Standard choice, paired with idempotent sinks |
| Commit before processing | At-most-once. Loss is possible | Only for data where loss is acceptable |
| Transactions (read-process-write) | Exactly-once within Kafka | Useful for stream-processing stages |

**Example:** at-least-once consumer writing to an idempotent sink

```python
from confluent_kafka import Consumer

c = Consumer({
    "bootstrap.servers": "central-k1:9092",
    "group.id": "tsdb-writer",
    "enable.auto.commit": False,
    "auto.offset.reset": "earliest",
    "isolation.level": "read_committed",
    "partition.assignment.strategy": "cooperative-sticky",
})
c.subscribe(["ot.plant1.line3.telemetry.clean.v1"])

batch = []
try:
    while True:
        msg = c.poll(1.0)
        if msg is None:
            if batch:
                upsert_batch(batch)        # idempotent: key = (asset, tag, source_time)
                c.commit(asynchronous=False)
                batch.clear()
            continue
        if msg.error():
            continue
        batch.append(msg)
        if len(batch) >= 5000:
            upsert_batch(batch)            # application-defined sink write
            c.commit(asynchronous=False)
            batch.clear()
finally:
    c.close()
```

The sink uses a deterministic unique key (for example `(asset_id, tag, source_time)`), so replays after a crash overwrite rather than duplicate.

#### Rebalancing

When group membership changes, partitions are reassigned. Eager rebalancing pauses the entire group. Cooperative rebalancing (`cooperative-sticky`) and the newer server-side consumer group protocol (KIP-848, available in Kafka 4.0 and later for clients that opt in) reduce disruption. Client-library support varies, so verify it for your client version. Long processing gaps cause `max.poll.interval.ms` violations, which trigger rebalances. Size batches and timeouts accordingly.

### Topic Design for OT Data

#### Naming Conventions

Adopt a consistent hierarchy, often aligned to the ISA-95 equipment hierarchy or a Unified Namespace (UNS). A **Unified Namespace** is an architectural pattern in which all operational data is published into one organized, hierarchical namespace, usually built on MQTT. Kafka topic names cannot use the same slash-separated hierarchy, so the hierarchy is mapped into dot-separated names or into record keys and headers.

```text
ot.<site>.<area>.<domain>.<stage>.<version>

ot.plant1.line3.telemetry.raw.v1
ot.plant1.line3.telemetry.clean.v1
ot.plant1.line3.telemetry.agg1m.v1
ot.plant1.line3.events.alarms.v1
ot.plant1.asset.state.v1
```

Kafka treats `.` and `_` similarly in some metric names, and mixing them can produce naming collisions in metrics. Pick one convention, and never include secrets or personal data in topic names.

#### Topic Granularity Trade-offs

| Strategy | Advantages | Drawbacks |
| --- | --- | --- |
| One topic per tag | Simple filtering | Explodes partition count; overloads the controller and brokers |
| One topic per machine | Natural isolation | Many small topics at large scale |
| One topic per line or area | Balanced. Key identifies asset | Consumers filter by key or header |
| One topic per data class (telemetry, events, state) | Clear retention and schema policy | Needs disciplined keys and headers |

A good default is **one topic per data class per area or site**, with `asset_id` as the record key. Avoid per-tag topics: tag counts in industrial plants routinely reach tens or hundreds of thousands.

#### Record Keys and Ordering

- Key by `asset_id` (or by `asset_id + tag`) so that records for one entity always land in the same partition and stay ordered.
- A skewed key distribution creates **hot partitions**, for example one high-rate vibration asset dominating a partition.
- Increasing a topic's partition count later changes the key-to-partition mapping for new records, which breaks per-key ordering assumptions across the change. Plan partition counts with headroom. Partition counts cannot be reduced.

#### Topic Configuration Examples

**Example:** create a telemetry topic

```bash
kafka-topics.sh --bootstrap-server edge-k1:9092 --command-config client.properties \
  --create --topic ot.plant1.line3.telemetry.raw.v1 \
  --partitions 12 --replication-factor 3 \
  --config min.insync.replicas=2 \
  --config retention.ms=604800000 \
  --config compression.type=producer
```

**Output**

```text
Created topic ot.plant1.line3.telemetry.raw.v1.
```

**Example:** create a compacted "last known value" topic

```bash
kafka-topics.sh --bootstrap-server edge-k1:9092 --command-config client.properties \
  --create --topic ot.plant1.asset.state.v1 \
  --partitions 6 --replication-factor 3 \
  --config cleanup.policy=compact \
  --config min.insync.replicas=2 \
  --config delete.retention.ms=86400000 \
  --config min.cleanable.dirty.ratio=0.1
```

#### Retention vs. Compaction

| Policy | Behavior | OT Use |
| --- | --- | --- |
| `cleanup.policy=delete` (time or size) | Old segments are removed after retention | Raw telemetry, events |
| `cleanup.policy=compact` | Keeps at least the latest record per key | Current asset state, configuration, tag metadata, "last value" cache |
| `delete,compact` | Both | Bounded-history state |

For a compacted topic, a record with a key and a **null value** (a tombstone) signals deletion of that key. Emit tombstones when assets or tags are decommissioned.

### Serialization and Schema Governance

#### Formats

| Format | Characteristics | OT Consideration |
| --- | --- | --- |
| JSON | Human-readable, verbose, no built-in schema | Fast prototyping and debugging. Weak contracts |
| Avro | Compact binary, schema-driven, strong evolution rules | Common with Kafka and Schema Registry |
| Protobuf | Compact binary, field-numbered, wide language support | Good when the same schemas are used in gRPC or Sparkplug B decoding |
| JSON Schema | JSON with validation | Bridge between readability and governance |

**Schema Registry** (Confluent Schema Registry and compatible implementations such as Apicurio) stores schemas and enforces compatibility rules. Producers that use the registry-aware serializers prefix each message with a magic byte and a 4-byte schema ID. Consumers fetch the schema by ID.

Compatibility modes include `BACKWARD`, `FORWARD`, `FULL`, and their `_TRANSITIVE` variants. In mixed-version industrial fleets, `FULL_TRANSITIVE` is a conservative choice because producers and consumers upgrade on independent schedules.

#### A Canonical OT Telemetry Envelope

**Example:** Avro schema

```json
{
  "type": "record",
  "name": "TelemetryPoint",
  "namespace": "com.example.ot.v1",
  "fields": [
    {"name": "asset_id",    "type": "string"},
    {"name": "tag",         "type": "string"},
    {"name": "value", "type": [
        {"type": "record", "name": "Num", "fields": [{"name": "v", "type": "double"}]},
        {"type": "record", "name": "Int", "fields": [{"name": "v", "type": "long"}]},
        {"type": "record", "name": "Bool","fields": [{"name": "v", "type": "boolean"}]},
        {"type": "record", "name": "Str", "fields": [{"name": "v", "type": "string"}]}
    ]},
    {"name": "unit",        "type": ["null", "string"], "default": null},
    {"name": "quality",     "type": {"type": "enum", "name": "Quality",
                                      "symbols": ["UNSPECIFIED", "GOOD", "UNCERTAIN", "BAD"],
                                      "default": "UNSPECIFIED"}},
    {"name": "source_time", "type": {"type": "long", "logicalType": "timestamp-millis"}},
    {"name": "ingest_time", "type": {"type": "long", "logicalType": "timestamp-millis"}},
    {"name": "raw_status",  "type": ["null", "long"], "default": null},
    {"name": "source",      "type": ["null", "string"], "default": null}
  ]
}
```

**Key Points**

- **`source_time`** is the time the value was sampled or produced at the device (for OPC UA, the `SourceTimestamp`). **`ingest_time`** is when the pipeline received it. Keeping both enables latency measurement and correct event-time processing.
- **`quality`** preserves validity information. OPC UA status codes map to `GOOD`, `UNCERTAIN`, and `BAD` severity classes, and the raw code can be retained in `raw_status`.
- Include the **unit** and engineering context explicitly. Numeric values without units invite downstream errors.
- Avoid silently converting `NaN` or infinity. Validate and mark them with a bad-quality flag.

#### Message Size and Waveform Data

Default broker and topic message limits are around 1 MiB (`message.max.bytes` and `max.message.bytes`). High-rate waveform data such as vibration should be **chunked into time windows** or sent via the **claim-check pattern**: store the large payload in object storage and publish only a reference plus metadata on Kafka.

### Ingesting OT Protocols into Kafka

#### Protocol Mapping Overview

| Source | Ingestion Approach |
| --- | --- |
| **OPC UA** (a client/server and pub/sub industrial interoperability standard with a typed information model) | Kafka Connect OPC UA source connectors, a gateway or edge platform with a Kafka sink, or a custom client using an OPC UA SDK |
| **MQTT** (lightweight publish/subscribe for devices) | Kafka Connect MQTT source, a broker-native Kafka extension or bridge, or a custom bridge service |
| **Sparkplug B** (an MQTT payload and topic specification using protobuf, with birth/death certificates for state management) | Decode protobuf in a bridge or stream processor and flatten metrics into the canonical envelope |
| **Modbus, S7, EtherNet/IP, and others** | Apache PLC4X (a protocol-adapter library with a Kafka Connect source) or an industrial edge gateway |
| **Historians and SQL-backed systems** | JDBC source connectors, or change data capture (for example Debezium) for supported databases |
| **Files and batch exports (CSV, MES exports)** | File-based connectors or batch jobs that publish records |

Commercial edge platforms and industrial DataOps products also provide Kafka connectivity. Connector availability, licensing, and property names vary by vendor and version, so verify with the connector's documentation.

#### Kafka Connect

**Kafka Connect** is a framework for running source connectors (external system to Kafka) and sink connectors (Kafka to external system). It provides scalable workers, offset tracking, configurable converters, and Single Message Transforms (SMTs).

**Example:** illustrative MQTT source connector configuration submitted through the Connect REST API

```bash
curl -X POST -H "Content-Type: application/json" http://connect:8083/connectors -d '{
  "name": "mqtt-line3-source",
  "config": {
    "connector.class": "io.confluent.connect.mqtt.MqttSourceConnector",
    "tasks.max": "2",
    "mqtt.server.uri": "ssl://mqtt-broker:8883",
    "mqtt.topics": "plant1/line3/+/telemetry",
    "kafka.topic": "ot.plant1.line3.telemetry.raw.v1",
    "mqtt.qos": "1",
    "key.converter": "org.apache.kafka.connect.storage.StringConverter",
    "value.converter": "org.apache.kafka.connect.converters.ByteArrayConverter"
  }
}'
```

The class name and property keys above are illustrative. Different MQTT connectors (vendor, open-source, or broker-native) use different property names.

**Example:** illustrative sink connector for a time-series store via JDBC (for a database that exposes a compatible JDBC driver)

```json
{
  "name": "tsdb-sink",
  "config": {
    "connector.class": "io.confluent.connect.jdbc.JdbcSinkConnector",
    "topics": "ot.plant1.line3.telemetry.clean.v1",
    "connection.url": "jdbc:postgresql://tsdb:5432/ot",
    "insert.mode": "upsert",
    "pk.mode": "record_value",
    "pk.fields": "asset_id,tag,source_time",
    "auto.create": "false",
    "errors.tolerance": "all",
    "errors.deadletterqueue.topic.name": "ot.dlq.tsdb-sink.v1",
    "errors.deadletterqueue.context.headers.enable": "true"
  }
}
```

Note the **`upsert` mode with a natural primary key** (idempotent writes) and the **dead-letter queue (DLQ)** for records that fail conversion or writing, so that a malformed record does not stall the pipeline.

#### Sparkplug B Handling

Sparkplug B publishes state and data on MQTT topics of the form `spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]`, with message types such as `NBIRTH`, `NDATA`, `DBIRTH`, `DDATA`, `NDEATH`, and `DDEATH`. Metrics are sent by alias after the birth certificate defines the name-to-alias mapping. A decoder must therefore keep **state** (the alias table per edge node). Consider a stateful stream processor or a dedicated bridge that:

1. Consumes the raw Sparkplug payload bytes.
2. Tracks birth certificates to resolve aliases to metric names.
3. Emits one canonical `TelemetryPoint` per metric, preserving metric timestamps and quality.
4. Publishes node and device lifecycle events to a separate topic.

### Stream Processing for OT Data

#### Processing Options

| Engine | Model | Typical OT Use |
| --- | --- | --- |
| **Kafka Streams** | Java/Scala library embedded in an application | Stateful transforms, joins, windowed aggregations, close to Kafka |
| **Apache Flink** | Distributed stream processor with strong event-time support and SQL | Complex event processing, large-scale windowing, ML feature pipelines |
| **ksqlDB** | SQL-like streaming layer over Kafka | Quick declarative filters and aggregates. Check current project status and licensing for your environment |
| **Custom consumers** | Any language | Simple routing, protocol translation |
| **Spark Structured Streaming** | Micro-batch and continuous processing | Combined batch and streaming analytics |

#### Common OT Stream Processing Tasks

1. **Validation and cleansing:** drop or flag bad-quality values, out-of-range readings, and malformed records (route to a DLQ).
2. **Deduplication:** remove repeated records using `(asset_id, tag, source_time)`.
3. **Deadband and report-by-exception filtering:** emit only when the value changes by more than a threshold, reducing volume.
4. **Downsampling and aggregation:** compute min/max/avg/count per window for long-term storage.
5. **Enrichment:** join telemetry with an asset model (compacted topic) to add site, line, equipment class, units, and limits.
6. **Derived signals:** compute OEE components, energy per unit, rate of change, or virtual tags.
7. **Alarm and event detection:** threshold and pattern detection that feeds an events topic.
8. **Anomaly detection and inference:** apply statistical or ML models to windows of data.
9. **Sessionization and batch tracking:** segment the stream by production order, recipe, or batch ID.

#### Event Time, Late Data, and Watermarks

In OT pipelines, **processing time** (when a record arrives) and **event time** (when the measurement occurred) can differ substantially, especially after a link outage when buffered data is replayed. Windowed calculations should use **event time** (`source_time`). The engine then needs a policy for late records:

- A **watermark** is the engine's estimate of "event time has progressed to T, so earlier data is mostly complete".
- **Allowed lateness or grace periods** keep windows open for stragglers.
- A window that has already closed and emitted results will not include records arriving after the grace period unless you design a correction mechanism.

If the watermark allows a maximum out-of-orderness $\delta$, a tumbling window $[t_0, t_0 + W)$ is considered complete when the watermark reaches:

$$t_{\text{close}} = t_0 + W + \delta$$

A larger $\delta$ improves completeness but delays results by the same amount. For edge-to-cloud replay after hours-long outages, a practical design is to keep the live path with a modest $\delta$ and run a separate backfill path for very late data.

**Example:** Kafka Streams one-minute aggregates with event-time windows

```java
StreamsBuilder builder = new StreamsBuilder();

KStream<String, TelemetryPoint> raw = builder.stream(
    "ot.plant1.line3.telemetry.clean.v1",
    Consumed.with(Serdes.String(), telemetrySerde)
            .withTimestampExtractor(new SourceTimeExtractor())  // reads source_time
);

raw.filter((assetId, p) -> p.getQuality() == Quality.GOOD)
   .groupBy((assetId, p) -> assetId + "|" + p.getTag(),
            Grouped.with(Serdes.String(), telemetrySerde))
   .windowedBy(TimeWindows.ofSizeAndGrace(Duration.ofMinutes(1), Duration.ofSeconds(30)))
   .aggregate(Stats::new,
              (key, p, agg) -> agg.add(p.getValueAsDouble()),
              Materialized.with(Serdes.String(), statsSerde))
   .suppress(Suppressed.untilWindowCloses(Suppressed.BufferConfig.unbounded()))
   .toStream()
   .map((wk, s) -> KeyValue.pair(wk.key(), s.toRecord(wk.window().start(), wk.window().end())))
   .to("ot.plant1.line3.telemetry.agg1m.v1", Produced.with(Serdes.String(), statsRecordSerde));

Properties props = new Properties();
props.put(StreamsConfig.APPLICATION_ID_CONFIG, "line3-agg1m");
props.put(StreamsConfig.PROCESSING_GUARANTEE_CONFIG, StreamsConfig.EXACTLY_ONCE_V2);
```

`SourceTimeExtractor` (a `TimestampExtractor` implementation) and `Stats` are application-defined. The `suppress` operator emits one final result per window after the grace period instead of continuous updates, at the cost of buffering state. `BufferConfig.unbounded()` needs careful memory sizing on edge hardware.

**Example:** Flink SQL tumbling window with a watermark

```sql
CREATE TABLE telemetry (
  asset_id    STRING,
  tag         STRING,
  `value`     DOUBLE,
  quality     STRING,
  source_time TIMESTAMP_LTZ(3),
  WATERMARK FOR source_time AS source_time - INTERVAL '10' SECOND
) WITH (
  'connector' = 'kafka',
  'topic' = 'ot.plant1.line3.telemetry.clean.v1',
  'properties.bootstrap.servers' = 'central-k1:9092',
  'properties.group.id' = 'flink-agg1m',
  'scan.startup.mode' = 'group-offsets',
  'format' = 'json'
);

SELECT
  asset_id, tag, window_start, window_end,
  MIN(`value`) AS v_min, MAX(`value`) AS v_max, AVG(`value`) AS v_avg, COUNT(*) AS n
FROM TABLE(
  TUMBLE(TABLE telemetry, DESCRIPTOR(source_time), INTERVAL '1' MINUTE))
WHERE quality = 'GOOD'
GROUP BY asset_id, tag, window_start, window_end;
```

Connector option names and supported startup modes vary by Flink and connector version.

#### Enrichment with a Compacted Asset Model

A common pattern joins the high-volume telemetry stream against a **compacted topic** of asset metadata (a `KTable` in Kafka Streams, or a versioned or lookup table in Flink). The table holds the latest metadata per key, so each telemetry record can be stamped with engineering units, limits, equipment class, and hierarchy without a database call per record.

```mermaid
flowchart LR
    RAW[telemetry.raw.v1] --> VAL[Validate and dedupe]
    VAL -->|invalid| DLQ[telemetry.dlq.v1]
    VAL --> CLEAN[telemetry.clean.v1]
    META[(asset.metadata.v1<br/>compacted)] --> ENR
    CLEAN --> ENR[Enrich with asset model]
    ENR --> ENRT[telemetry.enriched.v1]
    ENRT --> AGG[Window aggregate]
    AGG --> A1[telemetry.agg1m.v1]
    ENRT --> ALM[Rule / anomaly detection]
    ALM --> EVT[events.alarms.v1]
    ENRT --> STATE[Last value by tag]
    STATE --> ST[(asset.state.v1<br/>compacted)]
```

### Capacity Planning and Sizing

#### Throughput Estimation

For $N_{\text{tags}}$ tags each sampled at frequency $f$ (Hz) with an average serialized record size $s$ (bytes):

$$T = N_{\text{tags}} \cdot f \cdot s \quad \text{(bytes/second, ingress)}$$

Storage needed for a retention period $r$ (seconds) with replication factor $R$, and an average compression ratio $c$ (uncompressed size divided by compressed size):

$$S \approx \frac{T \cdot r \cdot R}{c}$$

**Example:** 50,000 tags at 1 Hz, 100 bytes per record, 7-day retention, replication factor 3

- $T = 50{,}000 \times 1 \times 100 = 5{,}000{,}000$ bytes/s, about 5 MB/s.
- Per day: $5\times10^{6} \times 86{,}400 \approx 432$ GB uncompressed per replica.
- For 7 days with $R=3$ and no compression: $432 \times 7 \times 3 \approx 9.07$ TB.
- With an assumed compression ratio of 3: roughly 3 TB. [Inference: actual compression depends strongly on payload format, batching, and value entropy. Benchmark with representative data.]

These numbers exclude index overhead, headroom for rebalancing or disk failures, and growth. Plan spare capacity, commonly a substantial margin above the computed steady state.

#### Partition Count

Let $T_p$ be the sustainable per-partition producer throughput and $T_c$ the per-partition consumer throughput of the slowest consumer group. A lower bound on partition count is:

$$P \ge \max\left(\frac{T}{T_p},\ \frac{T}{T_c},\ C_{\max}\right)$$

where $C_{\max}$ is the largest number of consumer instances you want to run in parallel for any group. Measure $T_p$ and $T_c$ on your hardware, since they depend on record size, compression, and processing logic. Too many partitions increase broker file handles, replication overhead, end-to-end latency after failures, and controller load. Choose the smallest count that meets throughput and parallelism targets with some growth margin.

#### Latency Considerations

End-to-end latency is the sum of source sampling, collection, batching (`linger.ms`), network transit, replication (`acks=all`), consumer poll and batch behavior, and processing. A well-tuned LAN deployment can reach latencies in the tens of milliseconds for the Kafka hop, but actual results depend on hardware, settings, and load [Inference]. Kafka does not offer hard real-time guarantees. Do not use it inside deterministic control loops.

### Edge-to-Cloud and Multi-Site Topologies

#### Patterns

| Pattern | Description | Use When |
| --- | --- | --- |
| **Direct-to-central** | Gateways produce straight to the central cluster | Reliable links, small sites. Needs local buffering for outages |
| **Edge cluster + replication** | Each plant runs a small cluster and replicates upstream | Intermittent WAN, local consumers needing low latency, regulatory locality |
| **Hub-and-spoke** | Many plant clusters aggregate into one central cluster | Enterprise analytics across sites |
| **Active-passive DR** | A standby cluster receives replicated data | Disaster recovery |
| **Active-active** | Bidirectional mirroring between regions | Advanced. Requires loop prevention and careful design |

#### MirrorMaker 2 (MM2)

MirrorMaker 2 is the Kafka-bundled cross-cluster replication framework built on Kafka Connect. It replicates topics, consumer group offset checkpoints, and topic configurations.

**Example:** MM2 configuration from an edge cluster to a central cluster

```properties
clusters = edge, central
edge.bootstrap.servers = edge-k1:9092,edge-k2:9092
central.bootstrap.servers = central-k1:9092,central-k2:9092,central-k3:9092

edge->central.enabled = true
edge->central.topics = ot\.plant1\..*\.telemetry\..*, ot\.plant1\.asset\..*
central->edge.enabled = false

replication.factor = 3
sync.group.offsets.enabled = true
emit.checkpoints.enabled = true

# Default policy prefixes replicated topics with the source alias (e.g. edge.ot.plant1...)
# Use the identity policy to preserve names (available in Kafka 3.0+ in MM2):
replication.policy.class = org.apache.kafka.connect.mirror.IdentityReplicationPolicy
```

The default replication policy renames remote topics by prefixing the source cluster alias, which helps prevent replication loops in bidirectional setups. The identity policy keeps the original names but removes that safeguard, so avoid bidirectional mirroring of the same topics with it. Commercial cluster-linking and replicator products exist, and their features differ by vendor.

#### Lightweight Edge Deployment

- A single-node KRaft broker can run in a container on an industrial PC or Kubernetes-class node. It has no broker-level fault tolerance with replication factor 1. Use it where local buffering, not high availability, is the requirement, and pair it with replication upstream.
- Three-node edge clusters provide high availability and suit larger or critical plants.
- Some teams choose Kafka API-compatible platforms (for example Redpanda) for a smaller footprint. Verify client compatibility and feature coverage for your use case.
- Tune JVM heap, page cache, and disk type deliberately. Kafka relies heavily on the OS page cache and sequential disk I/O. Under-provisioned edge hardware commonly causes instability.

#### Store-and-Forward Behavior

When the WAN link drops, producers and edge consumers keep writing to the local cluster. MirrorMaker 2 (a consumer/producer pair internally) resumes from its last committed position when connectivity returns, replicating the backlog. Size local retention to cover the longest expected outage plus catch-up time:

$$r_{\text{edge}} \ge t_{\text{outage,max}} + t_{\text{catch-up}}$$

The catch-up duration depends on backlog size and on the **replication bandwidth headroom** $B_{\text{headroom}} = B_{\text{link}} - B_{\text{live}}$:

$$t_{\text{catch-up}} \approx \frac{T \cdot t_{\text{outage}}}{B_{\text{headroom}}}$$

If the link barely exceeds live-traffic needs, catch-up may take very long. Consider rate-limiting replication or prioritizing critical topics.

### Security

#### Threat Context

OT networks prioritize availability and safety. A streaming platform that bridges OT and IT introduces new attack surface. In IEC 62443 terms, the path between the plant network and the enterprise or cloud network is a **conduit** between **zones**, and the platform must respect zone boundaries and least-privilege access. In the Purdue model, plant-level Kafka typically sits at Level 3, with replication crossing a DMZ at Level 3.5 to Level 4 or the cloud.

#### Kafka Security Controls

| Control | Mechanism |
| --- | --- |
| Encryption in transit | TLS on all listeners (client and inter-broker) |
| Authentication | mTLS (client certificates), SASL/SCRAM, SASL/OAUTHBEARER (OIDC), or SASL/GSSAPI (Kerberos) |
| Authorization | ACLs (or a platform RBAC layer) per principal, topic prefix, and group |
| Encryption at rest | Disk or volume encryption (Kafka itself does not encrypt log segments) |
| Payload confidentiality | Application-level encryption for sensitive fields |
| Network | Segmentation, firewall rules, outbound-initiated connections where possible |
| Auditing | Broker authorizer logs and client quotas |
| Secrets | External secret stores. No credentials in configuration repositories |

**Example:** least-privilege ACLs for a gateway principal and a consumer group

```bash
# Gateway may only write telemetry topics for its plant
kafka-acls.sh --bootstrap-server edge-k1:9092 --command-config admin.properties \
  --add --allow-principal User:gw-017 \
  --operation Write --operation Describe \
  --topic ot.plant1. --resource-pattern-type prefixed

# Analytics consumer may read telemetry and use its own group
kafka-acls.sh --bootstrap-server edge-k1:9092 --command-config admin.properties \
  --add --allow-principal User:analytics-svc \
  --operation Read --operation Describe \
  --topic ot.plant1.line3.telemetry. --resource-pattern-type prefixed
kafka-acls.sh --bootstrap-server edge-k1:9092 --command-config admin.properties \
  --add --allow-principal User:analytics-svc \
  --operation Read --group analytics- --resource-pattern-type prefixed
```

Broker settings for ACL enforcement in KRaft mode reference the standard authorizer class, and mTLS principals map from certificate distinguished names. Verify the exact configuration for your version.

#### Unidirectional Links

Some critical environments enforce one-way data flow (data diodes or unidirectional gateways) from OT to IT. Kafka's protocol is inherently bidirectional (acknowledgments, metadata fetches, group coordination), so it cannot cross a hardware diode directly. Typical designs use a vendor-provided replication product that reads from the OT-side cluster, transmits over the diode using a one-way protocol, and re-publishes into a Kafka cluster on the IT side. Reliability guarantees on such links depend on the product (for example, there is no back-channel for acknowledgments) [Inference: verify loss-handling behavior with the vendor].

#### Commands and Write-Back

Do not route safety-relevant or control commands through a general analytics Kafka cluster without strong controls. If setpoint write-back is required:

- Use a dedicated command topic with separate ACLs and a narrow set of producers.
- Require idempotency keys and expiry timestamps on commands.
- Have a local, validated execution service in the OT zone perform range checks and authorization before writing to the control system.
- Keep safety functions independent of the streaming platform.

### Reliability and Operations

#### Delivery Semantics Across the Whole Pipeline

| Segment | Typical Guarantee | How to Strengthen |
| --- | --- | --- |
| Device to collector | Depends on protocol (polling gaps, MQTT QoS, OPC UA subscription queues) | Tune sampling and queue settings. Use sequence numbers where available |
| Collector to Kafka | At-least-once with idempotent producer | Durable local buffer for outages |
| Within Kafka | Replicated and durable with `acks=all` and `min.insync.replicas=2` | Adequate replication and rack or zone awareness |
| Kafka to stream processor | Exactly-once within Kafka using transactions | `exactly_once_v2` in Kafka Streams or Flink checkpointing with transactional sinks |
| Kafka to external sink | At-least-once by default | Idempotent upserts keyed on natural keys |

"Exactly-once" is an end-to-end property that depends on every hop. A gap upstream of Kafka (a dropped OPC UA sample, for instance) cannot be fixed by Kafka's internal guarantees.

#### Monitoring

| Metric | Why It Matters |
| --- | --- |
| Consumer group lag (per partition) | Detects slow or stalled consumers and backlog growth |
| Under-replicated partitions | Indicates broker or network trouble |
| ISR shrink/expand rate | Flapping replicas signal instability |
| Offline partitions and active controller count | Cluster health |
| Request and produce/fetch latency | Performance degradation |
| Disk usage and log directory health | Prevents retention failures and full disks |
| Network and request handler idle percentages | Saturation |
| Producer record error and retry rates | Collector and link problems |
| End-to-end latency (`ingest_time - source_time`) | Pipeline freshness from a data-consumer perspective |
| Connect task status and DLQ volume | Connector failures and bad-data trends |

Kafka exposes metrics via JMX. A common approach is a JMX exporter feeding Prometheus and Grafana, plus alerts on lag and under-replicated partitions.

**Example:** inspect consumer lag

```bash
kafka-consumer-groups.sh --bootstrap-server central-k1:9092 --command-config client.properties \
  --describe --group tsdb-writer
```

**Output**

```text
GROUP        TOPIC                                 PARTITION  CURRENT-OFFSET  LOG-END-OFFSET  LAG
tsdb-writer  ot.plant1.line3.telemetry.clean.v1    0          1820345         1820401         56
tsdb-writer  ot.plant1.line3.telemetry.clean.v1    1          1819977         1820002         25
tsdb-writer  ot.plant1.line3.telemetry.clean.v1    2          1821130         1821130         0
```

The output is illustrative. Column sets can differ slightly between Kafka versions.

#### Replay and Backfill

**Example:** reset a consumer group to a point in time to reprocess data after a bug fix

```bash
kafka-consumer-groups.sh --bootstrap-server central-k1:9092 --command-config client.properties \
  --group tsdb-writer --topic ot.plant1.line3.telemetry.clean.v1 \
  --reset-offsets --to-datetime 2026-09-30T00:00:00.000 --execute
```

The group must be inactive (all members stopped) for offset reset to apply. Replay is bounded by topic retention. For long-term replay, archive raw data to a data lake (or use tiered storage where available, noting that feature maturity and support vary by Kafka version and distribution).

#### Timestamps in Kafka Records

Kafka records carry a timestamp set either by the producer (`CreateTime`) or by the broker on append (`LogAppendTime`, configured with `message.timestamp.type`). This timestamp drives time-based retention, segment rolling, and time-indexed lookups such as `--to-datetime` resets. The **process** timestamp that matters for analytics is best carried as an explicit payload field (`source_time`). If you set the record timestamp to the device's time, be aware that clock drift and replayed historical data can produce very old or future timestamps that interact with retention and segment behavior. Broker-side timestamp validation options exist in newer versions [version-dependent].

#### Clock Synchronization

Event-time processing depends on trustworthy `source_time`. Synchronize controllers, gateways, and servers using NTP, or PTP where sub-millisecond alignment is required. Record clock-quality metadata when it matters, and alarm on gateways whose clocks drift beyond tolerance.

#### Upgrades and Change Management

- Use rolling upgrades with attention to the documented upgrade path and compatibility notes for your versions.
- Test schema changes in a staging registry with compatibility checks.
- Version topic names (`.v1`, `.v2`) for breaking data-model changes and run old and new versions in parallel during migration.
- Validate capacity changes (partition additions, reassignment) outside production shifts. Partition reassignment generates heavy replication traffic.

### Comparison with Related Technologies

| Attribute | Kafka | MQTT Broker | AMQP Broker | OPC UA Pub/Sub | gRPC Streaming |
| --- | --- | --- | --- | --- | --- |
| Primary model | Durable distributed log | Lightweight topic pub/sub | Queue/exchange messaging | Industrial pub/sub with information model | Point-to-point RPC streams |
| History and replay | Native (retention, offsets) | Limited (retained messages, persistent sessions) | Queue-dependent. Typically consumed messages are removed | Not a storage layer | None built in |
| Consumer scaling | Consumer groups and partitions | Shared subscriptions (broker-dependent) | Competing consumers | Subscribers | Application-defined |
| Payload schema | Flexible, often Schema Registry | Payload-agnostic | Payload-agnostic | Typed, standard-defined | Protobuf IDL |
| Client footprint | Heavy (JVM or librdkafka) | Very light | Moderate | Moderate | Moderate to heavy |
| Typical tier | Plant server, data center, cloud | Devices, edge, UNS | Enterprise integration | Machine-to-machine, cell level | Service-to-service |

The technologies are complementary. A common industrial stack uses **OPC UA or field protocols** at the machine level, **MQTT** (often with Sparkplug B or a UNS) for device and edge collection, and **Kafka** as the durable streaming backbone to analytics and enterprise systems.

### Design Patterns and Anti-Patterns

#### Recommended Patterns

- **Raw, clean, enriched, aggregate tiers:** separate topics per processing stage, each with its own retention and schema. Keep raw data to enable reprocessing.
- **DLQ everywhere:** invalid or undecodable records go to a dead-letter topic with error headers, not into an infinite retry loop.
- **Compacted state topics:** maintain last-known values and asset metadata as a queryable, replayable table.
- **Idempotent sinks:** use natural keys and upserts.
- **Claim check for large payloads:** keep Kafka messages small.
- **Schema-first contracts:** governed canonical envelope across sites.
- **Observability of data, not only infrastructure:** track freshness, completeness (expected vs. received tags), and quality distribution.

#### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| One topic per tag | Partition explosion, controller stress | Topics per data class and area. Key by asset or tag |
| Using processing time for windows | Wrong aggregates after outage replay | Event-time windows with grace periods |
| Auto-commit with slow sinks | Silent data loss on crash | Commit after successful sink writes |
| `acks=1` with replication factor 1 | Data loss on broker failure | `acks=all`, RF 3, `min.insync.replicas=2` where hardware permits |
| Ignoring bad quality codes | Corrupt analytics | Carry and filter on `quality` |
| Unbounded producer retries with no durable buffer | Memory exhaustion or loss during long outages | Durable edge buffering and bounded queues |
| Oversized messages (waveforms) | Broker rejections, latency spikes | Chunk or use claim check |
| No schema governance | Breaking consumers on field changes | Schema Registry with enforced compatibility |
| Hot partitions from skewed keys | Uneven load, consumer lag | Better key design or composite keys |
| Sending control commands through analytics topics | Safety and security risk | Dedicated, tightly controlled command path with local validation |
| Under-sized edge hardware | Broker instability, page-cache thrash | Benchmark on target hardware. Use SSD and adequate RAM |
| Clock skew between devices | Out-of-order or misaligned data | NTP or PTP and skew alarms |
| Shared credentials across gateways | Wide blast radius on compromise | Per-device credentials and scoped ACLs |

Behavior, defaults, and supported features differ between Kafka versions, client libraries, and vendor distributions. Verify against the documentation and release notes for the exact versions you deploy.

### End-to-End Design Checklist

1. Define the data model: canonical envelope with `asset_id`, `tag`, typed value, `unit`, `quality`, `source_time`, and `ingest_time`.
2. Choose a topic hierarchy aligned with site, area, data class, stage, and version. Avoid per-tag topics.
3. Register schemas and enforce compatibility in CI and in the registry.
4. Select ingestion paths per protocol (Connect, PLC4X, OPC UA clients, MQTT bridges) and normalize at the edge.
5. Configure producers for durability (`acks=all`, idempotence), batching, and compression. Add durable buffering for outages.
6. Size the cluster: throughput $T$, storage $S$, partition count $P$, and headroom for catch-up after outages.
7. Deploy edge clusters with upstream replication (MirrorMaker 2 or equivalent) and size edge retention for the longest outage.
8. Build processing tiers: validate, dedupe, enrich, aggregate, and detect events, using event-time semantics and DLQs.
9. Use idempotent sinks, and archive raw data for long-term replay.
10. Secure with TLS/mTLS, per-principal ACLs, network segmentation aligned to zones and conduits, and a separate, hardened path for any write-back.
11. Monitor infrastructure (lag, ISR, disk) and data (freshness, completeness, quality).
12. Rehearse failure scenarios: broker loss, WAN outage, consumer crash, schema change, clock skew, and certificate expiry.

**Key Points**

- Kafka is a durable, replayable, partitioned log that decouples many OT producers from many consumers. It complements MQTT, OPC UA, and field protocols rather than replacing them.
- Ordering is guaranteed only within a partition, so record keys (typically `asset_id`) and partition counts are central design decisions.
- Durability depends on replication factor, `min.insync.replicas`, and `acks=all`. "Exactly-once" holds within Kafka transactions and stream processors, and end-to-end only when sinks are idempotent and upstream gaps are handled.
- Carry `source_time` and `quality` explicitly, and use event-time windows with grace periods to handle late and replayed data correctly.
- Edge clusters with MirrorMaker 2 (or equivalent) provide store-and-forward behavior across unreliable WAN links. Size edge retention for outage duration plus catch-up time.
- Govern schemas with a registry and versioned topics, and use a DLQ so bad data never blocks the pipeline.
- Security follows zone-and-conduit principles: mTLS or SASL, scoped ACLs, segmentation, and strict separation of any control write-back path.
- Kafka is not a hard real-time technology and does not belong inside deterministic control loops.

**Conclusion**

Apache Kafka gives industrial organizations a scalable, durable, and replayable backbone for OT data. Protocol adapters and Kafka Connect normalize field data into schema-governed records. Stream processors turn the raw telemetry into clean, enriched, and aggregated streams. Sinks deliver the results to time-series databases, data lakes, analytics, and enterprise systems. With careful topic and key design, event-time semantics, idempotent sinks, edge-to-cloud replication, and zone-aware security, a Kafka-based pipeline can absorb the bursty, heterogeneous, and intermittently connected nature of industrial data. Its limits are equally clear: it requires server-class resources, operational discipline, and a clear boundary between analytics data flows and real-time control.

**Related Topics**

- MQTT, Sparkplug B, and Unified Namespace design for OT data
- OPC UA information models, subscriptions, and Pub/Sub mapping to Kafka records
- Apache PLC4X and multi-protocol industrial connectivity
- Kafka Connect: custom connectors, SMTs, converters, and error handling
- Schema Registry governance and Avro, Protobuf, and JSON Schema evolution
- Kafka Streams state stores, interactive queries, and exactly-once processing
- Apache Flink event-time processing, checkpoints, and complex event processing
- Time-series databases and industrial historians as Kafka sinks
- Data lake and lakehouse architectures (Parquet, Apache Iceberg) for OT archives
- MirrorMaker 2, cluster linking, and multi-site disaster recovery design
- Kafka tiered storage and long-term retention strategies
- Kafka security hardening: mTLS, SASL/OAUTHBEARER, ACLs, and audit
- IEC 62443 zones and conduits, the Purdue model, and unidirectional gateways
- Alternative streaming platforms (Redpanda, Apache Pulsar) and API-compatible options
- Stream-based anomaly detection, predictive maintenance, and ML feature pipelines
- Observability for data pipelines: freshness, completeness, and lineage
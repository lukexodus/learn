## Apache Kafka and Event Streaming


### Overview

Apache Kafka is a distributed, partitioned, replicated commit log. Applications publish immutable **events** (records) to named **topics**, and any number of consumers read those events independently, at their own pace, and can replay them. "Event streaming" is the practice of capturing data from sources such as sensors, PLCs, MES, and ERP as a continuous stream of events, storing it durably, and processing it in real time or retrospectively.

In Cyber-Physical Systems (CPS) and Industry 4.0, Kafka typically occupies the **supervisory, analytics, and enterprise-integration tiers**:

- **Telemetry backbone:** high-volume sensor, machine, and quality data from many plants flows into one ordered, replayable platform.
- **Decoupling:** producers (edge gateways) and consumers (historians, digital twins, ML pipelines, dashboards) evolve independently.
- **Replay and auditability:** a retained log lets you reprocess history when a model, rule, or schema changes, and supports traceability.
- **Stream processing:** windowed aggregations, joins, anomaly detection, and state materialization run continuously over events.

**Key Points**

- Kafka is not a hard real-time system. Deterministic closed-loop control (PLC scan cycles, fieldbus, TSN) stays at the field and control levels. Kafka serves monitoring, analytics, and integration.
- Ordering is guaranteed only within a single partition, so key selection is a primary design decision.
- Kafka is a durable log, not a queue. Consuming does not delete data. Retention policy determines deletion.

### Version Landscape

Kafka changes quickly, so version-dependent behavior is marked below. Release facts here came from a search of third-party and vendor documentation, so confirm them at `kafka.apache.org/downloads` before standardizing a version.

- ZooKeeper was removed in Kafka 4.0 (March 2025), leaving KRaft as the only metadata mode. The same documentation set lists 4.3.0 (May 2026) as the current release line. [axonops](https://axonops.com/docs/data-platforms/kafka/)[axonops](https://axonops.com/docs/data-platforms/kafka/)
- Kafka 4.0 requires Java 11 for clients and Streams, and Java 17 for brokers, Connect, and tools. [ssojet](https://ssojet.com/news/kafka-40-release-simplified-architecture-with-default-kraft)
- Queues for Kafka (KIP-932, "share groups") moved from early access in 4.0 to preview in 4.1. Version 4.2 added a RENEW acknowledgement type for share groups. Production-readiness status of share groups in later releases is [Unverified]. Check the release notes. [axonops](https://axonops.com/docs/data-platforms/kafka/)[axonops](https://axonops.com/docs/data-platforms/kafka/release-notes/)
- 3.9 was the last release line that supported ZooKeeper-based clusters. Migrating a ZooKeeper cluster to KRaft therefore has to happen on a 3.x line before upgrading to 4.x.

### Fundamentals

#### Core Terminology

| Concept | Definition |
| --- | --- |
| **Record (event)** | Key (optional), value, timestamp, and headers. The value is an opaque byte array to Kafka. |
| **Topic** | A named, logical stream of records, for example `acme.plant1.line2.vibration.v1`. |
| **Partition** | An ordered, append-only sequence of records. A topic has one or more partitions, which are the unit of parallelism and ordering. |
| **Offset** | A monotonically increasing integer identifying a record's position within one partition. |
| **Segment** | A file (plus indexes) holding a contiguous range of a partition's log. Retention deletes whole segments. |
| **Broker** | A server that stores partition replicas and serves produce and fetch requests. |
| **Replica / Leader / Follower** | Each partition has RF copies. One is the leader (serves reads and writes) and the others follow by fetching from the leader. |
| **ISR (in-sync replicas)** | The set of replicas currently caught up with the leader, within `replica.lag.time.max.ms`. |
| **Producer** | A client that appends records to topics. |
| **Consumer / Consumer group** | Clients that read records. Within a group, each partition is assigned to exactly one member at a time. Different groups read the same data independently. |
| **Controller (KRaft)** | A node in the Raft quorum that manages cluster metadata such as topics, partitions, leaders, and configs. |

#### Why the Log Is Fast

- **Sequential I/O:** appends and sequential reads are efficient on both HDD and SSD.
- **OS page cache:** Kafka relies on the operating system's page cache rather than a large JVM heap cache.
- **Zero-copy transfer:** with plaintext listeners, brokers can use `sendfile` to move bytes from page cache to socket without copying through user space. TLS prevents this optimization.
- **Batching and compression:** producers batch records per partition and compress whole batches.

#### Retention Models

| Policy | Config | Behavior | Typical CPS Use |
| --- | --- | --- | --- |
| Time/size delete | `cleanup.policy=delete`, `retention.ms`, `retention.bytes` | Old segments are removed after the limit. | Raw telemetry (days to weeks) |
| Log compaction | `cleanup.policy=compact` | Keeps at least the latest record per key. Tombstones (null values) delete keys. | Latest asset state, digital twin snapshots, reference data |
| Both | `cleanup.policy=compact,delete` | Compacts and also expires old data. | Bounded state history |
| Tiered storage | `remote.log.storage.system.enable=true` (broker), `remote.storage.enable=true` (topic) | Offloads old segments to object storage and keeps recent data local. | Long retention of historian-style data |

Tiered storage (KIP-405) requires a remote storage plugin, and behavior varies by plugin and version.

### Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 420" width="960" height="420" font-family="Arial, Helvetica, sans-serif">
<title>IIoT Event Streaming Pipeline (svg_diagram)</title>
<rect width="960" height="420" fill="#ffffff" />
<text x="480" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">IIoT Event Streaming Pipeline (svg_diagram)</text>
<rect x="20" y="90" width="150" height="170" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="95" y="120" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Field Level</text>
<text x="95" y="150" text-anchor="middle" font-size="12" fill="#1a1a1a">Sensors, PLCs,</text>
<text x="95" y="168" text-anchor="middle" font-size="12" fill="#1a1a1a">Drives, Robots</text>
<text x="95" y="200" text-anchor="middle" font-size="11" fill="#444444">(Purdue L0-L1)</text>
<line x1="170" y1="175" x2="210" y2="175" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="210" y="90" width="150" height="170" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="285" y="120" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Edge Gateway</text>
<text x="285" y="150" text-anchor="middle" font-size="12" fill="#1a1a1a">OPC UA client,</text>
<text x="285" y="168" text-anchor="middle" font-size="12" fill="#1a1a1a">MQTT / Sparkplug B,</text>
<text x="285" y="186" text-anchor="middle" font-size="12" fill="#1a1a1a">protocol translation</text>
<text x="285" y="220" text-anchor="middle" font-size="11" fill="#444444">(Purdue L2-L3)</text>
<line x1="360" y1="175" x2="400" y2="175" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="400" y="90" width="150" height="170" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="475" y="120" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Kafka Connect</text>
<text x="475" y="150" text-anchor="middle" font-size="12" fill="#1a1a1a">Source connectors,</text>
<text x="475" y="168" text-anchor="middle" font-size="12" fill="#1a1a1a">converters, SMTs,</text>
<text x="475" y="186" text-anchor="middle" font-size="12" fill="#1a1a1a">schema registry</text>
<line x1="550" y1="175" x2="590" y2="175" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="590" y="60" width="170" height="230" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="675" y="84" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Kafka Cluster (KRaft)</text>
<rect x="605" y="98" width="140" height="40" rx="4" fill="#ffffff" stroke="#e65100" />
<text x="675" y="122" text-anchor="middle" font-size="11" fill="#1a1a1a">Broker 1 (P0 L, P1 F)</text>
<rect x="605" y="148" width="140" height="40" rx="4" fill="#ffffff" stroke="#e65100" />
<text x="675" y="172" text-anchor="middle" font-size="11" fill="#1a1a1a">Broker 2 (P1 L, P2 F)</text>
<rect x="605" y="198" width="140" height="40" rx="4" fill="#ffffff" stroke="#e65100" />
<text x="675" y="222" text-anchor="middle" font-size="11" fill="#1a1a1a">Broker 3 (P2 L, P0 F)</text>
<text x="675" y="266" text-anchor="middle" font-size="11" fill="#1a1a1a">Topics: telemetry, alerts, state</text>
<line x1="675" y1="290" x2="675" y2="330" stroke="#333333" stroke-width="2" marker-start="url(#arrow)" marker-end="url(#arrow)" />
<rect x="590" y="330" width="170" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="675" y="358" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Stream Processing</text>
<text x="675" y="380" text-anchor="middle" font-size="12" fill="#1a1a1a">Kafka Streams / Flink</text>
<line x1="760" y1="95" x2="810" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="760" y1="185" x2="810" y2="185" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="760" y1="275" x2="810" y2="275" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="810" y="60" width="140" height="70" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="880" y="100" text-anchor="middle" font-size="12" fill="#1a1a1a">Historian / TSDB</text>
<rect x="810" y="150" width="140" height="70" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="880" y="190" text-anchor="middle" font-size="12" fill="#1a1a1a">Data Lake / ML</text>
<rect x="810" y="240" width="140" height="70" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="880" y="272" text-anchor="middle" font-size="12" fill="#1a1a1a">Digital Twin,</text>
<text x="880" y="290" text-anchor="middle" font-size="12" fill="#1a1a1a">MES, Alerts</text>
<text x="20" y="350" font-size="12" fill="#1a1a1a">Closed-loop control remains in PLCs and real-time fieldbuses.</text>
<text x="20" y="370" font-size="12" fill="#1a1a1a">Kafka serves supervisory, analytics, and integration tiers.</text>
</svg>

In the diagram, L marks a partition leader and F a follower. Purdue levels refer to the Purdue Enterprise Reference Architecture, a layered model of industrial networks in which Levels 0-1 are sensors and controllers, Level 2 is supervisory control, and Level 3 is site operations.

#### KRaft Metadata Management

Kafka's controller quorum uses the Raft consensus protocol (KRaft) to replicate a metadata log (the internal `__cluster_metadata` topic). Nodes are configured with `process.roles`:

- `broker`: stores data and serves clients.
- `controller`: participates in the metadata quorum.
- `broker,controller` (combined): suitable for development or small edge deployments. Production clusters typically isolate controllers on dedicated nodes (3 or 5 voters), because the quorum needs a majority: $\lfloor n/2 \rfloor + 1$ voters must be alive. A 3-voter quorum tolerates 1 failure, and a 5-voter quorum tolerates 2.

Static quorums use `controller.quorum.voters`. Dynamic quorums (KIP-853, available from 3.9 [version-dependent]) allow adding and removing controllers without downtime.

#### Replication and the Write Path

Each partition has one leader and RF-1 followers. Followers fetch from the leader, as consumers do. The **high watermark** is the highest offset replicated to all ISR members, and consumers only see records up to it.

```mermaid
sequenceDiagram
    participant P as Producer
    participant L as Leader Broker
    participant F1 as Follower 1
    participant F2 as Follower 2
    P->>L: ProduceRequest (batch, acks=all)
    L->>L: Append batch to leader log
    F1->>L: Fetch (replicate)
    F2->>L: Fetch (replicate)
    L->>L: Advance high watermark when ISR caught up
    L-->>P: ProduceResponse (base offset)
```

**Durability and Availability Rules** (with replication factor $RF$ and `min.insync.replicas` $m$, using `acks=all`):

- Writes succeed while $|ISR| \ge m$. Writes stay available through up to $RF - m$ replica failures.
- An acknowledged record exists on at least $m$ replicas, so it survives up to $m - 1$ simultaneous failures.
- With `unclean.leader.election.enable=false` (the default), a replica outside the ISR cannot become leader. This trades availability for no loss of acknowledged data.

A common production baseline is $RF = 3$, $m = 2$, `acks=all`: one broker can fail with no downtime and no loss.

### Producers

#### Key Configuration

| Config | Default (version-dependent) | Purpose |
| --- | --- | --- |
| `acks` | `all` (since 3.0) | Acknowledgment level: `0` none, `1` leader only, `all` all ISR. |
| `enable.idempotence` | `true` (since 3.0) | Prevents duplicates from retries using producer ID and per-partition sequence numbers. |
| `retries` | very large | Retries are bounded in practice by `delivery.timeout.ms`. |
| `delivery.timeout.ms` | 120000 | Upper bound on time from `send()` to success or failure. |
| `max.in.flight.requests.per.connection` | 5 | With idempotence, ordering is preserved for values up to 5. |
| `linger.ms` | 0 in 3.x, changed to 5 in 4.0 [version-dependent] | Time to wait to fill batches. Higher values raise throughput and latency. |
| `batch.size` | 16384 | Per-partition batch buffer size in bytes. |
| `compression.type` | `none` | `lz4`, `zstd`, `snappy`, or `gzip`. Batches are compressed as a unit. |
| `buffer.memory` | 32 MB | Total client memory for unsent records. |

#### Partitioning

- With a key: $\text{partition} = \text{toPositive}(\text{murmur2}(k)) \bmod P$, where $P$ is the partition count.
- Without a key: the default partitioner fills a batch for one partition before switching (sticky behavior), then moves on.
- **Increasing $P$ later changes the key-to-partition mapping.** Per-key ordering across the change is lost, so size partitions for growth up front.
- **Key design for CPS:** use a stable asset identifier (`press-01`) as the key, which keeps all events for that asset ordered. Avoid keys with highly skewed volume, because hot partitions cap throughput.

**Example**

```python
import json
import random
import time
from confluent_kafka import Producer

TOPIC = "acme.plant1.line2.vibration.v1"
ASSETS = ["press-01", "press-02", "cnc-07"]

producer = Producer({
    "bootstrap.servers": "broker1:9092,broker2:9092,broker3:9092",
    "client.id": "edge-gateway-line2",
    "enable.idempotence": True,
    "acks": "all",
    "compression.type": "lz4",
    "linger.ms": 20,
    "batch.size": 131072,
    "delivery.timeout.ms": 120000,
})

def on_delivery(err, msg):
    if err is not None:
        print(f"DELIVERY FAILED key={msg.key()}: {err}")
    else:
        print(f"OK {msg.topic()}[{msg.partition()}]@{msg.offset()}")

def read_sensor(asset_id):
    # Placeholder for real acquisition (OPC UA read, MQTT message, etc.)
    return round(random.gauss(2.5, 0.4), 3)

try:
    while True:
        for asset in ASSETS:
            event_time_ms = int(time.time() * 1000)
            event = {
                "asset_id": asset,
                "metric": "vibration_rms",
                "unit": "mm/s",
                "value": read_sensor(asset),
                "quality": "GOOD",
                "event_time_ms": event_time_ms,
            }
            producer.produce(
                topic=TOPIC,
                key=asset.encode("utf-8"),
                value=json.dumps(event).encode("utf-8"),
                headers={"schema": "vibration/1"},
                timestamp=event_time_ms,   # carry event time as the record timestamp
                on_delivery=on_delivery,
            )
        producer.poll(0)       # serve delivery callbacks
        time.sleep(0.1)
except KeyboardInterrupt:
    pass
finally:
    producer.flush(10)
```

**Output**

```text
OK acme.plant1.line2.vibration.v1[2]@10481
OK acme.plant1.line2.vibration.v1[4]@9873
OK acme.plant1.line2.vibration.v1[2]@10482
```

Partition numbers and offsets will differ per cluster. Handle `BufferError` (local queue full) in production by polling and retrying.

### Consumers and Consumer Groups

```mermaid
flowchart LR
    subgraph T["Topic: vibration (6 partitions)"]
        P0["P0"]
        P1["P1"]
        P2["P2"]
        P3["P3"]
        P4["P4"]
        P5["P5"]
    end
    subgraph GA["Group: anomaly-detector"]
        C1["Consumer 1"]
        C2["Consumer 2"]
        C3["Consumer 3"]
    end
    subgraph GB["Group: historian-sink"]
        D1["Consumer 1"]
    end
    P0 --> C1
    P1 --> C1
    P2 --> C2
    P3 --> C2
    P4 --> C3
    P5 --> C3
    P0 --> D1
    P1 --> D1
    P2 --> D1
    P3 --> D1
    P4 --> D1
    P5 --> D1
```

#### Behavior

- Within a group, each partition goes to exactly one member. The maximum useful group size equals the partition count.
- Different groups each receive the full stream, so one telemetry topic can feed anomaly detection, a historian sink, and a twin updater independently.
- Positions are tracked as committed offsets in the internal `__consumer_offsets` topic.
- **Consumer lag** for partition $p$ is $\text{lag}_p = LEO_p - \text{committed}_p$, where $LEO$ is the log end offset. Total lag is the sum across partitions. Sustained growth means consumers cannot keep up.

#### Rebalancing Protocols

| Protocol | Characteristics |
| --- | --- |
| Classic (eager) | All members revoke partitions during a rebalance (stop-the-world). |
| Classic with cooperative-sticky assignor | Incremental rebalances move only affected partitions. |
| New consumer protocol (KIP-848, `group.protocol=consumer`) | Assignment is computed on the broker-side group coordinator, rebalances are incremental and no longer need a global synchronization barrier. It is generally available from 4.0 [version-dependent]. Session and heartbeat timing become broker-side settings. |
| Static membership (`group.instance.id`) | A restarting member keeps its assignment within the session timeout, which avoids rebalances during rolling restarts. |

#### Key Consumer Configuration

| Config | Default | Notes |
| --- | --- | --- |
| `enable.auto.commit` | `true` | Prefer `false` with explicit commits after processing. |
| `auto.offset.reset` | `latest` | Used when no committed offset exists. `earliest` reads from the start of retention. |
| `isolation.level` | `read_uncommitted` | Use `read_committed` to hide aborted transactional records. |
| `max.poll.records` | 500 | Upper bound of records per `poll()`. |
| `max.poll.interval.ms` | 300000 | Max time between polls before the member is considered failed. |
| `session.timeout.ms` / `heartbeat.interval.ms` | 45000 / 3000 | Classic protocol failure detection. |
| `fetch.min.bytes` / `fetch.max.wait.ms` | 1 / 500 | Fetch latency/throughput trade-off. |

#### Share Groups (Queue Semantics)

Share groups (KIP-932) let multiple consumers cooperatively process records from the same partitions with per-record acknowledgment (accept, release, reject, and in 4.2 renew), without being limited by partition count. They fit work-queue patterns such as dispatching maintenance work orders or inspection tasks. Ordering is not guaranteed, and maturity depends on the release line [Unverified for production use].

**Example**

```python
import json
from confluent_kafka import Consumer, KafkaException

TOPIC = "acme.plant1.line2.vibration.v1"
LIMIT_MM_S = 4.0  # illustrative alert threshold

def handle_alert(event):
    # Must be idempotent: a record can be delivered more than once (at-least-once).
    print(f"ALERT {event['asset_id']} rms={event['value']} at {event['event_time_ms']}")

consumer = Consumer({
    "bootstrap.servers": "broker1:9092,broker2:9092,broker3:9092",
    "group.id": "anomaly-detector",
    "enable.auto.commit": False,
    "auto.offset.reset": "earliest",
    "isolation.level": "read_committed",
    "partition.assignment.strategy": "cooperative-sticky",
})
consumer.subscribe([TOPIC])

try:
    while True:
        msg = consumer.poll(1.0)
        if msg is None:
            continue
        if msg.error():
            raise KafkaException(msg.error())
        event = json.loads(msg.value())
        if event["value"] > LIMIT_MM_S:
            handle_alert(event)
        # Commit after processing => at-least-once. Batch commits in production for throughput.
        consumer.commit(message=msg, asynchronous=False)
finally:
    consumer.close()
```

### Delivery Semantics and Exactly-Once

| Semantic | How to Achieve | Failure Behavior |
| --- | --- | --- |
| At-most-once | Commit offset before processing | Records can be lost on a crash. |
| At-least-once | Process, then commit | Records can be duplicated after a crash. Handle with idempotent processing. |
| Exactly-once (within Kafka) | Idempotent producer, plus transactions that atomically write outputs and commit consumed offsets | Consumers with `read_committed` never see aborted data. |

**Mechanics**

- **Idempotent producer:** the broker deduplicates retried batches using the producer ID and a sequence number per partition.
- **Transactions:** a producer with a fixed `transactional.id` calls `initTransactions()`, `beginTransaction()`, `send()`, `sendOffsetsToTransaction()`, and `commitTransaction()`. A transaction coordinator on the broker records the transaction state, and producers with the same `transactional.id` fence older instances (zombie fencing).
- **Last stable offset (LSO):** `read_committed` consumers read only up to the LSO, so a long-running open transaction delays visibility.
- **Scope:** exactly-once covers Kafka-to-Kafka pipelines. For external systems such as a SQL database or historian, use idempotent upserts keyed by something like `(asset_id, event_time_ms, metric)`, or transactional sinks.

**Example**

```java
Properties pp = new Properties();
pp.put(ProducerConfig.BOOTSTRAP_SERVERS_CONFIG, "broker1:9092");
pp.put(ProducerConfig.TRANSACTIONAL_ID_CONFIG, "enricher-line2-0");
pp.put(ProducerConfig.KEY_SERIALIZER_CLASS_CONFIG, StringSerializer.class);
pp.put(ProducerConfig.VALUE_SERIALIZER_CLASS_CONFIG, StringSerializer.class);

Properties cp = new Properties();
cp.put(ConsumerConfig.BOOTSTRAP_SERVERS_CONFIG, "broker1:9092");
cp.put(ConsumerConfig.GROUP_ID_CONFIG, "enricher");
cp.put(ConsumerConfig.ENABLE_AUTO_COMMIT_CONFIG, "false");
cp.put(ConsumerConfig.ISOLATION_LEVEL_CONFIG, "read_committed");
cp.put(ConsumerConfig.KEY_DESERIALIZER_CLASS_CONFIG, StringDeserializer.class);
cp.put(ConsumerConfig.VALUE_DESERIALIZER_CLASS_CONFIG, StringDeserializer.class);

try (KafkaProducer<String, String> producer = new KafkaProducer<>(pp);
     KafkaConsumer<String, String> consumer = new KafkaConsumer<>(cp)) {

    producer.initTransactions();
    consumer.subscribe(List.of("raw.v1"));

    while (true) {
        ConsumerRecords<String, String> records = consumer.poll(Duration.ofMillis(500));
        if (records.isEmpty()) continue;

        producer.beginTransaction();
        try {
            Map<TopicPartition, OffsetAndMetadata> offsets = new HashMap<>();
            for (ConsumerRecord<String, String> r : records) {
                producer.send(new ProducerRecord<>("enriched.v1", r.key(), enrich(r.value())));
                offsets.put(new TopicPartition(r.topic(), r.partition()),
                            new OffsetAndMetadata(r.offset() + 1));
            }
            producer.sendOffsetsToTransaction(offsets, consumer.groupMetadata());
            producer.commitTransaction();
        } catch (ProducerFencedException | InvalidProducerEpochException e) {
            throw e; // another instance owns this transactional.id; shut down this instance
        } catch (KafkaException e) {
            producer.abortTransaction();
            // Also reset consumer positions to the last committed offsets before retrying.
        }
    }
}
```

### Data Modeling and Serialization

#### Topic Naming and Granularity

- Use a hierarchical, versioned convention aligned with the ISA-95 equipment hierarchy (enterprise, site, area, line, cell): `<enterprise>.<site>.<area>.<line>.<domain>.v<major>`.
- Prefer **one topic per event type or data domain**, with the asset ID as the **key**, rather than one topic per device. Per-device topics lead to topic and partition explosion and metadata overhead.
- Disable `auto.create.topics.enable` in production and create topics through reviewed configuration.

ISA-95 is the international standard for integrating enterprise and control systems. It defines the equipment hierarchy and the exchange of production data between levels.

#### Schemas

- Raw JSON is easy but unenforced. Use **Avro, Protobuf, or JSON Schema** with a schema registry for contracts and compatibility checks.
- Confluent Schema Registry is licensed under the Confluent Community License, not Apache 2.0. Apicurio Registry is an Apache-licensed alternative. Verify licensing for your deployment.
- Compatibility modes: **BACKWARD** (new schema reads old data), **FORWARD** (old schema reads new data), **FULL** (both). For long-retained telemetry, FULL or BACKWARD with transitive checks is common.

**Example**

```json
{
  "type": "record",
  "name": "TelemetryEvent",
  "namespace": "com.acme.cps",
  "fields": [
    {"name": "asset_id", "type": "string"},
    {"name": "metric", "type": "string"},
    {"name": "unit", "type": "string"},
    {"name": "value", "type": "double"},
    {"name": "quality", "type": {"type": "enum", "name": "Quality", "symbols": ["GOOD", "UNCERTAIN", "BAD"]}},
    {"name": "event_time_ms", "type": {"type": "long", "logicalType": "timestamp-millis"}},
    {"name": "firmware", "type": ["null", "string"], "default": null}
  ]
}
```

The `quality` field mirrors the quality concept in OPC UA (a platform-independent industrial interoperability standard whose values carry a status code such as Good, Uncertain, or Bad). Carrying it lets downstream consumers filter out bad readings.

#### Time Semantics

- **Event time** is when the measurement occurred at the source. **Ingestion (log-append) time** is when the broker stored it.
- Kafka stores a record timestamp governed by `message.timestamp.type`: `CreateTime` (producer-supplied, the default) or `LogAppendTime` (broker-assigned).
- Edge clock drift and buffered uploads after network outages produce late and out-of-order events. Use event-time windows with a grace period, and synchronize clocks (NTP, or PTP where precision matters).

### Kafka Connect

Kafka Connect is the integration framework shipped with Kafka for moving data between Kafka and external systems without custom code.

- **Workers** run **connectors**, which spawn **tasks**. Distributed mode provides scalability and fault tolerance, with config, offsets, and status stored in internal Kafka topics.
- **Converters** serialize data (Avro, JSON, Protobuf, bytes). **Single Message Transforms (SMTs)** apply lightweight per-record changes such as field masking, routing, or timestamp extraction.
- **Error handling:** `errors.tolerance=all` with a dead letter queue (`errors.deadletterqueue.topic.name`) isolates bad records in sink connectors.
- Common industrial integrations: MQTT source or sink connectors, OPC UA or PLC connectors (commercial or community, such as Apache PLC4X-based integrations), JDBC sinks for SQL historians, time-series database sinks, object storage sinks for data lakes, and Debezium CDC for MES and ERP databases.

**Example**

```json
{
  "name": "mqtt-source-line2",
  "config": {
    "connector.class": "io.confluent.connect.mqtt.MqttSourceConnector",
    "tasks.max": "1",
    "mqtt.server.uri": "ssl://mqtt-broker.plant1.local:8883",
    "mqtt.topics": "acme/plant1/line2/+/vibration",
    "kafka.topic": "mqtt.raw.v1",
    "key.converter": "org.apache.kafka.connect.storage.StringConverter",
    "value.converter": "org.apache.kafka.connect.converters.ByteArrayConverter",
    "confluent.topic.bootstrap.servers": "broker1:9092",
    "confluent.topic.replication.factor": "3"
  }
}
```

Connector class and property names are vendor-specific and vary by connector and version, so verify them against the documentation of the connector you install.

```bash
curl -X POST -H "Content-Type: application/json" \
     --data @mqtt-source.json http://connect:8083/connectors
```

Dead letter queue settings for a sink connector:

```json
{
  "errors.tolerance": "all",
  "errors.deadletterqueue.topic.name": "dlq.historian-sink.v1",
  "errors.deadletterqueue.topic.replication.factor": "3",
  "errors.deadletterqueue.context.headers.enable": "true",
  "errors.log.enable": "true"
}
```

### Stream Processing

#### Options

| Engine | Notes |
| --- | --- |
| **Kafka Streams** | A Java library (no separate cluster). It provides KStream and KTable abstractions, windowing, joins, local state stores (RocksDB by default) backed by compacted changelog topics, and exactly-once processing. |
| **Apache Flink** | A separate distributed engine with advanced event-time handling, complex event processing, and Kafka source and sink connectors. |
| **ksqlDB** | A SQL layer over Kafka Streams under the Confluent Community License. Licensing should be verified. |

#### Kafka Streams Concepts

- **KStream:** an unbounded sequence of independent events. **KTable:** a changelog interpreted as the latest value per key (a table view). **GlobalKTable:** a fully replicated table, useful for small reference data such as an asset registry.
- **Windows:** tumbling (fixed, non-overlapping), hopping (fixed, overlapping), sliding (defined by time difference between records), and session (gaps of inactivity).
- **Fault tolerance:** state stores are restored from changelog topics, and `num.standby.replicas` keeps warm copies for faster failover.
- **Event time and stream time:** windows close based on stream time, which advances only as new records arrive. An idle partition or asset can therefore delay window closure and suppressed output.
- **Parallelism:** the number of stream tasks is bounded by the partition count of the input topics. Co-partitioning (same key and partition count) is required for joins.

**Example**

```java
public class VibrationAlertApp {
    private static final double LIMIT_MM_S = 4.5; // illustrative threshold

    public static void main(String[] args) {
        Properties props = new Properties();
        props.put(StreamsConfig.APPLICATION_ID_CONFIG, "vibration-alerts");
        props.put(StreamsConfig.BOOTSTRAP_SERVERS_CONFIG, "broker1:9092");
        props.put(StreamsConfig.PROCESSING_GUARANTEE_CONFIG, StreamsConfig.EXACTLY_ONCE_V2);
        props.put(StreamsConfig.NUM_STANDBY_REPLICAS_CONFIG, 1);

        StreamsBuilder builder = new StreamsBuilder();

        // Assumes values are serialized as Double. In production use Avro/Protobuf serdes.
        builder.stream("vibration.v1", Consumed.with(Serdes.String(), Serdes.Double()))
            .filter((assetId, rms) -> rms > LIMIT_MM_S)
            .groupByKey()
            .windowedBy(TimeWindows.ofSizeAndGrace(Duration.ofMinutes(1), Duration.ofSeconds(10)))
            .count()
            .suppress(Suppressed.untilWindowCloses(Suppressed.BufferConfig.unbounded()))
            .toStream()
            .filter((window, count) -> count >= 5)
            .map((window, count) -> KeyValue.pair(
                window.key(),
                "asset=" + window.key() + ",exceedances=" + count
                    + ",windowStart=" + window.window().startTime()))
            .to("alerts.v1", Produced.with(Serdes.String(), Serdes.String()));

        KafkaStreams streams = new KafkaStreams(builder.build(), props);
        Runtime.getRuntime().addShutdownHook(new Thread(streams::close));
        streams.start();
    }
}
```

This topology raises an alert when an asset exceeds the vibration limit at least five times within a one-minute event-time window. Window timing uses the record timestamp, which the earlier producer example set to the event time.

### Industry 4.0 Integration Patterns

#### Kafka Compared with Other Industrial Messaging Technologies

| Technology | Model | Retention and Replay | Typical Placement | Strengths | Limitations |
| --- | --- | --- | --- | --- | --- |
| **Kafka** | Partitioned distributed log, pub/sub with consumer groups | Durable, configurable, full replay | Plant data center, cloud | Throughput, ordering per partition, ecosystem, stream processing | Heavier footprint, not for constrained devices, not hard real-time |
| **MQTT** | Broker pub/sub with topic hierarchy, QoS 0/1/2 | Retained last message per topic, limited history | Device to edge to gateway | Lightweight, simple, wide device support | No native long-term replay, limited processing |
| **AMQP** | Exchanges and queues with acknowledgments | Messages typically removed after consumption | Enterprise integration | Flexible routing, transactions | Lower fan-out and replay capability than a log |
| **OPC UA (client/server, PubSub)** | Information model plus services, PubSub over UDP, MQTT, or AMQP | Server-dependent (historical access is a separate service) | Machine and cell level | Rich semantics and device modeling | Not a bulk event store |
| **DDS** | Brokerless, data-centric pub/sub with QoS policies | Limited history QoS | Real-time embedded and robotics | Low-latency, deterministic QoS | Smaller ecosystem for analytics |

MQTT is a lightweight publish/subscribe protocol with three quality-of-service levels: 0 (at most once), 1 (at least once), and 2 (exactly once). DDS (Data Distribution Service) is a brokerless, data-centric middleware used in real-time and robotic systems.

#### Edge-to-Cloud Telemetry

- Devices and PLCs speak OPC UA, Modbus, or MQTT to an edge gateway. The gateway or a Connect source connector normalizes to a canonical schema and publishes to Kafka.
- **Sparkplug B** is an Eclipse specification that standardizes the MQTT topic namespace and a Protobuf payload for industrial use, including birth and death certificates that signal device state. A bridge converts Sparkplug messages into canonical Kafka events.
- A common design places MQTT at the device edge and Kafka as the durable analytical and integration tier. Using an MQTT-based unified namespace (a single hierarchical source of current plant state) for real-time state and Kafka for history is a design choice. Teams make other choices as well.

#### Digital Twin State Synchronization

A digital twin is a virtual model of a physical asset that is kept synchronized with operational data. Kafka supports this with:

- A **compacted topic** (`twin.state.v1`) keyed by asset ID, where the latest value per key is always retained.
- Twin services that load state by reading the topic from the beginning and then follow updates.
- Tombstone records for decommissioned assets.

```bash
bin/kafka-topics.sh --bootstrap-server broker1:9092 --create \
  --topic twin.state.v1 --partitions 6 --replication-factor 3 \
  --config cleanup.policy=compact \
  --config min.cleanable.dirty.ratio=0.1 \
  --config segment.ms=3600000 \
  --config min.insync.replicas=2
```

#### Event Sourcing and Predictive Maintenance

- **Event sourcing:** store production events (job started, quality check failed, tool changed) as the source of truth and derive views (OEE, genealogy, traceability) by replay.
- **Predictive maintenance pipeline:** raw telemetry topic, then a stream job computing windowed features (RMS, kurtosis, FFT bands), then a scoring service (model server or embedded model), then an alert topic consumed by CMMS or MES.
- **Reprocessing:** to roll out a new model, start a new consumer group at `earliest` and recompute from retained history.

#### Multi-Site Replication

- **MirrorMaker 2 (MM2)** is a Connect-based replication tool using `MirrorSourceConnector`, `MirrorCheckpointConnector`, and `MirrorHeartbeatConnector`. By default, replicated topics are prefixed with the source cluster alias (`DefaultReplicationPolicy`). `IdentityReplicationPolicy` keeps names unchanged.
- A typical topology is a Kafka cluster per plant (resilient to WAN outages and buffering locally), with MM2 forwarding selected topics to a central cluster.
- Running MM2 in the OT zone and producing outward keeps connections outbound-only from the plant. This is a design option, not a requirement.

```properties
clusters = plant, central
plant.bootstrap.servers = plant-kafka:9092
central.bootstrap.servers = central-kafka:9092
plant->central.enabled = true
plant->central.topics = acme\.plant1\..*
replication.factor = 3
sync.group.offsets.enabled = true
```

### Security

Security spans transport, authentication, authorization, and segmentation. IEC 62443 is the industrial automation and control systems security standard series. It organizes systems into **zones** and **conduits**, and Kafka at the IT/OT boundary should sit inside a defined zone with controlled conduits.

| Layer | Mechanism |
| --- | --- |
| **Encryption in transit** | TLS (`SSL` or `SASL_SSL` listeners). TLS disables zero-copy for those connections. |
| **Authentication** | mTLS, SASL/SCRAM-SHA-256/512, SASL/GSSAPI (Kerberos), SASL/OAUTHBEARER. SASL/PLAIN is only acceptable over TLS. |
| **Authorization** | ACLs through `StandardAuthorizer` in KRaft (`authorizer.class.name=org.apache.kafka.metadata.authorizer.StandardAuthorizer`). |
| **Quotas** | Per-user or per-client byte-rate and request quotas to isolate noisy producers. |
| **Segmentation** | Place brokers in a dedicated zone, restrict firewall rules to required ports, and use separate listeners for internal and external clients. |

**Example**

```bash
# Edge gateway may write to topics under the line prefix
bin/kafka-acls.sh --bootstrap-server broker1:9092 --command-config admin.properties \
  --add --allow-principal User:edge-gw-line2 \
  --operation Write --operation Describe \
  --topic acme.plant1.line2. --resource-pattern-type prefixed

# Analytics may read and use one consumer group
bin/kafka-acls.sh --bootstrap-server broker1:9092 --command-config admin.properties \
  --add --allow-principal User:analytics \
  --operation Read --operation Describe \
  --topic acme.plant1.line2. --resource-pattern-type prefixed \
  --group anomaly-detector
```

Transactional producers additionally require ACLs on the `TransactionalId` resource. With KRaft and SCRAM, initial credentials can be bootstrapped at storage formatting (`kafka-storage.sh format --add-scram`). Verify the exact options in your version's documentation.

### Deployment and Configuration

#### Quickstart (Single Node, KRaft)

```bash
KAFKA_CLUSTER_ID="$(bin/kafka-storage.sh random-uuid)"
bin/kafka-storage.sh format --standalone -t $KAFKA_CLUSTER_ID -c config/server.properties
bin/kafka-server-start.sh config/server.properties
```

The `--standalone` flag and the `config/server.properties` location apply to 4.x. In 3.x the sample KRaft configs lived in `config/kraft/`, so the command shape varies by version.

```bash
docker run -p 9092:9092 apache/kafka:latest   # pin an explicit version tag in real use
```

#### Production Layout (Illustrative)

A common starting layout is 3 dedicated controller nodes and 3 or more broker nodes, with `broker.rack` set per failure domain and topics created with $RF = 3$. Edge sites often run a 3-node combined-role cluster or a single-node cluster, depending on availability needs.

`controller.properties`:

```properties
process.roles=controller
node.id=1
controller.quorum.voters=1@ctrl1:9093,2@ctrl2:9093,3@ctrl3:9093
controller.listener.names=CONTROLLER
listeners=CONTROLLER://ctrl1:9093
listener.security.protocol.map=CONTROLLER:SSL
ssl.client.auth=required
# ssl.keystore.* and ssl.truststore.* omitted for brevity
log.dirs=/var/lib/kafka/metadata
```

`broker.properties`:

```properties
process.roles=broker
node.id=101
controller.quorum.voters=1@ctrl1:9093,2@ctrl2:9093,3@ctrl3:9093
controller.listener.names=CONTROLLER
listeners=SASL_SSL://0.0.0.0:9092
advertised.listeners=SASL_SSL://broker101.plant1.local:9092
listener.security.protocol.map=CONTROLLER:SSL,SASL_SSL:SASL_SSL
inter.broker.listener.name=SASL_SSL
sasl.enabled.mechanisms=SCRAM-SHA-512
sasl.mechanism.inter.broker.protocol=SCRAM-SHA-512
authorizer.class.name=org.apache.kafka.metadata.authorizer.StandardAuthorizer
super.users=User:admin
log.dirs=/data/kafka
broker.rack=rackA

num.partitions=6
default.replication.factor=3
min.insync.replicas=2
offsets.topic.replication.factor=3
transaction.state.log.replication.factor=3
transaction.state.log.min.isr=2
unclean.leader.election.enable=false
auto.create.topics.enable=false
log.retention.hours=168
```

Property sets are illustrative. Validate against the documentation for your Kafka version.

#### Operational CLI

```bash
# Create a topic
bin/kafka-topics.sh --bootstrap-server localhost:9092 --create \
  --topic acme.plant1.line2.vibration.v1 --partitions 6 --replication-factor 3 \
  --config min.insync.replicas=2 --config retention.ms=604800000

# Inspect leaders, replicas, ISR
bin/kafka-topics.sh --bootstrap-server localhost:9092 --describe \
  --topic acme.plant1.line2.vibration.v1

# Produce keyed messages interactively
bin/kafka-console-producer.sh --bootstrap-server localhost:9092 \
  --topic acme.plant1.line2.vibration.v1 \
  --property parse.key=true --property key.separator=:

# Consume with keys and timestamps
bin/kafka-console-consumer.sh --bootstrap-server localhost:9092 \
  --topic acme.plant1.line2.vibration.v1 --from-beginning \
  --property print.key=true --property print.timestamp=true

# Check consumer lag
bin/kafka-consumer-groups.sh --bootstrap-server localhost:9092 \
  --describe --group anomaly-detector
```

**Output**

```text
GROUP             TOPIC                           PARTITION  CURRENT-OFFSET  LOG-END-OFFSET  LAG
anomaly-detector  acme.plant1.line2.vibration.v1  0          10481           10490           9
anomaly-detector  acme.plant1.line2.vibration.v1  1          9873            9873            0
```

### Capacity Planning and Performance

#### Sizing Formulas

Partition count for target throughput $T$, with measured per-partition producer throughput $p$ and consumer throughput $c$:

$$P \ge \max\left(\frac{T}{p}, \frac{T}{c}\right)$$

Also keep $P \ge$ the maximum desired consumer parallelism.

Storage for event rate $r$ (events/s), average record size $b$ (bytes), retention $t_{ret}$ (s), replication factor $RF$, and compression ratio $\rho$:

$$S = \frac{r \cdot b \cdot t_{ret} \cdot RF}{\rho}$$

Cluster-wide network at ingest rate $T$ with $G$ consumer groups each reading the full stream:

$$\text{Inbound} = T \cdot RF \qquad \text{Outbound} = T \cdot (RF - 1) + T \cdot G$$

End-to-end latency decomposes approximately as:

$$L = L_{acq} + L_{linger} + L_{net} + L_{repl} + L_{poll} + L_{proc}$$

**Example**

A plant has 10,000 sensors at 10 Hz and 200 B per record, with 7-day retention, $RF = 3$, and 3 consumer groups:

- Rate: $r = 10{,}000 \times 10 = 100{,}000$ events/s, so $T = 100{,}000 \times 200\ \text{B} = 20$ MB/s.
- Retention: $t_{ret} = 7 \times 86{,}400 = 604{,}800$ s.
- Storage before compression: $S = 20 \times 10^{6} \times 604{,}800 \times 3 \approx 36.3$ TB. Real deployments divide this by the achieved compression ratio $\rho$ (workload-dependent) and add free-space headroom for compaction, rebalancing, and growth.
- Network: inbound is $20 \times 3 = 60$ MB/s cluster-wide, and outbound is $20 \times 2 + 20 \times 3 = 100$ MB/s. Across 3 brokers that is about 20 MB/s in and 33 MB/s out per broker.

#### Tuning Guidance

- **Throughput:** raise `linger.ms` and `batch.size`, enable `lz4` or `zstd` compression, and increase partitions.
- **Latency:** lower `linger.ms` (down to 0), reduce `fetch.max.wait.ms`, and avoid oversized batches.
- **Memory and disk:** leave RAM for the page cache rather than a very large JVM heap. Use dedicated fast disks, and avoid swapping.
- Latency in tuned LAN deployments commonly falls in the single-digit to tens of milliseconds [Inference: workload-dependent, benchmark on your hardware], but Kafka offers no deterministic latency bound.

### Monitoring and Troubleshooting

#### Key Metrics

| Metric (JMX MBean) | Meaning and Action |
| --- | --- |
| `kafka.server:type=ReplicaManager,name=UnderReplicatedPartitions` | Replicas out of the ISR. Investigate broker health, network, and disk. |
| `kafka.controller:type=KafkaController,name=OfflinePartitionsCount` | Partitions without a leader. Should be 0. |
| `kafka.controller:type=KafkaController,name=ActiveControllerCount` | Should be 1 cluster-wide. |
| `kafka.server:type=ReplicaManager,name=IsrShrinksPerSec` | Frequent shrinks suggest slow followers or network issues. |
| `kafka.server:type=BrokerTopicMetrics,name=BytesInPerSec` / `MessagesInPerSec` | Ingress throughput. |
| `kafka.network:type=RequestMetrics,name=TotalTimeMs,request=Produce` | End-to-end broker-side produce latency. |
| `kafka.server:type=KafkaRequestHandlerPool,name=RequestHandlerAvgIdlePercent` | Low values mean saturated request handlers. |
| `records-lag-max` (consumer fetch-manager metrics) | Consumer lag. |

MBean names can differ slightly across versions. Export through the Prometheus JMX exporter or a managed monitoring stack, and alert on trends rather than single samples.

#### Common Problems

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Frequent rebalances | Processing exceeds `max.poll.interval.ms`, unstable members | Reduce `max.poll.records`, use cooperative or KIP-848 protocol, use static membership. |
| Growing lag | Slow consumers, hot partition, insufficient partitions | Scale consumers (up to $P$), fix key skew, optimize processing. |
| `NotEnoughReplicas` errors | ISR below `min.insync.replicas` | Restore failed brokers. This is the intended protection against data loss. |
| `RecordTooLargeException` | Record above `message.max.bytes` (default about 1 MB) | Reduce size, chunk, or store payloads externally and publish references. |
| `OffsetOutOfRange` | Data expired by retention before consumption | Tune retention or `auto.offset.reset`. |
| Duplicate events | At-least-once delivery after retry or restart | Idempotent consumers or sinks, or transactions. |
| Late alerts from windows | Idle partitions stall stream time | Ensure regular traffic or heartbeat events. |
| Disk full | Retention too long, compaction lag, growth | Add capacity, shorten retention, enable tiered storage. |

### Best Practices and Anti-Patterns

**Key Points**

- Set $RF = 3$, `min.insync.replicas=2`, `acks=all`, and `unclean.leader.election.enable=false` for data that must not be lost.
- Key by asset ID, version topics and schemas, and enforce schema compatibility.
- Carry source event time and a quality indicator in each event, and treat edge clocks as untrusted.
- Make consumers and sinks idempotent. Treat exactly-once as scoped to Kafka.
- Plan partitions for the next 2-3 years of growth, since changing $P$ later alters key placement.
- Keep Kafka out of hard real-time control loops.
- Use dedicated topics per data domain and avoid one topic per device.
- Do not use large messages for blobs, such as images or point clouds. Store them in object storage and publish references.
- Do not rely on auto-created topics, default security settings, or untested retention in production.

**Conclusion**

Apache Kafka provides a durable, scalable, replayable event backbone that connects field-level data, edge gateways, analytics, digital twins, and enterprise systems in Industry 4.0 architectures. Successful designs combine sound partitioning and key choices, explicit delivery semantics, schema governance, layered security, and clear boundaries between deterministic control and supervisory streaming. Since Kafka's capabilities (KRaft-only operation, new consumer protocol, share groups) evolve across releases, validate version-specific behavior against current documentation.

**Related Topics**

- MQTT, Sparkplug B, and the Unified Namespace
- OPC UA PubSub and Information Modeling
- Apache Flink and Stateful Stream Processing
- Schema Registry, Avro, and Protobuf Contract Governance
- Time-Series Databases and Industrial Historians
- Digital Twin Architectures and State Synchronization
- Edge Computing and Store-and-Forward Patterns
- IEC 62443 Network Segmentation and Zone/Conduit Design
- MirrorMaker 2 and Multi-Site Replication Topologies
- Predictive Maintenance Pipelines and Streaming Feature Engineering
- Time-Sensitive Networking (TSN) and Deterministic Communication
## Structured Logging and Log Aggregation (ELK, Loki)


### Prerequisites

Configuration keys, defaults, and component availability in the Elastic Stack, Grafana Loki, Grafana Alloy, Fluent Bit, and the OpenTelemetry Collector change between releases. Treat every snippet as a template and verify it against the documentation for the release you deploy.

| Prerequisite | One-line refresher |
| --- | --- |
| Log record and log level | A log record is the data created by one logging call (timestamp, severity, source, message). A log level (DEBUG, INFO, WARNING, ERROR, FATAL) is an ordered severity label used to filter output. |
| JSON and NDJSON | JSON is a text format of key/value pairs. NDJSON (newline-delimited JSON, also called JSON Lines) puts exactly one JSON object on each line, which suits append-only log files. |
| HTTP and TLS | Log agents ship records to backends over HTTP(S) APIs. TLS encrypts the connection and authenticates the peer. |
| Index (search sense) | A data structure that maps lookup keys to data locations so a search avoids scanning everything. |
| Standard streams and files | Processes write to `stdout`/`stderr` or to files. Container runtimes and service managers capture these streams into files or a journal on the host. |
| Clocks | Wall-clock time can jump or drift between machines, so multi-machine systems need clock synchronization (NTP, PTP, chrony). |

**Learning progression.** The topic is taught in this order because each step depends on the previous one:

1. Structured events, because a backend can only index fields that exist.
2. Cardinality, because it decides what is safe to index.
3. Collection pipelines, because data must reach a central place reliably.
4. Two storage models (Elasticsearch indexes content, Loki indexes labels), because their trade-offs follow from how they index.
5. Operations, security, and robot-specific constraints.

---

### Concrete Starting Point: Text Line vs Structured Event

A typical free-text diagnostic line:

```text
[WARN] 09:21:07 gripper: grip force low on finger_1 (2.1 N) robot amr-07 mission m-42
```

Suppose you must answer: *which robots reported grip force below 3 N in the last hour?* With the text line you need a regular expression that extracts `2.1`, and it breaks the moment someone rewrites the wording or changes the unit.

The same event as a structured record:

```json
{"ts":"2026-10-06T09:21:07.482Z","level":"warning","event":"grip_force_low","robot_id":"amr-07","mission_id":"m-42","finger":"finger_1","force_n":2.1}
```

Now the question is a filter on named fields: `level = warning AND force_n < 3`.

- **Structured logging** means emitting each event as a set of named fields with stable names and types, instead of only a free-text sentence.
- **Log aggregation** means collecting logs from many sources into a central store where they can be searched, graphed, and alerted on.

---

### Why They Matter in Robotics

- **Fleet scale:** Dozens or thousands of robots each run many processes. Reading files over SSH one robot at a time does not scale.
- **Headless and remote:** Robots in warehouses, farms, and factory cells often have no operator at the console, so centrally collected logs are the primary window into behavior.
- **Post-mortem analysis:** A collision or dropped part is often not reproducible. The record of what led up to it may be the only evidence.
- **Intermittent connectivity:** Robots lose Wi-Fi or cellular links and later reconnect with hours of backlog, so the pipeline must buffer at the edge.
- **Correlation across components:** One behavior (for example, a pick) spans drivers, perception, planning, and control processes, possibly on several computers. Shared identifiers (`robot_id`, `mission_id`, `trace_id`) let you join their events.
- **Bandwidth and storage limits:** Fleet log volume can exceed what is affordable to ship and keep, so you need level filtering, sampling, retention policies, and an on-demand path for verbose data.
- **Compliance and safety evidence:** Some industrial deployments require auditable records of faults, safety-stop events, and operator actions.

---

### Structured Logging Fundamentals

#### Event, Message Template, and Fields

A good structured log call has a **constant event name** and **variable data in fields**. Constant names let you count, group, and alert on an event type. Interpolated sentences produce a different string for every occurrence.

| Anti-pattern (interpolated) | Better (constant event, variable fields) |
| --- | --- |
| `log.error(f"Grasp failed on {obj} after {n} tries")` | `log.error("grasp_failed", object=obj, retries=n)` |
| `log.warning(f"Temp {t} C on joint {j}")` | `log.warning("joint_overtemp", temp_c=t, joint=j)` |

Keep a human-readable `msg` where useful, because people still read these logs.

#### Recommended Core Schema

| Field | Type | Purpose | Example |
| --- | --- | --- | --- |
| `ts` (`@timestamp` in Elasticsearch) | string, RFC 3339 / ISO 8601, UTC | Event time | `2026-10-06T09:21:07.482Z` |
| `level` | keyword | Severity | `warning` |
| `logger` | keyword | Emitting component | `robot.gripper` |
| `event` | keyword | Stable event name | `grip_force_low` |
| `msg` | text | Human-readable sentence | `Grip force below threshold` |
| `service` / `node` | keyword | Process or ROS node | `gripper_ctrl` |
| `robot_id` | keyword | Fleet identity | `amr-07` |
| `site` | keyword | Deployment location | `warehouse-3` |
| `mission_id` | keyword | Correlation across components | `m-42` |
| `trace_id`, `span_id` | keyword | Distributed trace linkage (W3C Trace Context identifiers) | `4bf92f35...` |
| `error_type`, `error_msg`, `error_stack` | keyword / text | Exception details, with the stack trace as a single JSON string |  |
| `clock_source` | keyword | Which clock produced `ts` | `system`, `ros_sim` |

**Standard vocabularies.** The Elastic Common Schema (ECS) defines dotted field names such as `log.level`, `service.name`, and `error.message`. The OpenTelemetry log data model defines `Timestamp`, `ObservedTimestamp`, `SeverityText`, `SeverityNumber`, `Body`, `Attributes`, `Resource`, `TraceId`, and `SpanId`. OpenTelemetry maps severity into numeric ranges:

| OpenTelemetry `SeverityNumber` range | Severity |
| --- | --- |
| 1 to 4 | TRACE |
| 5 to 8 | DEBUG |
| 9 to 12 | INFO |
| 13 to 16 | WARN |
| 17 to 20 | ERROR |
| 21 to 24 | FATAL |

[Unverified] The ECS and OpenTelemetry semantic conventions have been converging, and the exact field-name alignment is version-dependent. Check the current specifications before standardizing field names fleet-wide.

#### Field Design Rules

**Key Points**

1. **Stable names and types.** Do not log `force_n` as a float in one place and the string `"n/a"` in another. Elasticsearch rejects the second form once the field is mapped as a number.
2. **One event per line.** Keep stack traces inside a JSON string value so that line-based collectors never split an event.
3. **Put units in names.** Use `force_n`, `temp_c`, and `latency_ms`.
4. **Use UTC timestamps with millisecond or finer precision.** Also record the clock source, because simulation time and wall time differ.
5. **Separate event time from ingest time.** Event time is when the robot produced the record. Ingest time is when the backend received it. After an offline period they differ by hours.
6. **Keep bulky data out of logs.** Log an identifier or URI that points to the rosbag, image, or point cloud rather than the payload itself.
7. **Never log secrets or unredacted personal data** (tokens, keys, faces, voices, precise locations of people).
8. **Prefer flat structures.** Deeply nested arrays of objects are awkward to index and query in most backends.

#### Cardinality

**Cardinality** is the number of distinct values a field takes. It matters because indexed structures grow with it.

- `level` has about 5 values (low cardinality).
- `site` might have 10 (low).
- `robot_id` might have 500 (medium).
- `mission_id`, `trace_id`, and `ts` are effectively unbounded (high).

Systems that index *labels* (such as Loki) create one stream per unique combination of label values. The upper bound on stream count is the product of the per-label cardinalities:

$$S_{\max} = \prod_{i=1}^{k} |L_i|$$

**Example:** 4 sites, 6 services, and 5 levels give $4 \times 6 \times 5 = 120$ streams. Adding `robot_id` with 500 values raises the upper bound to $120 \times 500 = 60{,}000$. Adding `mission_id` makes it effectively unbounded.

---

### Emitting Structured Logs

#### Python with structlog

**Example**

```python
import logging
import structlog

log_file = open("/var/log/robot/app.jsonl", "a", buffering=1, encoding="utf-8")

structlog.configure(
    processors=[
        structlog.contextvars.merge_contextvars,                  # context bound once per mission
        structlog.processors.add_log_level,
        structlog.processors.TimeStamper(fmt="iso", utc=True, key="ts"),
        structlog.processors.StackInfoRenderer(),
        structlog.processors.format_exc_info,
        structlog.processors.JSONRenderer(),
    ],
    wrapper_class=structlog.make_filtering_bound_logger(logging.INFO),
    logger_factory=structlog.WriteLoggerFactory(file=log_file),
)

structlog.contextvars.bind_contextvars(
    robot_id="amr-07", site="warehouse-3", mission_id="m-42"
)

log = structlog.get_logger("robot.gripper")
log.warning("grip_force_low", finger="finger_1", force_n=2.1)
```

**Output** (key order may vary by version, and the timestamp is illustrative)

```json
{"robot_id": "amr-07", "site": "warehouse-3", "mission_id": "m-42", "finger": "finger_1", "force_n": 2.1, "event": "grip_force_low", "level": "warning", "ts": "2026-10-06T09:21:07.482311Z"}
```

**Key Points**

- Context bound with `bind_contextvars` is attached to every later event in that execution context. Call `structlog.contextvars.clear_contextvars()` when the mission ends so identifiers do not leak into the next one.
- Collectors (Alloy, Filebeat, Fluent Bit) generally follow a file through rotation, so the application should not need to know about the aggregator.
- The standard-library alternative is a custom `logging.Formatter` or a library such as `python-json-logger`.

#### C++ with spdlog and nlohmann/json

A common mistake is to place user text inside a hand-written JSON pattern. The `%v` placeholder does **not** escape quotes or newlines. Let a JSON library build the escaped payload, and use the pattern only for the envelope.

**Example**

```cpp
#include <memory>
#include <nlohmann/json.hpp>
#include <spdlog/spdlog.h>
#include <spdlog/sinks/rotating_file_sink.h>

int main() {
  auto sink = std::make_shared<spdlog::sinks::rotating_file_sink_mt>(
      "/var/log/robot/ctrl.jsonl", 10 * 1024 * 1024, 5);
  auto logger = std::make_shared<spdlog::logger>("arm_ctrl", sink);

  // %v is a complete JSON object produced (and escaped) by nlohmann::json
  logger->set_pattern(
      R"({"ts":"%Y-%m-%dT%H:%M:%S.%fZ","level":"%l","logger":"%n","fields":%v})",
      spdlog::pattern_time_type::utc);
  spdlog::set_default_logger(logger);

  nlohmann::json fields = {
      {"event", "joint_overtemp"}, {"robot_id", "amr-07"},
      {"joint", 2}, {"temp_c", 71.5}};
  spdlog::warn("{}", fields.dump());
  spdlog::shutdown();
}
```

**Output** (`ctrl.jsonl`)

```json
{"ts":"2026-10-06T09:21:07.482311Z","level":"warning","logger":"arm_ctrl","fields":{"event":"joint_overtemp","joint":2,"robot_id":"amr-07","temp_c":71.5}}
```

This produces a nested `fields` object. Either flatten it in the collector or standardize the whole fleet on the nested shape, so Python and C++ producers share one schema.

#### ROS 2: Bridging `/rosout` to JSON

ROS 2 console output is plain text. Each node also publishes its log messages on the `/rosout` topic using the `rcl_interfaces/msg/Log` message type, which carries a timestamp, a numeric level, the logger name, message text, and source file, function, and line. A small bridge node can convert those messages into JSON lines that a collector tails.

**Example**

```python
import json
import sys

import rclpy
from rclpy.node import Node
from rcl_interfaces.msg import Log

LEVELS = {10: "debug", 20: "info", 30: "warn", 40: "error", 50: "fatal"}


class RosoutJsonBridge(Node):
    def __init__(self):
        super().__init__("rosout_json_bridge")
        # Default QoS (reliable, volatile) is compatible with /rosout publishers
        self.create_subscription(Log, "/rosout", self.on_log, 100)

    def on_log(self, msg: Log):
        if msg.name == "rosout_json_bridge":   # avoid a feedback loop
            return
        record = {
            "ts_ns": msg.stamp.sec * 1_000_000_000 + msg.stamp.nanosec,
            "clock_source": "ros_time",         # may be simulation time
            "level": LEVELS.get(msg.level, str(msg.level)),
            "node": msg.name,
            "msg": msg.msg,
            "file": msg.file,
            "function": msg.function,
            "line": msg.line,
        }
        sys.stdout.write(json.dumps(record) + "\n")
        sys.stdout.flush()


def main():
    rclpy.init()
    rclpy.spin(RosoutJsonBridge())
    rclpy.shutdown()
```

**Key Points**

- The `stamp` in a `/rosout` message comes from the ROS clock. Under simulated time it is not wall-clock time, so keep the `clock_source` field.
- [Unverified] The QoS settings of the `/rosout` publisher can differ across ROS 2 distributions. A subscriber with default reliable/volatile QoS is generally compatible, but verify this on your distribution.
- If you cannot add a bridge, a collector can parse the default console format with a grok or regex stage, as shown later.

---

### Log Aggregation Architecture

#### Pipeline Stages

| Stage | Responsibility | Typical tools |
| --- | --- | --- |
| Produce | Emit structured events | structlog, spdlog + JSON, rosout bridge |
| Collect | Tail files, journald, or stdout; add metadata; buffer locally | Grafana Alloy, Filebeat / Elastic Agent, Fluent Bit, OpenTelemetry Collector |
| Transport and buffer | Decouple producers from backends, retry, absorb bursts | Agent disk queue, Kafka, Logstash persistent queue |
| Transform | Parse, enrich, redact, route | Logstash, Elasticsearch ingest pipelines, Alloy `loki.process`, OTel processors |
| Store and index | Durable storage, retention | Elasticsearch, Loki with object storage |
| Query and visualize | Search and dashboards | Kibana, Grafana |
| Alert | Rules evaluated on log data | Kibana rules, Loki ruler |

#### Reference Architecture for a Robot Fleet

```mermaid
flowchart LR
    subgraph Robot["Robot (edge)"]
        A["Application nodes"] --> B["JSON lines on disk, rotated"]
        B --> C["Agent: Alloy, Filebeat, Fluent Bit, or OTel Collector"]
        C --> D[("Disk-backed buffer")]
    end
    D -- "TLS, batched, retried" --> E["Gateway / load balancer"]
    subgraph Backend["Central backend"]
        E --> F["Optional queue: Kafka"]
        F --> G["Logstash or Alloy pipeline"]
        E --> G
        G --> H1[("Elasticsearch")]
        G --> H2[("Loki + object storage")]
        H1 --> I1["Kibana"]
        H2 --> I2["Grafana"]
        H1 --> J["Alerts and dashboards"]
        H2 --> J
    end
```

#### Collection Topologies

| Topology | How it works | Strength | Weakness |
| --- | --- | --- | --- |
| Agent per host | One collector process per robot or node tails local files | Local buffering survives network loss. App stays decoupled. | One more process to run and update on every robot |
| Sidecar | A collector container beside each application container | Per-app configuration | More containers and resource overhead |
| Direct push from application | Application library sends records over the network | No agent to deploy | Blocks or loses data during network loss unless carefully buffered |
| Aggregator / gateway tier | Agents forward to a central collector that transforms and routes | Central place for parsing, redaction, and routing | Another tier to scale and secure |

For robots, **agent per host with local file logging first** is the usual default. The file is the durable buffer, and the agent tracks its read position so it can resume after a restart.

#### Delivery Semantics

- Most agent-to-backend paths are **at-least-once**: after a crash or retry, records can be delivered twice.
- **Backpressure** occurs when the backend slows or rejects data. A good agent retries with backoff, spills to a disk queue, and never blocks the robot's application.
- Decide per log class what loss is acceptable. Safety and audit events deserve durable queues. Routine DEBUG output can be dropped under pressure.

#### Sizing Formulas

Fleet ingest volume, for $N$ robots each emitting $f$ messages per second of average size $s$ bytes:

$$V_{\text{fleet}} = N \cdot f \cdot s$$

**Example:** 200 robots at 40 messages per second and 300 bytes each give $200 \times 40 \times 300 = 2{,}400{,}000$ B/s, which is $2.4 \times 10^6 \times 86{,}400 \approx 207$ GB per day of raw log data (decimal units) before compression.

Edge buffer size for an offline period $t_{\text{offline}}$ at per-robot rate $V_{\text{robot}}$:

$$B = V_{\text{robot}} \cdot t_{\text{offline}}$$

**Example:** 20 KB/s for 4 hours (14,400 s) needs about $20 \times 14{,}400 = 288{,}000$ KB, roughly 288 MB.

Backend storage, with measured amplification factor $a$ (stored size divided by raw size), $R$ replicas, daily volume $V_{\text{day}}$, and retention $t_{\text{ret}}$ in days:

$$D = V_{\text{day}} \cdot t_{\text{ret}} \cdot a \cdot (1 + R)$$

**Example (illustrative assumptions, not benchmarks):** 50 GB/day, 30 days, $a = 0.8$, $R = 1$ gives $50 \times 30 \times 0.8 \times 2 = 2{,}400$ GB. Measure $a$ on your own data, because it depends on the backend, mappings, compression, and field mix.

---

### Elastic Stack (ELK)

#### Components

| Component | Role |
| --- | --- |
| **Elasticsearch** | Distributed search and analytics engine built on Apache Lucene, accessed through a REST API |
| **Logstash** | Server-side pipeline with input, filter, and output stages |
| **Kibana** | Web UI for search (Discover), dashboards, and alerting rules |
| **Beats** (for example Filebeat) | Lightweight shippers that tail files and forward them |
| **Elastic Agent** and **Fleet** | A unified agent with centrally managed policies, an alternative to standalone Beats |

"ELK" strictly names Elasticsearch, Logstash, and Kibana. "Elastic Stack" includes the shippers. [Unverified] License terms for Elasticsearch and Kibana have changed over time, and OpenSearch is a separate fork with a broadly similar API. Check the current license and your organization's policy before choosing.

#### How Elasticsearch Stores Logs

Start with the concrete idea. Given two log messages:

- Document 1: `grip force low`
- Document 2: `grip failed`

An **inverted index** stores, for each term, the list of documents containing it:

| Term | Documents |
| --- | --- |
| `grip` | 1, 2 |
| `force` | 1 |
| `low` | 1 |
| `failed` | 2 |

A search for `grip AND failed` intersects two short lists instead of scanning every message. This is why Elasticsearch searches arbitrary fields quickly, and also why it costs more storage and CPU to ingest: every indexed field builds such structures.

**Vocabulary**

- **Document:** one JSON record (one log event).
- **Index:** a collection of documents with a shared mapping.
- **Shard:** a slice of an index. A *primary* shard holds data. A *replica* is a copy for redundancy and read capacity.
- **Mapping:** the schema that assigns each field a type. A `keyword` field is matched exactly (levels, IDs). A `text` field is analyzed into terms for full-text search (messages).
- **Data stream:** an append-only abstraction over time-based backing indices, requiring an `@timestamp` field, well suited to logs.
- **Index Lifecycle Management (ILM):** policies that roll indices over and move or delete them by age or size.

#### Mapping Pitfalls

**Key Points**

- **Mapping conflict:** once `force_n` is mapped as a number, a document with `"force_n": "n/a"` fails to index (it is rejected unless malformed-value handling is configured).
- **Mapping explosion:** dynamic mapping creates a new field for every new key. Logging maps with arbitrary keys (for example a key per sensor name) can create thousands of fields. The default per-index field limit is 1000 and can be changed. Prefer explicit mappings, or a `flattened` type for free-form key/value maps.
- **Strings under dynamic mapping** typically become `text` with a `keyword` sub-field. Declare explicit `keyword` types for identifiers to avoid wasted analysis.

#### Index Template and Lifecycle Policy

**Example** (Kibana Dev Tools syntax)

```http
PUT _ilm/policy/robot-logs-policy
{
  "policy": {
    "phases": {
      "hot": {
        "actions": {
          "rollover": { "max_primary_shard_size": "30gb", "max_age": "7d" }
        }
      },
      "delete": {
        "min_age": "60d",
        "actions": { "delete": {} }
      }
    }
  }
}

PUT _index_template/robot-logs
{
  "index_patterns": ["logs-robot-*"],
  "data_stream": {},
  "priority": 200,
  "template": {
    "settings": {
      "index.lifecycle.name": "robot-logs-policy",
      "number_of_shards": 1
    },
    "mappings": {
      "properties": {
        "@timestamp":  { "type": "date" },
        "level":       { "type": "keyword" },
        "logger":      { "type": "keyword" },
        "event":       { "type": "keyword" },
        "msg":         { "type": "text" },
        "robot_id":    { "type": "keyword" },
        "site":        { "type": "keyword" },
        "mission_id":  { "type": "keyword" },
        "force_n":     { "type": "float" },
        "ingested_at": { "type": "date" }
      }
    }
  }
}
```

**Key Points**

- [Unverified] Elasticsearch versions ship built-in templates for names matching `logs-*-*`. Give a custom template a higher `priority` so yours wins, and confirm the built-in priority for your version.
- Shard sizing guidance generally targets tens of gigabytes per shard (commonly cited as roughly 10 to 50 GB). Too many small shards waste memory. Guidance may change across versions.
- Recent Elasticsearch releases include a logs-optimized index mode (`logsdb`) aimed at reducing storage. [Unverified] Its availability and defaults are version-dependent.

#### Shipping from the Robot: Filebeat to Logstash

**Example** (`filebeat.yml` on the robot)

```yaml
filebeat.inputs:
  - type: filestream
    id: robot-app-logs
    paths:
      - /var/log/robot/*.jsonl
    parsers:
      - ndjson:
          target: ""            # place decoded keys at the event root
          overwrite_keys: true
          add_error_key: true

processors:
  - add_fields:
      target: ""
      fields:
        robot_id: amr-07
        site: warehouse-3

# Disk-backed queue so records survive outages (option availability is version-dependent)
queue.disk:
  max_size: 1GB

output.logstash:
  hosts: ["logstash.example.com:5044"]
```

#### Transforming in Logstash

**Example** (`pipeline/robot.conf`)

```text
input {
  beats { port => 5044 }
}

filter {
  # Remember when Logstash received the event, before we overwrite @timestamp
  mutate { copy => { "@timestamp" => "ingested_at" } }

  # Use the robot's event time as @timestamp
  date {
    match  => ["ts", "ISO8601"]
    target => "@timestamp"
  }
  mutate { remove_field => ["ts"] }

  # Legacy ROS 2 console lines that were not JSON
  if [message] =~ /^\[(DEBUG|INFO|WARN|ERROR|FATAL)\]/ {
    grok {
      match => { "message" => "^\[%{LOGLEVEL:level}\] \[%{INT:ros_sec}\.%{INT:ros_ns}\] \[%{NOTSPACE:node}\]: %{GREEDYDATA:msg}" }
    }
  }
}

output {
  elasticsearch {
    hosts                 => ["${ES_URL:http://elasticsearch:9200}"]
    # api_key             => "${ES_API_KEY}"     # enable when security is on
    data_stream           => "true"
    data_stream_type      => "logs"
    data_stream_dataset   => "robot"
    data_stream_namespace => "default"
  }
}
```

To make Logstash buffer to disk, set `queue.type: persisted` in `logstash.yml`.

#### Parsing Without Logstash: Ingest Pipelines

An Elasticsearch **ingest pipeline** runs processors inside the cluster before indexing.

**Example**

```http
PUT _ingest/pipeline/ros2-console
{
  "processors": [
    { "grok": {
        "field": "message",
        "patterns": ["^\\[%{LOGLEVEL:level}\\] \\[%{INT:ros_sec}\\.%{INT:ros_ns}\\] \\[%{NOTSPACE:node}\\]: %{GREEDYDATA:msg}"]
    } },
    { "lowercase": { "field": "level" } },
    { "set": { "field": "ingested_at", "value": "{{{_ingest.timestamp}}}" } },
    { "remove": { "field": "message" } }
  ]
}

POST _ingest/pipeline/ros2-console/_simulate
{
  "docs": [ { "_source": {
    "message": "[WARN] [1791278467.482123456] [lidar_driver]: No scan data for 120 ms"
  } } ]
}
```

**Output** (abbreviated, metadata omitted, timestamps illustrative)

```json
{
  "level": "warn",
  "ros_sec": "1791278467",
  "ros_ns": "482123456",
  "node": "lidar_driver",
  "msg": "No scan data for 120 ms",
  "ingested_at": "2026-10-06T09:21:08.100Z"
}
```

#### Querying

KQL in Kibana Discover:

```text
level : "warning" and robot_id : "amr-07" and force_n < 3
```

Query DSL with aggregation:

```http
GET logs-robot-*/_search
{
  "size": 0,
  "query": { "bool": { "filter": [
    { "term":  { "level": "warning" } },
    { "term":  { "robot_id": "amr-07" } },
    { "range": { "force_n": { "lt": 3 } } },
    { "range": { "@timestamp": { "gte": "now-1h" } } }
  ] } },
  "aggs": { "per_5m": { "date_histogram": { "field": "@timestamp", "fixed_interval": "5m" } } }
}
```

Elasticsearch also offers ES|QL, a piped query language. Its function set changed across early releases, so check the documentation for your version.

#### Development Environment

**Example** (`docker-compose.yml`, development only because security is disabled)

```yaml
services:
  elasticsearch:
    image: docker.elastic.co/elasticsearch/elasticsearch:${STACK_VERSION}
    environment:
      - discovery.type=single-node
      - xpack.security.enabled=false      # development only
      - ES_JAVA_OPTS=-Xms1g -Xmx1g
    ports: ["9200:9200"]
    volumes: ["esdata:/usr/share/elasticsearch/data"]
  kibana:
    image: docker.elastic.co/kibana/kibana:${STACK_VERSION}
    environment:
      - ELASTICSEARCH_HOSTS=http://elasticsearch:9200
    ports: ["5601:5601"]
    depends_on: [elasticsearch]
  logstash:
    image: docker.elastic.co/logstash/logstash:${STACK_VERSION}
    volumes: ["./pipeline:/usr/share/logstash/pipeline:ro"]
    ports: ["5044:5044"]
    depends_on: [elasticsearch]
volumes:
  esdata:
```

Set `STACK_VERSION` to one explicit version for all three images, because the components are meant to run at matching versions.

---

### Grafana Loki

#### Core Idea: Index Labels, Compress Content

Loki is a log aggregation system whose design resembles Prometheus: it indexes only a small set of **labels** per log stream and stores the log content itself in compressed **chunks**, typically in object storage. A query first uses labels to select streams, then reads and filters the matching chunks.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" role="img">
<title>Indexing Models: Elasticsearch vs Loki (svg_diagram)</title>
<rect x="0" y="0" width="760" height="350" fill="#ffffff" />
<text x="20" y="26" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Indexing Models: Elasticsearch vs Loki (svg_diagram)</text>
<rect x="20" y="45" width="345" height="270" fill="#f3f6fb" stroke="#333333" />
<text x="35" y="70" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Elasticsearch: index content</text>
<rect x="40" y="85" width="305" height="40" fill="#d6e4f5" stroke="#333333" />
<text x="55" y="110" font-family="sans-serif" font-size="13" fill="#111111">JSON log document</text>
<line x1="192" y1="125" x2="192" y2="145" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="40" y="145" width="305" height="40" fill="#d6e4f5" stroke="#333333" />
<text x="55" y="170" font-family="sans-serif" font-size="13" fill="#111111">Analyze and tokenize text fields</text>
<line x1="192" y1="185" x2="192" y2="205" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="40" y="205" width="305" height="40" fill="#d6e4f5" stroke="#333333" />
<text x="55" y="230" font-family="sans-serif" font-size="13" fill="#111111">Inverted index: term to document IDs</text>
<line x1="192" y1="245" x2="192" y2="265" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="40" y="265" width="305" height="40" fill="#d6e4f5" stroke="#333333" />
<text x="55" y="290" font-family="sans-serif" font-size="13" fill="#111111">Shards (Lucene segments) on node disks</text>
<rect x="395" y="45" width="345" height="270" fill="#f4faf1" stroke="#333333" />
<text x="410" y="70" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Loki: index labels, compress content</text>
<rect x="415" y="85" width="305" height="40" fill="#d9eed0" stroke="#333333" />
<text x="430" y="110" font-family="sans-serif" font-size="13" fill="#111111">Log line + labels + structured metadata</text>
<line x1="487" y1="125" x2="487" y2="145" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="647" y1="125" x2="647" y2="145" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="415" y="145" width="145" height="40" fill="#d9eed0" stroke="#333333" />
<text x="422" y="162" font-family="sans-serif" font-size="12" fill="#111111">Small index:</text>
<text x="422" y="177" font-family="sans-serif" font-size="12" fill="#111111">labels to chunks</text>
<rect x="575" y="145" width="145" height="40" fill="#d9eed0" stroke="#333333" />
<text x="582" y="162" font-family="sans-serif" font-size="12" fill="#111111">Chunks:</text>
<text x="582" y="177" font-family="sans-serif" font-size="12" fill="#111111">compressed lines</text>
<line x1="487" y1="185" x2="487" y2="205" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="647" y1="185" x2="647" y2="205" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="415" y="205" width="305" height="40" fill="#d9eed0" stroke="#333333" />
<text x="430" y="230" font-family="sans-serif" font-size="13" fill="#111111">Object storage (S3, GCS, filesystem)</text>
<line x1="567" y1="245" x2="567" y2="265" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="415" y="265" width="305" height="40" fill="#d9eed0" stroke="#333333" />
<text x="430" y="290" font-family="sans-serif" font-size="13" fill="#111111">Query: match labels, then scan chunks</text>

<text x="20" y="338" font-family="sans-serif" font-size="12" fill="`#111111`">Query paths differ: term lookup (left) versus label match followed by chunk scan (right).</text>

</svg>

#### Data Model

| Concept | Meaning | Indexed? |
| --- | --- | --- |
| **Stream** | The sequence of entries sharing one unique label set | The label set is indexed |
| **Label** | Low-cardinality key/value that identifies a stream (`site`, `service`, `level`) | Yes |
| **Entry** | A timestamp (nanosecond precision) plus a log line | Content is not indexed |
| **Structured metadata** | Key/value pairs attached to an entry, not part of the stream identity | Not indexed as labels |
| **Log line** | The text (often a JSON string) | Not indexed; filtered at query time |

Structured metadata attaches information such as container IDs or user IDs to log entries without indexing it and without placing it inside the log line. Loki 3.0 defaults to the v13 schema, and the newest features are built against the TSDB index and v13; the main addition is structured metadata, which the native OpenTelemetry (OTLP) endpoint relies on and which is enabled by default. Structured metadata requires the active schema to use both the `tsdb` index type and the v13 storage schema. It can be switched off with `allow_structured_metadata: false` in `limits_config`, but it is required to ingest OTLP data. [structured metadata +3](https://grafana.com/docs/loki/next/get-started/labels/structured-metadata)

#### Deciding Where a Field Belongs

```mermaid
flowchart TD
    A["New field"] --> B{"Bounded, small set of distinct values?"}
    B -- "Yes" --> C{"Used to narrow most queries?"}
    C -- "Yes" --> D["Stream label"]
    C -- "No" --> E["Structured metadata or log line"]
    B -- "No" --> F{"Filter or group by it often?"}
    F -- "Yes" --> G["Structured metadata"]
    F -- "No" --> H["Leave in log line, parse at query time"]
```

**Key Points**

- Good label candidates for a fleet: `service`, `site`, `level`, `robot_type`.
- Poor label candidates: `mission_id`, `trace_id`, `request_id`, PIDs, and timestamps. They are unbounded and create a new stream per value.
- `robot_id` is a judgment call. With a few hundred robots it can be a label, but it multiplies stream count with every other label. Structured metadata is a lower-risk home for it.
- Loki 3.0 lowered the default maximum number of labels per series from 30 to 15. This is another reason to keep the label set small. [dso](https://docs-bigbang.dso.mil/3.0.0/packages/loki/docs/v3.0.0-upgrade)
- Structured metadata has configurable per-line limits on size and entry count, and its size counts toward ingestion rate limiting. [grafana](https://grafana.com/docs/loki/next/get-started/labels/structured-metadata)

#### Components and Paths

- **Distributor:** receives writes, validates them, and routes each stream to ingesters.
- **Ingester:** builds chunks in memory, uses a write-ahead log for durability, and flushes chunks to storage.
- **Query frontend and querier:** split and execute queries across stored chunks and recent in-memory data.
- **Compactor:** compacts the index and applies retention.
- **Ruler:** evaluates alerting and recording rules written in LogQL.

```mermaid
flowchart LR
    subgraph Write["Write path"]
        W1["Agent: Alloy or OTel Collector"] --> W2["Distributor"]
        W2 --> W3["Ingester: builds chunks in memory"]
        W3 --> W4[("Object storage: chunks and index")]
    end
    subgraph Read["Read path"]
        R1["Grafana or logcli"] --> R2["Query frontend"]
        R2 --> R3["Querier"]
        R3 --> W3
        R3 --> W4
    end
```

Loki can run as a single process (monolithic, convenient for development and small deployments) or as separate scalable services. [Unverified] Which scalable deployment modes are recommended has changed across releases, so check the deployment documentation for your version.

#### Agents and Ecosystem Status

- Promtail reached end of life on March 2, 2026: commercial support has ended, no further updates will come, and new feature work happens in Grafana Alloy. The `lambda-promtail` client is not part of this deprecation. [grafana](https://grafana.com/docs/loki/latest/send-data/promtail.md)
- Grafana documents a migration tool that converts a Promtail configuration into an Alloy configuration with one command. The usual workflow is to convert, then run Alloy next to Promtail temporarily to compare delivery before switching. [grafana](https://grafana.com/docs/loki/latest/send-data/promtail.md)
- The official Loki Helm chart was announced to move to a community-maintained repository on March 16, 2026, with the chart in the main Loki repository kept only for Grafana Enterprise Logs users. Verify the current chart location before automating deployments. [elest](https://blog.elest.io/promtail-is-dead-how-to-migrate-your-log-pipeline-to-grafana-alloy-before-it-breaks/)
- Loki's Logstash output plugin supports structured metadata starting with plugin version 1.2.0, and Alloy can extract fields and attach them as structured metadata. [grafana](https://grafana.com/docs/loki/next/get-started/labels/structured-metadata)

#### Collecting with Grafana Alloy

**Example** (`config.alloy` on the robot)

```alloy
local.file_match "robot" {
  path_targets = [{
    __path__ = "/var/log/robot/*.jsonl",
    service  = "robot-app",
    site     = "warehouse-3",
  }]
}

loki.source.file "robot" {
  targets    = local.file_match.robot.targets
  forward_to = [loki.process.robot.receiver]
}

loki.process "robot" {
  // Parse the JSON line and pull out selected fields into a temporary map
  stage.json {
    expressions = {
      level      = "level",
      robot_id   = "robot_id",
      mission_id = "mission_id",
      ts         = "ts",
    }
  }

  // Use the robot's event time, not the time the agent read the line
  stage.timestamp {
    source = "ts"
    format = "RFC3339Nano"
  }

  // Low-cardinality field becomes a stream label
  stage.labels {
    values = { level = "" }
  }

  // Higher-cardinality fields become structured metadata
  stage.structured_metadata {
    values = { robot_id = "", mission_id = "" }
  }

  forward_to = [loki.write.default.receiver]
}

loki.write "default" {
  endpoint {
    url = "https://loki.example.com/loki/api/v1/push"
    // basic_auth { username = "..." password = "..." }   // or tenant_id for multi-tenancy
  }
}
```

**Key Points**

- The log line itself is kept intact, so `robot_id` appears both in the line and in structured metadata.
- Alloy remembers its read position per file, so it can resume after a restart. [Unverified] Where it stores that position and how it behaves after file rotation can differ across versions.

#### Collecting with the OpenTelemetry Collector (OTLP)

Loki's native OTLP HTTP ingestion route is `/otlp/v1/logs`, available from Loki 3.0, and it is the recommended way to send OpenTelemetry logs. The older dedicated `loki` exporter is deprecated in favor of sending OTLP through the `otlphttp` exporter. By default, Loki maps a selected set of OTLP attributes to labels and stores everything else as structured metadata. The default selection is configurable, so check the Loki documentation for your version. Attribute names are converted into valid label names (for example, dots replaced by underscores). [# How to Troubleshoot Loki Rejecting OpenTelemetry Logs Because +2](https://oneuptime.com/blog/post/2026-02-06-troubleshoot-loki-rejecting-otel-logs-structured-metadata/markdown)

**Example** (Collector configuration; option names vary by Collector version)

```yaml
receivers:
  filelog:
    include: [/var/log/robot/*.jsonl]
    operators:
      - type: json_parser
        timestamp:
          parse_from: attributes.ts
          layout: '%Y-%m-%dT%H:%M:%S.%LZ'
        severity:
          parse_from: attributes.level

processors:
  resource:
    attributes:
      - { key: service.name, value: robot-app,   action: upsert }
      - { key: robot.id,     value: amr-07,      action: upsert }
      - { key: site,         value: warehouse-3, action: upsert }
  batch: {}

exporters:
  otlphttp/loki:
    endpoint: http://loki.example.com:3100/otlp

service:
  pipelines:
    logs:
      receivers: [filelog]
      processors: [resource, batch]
      exporters: [otlphttp/loki]
```

#### Collecting with Fluent Bit (Constrained Devices)

Fluent Bit is a lightweight collector often used on resource-limited edge hardware. [Unverified] Option names (especially for the Loki output and for structured metadata) differ across versions, so verify against the documentation for your release. Measure CPU and memory on the target robot computer.

**Example** (classic configuration format)

```text
[SERVICE]
    Flush          5
    Log_Level      info
    Parsers_File   parsers.conf
    storage.path   /var/lib/fluent-bit/storage

[INPUT]
    Name           tail
    Path           /var/log/robot/*.jsonl
    Parser         json
    Tag            robot.app
    DB             /var/lib/fluent-bit/tail.db
    storage.type   filesystem

[OUTPUT]
    Name           loki
    Match          robot.*
    Host           loki.example.com
    Port           3100
    Labels         service=robot-app, site=warehouse-3
    Label_Keys     $level
    tls            On
```

`storage.type filesystem` makes the input buffer chunks on disk, which is what lets records survive an outage.

#### Loki Server Configuration (Single Process, Development)

**Example** (`loki-config.yaml`; keys vary by version)

```yaml
auth_enabled: false

server:
  http_listen_port: 3100

common:
  instance_addr: 127.0.0.1
  path_prefix: /loki
  replication_factor: 1
  ring:
    kvstore:
      store: inmemory
  storage:
    filesystem:
      chunks_directory: /loki/chunks
      rules_directory: /loki/rules

schema_config:
  configs:
    - from: "2024-04-01"
      store: tsdb
      object_store: filesystem
      schema: v13
      index:
        prefix: index_
        period: 24h

limits_config:
  allow_structured_metadata: true
  retention_period: 30d
  reject_old_samples: true
  reject_old_samples_max_age: 168h

compactor:
  working_directory: /loki/compactor
  retention_enabled: true
  delete_request_store: filesystem
```

**Key Points**

- To move an existing installation to the v13 schema, add a new schema entry with a `from` date in the future so that the same day's logs are never referenced by two schemas. [dso](https://docs-bigbang.dso.mil/3.0.0/packages/loki/docs/v3.0.0-upgrade)
- Retention is applied by the compactor, so `retention_enabled` must be set there.
- **Old-sample rejection matters for robots.** Loki can reject entries whose timestamps are older than a configured age, and the defaults are version-dependent. A robot that returns after a long offline period can have its oldest backlog refused. Plan for this by shipping backlog within the window, raising the limit for the relevant tenant, or using a separate bulk path.
- **Out-of-order entries:** [Unverified] Recent Loki versions accept some out-of-order writes within a window, but the exact behavior and defaults are version-dependent. Test with a replayed backlog.

#### Development Environment

**Example** (`docker-compose.yml`)

```yaml
services:
  loki:
    image: grafana/loki:${LOKI_VERSION}
    command: ["-config.file=/etc/loki/config.yaml"]
    volumes: ["./loki-config.yaml:/etc/loki/config.yaml:ro", "lokidata:/loki"]
    ports: ["3100:3100"]
  alloy:
    image: grafana/alloy:${ALLOY_VERSION}
    command: ["run", "--server.http.listen-addr=0.0.0.0:12345", "/etc/alloy/config.alloy"]
    volumes:
      - ./config.alloy:/etc/alloy/config.alloy:ro
      - /var/log/robot:/var/log/robot:ro
    depends_on: [loki]
  grafana:
    image: grafana/grafana:${GRAFANA_VERSION}
    volumes: ["./datasource.yaml:/etc/grafana/provisioning/datasources/datasource.yaml:ro"]
    ports: ["3000:3000"]
    depends_on: [loki]
volumes:
  lokidata:
```

In this setup, set the `loki.write` URL in `config.alloy` to `http://loki:3100/loki/api/v1/push`.

`datasource.yaml`:

```yaml
apiVersion: 1
datasources:
  - name: Loki
    type: loki
    access: proxy
    url: http://loki:3100
```

#### LogQL

**LogQL** is Loki's query language. A query has a **stream selector** (label matchers inside braces) followed by an optional left-to-right **pipeline** of stages.

- **Stream selector operators:** `=`, `!=`, `=~`, `!~`. A selector must contain at least one matcher that cannot match an empty value, so `{site="warehouse-3"}` is valid and `{site=~".*"}` alone is not.
- **Line filters:** `|=` (contains), `!=` (does not contain), `|~` (regex match), `!~` (regex non-match).
- **Parsers:** `| json`, `| logfmt`, `| pattern`, `| regexp` extract fields from the line at query time.
- **Label filters:** conditions on labels, structured metadata, or extracted fields, such as `| force_n < 3`.
- **Metric queries:** wrap a log query in functions such as `rate`, `count_over_time`, `bytes_over_time`, or an `unwrap` range function for numeric fields, then aggregate with `sum by (...)`, `topk`, and so on.

**Best practice:** put cheap line filters before parsers, so fewer lines are parsed.

**Example queries**

```logql
# 1. All warnings from one robot at a site (robot_id is structured metadata)
{service="robot-app", site="warehouse-3", level="warning"} | robot_id="amr-07"

# 2. Full-text search for a substring
{service="robot-app", site="warehouse-3"} |= "timeout"

# 3. Parse one numeric field at query time and filter on it
{service="robot-app", site="warehouse-3", level="warning"}
| robot_id="amr-07"
| json force_n="force_n"
| force_n < 3

# 4. Warning count per site over 5-minute windows
sum by (site) (count_over_time({service="robot-app", level="warning"}[5m]))

# 5. Average of a numeric field
avg_over_time(
  {service="robot-app", site="warehouse-3"} | json force_n="force_n" | unwrap force_n [5m]
)

# 6. Follow one mission across all services at a site
{site="warehouse-3"} | mission_id="m-42"
```

[Inference] When a field extracted by `| json` has the same name as an existing label or structured-metadata key, Loki typically keeps the original and renames the extracted one with an `_extracted` suffix. Extract only the keys you need (as in query 3) to avoid collisions.

#### Alerting on Logs

The Loki ruler evaluates rules written in a Prometheus-compatible format using LogQL expressions and sends alerts to an Alertmanager.

**Example**

```yaml
groups:
  - name: robot-logs
    rules:
      - alert: ErrorBurst
        expr: sum by (site) (count_over_time({service="robot-app", level="error"}[5m])) > 20
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "More than 20 errors in 5 minutes at {{ $labels.site }}"
```

---

### Side-by-Side: ELK and Loki

#### Worked Example: Where Does Each Field Go?

One event:

```json
{"ts":"2026-10-06T09:21:07.482311Z","level":"warning","logger":"robot.gripper","event":"grip_force_low","msg":"Grip force below threshold","robot_id":"amr-07","mission_id":"m-42","site":"warehouse-3","finger":"finger_1","force_n":2.1}
```

| Field | Elasticsearch | Loki |
| --- | --- | --- |
| `ts` | Becomes `@timestamp` (date) | Becomes the entry timestamp |
| `level` | `keyword` field, indexed | Stream label |
| `site` | `keyword` field, indexed | Stream label (set by the agent) |
| `robot_id`, `mission_id` | `keyword` fields, indexed | Structured metadata |
| `logger`, `event`, `finger`, `force_n` | Individually mapped and indexed fields | Remain inside the log line, parsed at query time |
| `msg` | `text` field, full-text searchable | Inside the log line, searched with line filters |

The same data is therefore indexed field by field in Elasticsearch, but in Loki only the labels are indexed, and everything else is filtered while scanning chunks.

#### Comparison

| Dimension | Elastic Stack | Loki |
| --- | --- | --- |
| Indexing model | Indexes field contents (inverted index) | Indexes labels only; content in compressed chunks |
| Ad hoc search on any field | Strong, fast across all indexed fields | Needs a label selector first; other filtering scans chunks |
| Aggregations and analytics | Rich (aggregations, ES | QL) |
| Storage footprint | Larger, because index structures are built per field | Typically smaller per GB of logs, because content is not indexed |
| Operational model | Cluster of nodes with shards, mappings, and lifecycle policies | Stateless services plus object storage; label design is the main tuning surface |
| Failure on schema mistakes | Mapping conflicts reject documents | Label explosion degrades performance and hits limits |
| Query language | KQL, Query DSL, ES | QL |
| Dashboards and alerts | Kibana | Grafana, Loki ruler |
| Natural fit | Search-heavy investigation, analytics over many fields, security-style use | Cost-efficient operational logs, correlation with Prometheus metrics in Grafana |

[Inference] The storage and cost differences in this table follow from the indexing architecture and are not benchmark results. Measure both backends with your own log shapes, volumes, and query patterns before deciding.

**Key Points**

- **Choose by query pattern.** If engineers mostly start from known context (site, service, robot) and then read around an incident, label-based indexing fits. If they need to search arbitrary field values across all data quickly, content indexing fits.
- A hybrid is common: operational logs in one backend and audit or security events in another, with consistent field names across both.
- Whichever backend you pick, the structured schema, cardinality discipline, and edge buffering described here apply equally.

---

### Designing for Robot Fleets: Edge to Cloud

1. **Log locally first.** Write rotated JSON files on the robot. The file is the buffer, and the collector tails it.
2. **Buffer to disk at the agent.** Use the agent's disk queue and size it with $B = V_{\text{robot}} \cdot t_{\text{offline}}$.
3. **Prioritize by level.** Send WARNING and above immediately, INFO in batches, and DEBUG only on demand. Tier agent output with separate pipelines.
4. **Ship a flight recorder on incident.** Keep verbose records in a local ring buffer, and on an error trigger upload that window as a file to object storage, linked by `mission_id`.
5. **Handle reconnection.** After long outages, backlog timestamps are old. Check the backend's old-sample and out-of-order rules, and test with a replayed backlog.
6. **Synchronize clocks.** Run NTP or PTP, log UTC, and keep `clock_source` so simulation time can be told apart from wall time.
7. **Add correlation identifiers** (`mission_id`, `trace_id`) at the source, and use them to link logs to traces and recordings. Grafana can turn a field in a log line into a link to a trace using a data-source feature called derived fields.
8. **Identify the robot in the data,** not only in the transport. Include `robot_id` and `site`, and have the agent add them if the application does not.
9. **Mind bandwidth.** Compress batches, drop or sample noisy events at the edge, and cap per-line size.
10. **Monitor the pipeline itself:** agent lag, queue depth, dropped-record counters, and a periodic heartbeat event per robot so that silence is detectable.

---

### Security, Privacy, and Compliance

- **Transport security:** Use TLS between agents and backends, and mutual TLS or per-device credentials so that only enrolled robots can write.
- **Access control:** Elastic provides role-based access control and API keys, and some finer-grained controls such as document- and field-level security depend on license tier and version. Loki itself does not authenticate callers. When `auth_enabled` is true it expects a tenant identifier in the `X-Scope-OrgID` header, which a reverse proxy or gateway should set after authenticating the client.
- **Redaction at the source or agent:** Remove secrets and personal data before they leave the robot, using the application's formatter, Logstash `mutate` with `gsub`, Alloy replace stages, or an ingest-time redaction processor (availability and licensing vary by Elasticsearch version).
- **Log injection:** Untrusted text containing newlines can forge fake lines in plain-text logs. JSON encoding escapes control characters, which is a benefit of structured output.
- **Retention and erasure:** Define retention per data class. Loki deletion and Elasticsearch delete-by-query exist but need explicit configuration and planning.
- **Audit evidence:** [Inference] If records must be tamper-evident, a general-purpose search store alone is usually not enough. Consider write-once storage and integrity checks in addition.
- **Multi-tenancy:** Separate customers or sites into tenants (Loki) or separate indices and roles (Elasticsearch) rather than relying on query-time filters.

---

### Operations and Failure Modes

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Elasticsearch rejects documents | Mapping conflict (type changed) | Enforce types in the application, use explicit templates, review ingest errors |
| Cluster memory pressure, thousands of fields | Mapping explosion from dynamic keys | Strict or `flattened` mappings, redesign free-form keys |
| Loki slow queries or limit errors | Too many streams from high-cardinality labels | Move fields to structured metadata, reduce label set |
| HTTP 429 responses from Loki | Ingestion or per-stream rate limits exceeded | Tune per-tenant limits, batch more, reduce volume at the edge. Agents should retry with backoff |
| Old backlog refused after reconnect | Old-sample age limit | Ship within the window, raise the limit deliberately, or use a bulk path |
| Duplicate records | At-least-once delivery after retries or restarts | Accept and design queries for it, or deduplicate at ingest. [Unverified] Loki may drop exact duplicate entries (same stream, timestamp, and line) at ingest, so confirm for your version |
| Gaps in logs from one robot | Agent down, clock skew, or buffer overflow | Heartbeat events, agent metrics, bounded-queue drop counters |
| Wrong ordering in the UI | Using ingest time instead of event time | Parse `ts` into the timestamp field at the collector |
| Disk full on the robot | No rotation or oversized buffer | Rotation limits plus a capped disk queue |
| Disk full on the backend | Retention not applied | Enforce ILM (Elasticsearch) or compactor retention (Loki), and alert on storage |

**Key Points**

- Version-pin each component and test upgrades with a replayed log sample, because configuration keys and defaults change.
- Back up Elasticsearch with snapshots to object storage. Loki's durability comes from its object storage and replication settings.
- Treat label and mapping design as an interface contract. Changing them later reindexes or splits history.

---

### Anti-Patterns

| Anti-pattern | Why it hurts | Better approach |
| --- | --- | --- |
| Interpolating values into the message | Every event is a unique string, so grouping and alerting fail | Constant `event` plus fields |
| Unbounded values as Loki labels (`mission_id`, `trace_id`) | Stream explosion | Structured metadata or log line |
| Inconsistent field names or types across components | Mapping conflicts and broken cross-component queries | Shared schema and review |
| Multi-line plain-text stack traces | Split into separate events | One JSON object per line |
| Hand-built JSON strings in C++ or Python | Unescaped quotes or newlines corrupt records | Use a JSON library |
| Using ingest time as the event time | Backlog appears at the wrong moment | Parse event time at the collector |
| Logging bulky sensor payloads | Cost and bandwidth blowup | Log identifiers and URIs, store payloads separately |
| Pipeline with no local buffer | Data lost during connectivity gaps | Disk queue on the agent |
| Everything at INFO | Cannot reduce volume by level | Apply a level policy and tier the pipeline |
| Secrets and personal data in logs | Security and privacy exposure | Redact at the source or agent |
| Promtail in new deployments | End of life | Alloy or another supported collector |

---

### Checkpoints

Answer each question before moving on.

1. **A fleet has 200 robots, each emitting 40 messages per second at 300 bytes. What is the raw daily volume?**

   $200 \times 40 \times 300 = 2.4$ MB/s, and $2.4 \times 10^6 \times 86{,}400 \approx 207$ GB per day.
2. **You have 4 sites, 6 services, and 5 levels as Loki labels. What is the maximum stream count, and what happens if `robot_id` (500 values) also becomes a label?**

   $4 \times 6 \times 5 = 120$ streams. With `robot_id`, the upper bound becomes $120 \times 500 = 60{,}000$ streams, which is why high-cardinality identifiers belong in structured metadata.
3. **Why can an Elasticsearch document be rejected after one component logs `"force_n": "n/a"`?**

   If `force_n` is already mapped as a number, a string value conflicts with the mapping. Keep field types stable across all producers.
4. **A robot reconnects after 10 days offline and its oldest records are refused by Loki. What is the likely cause, and what are two options?**

   An old-sample age limit. Options include shipping data within the allowed age, raising the limit for the relevant tenant, or using a separate bulk path for backlog.
5. **Which backend suits "find every occurrence of this unusual error string across all robots and all fields", and which suits "show errors for site X and service Y during this hour"?**

   Content-indexing (Elasticsearch) suits the first, because any indexed field is searchable. Label-based indexing (Loki) suits the second, because the label selector narrows the data cheaply.
6. **Why must the collector parse `ts` into the timestamp field?**

   Otherwise the backend uses the time of ingestion, so a backlog delivered after an outage would appear at the wrong time and distort ordering and alerting.

---

**Conclusion**

Structured logging turns diagnostic output into data with stable field names, types, and identifiers. Log aggregation moves that data from many robots into a central store. The two storage models make opposite trade-offs: Elasticsearch indexes content for fast arbitrary search at higher storage cost, while Loki indexes only labels, so label and cardinality design becomes the central skill. For robotic fleets, the decisive practices are a shared schema, UTC event timestamps with a recorded clock source, local file logging with a disk-backed agent buffer, level-based tiering of what is shipped, correlation identifiers across components, bounded retention, redaction at the source, and monitoring of the pipeline itself.

**Related Topics**

- OpenTelemetry logs, traces, and metrics correlation
- Distributed tracing and W3C Trace Context propagation
- Metrics and Prometheus-style monitoring versus logs
- Log-based alerting, on-call routing, and alert fatigue
- Index lifecycle management, tiered storage, and snapshot policies
- Loki and Elasticsearch capacity planning and cost modelling
- Kafka as a log transport buffer
- Migrating Promtail configurations to Grafana Alloy
- Rosbag recording, replay, and linking recordings to log events
- Log sampling, deduplication, and rate limiting at the edge
- Tamper-evident audit logging and compliance retention
- Grafana dashboards and derived-field links from logs to traces
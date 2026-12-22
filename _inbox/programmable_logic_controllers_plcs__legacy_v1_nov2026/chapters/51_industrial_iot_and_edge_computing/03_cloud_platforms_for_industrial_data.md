## Cloud Platforms for Industrial Data


Cloud platforms for industrial data are managed services that ingest, store, model, analyze, and visualize data produced by Programmable Logic Controllers (PLCs) and the equipment they control. A PLC is a ruggedized, deterministic controller that runs a repeating scan cycle (read inputs, execute logic, write outputs). Its internal variables, called tags, are the raw material for industrial data. The cloud does not replace the PLC or SCADA layer. It adds fleet-wide visibility, long-term history, elastic analytics, and machine learning on top of the control layer.

### Purpose and Scope

Cloud platforms address needs that a single plant's control system cannot meet well:

- **Fleet-wide visibility**: compare lines, plants, and sites on one data model.
- **Long-term retention**: years of history for root-cause analysis, quality traceability, and regulatory evidence.
- **Elastic analytics**: train models on terabytes of history without sizing on-premises hardware for peak load.
- **Cross-domain integration**: join process data with ERP, MES, maintenance (CMMS), energy, and supply-chain data.
- **Remote access and collaboration**: engineers, OEMs, and service partners can view data without VPN access to the plant floor.

What the cloud should generally not do is run hard real-time control. Wide-area latency and jitter are unbounded, and a PLC must keep executing safely when the WAN is down.

**Key Points**

- The PLC remains the authority for control and safety. The cloud is an observer and advisor.
- The standard path is PLC → edge gateway → secure transport → cloud ingestion → storage and analytics.
- Data modeling and contextualization (assets, units, hierarchy) matter more than the choice of vendor.
- Connections should be outbound-only from the plant, authenticated with certificates, and buffered locally.
- Vendor service lifecycles change. Plan for portability and verify current product status.

### Industrial Data Characteristics

Industrial data differs from typical enterprise data in ways that drive platform choices.

| Characteristic | Description | Platform Implication |
| --- | --- | --- |
| Time-series dominant | Value + timestamp + tag identity | Time-series stores, columnar formats, time-based partitioning |
| Quality codes | Good, uncertain, bad status per sample | Preserve quality end-to-end; do not drop it at the gateway |
| Source timestamps | Time of measurement, not time of arrival | Stamp at the PLC or gateway; tolerate late and out-of-order data |
| High cardinality | Thousands to millions of tags per site | Efficient tag metadata and indexing |
| Mixed data types | Analog, discrete, strings, alarms, events, batch records, recipes, diagnostics | Separate telemetry, event, and relational storage paths |
| Bursty behavior | Alarm floods, process upsets, reconnect backlogs | Elastic ingestion and back-pressure handling |
| Context-poor at source | A PLC tag such as `DB10.DBD24` carries no meaning | Contextualization layer required |

#### Volume Estimation

For $N$ tags published at frequency $f$ (samples per second per tag), the sample rate is:

$$R = N \cdot f$$

With average encoded size $S$ bytes per sample, daily raw volume is:

$$V_{day} = R \cdot S \cdot 86400$$

**Example**: 5,000 tags at 1 Hz with $S = 40$ bytes gives $R = 5000$ samples/s, about 432 million samples/day, and $V_{day} \approx 17.3$ GB/day before compression. If report-by-exception with deadband removes 90% of samples, the volume falls to roughly 1.7 GB/day. These figures are illustrative; actual reduction depends on process dynamics and deadband settings.

#### Report by Exception and Deadband

A sample is published only when it changes meaningfully, or when a heartbeat interval expires:

$$|x_t - x_{last}| \ge \delta \quad \text{or} \quad t - t_{last} \ge T_{heartbeat}$$

Here $\delta$ is the deadband in engineering units. The heartbeat distinguishes a stable value from a dead sensor or a broken link.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 560" width="100%" role="img" aria-label="Industrial cloud reference architecture (svg_diagram)">
<title>Industrial Cloud Reference Architecture (svg_diagram)</title>
<rect x="10" y="10" width="940" height="40" rx="6" fill="#1f3a5f" />
<text x="480" y="36" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#ffffff">Industrial Cloud Reference Architecture (svg_diagram)</text>
<rect x="20" y="70" width="200" height="400" rx="8" fill="#e8f1fb" stroke="#1f3a5f" />
<text x="120" y="92" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f3a5f">Field and Control</text>
<rect x="40" y="105" width="160" height="56" rx="6" fill="#ffffff" stroke="#1f3a5f" />
<text x="120" y="129" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Sensors / Actuators</text>
<text x="120" y="147" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">4-20 mA, discrete I/O</text>
<rect x="40" y="185" width="160" height="56" rx="6" fill="#ffffff" stroke="#1f3a5f" />
<text x="120" y="209" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">PLC</text>
<text x="120" y="227" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Scan cycle, tags, UDTs</text>
<rect x="40" y="265" width="160" height="56" rx="6" fill="#ffffff" stroke="#1f3a5f" />
<text x="120" y="289" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">HMI / SCADA</text>
<text x="120" y="307" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Local operator view</text>
<rect x="40" y="345" width="160" height="56" rx="6" fill="#ffffff" stroke="#1f3a5f" />
<text x="120" y="369" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Drives / Robots</text>
<text x="120" y="387" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Fieldbus devices</text>
<rect x="250" y="70" width="210" height="400" rx="8" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="355" y="92" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#2f6b3f">Edge Gateway</text>
<rect x="270" y="105" width="170" height="56" rx="6" fill="#ffffff" stroke="#2f6b3f" />
<text x="355" y="129" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Protocol Drivers</text>
<text x="355" y="147" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">OPC UA, Modbus, S7, EIP</text>
<rect x="270" y="185" width="170" height="56" rx="6" fill="#ffffff" stroke="#2f6b3f" />
<text x="355" y="209" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Contextualize + Filter</text>
<text x="355" y="227" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Deadband, units, quality</text>
<rect x="270" y="265" width="170" height="56" rx="6" fill="#ffffff" stroke="#2f6b3f" />
<text x="355" y="289" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Store-and-Forward</text>
<text x="355" y="307" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Disk buffer, retry, order</text>
<rect x="270" y="345" width="170" height="56" rx="6" fill="#ffffff" stroke="#2f6b3f" />
<text x="355" y="369" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">MQTT / Sparkplug B</text>
<text x="355" y="387" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">TLS client, QoS 1</text>
<line x1="355" y1="161" x2="355" y2="185" stroke="#2f6b3f" stroke-width="2" marker-end="url(#arrA)" />
<line x1="355" y1="241" x2="355" y2="265" stroke="#2f6b3f" stroke-width="2" marker-end="url(#arrA)" />
<line x1="355" y1="321" x2="355" y2="345" stroke="#2f6b3f" stroke-width="2" marker-end="url(#arrA)" />
<rect x="490" y="70" width="140" height="400" rx="8" fill="#fdf1e3" stroke="#a45a12" />
<text x="560" y="92" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#a45a12">DMZ / Network</text>
<rect x="500" y="125" width="120" height="56" rx="6" fill="#ffffff" stroke="#a45a12" />
<text x="560" y="149" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Firewall</text>
<text x="560" y="167" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Outbound only</text>
<rect x="500" y="215" width="120" height="56" rx="6" fill="#ffffff" stroke="#a45a12" />
<text x="560" y="239" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">TLS / mTLS</text>
<text x="560" y="257" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">X.509 identity</text>
<rect x="500" y="305" width="120" height="56" rx="6" fill="#ffffff" stroke="#a45a12" />
<text x="560" y="329" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Broker / VPN</text>
<text x="560" y="347" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Private link</text>
<rect x="660" y="70" width="290" height="400" rx="8" fill="#f1ecfa" stroke="#5b3f99" />
<text x="805" y="92" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#5b3f99">Cloud Platform</text>
<rect x="680" y="105" width="250" height="50" rx="6" fill="#ffffff" stroke="#5b3f99" />
<text x="805" y="127" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Managed MQTT Ingest</text>
<text x="805" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Auth, policy, rules</text>
<rect x="680" y="170" width="250" height="50" rx="6" fill="#ffffff" stroke="#5b3f99" />
<text x="805" y="192" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Stream Processing</text>
<text x="805" y="209" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Windows, alerts, enrichment</text>
<rect x="680" y="235" width="250" height="50" rx="6" fill="#ffffff" stroke="#5b3f99" />
<text x="805" y="257" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Hot Store: Time-Series</text>
<text x="805" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Recent data, fast queries</text>
<rect x="680" y="300" width="250" height="50" rx="6" fill="#ffffff" stroke="#5b3f99" />
<text x="805" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Cold Store: Data Lake</text>
<text x="805" y="339" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Parquet, long retention</text>
<rect x="680" y="365" width="250" height="50" rx="6" fill="#ffffff" stroke="#5b3f99" />
<text x="805" y="387" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Analytics / ML / Apps</text>
<text x="805" y="404" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Dashboards, OEE, anomaly</text>
<line x1="805" y1="155" x2="805" y2="170" stroke="#5b3f99" stroke-width="2" marker-end="url(#arrA)" />
<line x1="805" y1="220" x2="805" y2="235" stroke="#5b3f99" stroke-width="2" marker-end="url(#arrA)" />
<line x1="805" y1="285" x2="805" y2="300" stroke="#5b3f99" stroke-width="2" marker-end="url(#arrA)" />
<line x1="805" y1="350" x2="805" y2="365" stroke="#5b3f99" stroke-width="2" marker-end="url(#arrA)" />
<line x1="220" y1="240" x2="250" y2="240" stroke="#1f3a5f" stroke-width="3" marker-end="url(#arrA)" />
<line x1="460" y1="240" x2="490" y2="240" stroke="#1f3a5f" stroke-width="3" marker-end="url(#arrA)" />
<line x1="630" y1="240" x2="660" y2="240" stroke="#1f3a5f" stroke-width="3" marker-end="url(#arrA)" />
<path d="M805 470 L805 505 L120 505 L120 472" fill="none" stroke="#b7791f" stroke-width="2.5" stroke-dasharray="8 5" marker-end="url(#arrB)" />
<rect x="215" y="515" width="530" height="30" rx="6" fill="#fff7e0" stroke="#b7791f" />
<text x="480" y="535" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Dashed path: supervised recommendations or approved setpoints, never hard real-time control</text>
</svg>

#### Layer Responsibilities

| Layer | Responsibility | Typical Components |
| --- | --- | --- |
| Field and control | Deterministic control, safety, local HMI | PLCs, drives, I/O, safety controllers |
| Edge | Protocol translation, filtering, context, buffering | Industrial PCs, gateways, container hosts, OPC UA servers |
| DMZ / network | Segmentation and controlled egress | Firewalls, jump hosts, data diodes, private links |
| Cloud ingestion | Authenticate devices, route messages | Managed MQTT brokers, event hubs, message queues |
| Processing | Transform, enrich, aggregate, detect | Stream processors, serverless functions, rules engines |
| Storage | Retain by access pattern | Time-series databases, object storage, relational stores |
| Consumption | Insight and action | Dashboards, notebooks, ML platforms, CMMS/MES integrations |

#### Data Path Logic

```mermaid
flowchart LR
    A[PLC Tags] --> B[Edge Gateway Drivers]
    B --> C{Change beyond deadband or heartbeat due?}
    C -- No --> B
    C -- Yes --> D[Store-and-Forward Buffer]
    D --> E[MQTT over TLS]
    E --> F[Cloud Ingest]
    F --> G[Stream Processing]
    G --> H[(Hot Time-Series Store)]
    G --> I[(Data Lake)]
    H --> J[Dashboards and Alerts]
    I --> K[ML Training and Batch Analytics]
    K --> L[Model or Recommendation]
    L -.-> M[Operator Approval]
    M -.-> A
```

### Connectivity Patterns from PLC to Cloud

| Pattern | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Edge gateway with OPC UA | Gateway reads the PLC's OPC UA server (or via a protocol driver) and publishes to cloud | Vendor-neutral, rich metadata, secure channel options | Gateway is extra hardware and software to manage |
| Native PLC MQTT client | Some modern PLCs and communication modules can publish MQTT directly | Fewer components | Availability, payload format, and CPU load vary by model and firmware [Inference: verify per PLC] |
| Historian replication | On-premises historian replicates selected tags to a cloud service | Reuses existing tag configuration and compression | Tied to historian vendor; batch-oriented |
| SCADA/MES bridge | SCADA platform publishes tags to a broker or cloud connector | Reuses existing tag database | Couples cloud data flow to SCADA availability |
| Cellular or satellite gateway | Remote assets (pumps, wells, solar) connect through wireless modems | Works without plant networks | Bandwidth cost, intermittent links, need for strong buffering |

Direct "PLC-to-cloud" connections without an intermediary are generally discouraged for production plants. An intermediary gives the plant a place to enforce filtering, buffering, authentication, and network segmentation.

### Messaging and Transport Protocols

**MQTT** is a lightweight publish/subscribe protocol in which clients exchange messages through a broker using hierarchical topics. Three features matter for industrial use:

- **QoS levels**: 0 (at most once), 1 (at least once), 2 (exactly once). QoS 1 is the common compromise and implies consumers must tolerate duplicates.
- **Last Will and Testament (LWT)**: a message the broker publishes if a client disconnects ungracefully, used to signal loss of an edge node.
- **Retained messages**: the broker stores the last message per topic so new subscribers immediately see current state.

**Sparkplug B** is a specification layered on MQTT that defines a topic namespace, a Protobuf payload, and a state-management lifecycle (birth and death certificates). It lets independent vendors interoperate without custom payload design. The namespace is:

```text
spBv1.0/{group_id}/{message_type}/{edge_node_id}/{device_id}
```

Message types include `NBIRTH`, `NDEATH`, `DBIRTH`, `DDEATH`, `NDATA`, `DDATA`, `NCMD`, `DCMD`, and `STATE`.

```mermaid
sequenceDiagram
    participant EoN as Edge Node
    participant B as MQTT Broker
    participant H as Host Application
    EoN->>B: CONNECT with Will set to NDEATH
    EoN->>B: NBIRTH (node metrics and metadata)
    EoN->>B: DBIRTH (device metrics and metadata)
    B->>H: Birth certificates delivered
    loop Metric changes
        EoN->>B: NDATA / DDATA (changed metrics)
        B->>H: Forward changes
    end
    H->>B: NCMD / DCMD (authorized write)
    B->>EoN: Command delivered
    EoN--xB: Connection lost
    B->>H: NDEATH (Will message)
```

| Protocol | Model | Typical Use | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| MQTT 3.1.1 / 5.0 | Pub/sub via broker | Edge-to-cloud telemetry | Light, firewall-friendly, supported by most IoT services | No payload semantics by itself |
| Sparkplug B | MQTT + defined payload and state | Plant-wide interoperable telemetry | Birth/death state, standardized metrics | Requires Sparkplug-aware hosts |
| OPC UA client/server | Request/response + subscriptions | Plant-side data access | Rich information model, built-in security | Usually kept inside the plant network |
| OPC UA PubSub | Publisher/subscriber | Cloud and multicast distribution | Vendor-neutral information model | Tooling maturity varies |
| AMQP 1.0 | Message queuing | Enterprise and cloud messaging | Reliable delivery semantics | Heavier than MQTT for constrained devices |
| HTTPS / REST | Request/response | Low-rate events, configuration, file upload | Universal | Overhead per request, not suited to high-rate streaming |
| Kafka protocol | Distributed log | Plant data centers, cloud streaming backbones | High throughput, replay | Operationally heavier |

### Industrial Data Modeling and Contextualization

Raw tag values become useful only when tied to **context**: which asset, which site, what unit, what scaling, and what operating state.

**Contextualization** is the process of mapping raw tags into a structured model of assets and properties.

#### Common Modeling Approaches

- **ISA-95 hierarchy**: Enterprise → Site → Area → Line → Cell → Equipment. ISA-95 is the standard that defines the boundary between control systems and enterprise systems.
- **Unified Namespace (UNS)**: a single, hierarchical topic tree on a broker that holds the current state of the business, using an ISA-95-style path.
- **Asset models**: services such as AWS IoT SiteWise asset models and Azure Digital Twins (DTDL) formalize equipment types, attributes, measurements, and metrics.
- **Standard information models**: OPC UA companion specifications and the Asset Administration Shell define vendor-neutral equipment descriptions.

#### Naming Convention Example

```text
enterprise/site/area/line/cell/equipment/measurement
acme/baguio01/packaging/line1/filler/motor1/temp_c
```

#### Contextualized Payload Example

```json
{
  "asset": "acme/baguio01/packaging/line1/filler/motor1",
  "tag": "temp_c",
  "value": 71.4,
  "unit": "degC",
  "quality": "GOOD",
  "ts": 1763366102000,
  "state": "RUNNING",
  "source": "plc-line1-01"
}
```

**Key Points**

- Standardize names, units (SI where possible), and enumerations before building dashboards.
- Carry quality and the machine state alongside the value. Otherwise an analyst cannot distinguish a real zero from a stopped machine.
- Keep source-system identifiers (PLC tag address) in metadata for traceability.

### Platform Landscape

Platform offerings, branding, and availability change frequently. Verify current status in vendor documentation before committing to a design.

#### Amazon Web Services (AWS)

| Service | Role |
| --- | --- |
| AWS IoT Core | Managed MQTT broker, device authentication, rules engine |
| AWS IoT Greengrass | Edge runtime for local processing, messaging, and ML inference |
| AWS IoT SiteWise | Industrial asset modeling, ingestion, metrics, and monitoring |
| SiteWise Edge | Edge gateway that collects from OPC UA servers and processes locally; other protocols typically need custom or partner connectors [Inference] |
| Amazon Kinesis Data Streams / Data Firehose | Streaming ingestion and delivery to storage |
| Amazon S3 + Athena | Data lake and SQL on Parquet |
| Amazon Timestream | Managed time-series database [Unverified: availability for new customers has changed across Timestream variants; check current status] |
| Amazon SageMaker | Model training and deployment |

Lifecycle notes relevant to design:

- AWS ended support for AWS IoT Events effective May 20, 2026, and had stopped onboarding new customers a year earlier. Rule logic and alarm-style state machines should therefore be built with stream processing, serverless functions, or SiteWise-native features instead. [amazon](https://docs.aws.amazon.com/iotevents/latest/developerguide/iotevents-end-of-support.html)
- AWS IoT Analytics closed to new customers on July 24, 2024, and support ended on December 15, 2025. AWS's migration guidance points to Amazon Kinesis Data Streams and Amazon S3 as the replacement path. [amazon](https://docs.aws.amazon.com/iotanalytics/latest/userguide/iotanalytics-end-of-support.html)[amazon](https://docs.aws.amazon.com/iotanalytics/latest/userguide/summary.html)

**Example: writing a measurement to AWS IoT SiteWise by alias**

```python
import time
import boto3

sw = boto3.client("iotsitewise")
now = int(time.time())

sw.batch_put_asset_property_value(entries=[{
    "entryId": "e1",
    "propertyAlias": "/acme/baguio01/line1/motor1/temp_c",
    "propertyValues": [{
        "value": {"doubleValue": 71.4},
        "timestamp": {"timeInSeconds": now, "offsetInNanos": 0},
        "quality": "GOOD"
    }]
}])
```

SiteWise enforces limits on how old or how far in the future a timestamp may be, so late backlog replays may need a different path. Check current quotas.

#### Microsoft Azure

| Service | Role |
| --- | --- |
| Azure IoT Operations | Edge data services on Azure Arc-enabled Kubernetes |
| Azure IoT Hub / Event Grid MQTT broker | Cloud-side device connectivity and MQTT messaging |
| Azure Event Hubs | High-throughput streaming ingestion (Kafka-compatible endpoint) |
| Azure Data Lake Storage | Data lake |
| Azure Data Explorer / Microsoft Fabric Real-Time Intelligence | Time-series and log analytics using KQL |
| Azure Digital Twins | Twin graph modeled in DTDL |
| Azure Machine Learning | Model lifecycle |

Details about Azure IoT Operations from Microsoft documentation:

- It consists of data services running on Azure Arc-enabled edge Kubernetes clusters: an edge-native MQTT broker, Akri-based connectors (such as the OPC UA connector), and data flows that transform and route messages. [microsoft](https://learn.microsoft.com/azure/iot-operations/overview-iot-operations)
- Data flow destinations include Azure Event Grid and other cloud MQTT brokers, Azure Event Hubs or Kafka, Azure Data Lake Storage, and Microsoft Fabric OneLake. [microsoft](https://learn.microsoft.com/azure/iot-operations/overview-iot-operations)
- Microsoft documents a maximum supported offline period of 72 hours, with possible degradation during that window and full function resuming on reconnection. Sites that can lose connectivity for longer need additional local retention planning. [microsoft](https://learn.microsoft.com/en-us/azure/iot-operations/overview-iot-operations)

#### Google Cloud

Google Cloud IoT Core was retired in 2023 [Inference: based on the publicly announced retirement date; confirm in Google documentation]. Typical patterns now use a third-party or self-managed MQTT broker or an industrial connectivity partner, then Pub/Sub for ingestion, Dataflow for stream processing, BigQuery and Cloud Storage for analytics, and Vertex AI for ML. Google's manufacturing-specific offerings have changed over time [Unverified: verify current product availability].

#### Industrial Vendor and Neutral Platforms

Branding and packaging change often, so the table is a starting map only.

| Platform | Typical Positioning |
| --- | --- |
| Siemens Insights Hub (formerly MindSphere) with Industrial Edge | Siemens ecosystem, edge apps plus cloud analytics |
| Rockwell Automation FactoryTalk offerings | Rockwell ecosystem, analytics and cloud-hosted applications |
| AVEVA CONNECT / PI | Historian-centric, enterprise-wide operational data |
| PTC ThingWorx + Kepware | Connectivity driver library plus application platform |
| Inductive Automation Ignition (including cloud deployments) | SCADA/IIoT platform with MQTT and Sparkplug support |
| HighByte Intelligence Hub, Litmus Edge | Edge DataOps for modeling and routing to multiple clouds |
| Cognite Data Fusion | Industrial data contextualization and knowledge graph |
| Seeq | Time-series analytics for process engineers |

#### Open-Source and Self-Managed Stacks

A portable stack avoids lock-in and works well for hybrid or sovereign deployments:

- **Brokers**: Eclipse Mosquitto, EMQX, HiveMQ
- **Collection and routing**: Telegraf, Node-RED, Apache NiFi
- **Time-series storage**: InfluxDB, TimescaleDB (PostgreSQL), VictoriaMetrics
- **Streaming backbone**: Apache Kafka
- **Visualization**: Grafana
- **Orchestration**: Kubernetes (K3s at the edge)

### Storage and Processing

#### Storage Tiers

| Tier | Purpose | Typical Technology | Retention |
| --- | --- | --- | --- |
| Hot | Dashboards, alarms, recent troubleshooting | Time-series database | Days to weeks |
| Warm | Aggregates and rollups for trends | Time-series database with downsampling | Months to years |
| Cold | Raw history for ML and audits | Object storage with Parquet and partitioning | Years |
| Relational | Asset metadata, batch records, work orders | PostgreSQL, SQL Server, managed equivalents | Business-defined |

#### Design Guidance

- **Partition cold data** by date and site (for example `dt=2026-11-17/site=baguio01`). This reduces scanned bytes and cost.
- **Downsample** with min, max, average, and count per window so aggregates retain information about excursions.
- **Compress** at the edge or store (delta encoding, swinging-door trending in historians, Parquet with Snappy or Zstandard).
- **Retain raw data** for the shortest period consistent with regulatory, quality, and ML needs.

**Example: SQL on a Parquet data lake**

```sql
SELECT tag,
       date_trunc('minute', from_unixtime(ts_ms / 1000)) AS minute,
       avg(value) AS avg_value,
       max(value) AS max_value
FROM plant_telemetry
WHERE dt = '2026-11-16'
  AND tag = 'line1/motor1/temp_c'
GROUP BY 1, 2
ORDER BY 2;
```

**Example: Kusto Query Language (KQL) on a time-series store**

```text
Telemetry
| where Timestamp > ago(1h) and Tag == "line1/motor1/temp_c"
| summarize avg(Value), max(Value) by bin(Timestamp, 1m)
| render timechart
```

#### Stream Versus Batch Processing

- **Stream**: windowed aggregation, threshold and rate-of-change alerts, enrichment with asset metadata, low-latency dashboards.
- **Batch**: model training, OEE and energy reporting, data quality audits, backfills.
- **Hybrid**: stream the same events into both a hot store and a lake, and reprocess history from the lake when logic changes.

### Analytics, Machine Learning, and Closed-Loop Considerations

Typical use cases include condition monitoring, predictive maintenance, quality prediction, energy optimization, and OEE tracking.

**Overall Equipment Effectiveness (OEE)** is the product of availability $A$, performance $P$, and quality $Q$:

$$OEE = A \times P \times Q$$



$$A = \frac{T_{run}}{T_{planned}}, \quad P = \frac{t_{ideal} \cdot N_{total}}{T_{run}}, \quad Q = \frac{N_{good}}{N_{total}}$$

Here $T_{run}$ is run time, $T_{planned}$ is planned production time, $t_{ideal}$ is ideal cycle time, $N_{total}$ is the total count, and $N_{good}$ is the good count.

#### Machine Learning Lifecycle

1. Collect labeled history (failures, maintenance records) joined to telemetry.
2. Engineer features (rolling statistics, spectral features, operating-mode flags).
3. Train in the cloud and validate against held-out time periods (avoid random shuffling that leaks the future).
4. Package the model and deploy to the edge for low-latency inference, or run in the cloud for non-urgent scoring.
5. Monitor for drift and retrain when process conditions change.

#### Writing Back to the PLC

Cloud-to-PLC commands are higher risk than telemetry. Recommended controls:

- Use recommendations with **operator approval** rather than automatic writes where possible.
- Restrict writes to a small whitelist of setpoints, with range and rate limits enforced in the PLC logic.
- Keep safety functions entirely independent of cloud connectivity.
- Log every command with identity, time, and value.

The loop latency budget illustrates why control stays local:

$$T_{loop} = T_{scan} + T_{gateway} + T_{network} + T_{cloud} + T_{return}$$

$T_{network}$ and $T_{cloud}$ are variable and can reach hundreds of milliseconds or more under load [Inference: depends on link quality and service], whereas PLC loops commonly run in single-digit to tens of milliseconds.

### Security and Compliance

Industrial cloud connectivity expands the attack surface. The relevant frameworks and models:

- **Purdue Model**: a reference model that places field devices at Level 0-1, control at Level 1-2, site operations at Level 3, and enterprise at Levels 4-5, with a DMZ (often called Level 3.5) between operational and enterprise networks.
- **IEC 62443**: a series of standards for industrial automation and control system security, covering zones and conduits, security levels, and secure development.

#### Practices

- **Outbound-only connections** from the plant to the cloud. Do not open inbound firewall ports to the control network.
- **Mutual TLS** with per-device X.509 certificates and automated rotation. Avoid shared credentials.
- **Least-privilege authorization**, restricting each gateway to publish only on its own topic prefix.
- **OPC UA security**: use signed and encrypted sessions with application certificates and a managed trust list, not anonymous access.
- **Segmentation**: place gateways in a DMZ with explicit allow-lists. Consider unidirectional gateways (data diodes) where read-only flow is mandatory.
- **Secrets management**: store keys in a TPM, secure element, or secrets manager instead of plain files.
- **Patching and inventory**: maintain asset inventories and a patch process for gateways, because they are internet-facing in effect.
- **Auditability**: enable cloud audit logs and retain gateway logs centrally.
- **Data governance**: classify data, confirm data-residency requirements, and review vendor access to operational data. Regulatory obligations (such as sector or regional cybersecurity regulations) vary by jurisdiction and industry.

**Example: AWS IoT Core policy limiting a gateway to its own topics**

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "iot:Connect",
      "Resource": "arn:aws:iot:us-east-1:123456789012:client/${iot:Connection.Thing.ThingName}"
    },
    {
      "Effect": "Allow",
      "Action": "iot:Publish",
      "Resource": "arn:aws:iot:us-east-1:123456789012:topic/plant1/${iot:Connection.Thing.ThingName}/*"
    }
  ]
}
```

**Example: IoT rule SQL that routes telemetry and adds ingest time**

```sql
SELECT *, topic(2) AS gateway, timestamp() AS ingest_ts
FROM 'plant1/+/telemetry'
```

### Reliability, Latency, and Cost Engineering

#### Store-and-Forward Buffer Sizing

If the WAN fails, the gateway must buffer. For sample rate $R$ (samples/s), size $S$ (bytes per sample), and outage duration $T_{outage}$ (seconds):

$$B = R \cdot S \cdot T_{outage}$$

**Example**: $R = 5000$, $S = 60$, $T_{outage} = 3600$ gives $B = 1.08 \times 10^{9}$ bytes, about 1.08 GB per hour of outage. Size the disk for the worst credible outage plus a margin, and prioritize which data is dropped first when the buffer fills.

#### Reliability Practices

- **Timestamp at the source** (PLC or gateway) with synchronized clocks (NTP or PTP). Cloud arrival time is not process time.
- **Design for duplicates and reordering.** With QoS 1, deduplicate on a composite key such as tag + source timestamp.
- **Use birth/death or heartbeat messages** so the cloud can distinguish a quiet process from a lost connection.
- **Apply back-pressure** so a reconnecting site does not overwhelm ingestion. Rate-limit backlog replay.

#### Cost Model

Cost typically has these components: message or data-point ingestion, edge licensing, stream processing, storage by tier, query scans, and network egress.

$$C_{ingest} = N_{msg} \times p_{msg}$$

**Example with hypothetical pricing** (not a real price list): at $1.00 per million messages, 5,000 tags published one per message at 1 Hz generate 432 million messages per day, or about $432/day. Batching 100 samples per message gives 4.32 million messages per day, or about $4.32/day. Some services meter by message size increments rather than per message, so confirm the pricing dimensions of the specific service.

### Hands-On Example: PLC Tags to Cloud Time-Series

This walkthrough follows a motor temperature tag from the PLC to a queryable time-series.

#### Step 1: PLC Logic for Report by Exception

An IEC 61131-3 Structured Text function block that raises a one-scan pulse when a value changes beyond a deadband or a heartbeat expires:

```iecst
FUNCTION_BLOCK FB_ReportByException
VAR_INPUT
    Value       : REAL;
    Deadband    : REAL;
    Heartbeat   : TIME := T#60S;
END_VAR
VAR_OUTPUT
    Publish     : BOOL;
END_VAR
VAR
    LastSent    : REAL;
    FirstScan   : BOOL := TRUE;
    HbTimer     : TON;
END_VAR

Publish := FALSE;
HbTimer(IN := TRUE, PT := Heartbeat);

IF FirstScan OR (ABS(Value - LastSent) >= Deadband) OR HbTimer.Q THEN
    Publish   := TRUE;
    LastSent  := Value;
    FirstScan := FALSE;
    HbTimer(IN := FALSE);   // restart heartbeat interval
END_IF;
```

Timer and instance-call semantics differ between PLC platforms. Validate this pattern on the target runtime. Add handling for invalid (NaN) values and sensor faults before publishing.

#### Step 2: Edge Gateway Publisher

A minimal Python gateway that subscribes to OPC UA nodes, applies a deadband, persists samples in SQLite as a durable buffer, and publishes batches over mutual-TLS MQTT. It is for illustration only. Production gateways should add error handling, reconnect logic, OPC UA security configuration, and monitoring.

```python
import asyncio
import json
import sqlite3
import time

import paho.mqtt.client as mqtt
from asyncua import Client

OPC_URL = "opc.tcp://10.10.20.5:4840"
THING = "gw-line1-01"
BROKER = "your-endpoint.iot.us-east-1.amazonaws.com"   # placeholder
TOPIC = f"plant1/{THING}/telemetry"

# NodeId -> (canonical tag name, deadband in engineering units)
TAGS = {
    "ns=3;s=Line1.Motor1.TempC":    ("line1/motor1/temp_c", 0.5),
    "ns=3;s=Line1.Motor1.CurrentA": ("line1/motor1/current_a", 0.2),
}

db = sqlite3.connect("buffer.db", check_same_thread=False)
db.execute("CREATE TABLE IF NOT EXISTS q (id INTEGER PRIMARY KEY AUTOINCREMENT, payload TEXT)")


class Handler:
    def __init__(self):
        self.last = {}

    def datachange_notification(self, node, val, data):
        tag, deadband = TAGS[node.nodeid.to_string()]
        prev = self.last.get(tag)
        if prev is not None and abs(val - prev) < deadband:   # numeric tags only
            return
        self.last[tag] = val
        mv = data.monitored_item.Value
        ts = mv.SourceTimestamp.timestamp() if mv.SourceTimestamp else time.time()
        sample = {
            "tag": tag,
            "v": val,
            "q": "GOOD" if mv.StatusCode.is_good() else "BAD",
            "ts": int(ts * 1000),
        }
        db.execute("INSERT INTO q (payload) VALUES (?)", (json.dumps(sample),))
        db.commit()


def flush(client, batch_size=100):
    if not client.is_connected():
        return
    rows = db.execute(
        "SELECT id, payload FROM q ORDER BY id LIMIT ?", (batch_size,)
    ).fetchall()
    if not rows:
        return
    body = json.dumps({"gw": THING, "samples": [json.loads(p) for _, p in rows]})
    info = client.publish(TOPIC, body, qos=1)
    info.wait_for_publish(timeout=5)
    if info.is_published():
        db.execute("DELETE FROM q WHERE id <= ?", (rows[-1][0],))
        db.commit()


async def main():
    client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=THING)
    client.tls_set(
        ca_certs="AmazonRootCA1.pem",
        certfile="gw.cert.pem",
        keyfile="gw.private.key",
    )
    client.connect_async(BROKER, 8883, keepalive=60)
    client.loop_start()

    async with Client(url=OPC_URL) as opc:
        # In production, configure a signed and encrypted OPC UA session, e.g.:
        # await opc.set_security_string("Basic256Sha256,SignAndEncrypt,cert.pem,key.pem")
        sub = await opc.create_subscription(500, Handler())
        await sub.subscribe_data_change([opc.get_node(n) for n in TAGS])
        while True:
            await asyncio.sleep(2)
            await asyncio.to_thread(flush, client)


asyncio.run(main())
```

Because a publish may be retried after an acknowledgment is lost, consumers should deduplicate on tag and timestamp.

#### Step 3: Cloud Authorization and Routing

Attach the policy shown in the Security section to the gateway's certificate, then create a topic rule (for example, the SQL shown there) that forwards messages to a stream or directly to storage.

#### Step 4: Query and Validate

Run the SQL or KQL examples from the Storage section against the destination.

**Output** (illustrative):

```text
tag                    minute               avg_value  max_value
line1/motor1/temp_c    2026-11-16 08:00:00  70.8       71.9
line1/motor1/temp_c    2026-11-16 08:01:00  71.2       72.4
line1/motor1/temp_c    2026-11-16 08:02:00  71.6       72.1
```

### Platform Selection Criteria

| Criterion | Questions to Ask |
| --- | --- |
| Edge fit | Does it run on your hardware and orchestration (Kubernetes, containers, bare metal)? How long can it operate offline? |
| Protocol coverage | Are OPC UA, Modbus, EtherNet/IP, and S7 supported natively, or through partners? |
| Data model | Does it support asset hierarchies, units, and standards (ISA-95, OPC UA, Sparkplug)? |
| Interoperability | Can data leave in open formats (Parquet, MQTT, Kafka) without proprietary export steps? |
| Security | Certificate-based identity, private connectivity, audit logging, 62443-aligned practices? |
| Scale and cost | Pricing model (per message, per tag, per GB); behavior at 10x volume? |
| Lifecycle risk | Is the service actively developed? Are there announced retirements or closed-to-new-customer notices? |
| Compliance and residency | Regional availability, data sovereignty, sector regulations? |
| Skills and ecosystem | Team familiarity, integrator availability, vendor support for the installed PLC brands? |

A pragmatic approach is to keep the edge layer and data model **portable** (open protocols, an explicit UNS or asset model, open file formats) and treat cloud analytics services as replaceable components.

### Common Pitfalls and Best Practices

**Pitfalls**

- Streaming every tag at the scan rate to the cloud, which inflates cost and noise.
- Dropping quality codes and source timestamps at the gateway.
- Opening inbound firewall rules to the control network "temporarily."
- Using one shared credential for all gateways.
- Skipping local buffering and losing data during every WAN interruption.
- Building on a service with a retirement notice, or on preview features, for production-critical paths.
- Allowing unrestricted cloud-to-PLC writes.
- Letting tag names and units drift across sites, which makes fleet analytics impossible.

**Best Practices**

- Define the asset model and naming convention first.
- Filter and aggregate at the edge, then enrich in the cloud.
- Use per-device certificates, least-privilege policies, and outbound-only links.
- Store raw data in open formats and keep derived aggregates separately.
- Test failure modes: WAN loss, broker restart, clock skew, duplicate delivery, backlog replay.
- Document data ownership, retention, and access reviews.
- Pilot on one line, measure cost and data quality, and then scale.

Behavior of specific services, quotas, and pricing varies by region and version. Validate designs against current vendor documentation and test them in a non-production environment.

**Conclusion**

Cloud platforms for industrial data work best as an extension of the control system rather than a replacement for it. A resilient design keeps control and safety on the PLC, uses an edge gateway for protocol translation, contextualization, and buffering, and sends data over authenticated outbound connections to a cloud that stores it by access pattern and analyzes it at scale. Hyperscaler services, industrial vendor platforms, and open-source stacks can all fill the cloud role. The decisions with the longest-lasting effect are the data model, the security architecture, and portability, because individual services and product names change over time.

**Related Topics**

- Unified Namespace (UNS) design with MQTT
- Sparkplug B implementation and host application design
- OPC UA information models and PubSub
- Edge computing runtimes and containerized workloads on industrial PCs
- Industrial time-series databases and historians
- IEC 62443 zones, conduits, and secure remote access
- Industrial DataOps and contextualization tools
- Predictive maintenance and MLOps at the edge
- Digital twins for manufacturing assets
- Hybrid and multi-cloud industrial architectures
- Data governance, retention, and regulatory compliance for operational data

**Next Steps**

1. Inventory tags, sample rates, and PLC brands to estimate $N$, $f$, and $V_{day}$.
2. Choose and document the asset model and topic namespace.
3. Prototype one line using a gateway, an MQTT broker, and a cloud time-series store.
4. Add store-and-forward testing, certificate rotation, and monitoring before scaling.
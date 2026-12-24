## Cloud IoT Platforms and Ingestion Patterns


### Overview

An industrial cloud IoT platform moves data from the plant floor (sensors, PLCs, drives, gateways) to cloud services that store, analyze, and act on it. An **ingestion pattern** is a repeatable design for that first leg of the trip: how data is identified, secured, transported, buffered, routed, and landed in storage or a stream.

Ingestion design in industrial settings is hard for four reasons:

- **Protocol diversity:** field protocols (Modbus, PROFINET, EtherNet/IP, OPC UA) must be bridged to cloud-friendly messaging (MQTT, AMQP, HTTPS, Kafka).
- **Unreliable links:** cellular, satellite, and plant WAN links drop, so data must survive outages.
- **Security boundaries:** OT networks are segmented, usually outbound-only toward the cloud.
- **Volume and cost:** per-message pricing, tag counts, and sampling rates interact strongly.

Terms used throughout:

- **MQTT** is a lightweight publish/subscribe protocol over TCP. Clients publish to hierarchical topics, and a broker routes messages to subscribers. It defines three delivery levels (QoS 0, 1, 2).
- **Sparkplug B** is an MQTT application specification for industrial data. It defines a topic namespace, Protobuf payloads, and birth/death messages that report device state.
- **OPC UA** is an industrial interoperability standard with a client/server model and a publish/subscribe model (PubSub).
- **Store-and-forward** means a device or gateway persists messages locally while the uplink is down and replays them when it returns.

**Key Points**

- Platforms are assembled from a small set of building blocks: identity, connectivity, routing, streaming, storage, device management, and an edge runtime.
- Vendor service lifecycles change, and several managed IoT services have been retired. Design for portability around open protocols (MQTT, OPC UA, Kafka) instead of proprietary SDKs.
- Most production designs use an edge broker or gateway, an authenticated cloud broker, a durable stream, and tiered storage.
- Delivery is usually at-least-once, so consumers must be idempotent.

### Reference Architecture

```mermaid
flowchart LR
    subgraph OT["OT Zone"]
        S["Sensors, PLCs, Drives"] --> GW["Edge Gateway or Edge Broker"]
    end
    subgraph DMZ["Industrial DMZ"]
        GW --> BR["Bridge with Store and Forward"]
    end
    subgraph CLOUD["Cloud"]
        BR -->|"mTLS, outbound only"| CB["Cloud Broker or Device Gateway"]
        CB --> RE["Rules or Routing Engine"]
        RE --> ST["Stream Backbone"]
        ST --> HOT["Hot Store: Time-Series DB"]
        ST --> WARM["Stream Processing and Alerts"]
        ST --> COLD["Cold Store: Object Storage as Parquet"]
        RE --> DLQ["Dead-Letter Queue"]
    end
    HOT --> APP["Dashboards and APIs"]
    COLD --> ML["Analytics and ML"]
    CB -. "commands and twin updates" .-> BR
```

(svg_diagram) The same pipeline as layers, with cross-cutting concerns underneath:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 270" width="900" height="270" role="img">
<title>Ingestion Pipeline Layers (svg_diagram)</title>
<rect x="0" y="0" width="900" height="270" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" fill="#111111">Ingestion Pipeline Layers (svg_diagram)</text>
<rect x="20" y="50" width="110" height="80" fill="#f4b183" stroke="#333333" />
<rect x="170" y="50" width="110" height="80" fill="#ffd966" stroke="#333333" />
<rect x="320" y="50" width="110" height="80" fill="#9dc3e6" stroke="#333333" />
<rect x="470" y="50" width="110" height="80" fill="#9dc3e6" stroke="#333333" />
<rect x="620" y="50" width="110" height="80" fill="#c5e0b4" stroke="#333333" />
<rect x="770" y="50" width="110" height="80" fill="#d9d9d9" stroke="#333333" />
<text x="75" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Field</text>
<text x="75" y="103" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Sensors, PLCs</text>
<text x="225" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Edge</text>
<text x="225" y="103" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Gateway, broker</text>
<text x="375" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Ingress</text>
<text x="375" y="103" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Cloud broker</text>
<text x="525" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Routing</text>
<text x="525" y="103" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Rules, stream</text>
<text x="675" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Storage</text>
<text x="675" y="103" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Hot, warm, cold</text>
<text x="825" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Consume</text>
<text x="825" y="103" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Apps, ML</text>
<line x1="130" y1="90" x2="170" y2="90" stroke="#333333" stroke-width="2" />
<line x1="280" y1="90" x2="320" y2="90" stroke="#333333" stroke-width="2" />
<line x1="430" y1="90" x2="470" y2="90" stroke="#333333" stroke-width="2" />
<line x1="580" y1="90" x2="620" y2="90" stroke="#333333" stroke-width="2" />
<line x1="730" y1="90" x2="770" y2="90" stroke="#333333" stroke-width="2" />
<rect x="20" y="160" width="860" height="30" fill="#fbe5d6" stroke="#333333" />
<text x="450" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Security: per-device identity, mTLS, least-privilege topic policy, certificate rotation</text>
<rect x="20" y="200" width="860" height="30" fill="#e2f0d9" stroke="#333333" />
<text x="450" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Reliability: store-and-forward, retries with jitter, idempotent consumers, dead-letter queues</text>
<rect x="20" y="236" width="860" height="26" fill="#deebf7" stroke="#333333" />
<text x="450" y="254" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Observability: ingest lag, connection churn, drop counts, clock skew</text>
</svg>

### Platform Landscape

#### Lifecycle Status of Major Services

Managed IoT services change often, so check the vendor's current documentation before committing to one.

- **AWS IoT Events:** AWS ended support for the service on May 20, 2026, and its console and resources are no longer accessible. Event-detection logic that lived there must now run in stream processing or application code. [amazon](https://aws.amazon.com/iot-events/?nc2=type_a)
- **Azure IoT Central:** the reporting conflicts. The Register reported that an Azure console notice said IoT Central would be retired on March 31, 2027. However, Techzine reported that Microsoft denied this and that the notice was incorrect. Status is [Unverified]. Confirm on Microsoft Learn before relying on it. [slashdot](https://tech.slashdot.org/story/24/02/16/2128205)[techzine](https://www.techzine.eu/news/infrastructure/116658/is-microsoft-killing-off-azure-iot-central/)
- **Google Cloud IoT Core:** Google Cloud ended its IoT Core service. Google-based architectures now typically pair a third-party or self-hosted MQTT broker with Pub/Sub [Inference]. [techzine](https://www.techzine.eu/news/infrastructure/116658/is-microsoft-killing-off-azure-iot-central/)

#### Capability Map

| Capability | AWS | Azure | Open-source and vendor-neutral |
| --- | --- | --- | --- |
| Device identity and registry | IoT Core registry, fleet provisioning | IoT Hub identity registry, Device Provisioning Service | Vault or step-ca with a custom registry |
| Cloud MQTT ingress | IoT Core message broker | IoT Hub MQTT endpoint, Event Grid MQTT broker | EMQX, HiveMQ, VerneMQ, Mosquitto |
| Routing and rules | IoT Core Rules Engine | IoT Hub message routing, Event Grid routing | Kafka Connect, Apache NiFi, Benthos/Redpanda Connect |
| Stream backbone | Kinesis Data Streams, MSK | Event Hubs (Kafka-compatible endpoint) | Apache Kafka, Redpanda, NATS JetStream |
| Device state or twin | Device Shadow, IoT Device Management | Device twins, Azure Digital Twins | Custom, Eclipse Ditto |
| Edge runtime | IoT Greengrass | IoT Edge, Azure IoT Operations | K3s with Mosquitto/EMQX, Node-RED |
| Industrial asset modeling | IoT SiteWise | Azure IoT Operations with Fabric | Unified Namespace on an MQTT broker |
| Fleet and OTA | IoT Jobs | IoT Hub automatic device management | Mender, RAUC, SWUpdate |

#### Azure IoT Operations

Azure IoT Operations includes an edge-native MQTT broker and integrates natively with Azure Event Hubs, the Event Grid MQTT broker, and Microsoft Fabric. Its data flows move and transform messages between endpoints. Endpoint types include MQTT, Kafka (including Event Hubs), Data Lake, Fabric OneLake, and Azure Data Explorer. The built-in local MQTT broker must be at least one endpoint in every data flow, and the storage and analytics destinations require a schema reference. The documentation also states a maximum supported offline duration of 72 hours, which is version-dependent [Verify against the release you deploy]. [overview iot operations +2](https://learn.microsoft.com/en-us/azure/iot-operations/overview-iot-operations)

#### AWS IoT Core Specifics

- **Message payload limit:** an AWS blog states the maximum MQTT payload was 128 KB at the time of writing, that larger publish and connect requests are rejected, and that readers should check current limits. For larger objects, the blog describes storing the payload in S3 through a pre-signed URL generated by a rule-invoked Lambda function, or chunking the message on the device. [amazon](https://aws.amazon.com/blogs/iot/securely-ingesting-large-sized-payloads-from-iot-devices-to-the-aws-cloud/)[amazon](https://aws.amazon.com/blogs/iot/securely-ingesting-large-sized-payloads-from-iot-devices-to-the-aws-cloud/)
- **Metering:** direct messages are metered in 5 KB increments of payload size, and MQTT 5 properties (user properties, response topic, correlation data, content type) count toward the metered size when present. [amazon](https://aws.amazon.com/id/iot-core/pricing/additional-details/)
- **Basic Ingest:** it sends device data to supported rule actions without messaging charges by removing the publish/subscribe broker from the ingestion path. A rule is invoked by prefixing the normal topic with `$aws/rules/rule_name`, and reserved Basic Ingest topics cannot be subscribed to. Use it when only the rules engine needs the data and no other device must receive it. [amazon](https://docs.aws.amazon.com/fr_fr/iot/latest/developerguide/iot-basic-ingest.html)[amazon](https://docs.aws.amazon.com/de_de/iot/latest/developerguide/iot-basic-ingest.html)
- **Topic design:** topics are limited to 8 segments or 256 characters, and the three-level Basic Ingest prefix does not count toward that limit. Topics beginning with a dollar sign are reserved by the service. [amazon](https://docs.aws.amazon.com/fr_fr/iot/latest/developerguide/iot-basic-ingest.html)[github](https://github.com/AditModi/AWS-WhitePapers-Summary/blob/main/Designing%20MQTT%20Topics%20for%20AWS%20IoT%20Core.md)

### Protocols at the Ingestion Boundary

| Protocol | Transport | Typical Ports | Pattern | Industrial Fit |
| --- | --- | --- | --- | --- |
| MQTT 3.1.1 / 5.0 | TCP + TLS, or WebSocket | 1883 (plain), 8883 (TLS), 443 (WebSocket or ALPN) | Pub/sub, persistent sessions | Default for device-to-cloud and edge-to-cloud |
| AMQP 1.0 | TCP + TLS | 5671 (TLS), 5672 (plain) | Queues and links with credit-based flow control | Enterprise integration; supported by some cloud hubs |
| HTTPS / REST | TCP + TLS | 443 | Request/response | Low-frequency devices, large uploads via pre-signed URLs |
| CoAP | UDP + DTLS | 5683, 5684 | Constrained request/response | Battery and LPWAN devices, usually via a gateway |
| OPC UA client/server | TCP (UA Binary) | 4840 | Read/subscribe/method | Plant-level data collection; terminates at edge |
| OPC UA PubSub | UDP multicast or MQTT/AMQP | Broker-specific | Pub/sub with UADP or JSON encoding | Cloud-bound OPC UA data via a broker |
| Kafka protocol | TCP + TLS | 9092 (plain), 9093 (TLS), by convention | Partitioned log | Gateway-to-stream and stream-to-consumer |

MQTT 5 adds several features that matter for ingestion. Support differs per service and version [Verify per platform]:

- **Shared subscriptions** (`$share/group/topic`) load-balance consumers.
- **Session expiry** and **message expiry** bound how long state and queued messages persist.
- **User properties** carry metadata outside the payload.
- **Request/response properties** support command patterns.
- **Reason codes** give diagnostics on failure.

### Ingestion Patterns

#### Pattern 1: Direct Device-to-Cloud

A smart device (such as a networked drive or sensor with a TLS-capable stack) connects directly to the cloud broker using its own identity.

- **Use when:** devices have native MQTT/HTTPS clients, outbound internet access, and an acceptable security posture.
- **Strengths:** minimal moving parts and per-device identity end to end.
- **Weaknesses:** every device needs credentials, a TLS stack, and a clock. There is no site-local autonomy, so link loss means data loss unless the device buffers. Many legacy field devices cannot do this.

#### Pattern 2: Gateway Aggregation and Protocol Translation

A gateway polls or subscribes to field devices (Modbus, OPC UA, PROFINET via a controller), normalizes the data, and publishes it upstream.

- **Use when:** devices speak non-IP or legacy protocols, or should not hold cloud credentials.
- **Strengths:** one cloud identity per gateway, a single place for tag mapping and unit conversion, and a natural point for local buffering.
- **Weaknesses:** the gateway is a single point of failure and a high-value attack target. Tag-mapping drift becomes a maintenance burden.

#### Pattern 3: Edge Broker with Bridging and Store-and-Forward

A local MQTT broker is the plant's data hub. Producers publish to it, local consumers (HMI, historian, local analytics) subscribe, and a bridge forwards selected topics to the cloud broker with persistent queuing.

- **Use when:** the site must keep working during WAN outages, multiple local consumers need the data, or you want a Unified Namespace (a single hierarchical topic tree describing the enterprise).
- **Strengths:** local autonomy, topic filtering and downsampling before the WAN, one outbound connection per site.
- **Weaknesses:** the edge broker needs sizing, HA, and patching. Bridge configuration errors can create loops or duplicate flows.
- **Example platforms:** Azure IoT Operations (built-in broker and data flows), Greengrass with local MQTT bridging, or open-source brokers with bridge configs.

#### Pattern 4: Cloud Broker plus Rules-Based Routing

The cloud broker authenticates devices and a rules engine evaluates each message, transforms it, and fans out to downstream services (stream, storage, functions, alerts).

- **Use when:** you want serverless routing with little code.
- **Strengths:** declarative routing, per-rule error actions, tight integration with the platform's IAM.
- **Weaknesses:** rules are provider-specific, which raises migration cost. Complex logic belongs in stream processing, not in routing rules. Per-rule and per-action metering can dominate cost at high rates.

#### Pattern 5: Direct-to-Service Ingestion (Broker Bypass)

Devices publish to an ingestion endpoint that feeds the rules engine without fan-out to other MQTT subscribers (for example, Basic Ingest on AWS IoT Core).

- **Use when:** only backend consumers need the data and there is no device-to-device messaging.
- **Strengths:** lower messaging cost and a shorter path.
- **Weaknesses:** no subscriber fan-out at all. Devices cannot subscribe to the ingest topics, so you still need the normal broker path for commands and device-to-device traffic.

#### Pattern 6: Stream Backbone with Fan-Out

All ingress paths land in a partitioned, replayable log (Kafka, Kinesis, Event Hubs). Independent consumer groups handle time-series storage, alerting, enrichment, and archival.

- **Use when:** multiple teams or systems consume the same data, or you need replay for reprocessing and recovery.
- **Strengths:** decoupling, backpressure absorption, replay, and independent scaling of consumers.
- **Weaknesses:** partition-key choice constrains ordering and hot-spotting, and retention costs scale with volume.

#### Pattern 7: Batch and File-Based Ingestion

Large or infrequent data (vibration waveforms, vision images, historian exports, log bundles) is uploaded as objects instead of messages.

A common sub-pattern is the **claim check**. The device publishes a small MQTT message containing a pointer, then uploads the object over HTTPS to object storage using a time-limited pre-signed URL.

- **Use when:** payloads exceed the broker limit or are naturally file-shaped.
- **Weaknesses:** two protocols to secure, and the metadata message and the object can arrive out of order or one can fail. Consumers must tolerate a pointer to an object that does not exist yet.

#### Pattern 8: Command and State Path (Reverse Direction)

Ingestion is half of the story. Cloud-to-device commands, desired configuration, and state reporting need their own topic space and semantics. A device twin or shadow stores the **desired** and **reported** state as JSON documents. The device reconciles the two when it reconnects.

- **Design rule:** commands to physical equipment need acknowledgements, timeouts, expiry (so a stale command is never executed after a long outage), and authorization separate from the telemetry path.

#### Pattern Selection

| Requirement | Prefer |
| --- | --- |
| Legacy field protocols | Gateway aggregation (2), then edge broker (3) |
| Site must survive WAN loss | Edge broker with store-and-forward (3) |
| Many consumers or replay needed | Stream backbone (6) |
| Cost-sensitive high-rate telemetry to AWS only | Broker bypass (5) plus batching |
| Large files or images | Claim check (7) |
| Remote control or configuration | Command/state path (8) |
| Avoid vendor lock-in | Open protocols at every boundary: MQTT or Sparkplug B, Kafka API, Parquet |

### Topic Namespace Design

Topic structure is an API contract. A good namespace supports least-privilege access policies, wildcard routing, and long-term evolution.

**Example**

A hierarchical namespace following an ISA-95-style equipment hierarchy:

```text
<enterprise>/<site>/<area>/<line>/<cell>/<message_type>/<asset_id>
acme/manila/press-shop/line3/cell2/telemetry/press07
acme/manila/press-shop/line3/cell2/events/press07
acme/manila/press-shop/line3/cell2/state/press07
acme/manila/press-shop/line3/cell2/cmd/press07
```

Guidelines:

- Put stable, low-cardinality levels first and the asset identity near the end.
- Do not put values that change per message (timestamps, sequence numbers) in topic names. Use payload fields.
- Keep topics within the platform's depth and length limits.
- Never start application topics with reserved prefixes such as `$`.
- Keep telemetry, events, state, and commands under separate branches so policies can grant publish rights only where needed.
- Prefer **fan-in** at the routing layer. A single wildcard subscription or rule that matches many device topics scales better than one rule or subscription per device.

**Sparkplug B namespace**

```text
spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]
```

Message types include `NBIRTH`, `NDEATH`, `DBIRTH`, `DDEATH`, `NDATA`, `DDATA`, `NCMD`, and `DCMD`. Birth messages announce the full set of metrics, death messages (via MQTT Last Will) mark an edge node as offline, and data messages carry changes. Payloads are Protobuf. Consumers keep state from birth messages, so ingestion must handle rebirth requests and out-of-order births correctly.

### Payload and Schema Design

| Format | Size | Human-Readable | Schema Support | Notes |
| --- | --- | --- | --- | --- |
| JSON | Largest | Yes | Optional (JSON Schema) | Easy for rules engines (SQL over JSON) and debugging |
| CBOR | Smaller | No | Optional | Binary JSON-like data model; fits constrained devices |
| Protobuf | Small | No | Required | Used by Sparkplug B; strong evolution rules |
| Avro | Small | No | Required (schema registry) | Common with Kafka and data lakes |

A robust telemetry envelope looks like this:

```json
{
  "schema": "telemetry.v2",
  "asset_id": "press07",
  "seq": 184223,
  "batch_ts": "2026-10-01T02:15:30.000Z",
  "samples": [
    {"tag": "hyd_pressure_bar", "t": "2026-10-01T02:15:29.200Z", "v": 187.4, "q": 0},
    {"tag": "motor_temp_c",     "t": "2026-10-01T02:15:29.200Z", "v": 61.8,  "q": 0}
  ]
}
```

Design rules:

- **Carry event time from the source**, in UTC, with an explicit quality code (for example, OPC UA style good/uncertain/bad). Ingest time is added by the platform and is not a substitute.
- **Include a monotonically increasing sequence number** per asset or per session. It enables gap detection and deduplication.
- **Version the schema** in the message or the topic, and use additive-only changes where possible.
- **Batch multiple samples per message.** This cuts message counts, metering cost, and per-message overhead.
- **Keep units and engineering semantics out of the topic** and in the schema or asset model.

### Delivery Semantics and Ordering

| MQTT QoS | Guarantee | Mechanism | Cost |
| --- | --- | --- | --- |
| 0 | At most once | Fire and forget | Lowest |
| 1 | At least once | PUBLISH then PUBACK; duplicates possible on retry | Moderate |
| 2 | Exactly once between two hops | PUBLISH, PUBREC, PUBREL, PUBCOMP | Highest; not supported by every cloud broker |

Cloud brokers commonly cap support at QoS 1 (AWS IoT Core and the Azure IoT Hub MQTT endpoint do not offer QoS 2) [Verify against current documentation]. The practical design is therefore **QoS 1 plus idempotent consumers**.

```mermaid
sequenceDiagram
    participant D as Device
    participant B as Broker
    participant C as Consumer
    D->>B: PUBLISH seq 42, QoS 1
    B->>C: Deliver seq 42
    Note over D,B: PUBACK is lost on the link
    D->>B: PUBLISH seq 42 again, DUP flag set
    B->>C: Deliver seq 42 a second time
    C->>C: Upsert by asset, tag and event time
    Note over C: Duplicate is absorbed with no double count
    B-->>D: PUBACK
```

Ordering considerations:

- MQTT preserves order per client session on a single connection, but order can break across retries, bridges, shared subscriptions, and multiple partitions.
- In a partitioned stream, order is preserved only within a partition. Use the asset ID as the partition key so one asset's data stays ordered.
- Analytics should be based on **event time**, with a lateness allowance (watermark) for out-of-order arrivals, not on arrival order.

### Throughput, Latency, and Buffer Sizing

#### Worked Example

**Example**

Assumptions: 2,000 machines, 50 tags each, sampled at 1 Hz, JSON at roughly 44 bytes per sample, with about 200 bytes of envelope.

Values per second:

$$\lambda_{values} = 2000 \times 50 = 100{,}000\ \text{values/s}$$

If each machine batches one second of samples into one message (about 2.2 KB):

$$\lambda_{msg} = 2000\ \text{msg/s}, \qquad B = 2000 \times 2200\ \text{B/s} = 4.4\ \text{MB/s} \approx 35.2\ \text{Mb/s}$$



$$V_{day} = 4.4\ \text{MB/s} \times 86400\ \text{s} \approx 380\ \text{GB/day (raw JSON)}$$

Compression or a binary format can reduce this several-fold, but the factor depends on the data [Inference].

Per-message cost effect (using 5 KB metering increments):

| Strategy | Messages/day | Metered increments/day |
| --- | --- | --- |
| One message per value | 8.64 billion | 8.64 billion (each value is under 5 KB) |
| One message per machine per second | 172.8 million | 172.8 million (2.2 KB rounds up to 1 increment) |
| One message per machine per 5 s (about 11 KB) | 34.56 million | about 103.7 million (3 increments each) |

The general metering form is:

$$N_{inc} = N_{msg} \times \left\lceil \frac{S}{5\ \text{KB}} \right\rceil$$

where $S$ is the message size including topic and any MQTT 5 properties that are metered. Batching trades latency (the batch interval) for cost and overhead. Choose the interval from the freshness requirement of the slowest-tolerant consumer.

#### Queueing and Lag

Little's law relates the average number in a system $L$ to the arrival rate $\lambda$ and the average time in system $W$:

$$L = \lambda W$$

With $\lambda = 2000$ msg/s and a consumer lag of $W = 5$ s, about $L = 10{,}000$ messages are waiting. Alert on sustained growth in lag, not on a single spike.

#### Edge Buffer Sizing

The disk needed for store-and-forward is:

$$B_{buf} = r \times T_{outage} \times (1 + o)$$

where $r$ is the per-gateway data rate, $T_{outage}$ is the longest outage to survive, and $o$ is storage overhead (indexes, metadata).

**Example**

At 2.2 KB/s per machine and a 4-hour outage (14,400 s), one machine produces 31.68 MB. A gateway serving 20 machines needs about 633.6 MB before overhead. Add overhead and headroom, and define a drop policy for when the buffer fills (for example, drop oldest low-priority data first, never drop alarms).

#### Stream Partition Sizing

A common rule is that the partition count $P$ must satisfy both producer and consumer throughput:

$$P \ge \max\left(\frac{T_{target}}{p_{prod}}, \frac{T_{target}}{p_{cons}}\right)$$

where $T_{target}$ is the required throughput and $p_{prod}$, $p_{cons}$ are measured per-partition producer and consumer throughput. Measure on your own hardware and payloads.

### Reliability Engineering

#### Reconnect and Retry

After an outage, thousands of devices reconnecting at once can overload a broker or its authentication path (a reconnect storm). Use exponential backoff with **full jitter**:

$$t_{sleep} = U\left(0,\ \min\left(t_{cap},\ t_{base} \cdot 2^{n}\right)\right)$$

where $n$ is the attempt number, $t_{base}$ is the initial delay (for example, 1 s), $t_{cap}$ is the maximum delay (for example, 5 min), and $U(a, b)$ is a uniform random draw.

#### Loss and Failure Handling

| Failure | Mitigation |
| --- | --- |
| WAN outage | Persistent queue at the edge, bounded size, replay on reconnect with rate limiting |
| Broker restart | Persistent sessions (clean start false), client auto-reconnect |
| Poison message (bad schema) | Route to a dead-letter queue with the original bytes, error reason, and source topic |
| Consumer crash | Commit stream offsets only after the downstream write succeeds |
| Duplicate delivery | Idempotent writes keyed on `(asset, tag, event_time)` or sequence number |
| Clock drift or reset | Reject or flag implausible timestamps; record both source and ingest time |
| Hot partition | Re-key by a higher-cardinality field if one asset dominates |

#### Replay

A durable stream plus object-storage archive allows reprocessing after a bug fix or schema change. Keep the raw immutable data and treat processed tables as derived and rebuildable.

### Security Model

- **Per-device identity:** each device or gateway has its own X.509 certificate or equivalent credential. Shared credentials make revocation impossible without a fleet-wide outage.
- **Mutual TLS** (TLS 1.2 or later) for broker connections. Verify the server certificate chain and name on the device side.
- **Least-privilege authorization:** policies grant publish only to the device's own topic branch and subscribe only to its own command topic. Use policy variables (such as client ID or certificate attributes) instead of one policy per device where the platform allows.
- **Provisioning:** use just-in-time or fleet provisioning with a short-lived claim credential, then replace it with a unique device certificate. Plan certificate rotation before certificates expire.
- **Network zoning:** under the IEC 62443 zones-and-conduits model and the Purdue reference model, OT devices should not accept inbound internet connections. The gateway or edge broker in the industrial DMZ makes **outbound-only** connections to the cloud.
- **Secrets and keys:** store private keys in a TPM, secure element, or HSM where available.
- **Payload integrity and authenticity** at the application layer is optional when TLS protects every hop. It becomes important when messages cross intermediaries (bridges, third-party brokers).
- **Command safety:** authorize, authenticate, and expire commands. Never allow a telemetry credential to publish to command topics.

### Reference Implementations

#### Device or Gateway Publisher (Python, MQTT 5)

The API below follows paho-mqtt 2.x. Callback signatures and constructor arguments differ in 1.x, so verify against the installed version.

```python
import json, time, uuid
import paho.mqtt.client as mqtt

BROKER = "broker.example.com"
PORT = 8883
ASSET = "press07"
TOPIC = f"acme/manila/press-shop/line3/cell2/telemetry/{ASSET}"

seq = 0

def on_connect(client, userdata, flags, reason_code, properties):
    print("connected:", reason_code)

def on_disconnect(client, userdata, flags, reason_code, properties):
    print("disconnected:", reason_code)  # auto-reconnect is handled by loop_start()

client = mqtt.Client(
    mqtt.CallbackAPIVersion.VERSION2,
    client_id=f"{ASSET}-{uuid.uuid4().hex[:6]}",
    protocol=mqtt.MQTTv5,
)
client.tls_set(
    ca_certs="root-ca.pem",
    certfile="device.crt",
    keyfile="device.key",
)
client.on_connect = on_connect
client.on_disconnect = on_disconnect
client.max_queued_messages_set(10_000)       # bounded in-memory queue while offline
client.reconnect_delay_set(min_delay=1, max_delay=300)

client.connect(BROKER, PORT, keepalive=60)
client.loop_start()

while True:
    seq += 1
    payload = {
        "schema": "telemetry.v2",
        "asset_id": ASSET,
        "seq": seq,
        "batch_ts": time.strftime("%Y-%m-%dT%H:%M:%S.000Z", time.gmtime()),
        "samples": [
            {"tag": "hyd_pressure_bar", "v": 187.4, "q": 0},
            {"tag": "motor_temp_c", "v": 61.8, "q": 0},
        ],
    }
    info = client.publish(TOPIC, json.dumps(payload), qos=1)
    time.sleep(1.0)
```

This in-memory queue does not survive a process restart. A gateway that must survive restarts should persist to disk (an embedded database or an edge broker with persistence).

#### AWS IoT Rule with Broker Bypass

```json
{
  "sql": "SELECT *, topic(3) AS asset_id, timestamp() AS ingest_ts_ms FROM 'acme/+/+/+/+/telemetry/+'",
  "awsIotSqlVersion": "2016-03-23",
  "ruleDisabled": false,
  "actions": [
    {
      "kinesis": {
        "roleArn": "arn:aws:iam::123456789012:role/iot-to-kinesis",
        "streamName": "plant-telemetry",
        "partitionKey": "${topic(3)}"
      }
    }
  ],
  "errorAction": {
    "s3": {
      "roleArn": "arn:aws:iam::123456789012:role/iot-error-to-s3",
      "bucketName": "plant-telemetry-dlq",
      "key": "errors/${timestamp()}"
    }
  }
}
```

With Basic Ingest, the device publishes to the rule's reserved prefix followed by the normal topic:

```text
$aws/rules/telemetry_to_kinesis/acme/manila/press-shop/line3/cell2/telemetry/press07
```

The device's policy must allow publishing to `$aws/rules/*`. Because the prefix is not visible to the `topic()` function, topic indexes count from the first segment after it. Field names and the exact interaction between the rule's `FROM` clause and Basic Ingest invocations should be checked against current documentation before use [Verify].

#### Azure IoT Operations Data Flow (Representative)

The manifest below shows the shape of a data flow that forwards edge MQTT topics to Event Hubs through a Kafka endpoint. API version and field names change between releases [Unverified for the current release]. Generate the real schema from the documentation or the operations experience UI.

```yaml
apiVersion: connectivity.iotoperations.azure.com/v1
kind: Dataflow
metadata:
  name: telemetry-to-eventhubs
  namespace: azure-iot-operations
spec:
  profileRef: default
  mode: Enabled
  operations:
    - operationType: Source
      sourceSettings:
        endpointRef: default            # the built-in local MQTT broker endpoint
        dataSources:
          - "acme/manila/press-shop/+/+/telemetry/+"
    - operationType: Destination
      destinationSettings:
        endpointRef: eventhubs-endpoint # a Kafka-type endpoint pointing at Event Hubs
        dataDestination: plant-telemetry
```

#### Idempotent Consumer (PostgreSQL / TimescaleDB-Style)

```sql
CREATE TABLE telemetry (
    asset_id   text             NOT NULL,
    tag        text             NOT NULL,
    event_ts   timestamptz      NOT NULL,
    value      double precision,
    quality    smallint         NOT NULL DEFAULT 0,
    ingest_ts  timestamptz      NOT NULL DEFAULT now(),
    PRIMARY KEY (asset_id, tag, event_ts)
);

-- Duplicate deliveries are absorbed by the primary key
INSERT INTO telemetry (asset_id, tag, event_ts, value, quality)
VALUES ($1, $2, $3, $4, $5)
ON CONFLICT (asset_id, tag, event_ts) DO NOTHING;
```

If the table is converted to a TimescaleDB hypertable, unique indexes must include the partitioning time column, which this key does.

```python
# Consume, write, then commit the offset (at-least-once with idempotent sink)
from confluent_kafka import Consumer
import json

c = Consumer({
    "bootstrap.servers": "kafka:9092",
    "group.id": "tsdb-writer",
    "enable.auto.commit": False,
    "auto.offset.reset": "earliest",
})
c.subscribe(["plant-telemetry"])

while True:
    msg = c.poll(1.0)
    if msg is None or msg.error():
        continue
    try:
        doc = json.loads(msg.value())
        # write_batch(doc) performs the INSERT ... ON CONFLICT DO NOTHING
        write_batch(doc)
        c.commit(message=msg, asynchronous=False)
    except Exception as exc:
        send_to_dlq(msg, str(exc))      # preserve original bytes and error reason
        c.commit(message=msg, asynchronous=False)
```

**Output**

Expected behavior for a duplicated delivery of one sample:

```text
INSERT 0 1    -- first delivery inserts the row
INSERT 0 0    -- second delivery conflicts on the primary key and is ignored
```

### Storage Tiering and Data Modeling

| Tier | Purpose | Typical Technology | Retention |
| --- | --- | --- | --- |
| Hot | Dashboards, alarms, last-value queries | Time-series database, in-memory cache | Days to weeks |
| Warm | Recent analytics, aggregates | Time-series database with downsampled rollups, columnar store | Weeks to months |
| Cold | Long-term history, ML training, audit | Object storage in Parquet, partitioned by date and site | Years |

Practices:

- Store raw data once, in an open columnar format, and derive rollups (1 min, 1 h) by scheduled jobs or continuous aggregates.
- Partition cold data by date plus a low-cardinality key (site or line) to avoid many tiny files. Compact small files periodically.
- Keep an **asset model** (hierarchy, tag metadata, engineering units, limits) separate from the telemetry so tag renames and equipment changes do not require rewriting history.
- Keep last-value or "current state" in a separate fast store for dashboards and APIs.

### Cost and Operations

- Cost drivers are typically connection time or count, message count and size, rule evaluations and actions, stream shard or throughput units, storage, and egress. Check current price lists.
- Reduce cost by batching, deadband and change-on-delta publishing for slowly changing tags, edge filtering, compression, and avoiding per-device rules.
- Monitor: connected-device count, connection churn, publish success and failure rates, throttling and authorization errors, rule error counts, stream iterator age or consumer lag, DLQ depth, edge buffer fill, and clock skew between source and ingest timestamps.
- Test failure paths deliberately: cut the WAN link, restart the broker, send malformed payloads, rotate a certificate, and replay a day of data.

### Common Pitfalls

- **Treating a managed service as permanent.** Services get retired or frozen to new customers. Isolate vendor-specific logic behind your own interfaces and keep data in open formats.
- **Per-value messages.** Publishing every tag in its own message multiplies cost and load.
- **Trusting arrival time.** Without source timestamps, late and replayed data corrupt trends.
- **Missing idempotency.** QoS 1 retries and consumer restarts create duplicates.
- **Shared credentials.** One leaked secret compromises the whole fleet.
- **Unbounded edge buffers.** A long outage fills the disk and crashes the gateway.
- **Stale commands.** A control command delivered hours later after a reconnect can be dangerous. Use message expiry and application-level validity windows.
- **Topic sprawl.** Ad hoc topic names make authorization and routing unmanageable.
- **Rules engine as application server.** Keep rules simple. Move heavy logic to stream processing.
- **No replay path.** Without a durable stream or raw archive, a processing bug means permanent data loss.

### Verification Notes

Confirm these against current vendor documentation before relying on them in a design:

- Whether Azure IoT Central is being retired. Reporting is conflicting, as noted above.
- The exact retirement date of Google Cloud IoT Core and the current lifecycle status of AWS IoT Analytics and managed time-series services.
- Current AWS IoT Core limits (payload size, topic depth, QoS support, supported ports and ALPN settings) and how a rule's `FROM` clause behaves under Basic Ingest.
- Azure IoT Operations release status, custom resource schemas, and the supported offline duration for your release.
- MQTT 5 feature support (shared subscriptions, session and message expiry, user properties) for each service and version you plan to use.
- paho-mqtt API differences between major versions.

**Key Points**

- Build around open protocols (MQTT or Sparkplug B, OPC UA, Kafka API, Parquet) so the cloud vendor can be replaced.
- Use an edge broker or gateway for protocol translation, filtering, and store-and-forward. Make connections outbound-only through an industrial DMZ.
- Land everything in a durable, replayable stream, then fan out to hot, warm, and cold storage.
- Assume at-least-once delivery. Make writes idempotent with source timestamps and sequence numbers.
- Batch to control cost, size buffers from the outage duration, and use jittered backoff to avoid reconnect storms.
- Give every device its own identity and least-privilege topic permissions, and treat command paths separately from telemetry.

**Conclusion**

Cloud IoT ingestion succeeds when the architecture assumes failure: links drop, messages repeat, clocks drift, and vendor services change. A layered design with edge autonomy, authenticated and well-structured topics, a replayable stream, idempotent consumers, and tiered storage gives the same robust behavior across AWS, Azure, or self-hosted platforms.

**Related Topics**

- MQTT 5.0 features, shared subscriptions, and broker clustering
- Sparkplug B state management and Unified Namespace design
- OPC UA PubSub over MQTT and OPC UA companion specifications
- Edge computing runtimes and containerized edge deployments
- Kafka and stream-processing patterns for time-series data
- Time-series database design, downsampling, and retention
- IEC 62443 zones and conduits for cloud-connected OT
- Device provisioning, certificate lifecycle, and OTA update pipelines
- Digital twins and industrial asset modeling
- Network calculus and latency budgeting for edge-to-cloud paths
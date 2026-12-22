## Industrial IoT Platform Architectures


### Introduction

An **Industrial IoT (IIoT) platform** is the set of capabilities that connects industrial assets (robots, PLCs, drives, sensors, vision systems), moves and stores their data with context, and exposes that data to applications and services under security and governance controls. In a robotics and automation setting, the platform sits above the real-time control layer. It does not replace it.

IIoT differs from consumer or enterprise IoT in several ways that shape the architecture:

- **Long asset lifetimes** (15 to 30 years), so brownfield equipment with legacy protocols must be integrated.
- **Determinism and safety**: control loops and safety functions stay on dedicated real-time networks and controllers. The platform observes and advises, and acts only through governed paths.
- **Intermittent connectivity**: plants must keep operating when the uplink fails, so the architecture must tolerate disconnection.
- **OT/IT ownership split**: operational technology (OT) teams own uptime and safety, while IT teams own security policy and data platforms. The architecture must give both a workable boundary.
- **Semantics matter**: a raw tag such as `DB12.DBD4` is useless without asset context, units, and quality information.

**Key Points**

- A platform is a layered system: asset connectivity, edge runtime, messaging and ingestion, data storage, services (asset model, analytics, twins), and applications, plus cross-cutting security, device management, observability, and governance.
- The **edge** is the architectural pivot. It handles protocol translation, buffering, local decisions, and the OT/IT security boundary.
- A **unified namespace (UNS)** built on a broker and a consistent topic and payload convention reduces point-to-point integration.
- Separate **control**, **telemetry**, and **description** planes. High-rate control stays on the real-time network, telemetry flows through messaging, and identity and semantics live in asset models.
- Most platform failures come from missing context, inconsistent naming, absent buffering, weak identity management, or unclear data ownership rather than from the choice of database.
- Product names, service features, specification numbers, and limits change often. Verify them against current documentation before committing to a design.

### Reference Architectures and Standards

| Model / standard | Source | Emphasis | Practical use |
| --- | --- | --- | --- |
| IIRA (Industrial Internet Reference Architecture) | Industrial Internet Consortium, now the Industry IoT Consortium [Unverified: current organizational affiliation] | Viewpoints (business, usage, functional, implementation) and a three-tier deployment pattern | Structuring stakeholder concerns and tier placement |
| RAMI 4.0 (DIN SPEC 91345) | Plattform Industrie 4.0 | Three axes: architecture layers, life cycle and value stream, hierarchy levels | Mapping assets, standards, and responsibilities |
| ISA-95 / IEC 62264 | ISA / IEC | Functional hierarchy and object models for enterprise-control integration | Asset hierarchy, MES/ERP data exchange, topic naming |
| ISO/IEC 30141 | ISO / IEC | General IoT reference architecture | Vocabulary and domain model |
| NAMUR Open Architecture (NOA) | NAMUR | Monitoring and optimization on a separate path from core automation | Safe read-mostly data extraction from control systems |
| IEC 62443 | IEC | Industrial cybersecurity, zones and conduits | Network segmentation and security levels |
| OPC UA (IEC 62541) | IEC / OPC Foundation | Information modeling, client/server, PubSub, security | Semantic access to controllers and machines |
| Sparkplug (published as ISO/IEC 20237) [Unverified: edition] | Eclipse Foundation | Topic, payload, and state conventions on MQTT | Interoperable MQTT in SCADA-style systems |
| Asset Administration Shell (IEC 63278) | IEC / IDTA | Standardized asset description (identity, submodels, semantics) | Asset metadata and lifecycle information |

#### Three-Tier View (IIRA)

- **Edge tier:** collects data from assets over a proximity network and may host local analytics and control assist.
- **Platform tier:** aggregates, processes, and manages data and devices, reached over an access network.
- **Enterprise tier:** hosts business and decision-support applications, reached over a service network.

#### Purdue Model and the IIoT Mapping

The Purdue (ISA-95 derived) model arranges industrial systems in levels with strictly controlled communication between them. IIoT platforms preserve the segmentation but create controlled, mostly outbound paths through a demilitarized zone (DMZ).

| Level | Typical content | IIoT role |
| --- | --- | --- |
| 0 | Sensors, actuators, robot axes | Data sources |
| 1 | PLCs, robot controllers, drives | OPC UA servers, controller APIs, fieldbus masters |
| 2 | HMI, SCADA, cell supervisors | Edge gateway, local broker, local dashboards |
| 3 | MES, historian, site operations | Site platform and unified namespace broker |
| 3.5 (DMZ) | Replication servers, brokers, jump hosts | Bridge to enterprise and cloud |
| 4 and 5 | ERP, business systems, cloud | Enterprise and cloud platform tier |

### Layered Platform Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 830 500" width="830" height="500" font-family="Arial, Helvetica, sans-serif">
<title>IIoT Platform Layered Architecture (svg_diagram)</title>
<rect width="830" height="500" fill="#ffffff" />
<text x="415" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">IIoT Platform Layered Architecture (svg_diagram)</text>
<rect x="20" y="46" width="570" height="64" rx="6" fill="#e8f0fe" stroke="#555555" />
<text x="305" y="71" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Applications and Consumers</text>
<text x="305" y="92" text-anchor="middle" font-size="11" fill="#111111">MES, ERP, dashboards, maintenance tools, fleet management, partner APIs</text>
<rect x="20" y="118" width="570" height="64" rx="6" fill="#d2e3fc" stroke="#555555" />
<text x="305" y="143" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Platform Services</text>
<text x="305" y="164" text-anchor="middle" font-size="11" fill="#111111">asset model and twin, analytics and ML, rules and events, API gateway</text>
<rect x="20" y="190" width="570" height="64" rx="6" fill="#b6d4fa" stroke="#555555" />
<text x="305" y="215" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Data Platform</text>
<text x="305" y="236" text-anchor="middle" font-size="11" fill="#111111">stream processing, time series store, lakehouse, relational and graph stores</text>
<rect x="20" y="262" width="570" height="64" rx="6" fill="#fde7c8" stroke="#555555" />
<text x="305" y="287" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Messaging and Ingestion</text>
<text x="305" y="308" text-anchor="middle" font-size="11" fill="#111111">MQTT and Kafka brokers, bridges, schema registry, protocol adapters</text>
<rect x="20" y="334" width="570" height="64" rx="6" fill="#f9cf9a" stroke="#555555" />
<text x="305" y="359" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Edge</text>
<text x="305" y="380" text-anchor="middle" font-size="11" fill="#111111">gateway runtime, protocol drivers, local broker, buffer, local analytics</text>
<rect x="20" y="406" width="570" height="64" rx="6" fill="#e0e0e0" stroke="#555555" />
<text x="305" y="431" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Assets and Controllers</text>
<text x="305" y="452" text-anchor="middle" font-size="11" fill="#111111">robots, PLCs, drives, sensors, vision, safety devices (real-time control network)</text>
<rect x="610" y="46" width="200" height="424" rx="8" fill="#f3e5f5" stroke="#555555" />
<text x="710" y="68" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Cross-cutting concerns</text>
<rect x="622" y="82" width="176" height="86" rx="6" fill="#ffffff" stroke="#777777" />
<text x="710" y="104" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Security and identity</text>
<text x="710" y="124" text-anchor="middle" font-size="11" fill="#111111">PKI, mutual TLS,</text>
<text x="710" y="142" text-anchor="middle" font-size="11" fill="#111111">RBAC/ABAC, IEC 62443 zones</text>
<rect x="622" y="176" width="176" height="86" rx="6" fill="#ffffff" stroke="#777777" />
<text x="710" y="198" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Device management</text>
<text x="710" y="218" text-anchor="middle" font-size="11" fill="#111111">provisioning, configuration,</text>
<text x="710" y="236" text-anchor="middle" font-size="11" fill="#111111">OTA updates, fleet health</text>
<rect x="622" y="270" width="176" height="86" rx="6" fill="#ffffff" stroke="#777777" />
<text x="710" y="292" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Observability</text>
<text x="710" y="312" text-anchor="middle" font-size="11" fill="#111111">metrics, logs, traces,</text>
<text x="710" y="330" text-anchor="middle" font-size="11" fill="#111111">data freshness and quality</text>
<rect x="622" y="364" width="176" height="86" rx="6" fill="#ffffff" stroke="#777777" />
<text x="710" y="386" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Governance</text>
<text x="710" y="406" text-anchor="middle" font-size="11" fill="#111111">catalog, lineage, retention,</text>
<text x="710" y="424" text-anchor="middle" font-size="11" fill="#111111">data ownership and contracts</text>
<text x="305" y="490" text-anchor="middle" font-size="11" fill="#111111">Telemetry flows upward; governed, authorized commands flow downward</text>
</svg>

| Layer | Responsibilities | Typical technologies |
| --- | --- | --- |
| Assets and controllers | Produce data, execute control, enforce safety | Robot controllers, PLCs, drives, smart sensors |
| Edge | Protocol translation, timestamping, buffering, filtering, local analytics, security boundary | Industrial PC or gateway, containers, OPC UA clients, local MQTT broker |
| Messaging and ingestion | Decouple producers from consumers, route, replicate | MQTT brokers, Kafka, NATS, AMQP brokers, schema registry |
| Data platform | Persist and query streams and history, derive aggregates | Time series databases, historians, object storage with Parquet/Iceberg/Delta, relational and graph stores |
| Platform services | Asset registry and model, digital twins, rules, analytics and ML, API gateway | Asset administration shells, rules engines, ML serving, workflow engines |
| Applications | Human and system interfaces | Dashboards, MES, CMMS, fleet management, BI |

### Edge Tier

#### Functions

1. **Southbound connectivity:** speak the protocols of controllers and devices (OPC UA, vendor APIs, Modbus, EtherNet/IP, PROFINET, ROS 2).
2. **Normalization:** convert to a common payload schema, units, and timestamp convention.
3. **Timestamping:** record the *source* time (from the device, or taken at the earliest point possible) separately from edge and ingest time.
4. **Store-and-forward:** buffer during uplink loss and replay in order.
5. **Data reduction:** deadband filtering, aggregation, feature extraction.
6. **Local services:** dashboards, alarms, inference, rules that must work offline.
7. **Security boundary:** terminate TLS, authenticate, apply outbound-only connection policy, host the local identity.
8. **Management agent:** receive configuration and software updates.

#### Edge Orchestration Options

| Option | Characteristics | Fit |
| --- | --- | --- |
| Docker Compose on an industrial PC | Simple, easy to debug, little orchestration | Single gateway per cell, small fleets |
| K3s or similar lightweight Kubernetes | Declarative deployment, rolling updates, GitOps possible | Sites with several nodes, teams with Kubernetes skills |
| Cloud-managed edge runtimes (for example AWS IoT Greengrass, Azure IoT Operations on Arc-enabled Kubernetes) | Integrated deployment and identity with a cloud platform | Cloud-centric strategies [Unverified: current feature sets] |
| Vendor industrial edge platforms (for example Siemens Industrial Edge) | App catalogs, vendor-supported device management | Vendor-aligned plants |
| Purpose-built IoT OS and update stacks (RAUC, Mender, SWUpdate, balena) | Robust image-based update and rollback | Embedded gateways at scale |

#### Edge or Cloud Placement

```mermaid
flowchart TD
    A[Workload or data item] --> B{Needs response under 100 ms or must keep working offline}
    B -- Yes --> C[Run at the edge]
    B -- No --> D{Data must stay on site by policy or contract}
    D -- Yes --> E[Process on the site platform]
    D -- No --> F{Raw volume too high to ship}
    F -- Yes --> G[Reduce at edge then send features or aggregates]
    F -- No --> H{Needs data from many sites or heavy model training}
    H -- Yes --> I[Run in the central cloud]
    H -- No --> J[Run where operations staff can maintain it]
```

An end-to-end latency budget for any cloud-involved decision is:

$$L_{\text{total}} = L_{\text{sense}} + L_{\text{edge}} + L_{\text{net}} + L_{\text{broker}} + L_{\text{compute}} + L_{\text{return}}$$

The network and broker terms are variable and are not bounded unless the path is engineered for it. Decisions with hard deadlines should not depend on them.

#### Report-by-Exception (Deadband)

A sample $x_t$ is sent only if it differs from the last sent value $x_{\text{last}}$ by more than a deadband $\delta$, or if a heartbeat interval $T_{hb}$ has elapsed:

$$|x_t - x_{\text{last}}| > \delta \;\;\lor\;\; t - t_{\text{last}} \ge T_{hb}$$

The reduction ratio is $\rho = 1 - N_{\text{sent}} / N_{\text{sampled}}$. The heartbeat distinguishes a stable signal from a dead connection, and the deadband must be small relative to the accuracy the consumer needs.

#### Store-and-Forward Behavior

```mermaid
stateDiagram-v2
    [*] --> Online
    Online --> Buffering : uplink lost
    Buffering --> Draining : uplink restored
    Buffering --> Shedding : buffer above high watermark
    Shedding --> Draining : uplink restored
    Draining --> Online : backlog empty
    Draining --> Buffering : uplink lost again
```

In the `Shedding` state, the connector drops by priority (for example, high-rate diagnostics first, alarms and events last). When the outage is long enough to matter, the sizing is:

$$B = \lambda \, T_{\text{outage}}, \qquad T_{\text{catch}} = \frac{B}{\mu - \lambda} \quad (\mu > \lambda)$$

Here $\lambda$ is the arrival rate of messages, $\mu$ the maximum rate at which the uplink and cloud ingestion can drain them, and $B$ the backlog.

**Example**

With $\lambda = 5000$ msg/s, a 30-minute outage gives $B = 5000 \times 1800 = 9{,}000{,}000$ messages. If the maximum drain rate is $\mu = 8000$ msg/s, catch-up takes $9{,}000{,}000 / 3000 = 3000$ s (50 minutes). At 200 bytes per message the buffer needs about 1.8 GB of persistent storage. Live data keeps arriving during catch-up, so consumers must handle old and new data interleaved. If $\mu \le \lambda$, the backlog never drains.

### Connectivity and Protocols

| Protocol | Pattern | Strengths | Limits | Typical role |
| --- | --- | --- | --- | --- |
| OPC UA client/server | Sessions, subscriptions, methods | Rich information model, built-in security | Session state, heavier stack | Southbound access to controllers and machines |
| OPC UA PubSub | Publish/subscribe over UDP, Ethernet, or MQTT/AMQP | Semantics with multicast and real-time options | Tooling maturity varies | Machine-to-machine and edge-to-broker |
| MQTT 3.1.1 / 5 | Broker-based publish/subscribe | Lightweight, widely supported, retained messages, last will | No payload semantics | Backbone between edge, site, and cloud |
| Sparkplug (on MQTT) | Convention for topics, payloads, state | Birth/death certificates, defined metric model | MQTT-bound, Protobuf payloads | Interoperable SCADA-style integration |
| AMQP 1.0 | Broker or peer, queues | Reliable queuing, routing | Heavier than MQTT | Enterprise integration |
| Apache Kafka | Distributed commit log | High throughput, replay, ordering per partition | Not for constrained devices | Central streaming backbone |
| HTTP/REST, gRPC | Request/response | Ubiquitous tooling | Polling cost, no native fan-out | Configuration, queries, asset APIs |
| DDS / ROS 2 | Data-centric publish/subscribe | Rich QoS, discovery | LAN-oriented, discovery traffic | Inside a robot or cell |
| Fieldbus and real-time Ethernet (Modbus, PROFINET, EtherNet/IP, EtherCAT) | Cyclic I/O | Determinism | Limited security and semantics | Below the edge gateway |
| CoAP / LwM2M | Constrained request/response | Small footprint | Less common in factories | Battery-powered sensors |

#### MQTT Essentials

*Refresher:* MQTT is a lightweight publish/subscribe protocol in which clients publish messages to hierarchical topics on a broker, and the broker forwards them to clients subscribed to matching topic filters (`+` matches one level, `#` matches the remaining levels).

| Feature | Behavior | Platform guidance |
| --- | --- | --- |
| QoS 0 | At most once | High-rate telemetry where loss is acceptable |
| QoS 1 | At least once, duplicates possible | Default for important telemetry and commands; make consumers idempotent |
| QoS 2 | Exactly once between client and broker (four-step handshake) | Rarely worth the cost at scale; end-to-end exactly-once needs application design |
| Retained message | Broker keeps the last message per topic | Last known state, presence |
| Last Will and Testament (LWT) | Broker publishes a message when a client disconnects ungracefully | Presence and death detection |
| Persistent session | Broker keeps subscriptions and queued QoS 1/2 messages | Offline tolerance for consumers |
| MQTT 5 additions | Session and message expiry, user properties, shared subscriptions (`$share/group/topic`), reason codes, response topic and correlation data | Load-balanced consumers, request/reply, metadata in headers |

#### Sparkplug in Brief

Sparkplug defines the topic namespace `spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]` and a Protobuf payload with typed metrics.

| Message type | Purpose |
| --- | --- |
| `NBIRTH` / `DBIRTH` | Announces an edge node or device and publishes all metrics with current values |
| `NDEATH` / `DDEATH` | Announces loss (NDEATH is registered as the MQTT last will) |
| `NDATA` / `DDATA` | Metric changes (report by exception) |
| `NCMD` / `DCMD` | Commands to an edge node or device |
| `STATE` | Publishes the online status of the primary host application |

A sequence number and a `bdSeq` birth/death sequence let consumers detect missed messages and stale death certificates. Sparkplug fixes the payload and lifecycle conventions, so independent products interoperate. It does not define the asset model beyond metric names and optional templates.

#### Payload Encodings

| Encoding | Size | Schema support | Notes |
| --- | --- | --- | --- |
| JSON | Large | JSON Schema | Easy debugging, widely supported, no native binary or precise types |
| Protobuf | Compact | `.proto` files | Strong typing, forward and backward compatibility with discipline |
| Avro | Compact | Schema registry | Common with Kafka, schema evolution rules built in |
| CBOR / MessagePack | Compact | Optional | Binary JSON-like, good for constrained devices |

Use a self-describing schema identifier in every message, whatever the encoding.

### Messaging and Ingestion

#### Unified Namespace Pattern

A **unified namespace (UNS)** is a single, hierarchically organized, event-driven data space where every system publishes its current state and consumes others', typically implemented with an MQTT broker. It replaces point-to-point integrations with publish/subscribe against a shared naming convention. The hierarchy normally follows ISA-95 levels.

Recommended topic form:



```
<enterprise>/<site>/<area>/<cell>/<asset>/<class>[/<name>]
```

where `<class>` is one of `state`, `telemetry`, `events`, `cmd`, `status`, or `meta`. Example: `acme/site1/assembly/cell3/robot01/state`.

Rules that prevent later pain:

- Use lowercase, no spaces, no wildcard characters, and stable names. Never encode mutable attributes (for example IP addresses) into topics.
- Keep the namespace shallow enough to subscribe usefully and deep enough to carry context.
- Retain `state` and `status` messages. Do not retain high-rate telemetry.
- Put identity and semantics in the payload (`asset_id`, schema URI, units) so that moving an asset does not change its identity.
- Control who can write each subtree with broker ACLs.

```mermaid
flowchart LR
    subgraph CELL[Cell level]
        R1[Robot controller] --> G1[Edge gateway]
        P1[PLC] --> G1
        V1[Vision system] --> G1
    end
    subgraph SITE[Site level]
        G1 --> B1[Site MQTT broker as unified namespace]
        B1 --> H1[Time series store]
        B1 --> M1[MES and local apps]
        B1 --> A1[Stream analytics]
    end
    subgraph ENT[Enterprise and cloud]
        B1 -- outbound bridge --> B2[Enterprise broker or cloud ingestion]
        B2 --> L1[Lakehouse]
        B2 --> W1[Fleet analytics and ML]
        B2 --> E1[ERP and BI]
    end
```

#### Brokers and Streaming Backbones

| Component | Role | Notes |
| --- | --- | --- |
| MQTT broker (Eclipse Mosquitto, EMQX, HiveMQ, VerneMQ) | Edge-to-site and site-to-cloud messaging | Clustering, persistence, and bridging capabilities differ by product and edition. Mosquitto is commonly deployed as a single node per site, while other brokers offer native clustering [Unverified: verify current features] |
| Apache Kafka (or compatible services) | Durable, replayable central stream | Partition by `asset_id` to preserve per-asset ordering; use compacted topics for last-known-value |
| NATS, RabbitMQ | Lightweight messaging, work queues, request/reply | Useful for service-to-service patterns |
| Schema registry | Central schema versions and compatibility rules | Avro, Protobuf, or JSON Schema |
| Stream processor (Flink, Kafka Streams, ksqlDB, cloud equivalents) | Windowing, joins, enrichment, alerting | Use event time, not processing time |

#### Processing Concepts

- **Event time vs processing time:** event time is when the measurement occurred at the source. Processing time is when the system handled it. Windows must use event time, with **watermarks** defining how long to wait for late data.
- **Windows:** tumbling (fixed, non-overlapping), hopping (fixed, overlapping), and session (gap-based, useful for cycles and production runs).
- **Delivery semantics:** brokers typically give at-least-once. Make writes idempotent with a natural key (`asset_id`, `metric`, source timestamp, sequence number).
- **Ordering:** guaranteed only within a partition or topic path. Do not assume global order.
- **Backpressure:** bound queues, apply consumer lag alerts, and define what is dropped first.
- **Architecture styles:** a *lambda* design keeps separate batch and streaming paths. A *kappa* design treats the replayable log as the single source and reprocesses by replay. Replayable logs plus idempotent writes simplify correctness.

Queue sizing follows Little's law, $L = \lambda W$, where $L$ is the mean number of messages in the system, $\lambda$ the arrival rate, and $W$ the mean time in system.

#### Edge Connector Example: OPC UA to MQTT

This connector subscribes to OPC UA data changes and publishes them to a local MQTT broker with TLS, a last will, and an in-memory outbound queue. It is an illustrative skeleton. NodeIds, library versions, and API details vary, and production use needs a persistent buffer (for example SQLite), reconnect logic for the OPC UA session, OPC UA security configuration, and batching.

```python
import asyncio
import json
import time

import paho.mqtt.client as mqtt
from asyncua import Client

OPCUA_URL = "opc.tcp://192.168.10.20:4840"
MQTT_HOST, MQTT_PORT = "localhost", 8883
TOPIC_BASE = "acme/site1/assembly/cell3/robot01"

# Placeholder NodeIds: real ones come from the controller's information model
NODES = {
    "ns=2;s=Robot.Axis1.Position": "axis1_position_rad",
    "ns=2;s=Robot.Axis1.MotorCurrent": "axis1_current_a",
    "ns=2;s=Robot.ProgramState": "program_state",
}


def make_mqtt() -> mqtt.Client:
    c = mqtt.Client(
        mqtt.CallbackAPIVersion.VERSION2,
        client_id="edge-site1-cell3",
        clean_session=False,                 # keep session state for QoS 1 delivery
    )
    c.tls_set(ca_certs="/etc/edge/ca.crt",
              certfile="/etc/edge/client.crt",
              keyfile="/etc/edge/client.key")
    c.will_set(f"{TOPIC_BASE}/status",
               json.dumps({"online": False}), qos=1, retain=True)
    c.max_queued_messages_set(50_000)        # bounded in-memory queue while offline
    c.reconnect_delay_set(min_delay=1, max_delay=30)

    def on_connect(client, userdata, flags, reason_code, properties):
        client.publish(f"{TOPIC_BASE}/status",
                       json.dumps({"online": True}), qos=1, retain=True)

    c.on_connect = on_connect
    c.connect_async(MQTT_HOST, MQTT_PORT, keepalive=30)
    c.loop_start()
    return c


class ChangeHandler:
    def __init__(self, mqtt_client: mqtt.Client, names: dict[str, str]):
        self.mqtt = mqtt_client
        self.names = names

    def datachange_notification(self, node, val, data):
        dv = data.monitored_item.Value
        payload = {
            "metric": self.names.get(node.nodeid.to_string(), node.nodeid.to_string()),
            "value": val,
            "quality": "good" if dv.StatusCode.is_good() else "bad",
            "source_ts": dv.SourceTimestamp.isoformat() if dv.SourceTimestamp else None,
            "edge_ts_ms": time.time_ns() // 1_000_000,
        }
        self.mqtt.publish(f"{TOPIC_BASE}/telemetry",
                          json.dumps(payload, default=str), qos=1)


async def main() -> None:
    mq = make_mqtt()
    async with Client(url=OPCUA_URL) as client:   # add security policy and certificates in production
        sub = await client.create_subscription(500, ChangeHandler(mq, NODES))
        await sub.subscribe_data_change([client.get_node(n) for n in NODES])
        while True:
            await asyncio.sleep(1)


if __name__ == "__main__":
    asyncio.run(main())
```

**Output** (illustrative message on `acme/site1/assembly/cell3/robot01/telemetry`)

```json
{"metric": "axis1_current_a", "value": 1.83, "quality": "good",
 "source_ts": "2026-10-04T08:15:30.125000+00:00", "edge_ts_ms": 1790000130131}
```

#### Mosquitto Bridge and ACL Example

A site broker forwards telemetry outward and accepts only a narrow command subtree inward. Directive names and defaults vary by Mosquitto version, so verify against the documentation for the version in use.

```conf
# /etc/mosquitto/mosquitto.conf (excerpt)
persistence true
persistence_location /var/lib/mosquitto/
max_queued_messages 100000
acl_file /etc/mosquitto/acl

# /etc/mosquitto/conf.d/bridge.conf
connection site1-to-enterprise
address broker.enterprise.example.com:8883
remote_clientid site1-bridge
cleansession false
try_private true
start_type automatic
restart_timeout 5 60
keepalive_interval 30
bridge_cafile /etc/mosquitto/certs/ca.crt
bridge_certfile /etc/mosquitto/certs/bridge.crt
bridge_keyfile /etc/mosquitto/certs/bridge.key
bridge_insecure false

topic acme/site1/# out 1
topic acme/site1/+/+/+/cmd/# in 1
```

```conf
# /etc/mosquitto/acl
user robot01-gw
topic write acme/site1/assembly/cell3/robot01/state
topic write acme/site1/assembly/cell3/robot01/telemetry
topic write acme/site1/assembly/cell3/robot01/events/#
topic write acme/site1/assembly/cell3/robot01/status
topic read  acme/site1/assembly/cell3/robot01/cmd/#

user mes-reader
topic read acme/site1/#
```

### Data Architecture

#### Storage Tiers

| Tier | Contents | Technology | Retention | Query pattern |
| --- | --- | --- | --- | --- |
| Hot | Last known values, recent window | Broker retained messages, in-memory cache, compacted topics | Seconds to hours | Point lookup, live dashboards |
| Warm | Raw and downsampled history | Time series database (TimescaleDB, InfluxDB, QuestDB, ClickHouse) or industrial historian | Weeks to years | Time-range scans, aggregates |
| Cold | Archive, training data, batch analytics | Object storage with Parquet and a table format (Iceberg, Delta, Hudi) | Years | Large scans, ML feature extraction |
| Master data | Asset registry, hierarchy, configuration, work orders | Relational database, graph store | Lifetime of asset | Joins, traversals |

Use continuous aggregates or downsampling policies so that long-range queries read from compact rollups rather than raw data.

#### Relational and Time Series Schema Example

```sql
-- Asset master data
CREATE TABLE asset (
    asset_id    TEXT PRIMARY KEY,
    parent_id   TEXT REFERENCES asset(asset_id),
    asset_type  TEXT NOT NULL,
    site        TEXT,
    area        TEXT,
    cell        TEXT,
    aas_id      TEXT,
    attributes  JSONB
);

-- Telemetry (TimescaleDB-style syntax; verify against the installed version)
CREATE TABLE telemetry (
    time       TIMESTAMPTZ      NOT NULL,   -- source timestamp
    asset_id   TEXT             NOT NULL REFERENCES asset(asset_id),
    metric     TEXT             NOT NULL,
    value_num  DOUBLE PRECISION,
    value_text TEXT,
    quality    SMALLINT         NOT NULL DEFAULT 0,   -- 0 = good by convention
    ingest_ts  TIMESTAMPTZ      NOT NULL DEFAULT now()
);

SELECT create_hypertable('telemetry', 'time', chunk_time_interval => INTERVAL '1 day');

-- Natural key makes at-least-once ingestion idempotent (INSERT ... ON CONFLICT DO NOTHING)
CREATE UNIQUE INDEX ON telemetry (asset_id, metric, time);

ALTER TABLE telemetry SET (
    timescaledb.compress,
    timescaledb.compress_segmentby = 'asset_id, metric'
);
SELECT add_compression_policy('telemetry', INTERVAL '7 days');
SELECT add_retention_policy('telemetry', INTERVAL '2 years');

CREATE MATERIALIZED VIEW telemetry_1min
WITH (timescaledb.continuous) AS
SELECT time_bucket(INTERVAL '1 minute', time) AS bucket,
       asset_id, metric,
       avg(value_num) AS avg_v,
       min(value_num) AS min_v,
       max(value_num) AS max_v,
       count(*)       AS n
FROM telemetry
GROUP BY bucket, asset_id, metric
WITH NO DATA;

SELECT add_continuous_aggregate_policy('telemetry_1min',
    start_offset      => INTERVAL '1 hour',
    end_offset        => INTERVAL '1 minute',
    schedule_interval => INTERVAL '1 minute');
```

Design notes: the compression and retention settings are examples, not recommendations. Compression and columnar-storage option names have changed across TimescaleDB releases [Unverified: check your version]. Never use the ingest time as the primary time axis when source time exists.

#### Sizing Estimates

Raw storage per day for $N$ tags sampled at $f$ Hz with $b$ bytes per stored row:

$$S_{\text{day}} = N \cdot f \cdot b \cdot 86400$$

**Example**

With $N = 2000$ tags, $f = 1$ Hz, and $b = 16$ bytes: $S_{\text{day}} = 2000 \times 1 \times 16 \times 86400 \approx 2.76$ GB/day uncompressed. Assuming a 10:1 compression ratio (workload dependent, not guaranteed), this becomes about 0.28 GB/day, or about 100 GB per year, before indexes and rollups. A deadband that removes 80% of samples reduces this further.

Message volume matters for services billed per message. Messages per 30-day month if every sample is a separate message:

$$N_{\text{msg}} = N \cdot f \cdot 2.592 \times 10^{6}$$

For the same 2000 tags at 1 Hz, that is about $5.18 \times 10^{9}$ messages. Batching 100 tags per message reduces it to about $5.18 \times 10^{7}$. Pricing models vary, so check the provider's current billing rules.

#### Data Quality Dimensions

| Dimension | Check |
| --- | --- |
| Freshness | Age of the newest sample per asset and metric is below the SLO |
| Completeness | Expected samples received per interval, accounting for deadband and heartbeat |
| Validity | Values within physical limits, units correct, enumerations known |
| Consistency | Same metric means the same thing across assets (semantic ID, unit) |
| Uniqueness | No duplicates after at-least-once delivery |
| Quality flag | OPC UA StatusCode or equivalent carried through to storage |

### Asset Modeling and Semantics

Raw tags do not make a platform. An **asset model** gives data identity, hierarchy, units, and meaning.

*Refreshers:* the **Asset Administration Shell (AAS)** is a standardized digital description of an asset, organized into submodels whose elements carry semantic IDs referencing external dictionaries. **OPC UA companion specifications** define standardized information models for machine types (for example, OPC UA for Machinery and OPC UA for Robotics [Unverified: specification numbers such as OPC 40001 and OPC 40010 and their current releases]). **ISA-95** defines the equipment hierarchy (enterprise, site, area, work center/line, work unit/cell).

Practical modeling layers:

| Layer | Content | Source |
| --- | --- | --- |
| Identity | Unique asset ID, serial number, type | Asset registry, AAS |
| Hierarchy | Site → area → cell → asset → component | ISA-95 style model |
| Static attributes | Nameplate, payload, firmware version, calibration date | AAS submodels, CMDB |
| Dynamic variables | State, measurements, counters | Telemetry, mapped by semantic ID |
| Relationships | "mounted on", "feeds", "supervised by" | Graph or relationship tables |
| Semantics | Units, definitions, enumerations | Standard dictionaries (ECLASS, IEC CDD) or a governed internal dictionary |

Guidelines:

- Define metric names once (`axis1_current_a`, not `AX1_I`) and bind controller-specific tags to them in the edge mapping layer.
- Carry the unit in the metric definition, not in the free text of a value.
- Model *types* once and instantiate per asset, so a fleet of identical robots shares the same template.
- Treat asset IDs as immutable even if the asset moves.

### Device Management and Provisioning

#### Device Registry and Desired/Reported State

Platforms track each edge node and device in a **registry** with identity, metadata, and a **twin or shadow**: a document with a *desired* section (what the platform wants) and a *reported* section (what the device says it has). The device applies the delta and reports back.

```json
{
  "asset_id": "gw-site1-cell3",
  "desired": {
    "config_version": 12,
    "publish_interval_ms": 500,
    "deadband": { "axis1_current_a": 0.05 }
  },
  "reported": {
    "config_version": 11,
    "firmware": "2.4.1",
    "uplink": "connected",
    "buffer_fill_pct": 3
  }
}
```

#### Zero-Touch Provisioning

Each device receives a factory identity (for example, an IEEE 802.1AR initial device identifier, IDevID) and exchanges it for an operational credential during onboarding. Enrollment can use EST (RFC 7030) or a device onboarding protocol such as FIDO Device Onboard (FDO).

```mermaid
sequenceDiagram
    participant D as Edge device
    participant P as Provisioning service
    participant C as Certificate authority
    participant R as Device registry
    participant B as Broker
    D->>P: Connect with factory identity certificate over TLS
    P->>P: Verify identity and check ownership allow-list
    P->>C: Request operational certificate for this device
    C-->>P: Signed operational certificate
    P-->>D: Operational certificate and platform endpoints
    P->>R: Create registry entry with metadata and initial desired state
    D->>B: Connect with operational certificate
    B->>B: Map certificate identity to topic permissions
    D->>B: Publish reported state
    B-->>D: Deliver desired configuration
```

#### Updates and Lifecycle

- Use **signed update images** and verify signatures on the device. Prefer **A/B partitions** with automatic rollback on failed health checks.
- Stage rollouts (canary, then waves), with health gates and a kill switch.
- Rotate certificates before expiry, with overlap, and support revocation.
- Record inventory (hardware, firmware, container image digests, SBOM) in the registry.
- Decommission cleanly: revoke credentials, remove ACLs, archive data according to retention policy.

### Analytics, Machine Learning, and Closed-Loop Control

#### Analytics Placement

| Analytics type | Where | Reason |
| --- | --- | --- |
| Threshold alarms, simple rules | Edge | Must work offline and with low latency |
| Feature extraction from high-rate signals | Edge | Reduces data volume dramatically |
| Anomaly detection with a trained baseline | Edge inference, central training | Inference is cheap, training needs history |
| Cross-site benchmarking, fleet learning | Cloud or central | Needs data from many assets |
| Reporting and KPIs | Site or central | Joins production, quality, and maintenance data |

An **MLOps loop** for industrial models: collect labeled data → train and validate → package (for example ONNX or a container) → deploy to edge fleets through the device management channel → monitor drift (input distribution and prediction quality) → retrain. Record model version, training data scope, and validity range with each deployment.

#### Feature Extraction and Data Reduction

For a window of $N$ samples $x_i$ of motor current:

$$\text{RMS} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} x_i^2}, \qquad \text{crest factor} = \frac{\max |x_i|}{\text{RMS}}$$

**Example**

A 6-axis robot sampled at 1 kHz with 4-byte values produces $6 \times 1000 \times 4 = 24{,}000$ B/s of raw current data. Computing four features (RMS, peak, crest factor, one spectral band energy) per axis per second yields $6 \times 4 \times 4 = 96$ B/s, a reduction of 250 times. Keep short raw windows around anomalies for later diagnosis.

#### Edge Anomaly Detector Example (EWMA)

An exponentially weighted moving average (EWMA) control chart detects small sustained shifts. With smoothing factor $\lambda$:

$$z_t = \lambda x_t + (1-\lambda) z_{t-1}$$

In steady state the control limits around the baseline mean $\mu_0$ are:

$$\mu_0 \pm L\,\sigma\sqrt{\frac{\lambda}{2-\lambda}}$$

```python
import math
import random
from dataclasses import dataclass


@dataclass
class EwmaDetector:
    lam: float = 0.2       # smoothing factor
    L: float = 3.0         # width of control limits in sigmas
    warmup: int = 200      # samples used to estimate the baseline (must be > 1)
    n: int = 0
    mean: float = 0.0
    m2: float = 0.0        # Welford accumulator for the baseline variance
    z: float = 0.0

    def update(self, x: float) -> bool:
        self.n += 1
        if self.n <= self.warmup:                  # learn baseline
            d = x - self.mean
            self.mean += d / self.n
            self.m2 += d * (x - self.mean)
            self.z = self.mean
            return False
        sigma = math.sqrt(self.m2 / (self.warmup - 1))
        self.z = self.lam * x + (1 - self.lam) * self.z
        limit = self.L * sigma * math.sqrt(self.lam / (2 - self.lam))
        return abs(self.z - self.mean) > limit


random.seed(7)
det = EwmaDetector(lam=0.2, L=3.0, warmup=200)
for k in range(600):
    # baseline 2.0 A, noise 0.05 A, a 0.15 A shift starting at sample 400
    x = random.gauss(2.0, 0.05) + (0.15 if k >= 400 else 0.0)
    if det.update(x):
        print(f"alarm at sample {k}")
        break
```

**Output** (illustrative; depends on the random seed)



```
alarm at sample 401
```

A false alarm before the shift is possible at any finite $L$. Choose $\lambda$ and $L$ to meet an acceptable false-alarm rate, and validate against real data, because motor current depends on load, temperature, and program phase. Condition the baseline on the operating mode or program step.

#### KPI Computation from Cell Events

OEE (overall equipment effectiveness) combines availability $A$, performance $P$, and quality $Q$:

$$\text{OEE} = A \times P \times Q$$

with $A = t_{\text{run}} / t_{\text{planned}}$, $P = (t_{\text{ideal cycle}} \cdot n_{\text{total}}) / t_{\text{run}}$, and $Q = n_{\text{good}} / n_{\text{total}}$.

**Example**

A shift has 480 min planned time and 48 min downtime, so $t_{\text{run}} = 432$ min and $A = 0.90$. The ideal cycle time is 4.5 s and 5000 parts were made: $4.5 \times 5000 = 22{,}500$ s $= 375$ min, so $P = 375/432 \approx 0.868$. With 4900 good parts, $Q = 0.98$. Then $\text{OEE} \approx 0.90 \times 0.868 \times 0.98 \approx 0.766$ (76.6%). The inputs come from state and counter events, so the quality of OEE depends on a consistent state model (what counts as planned stop, micro-stop, or changeover).

#### Closed-Loop Actions and Write-Back

Analytics results can feed back into operations (parameter updates, maintenance orders, schedule changes). Treat every downward path as a safety-relevant function.

- Keep the platform **out of safety and real-time control loops**. Use it for advisory, supervisory, and scheduling functions.
- Follow the NOA principle of a separate monitoring-and-optimization channel, so that data extraction cannot interfere with core control.
- Model commands as **requests with idempotency keys** that pass validation (allowed range, current state, interlocks), authorization, and logging. The device or controller makes the final accept/reject decision.
- Provide **dry-run or simulation** modes and **human approval** steps for high-impact changes.
- Use a defined state machine for long-running actions so that cancellation and failure are explicit.

```json
{
  "command_id": "6f1c1c1e-5a40-4f5f-8f3d-0c5d2d1f9a11",
  "issued_by": "svc-scheduler",
  "ts": "2026-10-04T08:20:00Z",
  "action": "set_speed_override",
  "params": { "percent": 80 },
  "expires_at": "2026-10-04T08:20:30Z"
}
```

### Deployment Patterns

| Pattern | Description | Typical when |
| --- | --- | --- |
| Plant-owned, on-premises | Platform runs entirely on site | Strict data residency, air-gapped plants, low latency needs |
| Edge plus cloud (hybrid) | Local broker and storage, replication of selected data to cloud | Most manufacturers; offline tolerance plus central analytics |
| Hub-and-spoke multi-site | Site platforms feed a central enterprise platform | Multi-plant companies with common KPIs |
| OEM-hosted fleet platform | Machine builder operates a platform for remote service across customers | Robot or machine OEMs offering monitoring services |
| Federated / data space | Each party keeps its platform and shares selected data under agreed contracts | Supply chains, cross-company traceability |

Considerations for the OEM-hosted model: the customer's gateway **initiates outbound-only connections**, tenants are isolated in identity, storage, and keys, the customer controls which data leaves the plant, and remote access requires explicit, logged, time-limited approval.

Network zones and flow direction:

- Telemetry and events: Level 1/2 → edge → DMZ → enterprise or cloud, always initiated from the inside.
- Commands: authenticated, authorized, narrowly scoped, and mediated by a service in the DMZ or site platform. Do not open inbound paths to controllers.
- High-assurance one-way transfer: data diodes where regulation or risk demands it, at the cost of limited feedback paths.

### Platform Landscape and Build-versus-Buy

Product names, bundles, and service availability change frequently [Unverified: confirm current offerings]. The table groups common choices by archetype.

| Archetype | Examples | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Hyperscaler IoT services | AWS IoT Core, Greengrass, IoT SiteWise; Azure IoT Hub, Azure IoT Operations, Event Hubs, Data Explorer; Google Cloud IoT Core was retired in 2023, so Google-based designs typically combine partner or self-managed brokers with Pub/Sub and BigQuery | Managed scale, integrated analytics, global reach | Lock-in, per-message billing, edge features vary by provider |
| Industrial vendor platforms | Siemens Industrial Edge and Insights Hub (formerly MindSphere), PTC ThingWorx and Kepware, AVEVA CONNECT and PI System, Rockwell FactoryTalk, Schneider EcoStruxure, Hitachi Lumada | Domain tooling, vendor-supported connectors and models | Best inside the vendor's ecosystem, licensing cost |
| Open-source building blocks | Eclipse Mosquitto, Kafka, Telegraf, InfluxDB or TimescaleDB, Grafana, Node-RED, Eclipse Ditto, Eclipse Hono, Eclipse BaSyx, EdgeX Foundry, ThingsBoard, FIWARE, Apache PLC4X, Eclipse Zenoh | Control, portability, no per-device license | Integration and operations effort, security hardening is yours |
| Specialized industrial DataOps / UNS products | Commercial UNS and DataOps tools that sit between OT and IT | Faster modeling and connectivity | Another vendor layer, check openness of data models |

| Criterion | Cloud-managed | Vendor industrial platform | Self-hosted open source | Hybrid mix |
| --- | --- | --- | --- | --- |
| Time to first value | Fast | Fast within ecosystem | Slow | Medium |
| Control over data and stack | Medium | Medium | High | High |
| Offline and on-prem operation | Needs edge component | Often strong | Strong | Strong |
| Skills required | Cloud engineering | Vendor training | Platform engineering and security | Both |
| Lock-in risk | High | High | Low | Medium |
| Cost shape | Usage-based | License-based | Staff and infrastructure | Mixed |

[Inference] Many robotics and automation organizations settle on a hybrid: open protocols (OPC UA, MQTT, Sparkplug, AAS) at the boundaries, a vendor or cloud service for the heavy lifting, and portable data formats (Parquet, open table formats) to retain exit options.

### Security Architecture

#### Principles

- **Zones and conduits (IEC 62443):** group assets into zones by function and risk, and restrict communication to defined conduits with explicit rules.
- **Outbound-only from OT:** edge nodes initiate connections to higher levels. Avoid inbound firewall openings to plant networks.
- **Strong identity for every actor:** device certificates, service identities, and named users. Use mutual TLS between services where feasible.
- **Least privilege:** topic ACLs, API scopes, and database roles per function.
- **Defense in depth:** segmentation, authentication, authorization, encryption, monitoring, and recovery.

| Concern | Measures |
| --- | --- |
| Transport | TLS 1.2 or higher (prefer 1.3 where supported), mutual authentication, modern cipher suites |
| Device identity | X.509 certificates in a TPM or secure element, short-lived operational certificates, revocation |
| Broker authorization | Per-client topic ACLs, separate write rights for `telemetry` versus `cmd` subtrees |
| API authorization | OAuth 2.0 / OpenID Connect, scopes per asset and operation, audit logging |
| Secrets | Central secret management, no credentials in images or repositories |
| Software supply chain | Signed images and updates, SBOM, vulnerability scanning, pinned versions |
| Network | IT/OT DMZ, protocol-aware firewalls, passive OT intrusion detection |
| Command safety | Validation, interlocks, rate limits, approval workflows, immutable audit trail |
| Monitoring | Centralized logging, anomaly detection on connection patterns, alerting on certificate expiry and auth failures |
| Resilience | Tested backup and restore, offline operation, documented recovery procedures |

#### Threat Examples and Mitigations

| Threat | Impact | Mitigation |
| --- | --- | --- |
| Compromised gateway publishes false data | Misleading analytics or decisions | Per-device ACLs, plausibility checks, signed payloads where required |
| Stolen credential used for command injection | Physical process disturbance | Short-lived credentials, command validation at the controller, approval for high-impact actions |
| Unpatched edge device | Foothold into OT network | Staged OTA updates, SBOM tracking, network isolation |
| Broker flooding or misconfigured client | Platform outage | Rate limits, quotas, per-client connection limits, backpressure |
| Lateral movement from IT to OT | Production stop | Zone separation, DMZ, no inbound OT access, monitoring |
| Time source manipulation | Corrupted event ordering | Authenticated or redundant time sources, drift alarms |

### Reliability, Scalability, and Observability

#### Reliability Patterns

- **Local autonomy:** each site keeps working without the uplink (local broker, local storage, local dashboards).
- **Persistent buffers** at the edge and at bridges, with defined overflow priority.
- **Idempotent consumers** keyed on natural identifiers, so replays and duplicates are harmless.
- **High availability** for central components: clustered brokers, replicated streams, multi-zone storage. State recovery objectives (RPO and RTO) per tier.
- **Graceful degradation:** define what stops when each component fails and verify it with tests.
- **Backward-compatible schema evolution:** additive changes, versioned schema identifiers, consumers tolerant of unknown fields.

#### Scaling Considerations

| Dimension | Pressure | Approach |
| --- | --- | --- |
| Connection count | Many devices holding broker sessions | Broker clustering, edge aggregation (one connection per gateway) |
| Message rate | Telemetry bursts after reconnect | Batching, deadband, partitioning, bounded replay rate |
| Cardinality | Many assets × metrics | Efficient series keys, avoid unbounded label values |
| Query load | Dashboards on raw data | Continuous aggregates, caching, rollups |
| Team scale | Many producers of models and topics | Governance: naming rules, schema registry, templates |

#### Observability and SLOs

Instrument the platform with metrics, logs, and traces (OpenTelemetry is a common instrumentation standard). Useful service-level indicators:

| Indicator | Example SLO |
| --- | --- |
| Data freshness (age of newest sample, per critical metric) | 99% of samples visible within 5 s of the source time |
| Completeness | Fewer than 0.1% missing samples per day, excluding declared outages |
| Edge buffer fill | Alert above 50%, shed above 80% |
| Consumer lag | Under 30 s at the 99th percentile |
| Command round trip | 95% acknowledged within 2 s |
| Certificate validity | Alert at 30 days before expiry |

The worst-case age of a periodically updated value is:

$$A_{\max} = T_{\text{sample}} + d_{\text{edge}} + d_{\text{net}} + d_{\text{ingest}}$$

Where deadband reporting is used, freshness must be measured against heartbeats, not against value changes.

### Robotics-Specific Considerations

#### Data Classes and Paths

| Class | Example | Typical rate | Path |
| --- | --- | --- | --- |
| Control loop | Joint setpoints, torque commands | 250 Hz to several kHz | Stays in the controller and its real-time network |
| High-rate diagnostics | Motor current, vibration, encoder data | 1 to 10 kHz | Edge feature extraction, short raw windows on trigger |
| State telemetry | TCP pose, joint positions, mode, program | 1 to 50 Hz | Unified namespace over MQTT |
| Events | Alarms, program start/stop, cycle complete, tool change | Event-driven | MQTT events, stream processing |
| KPIs | Cycle time, OEE, scrap rate | Per cycle or per minute | Derived at edge or site |
| Configuration and asset data | Firmware, calibration, tool data, safety configuration hash | Rare | Asset registry, asset administration shell |
| Media | Camera frames, point clouds | Large | Local processing, selective upload |

#### Integration Notes

- **Controller access:** many robot controllers expose OPC UA, vendor-specific APIs, or fieldbus-based data. Capabilities differ per vendor and controller generation, so check the controller documentation. Prefer standardized information models (for example OPC UA for Robotics) when available.
- **ROS 2 / DDS:** DDS is designed for LAN-scale data distribution inside a cell. Bridge selected topics to MQTT or Kafka through a gateway (for example a Zenoh DDS bridge or a custom node), and keep high-rate sensor topics local. Use synchronized time (PTP or NTP, as the accuracy need dictates) so that timestamps from different devices are comparable.
- **Mobile robot fleets:** VDA 5050 defines a JSON interface between a fleet control system and AGVs/AMRs over MQTT, with topics for `order`, `instantActions`, `state`, `visualization`, `connection`, and `factsheet` under a manufacturer and serial-number path [Unverified: version-specific topic layout]. Treat the fleet manager as a platform component with its own safety boundary.
- **Cycle and process context:** attach program name, part ID, tool, and recipe to cycle events so that analytics can compare like with like.
- **Time:** record the source timestamp at the earliest point, and carry a sequence number to detect gaps.

**Example payload** (state message on `acme/site1/assembly/cell3/robot01/state`)

```json
{
  "schema": "https://example.com/schemas/robot-state/1.0",
  "asset_id": "robot01",
  "ts": "2026-10-04T08:15:30.125Z",
  "seq": 48213,
  "mode": "AUTO",
  "program": "PICK_PLACE_A",
  "cycle_count": 10432,
  "last_cycle_time_s": 4.82,
  "tcp_pose": { "x_m": 0.412, "y_m": -0.105, "z_m": 0.230,
                "rx_rad": 3.14, "ry_rad": 0.0, "rz_rad": 1.57 },
  "joints": [
    { "name": "j1", "pos_rad": 0.12, "cur_a": 1.8, "temp_c": 41.2 },
    { "name": "j2", "pos_rad": -0.78, "cur_a": 2.4, "temp_c": 43.0 }
  ],
  "alarms": []
}
```

### Governance and Data Sharing

- **Ownership:** assign an owner for every dataset and topic subtree (producer, steward, consumer roles).
- **Catalog and lineage:** record what each topic or table contains, its schema, source system, and downstream consumers.
- **Retention and privacy:** define retention per class. Operational data may include information about people (operator IDs, shifts), which triggers privacy rules.
- **Contracts:** treat payload schemas as versioned contracts with compatibility checks in CI.
- **External sharing:** use data space approaches (for example connectors that enforce usage policies and contract negotiation, as in Catena-X and Manufacturing-X initiatives) rather than exposing platform endpoints to partners [Unverified: current state of these initiatives].
- **Business continuity:** document how to export all data in open formats if the platform or provider changes.

### Implementation Roadmap

| Phase | Goal | Exit criteria |
| --- | --- | --- |
| 1. Connect | Reliable edge connectivity for a pilot cell | Data flows with source timestamps and quality, buffer tested through an outage |
| 2. Contextualize | Asset model, naming, units, schemas | Every metric has an asset ID, unit, and schema; topic convention enforced |
| 3. Store and visualize | Warm and cold storage, dashboards, KPIs | Freshness and completeness SLOs measured and met |
| 4. Analyze | Rules, anomaly detection, maintenance use cases | Validated alerts with an agreed response process |
| 5. Act | Governed write-back, scheduling integration | Command validation, approval, and audit demonstrated |
| 6. Scale | Replicate across cells and sites | Provisioning automated, templates reused, fleet updates staged |

Start with one or two use cases that have clear owners and measurable benefits (for example unplanned downtime reasons, cycle-time drift). Avoid collecting everything first and deciding use cases later.

### Testing and Validation

| Test type | What to verify | Tools / method |
| --- | --- | --- |
| Schema / contract | Payloads conform to the published schema | JSON Schema, Avro/Protobuf compatibility checks in CI |
| Functional | Correct mapping from controller tags to metrics, units, and enumerations | Replay recorded controller data into the connector |
| Load | Broker and pipeline capacity at peak and after reconnect storms | MQTT benchmark tools, synthetic publishers |
| Resilience | Behavior under packet loss, latency, and outages | `tc netem`, firewall rules, broker restarts |
| Security | Authentication, ACL enforcement, certificate expiry and revocation | Negative tests, penetration tests, configuration scanners |
| End-to-end | Source-to-dashboard latency and data completeness | Synthetic canary assets, cross-checks against controller logs |
| Recovery | Restore from backup, rebuild edge from image | Scheduled drills |

#### Schema Validation Example

```python
import json
from jsonschema import Draft202012Validator, FormatChecker

schema = {
    "$schema": "https://json-schema.org/draft/2020-12/schema",
    "$id": "https://example.com/schemas/robot-state/1.0",
    "type": "object",
    "required": ["schema", "asset_id", "ts", "seq", "mode"],
    "properties": {
        "schema": {"const": "https://example.com/schemas/robot-state/1.0"},
        "asset_id": {"type": "string", "minLength": 1},
        "ts": {"type": "string", "format": "date-time"},
        "seq": {"type": "integer", "minimum": 0},
        "mode": {"enum": ["MANUAL", "AUTO", "TEACH", "ESTOP", "FAULT"]},
        "last_cycle_time_s": {"type": "number", "minimum": 0},
        "alarms": {"type": "array", "items": {"type": "string"}},
    },
    "additionalProperties": True,       # tolerate additive changes
}

validator = Draft202012Validator(schema, format_checker=FormatChecker())

msg = json.loads(open("robot_state_sample.json", encoding="utf-8").read())
errors = sorted(validator.iter_errors(msg), key=lambda e: list(e.path))
if errors:
    for e in errors:
        print(f"{'/'.join(map(str, e.path)) or '<root>'}: {e.message}")
else:
    print("message conforms to schema")
```

Format checks such as `date-time` need optional dependencies in some `jsonschema` versions, so verify that the format checker is actually active in your environment.

#### Fault Injection Commands

```bash
# Add latency, jitter, and packet loss on the uplink interface
sudo tc qdisc add dev eth0 root netem delay 120ms 30ms loss 2%
# Remove it again
sudo tc qdisc del dev eth0 root

# Simulate an outage of the TLS broker port, then restore it
sudo iptables -A OUTPUT -p tcp --dport 8883 -j DROP
sudo iptables -D OUTPUT -p tcp --dport 8883 -j DROP
```

Run such tests on non-production systems. Measure the backlog, the drain time, duplicate handling, and data loss in each scenario, and compare against the buffer-sizing formulas above.

### Pitfalls and Best Practices

**Key Points**

- **Do not push control through the platform.** Keep real-time and safety functions in controllers and dedicated networks. Use the platform for observation, optimization, and governed supervisory actions.
- **Design for disconnection.** Every edge component must buffer, shed by priority, and recover without manual intervention.
- **Model before you scale.** Inconsistent tag names, missing units, and absent asset context cannot be fixed cheaply after thousands of series exist.
- **Separate source time from ingest time,** and carry sequence numbers and quality flags.
- **Make ingestion idempotent.** At-least-once delivery plus natural keys is simpler and more robust than chasing exactly-once everywhere.
- **Avoid per-sample cloud messages** when billing or bandwidth is per message. Batch, aggregate, and use deadband.
- **Treat topics and schemas as products.** Version them, test compatibility, and assign owners.
- **Secure the lifecycle,** not just the transport: identity, rotation, updates, decommissioning.
- **Limit write-back.** Use narrow ACLs, validation at the controller, approval for high-impact actions, and complete audit logs.
- **Avoid single-vendor data models as the only representation.** Keep an open, documented export path.
- **Measure what matters.** Track freshness, completeness, and consumer lag, because a platform that silently serves stale data is worse than one that fails visibly.
- **Pilot with real operations staff.** Alert fatigue, unclear ownership, and unrealistic response expectations cause more project failures than technology choices.

### Conclusion

An IIoT platform architecture combines an edge tier that connects and protects the plant, a messaging backbone that decouples producers from consumers (often organized as a unified namespace), a layered data platform with hot, warm, and cold storage, an asset model that supplies identity and meaning, and services for analytics, twins, and applications. Cross-cutting security, device management, observability, and governance determine whether it stays reliable over the 15 to 30 years that industrial assets live. For robotics and automation, the central design rules are to keep control and safety in the real-time layer, reduce high-rate data at the edge, tolerate disconnection, carry context with every data point, and route any downward action through authenticated, validated, and audited paths.

**Related Topics**

- OPC UA information models, companion specifications, and PubSub over MQTT
- Sparkplug state management and primary host application design
- Asset Administration Shell submodel design and registry integration
- Time Sensitive Networking and the boundary between real-time control and IT networks
- IEC 62443 zone and conduit design, and OT security monitoring
- Stream processing with event-time semantics, watermarks, and stateful operators
- Time series modeling, downsampling, and historian migration
- MLOps for edge inference, model monitoring, and drift detection
- Fleet management protocols for mobile robots (VDA 5050, Open-RMF)
- Data spaces, usage control, and cross-company data exchange
- Digital twin synchronization, simulation integration, and co-simulation
- OpenTelemetry-based observability for edge and cloud components

**Next Steps**

1. Define a topic and payload convention for one robotic cell, including metric names, units, and the schema identifier, and publish it as a versioned contract.
2. Build an edge connector from the controller (OPC UA or vendor API) to a local broker with source timestamps, quality flags, and a persistent store-and-forward buffer.
3. Add a site historian with raw and rolled-up tables, and measure data freshness and completeness against explicit SLOs.
4. Run resilience tests (uplink outage, broker restart, reconnect storm) and compare the observed backlog and drain times with the sizing formulas.
5. Implement provisioning with per-device certificates and topic ACLs, then rehearse certificate rotation and an A/B firmware update with rollback.
6. Add one edge analytic (for example the EWMA detector on motor current or an OEE computation), validate it against recorded data, and define the response process for its alerts.
7. Design a governed command path with validation, approval, and audit before enabling any write-back to production equipment.
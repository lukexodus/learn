## Unified Namespace Architecture


### Overview

A **Unified Namespace (UNS)** is an architectural pattern in which every industrial system (PLCs, SCADA, MES, historians, ERP, analytics, cloud services) publishes to and consumes from one shared, hierarchically organized, event-driven data space instead of integrating directly with every other system. The usual implementation uses an MQTT broker as the hub. A UNS is a centralized data architecture where each system, device, and application connects to a single shared broker rather than to each other, and there is no single product you install to get one. The concept is commonly attributed to Walker Reynolds [Unverified in this session]. It is a pattern and not a formal standard, so vendor definitions differ in emphasis. [softwaretoolbox](https://softwaretoolbox.com/resources/what-is-unified-namespace)

Two background terms are used throughout:

- **ISA-95** (IEC 62264) is the standard for integrating enterprise and control systems. It defines a functional hierarchy (Level 0 process, Level 1 sensing/actuation, Level 2 control, Level 3 manufacturing operations, Level 4 business planning) and an equipment hierarchy (enterprise, site, area, line, cell).
- **MQTT** is a publish/subscribe protocol where clients publish to hierarchical topic names (for example `a/b/c`) and a broker routes messages to subscribers whose topic filters match. It provides retained messages (the broker keeps the last message per topic), a Last Will and Testament (LWT, a message the broker publishes if a client disconnects ungracefully), and QoS levels 0, 1, and 2.

**Key Points**

- The UNS is the real-time "current state" of the enterprise, organized by a semantic hierarchy and not by the system that produced the data.
- Connectivity is **edge-driven and report-by-exception**: sources publish changes to the broker, and consumers subscribe. Nothing polls.
- The number of integrations grows linearly (one connection per system) instead of quadratically.
- A UNS is not a historian, database, or message archive. It is usually paired with those components.

### Why a UNS: the Integration Problem

In the traditional layered ("pyramid") model, data moves up level by level through point-to-point interfaces (PLC to SCADA to MES to ERP), each with custom mappings. Adding one new consumer means a new interface to every source it needs.

For $n$ systems that must all exchange data, point-to-point integration needs up to:

$$L_{p2p} = \frac{n(n-1)}{2}$$

links, while a hub needs only:

$$L_{hub} = n$$

**Example**

| Systems $n$ | Point-to-point links | Hub links |
| --- | --- | --- |
| 5 | 10 | 5 |
| 12 | 66 | 12 |
| 30 | 435 | 30 |

Beyond link count, point-to-point designs also duplicate data mapping, create tight coupling (a producer outage or schema change breaks every consumer), and give each consumer a different view of the "same" data.

(svg_diagram) Point-to-point versus hub-and-spoke integration for $n = 5$:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" role="img">
<title>Point-to-Point versus Unified Namespace Hub (svg_diagram)</title>
<rect x="0" y="0" width="900" height="340" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" fill="#111111">Point-to-Point versus Unified Namespace Hub (svg_diagram)</text>
<text x="220" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Point-to-point: 10 links for 5 systems</text>
<text x="680" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Hub: 5 links for 5 systems</text>
<g stroke="#999999" stroke-width="1.5">
<line x1="220" y1="90" x2="315.1" y2="159.1" />
<line x1="220" y1="90" x2="278.8" y2="270.9" />
<line x1="220" y1="90" x2="161.2" y2="270.9" />
<line x1="220" y1="90" x2="124.9" y2="159.1" />
<line x1="315.1" y1="159.1" x2="278.8" y2="270.9" />
<line x1="315.1" y1="159.1" x2="161.2" y2="270.9" />
<line x1="315.1" y1="159.1" x2="124.9" y2="159.1" />
<line x1="278.8" y1="270.9" x2="161.2" y2="270.9" />
<line x1="278.8" y1="270.9" x2="124.9" y2="159.1" />
<line x1="161.2" y1="270.9" x2="124.9" y2="159.1" />
</g>
<g fill="#f4b183" stroke="#333333">
<circle cx="220" cy="90" r="18" />
<circle cx="315.1" cy="159.1" r="18" />
<circle cx="278.8" cy="270.9" r="18" />
<circle cx="161.2" cy="270.9" r="18" />
<circle cx="124.9" cy="159.1" r="18" />
</g>
<g font-family="sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="220" y="94">PLC</text>
<text x="315.1" y="163">SCADA</text>
<text x="278.8" y="275">MES</text>
<text x="161.2" y="275">ERP</text>
<text x="124.9" y="163">Hist</text>
</g>
<g stroke="#555555" stroke-width="2">
<line x1="680" y1="190" x2="680" y2="80" />
<line x1="680" y1="190" x2="784.6" y2="156" />
<line x1="680" y1="190" x2="744.7" y2="279" />
<line x1="680" y1="190" x2="615.3" y2="279" />
<line x1="680" y1="190" x2="575.4" y2="156" />
</g>
<circle cx="680" cy="190" r="34" fill="#9dc3e6" stroke="#333333" />
<text x="680" y="187" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Broker</text>
<text x="680" y="202" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">UNS</text>
<g fill="#c5e0b4" stroke="#333333">
<circle cx="680" cy="80" r="18" />
<circle cx="784.6" cy="156" r="18" />
<circle cx="744.7" cy="279" r="18" />
<circle cx="615.3" cy="279" r="18" />
<circle cx="575.4" cy="156" r="18" />
</g>
<g font-family="sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="680" y="84">PLC</text>
<text x="784.6" y="160">SCADA</text>
<text x="744.7" y="283">MES</text>
<text x="615.3" y="283">ERP</text>
<text x="575.4" y="160">Hist</text>
</g>
</svg>

### Core Principles

| Principle | Meaning | Design Consequence |
| --- | --- | --- |
| Single source of truth for current state | The latest value or state of an asset exists at one well-known path | Consumers subscribe to the path instead of querying source systems |
| Edge-driven connectivity | Sources initiate outbound connections and publish | No inbound firewall holes into OT; no polling load on devices |
| Report by exception | Publish on change (with deadband) plus periodic heartbeat | Lower bandwidth and CPU; consumers must handle the absence of messages |
| Decoupling | Producers do not know consumers | New consumers need no change to producers |
| Semantic hierarchy | Topic path expresses where data comes from in the business | Discoverability and wildcard subscriptions by area, line, or asset |
| Contextualized data | Values carry units, quality, timestamps, and meaning | Consumers avoid re-deriving context from raw tag names |
| Open, lightweight protocols | MQTT and JSON (or Sparkplug B) rather than proprietary APIs | Vendor-neutral integration |
| Current state, not history | The broker holds the live view | Long-term storage is delegated to a historian or time-series store |

### Reference Architecture

```mermaid
flowchart TD
    subgraph FIELD["Field and Control Layer"]
        PLC["PLCs and Controllers"]
        SENS["Smart Sensors and Drives"]
        LEG["Legacy Systems and Databases"]
    end
    subgraph EDGE["Edge Layer"]
        CONN["Edge Connectors or Industrial DataOps"]
        EBR["Site MQTT Broker"]
    end
    subgraph ENT["Enterprise Layer"]
        EBC["Enterprise MQTT Broker Cluster"]
    end
    subgraph CONS["Consumers"]
        SCADA["SCADA and HMI"]
        MES["MES and OEE"]
        HIST["Historian or Time-Series DB"]
        ERP["ERP and CMMS"]
        CLOUD["Cloud Bridge"]
        AI["Analytics and AI"]
    end
    PLC -->|"OPC UA, Modbus, EtherNet/IP"| CONN
    SENS -->|"OPC UA, MQTT"| CONN
    LEG -->|"SQL, REST, files"| CONN
    CONN -->|"normalized topics"| EBR
    EBR -->|"bridge selected branches"| EBC
    EBC --> SCADA
    EBC --> MES
    EBC --> HIST
    EBC --> ERP
    EBC --> CLOUD
    EBC --> AI
    MES -->|"derived KPIs"| EBC
    AI -->|"predictions"| EBC
```

Components and responsibilities:

- **Edge connectors / Industrial DataOps layer.** Read from field protocols, map raw tags to the namespace, add context (units, quality, asset identity), apply deadband and change detection, and publish. This is where most modeling work happens. Examples of products in this role include edge gateways and DataOps platforms from several vendors, SCADA-native MQTT modules, and open-source tools such as Node-RED [Examples only; capabilities vary by product].
- **MQTT broker(s).** Authenticate clients, enforce topic-level authorization, route messages, store retained messages, and bridge between sites and enterprise tiers. They need clustering or high availability for production.
- **Consumers that also produce.** MES, analytics, and AI systems read raw and normalized data and publish derived data (OEE, states, predictions) back into the namespace, so the UNS becomes richer over time.
- **Historian / stream / lake.** Subscribes to the namespace and persists data for query, replay, and analysis. The broker is not the system of record for history.
- **Governance tooling.** A topic registry, schema definitions, a namespace browser, and lint checks that keep the namespace consistent.

Vendor guides often describe the UNS as three pillars: MQTT transport, Sparkplug B payloads, and an ISA-95-aligned topic hierarchy. Litmus presents it this way, but another source describes two main approaches: a custom topic hierarchy using core MQTT features, or the Sparkplug B specification. Treat Sparkplug B as an option, not a requirement. [cedalo](https://www.cedalo.com/blog/uns-mqtt-implementation)

### Namespace Design

#### Mapping the ISA-95 Hierarchy

A typical ISA-95-aligned pattern is enterprise/site/area/line/cell/device/metric. The levels below are a convention, not a mandate. Organizations adapt the depth to their equipment. [litmus](https://litmus.io/blog/how-to-build-a-unified-namespace-architecture-timeline-and-failure-modes)

| Level | Example | Notes |
| --- | --- | --- |
| Enterprise | `acme` | Constant for a company; useful when multiple enterprises or subsidiaries share a broker |
| Site | `manila` | Physical plant or location |
| Area | `press-shop` | Production area or department |
| Line | `line3` | Production line or work center |
| Cell | `cell2` | Work cell or work unit |
| Asset | `press07` | Machine or device |
| Branch | `state`, `metrics`, `events`, `cmd` | Purpose of the data under the asset |
| Leaf | `hyd_pressure` | Individual metric or event name |

**Example**

```text
acme/manila/press-shop/line3/cell2/press07/state                  retained, online/offline and mode
acme/manila/press-shop/line3/cell2/press07/metrics/hyd_pressure   retained, last known value
acme/manila/press-shop/line3/cell2/press07/events/alarm           not retained, transient events
acme/manila/press-shop/line3/cell2/press07/cmd/setpoint           restricted write path
acme/manila/press-shop/line3/oee                                  derived line-level KPI
```

#### Topic Naming Rules

- Topic names are case-sensitive. Pick one case (lowercase is common) and enforce it.
- Use stable identifiers (asset IDs from a master list), not display names that change.
- Avoid spaces, non-ASCII characters, and the wildcard characters `+` and `#`. Do not start or end with `/`, because a leading slash creates an empty first level.
- Do not start application topics with a dollar sign. Brokers reserve that prefix for system topics.
- Keep depth and length within broker limits, and do not put per-message values (timestamps, sequence numbers, IDs) in topic names.
- Separate branches by purpose (state, metrics, events, commands) so access control and wildcard subscriptions stay simple.

A topic lint rule can be as simple as a regular expression run in CI against a registry file:

```text
^[a-z0-9_-]+(/[a-z0-9_-]+){5,8}$
```

#### Layered Lanes (Raw, Normalized, Derived)

A common practice is to expose data at increasing levels of refinement [Inference; common practice, not a standard]:

| Lane | Content | Typical Publisher | Typical Consumer |
| --- | --- | --- | --- |
| Raw | Vendor or PLC tag names, source types, unscaled values | Edge connector | Edge engineers, debugging |
| Normalized | ISA-95 path, engineering units, quality, UTC timestamp | Edge connector or DataOps layer | Most consumers |
| Derived | OEE, state machines, aggregates, predictions | MES, analytics, AI | Dashboards, planners, cloud |

#### Wildcard Subscriptions

| Goal | Filter |
| --- | --- |
| All state messages in one site | `acme/manila/+/+/+/+/state` |
| Everything on one line | `acme/manila/press-shop/line3/#` |
| One metric across all assets in a cell | `acme/manila/press-shop/line3/cell2/+/metrics/hyd_pressure` |

`+` matches exactly one level, and `#` matches the rest of the topic and must be last. Broad subscriptions such as `#` at the root cause large fan-out and should be restricted by authorization.

### Payload Design

**Example**

A normalized metric message in JSON:

```json
{
  "v": 187.4,
  "u": "bar",
  "q": "good",
  "ts": "2026-10-01T02:15:29.200Z",
  "src": "plc-l3-c2/DB10.hyd_pressure"
}
```

| Field | Purpose |
| --- | --- |
| `v` | Value (number, boolean, string, or object) |
| `u` | Engineering unit, in a controlled vocabulary |
| `q` | Quality (good, uncertain, bad), modeled on OPC UA quality semantics |
| `ts` | Source timestamp in UTC, not the broker's receive time |
| `src` | Provenance for traceability and troubleshooting |

Guidance:

- Include a **source timestamp** and **quality**. A value without them cannot be judged for freshness or trustworthiness.
- Version the payload schema (a `schema` field or an MQTT 5 user property) and make changes additive.
- Publish values to **retained** topics when consumers need the last known value on connect, and use **message expiry** (MQTT 5) for data that becomes invalid with age.
- Group related metrics in one message for efficiency only if consumers do not need to subscribe to them individually.
- Define a payload size limit and reject oversize messages at the broker.

### Sparkplug B in a UNS

**Sparkplug B** is an MQTT application specification for industrial systems. It adds a standardized topic namespace, a Protobuf-based payload format, and birth/death certificates for automatic discovery and state tracking. The Sparkplug 3.0.0 specification is dated November 16, 2022, and it was certified as an ISO/IEC international standard, ISO/IEC 20237:2023. [what is unified namespace +2](https://softwaretoolbox.com/resources/what-is-unified-namespace)

Topic structure:

```text
spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]
```

Unlike free-form MQTT topic design, Sparkplug mandates a strict topic structure. Message types are `NBIRTH`, `NDEATH`, `NDATA`, `NCMD` (edge node level), `DBIRTH`, `DDEATH`, `DDATA`, `DCMD` (device level), and `STATE` for host applications. [cedalo](https://www.cedalo.com/blog/uns-mqtt-implementation)

Key mechanisms:

- **Birth certificate (NBIRTH/DBIRTH):** on connect, an edge node publishes the full set of its metrics with names, types, and current values, so consumers can discover and initialize state.
- **Death certificate (NDEATH):** registered as the MQTT Last Will, so the broker publishes it if the edge node disappears ungracefully. A birth/death sequence number (`bdSeq`) ties a death to its birth.
- **Sequence numbers (`seq`):** a counter on data messages that lets hosts detect gaps and request a rebirth.
- **Host application `STATE`:** in version 3, the host's state topic is `spBv1.0/STATE/<host id>`, and its payload is a small JSON document with an online flag and a timestamp, published retained by the host. [github](https://github.com/SeppPenner/SparkplugNet/issues/39)[docs](https://docs.rs/crate/lb-sparkplugb-rs/0.1.1)
- **Single primary host:** Sparkplug 3.0 only supports a single primary host application; a proposed rebirth topic addresses multiple hosts. The same source notes that a future Sparkplug 4 is expected to define a different root namespace, so check the current specification status [Unverified; planned work]. [eclipse](https://newsroom.eclipse.org/node/39823)

#### Plain MQTT with JSON versus Sparkplug B

| Aspect | Custom ISA-95 topics with JSON | Sparkplug B |
| --- | --- | --- |
| Topic structure | Free-form; you design it | Fixed namespace |
| ISA-95 hierarchy fit | Direct (hierarchy is the topic) | Hierarchy must be encoded in group ID, node ID, device ID, or metric names |
| Payload | Human-readable JSON | Binary Protobuf with typed metrics and optional aliases |
| State handling | Custom (retained state topic plus LWT) | Built in (birth/death, `seq`, rebirth) |
| Discovery | Browse topics or a registry | From birth certificates |
| Tooling | Any MQTT client | Needs Sparkplug-aware clients |
| Payload size | Larger | Smaller |

A hybrid design is common [Inference; common practice]. Sparkplug B is used between edge nodes and a local host (for efficient, state-aware collection), and a bridging application republishes normalized data as ISA-95-path JSON into the enterprise UNS. This keeps efficiency and state tracking at the edge while giving enterprise consumers an easily explorable namespace.

### MQTT Mechanisms that Make a UNS Work

| Mechanism | Role in a UNS | Caution |
| --- | --- | --- |
| Retained messages | A new subscriber immediately gets the last value on each matching topic | Stale retained values remain after an asset is retired. Clear them by publishing an empty retained payload, and include a lifecycle process. |
| Last Will and Testament | Publishes `offline` on ungraceful disconnect | Pair with a retained `online` message on connect so state is always accurate |
| QoS 1 | At-least-once delivery for state, events, and commands | Duplicates are possible, so consumers must be idempotent |
| QoS 0 | Fire-and-forget for high-rate, replaceable values | Loss is possible; use only where the next sample supersedes it |
| Persistent sessions | The broker queues QoS 1 messages for offline subscribers | Queue limits and expiry must be configured, or memory grows |
| MQTT 5 message expiry | Drops stale queued values | Support varies by broker and bridge |
| MQTT 5 user properties | Carry metadata (schema version, source) outside the payload | Not every client library or bridge preserves them |
| Shared subscriptions (`$share/group/filter`) | Load-balance a consumer group across instances | Ordering across instances is not guaranteed |
| Topic aliases | Reduce bytes for long topic names | Per-connection state; only helps clients that support it |

### Data Flow Patterns

#### Report by Exception with Heartbeat

A source publishes when a value changes by more than a deadband $\delta$, or when a maximum interval $T_{hb}$ has elapsed since the last publish:

$$\text{publish if } |x_t - x_{last}| \ge \delta \ \ \text{or} \ \ t - t_{last} \ge T_{hb}$$

The heartbeat lets consumers tell "unchanged" from "source silent". A consumer can treat a value as stale when its age exceeds a multiple of the heartbeat:

$$a = t_{now} - t_{source}, \qquad \text{stale if } a > k\,T_{hb} \ \ (k \text{ typically 2 to 3})$$

#### State Tracking

```mermaid
sequenceDiagram
    participant E as Edge Connector
    participant B as Broker
    participant C as Consumer
    E->>B: CONNECT with Will on asset state topic, payload offline, retained
    E->>B: PUBLISH state online, retained
    E->>B: PUBLISH metrics with source timestamp and quality
    B->>C: Deliver retained state and last values on subscribe
    Note over E,B: Network or process failure, no clean disconnect
    B->>C: PUBLISH state offline, retained, from the Will
    Note over C: Consumer marks asset data as stale
    E->>B: Reconnect, PUBLISH state online
    E->>B: Republish current metrics
```

#### Commands and Write-Back

- Place commands under a dedicated branch (for example `.../cmd/...`) with separate, narrower authorization than telemetry.
- Include a command ID, an expiry time, and an acknowledgment topic so the sender can confirm execution and stale commands are rejected.
- Treat writing to controllers as a safety-relevant function. Require explicit design, authorization, and validation at the edge before a UNS command reaches a control system.

#### Multi-Site Topologies

```mermaid
flowchart TD
    subgraph SA["Site A"]
        A1["Edge Connectors A"] --> AB["Site Broker A"]
    end
    subgraph SB["Site B"]
        B1["Edge Connectors B"] --> BB["Site Broker B"]
    end
    AB -->|"bridge: acme/siteA/#"| EB["Enterprise Broker Cluster"]
    BB -->|"bridge: acme/siteB/#"| EB
    EB --> APPS["Enterprise Apps and Analytics"]
    EB --> HIST["Historian and Data Lake"]
    EB --> CLD["Cloud Platform"]
```

| Topology | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Single central broker | All sites connect to one broker or cluster | Simplest model | WAN dependency; site operations stall if the link drops |
| Site brokers plus enterprise broker | Each site runs a broker and bridges selected branches upward | Site autonomy, bandwidth control, store-and-forward at the bridge | More brokers to run; bridge configuration must avoid loops and duplicates |
| Edge-only | Each site has its own namespace with no enterprise tier | Strong isolation | No enterprise view |

Bridge rules should be explicit: which branches go up, which come down (usually only commands or reference data), and with which QoS. Because site names are part of every topic path, merging site namespaces needs no renaming.

### Sizing and Capacity

**Example**

A plant with 200,000 tags scanned at 1 Hz.

Cyclic publishing, one message per tag per scan, would produce $200{,}000$ messages/s. With report by exception, assume that 3% of tags change per scan and that unchanged tags send a heartbeat every 60 s:

$$\lambda_{pub} \le N_{tags}\,p_{change}\,f_{scan} + \frac{N_{tags}}{T_{hb}} = 200000 \times 0.03 \times 1 + \frac{200000}{60} \approx 6000 + 3333 \approx 9333\ \text{msg/s}$$

That is roughly a 21-fold reduction. The heartbeat term is an upper bound, since tags that changed do not need a heartbeat in the same window. Grouping several metrics per asset message reduces it further.

Delivery load depends on subscribers. If each message reaches $\bar{s}$ subscribers on average:

$$\lambda_{deliv} = \lambda_{pub} \times \bar{s} = 9333 \times 5 \approx 46{,}700\ \text{deliveries/s}$$

Retained-message memory is approximately:

$$M_{ret} \approx N_{topics} \times (\bar{S}_{payload} + \bar{S}_{topic} + o)$$

With $N_{topics} = 200{,}000$, an average payload of 200 B, a topic of 80 B, and an assumed per-message overhead of 100 B:

$$M_{ret} \approx 200000 \times 380\ \text{B} = 76\ \text{MB}$$

The overhead differs per broker implementation, and a clustered broker replicates state, so measure with your chosen broker. These figures are illustrative planning numbers, not benchmarks [Inference].

### Implementation Examples

#### Edge Publisher with State, Deadband, and Heartbeat (Python)

This example uses the paho-mqtt 2.x API with MQTT 5. The constructor and callback signatures differ in 1.x, so verify against the installed version.

```python
import json, time
import paho.mqtt.client as mqtt
from paho.mqtt.properties import Properties
from paho.mqtt.packettypes import PacketTypes

BASE = "acme/manila/press-shop/line3/cell2/press07"
STATE_TOPIC = f"{BASE}/state"
METRIC_TOPIC = f"{BASE}/metrics/hyd_pressure"

DEADBAND = 0.5      # engineering units
HEARTBEAT_S = 60    # maximum silence per metric

def read_pressure():
    """Replace with a real OPC UA or driver read."""
    return 187.4

def iso_now():
    return time.strftime("%Y-%m-%dT%H:%M:%S.000Z", time.gmtime())

client = mqtt.Client(
    mqtt.CallbackAPIVersion.VERSION2,
    client_id="edge-line3-cell2",
    protocol=mqtt.MQTTv5,
)
client.tls_set(ca_certs="root-ca.pem", certfile="edge.crt", keyfile="edge.key")

# Last Will: broker publishes this retained offline state if we vanish
client.will_set(
    STATE_TOPIC,
    json.dumps({"state": "offline", "ts": iso_now()}),
    qos=1,
    retain=True,
)

client.connect("site-broker.example.com", 8883, keepalive=30)
client.loop_start()

client.publish(STATE_TOPIC, json.dumps({"state": "online", "ts": iso_now()}),
               qos=1, retain=True)

last_value, last_sent = None, 0.0
while True:
    v = read_pressure()
    now = time.time()
    changed = last_value is None or abs(v - last_value) >= DEADBAND
    heartbeat_due = (now - last_sent) >= HEARTBEAT_S
    if changed or heartbeat_due:
        props = Properties(PacketTypes.PUBLISH)
        props.MessageExpiryInterval = 3 * HEARTBEAT_S   # stale after ~3 heartbeats
        payload = {"v": v, "u": "bar", "q": "good", "ts": iso_now()}
        client.publish(METRIC_TOPIC, json.dumps(payload),
                       qos=1, retain=True, properties=props)
        last_value, last_sent = v, now
    time.sleep(1.0)
```

#### Consumer with Staleness Handling (Python)

```python
import json, time
from datetime import datetime, timezone
import paho.mqtt.client as mqtt

HEARTBEAT_S = 60
K = 3

def on_connect(client, userdata, flags, reason_code, properties):
    client.subscribe("acme/manila/+/+/+/+/metrics/#", qos=1)
    client.subscribe("acme/manila/+/+/+/+/state", qos=1)

def on_message(client, userdata, msg):
    doc = json.loads(msg.payload)
    if "ts" in doc and "v" in doc:
        ts = datetime.fromisoformat(doc["ts"].replace("Z", "+00:00"))
        age = (datetime.now(timezone.utc) - ts).total_seconds()
        stale = age > K * HEARTBEAT_S
        print(msg.topic, doc["v"], "STALE" if stale else "fresh")
    else:
        print(msg.topic, doc)

c = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="mes-consumer-1",
                protocol=mqtt.MQTTv5)
c.tls_set(ca_certs="root-ca.pem", certfile="mes.crt", keyfile="mes.key")
c.on_connect = on_connect
c.on_message = on_message
c.connect("enterprise-broker.example.com", 8883)
c.loop_forever()
```

Because delivery can repeat, any consumer that writes to a database should key writes on topic and source timestamp so duplicates are harmless.

#### Mosquitto Authorization and Bridge (Representative)

Topic-level ACLs enforce who may publish and subscribe where:

```text
# aclfile
user edge-line3
topic write acme/manila/press-shop/line3/#

user mes
topic read acme/manila/#
topic write acme/manila/press-shop/line3/oee

user historian
topic read acme/#
```

A site broker bridging its branch upward:

```text
# mosquitto.conf (site broker), representative bridge settings
connection site-to-enterprise
address enterprise-broker.example.com:8883
topic acme/manila/# out 1
bridge_protocol_version mqttv50
cleansession false
bridge_cafile /etc/mosquitto/certs/root-ca.pem
bridge_certfile /etc/mosquitto/certs/bridge.crt
bridge_keyfile /etc/mosquitto/certs/bridge.key
bridge_tls_version tlsv1.2
```

Bridge directive names and MQTT 5 bridging support differ across Mosquitto versions and across other brokers [Verify against the broker version you run]. Test for duplicate delivery and loops before production.

**Output**

For the consumer above, a subscriber connecting after the publisher has already run would immediately receive retained messages similar to:

```text
acme/manila/press-shop/line3/cell2/press07/state {'state': 'online', 'ts': '2026-10-01T02:15:00.000Z'}
acme/manila/press-shop/line3/cell2/press07/metrics/hyd_pressure 187.4 fresh
```

### Governance and Operating Model

A UNS fails more often from inconsistent naming and ownership than from technology. Establish:

- **A namespace specification:** levels, naming rules, allowed characters, and the branch vocabulary (`state`, `metrics`, `events`, `cmd`).
- **A registry:** the authoritative list of sites, areas, lines, and assets, plus metric names, units, and data types, stored as code and validated in CI.
- **Ownership:** each branch has an accountable owner. Define who may publish under which prefix and who approves new metrics.
- **Schema management:** versioned payload schemas with a compatibility policy (additive changes only within a major version).
- **Lifecycle:** processes to add assets, rename or retire them, and clear retained messages.
- **Data quality:** require timestamps and quality, monitor stale topics, and alert on assets that have gone silent.
- **Change control:** treat a new topic like an API change. Review it, announce it, and deprecate old paths with an overlap period.

### Security

| Concern | Control |
| --- | --- |
| Client authentication | Mutual TLS with per-client certificates, or token-based authentication supported by the broker |
| Authorization | Per-client topic ACLs, least privilege, separate rules for read, write, and command branches |
| Network zoning | Broker placement in the industrial DMZ or at the site tier (IEC 62443 zones and conduits; Purdue levels), with OT initiating outbound connections only |
| Wildcard abuse | Restrict root-level `#` and wide subscriptions, and cap subscriptions per client |
| Retained-message poisoning | Limit who may publish retained messages, and audit retained state |
| Denial of service | Message size limits, per-client rate limits, connection limits, and queue limits for offline sessions |
| Command safety | Authenticate, authorize, expire, and acknowledge commands. Validate at the edge before writing to a controller. |
| Auditing | Log connections, authorization failures, and publishes to sensitive branches |
| Key management | Automated certificate issuance and rotation, with private keys held in a TPM or HSM where available |

TLS protects each hop, but MQTT bridges and brokers see payloads in clear text. If payloads cross untrusted intermediaries, add application-layer signing or encryption.

### Availability and Broker Selection

- **Clustering:** run brokers as a cluster behind a load balancer for production. Understand how the broker handles retained messages, persistent sessions, and shared subscriptions across nodes, because the guarantees differ by product.
- **Client behavior:** unique client IDs (a duplicate ID evicts the existing session), automatic reconnect with jittered backoff, and persistent sessions where queued delivery matters.
- **Bridge buffering:** size bridge queues for the longest WAN outage you must survive, with an explicit overflow policy.
- **Monitoring:** connected clients, message rates, queue depths, retained message count, dropped messages, bridge status, and authentication failures.
- **Products:** options include open-source brokers (Mosquitto, EMQX, VerneMQ, NanoMQ), commercial brokers (HiveMQ, EMQX Enterprise, Cirrus Link Chariot), and platform-integrated brokers such as the edge MQTT broker in Azure IoT Operations. Feature sets, cluster semantics, and MQTT 5 support differ, so evaluate against your requirements and load test [no benchmark claims made here].

### UNS Compared with Other Integration Approaches

| Approach | Strength | Limitation Relative to a UNS |
| --- | --- | --- |
| Point-to-point interfaces | Simple for two systems | Quadratic growth and tight coupling |
| Historian-centric integration | Strong time-series storage and query | Mostly pull-based and not designed as a real-time event hub for all systems |
| ESB / ETL into a data lake | Good for analytics and history | Higher latency and batch-oriented, with transformation pipelines that are hard to reuse for real-time use |
| OPC UA aggregation server | Rich information models and method calls | Client/server session model; scaling many consumers is harder; often complemented by OPC UA PubSub over MQTT |
| Kafka-centric streaming | Durable log, replay, partitioned scale | Heavier for edge devices; not a hierarchical, retained current-state view |

A UNS is **not** a good fit by itself for:

- **High-rate waveforms** (vibration, vision): use file or stream paths and publish a pointer or summary into the UNS.
- **Historical queries and replay:** use a time-series database, historian, or stream with retention.
- **Transactions:** brokers do not provide multi-step transactional guarantees.
- **Strict global ordering:** MQTT guarantees order only per publisher-and-topic path under normal conditions.

### Implementation Roadmap

| Phase | Activities | Deliverables |
| --- | --- | --- |
| 1. Scope | Pick a pilot line or area, identify producers, consumers, and use cases | Scope document, success measures |
| 2. Model | Design the hierarchy, naming rules, branches, and payload schema | Namespace specification, registry, JSON schemas |
| 3. Platform | Deploy brokers, TLS, authentication, ACLs, and monitoring | Running broker tier with security baseline |
| 4. Connect | Build edge connectors, map tags, add context, set deadband and heartbeat | Normalized topics publishing from the pilot |
| 5. Consume | Connect SCADA, historian, MES, and dashboards | First end-to-end value (for example, a live OEE view) |
| 6. Extend | Add derived data, cloud bridge, additional sites, and Sparkplug where useful | Multi-site namespace, derived lane |
| 7. Govern | Registry automation, lint in CI, ownership, lifecycle processes | Sustainable operating model |

### Validation Checklist

- Every topic matches the naming rule, and every publisher is in the registry.
- All payloads contain source timestamp, quality, and units, and validate against the schema.
- State topics show the correct online/offline status after a clean disconnect and after killing a publisher.
- After a broker restart or failover, retained messages, sessions, and subscriptions recover as designed.
- A WAN cut at a site produces buffered data that replays in order on restore, without loops or duplicates visible to consumers.
- ACL tests confirm that a publisher cannot write outside its branch and a consumer cannot subscribe above its scope.
- A load test at the planned message and fan-out rate, plus margin, shows acceptable latency and no unbounded queue growth.
- Retained messages for retired assets have been cleared.

### Common Pitfalls

- **A broker without a model.** Deploying MQTT and publishing raw tag names creates a "distributed mess" with a publish/subscribe transport and not a UNS.
- **Inconsistent naming.** Mixed case, free-text names, or different level orders break wildcards and discovery.
- **Missing context.** Values without units, quality, or timestamps force each consumer to guess.
- **Polling into the broker.** Publishing every tag every scan wastes bandwidth. Use deadband and heartbeat.
- **Stale retained data.** Retired or renamed assets leave old values that look current.
- **Treating the broker as storage.** Retained messages hold one value per topic, not history.
- **Ignoring duplicates.** QoS 1 and bridging can repeat messages. Make consumers idempotent.
- **Overly deep or overly flat topics.** Too deep is brittle, and too flat loses structure.
- **Weak authorization.** A shared credential or open wildcard subscriptions defeat the integrity of the "single source of truth".
- **Unreviewed write paths.** Commands to controllers need safety review beyond normal IT access control.
- **Assuming Sparkplug is mandatory or that it fits the hierarchy automatically.** Decide deliberately, and bridge if needed.

### Verification Notes

Confirm these against primary sources before using them in a design or specification:

- The UNS has no formal standards body. Definitions, pillar lists, and best practices come largely from vendor and community sources that vary in emphasis.
- Sparkplug details (`seq` and `bdSeq` rules, rebirth behavior, STATE payload fields) should be checked against the Sparkplug 3.0.0 specification text. Plans for Sparkplug 4 and multi-host support are forward-looking and may change.
- Broker feature support (MQTT 5 message expiry, shared subscriptions, retained-message limits, cluster semantics, bridge options) varies by product and version.
- Mosquitto bridge directives and the paho-mqtt API change between versions.
- The sizing numbers are illustrative calculations from stated assumptions, not measurements.

**Key Points**

- A UNS replaces a mesh of point-to-point interfaces with a shared, hierarchical, event-driven namespace, usually on an MQTT broker, so integration cost scales linearly.
- Namespace design (ISA-95-aligned paths, naming rules, branches for state, metrics, events, and commands) and payload context (units, quality, source timestamps) matter more than the choice of broker.
- Report by exception with a heartbeat, retained state, Last Will, and staleness checks give consumers an accurate live view.
- Sparkplug B adds state management and efficient payloads but imposes a fixed topic structure. Hybrid designs commonly bridge it into an ISA-95-path namespace.
- The UNS complements historians, streams, and lakes. It does not replace them.
- Governance, security (mTLS, topic ACLs, segmentation), and careful command handling decide whether a UNS succeeds at scale.

**Conclusion**

A Unified Namespace turns plant and enterprise data into a single, discoverable, real-time view of operations by combining a disciplined namespace model with lightweight event-driven transport. Its value comes from consistent structure, contextualized data, and clear ownership, backed by a resilient, secured broker tier and paired with systems that provide history and analytics.

**Related Topics**

- MQTT 5.0 features: shared subscriptions, session and message expiry, user properties
- Sparkplug B specification: birth/death certificates, sequence numbers, rebirth, host applications
- ISA-95 / IEC 62264 object models and equipment hierarchy
- OPC UA information models and OPC UA PubSub over MQTT
- Industrial DataOps and edge data contextualization
- MQTT broker clustering, bridging, and high availability
- IEC 62443 zones and conduits for broker placement
- Time-series databases and historians fed from a UNS
- Event streaming (Kafka) alongside a UNS for replay and analytics
- Namespace governance, schema registries, and topic linting
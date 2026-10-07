## OPC UA and MQTT Sparkplug Integration Patterns


### Overview

**OPC UA** and **MQTT Sparkplug** are complementary technologies that are frequently combined in modern industrial architectures.

- **OPC UA (IEC 62541)** provides rich information modeling, typed data, methods, events, history, discovery, and a built-in security model. It is strong at the **device and machine level** and in **brownfield/vendor-neutral data access**.
- **MQTT** is a lightweight publish/subscribe transport built on TCP (or TLS/WebSockets) with a central **broker**. **Sparkplug** (Eclipse Sparkplug, specification v3.0 is an Eclipse Foundation specification, also published as ISO/IEC 20237:2023) is an open specification layered on MQTT that defines a **topic namespace**, **payload encoding (Protocol Buffers)**, and a **state management model** (birth/death certificates) for industrial IoT.

The integration problem is to move data from OPC UA sources into Sparkplug-based **Unified Namespace (UNS)** or SCADA/IIoT platforms (and sometimes back) while preserving meaning, quality, timestamps, and security.

**Key Points**

- OPC UA and Sparkplug are **not competitors at the same layer**: OPC UA is a full information-exchange architecture, while Sparkplug standardizes how MQTT is used for industrial state and data.
- The dominant pattern is **OPC UA southbound (to devices) and Sparkplug northbound (to enterprise/cloud)**, implemented by an **edge node** that acts as an OPC UA client and a Sparkplug Edge Node.
- Sparkplug payloads are **flatter and less expressive** than OPC UA models, so integration involves an explicit **mapping and information-loss decision**.
- A second option, **OPC UA PubSub over MQTT** (Part 14), is a different standard that also uses MQTT, but it does **not** use the Sparkplug topic namespace or payload. The two must not be confused.
- Quality, timestamp, and state semantics need deliberate mapping, because the models differ.

### Technology Comparison

| Aspect | OPC UA (Client/Server) | MQTT Sparkplug | OPC UA PubSub over MQTT |
| --- | --- | --- | --- |
| Communication model | Request/response and subscriptions | Publish/subscribe via broker | Publish/subscribe via broker |
| Information model | Rich typed Address Space, Companion Specifications | Flat metrics with data types, optional templates | DataSets with metadata (UADP or JSON) |
| Discovery | Built in (`FindServers`, `GetEndpoints`, browse) | Birth certificates announce metrics | DataSetMetaData messages |
| State awareness | Session and subscription state | Birth/Death, `STATE` messages, `bdSeq` | Status messages (configuration dependent) |
| Payload encoding | UA Binary, JSON, XML | Protobuf (Sparkplug B) | UADP or JSON |
| Security | Application certificates, policies, user tokens, roles | TLS, broker authentication and ACLs | Message-level security with SKS, plus broker TLS |
| Methods / commands | `Call` service | `NCMD` / `DCMD` with metric writes | Limited |
| History | `HistoryRead` | Not native (handled by consumers) | Not native |
| Topic namespace | Not applicable | Standardized | Configurable |
| Typical role | Machine and line data access | Plant-to-enterprise data distribution and UNS | Device-to-cloud, controller-to-controller |

### Sparkplug Fundamentals

#### Topic Namespace

Sparkplug B uses a fixed topic structure:

```plaintext
spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]
```

| Element | Meaning |
| --- | --- |
| `spBv1.0` | Namespace and version identifier |
| `group_id` | Logical grouping (for example site or area) |
| `message_type` | `NBIRTH`, `NDEATH`, `DBIRTH`, `DDEATH`, `NDATA`, `DDATA`, `NCMD`, `DCMD`, `STATE` |
| `edge_node_id` | Identifies the Edge Node (the gateway or edge application) |
| `device_id` | Optional identifier of a device attached to the Edge Node |

Example topics:

```plaintext
spBv1.0/Plant1/NBIRTH/EdgeGW01
spBv1.0/Plant1/DBIRTH/EdgeGW01/Pump1
spBv1.0/Plant1/DDATA/EdgeGW01/Pump1
spBv1.0/Plant1/DCMD/EdgeGW01/Pump1
spBv1.0/STATE/ScadaHost01
```

#### Roles

| Role | Description |
| --- | --- |
| **Edge Node** | Publishes data and receives commands; manages one or more devices. An OPC UA gateway typically acts as an Edge Node |
| **Device** | A logical source behind an Edge Node (for example a PLC or an OPC UA server) |
| **Primary Host Application** | The SCADA/IIoT host that signals its online state through the `STATE` topic and consumes data |
| **MQTT Broker / Server** | Routes messages; Sparkplug requires specific broker behavior such as retained messages and Last Will and Testament (LWT) |

#### Message Types

| Message | Purpose |
| --- | --- |
| `NBIRTH` | Edge Node comes online; publishes all Node-level metrics with current values |
| `NDEATH` | Edge Node offline; sent as the MQTT Last Will on unexpected disconnect, includes `bdSeq` |
| `DBIRTH` | Device online; publishes all device metrics, names, datatypes, and initial values |
| `DDEATH` | Device offline |
| `NDATA` / `DDATA` | Report-by-exception changes to previously birthed metrics |
| `NCMD` / `DCMD` | Commands from the host application to write metrics |
| `STATE` | Primary Host Application online/offline status |

#### Payload Structure (Sparkplug B, conceptual)

```plaintext
Payload {
  timestamp : uint64   (ms since epoch, UTC)
  seq       : uint64   (0..255 wrap-around sequence number per Edge Node)
  metrics[] : Metric {
      name      : string       (e.g. "Pump1/Temperature")
      alias     : uint64       (optional numeric alias to reduce payload size)
      timestamp : uint64
      datatype  : enum         (Int8..Int64, UInt8..UInt64, Float, Double, Boolean, String, DateTime, Template, ...)
      is_historical : bool
      is_transient  : bool
      is_null       : bool
      properties    : PropertySet (e.g. Quality, EngUnit, EngLow, EngHigh)
      value         : <typed value>
  }
}
```

**Key Points**

- **Report by exception** requires a consumer to hold state established by the birth certificate. Data messages carry only changes.
- **Aliases** reduce bandwidth but require consistent birth-time alias-to-name mapping.
- **Sequence numbers** (`seq`) let hosts detect missed messages and trigger a **rebirth request** (`Node Control/Rebirth` metric on `NCMD`).

### Sparkplug Session and State Flow

```mermaid
sequenceDiagram
    participant H as Primary Host Application
    participant B as MQTT Broker
    participant E as Edge Node (OPC UA Gateway)
    H->>B: Connect with LWT (STATE offline)
    H->>B: Publish STATE online (retained)
    E->>B: Connect with LWT (NDEATH, bdSeq)
    E->>B: Subscribe spBv1.0/Plant1/NCMD/EdgeGW01 and DCMD/EdgeGW01/#
    E->>B: Subscribe STATE/ScadaHost01
    B-->>E: STATE online (retained)
    E->>B: NBIRTH (node metrics, seq=0, bdSeq)
    E->>B: DBIRTH (device metrics, seq=1)
    B-->>H: NBIRTH / DBIRTH
    loop Report by exception
        E->>B: DDATA (changed metrics, seq++)
        B-->>H: DDATA
    end
    H->>B: DCMD (write setpoint)
    B-->>E: DCMD
    E->>E: Translate to OPC UA Write
    Note over E,B: On missed seq, host publishes NCMD Rebirth
    H->>B: NCMD Node Control/Rebirth = true
    E->>B: NBIRTH / DBIRTH (full state again)
```

### Integration Pattern Catalog

| Pattern | Direction | Description | Typical Use |
| --- | --- | --- | --- |
| **P1: Edge Gateway (OPC UA Client to Sparkplug Edge Node)** | OPC UA to Sparkplug | One gateway subscribes to OPC UA servers and publishes Sparkplug births and data | Most common pattern |
| **P2: Bidirectional Gateway** | Both | Adds `DCMD` to OPC UA `Write`/`Call` translation | Setpoint and command writeback |
| **P3: Sparkplug Edge Node embedded in the device** | Device to Sparkplug | The device runs both an OPC UA server and a native Sparkplug client | Modern devices, reduces gateways |
| **P4: Sparkplug to OPC UA Server (Host exposing UA)** | Sparkplug to OPC UA | A host subscribes to Sparkplug and re-exposes metrics as an OPC UA Address Space | Feeding OPC UA-only clients from a UNS |
| **P5: Aggregating Gateway** | OPC UA to Sparkplug | Aggregator combines many OPC UA servers into multiple Sparkplug devices under one Edge Node | Line or plant aggregation |
| **P6: Dual Publication** | OPC UA to both | Same source published to Sparkplug (for IT/UNS) and OPC UA PubSub/Client-Server (for OT) | Migration periods |
| **P7: Unified Namespace (UNS) Hub** | Both | Broker acts as the central data hub; OPC UA gateways publish into a structured topic hierarchy | Enterprise-wide data model |
| **P8: Store-and-Forward Edge** | OPC UA to Sparkplug | Gateway buffers historical changes during broker loss and replays them flagged historical | Unreliable uplinks |

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 500" width="780" height="500" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>OPC UA to Sparkplug Integration Architecture (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold">OPC UA to Sparkplug Integration (svg_diagram)</text>
<rect x="40" y="45" width="700" height="65" fill="#e8f0fe" stroke="#1a56db" />
<text x="390" y="70" text-anchor="middle" font-weight="bold">Enterprise / Cloud</text>
<text x="390" y="92" text-anchor="middle">Primary Host (SCADA/IIoT), Historian, Analytics, MES, Data Lake</text>
<rect x="40" y="130" width="700" height="60" fill="#fce8e6" stroke="#d93025" />
<text x="390" y="155" text-anchor="middle" font-weight="bold">MQTT Broker (TLS, ACLs, Retained Messages, LWT)</text>
<text x="390" y="177" text-anchor="middle">Topics: spBv1.0/group/type/edge_node[/device]</text>
<rect x="40" y="210" width="700" height="95" fill="#fff4e5" stroke="#c77700" />
<text x="390" y="235" text-anchor="middle" font-weight="bold">Edge Gateway (Sparkplug Edge Node + OPC UA Client)</text>
<text x="390" y="257" text-anchor="middle">Tag/Node mapping, Quality mapping, Timestamp handling, Alias table</text>
<text x="390" y="277" text-anchor="middle">Report-by-exception, Store-and-forward, Command translation (DCMD to Write/Call)</text>
<rect x="40" y="325" width="220" height="70" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="150" y="352" text-anchor="middle" font-weight="bold">OPC UA Server</text>
<text x="150" y="374" text-anchor="middle">PLC / CNC</text>
<rect x="280" y="325" width="220" height="70" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="390" y="352" text-anchor="middle" font-weight="bold">OPC UA Server</text>
<text x="390" y="374" text-anchor="middle">Robot / Drive</text>
<rect x="520" y="325" width="220" height="70" fill="#f3e8fd" stroke="#7b1fa2" />
<text x="630" y="352" text-anchor="middle" font-weight="bold">Aggregating Server</text>
<text x="630" y="374" text-anchor="middle">Legacy Protocol Gateway</text>
<rect x="40" y="415" width="700" height="55" fill="#f1f3f4" stroke="#5f6368" />
<text x="390" y="440" text-anchor="middle" font-weight="bold">Field Level</text>
<text x="390" y="460" text-anchor="middle">Sensors, actuators, I/O, drives</text>
<line x1="390" y1="110" x2="390" y2="130" stroke="#3c4043" stroke-width="2" />
<line x1="390" y1="190" x2="390" y2="210" stroke="#3c4043" stroke-width="2" />
<line x1="150" y1="305" x2="150" y2="325" stroke="#3c4043" stroke-width="2" />
<line x1="390" y1="305" x2="390" y2="325" stroke="#3c4043" stroke-width="2" />
<line x1="630" y1="305" x2="630" y2="325" stroke="#3c4043" stroke-width="2" />
</svg>

### Mapping OPC UA to Sparkplug

#### Structural Mapping

| OPC UA Concept | Sparkplug Concept | Mapping Guidance |
| --- | --- | --- |
| OPC UA application / gateway | **Edge Node** | One Edge Node ID per gateway instance |
| OPC UA server or logical asset | **Device** | One Device per server, machine, or logical asset |
| Object hierarchy | Metric **name path** | Use `/`-separated paths, for example `Pump1/Motor/Speed` |
| Variable Value | Metric value | Convert to the closest Sparkplug datatype |
| `DataType` | Metric `datatype` | See datatype table |
| `EngineeringUnits` property | Metric property `engUnit` | Copy into the metric `PropertySet` |
| `EURange` | `engLow` / `engHigh` | Copy into properties |
| `StatusCode` | `Quality` property | See quality mapping |
| `SourceTimestamp` | Metric `timestamp` | Preserve source time, in UTC milliseconds |
| Structured types (ExtensionObject) | **Template** metrics (definition + instance) | Templates capture nested structure |
| Method | `DCMD` metric (write-to-trigger pattern) | Model commands as writable boolean/parameter metrics |
| Events / Alarms | Metric changes or dedicated event metrics | Sparkplug has no native event model [Inference] |
| Namespace URI | Part of metric name or group design | Not carried natively |

#### Datatype Mapping

| OPC UA Type | Sparkplug B Type |
| --- | --- |
| `Boolean` | `Boolean` |
| `SByte` / `Byte` | `Int8` / `UInt8` |
| `Int16` / `UInt16` | `Int16` / `UInt16` |
| `Int32` / `UInt32` | `Int32` / `UInt32` |
| `Int64` / `UInt64` | `Int64` / `UInt64` |
| `Float` / `Double` | `Float` / `Double` |
| `String` | `String` |
| `DateTime` | `DateTime` (epoch milliseconds) |
| `ByteString` | `Bytes` |
| `Guid`, `NodeId`, `QualifiedName`, `LocalizedText` | Usually `String` (serialized) |
| Arrays | Array datatypes (for example `Int32Array`) |
| Structures / enumerations | `Template` or `String`/integer with documented mapping |

OPC UA `DateTime` has 100 ns resolution and Sparkplug uses **milliseconds**, so sub-millisecond precision is lost. Conversion from OPC UA ticks (100 ns intervals since 1601-01-01 UTC) to Unix epoch milliseconds:

$$t_{ms} = \frac{t_{ticks}}{10^{4}} - 11644473600000$$

#### Quality Mapping

OPC UA `StatusCode` severity is carried in the two high bits. Sparkplug conventionally transmits quality through a `Quality` property using OPC UA-style numeric codes, and consumers often follow the OPC DA-derived convention (192 good, 0 bad). [Unverified: consumer conventions vary by host platform]

| OPC UA StatusCode | Suggested Sparkplug Quality |
| --- | --- |
| `Good` (`0x00......`) | 192 (Good) |
| `Uncertain*` (`0x40......`) | 64 (Uncertain) |
| `Bad*` (`0x80......`) | 0 (Bad) |

Severity extraction:

$$\text{severity} = (\text{StatusCode} \gg 30) \mathbin{\&} 0x3$$

where 0 = Good, 1 = Uncertain, 2 = Bad.

**Key Points**

- Mapping loses the detailed `StatusCode` sub-code (for example `BadSensorFailure` versus `BadNoCommunication`). If diagnostics need it, add an additional metric property carrying the raw code.
- A metric with `is_null = true` is preferable to publishing a misleading last value when the source is unavailable.

### Topic and Namespace Design

Two layers of naming exist and should be designed together.

| Layer | Controlled By | Design Guidance |
| --- | --- | --- |
| **Sparkplug topic** (`group_id`, `edge_node_id`, `device_id`) | Sparkplug spec | `group_id` = site or area; `edge_node_id` = gateway; `device_id` = machine |
| **Metric name path** | Integrator | Mirror the enterprise hierarchy (for example ISA-95: Enterprise/Site/Area/Line/Cell/Asset/Signal) |

Example enterprise-oriented mapping:

| Level | Example Value | Sparkplug Location |
| --- | --- | --- |
| Enterprise / Site | `AcmeManila` | `group_id` |
| Gateway | `Line2Gateway` | `edge_node_id` |
| Machine | `Filler01` | `device_id` |
| Signal | `Drive/Speed/Actual` | Metric name |

Resulting topic and metric:

```plaintext
Topic:  spBv1.0/AcmeManila/DDATA/Line2Gateway/Filler01
Metric: Drive/Speed/Actual  (Double, engUnit "rpm", Quality 192)
```

**Design rules**

- Restrict topic level characters; avoid `+`, `#`, `/` inside IDs, and avoid spaces for portability.
- Keep IDs stable. Renaming an Edge Node or Device appears to consumers as a new entity.
- Keep metric name paths stable and independent of OPC UA namespace indexes (which can change between server restarts).

### Unified Namespace (UNS) Considerations

A **Unified Namespace** is an architectural approach in which a single broker-centered hierarchy acts as the source of truth for current plant state. Sparkplug can participate in a UNS, but the two are not identical.

| Consideration | Explanation |
| --- | --- |
| **Sparkplug topics are not hierarchical by asset** | Sparkplug fixes the topic shape, so the asset hierarchy lives in metric names, not topic levels [Inference] |
| **Report-by-exception requires birth state** | Consumers joining later depend on retained state, birth messages, or rebirth requests; plain UNS topic trees usually retain last values per topic |
| **Bridging approach** | A UNS-oriented bridge can subscribe to Sparkplug and republish each metric to a hierarchical topic with JSON payloads (for example `AcmeManila/Line2/Filler01/Drive/Speed/Actual`) for IT consumers |
| **Schema governance** | Decide who owns metric names, types, and units; drift breaks consumers |

### Edge Node Implementation Pattern

#### Processing Pipeline

```mermaid
flowchart LR
    A[OPC UA Subscription<br/>DataChange] --> B[Normalize<br/>value, status, source timestamp]
    B --> C[Map<br/>node to metric name, type, properties]
    C --> D{Changed beyond deadband?}
    D -->|No| X[Drop]
    D -->|Yes| E[Update local state cache]
    E --> F{MQTT connected and Primary Host online?}
    F -->|Yes| G[Encode Sparkplug DDATA<br/>seq++]
    F -->|No| H[Store-and-forward queue<br/>mark is_historical]
    H --> F
    G --> I[Publish QoS 0]
```

#### Lifecycle Rules for the Edge Node

1. Set the **MQTT Last Will** to an `NDEATH` message containing the current `bdSeq` before connecting.
2. After connecting, subscribe to `NCMD`, `DCMD`, and the `STATE` topic of the configured Primary Host Application.
3. Publish `NBIRTH` (with `bdSeq` and Node Control metrics such as `Node Control/Rebirth`), then `DBIRTH` for each device, with `seq` starting at 0 and incrementing by one, wrapping after 255.
4. Include **all** metrics (name, datatype, current value) in births. Data messages may only contain metrics already birthed.
5. On `Node Control/Rebirth = true`, republish births.
6. On a Primary Host `STATE` transition to offline, follow the configured behavior (commonly buffer and reconnect, or rebirth when the host returns).
7. Increment `bdSeq` on each new MQTT session.

**QoS note:** Sparkplug specifies QoS 0 for most data messages and QoS 1 for certain messages such as `NDEATH` and `STATE`. Confirm exact QoS requirements against the specification version in use. [Unverified: per-message QoS details vary across spec revisions]

### Example: OPC UA to Sparkplug Edge Node (Python)

The example outlines the pattern using `asyncua` and `paho-mqtt`. Sparkplug protobuf classes (`sparkplug_b_pb2`) are generated from the official `sparkplug_b.proto`; module and helper names differ by library, so treat this as a structural outline rather than a drop-in implementation.

```python
import asyncio, time
import paho.mqtt.client as mqtt
from asyncua import Client
import sparkplug_b_pb2 as sp   # generated from the Eclipse Tahu sparkplug_b.proto

GROUP, NODE, DEVICE = "AcmeManila", "Line2Gateway", "Filler01"
OPC_URL = "opc.tcp://192.168.10.30:4840"
BROKER, PORT = "broker.plant.local", 8883

# OPC UA NodeId (by path) -> (Sparkplug metric name, datatype, engineering unit)
MAP = {
    "2:Filler/2:Speed":  ("Drive/Speed/Actual", sp.Double, "rpm"),
    "2:Filler/2:Temp":   ("Drive/Temperature",  sp.Double, "degC"),
    "2:Filler/2:Active": ("Status/Running",     sp.Boolean, None),
}

seq = 0
bd_seq = 0
def next_seq():
    global seq
    s = seq
    seq = (seq + 1) % 256
    return s

def now_ms():
    return int(time.time() * 1000)

def add_metric(payload, name, dtype, value, ts_ms, quality, unit=None):
    m = payload.metrics.add()
    m.name = name
    m.timestamp = ts_ms
    m.datatype = dtype
    if dtype == sp.Double:
        m.double_value = float(value)
    elif dtype == sp.Boolean:
        m.boolean_value = bool(value)
    q = m.properties.keys.append("Quality")
    p = m.properties.values.add()
    p.type = sp.UInt32
    p.int_value = quality
    if unit:
        m.properties.keys.append("engUnit")
        u = m.properties.values.add()
        u.type = sp.String
        u.string_value = unit

def quality_from_status(status_code_value: int) -> int:
    severity = (status_code_value >> 30) & 0x3
    return {0: 192, 1: 64}.get(severity, 0)

class Relay:
    def __init__(self, mqtt_client, node_to_meta):
        self.mqtt = mqtt_client
        self.meta = node_to_meta

    async def datachange_notification(self, node, val, data):
        name, dtype, unit = self.meta[node.nodeid]
        dv = data.monitored_item.Value
        ts = int(dv.SourceTimestamp.timestamp() * 1000) if dv.SourceTimestamp else now_ms()
        payload = sp.Payload()
        payload.timestamp = now_ms()
        payload.seq = next_seq()
        add_metric(payload, name, dtype, val, ts,
                   quality_from_status(dv.StatusCode.value), unit)
        topic = f"spBv1.0/{GROUP}/DDATA/{NODE}/{DEVICE}"
        self.mqtt.publish(topic, payload.SerializeToString(), qos=0)

def publish_births(mqtt_client, initial_values):
    global seq
    seq = 0
    nb = sp.Payload(); nb.timestamp = now_ms(); nb.seq = next_seq()
    # Node Control/Rebirth and bdSeq metrics would be added here
    mqtt_client.publish(f"spBv1.0/{GROUP}/NBIRTH/{NODE}", nb.SerializeToString(), qos=0)

    db = sp.Payload(); db.timestamp = now_ms(); db.seq = next_seq()
    for name, dtype, unit, value, ts, quality in initial_values:
        add_metric(db, name, dtype, value, ts, quality, unit)
    mqtt_client.publish(f"spBv1.0/{GROUP}/DBIRTH/{NODE}/{DEVICE}", db.SerializeToString(), qos=0)

async def main():
    m = mqtt.Client()
    m.tls_set()  # use client certificates / CA as required
    # Last Will: NDEATH with current bdSeq
    death = sp.Payload(); death.timestamp = now_ms()
    m.will_set(f"spBv1.0/{GROUP}/NDEATH/{NODE}", death.SerializeToString(), qos=1)
    m.connect(BROKER, PORT); m.loop_start()

    async with Client(url=OPC_URL) as opc:
        node_to_meta, initial = {}, []
        for path, (name, dtype, unit) in MAP.items():
            n = await opc.nodes.objects.get_child(path.split("/"))
            dv = await n.read_data_value()
            node_to_meta[n.nodeid] = (name, dtype, unit)
            initial.append((name, dtype, unit, dv.Value.Value,
                            int(dv.SourceTimestamp.timestamp() * 1000),
                            quality_from_status(dv.StatusCode.value)))
        publish_births(m, initial)

        sub = await opc.create_subscription(500, Relay(m, node_to_meta))
        for nid in node_to_meta:
            await sub.subscribe_data_change(opc.get_node(nid))
        await asyncio.sleep(3600)

asyncio.run(main())
```

Notes on the example:

- Births must include **every** metric that later appears in `DDATA`. The skeleton shows one device birth for simplicity.
- Command handling (`DCMD` to OPC UA `Write`), rebirth handling, `bdSeq` management, reconnect logic, and store-and-forward are omitted.
- The Sparkplug protobuf field names and the helper conventions should be verified against the generated classes of the library version in use.

**Output** (conceptual): The broker receives `NBIRTH` and `DBIRTH` messages on start, then `DDATA` messages on OPC UA value changes, with `Quality` 192 while the OPC UA status is Good. If the gateway disconnects unexpectedly, the broker publishes the `NDEATH` Last Will.

### Command Writeback: DCMD to OPC UA

```mermaid
sequenceDiagram
    participant H as Host Application
    participant B as MQTT Broker
    participant G as Edge Gateway
    participant S as OPC UA Server
    H->>B: DCMD (metric: Drive/Speed/Setpoint = 1500)
    B-->>G: DCMD
    G->>G: Check authorization, range limits, allow-list
    alt Metric is writable and valid
        G->>S: Write (mapped NodeId, value)
        S-->>G: StatusCode Good
        G->>B: DDATA (new value, Quality Good)
    else Rejected
        G->>G: Log and audit
        G->>B: DDATA (unchanged value) or error metric
    end
    B-->>H: DDATA confirmation
```

**Command safety guidance**

| Concern | Recommendation |
| --- | --- |
| **Authorization** | Enforce broker ACLs so only approved principals can publish to `NCMD`/`DCMD`, and validate again in the gateway |
| **Allow-list** | Write only to explicitly mapped writable metrics; reject everything else |
| **Range and rate limits** | Apply engineering limits and rate limiting in the gateway, independent of the host |
| **Confirmation** | Use the resulting `DDATA` as confirmation, not the command arrival |
| **Safety functions** | Do not route safety-critical commands through an MQTT path unless the design has been assessed for that purpose [Inference] |
| **Methods** | Model OPC UA `Call` as a writable trigger metric plus parameter metrics, with result metrics returned through `DDATA` |
| **QoS/ordering** | MQTT does not give request/response semantics; design commands to be idempotent |

### Sparkplug vs OPC UA PubSub over MQTT

| Criterion | Sparkplug B | OPC UA PubSub over MQTT |
| --- | --- | --- |
| Governing body | Eclipse Foundation (and ISO/IEC 20237) | OPC Foundation (Part 14) |
| Topic scheme | Fixed `spBv1.0/...` | Configurable, with recommended schemes |
| State management | Birth/Death certificates, `STATE`, sequence numbers | Status messages and metadata messages |
| Payload | Protocol Buffers | UADP or JSON |
| Semantics | Flat metrics, templates | DataSetMetaData, UA types, potentially full Companion Spec models |
| Host ecosystem | SCADA/IIoT platforms with native Sparkplug support | OPC UA subscribers with PubSub support |
| Interop between them | Needs a gateway | Needs a gateway |
| Best fit | Plant-to-enterprise data distribution with state awareness | Preserving OPC UA semantics end to end over a broker |

Selection guidance: choose **Sparkplug** when consuming platforms speak Sparkplug natively and a flat metric model is sufficient; choose **OPC UA PubSub over MQTT** when OPC UA semantics and type information must survive transit; use a **gateway** when both ecosystems coexist. [Inference: ecosystem support changes over time, so verify product support]

### Security Architecture

| Layer | OPC UA Side | MQTT/Sparkplug Side |
| --- | --- | --- |
| **Transport** | SecureChannel (`SignAndEncrypt`) | TLS 1.2 or higher on port 8883 |
| **Authentication** | Application certificates, user tokens | Client certificates (mutual TLS), or username/password or token |
| **Authorization** | Roles, AccessLevel, permissions | Broker ACLs restricting `spBv1.0/<group>/...` topics per client |
| **Integrity of payload** | Signed messages | TLS only (Sparkplug has no message-level signing) |
| **Audit** | Audit events | Broker logs, gateway logs |

**Key Points**

- The gateway **terminates** two separate security contexts (OPC UA and MQTT). Compromise of the gateway exposes both.
- Sparkplug relies on the **broker's security configuration**. Payloads are protected in transit by TLS but are readable by the broker.
- Use **per-Edge-Node credentials** and **topic-scoped ACLs**: an Edge Node should publish only its own `NBIRTH`/`NDATA`/`DDATA` topics and subscribe only to its own `NCMD`/`DCMD` topics plus `STATE`.
- Restrict `NCMD`/`DCMD` publish rights to the Primary Host and operator systems.
- Protect the OPC UA client certificate and private key on the gateway (file permissions, TPM, or HSM).
- Place the gateway at a zone boundary consistent with IEC 62443 conduits, with outbound-only connections from the OT zone to the broker where feasible.

Example ACL intent (broker-specific syntax varies):

```plaintext
# Edge Node "Line2Gateway" (client id / certificate CN)
allow publish   spBv1.0/AcmeManila/NBIRTH/Line2Gateway
allow publish   spBv1.0/AcmeManila/NDEATH/Line2Gateway
allow publish   spBv1.0/AcmeManila/DBIRTH/Line2Gateway/#
allow publish   spBv1.0/AcmeManila/DDATA/Line2Gateway/#
allow subscribe spBv1.0/AcmeManila/NCMD/Line2Gateway
allow subscribe spBv1.0/AcmeManila/DCMD/Line2Gateway/#
allow subscribe spBv1.0/STATE/+
deny  all other
```

### Reliability and Performance

| Topic | Guidance |
| --- | --- |
| **Report by exception** | Use OPC UA subscriptions with deadbands so the gateway emits changes, not samples |
| **Publishing interval** | Do not set the OPC UA publishing interval faster than the signal needs; it drives gateway CPU and broker load |
| **Batching** | Combine multiple metric changes into one `DDATA` payload when they occur in the same cycle |
| **Aliases** | Use numeric aliases in `DDATA` to reduce bytes on constrained links; define them in births |
| **Payload size** | Keep within broker and client message size limits; large births (thousands of metrics) may need splitting across devices |
| **Store-and-forward** | Buffer during outages; mark replayed values `is_historical = true` so hosts do not treat them as live |
| **Rebirth storms** | Many hosts requesting rebirths simultaneously can overload the gateway; rate-limit rebirths |
| **Broker scaling** | Clustered or bridged brokers need Sparkplug-compatible behavior (retained and will messages, ordering per topic) |
| **Clock synchronization** | Use NTP/PTP on the gateway; Sparkplug timestamps are consumed directly by hosts |

Approximate message rate at the gateway:

$$R_{msg} = \sum_{i=1}^{N_{dev}} \frac{f_{change,i}}{k_{batch,i}}$$

where $f_{change,i}$ is the rate of value changes exceeding deadband on device $i$ and $k_{batch,i}$ is the average number of metrics batched per `DDATA` message. [Inference: realistic rates require measurement on the target system]

### Deployment Patterns

| Deployment | Description | Consideration |
| --- | --- | --- |
| **Gateway per line** | One Edge Node per line aggregating several OPC UA servers | Limits blast radius; simple naming |
| **Gateway per machine** | Edge software on an industrial PC next to each machine | More units to manage; fine-grained isolation |
| **Containerized edge** | Gateway runs in Docker/Kubernetes on an edge server | Persist PKI and buffer volumes; fixed hostnames in certificates |
| **Embedded in PLC or device** | Native Sparkplug client on the controller | Fewer hops; limited resources; vendor support dependent |
| **Redundant gateways** | Two gateways for one source | Sparkplug has defined behavior for redundant edge nodes only with care; avoid duplicate Edge Node IDs publishing simultaneously [Unverified: edge-node redundancy patterns in the current spec] |
| **Broker bridging** | Site broker bridges to a central or cloud broker | Preserve Sparkplug behavior and avoid topic loops |

### Design Checklist

1. **Decide the integration objective**: UNS feed, SCADA ingestion, cloud analytics, or command writeback.
2. **Choose the pattern**: Edge Gateway (P1), bidirectional (P2), or a mix.
3. **Define the naming model**: `group_id`, `edge_node_id`, `device_id`, and metric name paths.
4. **Define the mapping**: datatypes, units, ranges, quality, templates for structured data.
5. **Decide what to lose**: events, methods, history, and UA types that have no Sparkplug equivalent.
6. **Select sampling and deadband** per signal class.
7. **Design birth content** so every published metric is in the birth.
8. **Implement rebirth** and sequence-gap handling.
9. **Plan offline behavior**: buffer size, replay rate, historical flag.
10. **Secure both contexts**: OPC UA certificates and MQTT mutual TLS, broker ACLs, least-privilege command rights.
11. **Plan writeback controls**: allow-list, limits, audit.
12. **Test**: broker outages, gateway restarts, OPC UA server restarts, sequence gaps, rebirth requests, clock skew.
13. **Monitor**: connection state, queue depth, rebirth frequency, message rate, certificate expiry.

### Common Pitfalls

**Key Points**

- **Confusing Sparkplug with OPC UA PubSub over MQTT**: they use different payloads and topic rules and do not interoperate directly.
- **Publishing `DDATA` for metrics not declared in the birth**, which hosts may ignore or treat as errors.
- **Reusing OPC UA namespace indexes in metric names**, which change between servers or restarts; use stable, semantic names.
- **Dropping quality**: publishing the last value with Good quality while the OPC UA source is disconnected.
- **Losing source timestamps**: using the gateway's clock instead of the OPC UA `SourceTimestamp`.
- **Precision loss** from 100 ns OPC UA timestamps to millisecond Sparkplug timestamps, or from 64-bit integers handled as floating point by downstream JSON tools.
- **Ignoring `bdSeq` and `seq`**, which prevents hosts from detecting stale or missing state.
- **Duplicate Edge Node IDs** from two gateways, which causes death/birth flapping.
- **Treating MQTT as a reliable command channel** without idempotence or confirmation.
- **Overly permissive broker ACLs** letting any client publish commands.
- **Giant births** with tens of thousands of metrics that exceed message size limits or stall reconnections.
- **Replaying buffered data as live**, which corrupts trends and alarm logic when not flagged historical.
- **Expecting OPC UA events and alarms to flow automatically**, when Sparkplug has no native event model and needs explicit design.
- **Placing the broker's trust in the gateway's network without segmentation**, which widens the attack surface.

### Conclusion

OPC UA and MQTT Sparkplug integration typically places an **edge gateway** between OPC UA servers and an MQTT broker, acting as an OPC UA client southbound and a Sparkplug Edge Node northbound. The valuable work lies in the **mapping decisions** (names, datatypes, units, quality, timestamps, structured data), the **Sparkplug state discipline** (birth/death, sequence numbers, rebirth), **controlled writeback**, and **two-sided security** with broker ACLs and certificate management. OPC UA remains the richer semantic layer at the machine level, while Sparkplug gives IT and SCADA platforms a state-aware, bandwidth-efficient distribution layer. Choosing between Sparkplug and OPC UA PubSub over MQTT depends on which consumers must be served and how much OPC UA semantics need to survive the transit.

**Related Topics**

- Unified Namespace (UNS) architecture and topic design
- Sparkplug B specification details: Protobuf payload, templates, and rebirth behavior
- OPC UA PubSub (Part 14) over MQTT with UADP and JSON encodings
- OPC UA Aggregation and Gateway Patterns
- MQTT broker design: clustering, bridging, retained messages, and ACLs
- OPC UA information model mapping to flat metric models
- Store-and-forward and historian backfill design
- IEC 62443 zones, conduits, and edge gateway hardening
- Edge computing platforms and containerized gateway deployment
- Time synchronization and timestamp semantics in industrial IoT
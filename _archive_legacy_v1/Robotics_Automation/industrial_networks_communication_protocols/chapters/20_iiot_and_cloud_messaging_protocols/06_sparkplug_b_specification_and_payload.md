## Sparkplug B Specification and Payload


### Overview

MQTT is a publish/subscribe protocol in which clients exchange control packets with a central **broker**. It defines only the transport: topic strings and payload bytes are entirely up to the application. Three MQTT features matter for this topic:

- **QoS** levels: 0 is at most once, 1 is at least once.
- **Retained messages**: the broker stores the last message on a topic for future subscribers.
- **Last Will and Testament (LWT)**: a message the broker publishes on a client's behalf when the client disappears without sending a normal DISCONNECT.

Plain MQTT leaves four industrial gaps: no topic convention, no payload schema, no device-state model and no standard way to learn the current value of every tag. **Sparkplug** closes them.

Sparkplug is an open specification, now hosted by the Eclipse Foundation, that defines:

1. A **topic namespace** for industrial data and commands.
2. A **state management** model built on birth and death certificates.
3. A **payload format** (Sparkplug B), defined as Google Protocol Buffers (Protobuf) messages.

The original work came from Cirrus Link and was contributed to the Eclipse Foundation. Sparkplug 3.0 is the first version published under Eclipse governance, with a Technology Compatibility Kit (TCK) for conformance testing and a reference implementation called Eclipse Tahu. Sparkplug 3.0 has also been published as an ISO/IEC standard [Unverified: exact standard number and year, confirm before citing]. The namespace element `spBv1.0` identifies the Sparkplug B payload format. The older "Sparkplug A" (`spAv1.0`) is deprecated.

| Area | Plain MQTT | Sparkplug B |
| --- | --- | --- |
| Topic structure | Free-form | Fixed namespace: `spBv1.0/group/type/node[/device]` |
| Payload | Any bytes (JSON, CSV, binary) | Protobuf `Payload` with typed, timestamped metrics |
| Device online/offline | Application-defined | Standard NBIRTH, NDEATH, DBIRTH, DDEATH messages |
| Initial state of all tags | Not defined (retained messages per topic only) | Birth certificates publish the full metric list with types |
| Data publication style | Application-defined | Report by exception, tags published only on change |
| Out-of-order or lost data detection | Not defined | Sequence numbers (`seq`) and rebirth requests |
| Commands | Application-defined | NCMD and DCMD with standard control metrics |
| Host availability | Application-defined | `STATE` message from the Primary Host Application |
| Metadata (units, ranges, quality) | Not defined | Metric properties and metadata |

---

### Architecture and Roles

| Component | Role |
| --- | --- |
| **MQTT Server** (broker) | Routes messages. It must support the MQTT features Sparkplug depends on: QoS 0 and 1, retained messages, Last Will and wildcard subscriptions. A "Sparkplug Aware" broker can optionally add birth/death caching, which is vendor-specific. |
| **Edge Node** | An MQTT client that represents a gateway, PLC or software agent, and is identified by `group_id` plus `edge_node_id`. It owns an MQTT session, publishes node-level metrics and aggregates zero or more devices. |
| **Device** | A physical or logical sensor, drive or PLC attached to an Edge Node. A device has no MQTT session of its own. The Edge Node publishes on its behalf, so a device is identified by `device_id` within its Edge Node. |
| **Host Application** | A consumer such as SCADA, MES, historian or analytics. It subscribes to Sparkplug topics, tracks state from births and deaths, and sends commands. |
| **Primary Host Application** | A Host Application that an Edge Node is configured to treat as authoritative. It publishes `STATE` messages so Edge Nodes know whether it is online. |

Key design consequence: **Edge Nodes connect outward to the broker and publish without being polled**, so no inbound firewall ports are needed at the plant. Hosts can scale out, and several can consume the same data.

---

### Topic Namespace

#### Format



```
spBv1.0/{group_id}/{message_type}/{edge_node_id}[/{device_id}]
spBv1.0/STATE/{host_id}
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" font-family="sans-serif" font-size="12">
<title>Sparkplug B Topic Namespace (svg_diagram)</title>
<rect x="0" y="0" width="760" height="260" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="#000000">Sparkplug B Topic Namespace (svg_diagram)</text>
<rect x="20" y="50" width="110" height="44" fill="#e3f2fd" stroke="#1565c0" />
<text x="75" y="77" text-anchor="middle" fill="#000000" font-family="monospace">spBv1.0</text>
<text x="145" y="77" text-anchor="middle" fill="#000000" font-size="16">/</text>
<rect x="160" y="50" width="110" height="44" fill="#e8f5e9" stroke="#2e7d32" />
<text x="215" y="77" text-anchor="middle" fill="#000000" font-family="monospace">group_id</text>
<text x="285" y="77" text-anchor="middle" fill="#000000" font-size="16">/</text>
<rect x="300" y="50" width="130" height="44" fill="#fff3e0" stroke="#ef6c00" />
<text x="365" y="77" text-anchor="middle" fill="#000000" font-family="monospace">message_type</text>
<text x="445" y="77" text-anchor="middle" fill="#000000" font-size="16">/</text>
<rect x="460" y="50" width="130" height="44" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="525" y="77" text-anchor="middle" fill="#000000" font-family="monospace">edge_node_id</text>
<text x="605" y="77" text-anchor="middle" fill="#000000" font-size="16">/</text>
<rect x="620" y="50" width="120" height="44" fill="#ffffff" stroke="#6a1b9a" stroke-dasharray="6,3" />
<text x="680" y="77" text-anchor="middle" fill="#000000" font-family="monospace">device_id</text>
<text x="75" y="120" text-anchor="middle" fill="#000000">namespace</text>
<text x="75" y="136" text-anchor="middle" fill="#000000">version</text>
<text x="215" y="120" text-anchor="middle" fill="#000000">logical grouping</text>
<text x="215" y="136" text-anchor="middle" fill="#000000">e.g. Plant1</text>
<text x="365" y="120" text-anchor="middle" fill="#000000">NBIRTH, NDATA, NCMD,</text>
<text x="365" y="136" text-anchor="middle" fill="#000000">DBIRTH, DDATA, DCMD,</text>
<text x="365" y="152" text-anchor="middle" fill="#000000">NDEATH, DDEATH</text>
<text x="525" y="120" text-anchor="middle" fill="#000000">MQTT client / gateway</text>
<text x="525" y="136" text-anchor="middle" fill="#000000">e.g. Line2Gateway</text>
<text x="680" y="120" text-anchor="middle" fill="#000000">optional, only on</text>
<text x="680" y="136" text-anchor="middle" fill="#000000">D-type messages</text>
<rect x="20" y="180" width="720" height="60" fill="#fafafa" stroke="#9e9e9e" />
<text x="380" y="204" text-anchor="middle" fill="#000000" font-family="monospace">spBv1.0/Plant1/DDATA/Line2Gateway/PLC01</text>
<text x="380" y="226" text-anchor="middle" fill="#000000">Host state topic: spBv1.0/STATE/scada1</text>
</svg>

#### Message Types

| Type | Direction | Purpose | Has `device_id`? |
| --- | --- | --- | --- |
| `NBIRTH` | Edge Node to broker | Edge Node birth certificate: all node metrics with names, types and current values | No |
| `NDEATH` | Broker (as will) or Edge Node | Edge Node death certificate | No |
| `DBIRTH` | Edge Node to broker | Device birth certificate: all device metrics | Yes |
| `DDEATH` | Edge Node to broker | Device death: device no longer reachable | Yes |
| `NDATA` | Edge Node to broker | Node metric changes (report by exception) | No |
| `DDATA` | Edge Node to broker | Device metric changes | Yes |
| `NCMD` | Host to Edge Node | Command to a node, such as writing a metric or requesting a rebirth | No |
| `DCMD` | Host to Edge Node | Command to a device | Yes |
| `STATE` | Host | Host Application online/offline | No, uses `host_id` |

#### Naming Rules

- `group_id`, `edge_node_id` and `device_id` are UTF-8 strings and must not contain `+`, `/` or `#`, because those are MQTT topic delimiters and wildcards.
- `group_id` plus `edge_node_id` must be unique on the broker. `device_id` must be unique within its Edge Node.
- Use stable, hierarchical meaning: `group_id` for site or area, `edge_node_id` for the gateway, `device_id` for the machine.

#### Useful Subscriptions

| Subscriber | Filter | Meaning |
| --- | --- | --- |
| Host Application (all data) | `spBv1.0/#` | Everything in the namespace |
| Host Application (one site) | `spBv1.0/Plant1/#` | One group only |
| Edge Node | `spBv1.0/Plant1/NCMD/Line2Gateway`, `spBv1.0/Plant1/DCMD/Line2Gateway/+` | Commands for itself and its devices |
| Edge Node (with primary host) | `spBv1.0/STATE/scada1` | Host availability |

---

### MQTT Requirements Summary

| Message | QoS | Retain | Notes |
| --- | --- | --- | --- |
| NBIRTH | 0 | false | Published right after connecting and subscribing |
| NDEATH | 1 | false | Registered as the MQTT Will; contains only `bdSeq` |
| DBIRTH | 0 | false | Follows NBIRTH |
| DDEATH | 0 | false | Published by the Edge Node |
| NDATA, DDATA | 0 | false | Report by exception |
| NCMD, DCMD | 0 | false | Host to Edge Node |
| STATE | 1 | **true** | Also registered as the Host's MQTT Will |

Connection rules (MQTT 3.1.1 terms): Edge Nodes and Host Applications connect with **Clean Session = true**, so session persistence is deliberately not used. State is rebuilt through birth certificates, not through queued messages. A client on MQTT 5.0 uses Clean Start = 1 with Session Expiry Interval 0 to get equivalent behavior. Sparkplug 3.0 was written around MQTT 3.1.1, and the extent to which it endorses MQTT 5.0 features varies by specification version, so verify against the version you implement.

The Edge Node's NDEATH will is registered in CONNECT, so the broker publishes it if the Edge Node vanishes. A normal MQTT DISCONNECT discards the will, so a well-behaved Edge Node publishes NDEATH itself before a clean disconnect.

---

### Sequence Numbers

Sparkplug uses two independent counters, both wrapping at 256.

| Counter | Where | Purpose |
| --- | --- | --- |
| **`seq`** | Protobuf `Payload.seq` field in every Edge Node message except NDEATH | Orders messages within one MQTT session. NBIRTH always has `seq = 0`. |
| **`bdSeq`** | Metric named `bdSeq` (Int64) in NBIRTH and NDEATH | Pairs an NDEATH with the NBIRTH of the same session. |

$$seq_{n+1} = (seq_n + 1) \bmod 256$$



$$bdSeq_{new\ session} = (bdSeq_{previous} + 1) \bmod 256$$

Rules:

- `seq` counts every Edge Node message, including DBIRTH, DDEATH, NDATA and DDATA, in publication order. One counter covers the node and all its devices.
- `bdSeq` increments on every **new MQTT connection**. The will registered at CONNECT carries the new value, and the NBIRTH published on that connection carries the same value. A rebirth on the same connection reuses the current `bdSeq`.
- A Host that sees an NDEATH whose `bdSeq` does not match the last NBIRTH it stored can ignore it as stale. This happens when a delayed will from an old session arrives after a new NBIRTH.
- A Host that detects a `seq` gap can wait a configurable reorder timeout and then request a rebirth.

---

### State Management Lifecycle

```mermaid
sequenceDiagram
    participant H as Primary Host scada1
    participant B as MQTT Broker
    participant E as Edge Node Line2Gateway
    participant D as Device PLC01
    H->>B: CONNECT (Clean Session, Will STATE offline QoS 1 retained)
    H->>B: SUBSCRIBE spBv1.0/#
    H->>B: PUBLISH spBv1.0/STATE/scada1 online (QoS 1, retained)
    E->>B: CONNECT (Clean Session, Will NDEATH bdSeq=3 QoS 1)
    E->>B: SUBSCRIBE NCMD, DCMD/+, STATE/scada1
    B-->>E: retained STATE online
    E->>B: PUBLISH NBIRTH (seq 0, bdSeq=3, all node metrics)
    B->>H: NBIRTH
    E->>D: Scan device
    E->>B: PUBLISH DBIRTH PLC01 (seq 1, all device metrics)
    B->>H: DBIRTH
    E->>B: PUBLISH DDATA PLC01 (seq 2, changed metric by alias)
    B->>H: DDATA
    H->>B: PUBLISH NCMD (Node Control/Rebirth = true)
    B->>E: NCMD
    E->>B: PUBLISH NBIRTH (seq 0, bdSeq=3) then DBIRTH
    Note over E: Power or link lost, no DISCONNECT
    B->>H: NDEATH (bdSeq=3, from Will)
    Note over H: Mark node and all devices stale
```

#### Edge Node Connection Sequence

1. Compute the new `bdSeq` and reset `seq` to 0.
2. CONNECT with Clean Session true, a finite Keep Alive and the NDEATH will (QoS 1, retain false, payload containing only the `bdSeq` metric).
3. SUBSCRIBE to its own `NCMD` and `DCMD` topics, and to the `STATE` topic if a primary host is configured.
4. If a primary host is configured, wait for its `online` STATE. Sparkplug treats publishing data to a host that is not online as undesirable.
5. PUBLISH NBIRTH (`seq = 0`).
6. PUBLISH a DBIRTH for each device.
7. Enter steady state, publishing NDATA and DDATA on change.

#### Host Application Connection Sequence

1. CONNECT with Clean Session true and a will on `spBv1.0/STATE/{host_id}` carrying an offline JSON payload, QoS 1, retained.
2. SUBSCRIBE to `spBv1.0/#` (or narrower filters).
3. PUBLISH the retained online STATE message. The timestamp in the will and in the birth should be the same value, so Edge Nodes can discard stale state messages; verify this against the spec text for your version.
4. Edge Nodes see the online STATE and publish births. The Host may also send NCMD rebirth requests to nodes it has not heard from.

#### STATE Payload

STATE payloads are **JSON, not Protobuf**, in Sparkplug 3.0:

```json
{"online": true, "timestamp": 1700000000000}
```

Earlier Sparkplug versions (2.2) used plain `ONLINE`/`OFFLINE` strings on `STATE/{host_id}` without the `spBv1.0/` prefix. Mixed-version deployments must account for this difference.

#### Primary Host Behavior

If an Edge Node is configured with a primary host and sees that host's STATE go offline (or its retained STATE is offline on connect), the Edge Node ends its session (publishing NDEATH itself, then disconnecting) and reconnects to the same or another broker according to its configuration. This prevents a node from spending bandwidth on data no authoritative host is recording. The `Node Control/Next Server` metric lets a Host tell a node to move to its next configured broker.

#### Host Message Handling

```mermaid
flowchart TD
    A["Message received on spBv1.0/#"] --> B{"Message type"}
    B -- "NBIRTH" --> C["Store metric names, aliases, types; set expected seq to 1; node online"]
    B -- "DBIRTH" --> D["Store device metrics; check seq; device online"]
    B -- "NDEATH" --> E{"bdSeq matches last NBIRTH?"}
    E -- "Yes" --> F["Mark node and all devices stale"]
    E -- "No" --> G["Ignore as stale will"]
    B -- "DDEATH" --> H["Mark device metrics stale"]
    B -- "NDATA or DDATA" --> I{"seq equals expected?"}
    I -- "Yes" --> J{"All aliases known from birth?"}
    I -- "No" --> K["Wait reorder timeout, then publish NCMD rebirth request"]
    J -- "Yes" --> L["Resolve alias to name, update value, quality, timestamp"]
    J -- "No" --> K
```

---

### Sparkplug B Payload

#### Protobuf Schema

The Sparkplug B payload is defined in `sparkplug_b.proto` (Protobuf **proto2** syntax, with `optional` fields), distributed with Eclipse Tahu. The following is a structural reproduction. Consult the official file for the authoritative version and options such as package and language-specific settings.

```protobuf
syntax = "proto2";

message Payload {
  message Template {
    message Parameter {
      optional string name = 1;
      optional uint32 type = 2;
      oneof value {
        uint32 int_value = 3;
        uint64 long_value = 4;
        float  float_value = 5;
        double double_value = 6;
        bool   boolean_value = 7;
        string string_value = 8;
        ParameterValueExtension extension_value = 9;
      }
      message ParameterValueExtension { extensions 1 to max; }
    }
    optional string version = 1;
    repeated Metric metrics = 2;
    repeated Parameter parameters = 3;
    optional string template_ref = 4;
    optional bool is_definition = 5;
    extensions 6 to max;
  }

  message DataSet {
    message DataSetValue {
      oneof value {
        uint32 int_value = 1;
        uint64 long_value = 2;
        float  float_value = 3;
        double double_value = 4;
        bool   boolean_value = 5;
        string string_value = 6;
        DataSetValueExtension extension_value = 7;
      }
      message DataSetValueExtension { extensions 1 to max; }
    }
    message Row {
      repeated DataSetValue elements = 1;
      extensions 2 to max;
    }
    optional uint64 num_of_columns = 1;
    repeated string columns = 2;
    repeated uint32 types = 3;
    repeated Row rows = 4;
    extensions 5 to max;
  }

  message PropertyValue {
    optional uint32 type = 1;
    optional bool is_null = 2;
    oneof value {
      uint32 int_value = 3;
      uint64 long_value = 4;
      float  float_value = 5;
      double double_value = 6;
      bool   boolean_value = 7;
      string string_value = 8;
      PropertySet propertyset_value = 9;
      PropertySetList propertysets_value = 10;
      PropertyValueExtension extension_value = 11;
    }
    message PropertyValueExtension { extensions 1 to max; }
  }

  message PropertySet {
    repeated string keys = 1;
    repeated PropertyValue values = 2;
    extensions 3 to max;
  }

  message PropertySetList {
    repeated PropertySet propertyset = 1;
    extensions 2 to max;
  }

  message MetaData {
    optional bool   is_multi_part = 1;
    optional string content_type = 2;
    optional uint64 size = 3;
    optional uint64 seq = 4;
    optional string file_name = 5;
    optional string file_type = 6;
    optional string md5 = 7;
    optional string description = 8;
    extensions 9 to max;
  }

  message Metric {
    optional string   name = 1;
    optional uint64   alias = 2;
    optional uint64   timestamp = 3;
    optional uint32   datatype = 4;
    optional bool     is_historical = 5;
    optional bool     is_transient = 6;
    optional bool     is_null = 7;
    optional MetaData metadata = 8;
    optional PropertySet properties = 9;
    oneof value {
      uint32   int_value = 10;
      uint64   long_value = 11;
      float    float_value = 12;
      double   double_value = 13;
      bool     boolean_value = 14;
      string   string_value = 15;
      bytes    bytes_value = 16;
      DataSet  dataset_value = 17;
      Template template_value = 18;
      MetricValueExtension extension_value = 19;
    }
    message MetricValueExtension { extensions 1 to max; }
  }

  optional uint64 timestamp = 1;
  repeated Metric metrics = 2;
  optional uint64 seq = 3;
  optional string uuid = 4;
  optional bytes  body = 5;
  extensions 6 to max;
}
```

#### Top-Level Payload Fields

| Field | Number | Type | Meaning |
| --- | --- | --- | --- |
| `timestamp` | 1 | uint64 | Time the payload was sent, in **milliseconds since the Unix epoch (UTC)** |
| `metrics` | 2 | repeated Metric | The data items |
| `seq` | 3 | uint64 | Sequence number 0 to 255 (absent in NDEATH) |
| `uuid` | 4 | string | Payload identifier. Used as a marker for compressed payloads |
| `body` | 5 | bytes | Free-form bytes. Holds the compressed content when the payload is compressed |

#### Metric Fields

| Field | Number | Type | Meaning |
| --- | --- | --- | --- |
| `name` | 1 | string | Metric name. Required in birth messages. Hierarchy is conventionally expressed with `/` (for example `Motor/Speed`). May be omitted in DATA and CMD messages when an alias is established |
| `alias` | 2 | uint64 | Numeric shorthand for the name, established in a birth message and used afterward |
| `timestamp` | 3 | uint64 | Time of the value, in milliseconds since the epoch. Should reflect when the value was sampled |
| `datatype` | 4 | uint32 | Sparkplug data type enumeration value (table below) |
| `is_historical` | 5 | bool | The value is a buffered, past value (store and forward), not a current one |
| `is_transient` | 6 | bool | The value is not intended to be persisted by the Host, typically a one-shot event or trigger |
| `is_null` | 7 | bool | The metric has no value. Use instead of a value field |
| `metadata` | 8 | MetaData | Extra description for blobs and files, such as content type, size, file name and multi-part info |
| `properties` | 9 | PropertySet | Key/value metadata about the metric, such as engineering units and quality |
| `value` (oneof) | 10 to 19 | varies | The value, in the field matching the datatype |

#### Data Types

| Value | Type | Protobuf value field |
| --- | --- | --- |
| 0 | Unknown | none |
| 1 | Int8 | `int_value` |
| 2 | Int16 | `int_value` |
| 3 | Int32 | `int_value` |
| 4 | Int64 | `long_value` |
| 5 | UInt8 | `int_value` |
| 6 | UInt16 | `int_value` |
| 7 | UInt32 | `int_value` |
| 8 | UInt64 | `long_value` |
| 9 | Float | `float_value` |
| 10 | Double | `double_value` |
| 11 | Boolean | `boolean_value` |
| 12 | String | `string_value` |
| 13 | DateTime | `long_value` (milliseconds since epoch) |
| 14 | Text | `string_value` |
| 15 | UUID | `string_value` |
| 16 | DataSet | `dataset_value` |
| 17 | Bytes | `bytes_value` |
| 18 | File | `bytes_value` (with `metadata`) |
| 19 | Template | `template_value` |
| 20 | PropertySet | (property values only) |
| 21 | PropertySetList | (property values only) |
| 22 to 34 | Int8Array, Int16Array, Int32Array, Int64Array, UInt8Array, UInt16Array, UInt32Array, UInt64Array, FloatArray, DoubleArray, BooleanArray, StringArray, DateTimeArray | `bytes_value` |

Encoding notes:

- **Signed integers** are carried in the unsigned Protobuf field of the same width class. A negative value is reinterpreted as the two's-complement unsigned value of its declared bit width, so Int32 `-1` is stored as `4294967295`. Receivers must cast back using the declared datatype.
- **Array types** (added in Sparkplug 3.0) are packed into `bytes_value`. Numeric arrays are concatenated little-endian elements. BooleanArray is a count followed by bit-packed values. StringArray is concatenated null-terminated strings. Verify the exact layouts in the specification before implementing them by hand. The Tahu libraries provide helpers.
- **DateTime** is a uint64 of milliseconds since the epoch, not a formatted string.

#### Metric Properties

`PropertySet` holds parallel `keys` and `values` lists, and a value can itself be a `PropertySet`, allowing nesting. Commonly used property names include `Quality`, `engUnit`, `engLow`, `engHigh`, `Description`, `Documentation` and `enumLookup`. `Quality` is defined by the specification with standardized codes, for example 192 widely used to mean Good in OPC-style tooling [Unverified: confirm the code table in your spec version]. The other names are conventions used by common platforms such as Ignition, not necessarily mandated by the specification [Unverified].

#### DataSet

A `DataSet` is a table: `columns` (names), `types` (datatype per column) and `rows`, each row holding one value per column. It carries recipes, trend buffers or batch reports as a single metric.

#### Templates (User-Defined Types)

A `Template` describes a reusable structure, such as a "Motor" with `Speed`, `Current` and `RunStatus`:

- A **definition** has `is_definition = true` and is published in the NBIRTH (or DBIRTH) as a metric of type Template, listing member metrics and parameters.
- An **instance** has `template_ref` pointing to the definition's name, carries current member values and can override parameters.
- Instances can be nested.

Templates let a Host instantiate one tag model for many identical machines instead of re-declaring each tag.

#### Metadata for Files and Blobs

`MetaData` fields such as `is_multi_part`, `size`, `seq`, `file_name`, `file_type` and `md5` let large binary content (firmware images, recipes) be sent in parts over a message size-limited link.

#### Payload Compression

A sender can compress the serialized payload. The outer `Payload` then carries `uuid = "SPBV1.0_COMPRESSED"`, the compressed bytes in `body`, and a metric named `algorithm` (String, such as `DEFLATE` or `GZIP`) identifying the algorithm. Receivers decompress `body` and parse the result as a normal `Payload`. Compression helps on large DataSets and birth certificates, but adds CPU cost and offers little on small data messages.

---

### Standard Metrics

| Metric name | Type | Sent in | Meaning |
| --- | --- | --- | --- |
| `bdSeq` | Int64 | NBIRTH, NDEATH | Birth/death sequence pairing (see above) |
| `Node Control/Rebirth` | Boolean | NBIRTH (value false), NCMD (value true) | A Host sets it true to ask the Edge Node to republish all births. Sparkplug 3.0 requires Edge Nodes to support this |
| `Node Control/Next Server` | Boolean | NBIRTH, NCMD | Request to move to the next configured MQTT server |
| `Node Control/Reboot` | Boolean | NBIRTH, NCMD | Request to reboot the Edge Node |
| `Node Control/Scan Rate` | Int64 | NBIRTH, NCMD | Polling or scan interval in milliseconds |
| `Properties/Hardware Make` etc. | String | NBIRTH | Optional descriptive node metrics. Commonly `Hardware Make`, `Hardware Model`, `OS` and `OS Version` |

Device-level control metrics follow the same naming idea with a `Device Control/` prefix [Inference: availability and exact names vary by implementation].

---

### Birth Certificates and Aliases

The birth certificate is Sparkplug's central idea. NBIRTH and DBIRTH carry **every** metric the node or device will ever publish, each with:

- `name`, `datatype` and current value, and optionally properties.
- Optionally an `alias`, a numeric shorthand that later DATA messages use in place of the name.

A Host receiving a birth therefore has the complete tag list, types and initial values with no polling. Subsequent DATA messages carry only metrics that **changed**, which is **report by exception**.

Rules of thumb:

- DATA messages may only contain metrics that were declared in the most recent birth. An unknown metric in a DATA message indicates lost or out-of-order state, and the Host should request a rebirth.
- An alias is unique within the scope (Edge Node or device) that declared it.
- Adding or removing metrics at runtime means republishing the birth. For a device, publish DDEATH followed by a new DBIRTH. For a node, publish a fresh NBIRTH sequence.

#### Size Savings from Aliases

With Protobuf, a name field costs a 1-byte tag, a length varint and the name bytes. An alias costs a 1-byte tag plus a varint of $a$ bytes (1 byte below 128, 2 bytes below 16,384). For a metric name of $L$ bytes (with $L < 128$), the saving per metric per DATA message is:

$$S \approx (L + 2) - (1 + a) = L + 1 - a$$

**Example:** for $L = 30$ and $a = 1$, $S = 30$ bytes per metric update. If a node publishes 500 metric updates per second, the saving is $500 \times 30 \times 3600 = 54{,}000{,}000$ bytes, about 54 MB per hour, before TCP and TLS overhead.

---

### Payload Examples

#### Readable Renderings

The following are **JSON renderings for readability**. On the wire the payload is binary Protobuf.

**Example** (NBIRTH, topic `spBv1.0/Plant1/NBIRTH/Line2Gateway`)

```json
{
  "timestamp": 1700000000000,
  "seq": 0,
  "metrics": [
    {"name": "bdSeq", "datatype": 4, "long_value": 3, "timestamp": 1700000000000},
    {"name": "Node Control/Rebirth", "datatype": 11, "boolean_value": false, "timestamp": 1700000000000},
    {"name": "Node Control/Scan Rate", "datatype": 4, "long_value": 1000, "timestamp": 1700000000000},
    {"name": "Properties/Hardware Make", "datatype": 12, "string_value": "AcmeEdge", "timestamp": 1700000000000},
    {"name": "Uptime", "alias": 1, "datatype": 4, "long_value": 0, "timestamp": 1700000000000}
  ]
}
```

**Example** (DBIRTH, topic `spBv1.0/Plant1/DBIRTH/Line2Gateway/PLC01`)

```json
{
  "timestamp": 1700000000100,
  "seq": 1,
  "metrics": [
    {"name": "Motor/Speed", "alias": 1, "datatype": 3, "int_value": 210,
     "timestamp": 1700000000100,
     "properties": {"keys": ["engUnit", "engHigh"],
                    "values": [{"type": 12, "string_value": "rpm"},
                               {"type": 3,  "int_value": 3000}]}},
    {"name": "Motor/Running", "alias": 2, "datatype": 11, "boolean_value": true,
     "timestamp": 1700000000100},
    {"name": "Motor/Setpoint", "alias": 3, "datatype": 9, "float_value": 75.0,
     "timestamp": 1700000000100}
  ]
}
```

**Example** (DDATA, topic `spBv1.0/Plant1/DDATA/Line2Gateway/PLC01`). Only the changed metric is sent, by alias.

```json
{
  "timestamp": 1700000000000,
  "seq": 5,
  "metrics": [
    {"alias": 1, "datatype": 3, "int_value": 215}
  ]
}
```

**Example** (NDEATH will, topic `spBv1.0/Plant1/NDEATH/Line2Gateway`). It has no `seq` and exactly the `bdSeq` metric.

```json
{
  "metrics": [
    {"name": "bdSeq", "datatype": 4, "long_value": 3}
  ]
}
```

**Example** (NCMD rebirth request, topic `spBv1.0/Plant1/NCMD/Line2Gateway`)

```json
{
  "timestamp": 1700000005000,
  "metrics": [
    {"name": "Node Control/Rebirth", "datatype": 11, "boolean_value": true,
     "timestamp": 1700000005000}
  ]
}
```

#### Byte-Level Wire Example

The DDATA payload above, with a metric whose alias is 1, datatype Int32 (3) and value 215, serializes to 18 bytes:



```
08 80 D0 95 FF BC 31     field 1 (timestamp), varint 1700000000000
12 07                    field 2 (metrics), length 7
   10 01                   Metric.alias = 1
   20 03                   Metric.datatype = 3 (Int32)
   50 D7 01                Metric.int_value = 215 (field 10, varint D7 01)
18 05                    field 3 (seq) = 5
```

A comparable JSON message such as `{"timestamp":1700000000000,"metrics":[{"name":"Motor/Speed","value":215}],"seq":5}` is roughly 80 bytes, so the Protobuf encoding is about a quarter of the size even before accounting for type information. The topic (`spBv1.0/Plant1/DDATA/Line2Gateway/PLC01`, 39 bytes) is additional to both.

---

### Timing and Failure Detection

NDEATH is only published by the broker after the MQTT layer detects the failure, so Keep Alive directly bounds how quickly a Host learns an Edge Node is gone. With an MQTT Keep Alive of $K$ seconds, the broker treats a silent client as dead after $1.5K$ seconds:

$$T_{NDEATH} \le 1.5K + \text{network delay}$$

A clean TCP close is noticed immediately. Choose $K$ below the shortest NAT or firewall idle timeout on the path, and balance faster detection against bandwidth on metered links. Sparkplug leaves the value to the deployment.

---

### Implementation Examples

API names below follow paho-mqtt 2.x and the Protobuf Python runtime. Verify them against your installed versions.

#### Generating Payload Classes

```bash
# Obtain sparkplug_b.proto from the Eclipse Tahu repository, then:
pip install protobuf paho-mqtt
protoc --python_out=. sparkplug_b.proto   # produces sparkplug_b_pb2.py
```

#### Python Edge Node

```python
import time
import paho.mqtt.client as mqtt
import sparkplug_b_pb2 as sp

NS, GROUP, NODE, DEVICE = "spBv1.0", "Plant1", "Line2Gateway", "PLC01"

# Sparkplug datatype enumeration values
INT32, INT64, FLOAT, BOOLEAN, STRING = 3, 4, 9, 11, 12

bd_seq = 0
seq = 0


def now_ms():
    return int(time.time() * 1000)


def next_seq():
    global seq
    s = seq
    seq = (seq + 1) % 256
    return s


def topic(msg_type, device=None):
    t = f"{NS}/{GROUP}/{msg_type}/{NODE}"
    return f"{t}/{device}" if device else t


def add_metric(payload, datatype, value, name=None, alias=None):
    m = payload.metrics.add()
    if name is not None:
        m.name = name
    if alias is not None:
        m.alias = alias
    m.timestamp = now_ms()
    m.datatype = datatype
    if datatype == INT32:
        m.int_value = value & 0xFFFFFFFF            # signed -> unsigned
    elif datatype == INT64:
        m.long_value = value & 0xFFFFFFFFFFFFFFFF
    elif datatype == FLOAT:
        m.float_value = value
    elif datatype == BOOLEAN:
        m.boolean_value = value
    elif datatype == STRING:
        m.string_value = value
    return m


def ndeath_payload():
    p = sp.Payload()
    add_metric(p, INT64, bd_seq, name="bdSeq")      # no seq, no other metrics
    return p.SerializeToString()


def publish_births(client):
    global seq
    seq = 0                                          # NBIRTH always seq 0
    nb = sp.Payload()
    nb.timestamp = now_ms()
    nb.seq = next_seq()
    add_metric(nb, INT64, bd_seq, name="bdSeq")
    add_metric(nb, BOOLEAN, False, name="Node Control/Rebirth")
    add_metric(nb, INT64, 0, name="Uptime", alias=1)
    client.publish(topic("NBIRTH"), nb.SerializeToString(), qos=0, retain=False)

    db = sp.Payload()
    db.timestamp = now_ms()
    db.seq = next_seq()
    add_metric(db, INT32, 210, name="Motor/Speed", alias=1)
    add_metric(db, BOOLEAN, True, name="Motor/Running", alias=2)
    client.publish(topic("DBIRTH", DEVICE), db.SerializeToString(), qos=0, retain=False)


def publish_speed(client, rpm):
    d = sp.Payload()
    d.timestamp = now_ms()
    d.seq = next_seq()
    add_metric(d, INT32, rpm, alias=1)               # alias only, name omitted
    client.publish(topic("DDATA", DEVICE), d.SerializeToString(), qos=0, retain=False)


def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        return
    client.subscribe(topic("NCMD"), qos=0)
    client.subscribe(topic("DCMD", "+"), qos=0)
    publish_births(client)


def on_message(client, userdata, msg):
    p = sp.Payload()
    p.ParseFromString(msg.payload)
    if msg.topic == topic("NCMD"):
        for m in p.metrics:
            if m.name == "Node Control/Rebirth" and m.boolean_value:
                publish_births(client)               # same bdSeq, seq restarts at 0


def on_disconnect(client, userdata, flags, reason_code, properties):
    # New MQTT session -> new bdSeq, so the will must be re-registered.
    # paho reuses the stored will on automatic reconnect, so update it here.
    global bd_seq
    bd_seq = (bd_seq + 1) % 256
    client.will_set(topic("NDEATH"), ndeath_payload(), qos=1, retain=False)


client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                     client_id=NODE, protocol=mqtt.MQTTv311, clean_session=True)
client.on_connect = on_connect
client.on_message = on_message
client.on_disconnect = on_disconnect
client.will_set(topic("NDEATH"), ndeath_payload(), qos=1, retain=False)
client.connect("broker.plant.local", 1883, keepalive=30)
client.loop_start()

try:
    while True:
        time.sleep(1)
        publish_speed(client, 215)   # in a real node, publish only on change
except KeyboardInterrupt:
    # A normal DISCONNECT discards the will, so send NDEATH explicitly first
    client.publish(topic("NDEATH"), ndeath_payload(), qos=1).wait_for_publish()
    client.disconnect()
```

Automatic-reconnect behavior differs between client libraries, and some reuse the will registered on the first connection. Confirm your library updates the will (and therefore `bdSeq`) on each new connection.

#### Python Host Application

```python
import json
import time
import paho.mqtt.client as mqtt
import sparkplug_b_pb2 as sp

HOST_ID = "scada1"
STATE_TOPIC = f"spBv1.0/STATE/{HOST_ID}"

aliases = {}     # (group, node, device) -> {alias: metric name}
last_seq = {}    # (group, node) -> last seen seq


def now_ms():
    return int(time.time() * 1000)


def request_rebirth(client, group, node):
    p = sp.Payload()
    p.timestamp = now_ms()
    m = p.metrics.add()
    m.name = "Node Control/Rebirth"
    m.timestamp = now_ms()
    m.datatype = 11
    m.boolean_value = True
    client.publish(f"spBv1.0/{group}/NCMD/{node}", p.SerializeToString(), qos=0)


def on_connect(client, userdata, flags, reason_code, properties):
    client.subscribe("spBv1.0/#", qos=0)
    client.publish(STATE_TOPIC,
                   json.dumps({"online": True, "timestamp": userdata["ts"]}),
                   qos=1, retain=True)


def on_message(client, userdata, msg):
    parts = msg.topic.split("/")
    if parts[1] == "STATE":
        return
    group, mtype, node = parts[1], parts[2], parts[3]
    device = parts[4] if len(parts) > 4 else None
    p = sp.Payload()
    p.ParseFromString(msg.payload)

    if mtype == "NDEATH":
        print(f"{group}/{node} OFFLINE: mark all metrics stale")
        return

    # Sequence tracking (NDEATH carries no seq)
    if mtype == "NBIRTH":
        last_seq[(group, node)] = p.seq          # expected to be 0
    else:
        expected = (last_seq.get((group, node), -1) + 1) % 256
        if p.seq != expected:
            request_rebirth(client, group, node)
            return
        last_seq[(group, node)] = p.seq

    key = (group, node, device)
    if mtype in ("NBIRTH", "DBIRTH"):
        aliases[key] = {m.alias: m.name for m in p.metrics if m.HasField("alias")}

    for m in p.metrics:
        name = m.name or aliases.get(key, {}).get(m.alias)
        if name is None:
            request_rebirth(client, group, node)  # metric not in birth
            return
        field = m.WhichOneof("value")
        value = None if m.is_null or field is None else getattr(m, field)
        print(f"{msg.topic} {name} = {value} (type {m.datatype})")


ts = now_ms()
client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                     client_id=HOST_ID, protocol=mqtt.MQTTv311, clean_session=True,
                     userdata={"ts": ts})
client.on_connect = on_connect
client.on_message = on_message
# Will uses the same timestamp as the online message
client.will_set(STATE_TOPIC, json.dumps({"online": False, "timestamp": ts}),
                qos=1, retain=True)
client.connect("broker.plant.local", 1883, keepalive=30)
client.loop_forever()
```

This sketch omits the reorder timeout, per-metric stale handling and signed-integer reinterpretation. A production Host should cast integer values by their declared datatype.

#### Inspecting Traffic from the Command Line

Sparkplug payloads are binary, so plain `mosquitto_sub` prints unreadable output. Print the payload as hex, or use a Sparkplug-aware client such as a Tahu-based tool or MQTT Explorer with a Sparkplug decoder:

```bash
mosquitto_sub -h broker.plant.local -t 'spBv1.0/#' -F '%t %x' -v
mosquitto_sub -h broker.plant.local -t 'spBv1.0/STATE/#' -v   # JSON, readable
```

Format specifiers can differ between Mosquitto releases, so confirm with `--help`.

---

### Broker and Security Configuration

#### Topic ACLs

Commands can change physical outputs, so access control on the namespace is a safety control, not only a security one. A pattern-based Mosquitto ACL example:

```conf
# Edge Node "Line2Gateway": publish its own data, read its own commands
user Line2Gateway
topic write spBv1.0/Plant1/NBIRTH/Line2Gateway
topic write spBv1.0/Plant1/NDEATH/Line2Gateway
topic write spBv1.0/Plant1/NDATA/Line2Gateway
topic write spBv1.0/Plant1/DBIRTH/Line2Gateway/#
topic write spBv1.0/Plant1/DDEATH/Line2Gateway/#
topic write spBv1.0/Plant1/DDATA/Line2Gateway/#
topic read  spBv1.0/Plant1/NCMD/Line2Gateway
topic read  spBv1.0/Plant1/DCMD/Line2Gateway/#
topic read  spBv1.0/STATE/scada1

# Host "scada1": read all data, write commands and its own STATE
user scada1
topic read  spBv1.0/#
topic write spBv1.0/+/NCMD/#
topic write spBv1.0/+/DCMD/#
topic write spBv1.0/STATE/scada1
```

Syntax follows Mosquitto's `acl_file` format. Other brokers (EMQX, HiveMQ, VerneMQ) use different mechanisms.

#### Hardening Notes

- Use TLS for every connection, and client certificates or strong credentials per Edge Node.
- Restrict `NCMD` and `DCMD` publishing to authorized Hosts only.
- Bind `edge_node_id` to the authenticated identity so one node cannot publish as another.
- Limit who may publish to `spBv1.0/STATE/#`, because a forged `offline` or `online` can make Edge Nodes disconnect or publish to an unintended host.
- Set broker limits on message size, in-flight messages and connection rate to contain misbehaving clients.

---

### Design Patterns and Best Practices

| Area | Recommendation |
| --- | --- |
| Namespace design | `group_id` for site or area, `edge_node_id` for the gateway, `device_id` for each machine. Keep names short and stable, since they appear in every topic |
| Metric naming | Use `/` as a hierarchy separator (`Motor/Speed`) and keep names stable across firmware versions |
| Aliases | Always define aliases for metrics that change frequently |
| Publishing | Report by exception with a deadband for analog values. Optionally send periodic full values as a safety net [Inference: a design choice, not a spec requirement] |
| Timestamps | Timestamp metrics at the time of sampling, in UTC milliseconds, and keep edge clocks synchronized (NTP or PTP) |
| Store and forward | Buffer data when the broker or primary host is unreachable, then publish it with `is_historical = true` after rebirth so the Host can treat it as history |
| Templates | Model repeated equipment (motors, pumps, valves) as Templates, and instantiate per machine |
| Scaling Hosts | Hosts can use MQTT 5.0 shared subscriptions for load balancing only if the broker and Sparkplug version support that pattern [Unverified]. Otherwise partition by `group_id` |
| Broker topology | Put brokers close to the plant for low latency, and bridge or cluster upward. Keep Sparkplug state semantics in mind, because retained `STATE` messages and birth/death ordering must survive any bridge |
| Redundancy | Run multiple broker endpoints and let Edge Nodes fail over using the configured server list and `Node Control/Next Server` |
| Conformance | Run the Sparkplug TCK against your Edge Node and Host implementations before deployment |

---

### Testing and Observing Behavior

**Output**

A Host log during a normal start, a data change, a rebirth and a power loss might look like this:



```
spBv1.0/Plant1/NBIRTH/Line2Gateway                 bdSeq = 3 (type 4)
spBv1.0/Plant1/NBIRTH/Line2Gateway                 Node Control/Rebirth = False (type 11)
spBv1.0/Plant1/DBIRTH/Line2Gateway/PLC01           Motor/Speed = 210 (type 3)
spBv1.0/Plant1/DDATA/Line2Gateway/PLC01            Motor/Speed = 215 (type 3)    <- alias 1 resolved
Line2Gateway: seq gap detected, NCMD rebirth requested
spBv1.0/Plant1/NBIRTH/Line2Gateway                 bdSeq = 3 (type 4)            <- rebirth, same bdSeq
Plant1/Line2Gateway OFFLINE: mark all metrics stale                               <- NDEATH from will
```

| Test | Procedure | Expected result |
| --- | --- | --- |
| Normal birth | Start an Edge Node with a Host online | NBIRTH (`seq 0`) then DBIRTH (`seq 1`) per device |
| Ungraceful death | Kill the Edge Node process or cut its link | NDEATH with matching `bdSeq` within roughly $0.5K$ to $1.5K$ seconds |
| Graceful shutdown | Stop the node through its normal exit path | Node publishes its own NDEATH before DISCONNECT |
| Reconnect | Restore the link | `bdSeq` incremented, new NBIRTH with `seq 0` |
| Rebirth | Publish NCMD with `Node Control/Rebirth = true` | Full set of births republished, same `bdSeq` |
| Sequence gap | Drop or reorder one DATA message in a test harness | Host requests rebirth after its reorder timeout |
| Unknown metric | Send DDATA with an undefined alias | Host requests rebirth |
| Primary host loss | Stop the Primary Host, leaving its STATE offline | Edge Node disconnects and does not publish births until a host is online |
| ACL enforcement | Attempt NCMD publish from an Edge Node credential | Publish is denied by the broker |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Reusing one `bdSeq` across reconnects | Hosts cannot tell stale NDEATH from current, or drop valid ones | Increment `bdSeq` on every new MQTT connection and re-register the will |
| NBIRTH `seq` not 0, or `seq` not incrementing across all node and device messages | Host flags sequence errors and keeps requesting rebirths | Use one counter per Edge Node, reset at each NBIRTH |
| Forgetting the explicit NDEATH before a clean DISCONNECT | Host sees no death and keeps stale "online" state | Publish NDEATH (QoS 1) and then disconnect |
| Sending DATA for metrics missing from the birth | Hosts reject it or request rebirth | Declare all metrics in the birth, and rebirth when the metric set changes |
| Using aliases that collide within a scope | Wrong values attributed to wrong tags | Keep aliases unique within each node or device |
| Treating signed integers as plain unsigned | Negative values appear as large positive ones | Cast using the declared datatype (Int8/16/32/64) |
| Timestamps in seconds or local time | Historian misorders data | Use UTC milliseconds since the Unix epoch |
| Using persistent sessions | Stale queued data confuses state | Use Clean Session true (Clean Start 1, expiry 0 on MQTT 5.0) |
| Publishing births with retain = true | Stale births served to new subscribers after a node died | Births are not retained. Use rebirth requests to refresh state |
| Plain-string `ONLINE` STATE on Sparkplug 3.0 systems | Interoperability failure | Use the JSON `{"online": ..., "timestamp": ...}` payload and `spBv1.0/STATE/{host_id}` |
| Wildcard characters or `/` in IDs | Broken topics and ACLs | Keep IDs free of `+`, `/` and `#` |
| No ACLs on command topics | Any client can write outputs | Restrict NCMD/DCMD publish rights to authorized Hosts |
| Keep Alive longer than NAT idle timeout | Silent drops, late or missing NDEATH | Choose Keep Alive below the shortest path timeout |
| Duplicate `edge_node_id` from cloned images | Nodes evict each other (MQTT session takeover) | Derive IDs from unique hardware identity |
| Hand-rolled Protobuf encoding with wrong types | Hosts misread values | Generate code from `sparkplug_b.proto` or use the Tahu libraries |
| Ignoring `is_historical` | Buffered values overwrite current values | Flag buffered data and handle it separately in the Host |

---

**Key Points**

- Sparkplug B is a specification layered on MQTT that standardizes topic namespace, payload format and device state management for industrial systems.
- Topics follow `spBv1.0/{group_id}/{message_type}/{edge_node_id}[/{device_id}]`, with `spBv1.0/STATE/{host_id}` for Host state.
- Message types are NBIRTH, NDEATH, DBIRTH, DDEATH, NDATA, DDATA, NCMD, DCMD and STATE. All use QoS 0 and retain false except NDEATH (QoS 1 will) and STATE (QoS 1, retained).
- Edge Nodes and Hosts connect with Clean Session true. State is rebuilt from birth certificates, not from persistent sessions.
- Birth certificates publish every metric with name, type and value. Afterwards only changes are sent (report by exception), identified by numeric aliases.
- `seq` (0 to 255 per Edge Node, NBIRTH is 0) detects lost or reordered messages, and `bdSeq` pairs NDEATH with NBIRTH. A gap or unknown metric triggers a rebirth request through `Node Control/Rebirth`.
- The Payload is Protobuf (proto2) with `timestamp`, `metrics`, `seq`, `uuid` and `body`. Each Metric has name, alias, timestamp, datatype, flags (`is_historical`, `is_transient`, `is_null`), metadata, properties and a typed value.
- Datatypes map onto a small set of Protobuf value fields, so signed integers are carried as unsigned of the same width and arrays are packed into bytes.
- DataSets, Templates, PropertySets and compression extend the model for tables, reusable equipment types, metadata and large payloads.
- STATE messages are JSON in Sparkplug 3.0. Keep-Alive timing bounds how fast NDEATH appears, at most about $1.5K$ seconds.
- Protect command topics with ACLs and TLS, verify behavior against the TCK, and confirm details against the specification version you implement.

**Conclusion**

Sparkplug B turns MQTT from a generic transport into an interoperable industrial data fabric. Births publish a self-describing tag model, report by exception keeps traffic low, sequence numbers and rebirths keep Hosts consistent, and death certificates make the loss of a node or device visible immediately. The Protobuf payload keeps messages compact and strongly typed. Conformant implementations can be mixed across vendors while sharing the same conventions. Teams adopting it should start from the Tahu libraries or a TCK-tested product, define a disciplined namespace, enforce ACLs, and test failure paths such as power loss, reconnects and rebirths before relying on it in production.

**Related Topics**

- MQTT sessions, Last Will and Keep Alive behavior
- MQTT 5 features and their relationship to Sparkplug
- Protocol Buffers: proto2 versus proto3, wire format and schema evolution
- Sparkplug Templates (UDTs) and modeling equipment hierarchies
- Sparkplug store-and-forward and historical data handling
- Sparkplug Technology Compatibility Kit (TCK) and conformance testing
- Eclipse Tahu reference implementations (Java, C, Python, JavaScript)
- Sparkplug-aware brokers, bridging and clustering
- Unified Namespace (UNS) architecture with Sparkplug
- MQTT security: TLS, client certificates and ACL design
- OPC UA PubSub over MQTT compared with Sparkplug
## MQTT and Sparkplug B for IIoT Messaging


### Overview

**MQTT** (Message Queuing Telemetry Transport) is a lightweight publish/subscribe messaging protocol that runs over TCP/IP (or WebSockets). Clients never talk to each other directly. They connect to a central **broker**, which routes messages by **topic**. MQTT is an OASIS standard (MQTT 3.1.1 is also ISO/IEC 20922; MQTT 5.0 is the current OASIS version).

MQTT is deliberately minimal. It defines how messages are delivered, but not what the topic names mean, how the payload is encoded, or how a consumer knows whether a publisher is still alive. **Sparkplug** (Eclipse Sparkplug specification, payload format "Sparkplug B") fills those gaps for industrial use. It adds three things on top of MQTT:

1. A standardized **topic namespace** (`spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]`).
2. A **state-management model** (birth and death certificates, sequence numbers, a host-application `STATE` message) so consumers always know which data is current or stale.
3. A compact, typed, self-describing **binary payload** (Google Protocol Buffers) with metric names, data types, timestamps, aliases, properties, and templates.

A **Programmable Logic Controller (PLC)** remains the deterministic controller. The PLC or an adjacent gateway acts as a Sparkplug **Edge Node** that publishes process data outward and accepts validated commands inbound. Closed-loop control never depends on the broker.

**Key Points**

- MQTT provides transport semantics (topics, QoS, retained messages, sessions, Last Will). Sparkplug provides industrial semantics (namespace, state, payload).
- Sparkplug data messages normally use **QoS 0** on a clean session. Loss and reordering are detected through a `seq` counter, and recovery is done with a **rebirth** (a fresh birth certificate), not with MQTT retransmission.
- **Report by exception** plus **metric aliases** makes Sparkplug data messages very small after the initial birth message.
- Birth and death messages let a host build a full, typed data model from the wire and mark data **stale** the moment a node disappears.
- Edge nodes should use **outbound-only** TLS connections to a broker in a DMZ, with per-client topic ACLs. Inbound commands must be validated by the PLC.
- Broker features, limits, and Sparkplug compatibility vary by product and version. Verify them against the broker's documentation and the Sparkplug specification release in use.

---

### Why Publish/Subscribe for Industrial Data

| Aspect | Client/server polling | Publish/subscribe (MQTT) |
| --- | --- | --- |
| Coupling | Consumer must know each source address | Consumers know only topics |
| Data transfer | Every poll, changed or not | Only when a publisher sends |
| Adding a consumer | Extra load on every source | No extra load on the source; the broker fans out |
| Connection direction | Consumer connects into the source network | Source connects outbound to the broker |
| Time coupling | Both sides must be up at the same moment | Broker can hold retained messages and queued session data |
| Discovery of new data | Manual configuration | Dynamic if the payload is self-describing (Sparkplug birth) |

Publish/subscribe decouples producers and consumers in **space** (no addresses), **time** (the broker can hold data), and **synchronization** (publishing is non-blocking). This suits IIoT data distribution to many consumers. It does not suit hard real-time control, which stays on deterministic fieldbuses.

---

### MQTT Fundamentals

#### Roles and Architecture

```mermaid
flowchart LR
    P1["Publisher: PLC gateway"] -->|"PUBLISH topic and payload"| B["Broker: routes by topic, holds sessions and retained messages"]
    P2["Publisher: sensor node"] -->|PUBLISH| B
    B -->|"PUBLISH to matching subscribers"| S1["Subscriber: SCADA"]
    B --> S2["Subscriber: historian"]
    B --> S3["Subscriber: analytics"]
    S1 -.->|"SUBSCRIBE topic filter"| B
```

| Role | Description |
| --- | --- |
| **Client** | Any device or application that opens a TCP connection to a broker. A client can publish, subscribe, or both. |
| **Broker (server)** | Accepts connections, authenticates them, matches published topics against subscriptions, delivers messages, and stores session state and retained messages. |
| **Topic** | A UTF-8 string that labels a message, with `/` separating levels. |
| **Topic filter** | A subscription pattern, optionally with wildcards. |
| **Payload** | Opaque bytes. MQTT does not interpret them. |

#### Protocol Versions

| Feature | MQTT 3.1.1 | MQTT 5.0 |
| --- | --- | --- |
| Standard | OASIS 2014, ISO/IEC 20922 | OASIS 2019 |
| Reason codes on acknowledgments | Limited (CONNACK return codes 0 to 5) | Detailed reason codes on most packets |
| Session control | `CleanSession` flag | `Clean Start` flag plus `Session Expiry Interval` |
| Message expiry | No | Yes |
| User properties (key/value metadata) | No | Yes |
| Shared subscriptions | Vendor extension only | Standard (`$share/<group>/<filter>`) |
| Topic aliases | No | Yes |
| Flow control | Broker-specific | `Receive Maximum` |
| Request/response support | Application-defined | Response topic and correlation data |
| Enhanced authentication | No | AUTH packet (challenge/response) |
| Will delay | No | `Will Delay Interval` |

Sparkplug 3.0 defines client behavior for both MQTT 3.1.1 and MQTT 5.0 but does not depend on MQTT 5-only features [Unverified: confirm against the specification release in use].

#### Control Packets

| Packet | Direction | Purpose |
| --- | --- | --- |
| `CONNECT` / `CONNACK` | C to B / B to C | Open a session; carries client ID, credentials, keep-alive, Will, clean-session flag |
| `PUBLISH` | Both | Deliver a message |
| `PUBACK` | Both | Acknowledge a QoS 1 publish |
| `PUBREC` / `PUBREL` / `PUBCOMP` | Both | The three-step QoS 2 handshake |
| `SUBSCRIBE` / `SUBACK` | C to B / B to C | Register topic filters and granted QoS |
| `UNSUBSCRIBE` / `UNSUBACK` | C to B / B to C | Remove filters |
| `PINGREQ` / `PINGRESP` | C to B / B to C | Keep-alive when the connection is otherwise idle |
| `DISCONNECT` | Both (server too in v5) | Orderly close |
| `AUTH` | Both (v5 only) | Extended authentication exchange |

#### Packet Size and Overhead

A `PUBLISH` packet has a fixed header (1 byte for type and flags, then a 1 to 4 byte **Remaining Length**), the topic (2-byte length plus UTF-8 bytes), a 2-byte packet identifier for QoS 1 and 2, and the payload. For MQTT 3.1.1, the total size is:

$$S_{pub} = 1 + n_{rl} + 2 + L_{topic} + 2\,[QoS>0] + L_{payload}$$

Here $n_{rl}$ is the number of Remaining Length bytes (1 byte up to 127, 2 bytes up to 16,383, 3 bytes up to 2,097,151, 4 bytes up to 268,435,455), and $[QoS>0]$ is 1 when QoS is above 0, otherwise 0. MQTT 5.0 adds at least one property-length byte. TCP/IP and TLS headers add further overhead.

The payload efficiency of one message is:

$$\eta = \frac{L_{payload}}{S_{pub}}$$

**Example:** A 39-byte topic and a 230-byte payload at QoS 0 give a remaining length of $2 + 39 + 230 = 271$ (so $n_{rl} = 2$):

$$S_{pub} = 1 + 2 + 2 + 39 + 230 = 274\ \text{bytes}, \qquad \eta = \frac{230}{274} \approx 84\%$$

Grouping many values into one message amortizes the topic and header overhead.

#### Topics and Wildcards

| Rule | Detail |
| --- | --- |
| Case sensitivity | Topics are case-sensitive. `Plant1` and `plant1` are different topics. |
| Length | Up to 65,535 bytes of UTF-8. Keep topics short for efficiency. |
| Publish topics | Must not contain wildcards. |
| `+` | Matches exactly one level (`a/+/c` matches `a/b/c`). Subscriptions only. |
| `#` | Matches all remaining levels and must be the last character (`a/#`). Subscriptions only. |
| `$`-prefixed topics | Reserved for broker use (for example `$SYS/...`). A leading wildcard does not match them. |
| Leading `/` | Creates an empty first level. Avoid it. |

| Filter | Matches | Does not match |
| --- | --- | --- |
| `plant1/line3/+/status` | `plant1/line3/filler01/status` | `plant1/line3/filler01/sub/status` |
| `plant1/#` | `plant1/line3/filler01/status`, `plant1` | `plant2/line1` |
| `+/line3/#` | `plant1/line3/x/y` | `plant1/line4/x` |

#### Quality of Service

| QoS | Guarantee | Packets | Notes |
| --- | --- | --- | --- |
| 0 | At most once | PUBLISH | No acknowledgment; may be lost if the connection drops or the broker drops under overload |
| 1 | At least once | PUBLISH, PUBACK | Duplicates are possible (DUP flag on retransmission), so consumers must tolerate them |
| 2 | Exactly once | PUBLISH, PUBREC, PUBREL, PUBCOMP | Highest overhead and latency |

```mermaid
sequenceDiagram
    participant P as Sender
    participant R as Receiver
    Note over P,R: QoS 0 at most once
    P->>R: PUBLISH
    Note over P,R: QoS 1 at least once
    P->>R: PUBLISH with packet id
    R-->>P: PUBACK
    Note over P,R: QoS 2 exactly once
    P->>R: PUBLISH with packet id
    R-->>P: PUBREC
    P->>R: PUBREL
    R-->>P: PUBCOMP
```

QoS applies **per hop**. A message reaches each subscriber at the lower of the publisher's QoS and the subscription's granted QoS:

$$QoS_{delivered} = \min\left(QoS_{pub},\ QoS_{sub}\right)$$

#### Retained Messages

If a publisher sets the **retain** flag, the broker stores the last message for that topic and delivers it immediately to any new subscriber whose filter matches. Only one retained message exists per topic. Publishing a zero-length retained payload clears it. Retained messages suit "current state" topics such as an online/offline status. They are not suited to event streams.

#### Sessions

| Setting | MQTT 3.1.1 | MQTT 5.0 | Effect |
| --- | --- | --- | --- |
| Fresh session on every connect | `CleanSession = true` | `Clean Start = true`, `Session Expiry Interval = 0` | Broker discards prior subscriptions and queued messages |
| Persistent session | `CleanSession = false` | `Clean Start = false` with a nonzero expiry | Broker keeps subscriptions and queues QoS 1 and 2 messages while the client is offline |

**Client ID uniqueness:** Brokers allow only one connection per client ID. If a second client connects with the same ID, the broker disconnects the first. Duplicate IDs cause connect/disconnect loops.

#### Keep-Alive and Last Will and Testament

- The client sets a **keep-alive interval** $T_{ka}$ (seconds). If it sends nothing else, it must send `PINGREQ` within that interval.
- The broker must treat the connection as lost if it receives no packet within $1.5\,T_{ka}$.
- A **Last Will and Testament (LWT)** is a message the client registers in `CONNECT`. The broker publishes it if the connection ends **ungracefully** (network failure, keep-alive timeout, protocol error). In MQTT 3.1.1 an orderly `DISCONNECT` discards the Will.

$$T_{detect,max} \approx 1.5\,T_{ka}$$

**Example:** $T_{ka} = 30\ \text{s}$ gives up to about 45 s before the broker publishes the Will for a silently dead link. A shorter interval detects failure sooner but increases ping traffic. Each `PINGREQ`/`PINGRESP` pair is only 4 bytes, so even short intervals are cheap, but very short values can cause false disconnects on congested or cellular links.

#### Transport

| Transport | Typical port | Notes |
| --- | --- | --- |
| MQTT over TCP | 1883 | Unencrypted. Avoid on anything other than an isolated segment. |
| MQTT over TLS | 8883 | Standard for production. Use TLS 1.2 or later. |
| MQTT over WebSockets (with or without TLS) | Broker-specific (often 80, 443, or vendor ports) | For browsers and firewall-restricted paths |

#### Brokers

| Broker | Notes |
| --- | --- |
| Eclipse Mosquitto | Lightweight, single-node, widely used at edge and site level |
| EMQX | Clustered, high-scale |
| HiveMQ | Clustered, enterprise features; a Sparkplug extension exists |
| VerneMQ | Clustered, Erlang-based |
| Vendor-integrated brokers | Some SCADA/IIoT platforms bundle a broker (for example Cirrus Link Chariot) |
| Managed cloud brokers | Verify support for retained messages, Will messages, and QoS 1 before using them for Sparkplug, since some services restrict MQTT features |

Licensing, clustering features, and Sparkplug conformance change over time. Confirm them for the specific product and version.

---

### What Plain MQTT Leaves Undefined

| Gap in plain MQTT | Consequence for an industrial system | Sparkplug's answer |
| --- | --- | --- |
| No topic convention | Every vendor invents its own namespace | Fixed namespace |
| Opaque payload | Every consumer needs custom parsers and documentation | Protobuf payload with typed metrics |
| No data-type or unit metadata | Values cannot be interpreted automatically | Datatype, properties, templates in the birth message |
| No definition of "publisher went away" | Consumers show stale values as good | Death certificates (Will), `STATE` message |
| No sequence integrity | Lost or reordered messages go unnoticed | `seq` counter and rebirth |
| No standard command model | Write paths are ad hoc | `NCMD` and `DCMD` messages |
| No discovery | Consumers need pre-configuration | Birth messages announce all metrics |

Many plants use **plain MQTT with JSON** in an ISA-95-style hierarchy (a Unified Namespace: one shared hierarchical topic tree holding the current state of every asset). Others use **Sparkplug** for the field-to-host leg. Comparing them is covered in the architecture section.

---

### Sparkplug Overview

Sparkplug originated with Cirrus Link Solutions and was contributed to the Eclipse Foundation (Eclipse Sparkplug project, Eclipse IoT working group). Sparkplug 3.0 (2022) formalized the specification, added a Technology Compatibility Kit (TCK), and is also published as ISO/IEC 20237 [Unverified: confirm the current release number and ISO edition]. The reference implementation and sample code live in **Eclipse Tahu**.

#### Components

| Component | Description |
| --- | --- |
| **MQTT Server (broker)** | Any MQTT broker meeting Sparkplug's requirements (QoS 0 and 1, retained messages, Will messages, Sparkplug topic handling). |
| **Edge Node** | An MQTT client that owns a set of metrics and optionally a set of Devices. It is typically a gateway or a PLC with a native MQTT client. Each edge node uses one MQTT connection. |
| **Device** | A logical or physical device (PLC, drive, sensor group) whose metrics are published through an edge node. |
| **Sparkplug Host Application** | A subscriber (SCADA, historian, MES, analytics) that consumes data and can send commands. A **Primary Host Application** additionally publishes the `STATE` message that edge nodes may depend on. |
| **Metric** | A single named, typed data point (value, timestamp, optional properties). |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="sans-serif" font-size="12" stroke="currentColor" fill="none">
<title>Sparkplug Topology (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<text x="20" y="24" font-size="14" font-weight="bold">Sparkplug Topology (svg_diagram)</text>
<text x="105" y="170" text-anchor="middle">PLC and field</text>
<text x="105" y="186" text-anchor="middle">devices</text>
<text x="355" y="110" text-anchor="middle" font-weight="bold">Edge Node</text>
<text x="355" y="126" text-anchor="middle" font-size="11">gateway or PLC MQTT client</text>
<text x="355" y="165" text-anchor="middle">Device: Filler01</text>
<text x="355" y="220" text-anchor="middle">Device: Capper02</text>
<text x="615" y="170" text-anchor="middle" font-weight="bold">MQTT Server</text>
<text x="615" y="186" text-anchor="middle">(broker)</text>
<text x="810" y="98" text-anchor="middle" font-weight="bold">Sparkplug Host</text>
<text x="810" y="114" text-anchor="middle" font-weight="bold">Application</text>
<text x="810" y="130" text-anchor="middle">(Primary Host)</text>
<text x="810" y="215" text-anchor="middle">Other consumers</text>
<text x="810" y="231" text-anchor="middle">historian, MES,</text>
<text x="810" y="247" text-anchor="middle">analytics</text>
<text x="219" y="166" text-anchor="middle">0</text>
<text x="499" y="142" text-anchor="middle">1</text>
<text x="499" y="197" text-anchor="middle">2</text>
<text x="708" y="112" text-anchor="middle">4</text>
<text x="716" y="164" text-anchor="middle">3</text>
<text x="708" y="206" text-anchor="middle">5</text>
<text x="20" y="320">0 Field side link (fieldbus or OPC UA) is outside the scope of Sparkplug</text>
<text x="20" y="342">1 Edge Node publishes NBIRTH, DBIRTH, NDATA, DDATA, DDEATH; NDEATH is registered as the MQTT Will</text>
<text x="20" y="364">2 Broker delivers NCMD, DCMD and STATE to the Edge Node</text>
<text x="20" y="386">3 Host publishes STATE (retained, offline STATE registered as its Will) plus NCMD and DCMD</text>
<text x="20" y="408">4 Broker delivers BIRTH, DATA and DEATH messages to the Host</text>
<text x="20" y="430">5 Other consumers subscribe to the same topics with their own credentials</text>
<text x="20" y="454">Topic pattern: spBv1.0/&lt;group_id&gt;/&lt;message_type&gt;/&lt;edge_node_id&gt;[/&lt;device_id&gt;]</text>
</g>
<rect x="20" y="120" width="170" height="110" />
<rect x="250" y="90" width="210" height="170" />
<rect x="270" y="140" width="170" height="40" />
<rect x="270" y="195" width="170" height="40" />
<rect x="540" y="110" width="150" height="130" />
<rect x="740" y="60" width="140" height="90" />
<rect x="740" y="180" width="140" height="90" />
<line x1="190" y1="175" x2="248" y2="175" marker-end="url(#skArr)" />
<line x1="460" y1="150" x2="538" y2="150" marker-end="url(#skArr)" />
<line x1="538" y1="205" x2="460" y2="205" marker-end="url(#skArr)" />
<line x1="690" y1="140" x2="738" y2="110" marker-end="url(#skArr)" />
<line x1="738" y1="135" x2="690" y2="160" marker-end="url(#skArr)" />
<line x1="690" y1="210" x2="738" y2="225" marker-end="url(#skArr)" />
</svg>

---

### Sparkplug Topic Namespace

```text
spBv1.0 / <group_id> / <message_type> / <edge_node_id> [ / <device_id> ]
spBv1.0 / STATE / <sparkplug_host_id>
```

| Element | Meaning | Rules and guidance |
| --- | --- | --- |
| `spBv1.0` | Namespace identifier (Sparkplug B payload, version 1.0 of the namespace) | Fixed. It has stayed `spBv1.0` across specification releases. |
| `group_id` | Logical grouping of edge nodes (site, area, or line) | Non-empty; must not contain `+`, `/`, or `#` |
| `message_type` | One of the types in the table below | Fixed set |
| `edge_node_id` | Unique edge node name within its group | Same character restrictions |
| `device_id` | Device behind the edge node (device-level messages only) | Same character restrictions |
| `sparkplug_host_id` | Identifier of a Sparkplug Host Application (`STATE` only) | Same character restrictions |

The combination `group_id` + `edge_node_id` (+ `device_id`) must be unique across the system.

#### Message Types

| Type | Publisher | Meaning | QoS | Retain |
| --- | --- | --- | --- | --- |
| `NBIRTH` | Edge node | Node is online; announces every node-level metric with name, alias, datatype, and initial value | 0 | No |
| `NDEATH` | Broker (as the node's Will) or the node | Node is offline; payload carries only the `bdSeq` metric | 1 | No |
| `DBIRTH` | Edge node | Device is online; announces all device metrics | 0 | No |
| `DDEATH` | Edge node | Device is offline | 0 | No |
| `NDATA` | Edge node | Changed node-level metrics | 0 | No |
| `DDATA` | Edge node | Changed device-level metrics | 0 | No |
| `NCMD` | Host | Command to the node (rebirth, reboot, metric writes) | 0 | No |
| `DCMD` | Host | Command to a device (metric writes) | 0 | No |
| `STATE` | Host | Online/offline state of a Sparkplug Host Application | 1 | Yes |

The QoS and retain values above follow the Sparkplug 3.0 specification. Confirm them against the release you implement, because earlier releases differed in the `STATE` payload format.

**Example topics**

| Topic | Meaning |
| --- | --- |
| `spBv1.0/Plant1/NBIRTH/Line3Node` | Birth of edge node `Line3Node` in group `Plant1` |
| `spBv1.0/Plant1/DBIRTH/Line3Node/Filler01` | Birth of device `Filler01` |
| `spBv1.0/Plant1/DDATA/Line3Node/Filler01` | Changed values from `Filler01` |
| `spBv1.0/Plant1/NCMD/Line3Node` | Command to the node |
| `spBv1.0/STATE/ScadaHost01` | State of primary host `ScadaHost01` |

**Subscription patterns**

| Consumer | Typical filters |
| --- | --- |
| Host application | `spBv1.0/#`, or narrower such as `spBv1.0/Plant1/#` plus `spBv1.0/STATE/#` |
| Edge node | `spBv1.0/<group>/NCMD/<node>`, `spBv1.0/<group>/DCMD/<node>/+`, and `spBv1.0/STATE/<host>` if a primary host is configured |

Sparkplug's namespace is deliberately flat (group, node, device). Deeper plant hierarchy (site, area, line, cell) is carried in `group_id` naming conventions and in **metric names** that use `/` (for example `Motor1/Speed`).

---

### Sparkplug B Payload

The payload is a Protocol Buffers (proto2) message defined in `sparkplug_b.proto`, which is distributed with Eclipse Tahu. Generate language bindings with `protoc`.

#### Payload Fields

| Field | Number | Type | Purpose |
| --- | --- | --- | --- |
| `timestamp` | 1 | uint64 | Time the message was created, in milliseconds since 1970-01-01 UTC |
| `metrics` | 2 | repeated Metric | The data points |
| `seq` | 3 | uint64 | Message sequence number, 0 to 255, wrapping |
| `uuid` | 4 | string | Payload type identifier (optional) |
| `body` | 5 | bytes | Opaque application-specific data (optional) |

#### Metric Fields

| Field | Number | Type | Purpose |
| --- | --- | --- | --- |
| `name` | 1 | string | Metric name, may use `/` for hierarchy. Required in birth messages. |
| `alias` | 2 | uint64 | Short numeric identifier defined in birth and used in later messages instead of the name |
| `timestamp` | 3 | uint64 | Time the value was captured at the source, in ms since the epoch UTC |
| `datatype` | 4 | uint32 | Sparkplug data type code |
| `is_historical` | 5 | bool | Value is buffered history, not current |
| `is_transient` | 6 | bool | Value need not be persisted by the host |
| `is_null` | 7 | bool | The value is null |
| `metadata` | 8 | MetaData | Content type, size, file name, and similar |
| `properties` | 9 | PropertySet | Key/value metadata such as engineering units, ranges, quality |
| `value` (oneof) | 10 to 19 | varies | `int_value`, `long_value`, `float_value`, `double_value`, `boolean_value`, `string_value`, `bytes_value`, `dataset_value`, `template_value`, `extension_value` |

#### Data Types

| Code | Type | Value field |
| --- | --- | --- |
| 1, 2, 3 | Int8, Int16, Int32 | `int_value` |
| 4 | Int64 | `long_value` |
| 5, 6, 7 | UInt8, UInt16, UInt32 | `int_value` |
| 8 | UInt64 | `long_value` |
| 9 | Float | `float_value` |
| 10 | Double | `double_value` |
| 11 | Boolean | `boolean_value` |
| 12 | String | `string_value` |
| 13 | DateTime | `long_value` (ms since epoch) |
| 14 | Text | `string_value` |
| 15 | UUID | `string_value` |
| 16 | DataSet | `dataset_value` |
| 17 | Bytes | `bytes_value` |
| 18 | File | `bytes_value` (with metadata) |
| 19 | Template | `template_value` |
| 20, 21 | PropertySet, PropertySetList | Used inside `properties` |
| 22 to 34 | Int8Array through DateTimeArray | `bytes_value` (packed little-endian) |

Details such as the exact array packing are defined in the specification. Verify them before implementing your own encoder.

**Signed integer encoding:** Signed integers are carried in unsigned protobuf fields. A negative `Int32` is stored as its 32-bit two's-complement value in `int_value`, and a negative `Int64` as its 64-bit two's-complement value in `long_value`. Encoders and decoders must apply the conversion, or negative values arrive as huge positive numbers.

#### Aliases

A birth message defines each metric with both `name` and `alias`. Subsequent data messages carry only the `alias`, which is typically a 1-byte varint, instead of a name of 10 to 40 characters. The host keeps an alias table per node and per device, built from the latest birth. If an alias table is missing or stale, the host cannot decode data and must request a rebirth.

#### Properties

Metric properties carry engineering context, for example:

| Property (common convention) | Type | Meaning |
| --- | --- | --- |
| `EngUnit` | String | Engineering unit, such as `degC` |
| `EngLow`, `EngHigh` | Numeric | Operating range |
| `Quality` | Int32 | Value quality (the numeric convention depends on the host platform) [Unverified: confirm the code table in the specification and the host product] |
| `Description`, `Documentation` | String | Human-readable text |

Properties are usually sent in the birth message. Later messages send only the value, or a property change when needed.

#### Historical and Transient Values

- **`is_historical = true`** marks values buffered while the node was offline and replayed after reconnect. Hosts should store them in history but not present them as current values.
- **`is_transient = true`** marks values that a host need not persist, such as momentary status data.

#### Templates

A **Template** is a user-defined type (comparable to a PLC user-defined data type or an OPC UA ObjectType). A **template definition** is sent in the birth message and lists the member metrics. A **template instance** in a birth or data message references a definition and carries member values.

```text
NBIRTH metrics (abbreviated)
  Metric  name="_types_/MotorType"  datatype=Template(19)
          template_value: is_definition=true
             metrics: Speed (Double), Current (Double), Running (Boolean)
  Metric  name="Line3/Motor1"       datatype=Template(19)
          template_value: is_definition=false, template_ref="MotorType"
             metrics: Speed=1180.5, Current=12.3, Running=true
```

Templates reduce duplication when many identical assets exist and give hosts a structural type to build models from. The names shown are illustrative conventions, not requirements.

#### Decoded Birth Payload (Illustration)

Protobuf is binary. This is a text rendering of a decoded `DBIRTH` for illustration only.

```text
Topic: spBv1.0/Plant1/DBIRTH/Line3Node/Filler01
Payload:
  timestamp: 1790000000000
  seq: 1
  metrics:
    - name: "Speed"      alias: 1  datatype: Double(10)   double_value: 1180.5
      properties: EngUnit="bottles/min", EngLow=0.0, EngHigh=1500.0
    - name: "MotorTemp"  alias: 2  datatype: Double(10)   double_value: 61.2
      properties: EngUnit="degC"
    - name: "Running"    alias: 3  datatype: Boolean(11)  boolean_value: true
    - name: "GoodCount"  alias: 4  datatype: Int64(4)     long_value: 482113
```

---

### State Management

#### Sequence Counters

| Counter | Scope | Behavior |
| --- | --- | --- |
| **`seq`** | Per edge node, in the payload | `NBIRTH` carries `seq = 0`. Every subsequent message from that node (`DBIRTH`, `NDATA`, `DDATA`, `DDEATH`) increments it by 1, and it wraps from 255 to 0. |
| **`bdSeq`** | Per MQTT connection, as a metric in `NBIRTH` and `NDEATH` | Increments each time the edge node makes a new MQTT connection (wraps after 255). It lets a host pair a death with the correct birth. |

A host expects:

$$seq_{n+1} = \left(seq_{n} + 1\right) \bmod 256$$

Any other value indicates a lost or reordered message.

#### Edge Node Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Disconnected
    Disconnected --> Connecting : start or retry
    Connecting --> WaitingForHost : connected with Will registered and subscriptions made
    WaitingForHost --> Birth : host STATE online or no primary host configured
    WaitingForHost --> Disconnected : timeout or host offline
    Birth --> Online : NBIRTH then DBIRTH published
    Online --> Online : NDATA and DDATA by exception
    Online --> Birth : rebirth command received
    Online --> Disconnected : connection lost and broker publishes NDEATH
    Online --> Disconnected : primary host STATE offline
    Online --> Disconnected : graceful shutdown with NDEATH published
```

Edge node rules (summary of the specification's intent; the normative text is the specification):

1. Connect with **clean session** (MQTT 3.1.1) or **clean start with session expiry 0** (MQTT 5.0).
2. Register an **`NDEATH` Will** (QoS 1, not retained) whose payload contains only the `bdSeq` metric.
3. Subscribe to the node's `NCMD` and `DCMD` topics (and `STATE` if a primary host is configured).
4. Publish **`NBIRTH`** with `seq = 0`. It must include the `bdSeq` metric (the same value as in the Will) and a `Node Control/Rebirth` Boolean metric. Then publish `DBIRTH` for each device.
5. Publish `NDATA`/`DDATA` only after the births, and only for metrics announced in a birth.
6. On a rebirth command, republish `NBIRTH` and all `DBIRTH` messages on the same connection with `seq` restarted at 0 and the same `bdSeq`.
7. With MQTT 3.1.1, a normal `DISCONNECT` suppresses the Will, so publish `NDEATH` explicitly before disconnecting.

#### Host Application Rules

- Subscribe to the Sparkplug topics **before** publishing `STATE` online, so no birth is missed.
- Publish `STATE` online as a retained QoS 1 message, and register the offline `STATE` as the MQTT Will. In Sparkplug 3.0 the payload is JSON, `{"online": true, "timestamp": <ms>}`, and the birth timestamp should equal the timestamp in the Will [Unverified: confirm the exact requirement in the specification release].
- On `NBIRTH`, discard the node's old alias table and metric state, then rebuild both.
- On `NDEATH`, mark all node and device metrics **stale**, but only if the `bdSeq` in the death matches the `bdSeq` of the last `NBIRTH`. A mismatched `bdSeq` belongs to an older session and must be ignored.
- On `DDEATH`, mark that device's metrics stale.
- On a `seq` gap, wait a short **reorder timeout** in case the messages arrive out of order. If the order is not restored, mark the node's data suspect and publish an `NCMD` with `Node Control/Rebirth = true`.

```mermaid
flowchart TD
    A["Message received on a spBv1.0 topic"] --> B{"Message type"}
    B -->|NBIRTH| C["Reset node session: store bdSeq, set seq to 0, rebuild alias table"]
    B -->|DBIRTH| D["Add device metrics and aliases, check seq"]
    B -->|"NDATA or DDATA"| E{"seq equals last plus 1 modulo 256"}
    E -->|Yes| F["Resolve alias, update value, quality and timestamp"]
    E -->|No| G["Start reorder timer"]
    G --> H{"Order restored before timeout"}
    H -->|Yes| F
    H -->|No| I["Publish NCMD Node Control/Rebirth and mark node data suspect"]
    B -->|NDEATH| J{"bdSeq matches last NBIRTH"}
    J -->|Yes| K["Mark node and all devices stale"]
    J -->|No| L["Ignore as a stale death message"]
    B -->|DDEATH| M["Mark device metrics stale"]
```

#### End-to-End Message Flow

```mermaid
sequenceDiagram
    participant H as Host application
    participant B as Broker
    participant E as Edge node
    H->>B: CONNECT with Will STATE offline retained
    H->>B: SUBSCRIBE spBv1.0 filters
    H->>B: PUBLISH STATE online retained
    E->>B: CONNECT with Will NDEATH carrying bdSeq
    E->>B: SUBSCRIBE NCMD DCMD and STATE
    B-->>E: STATE online delivered
    E->>B: PUBLISH NBIRTH seq 0 with bdSeq
    E->>B: PUBLISH DBIRTH seq 1
    B-->>H: NBIRTH and DBIRTH delivered
    loop Report by exception
        E->>B: PUBLISH DDATA seq n
        B-->>H: DDATA delivered
    end
    H->>B: PUBLISH NCMD Node Control/Rebirth
    B-->>E: NCMD delivered
    E->>B: PUBLISH NBIRTH seq 0 again
    Note over E,B: Ungraceful connection loss
    B-->>H: NDEATH Will published and metrics marked stale
```

#### Why QoS 0 for Data?

Sparkplug data messages use QoS 0 on clean sessions for these reasons:

- With a clean session, no old queued messages are delivered after a reconnect, so a consumer never receives stale data after a new birth.
- Retransmitted QoS 1 duplicates would break strict `seq` ordering.
- TCP already provides ordered, reliable delivery while the connection is up. When the connection breaks, the death/birth cycle re-synchronizes state, which restores correctness better than replaying old packets.

The trade-off is that a message dropped by an overloaded broker is not retransmitted. The `seq` check detects the loss, and a rebirth fixes it.

#### Primary Host Application and `STATE`

When an edge node is configured with a **Primary Host ID**, it will publish its birth only after it sees `STATE` online for that host, and it treats `STATE` offline as a reason to disconnect and retry (possibly against another MQTT server). This ensures that data is not sent into a system where no application is listening, and that a restarted host receives fresh births from every node.

#### Multiple Servers and Redundancy

- An edge node can be configured with a list of MQTT servers. The `Node Control/Next Server` metric lets a host direct a node to move to the next server.
- Multiple host applications can consume the same data. Only the one designated as the primary host controls the edge nodes' "wait for host" behavior.
- Broker clustering keeps the namespace available if one broker node fails. Check that the cluster preserves retained messages and Will behavior on failover.

#### Node Control Metrics

| Metric name | Type | Effect |
| --- | --- | --- |
| `Node Control/Rebirth` | Boolean | In `NBIRTH`: advertises rebirth support. In `NCMD` set to true: node republishes all births. |
| `Node Control/Reboot` | Boolean | Node restarts (optional support) |
| `Node Control/Next Server` | Boolean | Node moves to the next configured MQTT server (optional) |
| `Node Control/Scan Rate` | Int64 | Node's polling/scan interval in milliseconds (optional) |

Any other metric in `NCMD`/`DCMD` is a **write request** to a birthed metric of that name (or alias). The edge node maps it to a PLC tag, subject to validation.

#### Store and Forward

If the edge node loses the broker connection but keeps collecting data, it buffers the values. After reconnecting it publishes a new `NBIRTH`/`DBIRTH`, then sends the buffered values in `NDATA`/`DDATA` with `is_historical = true`, in timestamp order, at a controlled rate. For a live rate $R_{live}$, an outage of duration $T_{outage}$, and a replay rate limit $R_{replay}$:

$$N_{buf} \ge R_{live}\,T_{outage}, \qquad T_{catch} = \frac{R_{live}\,T_{outage}}{R_{replay} - R_{live}}$$

**Example:** $R_{live} = 50\ \text{msg/s}$, $T_{outage} = 1800\ \text{s}$, $R_{replay} = 200\ \text{msg/s}$:

$$N_{buf} \ge 90{,}000\ \text{messages}, \qquad T_{catch} = \frac{90{,}000}{150} = 600\ \text{s}$$



---

### Worked Example: Filler Line

**Scenario.** Group `Plant1`, edge node `Line3Node` (a gateway reading a PLC), one device `Filler01`. Host `ScadaHost01` is the primary host.

| Step | Topic | Sender | `seq` | Content |
| --- | --- | --- | --- | --- |
| 1 | `spBv1.0/STATE/ScadaHost01` | Host | none | `{"online": true, "timestamp": ...}` retained |
| 2 | `spBv1.0/Plant1/NBIRTH/Line3Node` | Edge node | 0 | `bdSeq = 7`, `Node Control/Rebirth = false` |
| 3 | `spBv1.0/Plant1/DBIRTH/Line3Node/Filler01` | Edge node | 1 | Speed, MotorTemp, Running, GoodCount with names, aliases, types |
| 4 | `spBv1.0/Plant1/DDATA/Line3Node/Filler01` | Edge node | 2 | alias 1 (Speed) = 1182.0 |
| 5 | `spBv1.0/Plant1/DDATA/Line3Node/Filler01` | Edge node | 3 | alias 2 = 61.9, alias 4 = 482150 |
| 6 | `spBv1.0/Plant1/DCMD/Line3Node/Filler01` | Host | none | `SetSpeed = 1200.0` (write request) |
| 7 | `spBv1.0/Plant1/DDATA/Line3Node/Filler01` | Edge node | 4 | alias 1 = 1200.0 after the PLC accepted the request |
| 8 | `spBv1.0/Plant1/NDEATH/Line3Node` | Broker (Will) | none | `bdSeq = 7` after the gateway loses power |

**Output** (host view after step 8): all metrics of `Line3Node` and `Filler01` are marked **stale**. When the gateway returns, it connects with `bdSeq = 8`, publishes a new `NBIRTH` with `seq = 0`, and the host rebuilds its alias table.

---

### Implementation Examples

#### Broker Configuration (Mosquitto)

```text
# /etc/mosquitto/conf.d/sparkplug.conf   (Mosquitto 2.x)
listener 8883
protocol mqtt
cafile   /etc/mosquitto/certs/ca.pem
certfile /etc/mosquitto/certs/broker.pem
keyfile  /etc/mosquitto/certs/broker.key
require_certificate true          # mutual TLS
use_identity_as_username true     # certificate CN becomes the username for ACL matching
allow_anonymous false
acl_file /etc/mosquitto/acl
persistence true
persistence_location /var/lib/mosquitto/
max_packet_size 1048576           # guard against oversize birth messages
```

```text
# /etc/mosquitto/acl
# Edge node account (certificate CN = Line3Node)
user Line3Node
topic write spBv1.0/Plant1/NBIRTH/Line3Node
topic write spBv1.0/Plant1/NDEATH/Line3Node
topic write spBv1.0/Plant1/NDATA/Line3Node
topic write spBv1.0/Plant1/DBIRTH/Line3Node/+
topic write spBv1.0/Plant1/DDEATH/Line3Node/+
topic write spBv1.0/Plant1/DDATA/Line3Node/+
topic read  spBv1.0/Plant1/NCMD/Line3Node
topic read  spBv1.0/Plant1/DCMD/Line3Node/+
topic read  spBv1.0/STATE/ScadaHost01

# Host application account (certificate CN = ScadaHost01)
user ScadaHost01
topic read  spBv1.0/#
topic write spBv1.0/+/NCMD/#
topic write spBv1.0/+/DCMD/#
topic write spBv1.0/STATE/ScadaHost01
```

Directive names and semantics differ across broker products and versions, and other brokers use different ACL formats. Note that the Will topic (`NDEATH`) must be writable by the edge node, or the broker may reject the connection. Test the ACL with real clients.

#### Plain MQTT Publisher with Last Will (Python, paho-mqtt 2.x)

```python
import json, time
import paho.mqtt.client as mqtt

TOPIC  = "acme/plant1/line3/filler01"
client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="line3-gw")
client.tls_set(ca_certs="ca.pem", certfile="gw.pem", keyfile="gw.key")

# Retained online/offline indicator with a Last Will
client.will_set(f"{TOPIC}/status", json.dumps({"online": False}), qos=1, retain=True)

def on_connect(c, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        print("connect failed:", reason_code)
        return
    c.publish(f"{TOPIC}/status", json.dumps({"online": True}), qos=1, retain=True)

client.on_connect = on_connect
client.connect("broker.dmz.example", 8883, keepalive=30)   # outbound connection
client.loop_start()

while True:
    sample = {"ts": int(time.time() * 1000), "speed": 1182.0, "temp": 61.9}
    client.publish(f"{TOPIC}/telemetry", json.dumps(sample), qos=0)
    time.sleep(1)
```

#### Sparkplug B Edge Node (Python)

This example builds payloads with the Python bindings generated from Eclipse Tahu's `sparkplug_b.proto` (`protoc --python_out=. sparkplug_b.proto`). API names in `paho-mqtt` and `protobuf` change between versions, so verify against the installed versions. The process values are simulated. In a real gateway they come from the PLC.

```python
import os, random, time
import paho.mqtt.client as mqtt
import sparkplug_b_pb2 as sp            # generated from sparkplug_b.proto

NS, GROUP, NODE, DEVICE = "spBv1.0", "Plant1", "Line3Node", "Filler01"
INT64, DOUBLE, BOOLEAN = 4, 10, 11      # Sparkplug data type codes
DEADBAND = {1: 1.0, 2: 0.5}             # alias -> absolute deadband

def now_ms():
    return int(time.time() * 1000)

def add_metric(payload, name, alias, dtype, value):
    m = payload.metrics.add()
    if name is not None:
        m.name = name                    # births carry the name and the alias
    if alias is not None:
        m.alias = alias                  # data messages carry the alias only
    m.timestamp = now_ms()
    m.datatype = dtype
    if dtype == DOUBLE:
        m.double_value = float(value)
    elif dtype == BOOLEAN:
        m.boolean_value = bool(value)
    elif dtype == INT64:
        m.long_value = int(value) & 0xFFFFFFFFFFFFFFFF   # two's-complement for negatives
    return m

class EdgeNode:
    def __init__(self):
        self.seq = 0
        self.last = {}
        self.bd_seq = self._next_bd_seq()
        self.client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                                  client_id=f"{GROUP}-{NODE}", protocol=mqtt.MQTTv311)
        self.client.tls_set(ca_certs="ca.pem", certfile="edge.pem", keyfile="edge.key")
        self.client.on_connect = self.on_connect
        self.client.on_message = self.on_message

    @staticmethod
    def _next_bd_seq(path="bdseq.txt"):           # persist so it increments per connection
        n = int(open(path).read()) if os.path.exists(path) else -1
        n = (n + 1) % 256
        open(path, "w").write(str(n))
        return n

    def next_seq(self):
        s = self.seq
        self.seq = (self.seq + 1) % 256
        return s

    def process_values(self):                      # replace with PLC reads
        return [("Speed", 1, DOUBLE, 1180.0 + random.random() * 5),
                ("MotorTemp", 2, DOUBLE, 60.0 + random.random()),
                ("Running", 3, BOOLEAN, True),
                ("GoodCount", 4, INT64, int(time.time()) % 100000)]

    def start(self):
        death = sp.Payload()
        add_metric(death, "bdSeq", None, INT64, self.bd_seq)   # NDEATH carries only bdSeq
        self.client.will_set(f"{NS}/{GROUP}/NDEATH/{NODE}",
                             death.SerializeToString(), qos=1, retain=False)
        self.client.connect("broker.dmz.example", 8883, keepalive=30)
        self.client.loop_start()

    def on_connect(self, client, userdata, flags, reason_code, properties):
        if reason_code.is_failure:
            return
        client.subscribe([(f"{NS}/{GROUP}/NCMD/{NODE}", 0),
                          (f"{NS}/{GROUP}/DCMD/{NODE}/+", 0)])
        self.publish_births()

    def publish_births(self):
        self.seq = 0                                            # NBIRTH always has seq 0
        n = sp.Payload()
        n.timestamp = now_ms()
        add_metric(n, "bdSeq", None, INT64, self.bd_seq)        # same value as the Will
        add_metric(n, "Node Control/Rebirth", None, BOOLEAN, False)
        n.seq = self.next_seq()
        self.client.publish(f"{NS}/{GROUP}/NBIRTH/{NODE}", n.SerializeToString(), qos=0)

        d = sp.Payload()
        d.timestamp = now_ms()
        for name, alias, dtype, value in self.process_values():
            add_metric(d, name, alias, dtype, value)
            self.last[alias] = value
        d.seq = self.next_seq()
        self.client.publish(f"{NS}/{GROUP}/DBIRTH/{NODE}/{DEVICE}", d.SerializeToString(), qos=0)

    def on_message(self, client, userdata, msg):
        p = sp.Payload()
        p.ParseFromString(msg.payload)
        for m in p.metrics:
            if m.name == "Node Control/Rebirth" and m.boolean_value:
                self.publish_births()
            elif m.name == "SetSpeed":
                # Write to a request register in the PLC. The PLC validates mode,
                # range, and interlocks. Never write directly to control variables.
                print("Speed request:", m.double_value)

    def significant(self, alias, value):
        if alias not in self.last:
            return True
        if isinstance(value, float):
            return abs(value - self.last[alias]) > DEADBAND.get(alias, 0.0)
        return value != self.last[alias]

    def run(self):
        while True:
            changed = [(a, t, v) for _, a, t, v in self.process_values()
                       if self.significant(a, v)]
            if changed:
                d = sp.Payload()
                d.timestamp = now_ms()
                for alias, dtype, value in changed:
                    add_metric(d, None, alias, dtype, value)
                    self.last[alias] = value
                d.seq = self.next_seq()
                self.client.publish(f"{NS}/{GROUP}/DDATA/{NODE}/{DEVICE}",
                                    d.SerializeToString(), qos=0)
            time.sleep(1)

    def stop(self):                                # graceful shutdown: send NDEATH explicitly
        death = sp.Payload()
        add_metric(death, "bdSeq", None, INT64, self.bd_seq)
        info = self.client.publish(f"{NS}/{GROUP}/NDEATH/{NODE}",
                                   death.SerializeToString(), qos=1)
        info.wait_for_publish()
        self.client.disconnect()

if __name__ == "__main__":
    node = EdgeNode()
    node.start()
    try:
        node.run()
    finally:
        node.stop()
```

Limitations: there is no primary-host handling, no persistent store-and-forward buffer, no reconnect back-off, and no template support. Production gateways typically use a maintained Sparkplug library or product.

#### Sparkplug Host Application (Python)

```python
import json, time
import paho.mqtt.client as mqtt
import sparkplug_b_pb2 as sp

NS, HOST_ID = "spBv1.0", "ScadaHost01"
BOOLEAN = 11
nodes = {}      # (group, node) -> {"bd": int, "seq": int, "online": bool}
aliases = {}    # (group, node, device or None) -> {alias: name}
values = {}     # (group, node, device or None, name) -> (value, timestamp, stale)
connect_ts = int(time.time() * 1000)

def metric_value(m):
    if m.is_null:
        return None
    kind = m.WhichOneof("value")
    return getattr(m, kind) if kind else None

def request_rebirth(client, group, node):
    cmd = sp.Payload()
    cmd.timestamp = int(time.time() * 1000)
    m = cmd.metrics.add()
    m.name, m.datatype, m.boolean_value = "Node Control/Rebirth", BOOLEAN, True
    m.timestamp = cmd.timestamp
    client.publish(f"{NS}/{group}/NCMD/{node}", cmd.SerializeToString(), qos=0)

def mark_stale(group, node, device=None):
    for key, (v, ts, _) in list(values.items()):
        if key[0] == group and key[1] == node and (device is None or key[2] == device):
            values[key] = (v, ts, True)

def on_connect(client, userdata, flags, reason_code, properties):
    client.subscribe([(f"{NS}/#", 0)])      # subscribe BEFORE announcing STATE online
    client.publish(f"{NS}/STATE/{HOST_ID}",
                   json.dumps({"online": True, "timestamp": connect_ts}), qos=1, retain=True)

def on_message(client, userdata, msg):
    parts = msg.topic.split("/")
    if parts[1] == "STATE":
        return
    group, mtype, node = parts[1], parts[2], parts[3]
    device = parts[4] if len(parts) > 4 else None
    p = sp.Payload()
    p.ParseFromString(msg.payload)
    key = (group, node)

    if mtype == "NBIRTH":
        bd = next((m.long_value for m in p.metrics if m.name == "bdSeq"), None)
        nodes[key] = {"bd": bd, "seq": p.seq, "online": True}
        aliases[(group, node, None)] = {}
    if mtype in ("NBIRTH", "DBIRTH"):
        table = aliases.setdefault((group, node, device), {})
        for m in p.metrics:
            if m.name and m.HasField("alias"):
                table[m.alias] = m.name
            values[(group, node, device, m.name)] = (metric_value(m), m.timestamp, False)
        if mtype == "DBIRTH":
            if not check_seq(client, key, p.seq):
                return
    elif mtype in ("NDATA", "DDATA"):
        if not check_seq(client, key, p.seq):
            return
        table = aliases.get((group, node, device), {})
        for m in p.metrics:
            name = m.name or table.get(m.alias)
            if name is None:
                request_rebirth(client, group, node)   # unknown alias: table is missing
                return
            values[(group, node, device, name)] = (metric_value(m), m.timestamp, False)
    elif mtype == "NDEATH":
        bd = next((m.long_value for m in p.metrics if m.name == "bdSeq"), None)
        if key in nodes and nodes[key]["bd"] == bd:     # ignore deaths from old sessions
            nodes[key]["online"] = False
            mark_stale(group, node)
    elif mtype == "DDEATH":
        mark_stale(group, node, device)

def check_seq(client, key, seq):
    st = nodes.get(key)
    if st is None:                      # data arrived before any birth
        request_rebirth(client, *key)
        return False
    if seq != (st["seq"] + 1) % 256:    # gap: production hosts add a reorder timeout
        request_rebirth(client, *key)
        return False
    st["seq"] = seq
    return True

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=HOST_ID)
client.tls_set(ca_certs="ca.pem", certfile="host.pem", keyfile="host.key")
client.will_set(f"{NS}/STATE/{HOST_ID}",
                json.dumps({"online": False, "timestamp": connect_ts}), qos=1, retain=True)
client.on_connect, client.on_message = on_connect, on_message
client.connect("broker.dmz.example", 8883, keepalive=30)
client.loop_forever()
```

Simplifications: no reorder timeout, no persistence, no metric-property handling, no template decoding, and it subscribes to the whole `spBv1.0/#` tree.

#### PLC Side: Publishing Data Contract with Quality and a Validated Command (Structured Text)

The PLC does not build Sparkplug messages here. It provides a **consistent snapshot** with quality and a **request register**, which an edge gateway reads (for example through an OPC UA structure node), converts to metrics, and writes back on `DCMD`.

```pascal
TYPE ST_FillerPub :
STRUCT
    Speed        : REAL;      // engineering units
    MotorTemp    : REAL;
    Running      : BOOL;
    GoodCount    : ULINT;
    Quality      : UDINT;     // 0 = good, nonzero = uncertain or bad (see below)
    SnapshotId   : UDINT;     // increments once per refresh so the gateway can detect a stale snapshot
END_STRUCT
END_TYPE

TYPE ST_SpeedCmd :
STRUCT
    Request : BOOL;           // set by the gateway when a DCMD arrives
    Value   : REAL;
    Ack     : BOOL;           // set by the PLC after evaluation
    Result  : INT;            // 0 accepted, 1 not in auto, 2 out of range, 3 interlock active
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_FillerPublish
VAR_INPUT
    Speed_In, MotorTemp_In        : REAL;
    Fault_Speed, Fault_Temp       : BOOL;
    ForcedActive, ModuleOnline    : BOOL;
    Running_In                    : BOOL;
    GoodCount_In                  : ULINT;
    AutoMode, Interlock           : BOOL;
    SP_Min, SP_Max                : REAL;
END_VAR
VAR_IN_OUT
    Pub : ST_FillerPub;
    Cmd : ST_SpeedCmd;
END_VAR
VAR_OUTPUT
    SpeedSP_Active : REAL;
END_VAR
VAR
    ReqTrig : R_TRIG;
END_VAR

// ---- Quality derivation (values follow OPC UA status code style) ----
IF NOT ModuleOnline THEN
    Pub.Quality := 16#80310000;             // Bad, no communication
ELSIF Fault_Speed OR Fault_Temp THEN
    Pub.Quality := 16#80000000;             // Bad, sensor fault
ELSIF ForcedActive THEN
    Pub.Quality := 16#40000000;             // Uncertain, forced or simulated value
ELSE
    Pub.Quality := 16#00000000;             // Good
END_IF

// ---- Consistent snapshot, copied once per scan ----
Pub.Speed      := Speed_In;
Pub.MotorTemp  := MotorTemp_In;
Pub.Running    := Running_In;
Pub.GoodCount  := GoodCount_In;
Pub.SnapshotId := Pub.SnapshotId + 1;

// ---- Validated command: the PLC decides, the gateway only requests ----
ReqTrig(CLK := Cmd.Request);
IF ReqTrig.Q THEN
    IF NOT AutoMode THEN
        Cmd.Result := 1;
    ELSIF (Cmd.Value < SP_Min) OR (Cmd.Value > SP_Max) THEN
        Cmd.Result := 2;
    ELSIF Interlock THEN
        Cmd.Result := 3;
    ELSE
        SpeedSP_Active := Cmd.Value;         // apply with a ramp in the control logic
        Cmd.Result := 0;
    END_IF
    Cmd.Ack := TRUE;
END_IF
IF NOT Cmd.Request THEN
    Cmd.Ack := FALSE;
END_IF
```

The control logic stays independent of MQTT. If the gateway, broker, or network fails, the PLC continues to run with its last valid setpoint. Forced-I/O detection and structure-read consistency are platform-specific, so verify them for the target controller.

---

### Sizing and Performance

#### Sparkplug Message Size

Protobuf encodes each field with a tag byte plus its value. For a `Double` metric that carries alias, timestamp, datatype, and value:

| Field | Bytes |
| --- | --- |
| Metric wrapper (payload field 2: tag plus length) | 2 |
| Alias (tag plus 1-byte varint, alias below 128) | 2 |
| Metric timestamp (tag plus 6-byte varint for a millisecond epoch value) | 7 |
| Datatype (tag plus value) | 2 |
| `double_value` (tag plus 8 bytes) | 9 |
| **Total per Double metric** | **22** |

The payload adds a timestamp (about 7 bytes) and `seq` (2 to 3 bytes), roughly 10 bytes in total. A `DDATA` message with 10 changed Double metrics is therefore about $10 + 10 \times 22 = 230$ bytes of payload. With the 39-byte topic `spBv1.0/Plant1/DDATA/Line3Node/Filler01`, its MQTT size is 274 bytes (the earlier efficiency example). These are estimates [Inference: actual sizes depend on which optional fields are included, alias values above 127, and string lengths].

**Birth message size.** A birth metric also carries its name. For a name of $L_{name}$ characters, a Double metric costs about $22 + 2 + L_{name}$ bytes. With 500 metrics and an average name of 24 characters:

$$S_{birth} \approx 500 \times (22 + 2 + 24) = 24{,}000\ \text{bytes} \approx 24\ \text{kB}$$

If 200 edge nodes reconnect at once after a broker restart, the burst is about $200 \times 24\ \text{kB} = 4.8\ \text{MB}$ [Inference: order-of-magnitude figure]. Size the broker's connection and inbound rate limits for a birth storm, and add randomized reconnect back-off in the edge nodes.

#### Bandwidth: Polling versus Report by Exception

Take 20 devices with 50 Double metrics each (1000 metrics), one message per device per second at most:

| Strategy | Message per device | Per second (20 devices) | Rate |
| --- | --- | --- | --- |
| Publish all 50 metrics every second | $3 + 2 + 39 + (10 + 50 \times 22) = 1154$ bytes | 23,080 B/s | about 185 kbit/s |
| Report by exception, 5 % of metrics change (about 2.5 per device) | about 108 bytes | about 2,160 B/s | about 17 kbit/s |

The exception-based approach here is about 10 times smaller. This is an upper bound, assuming every device sends a message each second [Inference: the real ratio depends on process dynamics, deadbands, and heartbeat settings]. TCP/IP and TLS overhead add per-packet cost on top.

#### Broker Fan-Out

Each published message is copied to every matching subscriber:

$$R_{out} = R_{in} \times N_{sub}$$

**Example:** 2000 msg/s inbound with 5 subscribers gives 10,000 msg/s outbound. Sizing must consider outbound load, TLS CPU cost, and the queue limits of slow subscribers.

---

### Security

| Threat | Example | Mitigation |
| --- | --- | --- |
| Eavesdropping or tampering | Values read or altered on the network | TLS 1.2 or later on all connections; disable port 1883 outside isolated networks |
| Impersonation | A rogue client uses an edge node's name | Mutual TLS with per-client certificates; unique client IDs |
| Over-broad permissions | A compromised gateway subscribes to `#` | Topic ACLs per client: an edge node can publish only its own births/data/deaths and read only its own commands |
| Unauthorized commands | An attacker publishes `NCMD`/`DCMD` | Only host accounts may write to command topics; PLC validates every write |
| Spoofed host state | A fake `STATE` online or offline | Only the real host account may publish to its own `STATE` topic |
| Broker exposure | Broker reachable from the internet | Place the broker in an industrial DMZ; the OT side connects **outbound only** |
| Denial of service | Birth storms, message floods | Connection and rate limits, maximum packet size, back-off on reconnect |
| Certificate expiry | Sudden loss of connectivity | Track expiry dates and define renewal procedures |
| Data integrity across bridges | Messages altered between sites | TLS on bridge links; ACLs on both brokers |

Design notes:

- Sparkplug defines no payload-level encryption or signing. Security depends on transport-level protection and broker access control.
- **Write-back safety:** a `DCMD` is a request. The gateway forwards it into a request register and the PLC validates mode, range, and interlocks. Safety functions remain in safety-rated hardware, independent of the MQTT path.
- Keep broker and client software patched. Retest ACLs after each broker upgrade.
- Some Sparkplug-aware brokers optionally store birth certificates under reserved `$sparkplug/certificates/...` topics so late-joining clients can retrieve them. If you use this feature, apply ACLs to those topics too [Unverified: confirm the feature and topic layout in the specification and broker documentation].

---

### Architecture Patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| **Edge node per PLC (gateway)** | A gateway reads each PLC (OPC UA or native driver) and acts as a Sparkplug edge node | Common. Works with legacy PLCs and keeps the controller unloaded. |
| **Native MQTT/Sparkplug PLC** | Some PLC platforms embed an MQTT client, and some support Sparkplug natively | Fewer devices; consumes controller resources. Verify feature support and limits. |
| **Site broker plus central broker** | Local broker per site; selected topics forwarded to a central broker | Keeps local operation independent of the WAN. Verify that the bridge preserves QoS, ordering, and Will behavior. |
| **Sparkplug into a Unified Namespace** | A host application converts Sparkplug metrics into a hierarchical, ISA-95-style topic tree | Gives plant-wide consumers a simple, hierarchical view while the field leg keeps birth/death state handling. |
| **Cloud ingestion** | A host or bridge forwards data to a cloud IoT service | Check the service's MQTT feature limits and payload format expectations. |

#### Sparkplug versus Plain MQTT with JSON

| Criterion | Plain MQTT with JSON (UNS style) | Sparkplug B |
| --- | --- | --- |
| Topic structure | Free-form, typically ISA-95 hierarchy | Fixed namespace, flat (group, node, device) |
| Payload | Application-defined, human-readable | Protobuf, compact, typed |
| State awareness (online/stale) | Must be built with retained status topics and Will | Built in (birth/death, `STATE`) |
| Discovery | By convention or catalog | Automatic from birth messages |
| Interoperability | Depends on agreed conventions | Defined by a specification and TCK |
| Command model | Application-defined | `NCMD`/`DCMD` |
| Payload size | Larger | Smaller |
| Ease of debugging | Very easy with any MQTT client | Requires a Sparkplug-aware decoder |
| Hierarchy depth in topics | Any depth | Depth expressed in metric names |

#### MQTT/Sparkplug versus OPC UA

**OPC UA** is a client/server and publish/subscribe standard (IEC 62541) with a rich address-space information model, methods, and built-in security. MQTT/Sparkplug is a lighter-weight, broker-based publish/subscribe stack with simpler semantics.

| Aspect | OPC UA | MQTT/Sparkplug |
| --- | --- | --- |
| Model richness | Very high (typed nodes, references, methods, alarms) | Moderate (typed metrics, properties, templates) |
| Connection direction | Client connects into the server | Devices connect out to a broker |
| Scaling to many consumers | Server load grows with clients | Broker fans out |
| Typical use | Machine-level access, engineering, rich models | Site-to-enterprise distribution, cloud ingestion |

They are frequently combined: OPC UA between the PLC and the gateway, MQTT/Sparkplug from the gateway upward.

---

### Interoperability and Conformance

- The Eclipse Sparkplug project provides a **Technology Compatibility Kit (TCK)** that tests brokers, edge nodes, and host applications against the normative statements of the specification.
- Products can be listed as Sparkplug compatible after passing the TCK. Request the compatibility statement and the specification version for each product [Unverified: check current program details on the Eclipse Sparkplug site].
- Check these in any product evaluation: specification release, MQTT versions supported, maximum packet size, retained-message and Will support, template support, and whether primary-host behavior is implemented.
- Mixed-vendor systems should be validated end to end (birth, data, rebirth, command, outage), not just per product.

---

### Commissioning and Testing Checklist

1. **Transport:** verify TLS versions, certificate chains, host names, and that plaintext ports are closed.
2. **Identity:** confirm unique client IDs and that certificates map to the intended ACL accounts.
3. **ACLs:** test that each client can publish and subscribe only where intended, and that the Will topic is permitted.
4. **Birth:** confirm `NBIRTH` has `seq = 0`, a `bdSeq` matching the Will, and `Node Control/Rebirth`. Confirm `DBIRTH` lists every metric with name, alias, and datatype.
5. **Data:** compare published values with the PLC and the physical measurement. Check units, scaling, timestamps, and the deadband behavior.
6. **Sequence handling:** drop or reorder messages in a test and verify the host detects the gap and requests a rebirth.
7. **Death handling:** cut the edge node's network (unplug the cable) and verify the `NDEATH` arrives within about $1.5\,T_{ka}$ and the host marks the data stale.
8. **Stale death:** reconnect quickly and verify the host ignores an `NDEATH` with an older `bdSeq`.
9. **Host restart:** restart the host and confirm the `STATE` handshake and that all nodes rebirth.
10. **Broker restart:** confirm nodes reconnect with randomized back-off, that births are handled without overload, and that retained `STATE` messages survive if persistence is enabled.
11. **Store and forward:** run an extended outage and verify historical replay order, the `is_historical` flag, and catch-up time.
12. **Commands:** send valid, out-of-range, wrong-mode, and interlocked write requests, and verify PLC-side rejection and logging.
13. **Time:** verify clock synchronization between PLC, gateway, and host, since metric timestamps come from the source.
14. **Isolation test:** disable the gateway or broker and verify the PLC control behavior is unchanged.

---

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Duplicate MQTT client IDs | Nodes repeatedly kick each other off | Unique IDs derived from group and node names |
| Persistent sessions (`CleanSession = false`) for Sparkplug clients | Stale queued messages delivered after reconnect | Clean session (or clean start with expiry 0) as the specification requires |
| `bdSeq` in `NBIRTH` not matching the Will | Host cannot pair death with birth and may ignore real deaths | Use one `bdSeq` value for the Will and the birth, and increment per connection |
| Publishing data before the births | Host cannot decode aliases | Send `NBIRTH`, then `DBIRTH`, then data |
| Not resetting `seq` at rebirth | Spurious gap detection | `seq = 0` on every `NBIRTH` |
| Alias collisions or reuse across births with different meanings | Wrong values in the wrong metrics | Stable alias assignment; unique within a node or device |
| Signed integers written directly into unsigned fields | Exceptions or huge positive numbers | Convert to two's-complement unsigned in the encoder |
| Ignoring the reorder timeout on the host | Needless rebirth storms | Wait briefly for reordered messages before rebirth |
| Rebirth storm after a broker restart | Broker or network overload | Randomized reconnect back-off; birth-rate limits |
| Broker without proper Will or retained-message support | State tracking fails | Use a Sparkplug-compatible broker; run the TCK or equivalent tests |
| Wildcard `#` subscriptions for every client | Data exposure and load | Narrow ACLs and filters |
| Bridging brokers without checking Will handling | Death messages lost or duplicated across the bridge | Test failure scenarios across bridges; consider host-side logic that tolerates them |
| Writing `DCMD` values straight to control variables | Unsafe or unvalidated process changes | Request registers with PLC-side validation |
| Using QoS 2 or retained flags on data topics "for safety" | Higher latency and broker load without benefit | Follow the Sparkplug QoS and retain rules |
| Very short keep-alive on unreliable links | False disconnects and Will messages | Tune keep-alive to the link quality |
| Timestamps assigned by the gateway on send instead of at capture | Distorted event order | Use source timestamps in UTC from the PLC or device |
| No monitoring of the messaging layer | Silent data loss | Monitor connections, message rates, `seq` gaps, and certificate expiry |

---

**Conclusion**

MQTT gives industrial systems an efficient, broker-based publish/subscribe transport with topics, QoS levels, retained messages, sessions, and Last Will. Sparkplug B adds what industrial deployments need: a fixed topic namespace, birth and death certificates with `seq` and `bdSeq` counters, a primary-host `STATE` message, and a compact typed payload with aliases, properties, and templates. Together they let a PLC or gateway publish self-describing data by exception, let hosts know precisely which data is current or stale, and let commands travel back through a defined path. Reliable implementations keep control logic independent of the messaging layer, use mutual TLS and per-client ACLs on a broker in a DMZ, validate every write in the PLC, and test outages, restarts, and sequence gaps. Feature support, limits, and compatibility vary by broker, product, and specification release, so confirm each on the actual configuration.

**Related Topics**

- Unified Namespace design and mapping from Sparkplug metrics to ISA-95 hierarchies
- MQTT 5.0 features for industrial use: shared subscriptions, message expiry, and user properties
- MQTT broker clustering, persistence, and bridging between sites
- Protocol Buffers and Sparkplug payload encoding internals
- Sparkplug templates and user-defined types for asset modeling
- Eclipse Tahu libraries and the Sparkplug TCK
- OPC UA to MQTT gateway design and OPC UA PubSub over MQTT
- IEC 62443 zones, conduits, and the industrial DMZ for message brokers
- Certificate management and PKI for large fleets of edge nodes
- Store-and-forward design and historian integration
- Time synchronization (NTP and PTP) and timestamp quality in data pipelines
- Monitoring and observability of IIoT messaging pipelines
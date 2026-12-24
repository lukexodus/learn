## Sparkplug B


### Overview

**Sparkplug** is an open specification, governed by the Eclipse Sparkplug Working Group within Eclipse IoT, that defines how industrial devices and applications exchange data over **MQTT**. Plain MQTT standardizes the transport but leaves the topic structure, payload encoding, device state tracking, and failure semantics to each project. Sparkplug fills those gaps with three things:

1. A fixed **topic namespace** (`spBv1.0/...`).
2. A binary **Protocol Buffers (Protobuf) payload** schema for metrics, datasets, templates, and properties.
3. A **state management protocol** (birth and death certificates, sequence numbers, rebirth requests) that lets a SCADA/IIoT application know, at any moment, which devices exist, what data they expose, and whether the values are current.

This content assumes the **Sparkplug 3.0** specification, which was also published as ISO/IEC 20237:2023. Newer revisions may exist, so verify details against the current Eclipse Sparkplug specification.

**Key Points**

- The "B" in Sparkplug B identifies the Protobuf payload encoding and the `spBv1.0` namespace. It is the encoding normatively defined in 3.0.
- Sparkplug is **MQTT-based but opinionated**. It constrains how MQTT features (Last Will, retained messages, QoS, clean sessions) are used.
- It is **stateful over a stateless transport**: birth certificates publish the full data model, data messages carry only changes, and death certificates mark data stale.
- It is **self-describing**: a host application discovers metrics, data types, units, and structure from birth messages without prior configuration of the edge device.
- It uses **report by exception**, so bandwidth is spent only when values change.
- It is a *data model and state protocol*, not a security or equipment-modeling standard. Security still depends on TLS, authentication, and broker ACLs.

### Background and Positioning

Sparkplug originated in 2016 at Cirrus Link Solutions, founded by Arlen Nipper (a co-creator of MQTT) and Chad Kienle, to give SCADA systems a plug-and-play MQTT interoperability layer. It was contributed to the Eclipse Foundation, where the Sparkplug Working Group now maintains the specification, the **Eclipse Tahu** reference implementations, and a **Technology Compatibility Kit (TCK)** that tests brokers, edge nodes, and host applications for compliance.

| Concern | Plain MQTT | Sparkplug B |
| --- | --- | --- |
| Topic structure | Free-form, project-defined | Fixed: `spBv1.0/{group}/{type}/{node}[/{device}]` |
| Payload | Opaque bytes | Protobuf `Payload` with typed metrics |
| Device discovery | Out of band | Birth certificates (NBIRTH, DBIRTH) |
| Liveness | Application convention | Death certificates via MQTT Last Will, plus device-level DDEATH |
| Data freshness | Application convention | Quality property, stale marking, sequence numbers |
| Consistency recovery | Application-defined | Rebirth command |
| Bandwidth optimization | Application-defined | Report by exception and metric aliases |
| Interoperability | Per-vendor integration | Any compliant node and host interoperate |

### Architecture and Roles

Sparkplug defines four roles.

- **MQTT Server (broker):** routes messages and must support the MQTT features Sparkplug depends on (QoS 0 and 1, retained messages, Last Will, wildcards, ordered delivery).
- **Edge Node:** an MQTT client that connects to the broker and typically aggregates one or more devices. It is often a gateway, PLC, or edge computer.
- **Device:** a physical or logical data source (sensor, drive, machine) attached to an Edge Node. A device is not an MQTT client itself, because the Edge Node speaks MQTT on its behalf.
- **Host Application:** a consumer and controller such as a SCADA system, historian, MES, or analytics platform. A *Primary Host Application* is the single application an Edge Node treats as authoritative for its online state.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Sparkplug B Roles and Message Flow (svg_diagram)</title>
<rect width="760" height="330" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">Sparkplug B Roles and Message Flow (svg_diagram)</text>
<rect x="20" y="70" width="130" height="56" rx="6" fill="#ede7f6" stroke="#4527a0" />
<text x="85" y="94" text-anchor="middle" font-weight="bold" fill="#311b92">PLC / Drive</text>
<text x="85" y="112" text-anchor="middle" fill="#263238">Device</text>
<rect x="20" y="170" width="130" height="56" rx="6" fill="#ede7f6" stroke="#4527a0" />
<text x="85" y="194" text-anchor="middle" font-weight="bold" fill="#311b92">Sensor Bank</text>
<text x="85" y="212" text-anchor="middle" fill="#263238">Device</text>
<rect x="200" y="60" width="150" height="176" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="275" y="88" text-anchor="middle" font-weight="bold" fill="#0d47a1">Edge Node</text>
<text x="275" y="112" text-anchor="middle" fill="#263238">MQTT client</text>
<text x="275" y="134" text-anchor="middle" fill="#263238">Group: PlantA</text>
<text x="275" y="154" text-anchor="middle" fill="#263238">Node: Gateway01</text>
<text x="275" y="182" text-anchor="middle" fill="#263238">Publishes births,</text>
<text x="275" y="200" text-anchor="middle" fill="#263238">data, death (Will)</text>
<rect x="400" y="60" width="130" height="176" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="465" y="88" text-anchor="middle" font-weight="bold" fill="#bf360c">MQTT Broker</text>
<text x="465" y="120" text-anchor="middle" fill="#263238">Routes spBv1.0</text>
<text x="465" y="140" text-anchor="middle" fill="#263238">topics, retains</text>
<text x="465" y="160" text-anchor="middle" fill="#263238">STATE, delivers</text>
<text x="465" y="180" text-anchor="middle" fill="#263238">Will on failure</text>
<rect x="580" y="70" width="160" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="660" y="94" text-anchor="middle" font-weight="bold" fill="#1b5e20">Primary Host</text>
<text x="660" y="112" text-anchor="middle" fill="#263238">SCADA / IIoT platform</text>
<rect x="580" y="170" width="160" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="660" y="194" text-anchor="middle" font-weight="bold" fill="#1b5e20">Historian / MES</text>
<text x="660" y="212" text-anchor="middle" fill="#263238">Host Application</text>
<line x1="150" y1="98" x2="198" y2="98" stroke="#37474f" stroke-width="1.5" marker-end="url(#spArrow)" />
<line x1="150" y1="198" x2="198" y2="198" stroke="#37474f" stroke-width="1.5" marker-end="url(#spArrow)" />
<line x1="352" y1="148" x2="398" y2="148" stroke="#37474f" stroke-width="1.5" marker-end="url(#spArrow)" />
<line x1="532" y1="98" x2="578" y2="98" stroke="#37474f" stroke-width="1.5" marker-end="url(#spArrow)" />
<line x1="532" y1="198" x2="578" y2="198" stroke="#37474f" stroke-width="1.5" marker-end="url(#spArrow)" />
<text x="175" y="62" text-anchor="middle" font-size="10" fill="#37474f">native protocol</text>
<text x="375" y="140" text-anchor="middle" font-size="10" fill="#37474f">NBIRTH</text>
<text x="375" y="166" text-anchor="middle" font-size="10" fill="#37474f">NDATA</text>
<text x="555" y="90" text-anchor="middle" font-size="10" fill="#37474f">all</text>
<text x="380" y="276" text-anchor="middle" fill="#37474f">Hosts send NCMD and DCMD back through the broker to the Edge Node.</text>
<text x="380" y="298" text-anchor="middle" fill="#37474f">The Primary Host announces its own state on the STATE topic.</text>
</svg>

### Topic Namespace

All Sparkplug B topics (except the host STATE topic) follow this structure:



```
spBv1.0/{group_id}/{message_type}/{edge_node_id}[/{device_id}]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 170" width="760" height="170" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Sparkplug B Topic Anatomy (svg_diagram)</title>
<rect width="760" height="170" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">Sparkplug B Topic Anatomy (svg_diagram)</text>
<rect x="20" y="50" width="135" height="50" fill="#e3f2fd" stroke="#1565c0" />
<text x="87" y="80" text-anchor="middle" font-weight="bold" fill="#0d47a1">spBv1.0</text>
<rect x="160" y="50" width="135" height="50" fill="#fff3e0" stroke="#e65100" />
<text x="227" y="80" text-anchor="middle" font-weight="bold" fill="#bf360c">PlantA</text>
<rect x="300" y="50" width="135" height="50" fill="#e8f5e9" stroke="#2e7d32" />
<text x="367" y="80" text-anchor="middle" font-weight="bold" fill="#1b5e20">DDATA</text>
<rect x="440" y="50" width="135" height="50" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="507" y="80" text-anchor="middle" font-weight="bold" fill="#4a148c">Gateway01</text>
<rect x="580" y="50" width="135" height="50" fill="#fce4ec" stroke="#ad1457" />
<text x="647" y="80" text-anchor="middle" font-weight="bold" fill="#880e4f">Press7</text>
<text x="87" y="122" text-anchor="middle" fill="#37474f">namespace</text>
<text x="227" y="122" text-anchor="middle" fill="#37474f">group_id</text>
<text x="367" y="122" text-anchor="middle" fill="#37474f">message_type</text>
<text x="507" y="122" text-anchor="middle" fill="#37474f">edge_node_id</text>
<text x="647" y="122" text-anchor="middle" fill="#37474f">device_id (optional)</text>
<text x="380" y="152" text-anchor="middle" fill="#37474f">Node-level messages (NBIRTH, NDATA, NCMD, NDEATH) omit the device_id.</text>
</svg>

| Element | Meaning | Rules |
| --- | --- | --- |
| `spBv1.0` | Namespace and version identifier | Fixed for Sparkplug B |
| `group_id` | Logical grouping of Edge Nodes (site, line, area) | UTF-8; must not contain `+`, `#`, or `/` |
| `message_type` | One of the message types below | Fixed vocabulary |
| `edge_node_id` | Unique identifier of the Edge Node within the group | Same character rules |
| `device_id` | Device attached to the Edge Node | Present only for device messages |

The combination `group_id` + `edge_node_id` must be unique across the system. The namespace carries only three hierarchy levels, so plant-hierarchy detail (line, cell, machine, tag path) lives in the **metric names** inside the payload (for example `Press7/Hydraulics/Pressure`), not in the topic.

The host application's own state uses a separate topic:



```
spBv1.0/STATE/{sparkplug_host_id}
```

### Message Types

| Message Type | Published By | Purpose | QoS | Retained |
| --- | --- | --- | --- | --- |
| `NBIRTH` | Edge Node | Edge Node comes online and announces its full metric set | 0 | No |
| `NDEATH` | Broker (as the Edge Node's MQTT Will) | Edge Node connection ended abnormally | 1 | No |
| `DBIRTH` | Edge Node | A device comes online with its full metric set | 0 | No |
| `DDEATH` | Edge Node | A device is no longer available | 0 | No |
| `NDATA` | Edge Node | Changed node-level metric values | 0 | No |
| `DDATA` | Edge Node | Changed device-level metric values | 0 | No |
| `NCMD` | Host Application | Write or command to an Edge Node | 0 | No |
| `DCMD` | Host Application | Write or command to a device | 0 | No |
| `STATE` | Host Application (and its Will) | Host Application online/offline | 1 | Yes |

**Why QoS 0 for data?** Sparkplug assumes MQTT runs over TCP, which already provides ordered, reliable byte delivery on a live connection. Instead of relying on QoS 1/2 queues, Sparkplug detects loss with a per-message **sequence number** and recovers with a **rebirth**. This avoids backlogs of stale queued values. Only the death certificates and host STATE use QoS 1, because their delivery on failure must be assured.

### MQTT Session Requirements

Sparkplug constrains MQTT behavior for Edge Nodes (details in the specification; broker and client behavior may vary):

- **Clean session:** the Edge Node connects with a clean session (MQTT 3.1.1 Clean Session = true). State is re-established by births, so no broker-side session state is wanted. With MQTT 5 this corresponds to Clean Start = true and a Session Expiry Interval of 0.
- **Last Will:** the Edge Node registers an `NDEATH` Will (QoS 1, not retained) before connecting.
- **Subscriptions:** after connecting, the Edge Node subscribes to its `NCMD` and `DCMD` topics (and to the primary host's STATE topic when one is configured).
- **MQTT version:** the 3.0 normative assertions are written for MQTT 3.1.1. MQTT 5 features such as shared subscriptions or reason codes are not part of the core Sparkplug contract [Inference: use of MQTT 5 is broker-dependent and later specification revisions may extend this].

### Connection and Birth Sequence

```mermaid
sequenceDiagram
    participant H as Host Application
    participant B as MQTT Broker
    participant N as Edge Node
    H->>B: CONNECT with Will STATE offline, retained, QoS 1
    H->>B: SUBSCRIBE spBv1.0 wildcard
    H->>B: PUBLISH STATE online, retained, QoS 1
    N->>B: CONNECT with Will NDEATH carrying bdSeq
    N->>B: SUBSCRIBE NCMD, DCMD, host STATE
    B-->>N: Retained STATE online
    N->>B: PUBLISH NBIRTH, seq 0, bdSeq, Node Control Rebirth
    B->>H: NBIRTH
    N->>B: PUBLISH DBIRTH, seq 1, all device metrics
    B->>H: DBIRTH
    loop On value change
        N->>B: PUBLISH DDATA, seq increments, alias plus value
        B->>H: DDATA
    end
    Note over N,B: Network failure or keep alive timeout
    B->>H: NDEATH, published as the Will with matching bdSeq
```

**Edge Node procedure**

1. Build the `NDEATH` payload (a single `bdSeq` metric) and register it as the MQTT Will (QoS 1, retain false).
2. Connect to the broker with a clean session.
3. Subscribe to `NCMD` and `DCMD` topics for itself, and to the primary host's `STATE` topic if one is configured.
4. If a primary host is configured, wait for its `STATE` to report online before publishing.
5. Publish `NBIRTH` with `seq = 0` and the same `bdSeq` as the Will.
6. Publish a `DBIRTH` for each device (`seq` incrementing).
7. Publish `NDATA`/`DDATA` on change, incrementing `seq` per message.

**Host Application procedure**

1. Register a Will on `spBv1.0/STATE/{host_id}` with payload `{"online": false, "timestamp": ...}` (QoS 1, retain true).
2. Connect and subscribe to `spBv1.0/#` (or a narrower filter).
3. Publish the retained `{"online": true, "timestamp": ...}` STATE message, using the same timestamp as the Will so receivers can correlate them.
4. Maintain a model of each Edge Node and device from births, update it from data messages, and mark data stale on deaths.

### Sequence Numbers

Two counters give the host loss and ordering detection.

**`seq` (message sequence).** An 8-bit counter in the payload.

- `NBIRTH` carries `seq = 0`.
- Every subsequent `DBIRTH`, `DDEATH`, `NDATA`, and `DDATA` from that Edge Node (devices included) increments it, wrapping after 255.
- `NDEATH` carries no `seq`.

$$seq_{n+1} = (seq_n + 1) \bmod 256$$

A host computes the gap against the value it expects:

$$\Delta = (seq_{recv} - seq_{expected}) \bmod 256$$

If $\Delta \neq 0$, a message was lost or reordered. After a configurable reorder timeout, the host issues a **Rebirth** request.

**`bdSeq` (birth/death sequence).** A counter carried as a metric in both `NBIRTH` and the Will `NDEATH`, incrementing per MQTT session and wrapping after 255. Because the `NDEATH` Will is created *before* the connection, a host can tell whether an `NDEATH` belongs to the *current* session:

- If `NDEATH.bdSeq` equals the latest `NBIRTH.bdSeq`, the node died and its data must be marked stale.
- If it does not match, it is a late death certificate from an earlier session, and the host ignores it.

### State Tracking

```mermaid
stateDiagram-v2
    [*] --> Unknown
    Unknown --> Online: NBIRTH received
    Online --> Online: DATA with expected seq
    Online --> Stale: NDEATH with matching bdSeq
    Online --> Unsynced: seq gap beyond reorder timeout
    Unsynced --> Online: NBIRTH after Rebirth command
    Stale --> Online: NBIRTH received
    Online --> Stale: Host loses broker connection
```

### Rebirth

A **Rebirth** asks an Edge Node to republish its full birth certificates without reconnecting. The host publishes an `NCMD` containing the metric `Node Control/Rebirth` set to `true`. The Edge Node responds with a fresh `NBIRTH` (same `bdSeq` as its current session, `seq` reset to 0) followed by `DBIRTH` messages.

A host triggers a rebirth when it:

- detects a `seq` gap or ordering violation,
- receives data for a node or device it has not seen born,
- receives data referencing an alias it does not know,
- starts up or reconnects and needs to rebuild its model.

### Payload Format

Sparkplug B payloads are Protobuf messages. The following is an abbreviated excerpt of the schema (`sparkplug_b.proto`, package `org.eclipse.tahu.protobuf`). The authoritative file is published in the Eclipse Sparkplug and Tahu repositories.

```protobuf
syntax = "proto2";
package org.eclipse.tahu.protobuf;

message Payload {
  // DataType enum, Template, DataSet, PropertyValue, PropertySet,
  // MetaData messages omitted for brevity

  message Metric {
    optional string   name          = 1;   // metric name, e.g. "Hydraulics/Pressure"
    optional uint64   alias         = 2;   // numeric alias used instead of name in data messages
    optional uint64   timestamp     = 3;   // ms since Unix epoch, UTC
    optional uint32   datatype      = 4;   // DataType enum value
    optional bool     is_historical = 5;   // value is buffered/historical, not current
    optional bool     is_transient  = 6;   // value need not be persisted by the host
    optional bool     is_null       = 7;   // value is null
    optional MetaData metadata      = 8;
    optional PropertySet properties = 9;   // e.g. Quality, engineering units
    oneof value {
      uint32  int_value     = 10;
      uint64  long_value    = 11;
      float   float_value   = 12;
      double  double_value  = 13;
      bool    boolean_value = 14;
      string  string_value  = 15;
      bytes   bytes_value   = 16;
      DataSet dataset_value = 17;
      Template template_value = 18;
    }
  }

  optional uint64 timestamp = 1;   // time the payload was sent, ms since epoch
  repeated Metric metrics   = 2;
  optional uint64 seq       = 3;   // message sequence number 0-255
  optional string uuid      = 4;
  optional bytes  body      = 5;
}
```

#### Data Types

| Value | Type | Protobuf Field Used |
| --- | --- | --- |
| 1, 2, 3 | Int8, Int16, Int32 | `int_value` |
| 4 | Int64 | `long_value` |
| 5, 6, 7 | UInt8, UInt16, UInt32 | `int_value` |
| 8 | UInt64 | `long_value` |
| 9 | Float | `float_value` |
| 10 | Double | `double_value` |
| 11 | Boolean | `boolean_value` |
| 12 | String | `string_value` |
| 13 | DateTime (ms since epoch) | `long_value` |
| 14 | Text | `string_value` |
| 15 | UUID | `string_value` |
| 16 | DataSet | `dataset_value` |
| 17 | Bytes | `bytes_value` |
| 18 | File | `bytes_value` (with metadata) |
| 19 | Template | `template_value` |
| 20, 21 | PropertySet, PropertySetList | Used within properties |
| 22 to 34 | Arrays (Int8Array through DateTimeArray) | `bytes_value` (packed encoding, added in 3.0) |

Signed integers narrower than 64 bits are carried in the unsigned `int_value` field, so receivers must reinterpret them according to `datatype`.

#### Metric Names, Aliases, and Properties

- **Names** are hierarchical strings using `/` as a path separator (for example `Press7/Hydraulics/Pressure`). They are the stable identity of a metric.
- **Aliases** are small unsigned integers assigned in the birth message. Data messages may then identify the metric by alias alone, which shortens each metric entry on the wire.
- **Properties** (a `PropertySet`) attach metadata such as engineering units, range limits, and a **Quality** value. Property names like `engUnit`, `engLow`, `engHigh`, and `Quality` are conventions used by common tooling. Quality follows OPC UA-style semantics, where a good value and a stale value are distinguished [Unverified: exact numeric quality codes should be confirmed against the specification].
- **Timestamps** are in milliseconds since the Unix epoch, UTC. The payload timestamp is the send time, while a metric timestamp is when the value was sampled.

**Alias saving estimate.** In Protobuf, a string field costs 1 tag byte, a length prefix, and the characters; a varint field costs 1 tag byte plus 1 to 2 bytes for values below 16384. For the 32-character name `Press7/Hydraulics/Pressure/Main`:

$$B_{name} = 1 + 1 + 32 = 34 \text{ bytes}, \qquad B_{alias} = 1 + 2 = 3 \text{ bytes (alias 150)}$$

That saves 31 bytes per metric entry in every data message, before value, timestamp, and datatype fields.

#### Datasets

A **DataSet** is a table: a column count, column names, column types, and rows of typed values. It suits recipes, batch records, small time series, or any structured array that must travel as a single metric.

#### Templates

A **Template** is a reusable complex type, analogous to a user-defined structure or UDT in a PLC:

- A **template definition** (published in the birth message, with names under a `_types_/` prefix by convention) lists member metrics and parameters.
- A **template instance** is a metric whose `template_value` references a definition and supplies values for its members.

This lets a host receive, for example, a `Motor` type once and then many motor instances without repeating the structure.

### Node Control Metrics

Edge Nodes expose control and descriptive metrics in `NBIRTH`:

| Metric | Type | Purpose |
| --- | --- | --- |
| `bdSeq` | Int64 | Birth/death sequence for session correlation (required) |
| `Node Control/Rebirth` | Boolean | Host writes `true` to request a rebirth (required) |
| `Node Control/Next Server` | Boolean | Host asks the node to move to the next configured broker |
| `Node Control/Scan Rate` | Int64 | Requested sampling period in ms |
| `Node Control/Reboot` | Boolean | Request the Edge Node to reboot |
| `Properties/...` | Various | Optional descriptive data (hardware, firmware, and similar) |

### Primary Host Behavior

When an Edge Node is configured with a Primary Host ID:

- It subscribes to `spBv1.0/STATE/{host_id}` and uses the retained message to learn whether the host is online.
- It publishes births and data only while the primary host is online.
- If the primary host goes offline, the Edge Node may buffer data and, when the host returns, publish a new birth followed by the buffered values flagged `is_historical = true`.

Hosts must treat `is_historical` metrics as past samples (for insertion into a historian) rather than as the current value. Buffering depth and replay order are implementation-specific.

### Report by Exception

Edge Nodes publish a metric only when its value changes (optionally past a deadband). Compared with fixed-rate polling, the steady-state load scales with the *change rate* instead of the *scan rate*:

$$B_{poll} = N \cdot f \cdot S, \qquad B_{rbe} = N \cdot f \cdot p \cdot S$$

where $N$ is the number of metrics, $f$ the scan rate in Hz, $S$ the average bytes per metric update, and $p$ the fraction of scans in which a value actually changes. With $N = 5000$, $f = 1$, and $p = 0.02$, report by exception moves about 100 metric updates per second instead of 5000, a 50-fold reduction. This is an illustrative estimate that ignores MQTT, TCP, and TLS framing, and real savings depend on how noisy the signals are.

### Practical Examples

#### Example: Edge Node (Python)

This sketch uses `paho-mqtt` 2.x and a Python module generated from the Sparkplug Protobuf schema with `protoc --python_out=. sparkplug_b.proto`. The generated module name and enum access can differ by `protoc` version, so numeric data type constants are defined locally.

```python
import time
import paho.mqtt.client as mqtt
import sparkplug_b_pb2 as sp          # generated from sparkplug_b.proto

P = sp.Payload
INT64, DOUBLE, BOOLEAN = 4, 10, 11    # DataType enum values
NS, GROUP, NODE, DEVICE = "spBv1.0", "PlantA", "Gateway01", "Press7"

# name, alias, datatype, initial value
METRICS = [
    ("Hydraulics/Pressure", 1, DOUBLE, 182.4),
    ("Cycle/Count",         2, INT64,  0),
    ("Running",             3, BOOLEAN, False),
]
TYPES = {alias: dtype for _, alias, dtype, _ in METRICS}
state = {"seq": 0, "bdseq": 0}

def topic(msg_type, device=None):
    base = f"{NS}/{GROUP}/{msg_type}/{NODE}"
    return f"{base}/{device}" if device else base

def now_ms():
    return int(time.time() * 1000)

def next_seq():
    state["seq"] = (state["seq"] + 1) % 256
    return state["seq"]

def set_value(m, v):
    if m.datatype == DOUBLE:   m.double_value = float(v)
    elif m.datatype == INT64:  m.long_value = int(v)
    elif m.datatype == BOOLEAN: m.boolean_value = bool(v)

def add_bdseq(p):
    m = p.metrics.add()
    m.name, m.datatype, m.long_value = "bdSeq", INT64, state["bdseq"]

def ndeath_payload():
    p = P(); p.timestamp = now_ms(); add_bdseq(p)
    return p.SerializeToString()

def nbirth_payload():
    state["seq"] = 0
    p = P(); p.timestamp = now_ms(); p.seq = 0
    add_bdseq(p)
    m = p.metrics.add()
    m.name, m.datatype, m.boolean_value = "Node Control/Rebirth", BOOLEAN, False
    return p.SerializeToString()

def dbirth_payload():
    p = P(); p.timestamp = now_ms(); p.seq = next_seq()
    for name, alias, dtype, value in METRICS:
        m = p.metrics.add()
        m.name, m.alias, m.timestamp, m.datatype = name, alias, p.timestamp, dtype
        set_value(m, value)
    return p.SerializeToString()

def ddata_payload(changes):               # {alias: value}
    p = P(); p.timestamp = now_ms(); p.seq = next_seq()
    for alias, value in changes.items():
        m = p.metrics.add()               # alias only, no name
        m.alias, m.timestamp, m.datatype = alias, p.timestamp, TYPES[alias]
        set_value(m, value)
    return p.SerializeToString()

def publish_births(client):
    client.publish(topic("NBIRTH"), nbirth_payload(), qos=0, retain=False)
    client.publish(topic("DBIRTH", DEVICE), dbirth_payload(), qos=0, retain=False)

def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        print("Connect failed:", reason_code); return
    client.subscribe([(topic("NCMD"), 0), (f"{NS}/{GROUP}/DCMD/{NODE}/+", 0)])
    publish_births(client)

def on_message(client, userdata, msg):
    if msg.topic == topic("NCMD"):
        cmd = P(); cmd.ParseFromString(msg.payload)
        for m in cmd.metrics:
            if m.name == "Node Control/Rebirth" and m.boolean_value:
                publish_births(client)    # same bdSeq, seq restarts at 0

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=NODE,
                     protocol=mqtt.MQTTv311, clean_session=True)
client.tls_set(ca_certs="ca.crt", certfile="gw01.crt", keyfile="gw01.key")
client.on_connect, client.on_message = on_connect, on_message

# The Will must carry the bdSeq of THIS session. Production code should build a
# fresh Will with an incremented bdSeq before every (re)connect, because
# automatic reconnection reuses the original Will.
client.will_set(topic("NDEATH"), ndeath_payload(), qos=1, retain=False)
client.connect("broker.example.local", 8883, keepalive=30)
client.loop_start()

last = 182.4
while True:
    time.sleep(1)
    new = last + 0.3                      # stand-in for a real reading
    if abs(new - last) >= 0.25:           # deadband: report by exception
        client.publish(topic("DDATA", DEVICE), ddata_payload({1: new}), qos=0)
        last = new
```

#### Example: Host Application (Python)

```python
import json, time
import paho.mqtt.client as mqtt
import sparkplug_b_pb2 as sp

P = sp.Payload
HOST_ID = "scada01"
STATE_TOPIC = f"spBv1.0/STATE/{HOST_ID}"
nodes = {}   # (group, node) -> {"seq", "bdseq", "online", "aliases"}

def request_rebirth(client, group, node):
    cmd = P(); cmd.timestamp = int(time.time() * 1000)
    m = cmd.metrics.add()
    m.name, m.datatype, m.boolean_value = "Node Control/Rebirth", 11, True
    client.publish(f"spBv1.0/{group}/NCMD/{node}", cmd.SerializeToString(), qos=0)

def on_message(client, userdata, msg):
    parts = msg.topic.split("/")
    if parts[0] != "spBv1.0" or parts[1] == "STATE":
        return
    _, group, mtype, node, *rest = parts
    device = rest[0] if rest else None
    p = P(); p.ParseFromString(msg.payload)
    st = nodes.setdefault((group, node),
                          {"seq": None, "bdseq": None, "online": False, "aliases": {}})

    if mtype == "NBIRTH":
        st.update(seq=p.seq, online=True, aliases={})
        for m in p.metrics:
            if m.name == "bdSeq":
                st["bdseq"] = m.long_value
            elif m.HasField("alias"):
                st["aliases"][(None, m.alias)] = m.name
    elif mtype == "NDEATH":
        bd = next((m.long_value for m in p.metrics if m.name == "bdSeq"), None)
        if bd == st["bdseq"]:                       # belongs to the current session
            st["online"] = False                    # mark all node/device metrics stale
    elif mtype in ("DBIRTH", "NDATA", "DDATA", "DDEATH"):
        expected = None if st["seq"] is None else (st["seq"] + 1) % 256
        if expected is None or p.seq != expected:
            # Production code waits for a reorder timeout before requesting rebirth
            request_rebirth(client, group, node)
            return
        st["seq"] = p.seq
        for m in p.metrics:
            if mtype == "DBIRTH" and m.HasField("alias"):
                st["aliases"][(device, m.alias)] = m.name
            name = m.name or st["aliases"].get((device, m.alias), f"alias:{m.alias}")
            field = m.WhichOneof("value")
            print(group, node, device, name, getattr(m, field) if field else None)

def on_connect(client, userdata, flags, reason_code, properties):
    client.subscribe("spBv1.0/#", qos=0)
    client.publish(STATE_TOPIC, json.dumps({"online": True, "timestamp": userdata["ts"]}),
                   qos=1, retain=True)

ts = int(time.time() * 1000)
client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=HOST_ID,
                     protocol=mqtt.MQTTv311, userdata={"ts": ts})
client.will_set(STATE_TOPIC, json.dumps({"online": False, "timestamp": ts}),
                qos=1, retain=True)
client.tls_set(ca_certs="ca.crt")
client.username_pw_set("scada01", "change-me")
client.on_connect, client.on_message = on_connect, on_message
client.connect("broker.example.local", 8883, keepalive=30)
client.loop_forever()
```

**Output**

Illustrative host log lines after the Edge Node above comes online and a value changes (formatting and values will vary):



```
PlantA Gateway01 Press7 Hydraulics/Pressure 182.4
PlantA Gateway01 Press7 Cycle/Count 0
PlantA Gateway01 Press7 Running False
PlantA Gateway01 Press7 Hydraulics/Pressure 182.7
```

The last line arrives in a `DDATA` message that carried only alias `1`. The host recovered the name `Hydraulics/Pressure` from the earlier `DBIRTH`.

#### Example: Decoded Birth Message (Text Form)



```
topic: spBv1.0/PlantA/DBIRTH/Gateway01/Press7
timestamp: 1790000000000
seq: 1
metrics {
  name: "Hydraulics/Pressure"
  alias: 1
  timestamp: 1790000000000
  datatype: 10
  double_value: 182.4
  properties { keys: "engUnit" values { type: 12 string_value: "bar" } }
}
metrics { name: "Cycle/Count" alias: 2 datatype: 4 long_value: 0 }
metrics { name: "Running"     alias: 3 datatype: 11 boolean_value: false }
```

#### Example: Broker ACL Sketch (Mosquitto Syntax)

Per-node topic isolation limits the damage of a compromised credential. This sketch uses Mosquitto's ACL file format, and other brokers use different syntax.



```
user gw01
topic write spBv1.0/PlantA/NBIRTH/Gateway01
topic write spBv1.0/PlantA/NDEATH/Gateway01
topic write spBv1.0/PlantA/NDATA/Gateway01
topic write spBv1.0/PlantA/DBIRTH/Gateway01/+
topic write spBv1.0/PlantA/DDEATH/Gateway01/+
topic write spBv1.0/PlantA/DDATA/Gateway01/+
topic read  spBv1.0/PlantA/NCMD/Gateway01
topic read  spBv1.0/PlantA/DCMD/Gateway01/+
topic read  spBv1.0/STATE/scada01

user scada01
topic read  spBv1.0/#
topic write spBv1.0/+/NCMD/+
topic write spBv1.0/+/DCMD/+/+
topic write spBv1.0/STATE/scada01
```

### Sparkplug and the Unified Namespace

A **Unified Namespace (UNS)** is an architecture in which all plant data is published into one hierarchical namespace, typically organized along the ISA-95 equipment hierarchy. Sparkplug and UNS are often discussed together but solve different problems:

- Sparkplug standardizes *how* devices publish (state, payload, discovery). Its topic has only group, node, and device levels, with the deeper hierarchy encoded in metric names.
- A UNS emphasizes a *semantic, human-readable topic hierarchy* across the enterprise.

A common pattern is to run Sparkplug between the edge and a central data hub, and have a mapping layer republish selected metrics into a UNS topic tree for IT consumers. Whether that mapping layer is better placed at the edge or in the hub is a design trade-off that varies by organization.

### Comparison with Related Approaches

| Aspect | Sparkplug B | Plain MQTT with JSON | OPC UA Client/Server | OPC UA PubSub over MQTT |
| --- | --- | --- | --- | --- |
| Discovery | Birth certificates | Convention | Address space browsing | Metadata messages |
| Data model | Metrics, datasets, templates | Free-form | Rich information model | Rich information model |
| Encoding | Protobuf | JSON (typically) | Binary | JSON or UADP |
| State and liveness | Built in (Will, bdSeq, rebirth) | Custom | Session-based | Depends on configuration |
| Footprint | Small | Moderate | Larger | Moderate |
| Typical use | SCADA/IIoT data distribution | Ad hoc telemetry | Machine-level semantics and control | Vendor-neutral publish/subscribe |

These approaches are often combined, for example an OPC UA server on a machine feeding a Sparkplug Edge Node gateway.

### Compliance and Ecosystem

- **Specification:** maintained by the Eclipse Sparkplug Working Group. The normative text consists of numbered assertions that map to TCK tests.
- **Eclipse Tahu:** reference and sample implementations (including Java, Python, C, and JavaScript) and the Protobuf definition.
- **Sparkplug TCK:** automated tests for compatibility of brokers, Edge Nodes, and host applications.
- **Products:** many SCADA platforms, MQTT brokers, gateways, and edge devices implement Sparkplug (examples include Inductive Automation's Ignition with the Cirrus Link MQTT modules, HiveMQ, and EMQX). Check each product's current compatibility statement and the Eclipse compatibility listings, because support level and certification status change over time.

### Security Considerations

Sparkplug defines no authentication, encryption, or authorization of its own.

- Use **TLS** (mutual TLS with per-device certificates where practical) between Edge Nodes, hosts, and brokers.
- Apply **topic ACLs** so an Edge Node can publish only under its own group and node, and only the intended hosts can publish `NCMD`/`DCMD` and their own `STATE`.
- Treat `NCMD`/`DCMD` as **control-plane writes** to physical equipment. Restrict who can publish them, validate command values at the Edge Node, and log them.
- Protect the retained `STATE` topic, because a forged "offline" or "online" message can disrupt Edge Node behavior when a primary host is configured.
- Plan for broker clustering and failover, since reconnecting nodes must re-birth against whichever broker they reach.

### Common Pitfalls

- **Mismatched `bdSeq`:** reusing one Will across reconnects makes the host ignore valid `NDEATH` messages, or accept stale ones.
- **Not incrementing `seq` for device messages:** `seq` is per Edge Node, so device messages count toward the same counter.
- **Wrong `seq` after rebirth:** every `NBIRTH` must carry `seq = 0`.
- **Publishing births before subscribing:** the Edge Node can miss a rebirth command issued immediately after its birth.
- **Using QoS 1/2 for data:** this defeats Sparkplug's loss-detection model and can deliver stale queued data after reconnection.
- **Retaining data messages:** Sparkplug expects births to rebuild state, not retained values, so retained data confuses host state.
- **Treating `is_historical` values as current:** buffered samples replayed after an outage overwrite live values if the host does not honor the flag.
- **Putting hierarchy in the topic:** the namespace is fixed. Hierarchy belongs in metric names.
- **Duplicate `group_id`/`edge_node_id` pairs:** two nodes with the same identity produce interleaved sequences and constant rebirths.
- **Ignoring signed integer reinterpretation:** Int8/16/32 values travel in an unsigned field and must be cast according to `datatype`.
- **Assuming a broker is Sparkplug-ready:** verify support for the required MQTT features and any size or topic-length limits.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Host shows node online but metrics have no names | Host missed the birth and received alias-only data | Trigger a rebirth, confirm host subscribed before the node connected |
| Constant rebirth storms | `seq` errors, duplicate node IDs, or reordering across a broker cluster | Verify `seq` logic, unique `edge_node_id`, reorder timeout |
| Edge Node never publishes | Primary host STATE not online or not subscribed | STATE topic content, ACLs, host ID configuration |
| Node stuck stale after reconnect | New `NBIRTH` not published, or `bdSeq` mismatch | Birth publication on connect, Will `bdSeq` vs birth `bdSeq` |
| Values arrive but decode wrong | Data type or signedness mismatch | `datatype` vs value field, 32-bit signed cast |
| Commands have no effect | ACL denies `NCMD`/`DCMD`, or node not subscribed | Broker ACL logs, node subscription list |
| Payload will not parse | Wrong Protobuf schema version or non-Sparkplug payload on topic | Schema file used, topic content type |

Useful tools include an MQTT client with Sparkplug payload decoding, broker logs, Wireshark (with decrypted TLS or plaintext in lab environments), and the Eclipse Sparkplug TCK.

**Conclusion**

Sparkplug B turns MQTT from a generic transport into a plug-and-play industrial data protocol. Its fixed namespace gives every compliant node and host a common addressing scheme. Its Protobuf payload carries typed, self-describing metrics, datasets, and templates. Its birth/death/rebirth mechanism, backed by `seq` and `bdSeq` counters, lets a host maintain an accurate and fresh view of a plant over unreliable networks without running QoS 1/2 queues. Report by exception and metric aliases keep traffic small, and the TCK supports multi-vendor interoperability. A sound deployment still has to add TLS, per-node ACLs, command validation, and a deliberate mapping between Sparkplug metric names and the enterprise's wider data model.

**Related Topics**

- MQTT 3.1.1 and MQTT 5 session, Will, and retained message semantics
- Protocol Buffers: schema evolution, encoding, and code generation
- Eclipse Tahu reference implementations and the Sparkplug TCK
- Unified Namespace architecture and mapping Sparkplug metrics into ISA-95 hierarchies
- OPC UA information models and OPC UA PubSub over MQTT
- Edge gateways: protocol translation from Modbus and OPC UA into Sparkplug
- Store-and-forward and historical data replay design
- MQTT broker clustering and high availability for Sparkplug workloads
- Securing industrial MQTT: PKI lifecycle, mutual TLS, and topic ACL design
- Observability for Sparkplug: monitoring births, rebirth rates, and sequence gaps
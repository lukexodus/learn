## Sparkplug B Payload Specification and State Management


### Overview

Sparkplug B is an open specification, developed originally by Cirrus Link Solutions and now maintained under the Eclipse Foundation, that defines a standardized payload format, topic namespace, and session-state model on top of plain MQTT. Where base MQTT treats payloads as opaque bytes and leaves topic naming entirely to the application, Sparkplug B closes that gap for industrial IIoT by specifying exactly how metrics are structured, how device and edge-node online/offline state is communicated, and how a host application can reliably reconstruct the complete, current state of every connected device — including detecting stale or missing data — without polling.

### Payload Encoding: Protocol Buffers

Sparkplug B payloads are encoded using **Google Protocol Buffers (protobuf)**, a compact binary serialization format, rather than JSON or plain text. Within the standard `spBv1.0` namespace, payload encoding is governed by the topic itself rather than an explicit content-type header — a compliant Sparkplug B message on a `spBv1.0/...` topic is always Protobuf-encoded, and a receiver's default Sparkplug decoder expects this. Sending JSON on a standard `spBv1.0` topic is a common and well-documented integration error, since Sparkplug-aware consumers hard-wire a Protobuf decoder to that namespace and will fail to parse a JSON payload sent there.

**Key Points**

- The binary, schema-defined nature of Protobuf keeps payloads compact relative to a text format like JSON, which matters for bandwidth-constrained or high-metric-count edge deployments.
- Because the schema (a `.proto` definition) is fixed by the specification, any spec-conformant Sparkplug B library across vendors can decode any other conformant publisher's payload without custom mapping.

### The Metric: Sparkplug B's Core Data Unit

Every data point in Sparkplug B is represented as a **Metric**, a structured object within the payload carrying (at minimum):

- **name** — the metric's identifying string (e.g., `Motor/Speed`, `Tank1/Level`)
- **alias** — an optional integer substituted for the name in messages after the initial birth certificate, reducing payload size for high-frequency data
- **timestamp** — when the value was captured
- **datatype** — the metric's type (e.g., Int32, Float, Boolean, String, DataSet, Template)
- **value** — the actual data
- Optional **metadata** and **properties** — additional descriptive information about the metric

A single Sparkplug B message (a payload) carries a list of metrics along with a top-level payload timestamp and a **sequence number (`seq`)**.

### The Nine Message Types

Sparkplug B defines nine message types, each identified by the `message_type` segment of the MQTT topic, which signals how the payload should be processed without requiring the receiver to first parse the payload body:

| Message Type | Published By | Purpose |
| --- | --- | --- |
| `NBIRTH` | Edge Node | Startup message announcing an edge node's presence; declares every metric the node will ever report, marking the beginning of a Sparkplug session |
| `NDEATH` | Broker (via MQTT Last Will) | Notification of an edge node's disconnection or failure; marks the end of a Sparkplug session |
| `DBIRTH` | Edge Node | Startup message announcing an attached device's presence and its metrics |
| `DDEATH` | Edge Node | Notification of a device's disconnection or unavailability |
| `NDATA` | Edge Node | Edge-node-level metric data that has changed since the last message |
| `DDATA` | Edge Node | Device-level metric data that has changed since the last message |
| `NCMD` | Host Application | Command writing metrics on an edge node; also used for rebirth requests |
| `DCMD` | Host Application | Command writing metrics on a specific device |
| `STATE` | Host Application | Birth/death certificate of a primary host application, as JSON |

`STATE` is notably the one message type sent as JSON rather than Protobuf, and follows its own topic pattern (`spBv1.0/STATE/<host_id>`) rather than the standard group/edge-node/device pattern.

### Topic Namespace Structure

All Sparkplug B messages (other than `STATE`) follow a fixed topic structure:



```
spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]
```

- **`spBv1.0`** — a fixed namespace identifier, mandatory and non-configurable, that all compliant edge nodes, devices, and host applications must use.
- **`group_id`** — a logical grouping of edge nodes (e.g., by site or production line); user-configurable.
- **`message_type`** — one of the nine values above; not user-configurable, which is precisely what lets a Sparkplug-aware broker or application classify an incoming message's purpose immediately from the topic alone.
- **`edge_node_id`** — identifies the specific edge node; the combination of `group_id` and `edge_node_id` must be unique across the entire infrastructure.
- **`device_id`** — present only on device-level messages (`DBIRTH`, `DDEATH`, `DDATA`, `DCMD`); absent on node-level messages (`NBIRTH`, `NDEATH`, `NDATA`, `NCMD`).

Group ID and Edge Node ID are user-configurable UTF-8 alphanumeric strings; forward slashes, plus signs, and hash symbols are reserved MQTT wildcard/separator characters and cannot be used within them.

```mermaid
graph TD
    NS[spBv1.0 - fixed namespace]
    NS --> GRP[group_id: e.g. AcmeCorp_Dallas]
    GRP --> MT[message_type: NBIRTH/NDATA/DBIRTH/DDATA/etc]
    MT --> EN[edge_node_id: e.g. PackagingLine2]
    EN --> DEV["device_id - optional, device-level messages only"]
```

**Example**



```
spBv1.0/AcmeCorp_Dallas/NBIRTH/PackagingLine2
spBv1.0/AcmeCorp_Dallas/DBIRTH/PackagingLine2/FillerPLC
spBv1.0/AcmeCorp_Dallas/DDATA/PackagingLine2/FillerPLC
spBv1.0/STATE/ScadaHostApp01
```

### Session State Management: Birth, Death, and Sequence Numbers

Sparkplug B's defining contribution over plain MQTT is a rigorous session-state model built from three cooperating mechanisms.

**1. Birth Certificates Establish the Complete Metric Set**

An `NBIRTH` (and any subsequent `DBIRTH` for each attached device) declares the *entire* set of metrics that node or device will ever report during that session, along with their current values. This means a host application connecting after startup — or reconnecting after an outage — can request a fresh birth (a **rebirth**, via `NCMD`) and immediately reconstruct full current state, rather than needing to have observed every prior `NDATA`/`DDATA` message to know what metrics exist.

**2. Death Certificates via MQTT's Last Will and Testament**

`NDEATH` is published using the underlying MQTT broker's Last Will and Testament mechanism: the edge node registers its `NDEATH` payload (containing a `bdSeq` value, described below) at connect time, and the broker automatically publishes it if the edge node disconnects ungracefully. This gives Sparkplug B automatic, broker-enforced offline detection without the edge node needing to explicitly signal its own failure — which is impossible by definition in an ungraceful disconnect (power loss, network failure).

```mermaid
sequenceDiagram
    participant EN as Edge Node
    participant Broker
    participant Host as Host Application

    EN->>Broker: CONNECT (Will Topic: NDEATH, Will Payload contains bdSeq=N)
    Broker-->>EN: CONNACK
    EN->>Broker: PUBLISH NBIRTH (bdSeq=N, seq=0, full metric set)
    Broker->>Host: Forward NBIRTH
    EN->>Broker: PUBLISH NDATA (seq=1, changed metrics)
    Broker->>Host: Forward NDATA
    Note over EN,Broker: Ungraceful disconnect - network failure
    Broker->>Broker: Detects disconnect (keep-alive timeout)
    Broker->>Host: Publish NDEATH (bdSeq=N) - the registered Will message
    Host->>Host: Marks all metrics for this edge node STALE
```

**3. Sequence Numbers (`seq` and `bdSeq`) Detect Missed Messages**

Each Sparkplug B payload carries a monotonically incrementing `seq` number (0–255, wrapping around), incremented on every message from a given edge node. A host application tracks the expected next `seq` value per edge node; if an incoming message's `seq` does not match what was expected, the host knows a message was missed and must request a rebirth (via `NCMD`) to resynchronize, rather than silently operating on incomplete data.

`bdSeq` ("birth-death sequence number") is a separate counter, incremented on every new MQTT connection (every new "session"), and included in both the `NBIRTH` and the corresponding registered `NDEATH` Will payload. This lets a host application correlate a specific death certificate to the specific birth session it terminates — important because MQTT brokers may queue or deliver messages in ways where naive matching could otherwise misattribute a stale death certificate to a newer session.

```mermaid
graph LR
    subgraph "Session 1"
        NB1["NBIRTH: bdSeq=0, seq=0"]
        ND1["NDATA: seq=1"]
        ND2["NDATA: seq=2"]
        DEATH1["NDEATH: bdSeq=0 - Will, fires on disconnect"]
    end
    subgraph "Session 2 - after reconnect"
        NB2["NBIRTH: bdSeq=1, seq=0"]
        ND3["NDATA: seq=1"]
    end
    NB1 --> ND1 --> ND2 -.disconnect triggers.-> DEATH1
    DEATH1 -.reconnect.-> NB2
    NB2 --> ND3
```

**Key Points**

- `seq` detects *message loss within a session*; `bdSeq` detects and correlates *session boundaries* (disconnect/reconnect events).
- A host application receiving an out-of-order or skipped `seq` should treat all of that edge node's data as suspect until a rebirth restores a known-good state — this is what allows Sparkplug B to guarantee state consistency rather than merely best-effort delivery.
- Per common vendor guidance, `NBIRTH`, `DBIRTH`, `NDATA`, and `DDATA` messages are typically published at QoS 0 and not retained, since the birth/death and sequence-number model itself — not MQTT-level retention or delivery guarantees — is what Sparkplug B relies on for state consistency; `NDEATH` and `STATE` are commonly published at QoS 1 given their role as definitive state transitions. [Inference] Exact QoS conventions can vary slightly by implementation and should be verified against the specific Sparkplug B version and host application documentation in use.

### The STATE Message and Primary Host Applications

The `STATE` message type represents the online/offline status of a **primary host application** (e.g., a SCADA/historian system acting as the authoritative consumer of Sparkplug data), published as JSON on a dedicated topic pattern separate from the group/edge-node hierarchy: `spBv1.0/STATE/<host_id>`. Edge nodes subscribe to this topic to learn whether their primary host is currently online. This is architecturally significant because it closes the state-awareness loop in both directions:

- The host learns edge node state via `NBIRTH`/`NDEATH`.
- Edge nodes learn host state via `STATE`.

This bidirectional awareness allows an edge node to detect that its primary host has gone offline and adjust its own behavior accordingly (e.g., ceasing certain command processing) — a pattern not available in plain MQTT, where a publisher has no standardized way to learn a subscriber's connection status.

### Metric Data Types Beyond Simple Scalars

Beyond primitive types (Int32, Int64, Float, Double, Boolean, String, DateTime), Sparkplug B defines complex metric types:

- **DataSet** — a tabular structure (rows and typed columns) within a single metric, useful for representing structured records without decomposing into many individual metrics.
- **Template** — a reusable, named structure of metrics (analogous to a UDT/type definition), allowing an edge node to define a template once and instantiate multiple metrics conforming to it — useful for representing multiple identical devices (e.g., several instances of the same pump model) without redefining their metric structure each time.

### Conclusion

Sparkplug B layers a rigorous, standardized state-management model onto plain MQTT by defining a Protobuf-encoded payload structure (Metrics with names, aliases, types, and values), a fixed nine-message-type topic namespace that lets consumers classify messages without parsing payloads, and a birth/death/sequence-number mechanism (`NBIRTH`/`NDEATH`, `seq`, `bdSeq`) that gives host applications a reliable way to detect missed messages, correlate session boundaries, and reconstruct complete current state after any disconnection. This addresses the core limitation of raw MQTT for industrial use — that MQTT alone provides no standardized mechanism for state reconciliation — making Sparkplug B a common choice for IIoT architectures built on MQTT infrastructure.

**Related Topics**

- MQTT Publish-Subscribe Architecture and Broker Model
- MQTT Quality of Service Levels and Topic Design
- Sparkplug B Templates and DataSets for Structured Metrics
- Rebirth Requests and Host Application Reconciliation Logic
- Comparison of Sparkplug B with Raw MQTT and OPC UA PubSub
- Sparkplug B Version 3.0 (Eclipse Foundation) Changes and Governance
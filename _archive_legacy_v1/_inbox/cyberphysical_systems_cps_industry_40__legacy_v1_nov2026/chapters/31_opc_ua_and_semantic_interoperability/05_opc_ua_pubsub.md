## OPC UA PubSub


### Overview

OPC UA PubSub is the publish/subscribe communication model defined in IEC 62541 Part 14. A **Publisher** emits **NetworkMessages** that carry **DataSetMessages**. Zero or more **Subscribers** receive and filter them. There is no session, no request/response cycle and no per-subscriber connection state between the two roles. This makes one-to-many, cyclic and low-latency distribution possible. It also makes the communication independent of the Client/Server service set (`CreateSession`, `Read`, `CreateSubscription`, `Publish`).

In Cyber-Physical Systems (CPS) and Industry 4.0 deployments, PubSub is typically used for:

- Controller-to-controller exchange (cyclic, deterministic, sometimes over Time-Sensitive Networking, TSN).
- Edge-to-cloud telemetry through message brokers (MQTT, AMQP).
- Fan-out of the same process data to many consumers (MES, historians, analytics, digital twins).

**Key Points**

- PubSub carries **DataSets** (a defined, versioned group of fields) rather than individual node reads or writes.
- Two deployment models exist: **brokerless** (UDP multicast/unicast, raw Ethernet) and **broker-based** (MQTT, AMQP).
- Two message encodings exist: **UADP** (compact OPC UA binary) and **JSON**.
- Publishers and Subscribers are decoupled in time, space and, with brokers, in connectivity.
- Delivery semantics depend on the transport. UDP and Ethernet are unreliable, while MQTT and AMQP offer configurable delivery guarantees.
- Security is applied per NetworkMessage using shared symmetric keys distributed by a Security Key Service (SKS), or delegated to the transport (TLS, broker ACLs).
- Details such as exact topic layouts, header options and security features vary by specification revision (1.04 vs 1.05) and by stack. Validate against the exact versions used.

### Client/Server vs PubSub

| Aspect | Client/Server | PubSub |
| --- | --- | --- |
| Relationship | 1:1 session between client and server | 1:N or N:M, no session |
| Data selection | Client browses and creates MonitoredItems | Publisher is configured with a PublishedDataSet; Subscriber is configured with a matching DataSetReader |
| Connection state | Stateful (SecureChannel + Session) | Stateless; only sequence numbers and timeouts |
| Reliability | Acknowledged (Publish/Republish) | Transport-dependent; no OPC UA-level acknowledgment |
| Typical latency | Milliseconds to tens of milliseconds | Sub-millisecond to milliseconds on Ethernet/TSN; broker-dependent otherwise |
| Scaling with consumers | Server load grows with each client | Publisher load is independent of subscriber count |
| Firewall behavior | Inbound connections to the server | Outbound to broker, or multicast within a segment |
| Methods, browse, history | Yes | No (data distribution only) |
| Typical use | Configuration, diagnostics, ad-hoc access | Cyclic data, telemetry, event distribution |

The two models complement each other. Client/Server is commonly used to **configure** PubSub (the PubSub configuration lives in the Address Space) and to browse the information model, while PubSub moves the data.

### Standards and Profiles

| Specification | Relevance to PubSub |
| --- | --- |
| Part 14 | PubSub model, message mappings (UADP, JSON), transport mappings (UDP, Ethernet, MQTT, AMQP), configuration model, security, discovery |
| Part 7 | PubSub facets and transport profile URIs such as `pubsub-udp-uadp`, `pubsub-eth-uadp`, `pubsub-mqtt-uadp`, `pubsub-mqtt-json` |
| Part 3 / Part 5 | Address Space modeling and the information model types (`PublishSubscribeType`, `PubSubConnectionType`, `WriterGroupType`, ...) |
| Part 6 | Base binary and JSON data encoding rules reused by the message mappings |
| Part 2 / Part 7 | SecurityPolicy URIs, including `PubSub-Aes128-CTR` and `PubSub-Aes256-CTR` |
| Part 12 | Certificate management used to protect SKS access |
| OPC UA FX (Part 80 series) | Field-level controller-to-controller communication built on PubSub (UADP) with TSN |

### Architecture and Information Model

The PubSub model is the same on both sides, mirrored from data source to data sink.

```mermaid
flowchart LR
    subgraph Publisher
        PDS["PublishedDataSet<br/>fields + DataSetMetaData"] --> DSW["DataSetWriter"]
        DSW --> WG["WriterGroup<br/>interval, encoding, security"]
        WG --> PC1["PubSubConnection<br/>PublisherId, address"]
    end
    PC1 -- "NetworkMessage" --> NET[("UDP / Ethernet / MQTT / AMQP")]
    NET -- "NetworkMessage" --> PC2["PubSubConnection"]
    subgraph Subscriber
        PC2 --> RG["ReaderGroup"]
        RG --> DSR["DataSetReader<br/>filters + expected MetaData"]
        DSR --> SDS["SubscribedDataSet<br/>TargetVariables"]
    end
```

#### Core Concepts

| Concept | Description |
| --- | --- |
| **PubSubConnection** | Binds an application to a transport address and identifies the Publisher via `PublisherId` (Byte, UInt16, UInt32, UInt64 or String) |
| **PublishedDataSet** | Named, ordered set of fields. It owns the `DataSetMetaData` (field names, data types, `ConfigurationVersion`) |
| **PublishedDataItems** | A PublishedDataSet whose fields are variables (`PublishedVariableDataType`: source NodeId, attribute, sampling hint, deadband, substitute value) |
| **PublishedEvents** | A PublishedDataSet whose fields are event fields selected by an event filter |
| **DataSetWriter** | Serializes a snapshot of one PublishedDataSet into a DataSetMessage. Identified by a `DataSetWriterId` (UInt16) |
| **WriterGroup** | Collects DataSetWriters, defines publishing interval, offsets, encoding (UADP/JSON), header content masks and security. Identified by `WriterGroupId` (UInt16) |
| **ReaderGroup** | Subscriber-side counterpart of a WriterGroup, carrying shared settings and security |
| **DataSetReader** | Filters incoming messages by `PublisherId`, `WriterGroupId`, `DataSetWriterId`, and checks the expected metadata |
| **SubscribedDataSet** | Sink for received fields, typically `TargetVariables` that write into local nodes, or a mirror of the source structure |
| **DataSetClass** | An optional GUID identifying a reusable DataSet definition, often defined by a companion specification |

#### Data Flow Granularity

- A **NetworkMessage** is the unit sent on the wire, with one transport-level frame or MQTT/AMQP payload.
- A NetworkMessage contains one or more **DataSetMessages**, usually from DataSetWriters in the same WriterGroup.
- A **DataSetMessage** is a snapshot (key frame), a set of changed fields (delta frame), an event, or a keep-alive.

### DataSet Definition and Metadata

**DataSetMetaData** describes how a Subscriber should interpret a DataSetMessage:

- `Name`, `Description`, `DataSetClassId`.
- `Fields[]` of `FieldMetaData`: `Name`, `DataType` (NodeId), `BuiltInType`, `ValueRank`, `ArrayDimensions`, `MaxStringLength`, `DataSetFieldId`, and `Properties`.
- `Namespaces`, `StructureDataTypes`, `EnumDataTypes`, `SimpleDataTypes` for custom types.
- `ConfigurationVersion` with `MajorVersion` and `MinorVersion`. A major change is incompatible (fields removed, reordered or retyped), while a minor change is backward compatible (for example, appended fields).

A Subscriber compares the `ConfigurationVersion` carried in each DataSetMessage with its expected metadata. A major-version mismatch means the Subscriber must not decode the fields with the old definition. It should flag an error and obtain fresh metadata.

**Field value encodings** (selected through the `DataSetFieldContentMask` of the DataSetWriter):

| Encoding | Content | Trade-off |
| --- | --- | --- |
| Variant | Type tag + value | Self-describing, larger, tolerant of metadata drift |
| DataValue | Variant + optional StatusCode and timestamps | Carries quality and time per field, largest |
| RawData | Value bytes only, no type tag | Smallest and fixed layout when all fields are fixed-size, but requires exact metadata match on both sides |

### UADP Message Mapping

**UADP** (UA Datagram Protocol message mapping) is the binary encoding intended for compact, fast processing. Almost every header field is optional and controlled by flag bits, so the same format serves both minimal real-time frames and richer messages.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="100%" role="img" aria-labelledby="t2 d2">
<title id="t2">UADP NetworkMessage Layout (svg_diagram)</title>
<desc id="d2">Header fields, security header, payload with DataSetMessages, and signature of a UADP NetworkMessage, with the DataSetMessage structure expanded below.</desc>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#1a1a1a">UADP NetworkMessage Layout (svg_diagram)</text>
<rect x="20" y="50" width="205" height="52" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="122" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Version + Flags</text>
<text x="122" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">1 byte</text>
<rect x="235" y="50" width="205" height="52" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="337" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">ExtendedFlags1 / 2</text>
<text x="337" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">optional, 0-2 bytes</text>
<rect x="450" y="50" width="205" height="52" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="552" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">PublisherId</text>
<text x="552" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Byte/UInt16/32/64/String</text>
<rect x="665" y="50" width="215" height="52" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="772" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">DataSetClassId</text>
<text x="772" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">optional, GUID 16 bytes</text>
<rect x="20" y="115" width="205" height="52" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="122" y="137" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">GroupHeader</text>
<text x="122" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">WriterGroupId, Version, SeqNo</text>
<rect x="235" y="115" width="205" height="52" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="337" y="137" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">PayloadHeader</text>
<text x="337" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Count + DataSetWriterIds[]</text>
<rect x="450" y="115" width="205" height="52" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="552" y="137" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Timestamp / PicoSeconds</text>
<text x="552" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">optional</text>
<rect x="665" y="115" width="215" height="52" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="772" y="137" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">PromotedFields</text>
<text x="772" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">optional, for broker filtering</text>
<rect x="20" y="180" width="250" height="56" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="145" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">SecurityHeader</text>
<text x="145" y="221" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">flags, TokenId, nonce</text>
<rect x="285" y="180" width="390" height="56" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="3" />
<text x="480" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Payload: DataSetMessage(s)</text>
<text x="480" y="221" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">encrypted when SignAndEncrypt</text>
<rect x="690" y="180" width="190" height="56" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="785" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Signature</text>
<text x="785" y="221" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">HMAC-SHA256, 32 bytes</text>
<text x="450" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Signature covers all preceding bytes (Sign / SignAndEncrypt). Encryption covers the payload only.</text>
<text x="20" y="288" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">DataSetMessage structure</text>
<rect x="20" y="300" width="118" height="56" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="79" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">DataSetFlags1</text>
<text x="79" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">valid, encoding</text>
<rect x="144" y="300" width="118" height="56" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="203" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">DataSetFlags2</text>
<text x="203" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">key/delta/event/keepalive</text>
<rect x="268" y="300" width="118" height="56" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="327" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">SequenceNo</text>
<text x="327" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">UInt16, optional</text>
<rect x="392" y="300" width="118" height="56" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="451" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Timestamp</text>
<text x="451" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">optional</text>
<rect x="516" y="300" width="118" height="56" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="575" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Status</text>
<text x="575" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">optional</text>
<rect x="640" y="300" width="118" height="56" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="699" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">ConfigVersion</text>
<text x="699" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">Major/Minor, optional</text>
<rect x="764" y="300" width="116" height="56" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="822" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Fields</text>
<text x="822" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">count + values</text>
<text x="450" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Optional fields are enabled by flag bits; real-time configurations usually minimize them.</text>
</svg>

#### NetworkMessage Header Elements

| Element | Purpose |
| --- | --- |
| `UADPVersion` + `UADPFlags` | Version and presence bits for PublisherId, GroupHeader, PayloadHeader, ExtendedFlags1 |
| `ExtendedFlags1` | PublisherId type, presence of DataSetClassId, Security, Timestamp, PicoSeconds, ExtendedFlags2 |
| `ExtendedFlags2` | Chunk message flag, PromotedFields flag, NetworkMessage type (data, discovery request, discovery response) |
| `PublisherId` | Identifies the Publisher application or device |
| `GroupHeader` | `WriterGroupId`, `GroupVersion`, `NetworkMessageNumber`, `SequenceNumber` (UInt16, with wrap-around) |
| `PayloadHeader` | Number of DataSetMessages and their `DataSetWriterId`s, allowing Subscribers to skip irrelevant messages without decoding |
| `Timestamp` / `PicoSeconds` | Publisher timestamp at message creation |
| `PromotedFields` | Selected field values exposed outside the payload, so brokers or filters can act on them without decrypting |
| Security header / footer / signature | Message-level protection (see the Security section) |

#### DataSetMessage Types

| Type | Content | Use |
| --- | --- | --- |
| Data Key Frame | All fields of the DataSet | Periodic full state; late joiners resynchronize from it |
| Data Delta Frame | Only changed fields (index + value pairs) | Bandwidth saving between key frames |
| Event | Event fields | Event-based DataSets (`PublishedEvents`) |
| KeepAlive | No field data, only sequence/liveness | Proves the Publisher is alive when no data changed |

The writer's `KeyFrameCount` controls how often a full key frame is sent. For example, `KeyFrameCount = 10` means one key frame followed by up to nine delta frames when delta frames are enabled.

#### Chunking

When a NetworkMessage exceeds the transport's usable size, UADP supports **chunk messages** with sequence and offset information so a DataSetMessage can be split across frames. Chunking increases receiver complexity and loss sensitivity (one lost chunk invalidates the whole message), so it is usually better to size DataSets to fit one frame.

### JSON Message Mapping

The JSON mapping is human-readable and convenient for IT/cloud integration, at the cost of size and encode/decode time.

**Example**

```json
{
  "MessageId": "6f1c2d9e-3b0a-4a54-9c2a-0f6c8d9a1b11",
  "MessageType": "ua-data",
  "PublisherId": "Plant1-Line1-Edge",
  "Messages": [
    {
      "DataSetWriterId": 1,
      "SequenceNumber": 1042,
      "MetaDataVersion": { "MajorVersion": 1, "MinorVersion": 0 },
      "Timestamp": "2026-10-05T08:15:30.250Z",
      "Payload": {
        "Temperature": 182.4,
        "DoorOpen": false
      }
    }
  ]
}
```

| JSON Element | Meaning |
| --- | --- |
| `MessageId` | Unique identifier (usually a GUID/UUID) of the NetworkMessage |
| `MessageType` | `ua-data` for data, `ua-metadata` for DataSetMetaData announcements; later revisions also define status and discovery-related types |
| `PublisherId` | Publisher identity (string form) |
| `Messages[]` | One entry per DataSetMessage, with `DataSetWriterId`, optional `SequenceNumber`, `MetaDataVersion`, `Timestamp`, `Status`, and `Payload` |
| `Payload` | Field name → value map |

**Reversible vs non-reversible encoding:** non-reversible JSON (compact, as in the example) loses some type information, for example the exact built-in type of a number. The reversible form wraps values with type information (conceptually `{"Type": 11, "Body": 182.4}`), allowing exact reconstruction. Choose the form according to whether consumers have the metadata and need exact type fidelity.

**Metadata message example (`ua-metadata`)**

```json
{
  "MessageId": "0b5a8c1e-7d2f-4e0c-8a3b-5e9d7c4f2a10",
  "MessageType": "ua-metadata",
  "PublisherId": "Plant1-Line1-Edge",
  "DataSetWriterId": 1,
  "MetaData": {
    "Name": "OvenData",
    "Fields": [
      { "Name": "Temperature", "BuiltInType": 11, "DataType": "i=11", "ValueRank": -1 },
      { "Name": "DoorOpen",    "BuiltInType": 1,  "DataType": "i=1",  "ValueRank": -1 }
    ],
    "ConfigurationVersion": { "MajorVersion": 1, "MinorVersion": 0 }
  }
}
```

### Transport Protocol Mappings

| Transport | Address scheme | Delivery | Broker | Typical use |
| --- | --- | --- | --- | --- |
| UDP (UADP) | `opc.udp://<host or multicast group>:<port>` (default port 4840) | Best effort; unicast, multicast, broadcast | None | LAN telemetry, controller-to-controller |
| Ethernet (UADP) | `opc.eth://<MAC>[:<VID>[.<PCP>]]`, EtherType `0xB62C` | Best effort, layer 2, VLAN/priority aware | None | TSN, hard real-time cells |
| MQTT (UADP or JSON) | `mqtt://` / `mqtts://` | MQTT QoS 0, 1, 2 | Yes | Edge-to-cloud, IT integration |
| AMQP (UADP or JSON) | `amqp://` / `amqps://` (AMQP 1.0) | Settlement modes, queues/topics | Yes | Enterprise messaging, queued delivery |

Details such as the Ethernet address syntax and VLAN/priority parameters are defined in Part 14 and may vary by revision.

#### UDP and Ethernet (Brokerless)

- **Multicast** lets many Subscribers receive a single transmission. It requires network support (IGMP/MLD snooping, multicast routing across subnets).
- Maximum useful payload for UDP over IPv4 on a standard 1500-byte Ethernet MTU:

$$S_{\max} = 1500 - 20 - 8 = 1472 \text{ bytes}$$

- Layer 2 Ethernet transport avoids IP/UDP overhead and is the usual choice for TSN, where traffic classes, scheduling and VLAN priority code points (PCP) provide bounded latency.
- Neither transport provides retransmission. Subscribers detect loss by sequence-number gaps and timeouts.

#### MQTT and AMQP (Broker-Based)

- The Publisher connects **outbound** to the broker, and Subscribers connect outbound to the same broker. This fits firewall policies that forbid inbound connections into the OT zone.
- Writers and readers carry broker-specific transport settings such as `QueueName`, `MetaDataQueueName`, `ResourceUri`, `AuthenticationProfileUri` and `RequestedDeliveryGuarantee`. The delivery guarantee maps to MQTT QoS levels (best effort ≈ QoS 0, at least once ≈ QoS 1, exactly once ≈ QoS 2).
- A recommended MQTT topic pattern (revision-dependent) is:

```text
<prefix>/<encoding>/<messageType>/<PublisherId>[/<WriterGroup>[/<DataSetWriter>]]

opcua/json/data/Plant1-Line1-Edge/Telemetry/OvenWriter
opcua/json/metadata/Plant1-Line1-Edge/Telemetry/OvenWriter
opcua/json/status/Plant1-Line1-Edge
```

- Publishing **metadata** with the MQTT *retained* flag lets late-joining Subscribers obtain the DataSet definition immediately.
- A **status** message published through the MQTT *Last Will and Testament* signals unexpected Publisher loss.
- UADP over a broker transports the same binary NetworkMessage as an opaque payload, and JSON uses the JSON mapping. The content type (for example `application/opcua+uadp` or `application/json`) is typically conveyed in message properties where the protocol supports it.

```mermaid
sequenceDiagram
    autonumber
    participant P as Publisher
    participant B as MQTT Broker
    participant S1 as Subscriber A
    participant S2 as Subscriber B
    P->>B: CONNECT with Last Will status message
    P->>B: PUBLISH ua-metadata, retained, QoS 1
    S1->>B: SUBSCRIBE to data topics for this PublisherId
    B-->>S1: Retained ua-metadata delivered
    S2->>B: SUBSCRIBE to data topics for this PublisherId
    B-->>S2: Retained ua-metadata delivered
    loop every publishing interval
        P->>B: PUBLISH ua-data, sequence N
        B-->>S1: ua-data sequence N
        B-->>S2: ua-data sequence N
    end
    Note over P,B: Publisher connection lost
    B-->>S1: Last Will status message
    B-->>S2: Last Will status message
    Note over S1,S2: Subscribers mark data stale
```

### Timing and Determinism

#### Writer Group Timing Parameters

| Parameter | Meaning |
| --- | --- |
| `PublishingInterval` | Cycle time $T_p$ in milliseconds between NetworkMessages |
| `KeepAliveTime` | Maximum interval without data before a KeepAlive is sent |
| `PublishingOffset` / `SamplingOffset` | Offsets inside the cycle, used to align sampling and sending with a time-scheduled network (for example TSN gate schedules) |
| `KeyFrameCount` | Number of cycles between full key frames (delta frames in between) |
| `MaxNetworkMessageSize` | Upper bound that the writer respects when packing DataSetMessages |
| `MessageReceiveTimeout` (reader) | Time after which the Subscriber declares data lost or stale |

#### Bandwidth Estimation

For a UADP message with header overhead $H$ bytes, $N$ fields of $s_f$ bytes each, and publishing interval $T_p$ in seconds:

$$B = \frac{8\,(H + N \cdot s_f)}{T_p} \quad \text{[bit/s]}$$

**Example:** 100 `Float` fields in RawData encoding ($s_f = 4$), $H = 30$ bytes, $T_p = 1\,\text{ms}$:

$$B = \frac{8\,(30 + 400)}{0.001} = 3.44 \text{ Mbit/s}$$

The same fields in Variant encoding use 5 bytes per field (1 type byte + 4 value bytes):

$$B = \frac{8\,(30 + 500)}{0.001} = 4.24 \text{ Mbit/s}$$

The maximum number of raw float fields that fit in one UDP datagram under the 1472-byte limit is $\lfloor (1472 - 30) / 4 \rfloor = 360$.

#### Latency and Staleness

End-to-end latency is the sum of its stages:

$$L_{e2e} = L_{sample} + L_{encode} + L_{tx} + L_{net} + L_{broker} + L_{rx} + L_{decode} + L_{apply}$$

($L_{broker} = 0$ in brokerless operation.) The worst-case age of a value at the Subscriber, relative to its sampling instant, is approximately:

$$A_{\max} \approx T_p + L_{e2e}^{\max}$$

A Subscriber typically declares loss after missing $k$ consecutive cycles, so a reasonable receive timeout is:

$$T_{rx} = k \cdot T_p, \qquad k \ge 2$$

#### Real-Time Operation Levels

For cyclic control, stacks commonly offer optimized publish/subscribe paths that avoid dynamic memory allocation and re-encoding each cycle (for example, pre-built fixed-layout messages with direct value access, run in high-priority threads or on TSN-capable NICs). The names and levels of these modes are stack-specific, so consult your stack's documentation. Fixed-layout RawData messages with a constant field set are the usual precondition.

### Time-Sensitive Networking (TSN)

TSN (IEEE 802.1) provides deterministic Ethernet. PubSub over layer 2 Ethernet is the OPC UA transport most often combined with TSN.

| TSN Mechanism | Role for PubSub |
| --- | --- |
| IEEE 802.1AS (time synchronization) | Common time base so that `PublishingOffset` and cycle starts align across devices |
| IEEE 802.1Qbv (time-aware shaper) | Reserves time windows for scheduled PubSub traffic |
| IEEE 802.1Qav / Qcr (credit-based / asynchronous shaping) | Bandwidth shaping for non-scheduled streams |
| IEEE 802.1CB (frame replication and elimination) | Seamless redundancy for critical streams |
| VLAN PCP | Traffic class marking for PubSub frames |

TSN configuration (schedules, stream reservation) is generally performed by a separate network configuration entity and is outside the scope of the PubSub specification itself.

### Discovery

Subscribers must learn what a Publisher sends. Several mechanisms exist, depending on transport and deployment:

| Mechanism | Description |
| --- | --- |
| Out-of-band configuration | Metadata is provisioned at engineering time (common for RawData and fixed-layout real-time messages) |
| Client/Server access | The Subscriber reads the Publisher's PubSub configuration or `DataSetMetaData` from the Publisher's Address Space |
| Broker metadata messages | `ua-metadata` messages on a dedicated topic, often retained |
| UADP discovery messages | Discovery request/response NetworkMessage types exchanged on the same transport, carrying PublisherEndpoints, DataSetMetaData or DataSetWriter configuration |

### PubSub State Machine

Every PubSub component (connection, groups, writers, readers) has a `PubSubState` that follows a common model:

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> PreOperational: enable
    PreOperational --> Operational: prerequisites met
    Operational --> Error: timeout or failure
    Error --> PreOperational: recovered
    Operational --> Paused: parent disabled
    Paused --> PreOperational: parent enabled
    Operational --> Disabled: disable
    Error --> Disabled: disable
```

| State | Meaning |
| --- | --- |
| `Disabled` | Not active by configuration |
| `Paused` | Enabled, but a parent component is disabled |
| `PreOperational` | Enabled, waiting for prerequisites (for example, security keys or required metadata) |
| `Operational` | Actively sending or receiving |
| `Error` | A failure occurred (for example, receive timeout, key retrieval failure, transport error) |

### Configuration Approaches

| Approach | Description | Typical context |
| --- | --- | --- |
| Address Space configuration | The `PublishSubscribe` object offers methods (`AddConnection`, `AddPublishedDataItems`, `AddWriterGroup`, `AddDataSetWriter`, ...) that create the configuration at runtime | Dynamic, tool-driven configuration of OPC UA servers |
| Configuration file | A `PubSubConfiguration` data structure serialized as UA binary or XML and loaded at startup | Embedded devices, deployments without a full server |
| Application API | Direct use of a stack's PubSub API in code | Custom applications and gateways |
| Engineering/network tools | Vendor tools produce device configs, including TSN schedules | Industrial automation (for example, OPC UA FX-style systems) |

#### Matching Publisher and Subscriber

A DataSetReader accepts a DataSetMessage only if all of its configured filters match. A mismatch in any of these is a frequent cause of "no data" problems:

| Reader Parameter | Must match on the Publisher |
| --- | --- |
| Transport address (group, port, topic or queue) | Connection/Writer transport settings |
| `PublisherId` | PubSubConnection `PublisherId` |
| `WriterGroupId` | WriterGroup `WriterGroupId` |
| `DataSetWriterId` | DataSetWriter `DataSetWriterId` |
| Encoding and content masks | Header and field encoding flags (UADP flag bits, RawData vs Variant) |
| `DataSetMetaData` / `ConfigurationVersion` | Field order, types and major version |
| Security mode, policy, `SecurityGroupId`, current key | WriterGroup security settings and key epoch |

### PubSub Security

PubSub has no session or SecureChannel, so the security model works at message level. Applicable terms:

- **SecurityPolicy**: a URI naming the algorithm suite. PubSub UADP uses `PubSub-Aes128-CTR` or `PubSub-Aes256-CTR` (AES in counter mode for encryption, HMAC-SHA256 for signatures).
- **SecurityGroup**: a named set of Publishers and Subscribers that share the same symmetric keys, with a defined key lifetime.
- **Security Key Service (SKS)**: a service, typically exposed as a standard OPC UA server object, that generates keys per SecurityGroup and hands them out through the `GetSecurityKeys` method.

| Security Mode | Effect |
| --- | --- |
| `None` | No protection |
| `Sign` | NetworkMessage signed with HMAC; authenticity and integrity are protected |
| `SignAndEncrypt` | Signed, and the payload is additionally encrypted |

#### Key Distribution

```mermaid
sequenceDiagram
    autonumber
    participant P as Publisher
    participant SKS as Security Key Service
    participant S as Subscriber
    P->>SKS: Secure client session, GetSecurityKeys with SecurityGroupId and StartingTokenId
    SKS-->>P: SecurityPolicyUri, FirstTokenId, Keys, TimeToNextKey, KeyLifetime
    S->>SKS: Secure client session, GetSecurityKeys with SecurityGroupId
    SKS-->>S: Same SecurityGroup keys, current and future
    P->>S: NetworkMessage with SecurityTokenId and nonce, signed and encrypted
    Note over P,S: Keys rotate each KeyLifetime, future keys are prefetched
    P->>SKS: GetSecurityKeys for next epoch
    P->>S: NetworkMessage with new SecurityTokenId
```

- `GetSecurityKeys` takes `SecurityGroupId`, `StartingTokenId` and `RequestedKeyCount`, and returns `SecurityPolicyUri`, `FirstTokenId`, `Keys[]`, `TimeToNextKey` and `KeyLifetime`.
- Access to SKS keys is protected by the SKS's own OPC UA Client/Server security (application certificates, user identity) together with role permissions on the SecurityGroup. Compromise of the SKS exposes all keys of its groups, so it should be hardened accordingly.
- Each key blob is conceptually a concatenation of a signing key, an encrypting key and a key nonce. For the AES-128 policy this is typically $32 + 16 + 4 = 52$ bytes, and for AES-256 it is $32 + 32 + 4 = 68$ bytes. Verify these sizes against the policy definition for your revision.

#### Message Protection

- The security header carries flags (signed, encrypted), a `SecurityTokenId` (identifies the key epoch), and a **MessageNonce** (a random portion plus a per-message counter).
- The signature is calculated over the whole NetworkMessage up to the signature. When encryption is enabled, only the payload is encrypted. Headers stay readable so that Subscribers and filters can route messages.
- The AES-CTR counter block combines the key nonce, the message nonce and a block counter. In counter mode, **reusing the same key and nonce combination for two messages exposes the XOR of their plaintexts**, so Publishers must guarantee unique nonces per key epoch.

**Replay and ordering:** Subscribers use sequence numbers and the key epoch (`SecurityTokenId`) to detect replayed or stale messages. Because UDP is unreliable, loss of a few messages does not break decryption, since each message is independently decryptable.

**Broker environments:** a broker only sees opaque UADP payloads when message-level encryption is enabled, so even a compromised broker cannot read the data end to end. JSON-mapped PubSub over brokers commonly relies on TLS, broker authentication and topic ACLs. The availability of message-level protection for the JSON mapping depends on the specification revision [Unverified for later revisions].

#### Security Design Guidance

| Concern | Recommendation |
| --- | --- |
| Authentication of publishers on a broker | Per-publisher credentials or client certificates; topic ACLs restricting each PublisherId to its own topics |
| Transport encryption | TLS (`mqtts://`, `amqps://`) for broker connections |
| Key rotation | Choose `KeyLifetime` to balance exposure and SKS load; configure prefetch of future keys so rotation does not cause gaps |
| Multicast exposure | Use VLANs, IGMP snooping and ACLs, since multicast reaches every port that joins the group |
| SKS availability | Subscribers cannot become `Operational` without keys, so provide redundancy for the SKS or tolerate its outage with sufficient future keys |
| Time dependence | Key epochs and timestamps rely on reasonably synchronized clocks |

### Practical Examples

#### Publisher with open62541 (C, UDP + UADP)

**Example**

```c
#include <open62541/server.h>
#include <open62541/server_config_default.h>
#include <open62541/plugin/log_stdout.h>
#include <signal.h>

static volatile UA_Boolean running = true;
static void stop(int sig) { running = false; }

int main(void) {
    signal(SIGINT, stop);
    UA_Server *server = UA_Server_new();
    UA_ServerConfig_setDefault(UA_Server_getConfig(server));

    /* 1. PubSubConnection: UDP multicast, numeric PublisherId */
    UA_PubSubConnectionConfig connCfg;
    memset(&connCfg, 0, sizeof(connCfg));
    connCfg.name = UA_STRING("UADP Connection 1");
    connCfg.transportProfileUri =
        UA_STRING("http://opcfoundation.org/UA-Profile/Transport/pubsub-udp-uadp");
    connCfg.enabled = UA_TRUE;
    UA_NetworkAddressUrlDataType url = {UA_STRING_NULL,
                                        UA_STRING("opc.udp://224.0.0.22:4840/")};
    UA_Variant_setScalar(&connCfg.address, &url,
                         &UA_TYPES[UA_TYPES_NETWORKADDRESSURLDATATYPE]);
    connCfg.publisherIdType = UA_PUBSUB_PUBLISHERID_NUMERIC;
    connCfg.publisherId.numeric = 2234;
    UA_NodeId connectionId;
    UA_Server_addPubSubConnection(server, &connCfg, &connectionId);

    /* 2. PublishedDataSet with one field: the server's current time */
    UA_PublishedDataSetConfig pdsCfg;
    memset(&pdsCfg, 0, sizeof(pdsCfg));
    pdsCfg.publishedDataSetType = UA_PUBSUB_DATASET_PUBLISHEDITEMS;
    pdsCfg.name = UA_STRING("Demo PDS");
    UA_NodeId pdsId;
    UA_Server_addPublishedDataSet(server, &pdsCfg, &pdsId);

    UA_DataSetFieldConfig fieldCfg;
    memset(&fieldCfg, 0, sizeof(fieldCfg));
    fieldCfg.dataSetFieldType = UA_PUBSUB_DATASETFIELD_VARIABLE;
    fieldCfg.field.variable.fieldNameAlias = UA_STRING("ServerTime");
    fieldCfg.field.variable.promotedField = UA_FALSE;
    fieldCfg.field.variable.publishParameters.publishedVariable =
        UA_NODEID_NUMERIC(0, UA_NS0ID_SERVER_SERVERSTATUS_CURRENTTIME);
    fieldCfg.field.variable.publishParameters.attributeId = UA_ATTRIBUTEID_VALUE;
    UA_NodeId fieldId;
    UA_Server_addDataSetField(server, pdsId, &fieldCfg, &fieldId);

    /* 3. WriterGroup: 100 ms interval, UADP encoding */
    UA_WriterGroupConfig wgCfg;
    memset(&wgCfg, 0, sizeof(wgCfg));
    wgCfg.name = UA_STRING("Demo WriterGroup");
    wgCfg.publishingInterval = 100;
    wgCfg.enabled = UA_FALSE;
    wgCfg.writerGroupId = 100;
    wgCfg.encodingMimeType = UA_PUBSUB_ENCODING_UADP;
    UA_NodeId writerGroupId;
    UA_Server_addWriterGroup(server, connectionId, &wgCfg, &writerGroupId);

    /* 4. DataSetWriter binds the PublishedDataSet to the WriterGroup */
    UA_DataSetWriterConfig dswCfg;
    memset(&dswCfg, 0, sizeof(dswCfg));
    dswCfg.name = UA_STRING("Demo DataSetWriter");
    dswCfg.dataSetWriterId = 62541;
    dswCfg.keyFrameCount = 10;
    UA_NodeId writerId;
    UA_Server_addDataSetWriter(server, writerGroupId, pdsId, &dswCfg, &writerId);

    /* 5. Activate the group (API name differs between open62541 releases) */
    UA_Server_setWriterGroupOperational(server, writerGroupId);

    UA_Server_run(server, &running);
    UA_Server_delete(server);
    return 0;
}
```

The identifiers above (`PublisherId` 2234, `WriterGroupId` 100, `DataSetWriterId` 62541) are exactly the values a Subscriber's DataSetReader must be configured with. Function names and signatures change between open62541 releases (including how groups are enabled), and PubSub support must be enabled at build time (for example, with the `UA_ENABLE_PUBSUB` option). Always check the headers and examples of the version in use.

#### MQTT + JSON Publisher and Subscriber (Python, illustrative)

The following script builds PubSub-style JSON messages by hand, to show the message flow, topics, retained metadata, Last Will and sequence-gap detection. It is a teaching sketch, not a conforming Part 14 stack.

**Example**

```python
import json, os, ssl, time, uuid, datetime as dt
import paho.mqtt.client as mqtt   # paho-mqtt 2.x API

PUBLISHER_ID = "Plant1-Line1-Edge"
GROUP, WRITER_NAME, WRITER_ID = "Telemetry", "OvenWriter", 1
META_VERSION = {"MajorVersion": 1, "MinorVersion": 0}

def topic(kind):
    base = f"opcua/json/{kind}/{PUBLISHER_ID}"
    return f"{base}/{GROUP}/{WRITER_NAME}" if kind in ("data", "metadata") else base

def now_iso():
    return dt.datetime.now(dt.timezone.utc).isoformat(timespec="milliseconds").replace("+00:00", "Z")

def metadata_msg():
    return {
        "MessageId": str(uuid.uuid4()), "MessageType": "ua-metadata",
        "PublisherId": PUBLISHER_ID, "DataSetWriterId": WRITER_ID,
        "MetaData": {
            "Name": "OvenData",
            "Fields": [
                {"Name": "Temperature", "BuiltInType": 11, "DataType": "i=11", "ValueRank": -1},
                {"Name": "DoorOpen",    "BuiltInType": 1,  "DataType": "i=1",  "ValueRank": -1},
            ],
            "ConfigurationVersion": META_VERSION,
        },
    }

def data_msg(seq, temp, door):
    return {
        "MessageId": str(uuid.uuid4()), "MessageType": "ua-data",
        "PublisherId": PUBLISHER_ID,
        "Messages": [{
            "DataSetWriterId": WRITER_ID, "SequenceNumber": seq,
            "MetaDataVersion": META_VERSION, "Timestamp": now_iso(),
            "Payload": {"Temperature": temp, "DoorOpen": door},
        }],
    }

def make_client(role):
    c = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=f"{PUBLISHER_ID}-{role}")
    c.tls_set(ca_certs="pki/ca.pem", cert_reqs=ssl.CERT_REQUIRED, tls_version=ssl.PROTOCOL_TLS_CLIENT)
    c.username_pw_set(os.environ["MQTT_USER"], os.environ["MQTT_PASS"])  # never hard-code
    return c

def run_publisher():
    c = make_client("pub")
    # PubSubState values: 0 = Disabled, 2 = Operational (Part 14 enumeration)
    c.will_set(topic("status"), json.dumps({
        "MessageId": str(uuid.uuid4()), "MessageType": "ua-status",
        "PublisherId": PUBLISHER_ID, "Status": 0}), qos=1, retain=True)
    c.connect("broker.factory.local", 8883)
    c.loop_start()
    c.publish(topic("metadata"), json.dumps(metadata_msg()), qos=1, retain=True)
    seq = 0
    while True:
        c.publish(topic("data"), json.dumps(data_msg(seq, 182.4 + (seq % 5) * 0.1, False)), qos=1)
        seq = (seq + 1) % 65536   # UInt16-style wrap-around
        time.sleep(1.0)

state = {"last_seq": None, "major": None}

def on_message(client, userdata, msg):
    doc = json.loads(msg.payload)
    kind = doc.get("MessageType")
    if kind == "ua-metadata":
        state["major"] = doc["MetaData"]["ConfigurationVersion"]["MajorVersion"]
        print("metadata received, major version =", state["major"])
    elif kind == "ua-data":
        for m in doc["Messages"]:
            if m["DataSetWriterId"] != WRITER_ID:
                continue                                    # DataSetReader filter
            if state["major"] is not None and m["MetaDataVersion"]["MajorVersion"] != state["major"]:
                print("incompatible MetaData major version, discarding"); continue
            seq = m["SequenceNumber"]
            if state["last_seq"] is not None:
                gap = (seq - state["last_seq"] - 1) % 65536
                if gap:
                    print(f"loss detected: {gap} message(s) missing")
            state["last_seq"] = seq
            print(f"seq={seq} data={m['Payload']}")

def run_subscriber():
    c = make_client("sub")
    c.on_message = on_message
    c.connect("broker.factory.local", 8883)
    c.subscribe([(topic("metadata"), 1), (topic("data"), 1), (topic("status"), 1)])
    c.loop_forever()
```

**Output**

```text
metadata received, major version = 1
seq=0 data={'Temperature': 182.4, 'DoorOpen': False}
seq=1 data={'Temperature': 182.5, 'DoorOpen': False}
loss detected: 2 message(s) missing
seq=4 data={'Temperature': 182.8, 'DoorOpen': False}
```

The output lines are produced by the script's own `print` calls. The loss line appears only if messages are dropped, which is possible with lower QoS settings or network faults. Topic layout, status message fields and library calls may differ in your environment and Part 14 revision.

#### Inspecting Traffic

- **Wireshark** includes a UADP dissector for UDP and Ethernet PubSub traffic. The dissector name and the availability of JSON/MQTT decoding depend on the Wireshark version.
- For MQTT, `mosquitto_sub -h <broker> -t "opcua/#" -v` (with TLS options) shows topics and payloads, which is useful for verifying topic structure and retained metadata.
- Check multicast membership with `ip maddr` or `netstat -g` on the Subscriber when UDP multicast data does not arrive.

### Design Patterns and Use Cases

| Pattern | Description | Notes |
| --- | --- | --- |
| Edge-to-cloud telemetry | Edge gateway publishes JSON over MQTT with TLS to a cloud broker | Outbound-only connections suit OT firewall policy; use retained metadata and Last Will for state |
| Server-to-PubSub gateway | An OPC UA server exposes selected nodes via PublishedDataItems | Reuses the existing information model; Client/Server remains for browse and control |
| Controller-to-controller exchange | UADP over Ethernet/TSN with RawData and fixed layouts | Deterministic cycles; requires engineered metadata, time sync and schedules |
| Fan-out to many consumers | One multicast stream feeds MES, historian and analytics | Publisher load is constant regardless of subscriber count |
| Event distribution | PublishedEvents with Event DataSetMessages | Subscribers receive only the selected event fields |
| Hybrid | Client/Server for configuration and PubSub for data, with the PubSub configuration managed through the Address Space | Common in modern OPC UA devices |

**PubSub vs other IIoT messaging:** MQTT-based formats such as Sparkplug B define their own topic namespace and payload schema, independent of OPC UA. OPC UA PubSub over MQTT keeps the OPC UA information model and DataSet metadata but is a different payload convention, so the two do not interoperate without a mapping gateway.

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| No data at Subscriber | Filter mismatch (`PublisherId`, `WriterGroupId`, `DataSetWriterId`) or wrong address/topic | Compare IDs on both sides; capture traffic |
| Multicast works on one switch only | IGMP snooping missing, TTL too low, router not forwarding multicast | Network configuration, multicast TTL |
| Data arrives but values are garbled | Metadata mismatch (field order or types), RawData vs Variant mismatch | `ConfigurationVersion`, content masks |
| Subscriber state stuck in `PreOperational` | Security keys or metadata not obtained | SKS reachability, role permissions, clock sync |
| Decryption or signature failures | Wrong `SecurityGroupId`, stale key epoch, nonce issues | Key rotation timing, `SecurityTokenId` |
| Sporadic gaps | UDP loss, congestion, receiver buffer overflow, publisher jitter | Sequence-number gaps, NIC statistics, QoS |
| Jitter in cyclic publishing | Non-real-time scheduling, dynamic allocation in the publish path | Real-time thread priorities, fixed-layout configuration |
| Late joiners have no definition | Metadata not retained on the broker, no discovery mechanism | Retained flag, metadata topic subscription |
| Fragmented or dropped large messages | NetworkMessage exceeds the MTU | `MaxNetworkMessageSize`, split DataSets |
| Duplicated messages | MQTT/AMQP at-least-once redelivery | Deduplicate by `SequenceNumber` or `MessageId` |

Behavior varies by stack and network, so confirm findings with packet captures and stack diagnostics.

### Best Practices Checklist

1. Choose the model by requirement: brokerless UADP for low latency and determinism, broker-based for IT/cloud reach and firewall-friendliness.
2. Keep DataSets small, stable and versioned. Increase `MajorVersion` for incompatible changes and `MinorVersion` for compatible ones.
3. Use RawData only with engineered, fixed metadata. Use Variant or DataValue when consumers need self-description or quality/timestamp per field.
4. Use key frames plus delta frames to save bandwidth, with a `KeyFrameCount` that bounds late-joiner recovery time.
5. Size NetworkMessages to fit the MTU, and avoid chunking where possible.
6. Always implement sequence-number gap detection and receive timeouts, and decide in advance how consumers treat stale data.
7. Publish retained metadata and Last Will status messages on brokers.
8. Enable message security (`SignAndEncrypt`) for UADP where data leaves a trusted segment, and secure the broker connection with TLS and ACLs.
9. Restrict SKS access to the SecurityGroup members, rotate keys, prefetch future keys, and monitor SKS availability.
10. Synchronize clocks (NTP/PTP, or IEEE 802.1AS for TSN) where timestamps, offsets or key epochs matter.
11. Control multicast scope with VLANs and IGMP snooping, and place Publishers and Subscribers in the right network zones.
12. Test with conformance tools and packet captures across vendors, since optional header combinations differ between stacks.

**Conclusion**

OPC UA PubSub complements Client/Server by providing a decoupled, one-to-many data distribution model built on DataSets, WriterGroups and DataSetReaders. UADP and JSON encodings, combined with UDP, Ethernet/TSN, MQTT and AMQP transports, cover the range from deterministic controller-to-controller traffic to broker-mediated edge-to-cloud telemetry. A sound design depends on stable DataSet metadata, correct Publisher/Subscriber matching, explicit timing and loss handling, and message-level or transport-level security with managed key distribution.

**Related Topics**

- OPC UA FX (Field eXchange) and controller-to-controller communication
- TSN configuration: IEEE 802.1AS, 802.1Qbv scheduling and stream reservation
- Security Key Service deployment and SecurityGroup key rotation
- OPC UA information model companion specifications as DataSetClass sources
- MQTT broker architecture, clustering, topic ACL design and QoS tuning
- AMQP 1.0 integration patterns for enterprise messaging
- Sparkplug B compared with OPC UA PubSub over MQTT
- PubSub configuration through the Address Space (`PublishSubscribe` object model)
- Real-time PubSub implementation techniques (fixed layouts, zero-copy, DPDK/XDP)
- Conformance testing and interoperability testing of PubSub implementations
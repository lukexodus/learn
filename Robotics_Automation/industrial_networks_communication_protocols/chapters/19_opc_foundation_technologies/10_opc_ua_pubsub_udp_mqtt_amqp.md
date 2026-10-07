## OPC UA PubSub (UDP, MQTT, AMQP)


### Overview

OPC UA **PubSub** is defined in **Part 14** of IEC 62541. It is a *publisher/subscriber* communication model for one-to-many and many-to-many data distribution, and it complements the session-based client/server model. A **Publisher** sends **NetworkMessages** containing one or more **DataSetMessages** to a transport. Zero or more **Subscribers** receive and filter them. There is no session, no per-subscriber state in the publisher, and no request/response exchange.

| Transport Mapping | Broker | Typical Encoding | Message Security | Typical Use |
| --- | --- | --- | --- | --- |
| **UDP** (`opc.udp://`) unicast, multicast, broadcast | None (brokerless) | UADP (binary) | UADP signing/encryption | Controller-to-controller, plant-floor cyclic data, low latency |
| **Ethernet** (`opc.eth://`, EtherType `0xB62C`) | None | UADP | UADP signing/encryption | Deterministic Layer 2 with TSN (mentioned for context only) |
| **MQTT** (`mqtt://`, `mqtts://`) | MQTT broker | UADP or JSON | UADP security; TLS and broker auth for the link | Edge-to-cloud, IT/OT integration, many consumers |
| **AMQP 1.0** (`amqp://`, `amqps://`) | AMQP 1.0 broker | UADP or JSON | UADP security; TLS and SASL for the link | Enterprise messaging, reliable queued delivery |

**Refresher, Address Space:** An OPC UA server organizes data as a graph of *Nodes* (each with a `NodeId`, a `NodeClass` and attributes such as `Value`). PubSub publishes selected Variable values (or events) from that graph, or from any application data source, without requiring an OPC UA server.

**Refresher, Variant and DataValue:** A `Variant` is a typed container for a built-in type (Boolean, Int32, Double, String, and so on) or an array of them. A `DataValue` bundles a `Variant` with a `StatusCode` and source/server timestamps. PubSub fields are encoded as Variants, DataValues or raw values.

**Refresher, SecureChannel and Session:** In client/server, a *SecureChannel* (negotiated by `OpenSecureChannel`) protects messages with derived symmetric keys, and a *Session* holds user identity. PubSub has neither. Its message security instead uses symmetric **group keys** distributed by a Security Key Service, described below.

**Terminology note:** The client/server "Subscription" (a session-bound `Publish` request/response loop with MonitoredItems) is a different mechanism from **PubSub**, despite the similar names. PubSub subscribers never call `Publish`.

(svg_diagram) of the PubSub architecture:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 380" width="860" height="380" role="img" aria-labelledby="ps_title">
<title id="ps_title">OPC UA PubSub Architecture (svg_diagram)</title>
<text x="430" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">OPC UA PubSub Architecture (svg_diagram)</text>
<rect x="10" y="44" width="250" height="316" rx="8" fill="#e8f0fe" stroke="#3367d6" />
<text x="135" y="66" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Publisher</text>
<rect x="30" y="80" width="210" height="40" rx="5" fill="#ffffff" stroke="#555555" />
<text x="135" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">PublishedDataSet</text>
<rect x="30" y="135" width="210" height="40" rx="5" fill="#ffffff" stroke="#555555" />
<text x="135" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">DataSetWriter</text>
<rect x="30" y="190" width="210" height="40" rx="5" fill="#ffffff" stroke="#555555" />
<text x="135" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">WriterGroup (NetworkMessage)</text>
<rect x="30" y="245" width="210" height="40" rx="5" fill="#ffffff" stroke="#555555" />
<text x="135" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">PubSubConnection</text>
<line x1="135" y1="121" x2="135" y2="133" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
<line x1="135" y1="176" x2="135" y2="188" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
<line x1="135" y1="231" x2="135" y2="243" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
<text x="430" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Transport mappings</text>
<rect x="300" y="215" width="260" height="40" rx="5" fill="#fff8e1" stroke="#f9a825" />
<text x="430" y="240" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">UDP multicast or unicast (UADP), no broker</text>
<rect x="300" y="265" width="260" height="40" rx="5" fill="#fff8e1" stroke="#f9a825" />
<text x="430" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">MQTT broker (UADP or JSON)</text>
<rect x="300" y="315" width="260" height="40" rx="5" fill="#fff8e1" stroke="#f9a825" />
<text x="430" y="340" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">AMQP 1.0 broker (UADP or JSON)</text>
<line x1="242" y1="265" x2="298" y2="235" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
<line x1="242" y1="267" x2="298" y2="285" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
<line x1="242" y1="270" x2="298" y2="335" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
<rect x="600" y="44" width="250" height="316" rx="8" fill="#e6f4ea" stroke="#188038" />
<text x="725" y="66" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Subscriber</text>
<rect x="620" y="80" width="210" height="40" rx="5" fill="#ffffff" stroke="#555555" />
<text x="725" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">SubscribedDataSet (targets)</text>
<rect x="620" y="135" width="210" height="40" rx="5" fill="#ffffff" stroke="#555555" />
<text x="725" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">DataSetReader (filters)</text>
<rect x="620" y="190" width="210" height="40" rx="5" fill="#ffffff" stroke="#555555" />
<text x="725" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">ReaderGroup</text>
<rect x="620" y="245" width="210" height="40" rx="5" fill="#ffffff" stroke="#555555" />
<text x="725" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">PubSubConnection</text>
<line x1="725" y1="243" x2="725" y2="231" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
<line x1="725" y1="188" x2="725" y2="176" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
<line x1="725" y1="133" x2="725" y2="121" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
<line x1="562" y1="235" x2="618" y2="262" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
<line x1="562" y1="285" x2="618" y2="270" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
<line x1="562" y1="335" x2="618" y2="275" stroke="#333333" stroke-width="2" marker-end="url(#psArr)" />
</svg>

---

### PubSub Compared with Client/Server

| Aspect | Client/Server (Part 4, Part 6) | PubSub (Part 14) |
| --- | --- | --- |
| Relationship | Connection-oriented: one client to one server | Connectionless (UDP) or via broker; publisher unaware of subscribers |
| State | Session, SecureChannel, subscriptions held on the server | Stateless publisher; configuration-driven |
| Interaction | Request/response, server-side sampling, Publish long-poll | One-way message push |
| Scalability with consumers | Server load grows with clients | Load independent of subscriber count (multicast) or absorbed by the broker |
| Discovery of structure | Browse the Address Space | `DataSetMetaData` published alongside data |
| Security | Channel security plus user authentication | Group keys (UADP), TLS and broker authentication |
| Methods, browse, history | Yes | No (configuration and discovery only) |
| Real-time potential | Limited | Good on UDP/Ethernet, especially with TSN |

**Key Points**

- PubSub carries *data sets*, not services. It cannot browse, call methods or read history, so it complements client/server rather than replacing it.
- PubSub can be configured through an OPC UA server's information model, or entirely from a configuration file on a device that has no server.

---

### Core Model

| Entity | Description |
| --- | --- |
| **PublishedDataSet** | Named, ordered set of fields (variables or events) with `DataSetMetaData` and a `ConfigurationVersion` |
| **DataSetWriter** | Produces DataSetMessages from one PublishedDataSet; identified by a `DataSetWriterId` (UInt16) |
| **WriterGroup** | Groups DataSetWriters that share timing and message settings; assembles **NetworkMessages**; has `WriterGroupId` (UInt16), `PublishingInterval`, `KeepAliveTime`, `Priority`, `MaxNetworkMessageSize` |
| **PubSubConnection** | Binds a Publisher/Subscriber to a transport address (`PublisherId`, transport profile, `NetworkAddressUrl`) |
| **PublisherId** | Identifies a publisher: Byte, UInt16, UInt32, UInt64 or String |
| **ReaderGroup** | Groups DataSetReaders on a connection; carries group-level security settings |
| **DataSetReader** | Filters incoming messages by `PublisherId`, `WriterGroupId` and `DataSetWriterId`, decodes using `DataSetMetaData`, and feeds a SubscribedDataSet; has a `MessageReceiveTimeout` |
| **SubscribedDataSet** | Sink for received fields: `TargetVariables` (map fields to node attributes) or `SubscribedDataSetMirror` (create a mirror object in the Address Space) |
| **NetworkMessage** | Transport unit: header plus one or more DataSetMessages, optionally signed and encrypted |
| **DataSetMessage** | One snapshot (Key Frame), change set (Delta Frame), Event, or KeepAlive from one DataSetWriter |

```mermaid
flowchart LR
    subgraph Publisher
        PDS[PublishedDataSet] --> DSW[DataSetWriter]
        DSW --> WG[WriterGroup]
        WG --> PC1[PubSubConnection]
    end
    PC1 -->|NetworkMessage| T[(Transport: UDP, MQTT broker, AMQP broker)]
    T -->|NetworkMessage| PC2[PubSubConnection]
    subgraph Subscriber
        PC2 --> RG[ReaderGroup]
        RG --> DSR[DataSetReader]
        DSR --> SDS[SubscribedDataSet]
    end
```

**Message flow rule:** A DataSetReader accepts a DataSetMessage only when `PublisherId`, `WriterGroupId` and `DataSetWriterId` match its configured filters (a value of `0` or null on a filter field acts as a wildcard in typical implementations [Inference]) and the message's configuration version is compatible with its metadata.

---

### Information Model and Configuration

A PubSub-capable OPC UA server exposes a `PublishSubscribe` object (of `PublishSubscribeType`, under the `Server` object) whose components mirror the model above.

| Element | Content |
| --- | --- |
| `PublishedDataSets` | Folder of `PublishedDataSetType` instances (`DataSetMetaData`, `ConfigurationVersion`, `PublishedData`) |
| `<Connection>` objects | `PubSubConnectionType` with `PublisherId`, `TransportProfileUri`, `Address`, `WriterGroups`, `ReaderGroups`, `Status` |
| `SecurityGroups` | Security groups managed by the Security Key Service |
| `Status` | `PubSubStatusType` with `State` (`PubSubState`) and `Enable` / `Disable` methods |
| `DiagnosticsCounters` | Optional counters such as sent and received NetworkMessages and errors |

Dynamic configuration is performed with `Call` on methods of the `PublishSubscribe` object and its children: `AddConnection`, `RemoveConnection`, `AddPublishedDataItems`, `AddPublishedEvents`, `AddDataSetFolder`, `RemovePublishedDataSet`, `AddWriterGroup`, `AddReaderGroup`, `AddDataSetWriter`, `AddDataSetReader`, and related removal methods. Which ones a server offers is determined by its profile.

**Static configuration:** A complete `PubSubConfigurationDataType` can be loaded from a binary configuration file (`UABinaryFileDataType`) or through the `PubSubConfiguration` file object. This is the usual route for devices with no OPC UA server.

#### PubSubState Machine

Every connection, group, writer and reader has a `PubSubState`. A child can only be `Operational` when its parent is.

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> Operational: Enable, parent Operational
    Disabled --> Paused: Enable, parent not Operational
    Paused --> Operational: parent becomes Operational
    Operational --> Paused: parent Disabled or Paused
    Operational --> Disabled: Disable
    Paused --> Disabled: Disable
    Operational --> Error: fault, for example MessageReceiveTimeout or transport failure
    Error --> Operational: fault cleared, Enable
    Error --> Disabled: Disable
```

Newer specification editions also define a `PreOperational` state (waiting for prerequisites such as security keys or metadata) [Unverified edition boundary].

---

### DataSets and Metadata

#### PublishedDataSet Sources

| Type | Content | Details |
| --- | --- | --- |
| `PublishedDataItemsType` | List of `PublishedVariableDataType` | Each entry: `PublishedVariable` (NodeId), `AttributeId`, `SamplingIntervalHint`, `DeadbandType`, `DeadbandValue`, `IndexRange`, `SubstituteValue`, `MetaDataProperties` |
| `PublishedEventsType` | Events from an `EventNotifier` Object | `EventNotifier`, `SelectedFields[]`, `Filter` (a ContentFilter) |

#### Field Content Mask

`DataSetFieldContentMask` selects what accompanies each value:

| Bit | Value | Meaning |
| --- | --- | --- |
| StatusCode | 1 | Include the field's status |
| SourceTimestamp | 2 | Include source timestamp |
| ServerTimestamp | 4 | Include server timestamp |
| SourcePicoSeconds | 8 | Sub-100 ns part of the source timestamp |
| ServerPicoSeconds | 16 | Sub-100 ns part of the server timestamp |
| RawData | 32 | Encode the value without a Variant wrapper (requires metadata to decode) |

The resulting **field encoding** is `Variant` (mask 0), `DataValue` (any of bits 1 to 4 and 8, 16 set) or `RawData` (bit 32).

#### DataSetMetaData

`DataSetMetaData` describes how to interpret a DataSet:

| Element | Meaning |
| --- | --- |
| `Name`, `Description` | Identification |
| `Fields[]` (`FieldMetaData`) | Per field: `Name`, `BuiltInType`, `DataType` (NodeId), `ValueRank`, `ArrayDimensions`, `MaxStringLength`, `DataSetFieldId` (GUID), `Properties` |
| `DataSetClassId` | GUID of a standardized DataSet class (may be null) |
| `ConfigurationVersion` | `MajorVersion` and `MinorVersion` (both UInt32) |

Versioning rules: `MajorVersion` changes for incompatible changes (fields removed, reordered or retyped), and `MinorVersion` changes for compatible ones (for example fields appended). A subscriber should discard messages whose major version differs from its metadata, and re-acquire metadata. Metadata is obtained by configuration, from a discovery response (UDP) or from a retained metadata message (brokers).

---

### Message Layer: UADP (Binary) Encoding

UADP (UA Datagram Protocol) is the compact binary encoding. All integers are **little-endian**.

#### NetworkMessage Layout

| Order | Field | Presence |
| --- | --- | --- |
| 1 | `UADPFlags` (1 byte) | Always |
| 2 | `ExtendedFlags1` (1 byte) | If flags bit 7 |
| 3 | `ExtendedFlags2` (1 byte) | If ExtendedFlags1 bit 7 |
| 4 | `PublisherId` | If flags bit 4 |
| 5 | `DataSetClassId` (GUID, 16 bytes) | If ExtendedFlags1 bit 3 |
| 6 | Group header | If flags bit 5 |
| 7 | Payload header (`Count`, `DataSetWriterIds[]`) | If flags bit 6 |
| 8 | `Timestamp` (DateTime), `PicoSeconds` (UInt16), `PromotedFields` | If corresponding flags |
| 9 | Security header | If ExtendedFlags1 bit 4 |
| 10 | Payload: DataSetMessage sizes (when `Count` > 1), then DataSetMessages | Always |
| 11 | Signature (and optional footer) | If signed |

**UADPFlags bits:** bits 0 to 3 = UADP version (value 1), bit 4 = PublisherId enabled, bit 5 = GroupHeader enabled, bit 6 = PayloadHeader enabled, bit 7 = ExtendedFlags1 enabled.

**ExtendedFlags1 bits:** bits 0 to 2 = PublisherId type (0 Byte, 1 UInt16, 2 UInt32, 3 UInt64, 4 String), bit 3 = DataSetClassId enabled, bit 4 = Security enabled, bit 5 = Timestamp enabled, bit 6 = PicoSeconds enabled, bit 7 = ExtendedFlags2 enabled.

**ExtendedFlags2 bits:** bit 0 = Chunk message, bit 1 = PromotedFields enabled, bits 2 to 4 = NetworkMessage type (0 DataSetMessage, 1 Discovery request, 2 Discovery response).

**GroupFlags bits:** bit 0 = WriterGroupId present (UInt16), bit 1 = GroupVersion present (UInt32), bit 2 = NetworkMessageNumber present (UInt16), bit 3 = SequenceNumber present (UInt16).

#### DataSetMessage Layout

| Order | Field | Presence |
| --- | --- | --- |
| 1 | `DataSetFlags1` (1 byte) | Always |
| 2 | `DataSetFlags2` (1 byte) | If Flags1 bit 7 |
| 3 | `DataSetMessageSequenceNumber` (UInt16) | If Flags1 bit 3 |
| 4 | `Timestamp` (DateTime), `PicoSeconds` (UInt16) | If Flags2 bits 4, 5 |
| 5 | `Status` (UInt16) | If Flags1 bit 4 |
| 6 | `ConfigurationVersion` major / minor (UInt32 each) | If Flags1 bits 5, 6 |
| 7 | Payload | Depends on message type |

**DataSetFlags1 bits:** bit 0 = message valid, bits 1 to 2 = field encoding (0 Variant, 1 RawData, 2 DataValue), bit 3 = sequence number, bit 4 = status, bit 5 = major version, bit 6 = minor version, bit 7 = Flags2 present.

**DataSetFlags2 bits:** bits 0 to 3 = message type (0 Data Key Frame, 1 Data Delta Frame, 2 Event, 3 KeepAlive), bit 4 = timestamp, bit 5 = picoseconds.

#### Message Types

| Type | Payload | Purpose |
| --- | --- | --- |
| **Key Frame** | `FieldCount` (UInt16) and all fields in metadata order | Full snapshot; allows a late-joining subscriber to synchronize |
| **Delta Frame** | `FieldCount` and pairs of (`FieldIndex` UInt16, value) for changed fields only | Bandwidth saving between key frames |
| **Event** | Selected event fields | Event-based DataSets |
| **KeepAlive** | None (header only, carrying the next sequence number) | Signals liveness when nothing changed |

The writer's `KeyFrameCount` sets how many DataSetMessages pass between Key Frames. A subscriber that joins mid-stream waits for the next Key Frame before it can apply Delta Frames.

#### Chunking

Large NetworkMessages can be split across several transport messages (`Chunk` flag in ExtendedFlags2) when the DataSet exceeds `MaxNetworkMessageSize`. Chunking adds latency and reassembly cost, so sizing DataSets to fit one message is preferable.

**Example**

A minimal NetworkMessage: PublisherId = 100 (UInt16), WriterGroupId = 1, group sequence 7, one DataSetWriter (Id 1), Variant encoding, key frame with a `Double` 72.5 and a `Boolean` true (28 bytes):

```text
F1                      UADPFlags: version 1, PublisherId, GroupHeader, PayloadHeader, ExtendedFlags1
01                      ExtendedFlags1: PublisherId type = UInt16
64 00                   PublisherId = 100
09                      GroupFlags: WriterGroupId + SequenceNumber
01 00                   WriterGroupId = 1
07 00                   Group SequenceNumber = 7
01                      PayloadHeader Count = 1
01 00                   DataSetWriterId = 1
09                      DataSetFlags1: valid, Variant encoding, sequence number present
07 00                   DataSetMessage SequenceNumber = 7
02 00                   FieldCount = 2
0B 00 00 00 00 00 00 52 40   Variant Double (type id 11) = 72.5
01 01                   Variant Boolean (type id 1) = true
```

**Output** (what a decoder reports):

```text
PublisherId=100 WriterGroupId=1 SeqNo=7
DataSetWriterId=1 type=KeyFrame seq=7 fields=[72.5, True]
```

---

### Message Layer: JSON Encoding

The JSON mapping (used over MQTT and AMQP) produces human-readable messages that web and cloud tooling can consume directly.

#### Message Types

| `MessageType` | Content |
| --- | --- |
| `ua-data` | NetworkMessage with DataSetMessages |
| `ua-metadata` | `DataSetMetaData` for one DataSetWriter |
| `ua-status` | Publisher or connection status (`PubSubState`, cyclic flag, next report time) |
| `ua-connection` | Publisher endpoint information |

Within `ua-data`, each DataSetMessage may carry its own type (`ua-keyframe`, `ua-deltaframe`, `ua-event`, `ua-keepalive`). The exact message type names and optional members depend on the specification edition, so check the edition a counterpart implements [Unverified].

#### JSON Content Masks

`JsonNetworkMessageContentMask` and `JsonDataSetMessageContentMask` choose which header members are present (for example `NetworkMessageHeader`, `DataSetMessageHeader`, `SingleDataSetMessage`, `PublisherId`, `DataSetClassId`, `ReplyTo`; `DataSetWriterId`, `SequenceNumber`, `MetaDataVersion`, `Timestamp`, `Status`). Field values use the UA JSON encoding in a *Verbose* or *Compact* form, which affects how Variants, enumerations and NodeIds are rendered.

**Example** (illustrative `ua-data` message):

```json
{
  "MessageId": "7f3c1d52-8a0e-4c1b-9f4f-2d3a5b6c7d8e",
  "MessageType": "ua-data",
  "PublisherId": "PLC01",
  "Messages": [
    {
      "DataSetWriterId": 1,
      "SequenceNumber": 7,
      "MetaDataVersion": { "MajorVersion": 1, "MinorVersion": 0 },
      "Timestamp": "2026-10-01T05:12:33.120Z",
      "Status": 0,
      "Payload": {
        "Temperature": { "Value": 72.5, "SourceTimestamp": "2026-10-01T05:12:33.100Z" },
        "BurnerOn": { "Value": true }
      }
    }
  ]
}
```

**Example** (illustrative `ua-metadata` message):

```json
{
  "MessageId": "0a9d3a41-5d17-4f0a-8e5a-6c1b0f2a9b77",
  "MessageType": "ua-metadata",
  "PublisherId": "PLC01",
  "DataSetWriterId": 1,
  "MetaData": {
    "Name": "BoilerData",
    "Fields": [
      { "Name": "Temperature", "BuiltInType": 11, "DataType": "i=11", "ValueRank": -1 },
      { "Name": "BurnerOn", "BuiltInType": 1, "DataType": "i=1", "ValueRank": -1 }
    ],
    "ConfigurationVersion": { "MajorVersion": 1, "MinorVersion": 0 }
  }
}
```

**Encoding trade-off:** JSON is self-describing and easy to debug, but it is several times larger than UADP for the same data and offers no NetworkMessage-level signing or encryption in the editions covered here. Security then rests on TLS and broker access control.

---

### Transport Mapping: UDP

The UDP mapping (`pubsub-udp-uadp`) is brokerless and carries one UADP NetworkMessage per datagram.

| Property | Detail |
| --- | --- |
| URL form | `opc.udp://239.0.0.1:4840` (multicast group), `opc.udp://192.168.1.50:4840` (unicast), or a broadcast address |
| Port | 4840 is the conventional OPC UA port and is commonly used as the default |
| Addressing | Multicast (IGMP group membership), unicast, or broadcast |
| Reliability | None: datagrams may be lost, duplicated or reordered. Sequence numbers let subscribers detect it. |
| Ordering | Not guaranteed; use `SequenceNumber` (UInt16, wraps) to detect gaps |
| Message size | Must fit the path MTU to avoid IP fragmentation |
| Discovery | Request/response NetworkMessages for publisher endpoints, metadata and writer configuration [Unverified complete list] |

Maximum UDP payload on a 1500-byte Ethernet MTU with IPv4:

$$S_{udp}^{max}=1500-20-8=1472\text{ bytes}$$

**Worked example:** With Variant-encoded `Double` fields (9 bytes each) and the 17-byte header/DataSetMessage overhead of the example above (12-byte NetworkMessage header through the DataSetWriterId, plus 5 bytes of DataSetMessage header and field count), the number of fields per datagram is

$$N_{fields}=\left\lfloor\frac{1472-17}{9}\right\rfloor=161$$

RawData encoding (8 bytes per `Double`) fits slightly more. Adding a signature (32 bytes) and security header reduces it.

#### Multicast Considerations

- Subscribers join groups with IGMP (IPv4) or MLD (IPv6). Switches need IGMP snooping and an IGMP querier, or multicast floods every port.
- Multicast routing across subnets needs PIM or equivalent. TTL must be greater than 1 to cross routers.
- One publishing stream serves any number of subscribers, so network load does not scale with subscriber count.
- Use administratively scoped addresses (for example `239.0.0.0/8`) for private deployments.

#### Ethernet and TSN (for context)

The Ethernet mapping (`pubsub-eth-uadp`) skips IP/UDP and puts UADP directly in Layer 2 frames with EtherType `0xB62C`, optionally in a VLAN with a priority code point. Combined with TSN (IEEE 802.1 time-aware scheduling), it gives bounded latency for cyclic control traffic. Timing-related WriterGroup settings (`PublishingOffset`, `ReceiveOffset`, `HeaderLayoutUri` for fixed layouts) are aimed at that use case.

---

### Transport Mapping: MQTT

The MQTT mapping (`pubsub-mqtt-uadp`, `pubsub-mqtt-json`) sends NetworkMessages as MQTT PUBLISH payloads through a broker.

| Property | Detail |
| --- | --- |
| URL form | `mqtt://broker:1883` (plain), `mqtts://broker:8883` (TLS) [Unverified exact scheme spellings per edition] |
| MQTT version | 3.1.1 baseline; 5.0 support depends on the edition and implementation [Unverified] |
| Payload | Binary UADP NetworkMessage, or UTF-8 JSON |
| Addressing | MQTT **topics** (set per WriterGroup and DataSetWriter through `QueueName`) |
| Connection | One MQTT client session per `PubSubConnection` |

#### Broker Transport Settings

| Setting | Level | Purpose |
| --- | --- | --- |
| `ResourceUri` | Connection, group, writer | Identifies the broker resource |
| `AuthenticationProfileUri` | Connection, group, writer | Selects the authentication profile (for example username/password, certificate or token) |
| `QueueName` | WriterGroup, DataSetWriter, DataSetReader | MQTT topic for data messages |
| `MetaDataQueueName` | DataSetWriter, DataSetReader | Topic for metadata messages |
| `MetaDataUpdateTime` | DataSetWriter | How often metadata is re-published (0 means only on change) |
| `RequestedDeliveryGuarantee` (`BrokerTransportQualityOfService`) | Group, writer, reader | Delivery assurance level |

#### QoS Mapping

| `BrokerTransportQualityOfService` | MQTT QoS | Meaning |
| --- | --- | --- |
| `BestEffort` | 0 | At most once, no acknowledgement |
| `AtLeastOnce` | 1 | Acknowledged, duplicates possible |
| `ExactlyOnce` | 2 | Four-step handshake, highest overhead |
| `NotSpecified` | Application default | Publisher chooses |

For cyclic process values, QoS 0 is common because the next sample supersedes a lost one. For alarms and configuration-like data, QoS 1 is the usual compromise. [Inference] QoS 2 rarely pays off for telemetry.

#### Topic Layout

The topic string is configured, but Part 14 recommends a hierarchy so that tools can subscribe with wildcards. A typical layout is:

```text
opcua/<encoding>/<message-type>/<PublisherId>/<WriterGroup>/<DataSetWriter>

opcua/json/data/PLC01/WG1/BoilerData
opcua/json/metadata/PLC01/WG1/BoilerData
opcua/json/status/PLC01
opcua/uadp/data/PLC01/WG1/BoilerData
```

The exact prefix and segment order depend on the edition and on local configuration [Unverified]. Wildcard subscriptions such as `opcua/json/data/PLC01/#` (all data from one publisher) or `opcua/json/metadata/+/+/+` (all metadata) rely on a consistent hierarchy.

#### Metadata, Status and Retained Messages

- Metadata messages are published on a separate topic with the **retain** flag, so a subscriber that connects later still receives the latest `DataSetMetaData` immediately.
- Status messages are also retained. The publisher can register an MQTT **Last Will and Testament** with an offline status payload so that subscribers learn about an unexpected disconnect even though no `ua-status` message was sent (exact payload content is edition-specific [Unverified]).
- Key frames are not retained by default, because a retained stale value could be mistaken for a live one.

```mermaid
sequenceDiagram
    participant P as Publisher
    participant B as MQTT Broker
    participant S as Subscriber
    P->>B: CONNECT (TLS, credentials, Last Will = offline status, retain)
    P->>B: PUBLISH status (Operational), retain
    P->>B: PUBLISH metadata (DataSetMetaData v1.0), retain, QoS 1
    S->>B: CONNECT (TLS, credentials)
    S->>B: SUBSCRIBE metadata topic and data topic
    B-->>S: Retained status and metadata
    loop every PublishingInterval
        P->>B: PUBLISH data (Key or Delta frame), QoS 0 or 1
        B-->>S: Forward data message
    end
    Note over P,B: Publisher loses power
    B-->>S: Last Will: offline status
```

---

### Transport Mapping: AMQP

The AMQP mapping (`pubsub-amqp-uadp`, `pubsub-amqp-json`) uses **AMQP 1.0** (ISO/IEC 19464). AMQP 0-9-1, the protocol of classic RabbitMQ deployments, is a different and incompatible protocol and is not what Part 14 specifies.

| Property | Detail |
| --- | --- |
| URL form | `amqp://broker:5672` (plain), `amqps://broker:5671` (TLS) [Unverified exact scheme spellings per edition] |
| Addressing | AMQP node addresses (queue, topic or address name) set through the same `QueueName` transport settings |
| Message body | UADP NetworkMessage as a binary `data` section, or JSON text; the AMQP `content-type` property identifies the encoding (for example `application/opcua+uadp` or `application/json`) [Unverified exact values] |
| Flow control | Link-credit based, so a slow receiver can throttle the sender, which MQTT cannot do |
| Authentication | SASL (PLAIN, EXTERNAL with client certificates, and others) and TLS |

#### Delivery Semantics

AMQP 1.0 expresses reliability through *settlement*:

| `BrokerTransportQualityOfService` | AMQP behavior |
| --- | --- |
| `BestEffort`, `AtMostOnce` | Pre-settled transfers: sender does not wait for disposition; loss is possible |
| `AtLeastOnce` | Unsettled transfers acknowledged by a disposition; redelivery can produce duplicates |
| `ExactlyOnce` | Not offered by the mapping [Unverified] |

#### Broker Choices

Brokers that speak AMQP 1.0 include Apache ActiveMQ Artemis, Apache Qpid, Azure Service Bus and Azure Event Hubs, and recent RabbitMQ releases (which have added native AMQP 1.0 support). Support for specific features such as durable subscriptions and message size limits varies by broker.

**MQTT or AMQP:** MQTT is lighter, has very wide device and cloud support, and suits constrained devices. AMQP 1.0 brings richer delivery control, credit-based back-pressure and strong enterprise-broker integration, at the cost of a heavier client.

---

### Security

#### UADP Message Security

UADP NetworkMessages can be **signed** (`Sign`) or **signed and encrypted** (`SignAndEncrypt`) using symmetric group keys. The security header sits in the NetworkMessage before the payload:

| Field | Meaning |
| --- | --- |
| `SecurityFlags` (1 byte) | Bit 0 = signed, bit 1 = encrypted, bit 2 = footer enabled, bit 3 = force key reset |
| `SecurityTokenId` (UInt32) | Selects the key set (tokens roll over with key lifetime) |
| `NonceLength` (1 byte) and `MessageNonce` | Per-message nonce (typically 8 bytes: a random part plus a sequence-based part) |
| `SecurityFooterSize` (UInt16) | Only if the footer is enabled |

- The **signature** (HMAC-SHA256, 32 bytes) covers the entire NetworkMessage from its first byte to the end of the payload.
- **Encryption** (AES in counter mode) covers the payload only, so routing headers stay readable to infrastructure and filters.

Security policy URIs: `http://opcfoundation.org/UA/SecurityPolicy#PubSub-Aes128-CTR` and `...#PubSub-Aes256-CTR`.

| Policy | Signing key | Encrypting key | Key nonce |
| --- | --- | --- | --- |
| `PubSub-Aes128-CTR` | 32 bytes | 16 bytes | 4 bytes |
| `PubSub-Aes256-CTR` | 32 bytes | 32 bytes | 4 bytes |

The AES-CTR counter block combines the key nonce, the message nonce and a block counter:

$$\text{CounterBlock}=KeyNonce_{(4)}\;\|\;MessageNonce_{(8)}\;\|\;BlockCounter_{(4)}$$

Nonce uniqueness per key is critical in counter mode, since reusing a (key, nonce) pair breaks confidentiality. Implementations therefore include a per-message sequence component and rotate keys on a schedule.

#### Security Key Service (SKS) and SecurityGroups

All publishers and subscribers in a **SecurityGroup** must share the same keys. A **Security Key Service** (SKS, often an OPC UA server in the plant) generates and distributes them.

- A `SecurityGroup` defines `SecurityPolicyUri`, `KeyLifetime` (ms) and `MaxFutureKeyCount` and `MaxPastKeyCount`.
- Participants call the `GetSecurityKeys` method over a normal, **secured client/server session** (`SignAndEncrypt`) and need a role such as `SecurityKeyServerAccess`.
- Inputs: `SecurityGroupId`, `StartingTokenId`, `RequestedKeyCount`. Outputs: `SecurityPolicyUri`, `FirstTokenId`, `Keys[]`, `TimeToNextKey`, `KeyLifetime`. Each key ByteString is `SigningKey ‖ EncryptingKey ‖ KeyNonce`.

```mermaid
sequenceDiagram
    participant P as Publisher
    participant K as SKS (OPC UA server)
    participant S as Subscriber
    P->>K: Session (SignAndEncrypt), Call GetSecurityKeys(GroupId, StartingTokenId, Count)
    K-->>P: PolicyUri, FirstTokenId=12, Keys[current and future], TimeToNextKey, KeyLifetime
    S->>K: Session (SignAndEncrypt), Call GetSecurityKeys(GroupId, StartingTokenId, Count)
    K-->>S: Same key set
    P-->>S: NetworkMessage (SecurityTokenId=12, nonce, encrypted payload, HMAC)
    Note over P,S: After KeyLifetime both sides switch to token 13 without contacting the SKS
    P-->>S: NetworkMessage (SecurityTokenId=13)
    S->>K: Periodic GetSecurityKeys to fetch further future keys
```

Requesting several future keys lets participants keep running through a short SKS outage. A subscriber that receives an unknown `SecurityTokenId` should fetch keys again before discarding traffic.

#### Transport-Level Security

| Aspect | UDP | MQTT | AMQP |
| --- | --- | --- | --- |
| Confidentiality of the link | UADP encryption only (no TLS) | TLS to the broker, plus UADP encryption end to end if used | TLS to the broker, plus UADP encryption end to end if used |
| Authentication | Message signatures prove group membership | Username/password, client certificates, tokens; broker ACLs per topic | SASL (PLAIN, EXTERNAL, and others); broker ACLs per address |
| End-to-end protection through a broker | UADP `SignAndEncrypt` | UADP `SignAndEncrypt`; JSON relies on TLS hop-by-hop | UADP `SignAndEncrypt`; JSON relies on TLS hop-by-hop |

**Important:** With JSON over a broker, TLS protects each hop only, and the broker sees plaintext. If the broker is not fully trusted, use UADP with `SignAndEncrypt`. Also apply broker-side access control so a compromised device cannot publish into another publisher's topics.

---

### Timing, Reliability and Sizing

#### Publishing Timing

| Parameter | Level | Meaning |
| --- | --- | --- |
| `PublishingInterval` | WriterGroup | Period between NetworkMessages (ms) |
| `KeepAliveTime` | WriterGroup | Maximum silence before a KeepAlive is sent |
| `KeyFrameCount` | WriterGroup / DataSetWriter | Key Frames every N messages |
| `SamplingInterval` | PublishedVariable | Hint for how the source is sampled |
| `MessageReceiveTimeout` | DataSetReader | Time without a valid message before the reader signals a fault |
| `PublishingOffset`, `SamplingOffset`, `ReceiveOffset` | WriterGroup / ReaderGroup | Schedule offsets for time-synchronized (TSN) operation |

A sound receive timeout is a multiple of the publishing interval, with a margin for jitter:

$$T_{rx}\ge k\cdot T_p+T_{jitter},\qquad k\ge 2$$

For keep-alive based liveness, use $T_{rx}>T_{keepalive}+T_{jitter}$. When a timeout fires, the reader moves to `Error` and the subscriber should mark target values with a Bad status rather than leaving stale values looking valid.

#### Detecting Loss and Duplicates

`SequenceNumber` is a UInt16 that wraps. With wrap-around arithmetic, the gap between consecutive messages is

$$\Delta=(seq_{new}-seq_{last})\bmod 65536$$

A value of 1 is normal, greater than 1 indicates loss, and 0 or a large value near 65536 indicates a duplicate or reordering. Over UDP, loss is handled by the next Key Frame. On brokers, QoS 1 can produce duplicates that sequence numbers reveal.

#### Bandwidth Estimate

For each writer group, the load is approximately

$$B\approx\frac{(S_{NM}+O_{net})\cdot 8}{T_p}\ \text{bit/s}$$

where $S_{NM}$ is the NetworkMessage size in bytes and $O_{net}$ is per-frame network overhead (Ethernet 14 + FCS 4 + IPv4 20 + UDP 8 = 46 bytes for UDP).

**Worked example:** 50 `Double` fields, Variant encoding, single DataSetWriter, UADP:

$$S_{NM}=12+5+50\times 9=467\text{ bytes}$$



$$B\approx\frac{(467+46)\times 8}{0.010}=410{,}400\ \text{bit/s}\approx 0.41\ \text{Mbit/s at }T_p=10\text{ ms}$$

With multicast this cost is independent of the number of subscribers. Delta frames, deadbands and larger publishing intervals reduce it. [Inference] The same data in verbose JSON can be five to ten times larger.

#### Latency Expectations

| Transport | Latency Character |
| --- | --- |
| Ethernet with TSN | Bounded, microsecond to sub-millisecond scale when scheduled |
| UDP multicast | Low, governed by publishing interval and network jitter |
| MQTT / AMQP | Adds broker processing and queuing; typically milliseconds to tens of milliseconds on a LAN, but not deterministic [Inference] |

---

### Implementation Examples

#### UADP Encode and Decode over UDP Multicast (Python, standard library)

This script builds the byte sequence shown earlier, sends it to a multicast group, and decodes it on the receiving side. It handles only a subset (no security, Variant field encoding, key frames, scalar numeric types).

```python
import socket
import struct

GROUP, PORT = "239.0.0.1", 4840
VARIANT_FMT = {1: "<?", 6: "<i", 7: "<I", 10: "<f", 11: "<d"}


# ---------- encoder ----------
def variant(value):
    if isinstance(value, bool):
        return b"\x01" + struct.pack("<?", value)
    if isinstance(value, float):
        return b"\x0B" + struct.pack("<d", value)
    raise TypeError("only bool and float handled here")


def encode_network_message(publisher_id, wg_id, wg_seq, writer_id, ds_seq, values):
    dsm = struct.pack("<BH", 0x09, ds_seq)                 # DataSetFlags1: valid + sequence number
    dsm += struct.pack("<H", len(values)) + b"".join(variant(v) for v in values)
    nm = struct.pack("<BB", 0xF1, 0x01)                    # flags + ExtendedFlags1 (PublisherId UInt16)
    nm += struct.pack("<H", publisher_id)
    nm += struct.pack("<BHH", 0x09, wg_id, wg_seq)         # GroupFlags, WriterGroupId, SequenceNumber
    nm += struct.pack("<BH", 1, writer_id)                 # PayloadHeader: Count, DataSetWriterId
    return nm + dsm


# ---------- decoder ----------
class Reader:
    def __init__(self, buf):
        self.buf, self.pos = buf, 0

    def take(self, fmt):
        value = struct.unpack_from(fmt, self.buf, self.pos)[0]
        self.pos += struct.calcsize(fmt)
        return value


def decode_variant(r):
    enc = r.take("<B")
    if enc & 0xC0:
        raise NotImplementedError("arrays not handled")
    return r.take(VARIANT_FMT[enc & 0x3F])


def decode_dataset_message(r):
    f1 = r.take("<B")
    f2 = r.take("<B") if f1 & 0x80 else 0
    if (f1 >> 1) & 0x03 != 0:
        raise NotImplementedError("only Variant field encoding")
    kinds = ["KeyFrame", "DeltaFrame", "Event", "KeepAlive"]
    msg = {"type": kinds[f2 & 0x0F]}
    if f1 & 0x08:
        msg["seq"] = r.take("<H")
    if f2 & 0x10:
        msg["timestamp"] = r.take("<q")
    if f2 & 0x20:
        msg["picoseconds"] = r.take("<H")
    if f1 & 0x10:
        msg["status"] = r.take("<H")
    if f1 & 0x20:
        r.take("<I")                                       # ConfigurationVersion major
    if f1 & 0x40:
        r.take("<I")                                       # ConfigurationVersion minor
    if msg["type"] == "KeyFrame":
        count = r.take("<H")
        msg["fields"] = [decode_variant(r) for _ in range(count)]
    return msg


def decode_network_message(buf):
    r = Reader(buf)
    flags = r.take("<B")
    if flags & 0x0F != 1:
        raise ValueError("unsupported UADP version")
    ext1 = r.take("<B") if flags & 0x80 else 0
    if ext1 & 0x80 or ext1 & 0x10:
        raise NotImplementedError("ExtendedFlags2 and security not handled")
    nm = {}
    if flags & 0x10:
        nm["publisher_id"] = r.take({0: "<B", 1: "<H", 2: "<I", 3: "<Q"}[ext1 & 0x07])
    if ext1 & 0x08:
        r.pos += 16                                        # DataSetClassId (GUID)
    if flags & 0x20:
        g = r.take("<B")
        if g & 0x01:
            nm["writer_group_id"] = r.take("<H")
        if g & 0x02:
            nm["group_version"] = r.take("<I")
        if g & 0x04:
            nm["network_message_number"] = r.take("<H")
        if g & 0x08:
            nm["sequence_number"] = r.take("<H")
    writer_ids = []
    if flags & 0x40:
        writer_ids = [r.take("<H") for _ in range(r.take("<B"))]
    if ext1 & 0x20:
        nm["timestamp"] = r.take("<q")
    if ext1 & 0x40:
        nm["picoseconds"] = r.take("<H")
    sizes = [r.take("<H") for _ in writer_ids] if len(writer_ids) > 1 else None
    messages = []
    for i, wid in enumerate(writer_ids):
        end = r.pos + sizes[i] if sizes else None
        msg = decode_dataset_message(r)
        msg["writer_id"] = wid
        messages.append(msg)
        if end is not None:
            r.pos = end
    nm["messages"] = messages
    return nm


# ---------- demo ----------
if __name__ == "__main__":
    rx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM, socket.IPPROTO_UDP)
    rx.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    rx.bind(("", PORT))
    mreq = struct.pack("4sl", socket.inet_aton(GROUP), socket.INADDR_ANY)
    rx.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, mreq)
    rx.settimeout(5)

    tx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    tx.setsockopt(socket.IPPROTO_IP, socket.IP_MULTICAST_TTL, struct.pack("b", 1))
    packet = encode_network_message(100, 1, 7, 1, 7, [72.5, True])
    print(len(packet), packet.hex(" "))
    tx.sendto(packet, (GROUP, PORT))

    data, addr = rx.recvfrom(65535)
    print(decode_network_message(data))
```

**Output** (illustrative; multicast loopback must be enabled on the host):

```text
28 f1 01 64 00 09 01 00 07 00 01 01 00 09 07 00 02 00 0b 00 00 00 00 00 00 52 40 01 01
{'publisher_id': 100, 'writer_group_id': 1, 'sequence_number': 7, 'messages': [{'type': 'KeyFrame', 'seq': 7, 'fields': [72.5, True], 'writer_id': 1}]}
```

#### JSON Publisher over MQTT with TLS (Python, paho-mqtt 2.x)

API names follow paho-mqtt 2.x (`CallbackAPIVersion`) and differ in 1.x. The topic layout is a local convention, and the status payload is illustrative.

```python
import json
import time
import uuid
from datetime import datetime, timezone

import paho.mqtt.client as mqtt

BROKER, PORT = "broker.example.com", 8883
PUBLISHER_ID = "PLC01"
DATA_TOPIC = f"opcua/json/data/{PUBLISHER_ID}/WG1/BoilerData"
META_TOPIC = f"opcua/json/metadata/{PUBLISHER_ID}/WG1/BoilerData"
STATUS_TOPIC = f"opcua/json/status/{PUBLISHER_ID}"


def now():
    return datetime.now(timezone.utc).isoformat(timespec="milliseconds").replace("+00:00", "Z")


def status_message(state):          # PubSubState: 0 Disabled, 2 Operational
    return {"MessageId": str(uuid.uuid4()), "MessageType": "ua-status",
            "PublisherId": PUBLISHER_ID, "Status": state}


METADATA = {
    "MessageId": str(uuid.uuid4()), "MessageType": "ua-metadata",
    "PublisherId": PUBLISHER_ID, "DataSetWriterId": 1,
    "MetaData": {
        "Name": "BoilerData",
        "Fields": [
            {"Name": "Temperature", "BuiltInType": 11, "DataType": "i=11", "ValueRank": -1},
            {"Name": "BurnerOn", "BuiltInType": 1, "DataType": "i=1", "ValueRank": -1},
        ],
        "ConfigurationVersion": {"MajorVersion": 1, "MinorVersion": 0},
    },
}


def data_message(seq, temperature, burner):
    return {
        "MessageId": str(uuid.uuid4()), "MessageType": "ua-data",
        "PublisherId": PUBLISHER_ID,
        "Messages": [{
            "DataSetWriterId": 1, "SequenceNumber": seq,
            "MetaDataVersion": {"MajorVersion": 1, "MinorVersion": 0},
            "Timestamp": now(), "Status": 0,
            "Payload": {"Temperature": {"Value": temperature}, "BurnerOn": {"Value": burner}},
        }],
    }


client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="plc01-publisher")
client.tls_set(ca_certs="ca.pem")
client.username_pw_set("plc01", "secret")
client.will_set(STATUS_TOPIC, json.dumps(status_message(0)), qos=1, retain=True)  # offline indicator
client.connect(BROKER, PORT, keepalive=30)
client.loop_start()

client.publish(STATUS_TOPIC, json.dumps(status_message(2)), qos=1, retain=True)
client.publish(META_TOPIC, json.dumps(METADATA), qos=1, retain=True)

seq = 0
try:
    while True:
        seq = (seq + 1) % 65536
        client.publish(DATA_TOPIC, json.dumps(data_message(seq, 72.5 + (seq % 10) / 10, True)), qos=1)
        time.sleep(1.0)
finally:
    client.publish(STATUS_TOPIC, json.dumps(status_message(0)), qos=1, retain=True)
    client.loop_stop()
    client.disconnect()
```

#### JSON Subscriber (Python, paho-mqtt 2.x)

```python
import json
import paho.mqtt.client as mqtt

BROKER, PORT = "broker.example.com", 8883
metadata = {}           # (PublisherId, DataSetWriterId) -> DataSetMetaData
last_seq = {}           # (PublisherId, DataSetWriterId) -> last SequenceNumber


def on_connect(client, userdata, flags, reason_code, properties):
    print("connected:", reason_code)
    client.subscribe([("opcua/json/metadata/PLC01/#", 1), ("opcua/json/data/PLC01/#", 1)])


def on_message(client, userdata, msg):
    doc = json.loads(msg.payload)
    kind, pub = doc.get("MessageType"), doc.get("PublisherId")
    if kind == "ua-metadata":
        metadata[(pub, doc["DataSetWriterId"])] = doc["MetaData"]
        print("metadata for writer", doc["DataSetWriterId"],
              "version", doc["MetaData"]["ConfigurationVersion"])
    elif kind == "ua-data":
        for m in doc["Messages"]:
            key = (pub, m["DataSetWriterId"])
            if key not in metadata:
                print("no metadata yet for", key)
                continue
            prev = last_seq.get(key)
            if prev is not None and (m["SequenceNumber"] - prev) % 65536 != 1:
                print("sequence gap or duplicate:", prev, "->", m["SequenceNumber"])
            last_seq[key] = m["SequenceNumber"]
            values = {name: f["Value"] for name, f in m["Payload"].items()}
            print(key, m["Timestamp"], values)


client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="dashboard-01")
client.tls_set(ca_certs="ca.pem")
client.username_pw_set("dashboard", "secret")
client.on_connect, client.on_message = on_connect, on_message
client.connect(BROKER, PORT, keepalive=30)
client.loop_forever()
```

**Output** (illustrative):

```text
connected: Success
metadata for writer 1 version {'MajorVersion': 1, 'MinorVersion': 0}
('PLC01', 1) 2026-10-01T05:12:33.120Z {'Temperature': 72.6, 'BurnerOn': True}
('PLC01', 1) 2026-10-01T05:12:34.121Z {'Temperature': 72.7, 'BurnerOn': True}
```

#### Publisher Configuration Outline (open62541-style)

Library APIs for PubSub have changed across open62541 releases, so the following is a structural outline rather than a drop-in program. Verify names against the documentation of the release in use.

```text
1. Enable PubSub in the build (for example UA_ENABLE_PUBSUB) and, for MQTT, the MQTT/broker option.
2. Create a PubSubConnection: transport profile URI (UDP-UADP or MQTT-UADP), NetworkAddressUrl,
   PublisherId (for example UInt16 100).
3. Create a PublishedDataSet (items type) and add one field per published Variable (NodeId, AttributeId).
4. Create a WriterGroup on the connection: PublishingInterval, encoding mapping (UADP),
   message settings (NetworkMessage content mask, GroupHeader, PayloadHeader, sequence numbers).
5. Create a DataSetWriter: DataSetWriterId, reference to the PublishedDataSet, DataSetMessage content mask
   and field content mask (Variant, DataValue or RawData).
6. Freeze the configuration where the library supports a fixed, pre-computed layout (lower jitter).
7. Enable the connection, group and writer (PubSubState becomes Operational).
8. On the subscriber side: ReaderGroup, DataSetReader (PublisherId, WriterGroupId, DataSetWriterId,
   DataSetMetaData) and TargetVariables that map received fields to local nodes.
```

---

### Choosing a Transport

| Need | Recommended Mapping | Reason |
| --- | --- | --- |
| Fast cyclic data between controllers on one plant network | UDP multicast with UADP (or Ethernet with TSN for hard real-time) | Lowest overhead and latency; no broker |
| Many consumers in different network zones, cloud analytics | MQTT with JSON or UADP | Broker decouples producers and consumers; mature cloud support |
| Enterprise integration needing managed queues, back-pressure and transactions | AMQP 1.0 | Settlement control, credit-based flow, broker features |
| Untrusted broker or multi-tenant platform | UADP with `SignAndEncrypt` over MQTT or AMQP | End-to-end protection independent of the broker |
| Ad hoc tools and dashboards, easy debugging | JSON over MQTT | Human-readable, wildcard topics |
| Request/response, method calls, history, browse | Client/server instead of PubSub | PubSub carries data sets only |

```mermaid
flowchart TD
    A[Need to distribute OPC UA data] --> B{Hard real-time, bounded latency?}
    B -- Yes --> C[Ethernet with TSN, UADP]
    B -- No --> D{Consumers on same L2/L3 plant network?}
    D -- Yes --> E[UDP multicast with UADP]
    D -- No --> F{Broker already in the architecture?}
    F -- MQTT --> G[MQTT with JSON or UADP]
    F -- AMQP 1.0 --> H[AMQP with JSON or UADP]
    G --> I{Broker fully trusted?}
    H --> I
    I -- No --> J[Use UADP SignAndEncrypt with an SKS]
    I -- Yes --> K[TLS plus broker ACLs may suffice]
```

---

### Best Practices

- **Design DataSets deliberately:** group values that share a change rate and consumer into one DataSet. Keep the DataSet within one NetworkMessage to avoid chunking.
- **Choose field encoding for the job:** Variant for flexibility, RawData for minimum size on constrained links (needs metadata on both ends), DataValue when per-field quality and timestamps matter.
- **Use Delta Frames** with a sensible `KeyFrameCount` for large, slowly changing DataSets, and balance it against how quickly a late joiner needs a full snapshot.
- **Version metadata correctly:** bump `MajorVersion` for incompatible changes and `MinorVersion` for compatible ones, and make subscribers drop mismatched messages.
- **Publish metadata reliably:** on brokers use retained messages. On UDP, answer discovery requests or distribute metadata through configuration.
- **Set `MessageReceiveTimeout` from the publishing interval** and mark target values Bad on timeout.
- **Watch sequence numbers** to detect loss and duplicates, especially on UDP and QoS 1.
- **Secure by default:** use UADP `SignAndEncrypt` with an SKS and key rotation wherever messages cross network boundaries. Use TLS and ACLs on brokers, and restrict each publisher's write topics.
- **Do not distribute keys in configuration files;** use `GetSecurityKeys` over a secured session and request future keys.
- **Plan multicast properly:** IGMP snooping and a querier, TTL, VLAN separation, and MTU sizing.
- **Avoid `BestEffort` for alarm-like data;** choose QoS 1 or an AMQP unsettled mode and deduplicate by sequence number.
- **Keep topic hierarchies consistent** so wildcards and broker ACL rules stay simple.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Subscriber receives nothing over UDP multicast | Not joined to group, IGMP snooping without querier, wrong interface, firewall, TTL of 1 across a router | Verify group membership, querier, bind interface, firewall rules and TTL |
| Works on one host, not across the network | Multicast not routed or blocked by switch configuration | Enable multicast routing or use unicast to a specific address |
| Messages silently ignored by a reader | Filter mismatch (`PublisherId`, `WriterGroupId`, `DataSetWriterId`) or wrong PublisherId type | Compare the reader filters with the header values actually on the wire |
| Fields decode as garbage | Metadata mismatch (field order, type) or wrong field encoding (Variant, RawData, DataValue) | Align `DataSetMetaData` and content masks on both sides |
| Reader enters `Error` periodically | `MessageReceiveTimeout` shorter than publishing interval plus jitter | Increase the timeout, use KeepAlive messages |
| Datagrams dropped or fragmented | NetworkMessage larger than path MTU | Reduce DataSet size, use Delta Frames, or split into several writers |
| Signature or decryption failures | Wrong key, unknown `SecurityTokenId`, clock or rollover mismatch, different policy | Re-fetch keys with `GetSecurityKeys`, verify SecurityGroup and policy URI |
| Nonce reuse warnings or decrypt errors after restart | Sequence-based nonce restarted with the same key | Force key reset or rotate keys on publisher restart |
| MQTT subscriber misses data after reconnect | Clean session with QoS 0 traffic, or broker limits | Use persistent sessions and QoS 1 where loss matters; check broker queue limits |
| New subscriber has no metadata | Metadata not retained, or topic mismatch | Publish metadata with the retain flag and verify `MetaDataQueueName` |
| MQTT `CONNACK` refused | Bad credentials, client ID clash, TLS trust failure | Check authentication profile, unique client IDs and certificate chain |
| AMQP link refused or no messages | Broker speaks only AMQP 0-9-1, wrong address, SASL failure | Confirm AMQP 1.0 support, node address and SASL mechanism |
| JSON consumer cannot parse fields | Verbose vs Compact mismatch, or edition differences in member names | Match the JSON content masks and check the peer's specification edition |
| Stale values appear valid | Consumer ignores status and sequence numbers | Track sequence numbers and receive timeouts, set Bad quality on timeout |
| Duplicates at the application | QoS 1 or AMQP at-least-once redelivery | Deduplicate by (PublisherId, WriterId, SequenceNumber) |

---

**Key Points**

- **PubSub** (Part 14) decouples publishers from subscribers: no sessions, one-to-many distribution, and configuration-driven data sets, with `DataSetMetaData` describing the content.
- The model is **PublishedDataSet, DataSetWriter, WriterGroup, PubSubConnection** on the publish side and **PubSubConnection, ReaderGroup, DataSetReader, SubscribedDataSet** on the subscribe side, each with a `PubSubState` machine.
- **UADP** is the compact binary encoding (flags-driven headers, Key/Delta/Event/KeepAlive DataSetMessages, optional chunking, and message-level security). **JSON** is self-describing and broker-friendly.
- **UDP** is brokerless and fast (multicast, sequence numbers, MTU limit of 1472 bytes payload on IPv4 Ethernet), **MQTT** adds a topic-based broker with retained metadata and status, and **AMQP 1.0** adds settlement-based delivery control and credit-based flow control.
- **Security** for UADP uses AES-CTR and HMAC-SHA256 with group keys from an **SKS** (`GetSecurityKeys`, token IDs, key lifetimes). JSON over brokers relies on TLS and broker ACLs, so use UADP `SignAndEncrypt` when the broker is not trusted.
- Reliability is the receiver's job: use sequence numbers, `MessageReceiveTimeout`, QoS selection and Bad-quality marking.

**Conclusion**

OPC UA PubSub extends OPC UA from session-based client/server access to scalable, decoupled data distribution. UDP multicast and Ethernet/TSN serve low-latency control-level exchange, while MQTT and AMQP carry the same DataSet model through brokers into IT and cloud systems. A robust deployment defines compact, versioned DataSets, publishes metadata reliably, secures traffic end to end with group keys where brokers are not fully trusted, and gives subscribers explicit loss, timeout and quality handling.

**Related Topics**

- OPC UA Security Key Service (SKS), SecurityGroups and Key Rotation
- OPC UA JSON and Binary Data Encodings (Part 6)
- OPC UA over TSN and Real-Time Ethernet (IEEE 802.1Qbv, Qbu, AS)
- OPC UA FX (Field eXchange) Controller-to-Controller Communication
- MQTT 3.1.1 and 5.0 Fundamentals (QoS, Retained Messages, Last Will, Shared Subscriptions)
- AMQP 1.0 Fundamentals (Links, Settlement, Flow Control)
- Sparkplug B vs OPC UA PubSub over MQTT
- OPC UA Profiles and Facets for PubSub (Part 7) and Conformance
- OPC UA Discovery and Metadata Distribution in PubSub
- Multicast Networking for Industrial Ethernet (IGMP Snooping, Querier, PIM)
- Broker Selection, Sizing and Access Control for Industrial Messaging
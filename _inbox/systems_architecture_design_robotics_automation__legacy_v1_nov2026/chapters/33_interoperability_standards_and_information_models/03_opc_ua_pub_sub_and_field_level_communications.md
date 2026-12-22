## OPC UA Pub Sub and Field Level Communications


### Overview

OPC UA (Unified Architecture, IEC 62541) originally standardised a **client/server** model: a client opens a secure session to a server, browses an address space, reads and writes values, calls methods, and monitors items. That model suits engineering, diagnostics, and vertical integration. It scales poorly for **one-to-many** or **many-to-many** exchange, and it cannot deliver the deterministic, low-jitter, cyclic data exchange that robot controllers, motion drives, and I/O require.

Two extensions address this:

- **OPC UA PubSub (OPC 10000-14):** A publisher/subscriber communication model with no per-subscriber session. Data is encoded into compact messages and sent over brokerless transports (UDP multicast, Ethernet layer 2) or broker-based transports (MQTT, AMQP).
- **OPC UA FX (Field eXchange, OPC 10000-80 to 84):** A field-level extension built by the OPC Foundation's Field Level Communications (FLC) initiative. It adds an information model, connection management, networking services, offline engineering, and profiles on top of PubSub, so that controllers, and later devices, from different vendors can exchange cyclic, safety, and on-demand data interoperably.

In a Systems Architecture & Design context for robotics and automation, these standards form the **vendor-neutral data plane** between robot controllers, PLCs, vision systems, drives, I/O, edge gateways, and cloud or MES systems.

### Communication Paradigms Compared

| Aspect | Client/Server | PubSub |
| --- | --- | --- |
| Coupling | Session-based, tightly coupled | Decoupled in time and space |
| Cardinality | 1:1 per session | 1:N or N:M |
| Initiator | Client pulls, or subscribes via MonitoredItems | Publisher pushes on schedule or change |
| State | Stateful (SecureChannel, Session, Subscription) | Stateless messages; optional shared keys |
| Typical use | Configuration, diagnostics, method calls, browsing | Cyclic process data, events, telemetry |
| Determinism | Limited (stack, TCP, session overhead) | Achievable with UADP over UDP or Ethernet and TSN |
| Security model | X.509 certificates, per-session | Symmetric group keys (via a Security Key Service) |
| Discovery | Browse address space | Metadata and discovery messages, or pre-configuration |

**Key Points**

- Client/Server and PubSub are complementary. FX uses Client/Server for configuration, diagnostics, and on-demand access, and PubSub for cyclic and event data.
- PubSub does not remove the information model. Published values are still defined by OPC UA types and metadata.

### PubSub Architecture (OPC 10000-14)

#### Core Entities

| Entity | Role |
| --- | --- |
| **Publisher** | Application that creates and sends messages |
| **Subscriber** | Application that receives and processes messages |
| **PubSubConnection** | Transport binding, including address, PublisherId, and transport profile |
| **WriterGroup** | Groups DataSetWriters. Defines publishing interval, message settings, and security group |
| **DataSetWriter** | Binds one PublishedDataSet to a writer ID and encodes it into a DataSetMessage |
| **PublishedDataSet** | Ordered list of fields (variables or events) with DataSetMetaData |
| **ReaderGroup** | Subscriber-side counterpart of a WriterGroup |
| **DataSetReader** | Filters incoming DataSetMessages by PublisherId, WriterGroupId, and DataSetWriterId, and decodes them |
| **SubscribedDataSet** | Sink for decoded values, such as TargetVariables (write into local nodes) or Mirror variables |
| **NetworkMessage** | Transport-level envelope containing one or more DataSetMessages |
| **DataSetMessage** | Encoded snapshot of a DataSet, either a key frame, a delta frame, an event, or a keep-alive |

```mermaid
flowchart LR
    subgraph Publisher
        PDS[PublishedDataSet] --> DSW[DataSetWriter]
        DSW --> WG[WriterGroup]
        WG --> PC1[PubSubConnection]
    end
    PC1 -->|NetworkMessage| TR[Transport - UDP / Ethernet L2 / MQTT / AMQP]
    TR -->|NetworkMessage| PC2[PubSubConnection]
    subgraph Subscriber
        PC2 --> RG[ReaderGroup]
        RG --> DSR[DataSetReader]
        DSR --> SDS[SubscribedDataSet]
    end
```

#### Identifiers and Filtering

A subscriber filters on a triple of identifiers:

- **PublisherId:** Byte, UInt16, UInt32, UInt64, or String. It must be unique per publisher within the scope of the network.
- **WriterGroupId:** UInt16, unique per publisher.
- **DataSetWriterId:** UInt16, unique per publisher.

Brokerless transports filter on these values in the DataSetReader. Broker transports can additionally filter by topic.

#### DataSetMessage Types

- **Key frame:** Contains all fields and is self-contained.
- **Delta frame:** Contains only changed fields, referenced by field index. It reduces bandwidth but requires the subscriber to hold previous state.
- **Event:** Carries event fields.
- **Keep-alive:** Sent when no data changes, so subscribers can detect that the publisher is alive.

A DataSetWriter's `KeyFrameCount` defines how often a full key frame is sent between delta frames. This allows subscribers to resynchronise after loss.

#### Field Encodings

| Encoding | Description | Typical use |
| --- | --- | --- |
| Variant | Each field carries its built-in type ID | Flexible, self-describing, larger |
| DataValue | Variant plus status code and timestamps | Per-field quality needed |
| RawData | Values only, in the order defined by metadata | Compact, fixed layout, real-time |

RawData requires the subscriber to know the DataSetMetaData in advance, either by pre-configuration or discovery. A mismatch in metadata version can silently produce misinterpreted values if not guarded by `ConfigurationVersion` checks.

#### Component State Machine

Every PubSub entity has a state. The following is a simplified view of the PubSubState model.

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> PreOperational : enable, parent operational
    Disabled --> Paused : enable, parent not operational
    Paused --> PreOperational : parent becomes operational
    PreOperational --> Operational : prerequisites met - keys received, first message
    Operational --> Paused : parent paused or disabled
    Operational --> Error : fault or receive timeout
    Error --> PreOperational : fault cleared
    PreOperational --> Disabled : disable
    Operational --> Disabled : disable
```

**Key Points**

- `PreOperational` typically means "enabled, but waiting for something," such as security keys or the first valid message.
- A DataSetReader moves to `Error` when `MessageReceiveTimeout` expires. Applications use this state change to trigger fail-safe behaviour.

### Transport Mappings

| Transport profile (short name) | Typical addressing | Brokerless? | Notes |
| --- | --- | --- | --- |
| UDP + UADP | `opc.udp://224.0.0.22:4840` (multicast) or unicast | Yes | Default UDP port 4840. Fits real-time. Needs IGMP snooping on switches |
| Ethernet L2 + UADP | `opc.eth://<MAC>[:VLAN.PCP]` | Yes | EtherType `0xB62C`. VLAN and PCP carry priority. Foundation for TSN |
| MQTT + UADP or JSON | `mqtt://broker:1883` or `mqtts://` | No | Topic-based. QoS 0, 1, or 2 depends on broker |
| AMQP + UADP or JSON | `amqp://broker:5672` | No | Enterprise messaging, queue semantics |

Transport profile URIs follow the pattern `http://opcfoundation.org/UA-Profile/Transport/pubsub-<transport>-<encoding>`, for example `pubsub-udp-uadp` and `pubsub-mqtt-json`.

**MQTT topic convention.** Part 14 recommends a hierarchical topic scheme that includes a prefix, encoding, message type, PublisherId, and writer group or writer name. A common pattern is:

```text
opcua/json/data/<PublisherId>/<WriterGroupName>/<DataSetWriterName>
opcua/json/metadata/<PublisherId>/<WriterGroupName>/<DataSetWriterName>
opcua/json/status/<PublisherId>
```

Exact topic naming is deployment-defined. Behaviour such as retained messages and last-will usage varies by broker and configuration.

### Message Encodings

#### UADP (Binary)

UADP is the compact, binary encoding designed for low-latency and real-time use. Its layout is configurable through content masks, so a header contains only the fields the deployment enables.

```text
NetworkMessage
├── Header: version/flags, ExtendedFlags1, ExtendedFlags2
├── PublisherId
├── DataSetClassId (optional)
├── GroupHeader: WriterGroupId, GroupVersion, NetworkMessageNumber, SequenceNumber
├── PayloadHeader: Count, DataSetWriterIds[]
├── Timestamp, PicoSeconds (optional)
├── PromotedFields (optional)
├── SecurityHeader (optional)
├── Payload: [Sizes[]], DataSetMessage[]
└── Signature (optional)
```

**Example** — a minimal 30-byte UADP NetworkMessage carrying one Float field (`21.5`) from publisher `2234`, writer group `100`, writer `1`. Multi-byte values are little-endian.

| Bytes | Meaning |
| --- | --- |
| `F1` | UADP version 1, PublisherId + GroupHeader + PayloadHeader + ExtendedFlags1 present |
| `21` | ExtendedFlags1: PublisherId type UInt16, Timestamp present |
| `BA 08` | PublisherId = 2234 |
| `09` | GroupFlags: WriterGroupId and SequenceNumber present |
| `64 00` | WriterGroupId = 100 |
| `07 00` | NetworkMessage SequenceNumber = 7 |
| `01` | PayloadHeader Count = 1 |
| `01 00` | DataSetWriterId = 1 |
| `00 ×8` | Timestamp (DateTime, placeholder zeros) |
| `09` | DataSetFlags1: valid, Variant encoding, sequence number present |
| `07 00` | DataSetMessage SequenceNumber = 7 |
| `01 00` | Field count = 1 |
| `0A` | Variant type mask = Float (10) |
| `00 00 AC 41` | IEEE-754 float 21.5 |

#### JSON

JSON encoding is human-readable and suits broker transports, IT/OT integration, and cloud ingestion. It is larger and slower to parse than UADP.

**Example**

```json
{
  "MessageId": "d3a1c3f0-5b3e-4d3a-9c4e-0a7a2c1f9b11",
  "MessageType": "ua-data",
  "PublisherId": "Cell3-PLC",
  "Messages": [
    {
      "DataSetWriterId": 1,
      "SequenceNumber": 7,
      "MetaDataVersion": { "MajorVersion": 1, "MinorVersion": 0 },
      "Timestamp": "2026-10-05T08:15:30.250Z",
      "Payload": { "Temperature": 21.5, "SpindleSpeed": 1200, "Running": true }
    }
  ]
}
```

Which JSON members appear depends on the configured content masks.

### Metadata, Discovery, and Configuration

- **DataSetMetaData** describes a DataSet: field names, data types, field flags, and a `ConfigurationVersion` (major and minor). A major-version change signals an incompatible structure change.
- **Discovery messages** (DiscoveryRequest and DiscoveryResponse NetworkMessages) let subscribers request metadata, publisher endpoints, or writer configuration over the PubSub transport itself. Brokered deployments often publish metadata on a dedicated topic.
- **Configuration methods:**
  - *Static or file-based:* a `PubSubConfiguration` encoded as an OPC UA binary file, loaded at start-up.
  - *Dynamic via the information model:* the `PublishSubscribe` object exposes methods such as `AddConnection`, `AddPublishedDataItems`, `AddWriterGroup`, and `AddDataSetWriter`, and mirrors the live configuration as nodes.
  - *Engineering-tool driven:* an external tool generates configuration for both ends. This is the basis for FX connection establishment.

### Security

PubSub cannot use per-session SecureChannels. It uses **symmetric group keys** shared among all publishers and subscribers in a **SecurityGroup**.

| Concept | Description |
| --- | --- |
| **SecurityMode** | `None`, `Sign`, or `SignAndEncrypt` |
| **SecurityPolicy** | Dedicated PubSub policies, for example `PubSub-Aes128-CTR` and `PubSub-Aes256-CTR` (AES in counter mode for encryption, HMAC-SHA-256 for signatures) |
| **SecurityGroup** | Named set of participants that share a key set |
| **Security Key Service (SKS)** | OPC UA server that distributes keys. Participants call `GetSecurityKeys` over an authenticated, encrypted Client/Server session |
| **Key rotation** | Keys have a lifetime and a token ID. The SecurityHeader carries the token ID so receivers select the right key |
| **Push model** | An SKS or engineering tool can push keys to participants (`SetSecurityKeys`), useful when participants cannot reach the SKS |

Signing and encryption are applied to the NetworkMessage. The SecurityHeader carries flags, the key token ID, and a per-message nonce.

**Key Points**

- SKS compromise or unavailability is a single point of risk. Participants cache several future keys to tolerate short outages.
- Authorisation to obtain keys for a SecurityGroup is enforced by the SKS using OPC UA role-based permissions.
- Encryption protects confidentiality and integrity of data on the wire. It does not protect against a legitimate group member misbehaving, because all members hold the same key.
- Time-critical systems should budget CPU cost for signing and encryption. Hardware crypto support affects achievable cycle times, and results vary by platform.

### Timing, Determinism, and TSN

**Time-Sensitive Networking (TSN)** is a set of IEEE 802.1 standards that gives Ethernet bounded latency. Relevant pieces include 802.1AS (gPTP time synchronisation), 802.1Qbv (time-aware shaper), 802.1Qbu and 802.3br (frame pre-emption), 802.1CB (frame replication and elimination for redundancy), and 802.1Qcc (stream configuration).

PubSub supports time-sensitive operation through:

- A fixed **PublishingInterval** per WriterGroup.
- **PublishingOffset** (writer) and **ReceiveOffset** and **ProcessingOffset** (reader), which place transmission and reception within a synchronised cycle.
- Ethernet L2 transport with VLAN priority, so frames map to TSN traffic classes.
- RawData encoding with fixed layouts, so message size and field offsets are constant.

**Bandwidth and latency estimates.** Serialisation delay of a frame of $N$ bytes on a link of rate $R$ bits/s:

$$t_{ser} = \frac{8N}{R}$$

For $N = 128$ bytes at $R = 1\ \text{Gbit/s}$, $t_{ser} \approx 1.024\ \mu s$.

Worst-case end-to-end latency over $H$ hops:

$$L_{e2e} = L_{pub} + \sum_{h=1}^{H}\left(t_{ser,h} + t_{prop,h} + t_{proc,h} + t_{q,h}\right) + L_{sub}$$

where $t_{q,h}$ is queuing delay. It is bounded by gate schedules in a TSN scheduled-traffic class, and it is unbounded in a best-effort network.

Aggregate bandwidth for $n$ publishers, each sending $S_i$ bytes every $T_i$ seconds:

$$B = \sum_{i=1}^{n} \frac{8 S_i}{T_i}$$

**Example** — 50 publishers, 200-byte frames, 1 ms cycle: $B = 50 \times \frac{8 \times 200}{0.001} = 80\ \text{Mbit/s}$. Add wire overhead (for Ethernet with a VLAN tag: preamble 8 B, header 14 B, VLAN tag 4 B, FCS 4 B, inter-frame gap 12 B, about 42 B per frame). For UDP, add roughly 28 B of IP and UDP headers per frame.

At 1 Gbit/s with a 250 µs cycle, line capacity per cycle is $10^9 \times 250 \times 10^{-6} = 250{,}000$ bits, or about 31,250 bytes. A common design practice is to reserve only part of this for scheduled traffic.

**Receive timeout.** A subscriber declares a fault when no valid message arrives within

$$T_{rx} = k \cdot T_{pub}$$

where $k$ is chosen from the application's loss tolerance. Typical values are small integers. Safety functions derive the deadline from the required safety response time instead.

### Practical Example: PubSub Publisher with open62541

The open62541 C stack implements PubSub when built with `UA_ENABLE_PUBSUB=ON`. The following sketch publishes one variable over UDP multicast with UADP. API names and signatures vary across open62541 versions, so verify against the version you use.

**Example**

```c
#include <open62541/server.h>
#include <open62541/server_config_default.h>
#include <open62541/plugin/log_stdout.h>
#include <string.h>

static UA_NodeId connectionId, pdsId, writerGroupId, dsFieldId, dsWriterId;

int main(void) {
    UA_Server *server = UA_Server_new();
    UA_ServerConfig_setDefault(UA_Server_getConfig(server));

    /* 1. Variable to publish */
    UA_Double temperature = 21.5;
    UA_VariableAttributes vAttr = UA_VariableAttributes_default;
    UA_Variant_setScalar(&vAttr.value, &temperature, &UA_TYPES[UA_TYPES_DOUBLE]);
    vAttr.displayName = UA_LOCALIZEDTEXT("en-US", "Temperature");
    vAttr.accessLevel = UA_ACCESSLEVELMASK_READ | UA_ACCESSLEVELMASK_WRITE;
    UA_Server_addVariableNode(server, UA_NODEID_STRING(1, "temperature"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_OBJECTSFOLDER),
        UA_NODEID_NUMERIC(0, UA_NS0ID_ORGANIZES),
        UA_QUALIFIEDNAME(1, "Temperature"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_BASEDATAVARIABLETYPE),
        vAttr, NULL, NULL);

    /* 2. PubSubConnection (UDP multicast, UADP) */
    UA_PubSubConnectionConfig cc;
    memset(&cc, 0, sizeof(cc));
    cc.name = UA_STRING("UADP Connection 1");
    cc.transportProfileUri =
        UA_STRING("http://opcfoundation.org/UA-Profile/Transport/pubsub-udp-uadp");
    cc.enabled = UA_TRUE;
    UA_NetworkAddressUrlDataType url =
        {UA_STRING_NULL, UA_STRING("opc.udp://224.0.0.22:4840/")};
    UA_Variant_setScalar(&cc.address, &url,
        &UA_TYPES[UA_TYPES_NETWORKADDRESSURLDATATYPE]);
    cc.publisherIdType = UA_PUBSUB_PUBLISHERID_NUMERIC;
    cc.publisherId.numeric = 2234;
    UA_Server_addPubSubConnection(server, &cc, &connectionId);

    /* 3. PublishedDataSet + field */
    UA_PublishedDataSetConfig pdsc;
    memset(&pdsc, 0, sizeof(pdsc));
    pdsc.publishedDataSetType = UA_PUBSUB_DATASET_PUBLISHEDITEMS;
    pdsc.name = UA_STRING("CellData");
    UA_Server_addPublishedDataSet(server, &pdsc, &pdsId);

    UA_DataSetFieldConfig dsf;
    memset(&dsf, 0, sizeof(dsf));
    dsf.dataSetFieldType = UA_PUBSUB_DATASETFIELD_VARIABLE;
    dsf.field.variable.fieldNameAlias = UA_STRING("Temperature");
    dsf.field.variable.publishParameters.publishedVariable =
        UA_NODEID_STRING(1, "temperature");
    dsf.field.variable.publishParameters.attributeId = UA_ATTRIBUTEID_VALUE;
    UA_Server_addDataSetField(server, pdsId, &dsf, &dsFieldId);

    /* 4. WriterGroup (100 ms) + DataSetWriter */
    UA_WriterGroupConfig wgc;
    memset(&wgc, 0, sizeof(wgc));
    wgc.name = UA_STRING("WriterGroup 1");
    wgc.publishingInterval = 100;           /* ms */
    wgc.writerGroupId = 100;
    wgc.encodingMimeType = UA_PUBSUB_ENCODING_UADP;
    UA_Server_addWriterGroup(server, connectionId, &wgc, &writerGroupId);

    UA_DataSetWriterConfig dwc;
    memset(&dwc, 0, sizeof(dwc));
    dwc.name = UA_STRING("DataSetWriter 1");
    dwc.dataSetWriterId = 1;
    dwc.keyFrameCount = 10;
    UA_Server_addDataSetWriter(server, writerGroupId, pdsId, &dwc, &dsWriterId);

    /* 5. Enable publishing (function name depends on version) */
    UA_Server_enableWriterGroup(server, writerGroupId);

    UA_Server_runUntilInterrupt(server);
    UA_Server_delete(server);
    return 0;
}
```

On the subscriber side, the equivalent objects are a PubSubConnection, a ReaderGroup, and a DataSetReader configured as follows.

| DataSetReader setting | Example value |
| --- | --- |
| PublisherId | 2234 |
| WriterGroupId | 100 |
| DataSetWriterId | 1 |
| DataSetMetaData | One field `Temperature`, type Double |
| MessageReceiveTimeout | e.g. 3 × publishing interval |
| SubscribedDataSet | TargetVariables mapping `Temperature` to a local node |

### Practical Example: Decoding a UADP Header in Python

This parser handles the subset used in the byte-level example above: unsecured messages with Variant-encoded key frames of simple types.

**Example**

```python
import json
import struct

PUBLISHER_ID_FORMATS = {0: "<B", 1: "<H", 2: "<I", 3: "<Q"}
VARIANT_FORMATS = {1: "<?", 3: "<B", 4: "<h", 5: "<H",
                   6: "<i", 7: "<I", 10: "<f", 11: "<d"}
ENCODINGS = {0: "Variant", 1: "RawData", 2: "DataValue"}
DSM_TYPES = {0: "KeyFrame", 1: "DeltaFrame", 2: "Event", 3: "KeepAlive"}


class Reader:
    def __init__(self, buf):
        self.buf, self.off = buf, 0

    def take(self, fmt):
        (value,) = struct.unpack_from(fmt, self.buf, self.off)
        self.off += struct.calcsize(fmt)
        return value

    def skip(self, n):
        self.off += n

    def string(self):
        n = self.take("<i")
        n = max(n, 0)
        s = self.buf[self.off:self.off + n].decode("utf-8")
        self.off += n
        return s


def parse_dsm(r):
    f1 = r.take("<B")
    f2 = r.take("<B") if f1 & 0x80 else 0
    dsm = {
        "valid": bool(f1 & 0x01),
        "encoding": ENCODINGS[(f1 >> 1) & 0x03],
        "type": DSM_TYPES[f2 & 0x0F],
    }
    if f1 & 0x08: dsm["sequence_number"] = r.take("<H")
    if f1 & 0x10: dsm["status"] = r.take("<H")
    if f1 & 0x20: dsm["config_major"] = r.take("<I")
    if f1 & 0x40: dsm["config_minor"] = r.take("<I")
    if f2 & 0x10: dsm["timestamp_ticks"] = r.take("<q")
    if f2 & 0x20: dsm["picoseconds"] = r.take("<H")
    if dsm["encoding"] != "Variant" or dsm["type"] != "KeyFrame":
        raise NotImplementedError("demo handles Variant key frames only")
    count = r.take("<H")
    dsm["fields"] = []
    for _ in range(count):
        mask = r.take("<B") & 0x3F          # built-in type id
        dsm["fields"].append(r.take(VARIANT_FORMATS[mask]))
    return dsm


def parse_uadp(buf):
    r = Reader(buf)
    flags = r.take("<B")
    ext1 = r.take("<B") if flags & 0x80 else 0
    ext2 = r.take("<B") if ext1 & 0x80 else 0
    msg = {"version": flags & 0x0F}

    if flags & 0x10:                                   # PublisherId
        kind = ext1 & 0x07
        msg["publisher_id"] = (r.string() if kind == 4
                               else r.take(PUBLISHER_ID_FORMATS[kind]))
    if ext1 & 0x08:                                    # DataSetClassId
        r.skip(16)
    if flags & 0x20:                                   # GroupHeader
        g = r.take("<B")
        if g & 0x01: msg["writer_group_id"] = r.take("<H")
        if g & 0x02: msg["group_version"] = r.take("<I")
        if g & 0x04: msg["network_message_number"] = r.take("<H")
        if g & 0x08: msg["sequence_number"] = r.take("<H")

    count, writer_ids = 1, []
    if flags & 0x40:                                   # PayloadHeader
        count = r.take("<B")
        writer_ids = [r.take("<H") for _ in range(count)]
    msg["dataset_writer_ids"] = writer_ids

    if ext1 & 0x20: msg["timestamp_ticks"] = r.take("<q")
    if ext1 & 0x40: msg["picoseconds"] = r.take("<H")
    if ext1 & 0x10 or ext2 & 0x02:
        raise NotImplementedError("security / promoted fields not handled")

    if count > 1:                                      # Sizes[] precede payload
        for _ in range(count):
            r.take("<H")
    msg["dataset_messages"] = [parse_dsm(r) for _ in range(count)]
    return msg


sample = bytes.fromhex(
    "F1 21 BA 08 09 64 00 07 00 01 01 00"
    "00 00 00 00 00 00 00 00"
    "09 07 00 01 00 0A 00 00 AC 41".replace(" ", "")
) if False else bytes.fromhex(
    "".join("F1 21 BA 08 09 64 00 07 00 01 01 00 "
            "00 00 00 00 00 00 00 00 "
            "09 07 00 01 00 0A 00 00 AC 41".split())
)

print(json.dumps(parse_uadp(sample), indent=2))
```

**Output**

```json
{
  "version": 1,
  "publisher_id": 2234,
  "writer_group_id": 100,
  "sequence_number": 7,
  "dataset_writer_ids": [
    1
  ],
  "timestamp_ticks": 0,
  "dataset_messages": [
    {
      "valid": true,
      "encoding": "Variant",
      "type": "KeyFrame",
      "sequence_number": 7,
      "fields": [
        21.5
      ]
    }
  ]
}
```

Production decoders must also handle security headers, signatures, chunked messages, RawData and DataValue encodings, delta frames, and metadata-driven decoding. Use a maintained stack rather than a hand-written parser.

### Field Level Communications: Why OPC UA FX

Industrial fieldbus and industrial Ethernet protocols (PROFINET, EtherNet/IP, EtherCAT, Sercos, and others) deliver deterministic exchange but are mutually incompatible. Cross-vendor controller coordination typically requires gateways, vendor-specific tools, and separate information models for IT integration.

The FLC initiative extends OPC UA to the field level so one standard stack can cover controller-to-controller, and later controller-to-device and device-to-device, communication, with a semantic information model, security, and integration with IT. Its target use cases include factory and process automation, including motion, instrumentation, and functional safety.

#### Specification Family

OPC UA FX is a multi-part specification family, with Part 80 giving the overview and concepts, Part 81 the connecting-devices information model, Part 82 networking, Part 83 offline engineering, and Part 84 the profiles that define compliance. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-80/full)

| Part | Title | Content |
| --- | --- | --- |
| OPC 10000-80 | UAFX Overview and Concepts | Architecture and basic concepts of field-level communication |
| OPC 10000-81 | UAFX Connecting Devices and Information Model | AutomationComponent model, connections, communication concepts |
| OPC 10000-82 | UAFX Networking | Topology discovery, time synchronisation, End Station and Bridge models |
| OPC 10000-83 | UAFX Offline Engineering | Descriptors and descriptor packages for exchanging engineering data |
| OPC 10000-84 | UAFX Profiles | Controller Profile, mandatory features and facets for conformance |
| OPC 10000-15 (v2.0) | OPC UA Safety | Safety protocol with PubSub extensions and FX support |

The first release concentrates on controller-to-controller interaction. Controller-to-device and device-to-device use cases, plus application profiles for motion control devices, field instruments, and I/O peripherals, were announced as upcoming extensions. [Unverified: the release status of those extensions may have progressed since the sources consulted. Check the OPC Foundation for the current state.] [opcfoundation](https://opcconnect.opcfoundation.org/?p=3956)

#### Stack Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 500" width="760" height="500" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="760" height="500" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">OPC UA FX Communication Stack (svg_diagram)</text>
<rect x="20" y="45" width="560" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="300" y="68" text-anchor="middle" fill="#111111" font-weight="bold">Application: AutomationComponent information model (Part 81)</text>
<text x="300" y="90" text-anchor="middle" fill="#111111">Assets, Functional Entities, inputs/outputs, connection management, health</text>
<rect x="600" y="45" width="140" height="395" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="670" y="70" text-anchor="middle" fill="#111111" font-weight="bold">Profiles</text>
<text x="670" y="90" text-anchor="middle" fill="#111111">Part 84</text>
<text x="670" y="125" text-anchor="middle" fill="#111111" font-weight="bold">Offline</text>
<text x="670" y="143" text-anchor="middle" fill="#111111" font-weight="bold">Engineering</text>
<text x="670" y="161" text-anchor="middle" fill="#111111">Part 83</text>
<text x="670" y="196" text-anchor="middle" fill="#111111">Descriptors</text>
<text x="670" y="214" text-anchor="middle" fill="#111111">and packages</text>
<rect x="20" y="120" width="180" height="90" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="110" y="148" text-anchor="middle" fill="#111111" font-weight="bold">Client/Server</text>
<text x="110" y="168" text-anchor="middle" fill="#111111">configuration,</text>
<text x="110" y="186" text-anchor="middle" fill="#111111">diagnostics, on-demand</text>
<rect x="215" y="120" width="190" height="90" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="310" y="148" text-anchor="middle" fill="#111111" font-weight="bold">PubSub (UADP)</text>
<text x="310" y="168" text-anchor="middle" fill="#111111">cyclic and event data</text>
<text x="310" y="186" text-anchor="middle" fill="#111111">OPC 10000-14</text>
<rect x="420" y="120" width="160" height="90" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="500" y="148" text-anchor="middle" fill="#111111" font-weight="bold">OPC UA Safety</text>
<text x="500" y="168" text-anchor="middle" fill="#111111">black channel over</text>
<text x="500" y="186" text-anchor="middle" fill="#111111">PubSub (Part 15)</text>
<rect x="20" y="225" width="560" height="55" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="300" y="248" text-anchor="middle" fill="#111111" font-weight="bold">Transport mapping</text>
<text x="300" y="268" text-anchor="middle" fill="#111111">UDP/IP unicast or multicast, or Ethernet L2 (EtherType 0xB62C)</text>
<rect x="20" y="295" width="560" height="60" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="300" y="318" text-anchor="middle" fill="#111111" font-weight="bold">Networking services (Part 82)</text>
<text x="300" y="338" text-anchor="middle" fill="#111111">topology discovery, time synchronisation, End Station and Bridge models</text>
<rect x="20" y="370" width="560" height="70" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="300" y="397" text-anchor="middle" fill="#111111" font-weight="bold">Physical and data link</text>
<text x="300" y="419" text-anchor="middle" fill="#111111">Ethernet, Ethernet with TSN, 5G</text>
<text x="380" y="475" text-anchor="middle" fill="#374151">Simplified view of the layered structure. Actual component names follow the specification parts.</text>
</svg>

#### Core Concepts

The FX AutomationComponent can report health status, and FX also defines network service and component models for End Stations and Bridges. The following concepts summarise the model. [Inference: confirm exact BrowseNames, method names, and data types against OPC 10000-81 before implementing.] [opcfoundation](https://reference.opcfoundation.org/specs/OPC-10000-80/full)

| Concept | Description |
| --- | --- |
| **AutomationComponent** | The top-level logical device or controller exposed in the address space. Contains the elements below |
| **Asset** | Identity and description of a hardware or software unit, such as a controller or an I/O module |
| **Functional Entity (FE)** | A logical unit of application function. It exposes **input** and **output** data variables that can be connected to other components |
| **Connection Endpoint** | A producer or consumer end of a data connection, mapped onto PubSub entities |
| **Connection Manager** | Interface for establishing and closing connections between endpoints of different components |
| **Diagnostics and health** | Status for components and connections, including connection state and error counters |

A **connection** associates an output of a publishing FE with an input of a subscribing FE. Underneath, FX configures matching PubSub objects on both sides: a PublishedDataSet and DataSetWriter on the publisher, and a DataSetReader with a SubscribedDataSet on the subscriber. It also configures the address, intervals, offsets, and security or safety parameters.

#### Connection Establishment Flow

```mermaid
sequenceDiagram
    participant ET as Engineering Tool
    participant A as Controller A - publisher side
    participant B as Controller B - subscriber side
    ET->>A: Read descriptors, browse AutomationComponent
    ET->>B: Read descriptors, browse AutomationComponent
    ET->>ET: Plan connection - select outputs and inputs, interval, addressing
    ET->>A: Establish connection - publisher parameters
    A-->>ET: Result and endpoint status
    ET->>B: Establish connection - subscriber parameters
    B-->>ET: Result and endpoint status
    A->>B: Cyclic NetworkMessages over UADP
    B->>B: Validate metadata version, receive timeout watchdog
    ET->>A: Monitor connection diagnostics
    ET->>B: Monitor connection diagnostics
    ET->>A: Close connection
    ET->>B: Close connection
```

Connections can be established by an engineering tool or by one of the participating controllers acting as the connection initiator. The exact orchestration and method signatures are defined in the specification and implemented by FX stacks.

#### Data Classes in FX

| Data class | Mechanism | Characteristics |
| --- | --- | --- |
| **Real-time cyclic data** | PubSub with UADP over Ethernet, UDP, and TSN | Fixed cycle, bounded latency and jitter |
| **Safety data** | OPC UA Safety carried inside PubSub | Black channel principle, deadline monitoring |
| **On-demand data** | Client/Server read, write, and method calls | Configuration, diagnostics, recipes, acyclic access |

Controller-to-controller interoperability demonstrations have shown controllers from different manufacturers exchanging real-time, safety, and on-demand data over a network of Ethernet, Ethernet TSN, and 5G routers. [opcfoundation](https://opcconnect.opcfoundation.org/?p=3956)

#### Networking Services (Part 82)

Part 82 defines the network layer expectations and services for FX. Its scope includes topology discovery and time synchronisation. It also provides component models for **End Stations** (devices with network interfaces) and **Bridges** (switches), so the network itself can be represented and monitored in the OPC UA address space. Typical underlying mechanisms are gPTP (IEEE 802.1AS) for time and LLDP for neighbour discovery [Inference: confirm the exact normative mechanisms in Part 82]. [opcfoundation](https://opcconnect.opcfoundation.org/?p=3735)

#### Offline Engineering (Part 83)

Part 83 specifies data structures, called descriptors and descriptor packages, for sharing the information needed for offline engineering. Descriptors let a vendor-neutral engineering workflow proceed without live devices: [opcfoundation](https://opcconnect.opcfoundation.org/?p=3735)

1. Each vendor tool exports a descriptor package for its controller or device.
2. An integrator imports packages from multiple vendors into one engineering tool.
3. The integrator designs connections between outputs and inputs, and plans addressing, cycle times, and security.
4. The tool downloads the resulting configuration to each component, or establishes connections online.

#### Profiles and Conformance (Part 84)

Part 84 defines the mandatory features and facets that controllers must support to achieve cross-vendor interoperability. Profiles give procurement and integration teams a testable statement of what a product supports, in place of a loose claim of "OPC UA support." Conformance and certification results should be verified with the OPC Foundation's published programme. [opcfoundation](https://opcconnect.opcfoundation.org/?p=3617)

#### OPC UA Safety (Part 15)

OPC UA Safety follows the **black channel principle**. The safety layer does not trust the underlying communication, so it adds its own protection:

- A safety CRC over the safety payload.
- A monitoring or sequence number to detect repetition, loss, insertion, and re-ordering.
- A timeout and deadline watchdog on the consumer.
- Connection identification to detect misrouted messages.

Version 2.0 of the OPC UA Safety specification includes extensions for OPC UA PubSub and support for FX. On a safety fault, the consumer enters its defined safe state, for example by commanding a robot to a protective stop. [icnweb](https://icnweb.kr/?p=49340)

### System Architecture Patterns

| Pattern | Description | When to use |
| --- | --- | --- |
| **Cell-level brokerless C2C** | PLC, robot controller, and vision controller exchange data over UADP on a TSN or segmented Ethernet network | Deterministic cell coordination |
| **Edge gateway to IT** | An edge node subscribes to cell data and republishes over MQTT with JSON | MES, historian, analytics, cloud |
| **Hybrid control and analytics** | FX for control paths and MQTT for non-real-time telemetry, separated by VLAN or network segment | Mixed-criticality plants |
| **Engineering-centred integration** | Descriptor packages and an engineering tool define all connections, with the SKS issuing keys | Multi-vendor lines with managed change control |

**Example** — robotic work cell data-flow mapping:

| Data flow | Direction | Mechanism |
| --- | --- | --- |
| Axis setpoints and actual values, I/O image | PLC ↔ robot controller | Cyclic PubSub, UADP, Ethernet L2 + TSN |
| Vision pose results | Vision controller → robot controller | PubSub event or cyclic data, depending on latency needs |
| Emergency stop and safe-zone status | Safety controller ↔ robot controller | OPC UA Safety over PubSub |
| Recipe or program download | Engineering station → robot controller | Client/Server method call |
| Cell OEE and condition telemetry | Cell → edge → cloud | PubSub over MQTT with JSON |
| Network health and time-sync status | Switches and end stations → monitor | Part 82 network models via Client/Server |

### Design Considerations and Checklist

| Concern | Decision | Guidance |
| --- | --- | --- |
| Transport | UDP or Ethernet L2 | Use L2 with VLAN priority for TSN. Use UDP when routing across subnets |
| Encoding | UADP or JSON | UADP for real-time. JSON for brokers and IT consumers |
| Field encoding | Variant, DataValue, or RawData | RawData with fixed layout for tight cycles |
| Cycle time | Per WriterGroup | Match to control-loop needs. Check frame budget per cycle |
| Message size | Stay within MTU | Avoid IP fragmentation, which adds jitter and loss risk |
| Multicast | Enable IGMP snooping | Without it, multicast floods all ports |
| Time sync | gPTP domain design | Choose grandmaster, backup, and monitor offset |
| Security | SignAndEncrypt plus SKS | Plan key lifetime, caching, SKS redundancy, and CPU load |
| Metadata | Version management | Treat ConfigurationVersion changes as controlled releases |
| Receive timeout | Multiple of publishing interval, or safety deadline | Define the fail-safe action explicitly |
| Redundancy | Dual networks, 802.1CB, or ring protocols | Match to availability targets |
| Identifiers | Unique PublisherId, WriterGroupId, DataSetWriterId | Centralise allocation to prevent collisions |

### Common Pitfalls

- **Metadata mismatch:** RawData decoded with an outdated layout yields wrong values without an explicit error. Enforce version checks.
- **Unmanaged multicast:** Without IGMP snooping or filtering, high-rate multicast degrades unrelated devices.
- **IP fragmentation:** Messages above the path MTU are fragmented or dropped. Keep NetworkMessages small, or use chunking where supported.
- **Clock assumptions:** Offsets and timestamps depend on synchronised clocks. Drifting clocks break scheduled reception.
- **Key distribution outages:** If the SKS is unreachable and no future keys are cached, secured communication stops at key expiry.
- **Broker semantics:** QoS, retained messages, and ordering depend on broker and client settings. Do not assume brokerless determinism over MQTT.
- **Treating PubSub as a replacement for all Client/Server use:** Acyclic access, browsing, and method calls remain Client/Server functions.
- **Conformance claims:** Verify support for specific Part 84 profiles and facets, since "supports OPC UA" does not imply FX interoperability.

**Key Points**

- PubSub (OPC 10000-14) provides decoupled, one-to-many data distribution with UADP and JSON encodings and brokerless and broker-based transports.
- A subscriber selects data by PublisherId, WriterGroupId, and DataSetWriterId, and decodes it with DataSetMetaData.
- PubSub security uses symmetric SecurityGroup keys, distributed by a Security Key Service.
- Deterministic operation relies on fixed publishing intervals, offsets, RawData layouts, and Ethernet L2 with TSN.
- OPC UA FX adds an AutomationComponent information model, connection management, networking services, offline engineering descriptors, and conformance profiles on top of PubSub and Client/Server.
- OPC UA Safety v2.0 supports PubSub and FX, using a black channel approach.
- Behaviour, timing, and feature availability vary by stack, hardware, network, and specification version, so validate on target systems.

**Conclusion**

OPC UA PubSub supplies the transport and messaging foundation for scalable, secure, and optionally deterministic data exchange. OPC UA FX builds on it to define a complete field-level interoperability framework for connection management, networking, engineering exchange, safety, and profiles. For robotics and automation architectures, the practical approach is to use FX and UADP over TSN-capable Ethernet for control-critical flows, Client/Server for configuration and diagnostics, and MQTT with JSON through edge gateways for IT and cloud integration. Design decisions should be driven by cycle-time budgets, safety response requirements, and a managed process for metadata, identifiers, keys, and time synchronisation.

**Related Topics**

- OPC UA Information Modelling and Companion Specifications (including OPC UA for Robotics)
- OPC UA Client/Server Services and Security (SecureChannel, Sessions, Certificates, GDS)
- Time-Sensitive Networking: 802.1AS, 802.1Qbv, 802.1Qcc, 802.1CB
- Security Key Service Deployment and Key Rotation Design
- MQTT Sparkplug and Comparison with OPC UA PubSub over MQTT
- OPC UA Safety (Part 15) and Functional Safety Architecture (IEC 61784-3, IEC 61508)
- OPC UA FX Controller-to-Device and Device-to-Device Extensions
- Edge Gateway Design for OT/IT Data Bridging
- Redundancy Strategies in Industrial Ethernet (PRP, HSR, MRP, 802.1CB)
- Conformance Testing and Certification for OPC UA FX Products
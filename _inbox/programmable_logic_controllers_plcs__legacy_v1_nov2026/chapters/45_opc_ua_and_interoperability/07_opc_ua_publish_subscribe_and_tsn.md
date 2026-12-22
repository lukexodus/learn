## OPC UA Publish Subscribe and TSN


### Overview and Scope

**OPC UA Publish/Subscribe (PubSub)** is the second communication model of OPC UA, defined in IEC 62541 Part 14 (OPC 10000-14). Publishers send *DataSets* (selected variables or events) as *NetworkMessages* to a transport. Subscribers receive and filter those messages without opening a session to the publisher. **Time-Sensitive Networking (TSN)** is a family of IEEE 802.1 and 802.3 standards that adds clock synchronization, scheduled transmission, traffic policing, preemption, and redundancy to standard Ethernet, giving bounded latency and low jitter on a shared network.

The two technologies are complementary. PubSub provides the many-to-many, session-less data model. TSN provides the deterministic Layer 2 service that lets a PubSub stream meet hard cycle-time and latency requirements. Together they are the basis of **OPC UA FX (Field eXchange)**, the OPC Foundation's field-level extension for controller-to-controller communication.

This reference covers:

- PubSub architecture, entity model, and state handling
- UADP (binary) and JSON message mappings, and the UDP, Ethernet, MQTT, and AMQP transports
- Discovery, metadata, and PubSub security (Security Key Service)
- TSN standards, time synchronization, and traffic shaping
- Mapping PubSub streams onto TSN, with timing and bandwidth calculations
- Practical PLC and host configuration, sizing, hardening, and troubleshooting

Support for PubSub features, TSN capabilities, and OPC UA FX differs by PLC vendor, firmware, NIC, and switch hardware. Treat the vendor-specific statements here as illustrative and verify them against the documentation for your exact products.

### Foundations Refresher

**OPC UA Client/Server** is the session-based model. A client opens a SecureChannel and Session to one server, then uses Read, Write, Browse, Call, and Subscription services. Data is pulled or pushed over a one-to-one connection, and each client holds its own state on the server.

**OPC UA Address Space** is the graph of nodes (Objects, Variables, Methods, Types) a server exposes. PubSub reuses it for configuration and for describing published data, but not for transporting it.

**Ethernet frame basics:** a standard frame carries a 14-byte header (destination MAC, source MAC, EtherType), an optional 4-byte IEEE 802.1Q VLAN tag (3-bit Priority Code Point, PCP, plus a 12-bit VLAN ID), a payload, and a 4-byte frame check sequence. On the wire, each frame also needs an 8-byte preamble/SFD and a 12-byte inter-frame gap.

**Traffic class and queue:** a switch maps each frame's PCP (priority) to one of up to eight egress queues, called traffic classes. Most TSN mechanisms act on these queues.

### Client/Server versus PubSub

| Aspect | Client/Server | PubSub |
| --- | --- | --- |
| Connection model | One-to-one session | Decoupled, session-less |
| Delivery | Request/response and subscription over a session | Publisher sends NetworkMessages; subscribers filter |
| Scaling | Connections grow as $N_c \times N_s$ in a full mesh | Load per publisher is independent of the subscriber count when multicast or a broker is used |
| Transport | `opc.tcp`, HTTPS, WebSockets | UDP (unicast or multicast), raw Ethernet, MQTT, AMQP |
| Encoding | UA Binary, XML, JSON | UADP (binary) or JSON |
| Security | SecureChannel and Session, application certificates | Message-level signing and encryption with shared group keys (UADP); transport security and broker ACLs (MQTT, AMQP) |
| Timing | Not deterministic | Can be cyclic and, over TSN, deterministic |
| Typical use | Configuration, browsing, methods, historical access | Cyclic process data, controller-to-controller exchange, edge-to-cloud telemetry |
| Interaction style | Client can browse, call methods, write | One-way data distribution; no per-subscriber acknowledgment |

PubSub does not replace Client/Server. A typical system uses Client/Server for engineering, diagnostics, methods, and PubSub configuration, and PubSub for the cyclic or high-fan-out data path.

### PubSub Architecture

#### Entity Model

| Entity | Side | Role |
| --- | --- | --- |
| **PubSubConnection** | Both | Binds a transport profile, network address, and a *PublisherId* to a set of groups |
| **PublisherId** | Publisher | Identifies the publisher (Byte, UInt16, UInt32, UInt64, or String) |
| **PublishedDataSet** | Publisher | Defines the fields to publish (variables, or events) and their metadata |
| **DataSetWriter** | Publisher | Encodes one DataSet into a *DataSetMessage*; carries a *DataSetWriterId* and key-frame settings |
| **WriterGroup** | Publisher | Collects writers, owns the publishing interval, encoding, priority, and security settings; carries a *WriterGroupId* |
| **NetworkMessage** | Both | The unit sent on the wire; contains one or more DataSetMessages |
| **ReaderGroup** | Subscriber | Groups readers; holds receive-side security settings |
| **DataSetReader** | Subscriber | Filters by PublisherId, WriterGroupId, and DataSetWriterId; decodes using DataSetMetaData; has a receive timeout |
| **SubscribedDataSet** | Subscriber | Maps received fields to target variables (or a mirror object) |
| **DataSetMetaData** | Both | Describes field names, data types, and the configuration version |
| **SecurityGroup** | Both | Names a set of keys shared by publishers and subscribers |

```mermaid
flowchart LR
    subgraph PUB["Publisher"]
        PDS["PublishedDataSet - fields from PLC variables"]
        DSW["DataSetWriter - DataSetWriterId, KeyFrameCount"]
        WG["WriterGroup - WriterGroupId, interval, encoding, security"]
        PC1["PubSubConnection - PublisherId, address, transport profile"]
        PDS --> DSW --> WG --> PC1
    end
    subgraph SUB["Subscriber"]
        PC2["PubSubConnection - address, transport profile"]
        RG["ReaderGroup - security settings"]
        DSR["DataSetReader - filters, receive timeout"]
        SDS["SubscribedDataSet - target variables"]
        PC2 --> RG --> DSR --> SDS
    end
    NET["UDP multicast, Ethernet Layer 2, or MQTT/AMQP broker"]
    PC1 -->|"NetworkMessage"| NET
    NET -->|"NetworkMessage"| PC2
```

**Addressing and filtering:** a subscriber's DataSetReader normally matches on the triple (PublisherId, WriterGroupId, DataSetWriterId). Any mismatch causes the message to be silently ignored, which is the most common cause of "subscriber receives nothing" faults.

#### PubSub State Machine

Connections, groups, writers, and readers each have a *PubSubState*. The states are Disabled, Paused, Operational, Error, and PreOperational (the last added in later specification versions). A child object is only Operational when its parent is Operational.

```mermaid
stateDiagram-v2
    [*] --> Disabled
    Disabled --> PreOperational: Enable
    PreOperational --> Operational: Prerequisites ready
    Operational --> Paused: Parent not operational
    Paused --> Operational: Parent operational
    PreOperational --> Error: Failure
    Operational --> Error: Failure
    Error --> Disabled: Disable or reset
```

The diagram is a simplified view [Inference]. Exact transitions depend on the object type and the specification version.

#### Key Frames, Delta Frames, and Keep-Alive

A DataSetMessage has one of four types:

| Message Type | Content | Use |
| --- | --- | --- |
| Data Key Frame | All fields of the DataSet | Periodic full refresh; the first message after start |
| Data Delta Frame | Only fields that changed, with field indices | Bandwidth saving for slowly changing data |
| Event | Event fields | Notification-style data |
| Keep-Alive | No data | Tells subscribers the publisher is alive when nothing has changed |

The writer's *KeyFrameCount* $K$ means one key frame every $K$ messages, with $K-1$ delta frames between. The average message size is:

$$\bar{S} = \frac{S_{key} + (K-1)\,S_{delta}}{K}$$

**Example:** with $S_{key} = 200$ B, $S_{delta} = 60$ B, and $K = 10$:

$$\bar{S} = \frac{200 + 9 \times 60}{10} = 74\ \text{B}$$

Delta frames are not suited to deterministic, fixed-layout streams, because the message size varies. Deterministic streams normally send key frames only.

**Subscriber timeout and loss detection:** each DataSetReader has a *MessageReceiveTimeout*. If no matching message arrives within that time, the reader goes into an error or timeout condition and the subscribed variables should be marked bad or uncertain. A sensible rule is a timeout of at least $k$ publishing intervals, with $k$ of 2 to 3, plus the expected network jitter:

$$T_{timeout} \ge k\,T_{pub} + J_{max}$$

Message numbers are 16-bit and wrap. The number of lost messages between two received messages with sequence numbers $s_{last}$ and $s_{new}$ is:

$$N_{lost} = \big((s_{new} - s_{last}) \bmod 2^{16}\big) - 1$$

### Message Mappings and Transport Profiles

| Transport Profile (URI suffix) | Encoding | Address Form | Typical Use |
| --- | --- | --- | --- |
| `pubsub-udp-uadp` | UADP | `opc.udp://<host>:<port>` (unicast or multicast) | Plant-floor, controller-to-controller, TSN-capable |
| `pubsub-eth-uadp` | UADP | `opc.eth://<MAC>[:<VLAN id>[.<PCP>]]` | Layer 2 only; TSN streams without IP |
| `pubsub-mqtt-uadp` | UADP | `mqtt://` or `mqtts://` broker URL | Edge to cloud, compact binary payloads |
| `pubsub-mqtt-json` | JSON | `mqtt://` or `mqtts://` broker URL | IT/cloud integration, human-readable |
| `pubsub-amqp-uadp` / `pubsub-amqp-json` | UADP / JSON | `amqp://` or `amqps://` broker URL | Enterprise messaging |

Profile URIs have the form `http://opcfoundation.org/UA-Profile/Transport/<name>`.

Classification:

- **Broker-less** transports (UDP, Ethernet) send directly between publisher and subscriber, and suit cyclic and deterministic traffic.
- **Broker-based** transports (MQTT, AMQP) route through message-oriented middleware. They give decoupling and store-and-forward behaviour, but latency depends on the broker and its network and is not deterministic.

**UDP multicast notes:**

- Use an administratively scoped IPv4 range (for example 239.0.0.0/8) for private plant traffic, and reserve addresses per stream.
- IGMP snooping with an IGMP querier on the VLAN is required, or switches flood multicast to every port.
- The default multicast TTL on many stacks is 1, which prevents routing across subnets. Set it deliberately if routed multicast is needed.
- Firewalls and host-based filters must permit the UDP port. 4840 is the IANA-registered OPC UA port, and many stacks use it for PubSub, but it is configurable.

**Ethernet (Layer 2) notes:** the UADP-over-Ethernet mapping uses a dedicated EtherType (0xB62C is the value assigned to OPC UA PubSub [Unverified for your stack version]). It can carry the 802.1Q tag directly, so VLAN and PCP are set per connection or group.

### UADP NetworkMessage Structure

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 310" width="100%" role="img" aria-labelledby="uadp-title">
<title id="uadp-title">UADP NetworkMessage Layout (svg_diagram)</title>
<rect width="780" height="310" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">UADP NetworkMessage Layout (svg_diagram)</text>

<text x="30" y="54" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#1a1a1a`">NetworkMessage</text>

<rect x="30" y="62" width="110" height="60" fill="#dbeafe" stroke="#1e40af" />
<text x="85" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Header</text>
<text x="85" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">flags, PublisherId</text>
<rect x="140" y="62" width="110" height="60" fill="#fef3c7" stroke="#92400e" stroke-dasharray="5,3" />
<text x="195" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Group Header</text>
<text x="195" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">WriterGroupId, SeqNo</text>
<rect x="250" y="62" width="110" height="60" fill="#fef3c7" stroke="#92400e" stroke-dasharray="5,3" />
<text x="305" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Payload Header</text>
<text x="305" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">count, WriterIds</text>
<rect x="360" y="62" width="100" height="60" fill="#fee2e2" stroke="#991b1b" stroke-dasharray="5,3" />
<text x="410" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Timestamp /</text>
<text x="410" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Security Hdr</text>
<rect x="460" y="62" width="200" height="60" fill="#dcfce7" stroke="#166534" />
<text x="560" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Payload</text>
<text x="560" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">one or more DataSetMessages</text>
<rect x="660" y="62" width="90" height="60" fill="#fee2e2" stroke="#991b1b" stroke-dasharray="5,3" />
<text x="705" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Signature</text>
<text x="705" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">(optional)</text>
<line x1="460" y1="122" x2="30" y2="190" stroke="#666666" stroke-dasharray="4,3" />
<line x1="660" y1="122" x2="700" y2="190" stroke="#666666" stroke-dasharray="4,3" />

<text x="30" y="178" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#1a1a1a`">Payload expanded: one DataSetMessage</text>

<rect x="30" y="190" width="170" height="56" fill="#dbeafe" stroke="#1e40af" />
<text x="115" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">DataSetMessage Header</text>
<text x="115" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#1a1a1a">flags, SeqNo, status, version</text>
<rect x="200" y="190" width="110" height="56" fill="#dcfce7" stroke="#166534" />
<text x="255" y="223" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Field 1</text>
<rect x="310" y="190" width="110" height="56" fill="#dcfce7" stroke="#166534" />
<text x="365" y="223" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Field 2</text>
<rect x="420" y="190" width="110" height="56" fill="#dcfce7" stroke="#166534" />
<text x="475" y="223" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Field 3</text>
<rect x="530" y="190" width="60" height="56" fill="#f3f4f6" stroke="#374151" />
<text x="560" y="223" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">...</text>
<rect x="590" y="190" width="110" height="56" fill="#dcfce7" stroke="#166534" />
<text x="645" y="223" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Field n</text>

<text x="30" y="272" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Dashed outlines mark optional elements. Which ones appear is controlled by flag bits in the header.</text>

<text x="30" y="290" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Field encoding is Variant, DataValue, or RawData (fixed layout, no per-field type information).</text>

</svg>

#### NetworkMessage Elements

| Element | Purpose | Notes |
| --- | --- | --- |
| UADPVersion and UADPFlags | Version and "which optional headers are present" bits | First byte; extended flag bytes follow when needed |
| PublisherId | Identifies the publisher | Type selected by extended flags |
| DataSetClassId | Identifies a DataSet class (GUID) | Optional |
| GroupHeader | WriterGroupId, GroupVersion, NetworkMessageNumber, SequenceNumber | Each element individually optional |
| PayloadHeader | Count of DataSetMessages and their DataSetWriterIds | Required to demultiplex several messages |
| Timestamp / PicoSeconds | Publisher time | Optional; meaningful only with synchronized clocks |
| PromotedFields | Selected fields placed in the header | Allows broker or filter use without decoding the payload |
| SecurityHeader | Signing and encryption flags, SecurityTokenId, message nonce | Present when security is enabled |
| Payload | DataSetMessages, plus sizes if more than one |  |
| SecurityFooter / Signature | Message signature (and optional footer) | Signature size depends on the security policy |

A NetworkMessage may also carry a *discovery request* or *discovery response* (a different message type), and large DataSetMessages may be split into *chunk* messages. Chunking support is optional and implementation-dependent.

#### DataSetMessage Header Elements

The header holds a validity bit, the **field encoding** (Variant, RawData, or DataValue), and flags that enable the following optional elements: SequenceNumber, Status, ConfigurationVersion (major and minor), Timestamp, PicoSeconds, and the message type (key frame, delta frame, event, keep-alive). The exact bit assignments should be verified against the Part 14 version you implement.

#### Field Encodings

| Encoding | Description | Trade-off |
| --- | --- | --- |
| **Variant** | Each field is a full Variant with type tag | Self-describing; larger; variable size for strings and arrays |
| **DataValue** | Variant plus status code and timestamps (optional parts) | Carries quality and time per field; largest |
| **RawData** | Fields are packed back-to-back using only the metadata for the layout | Smallest; fixed offsets possible; required for deterministic, fixed-layout streams |

RawData requires both sides to hold identical DataSetMetaData. A mismatch in field order or type decodes silently to wrong values unless the configuration version is checked, so version checking is essential.

#### Message Size Estimate

**Example:** a compact configuration with one DataSetMessage carrying ten 32-bit floats (REAL) using RawData:

| Element | Bytes |
| --- | --- |
| UADP flags + extended flags + PublisherId (UInt16) | 4 |
| Group header (flags, WriterGroupId UInt16, SequenceNumber UInt16) | 5 |
| Payload header (count, one DataSetWriterId UInt16) | 3 |
| DataSetMessage header (flags, SequenceNumber UInt16) | 3 |
| Ten REAL fields | 40 |
| **NetworkMessage total** | **55** |

Over UDP/IPv4 with a VLAN tag, the Ethernet payload is $20 + 8 + 55 = 83$ B. The wire cost is $83 + 42 = 125$ B, where 42 B is the sum of the Ethernet header (14), VLAN tag (4), FCS (4), preamble/SFD (8), and inter-frame gap (12). That is 1000 bits per message. At a 1 ms publishing interval the bitrate is:

$$B = \frac{8\,S_{wire}}{T_{pub}} = \frac{1000\ \text{bit}}{1\ \text{ms}} = 1\ \text{Mbit/s}$$

Enabling security adds a security header and a signature. As a rough figure [Inference], about 14 B of header plus a 32 B HMAC-SHA256 signature adds roughly 46 B per NetworkMessage.

### JSON Mapping and MQTT

The JSON mapping targets IT-oriented and cloud consumers. The NetworkMessage is a JSON object, and DataSetMessages are objects in a `Messages` array.

**Example:** a `ua-data` message (illustrative; field set depends on the configured content mask):

```json
{
  "MessageId": "6b0f6f0e-0a52-4f3c-9d51-3d9f0a1d3a11",
  "MessageType": "ua-data",
  "PublisherId": "PLC01",
  "Messages": [
    {
      "DataSetWriterId": 1,
      "SequenceNumber": 4211,
      "MetaDataVersion": { "MajorVersion": 1, "MinorVersion": 3 },
      "Timestamp": "2026-11-15T10:00:00.250Z",
      "Status": 0,
      "Payload": {
        "Temperature": 23.7,
        "Running": true,
        "Speed": 1480.0
      }
    }
  ]
}
```

| JSON Message Type | Purpose |
| --- | --- |
| `ua-data` | DataSetMessages with values |
| `ua-metadata` | DataSetMetaData for a writer (often published as a *retained* message) |
| `ua-status` | Publisher status (online or offline), often combined with the MQTT last-will mechanism |
| `ua-keepalive` | Keep-alive |
| `ua-connection` / `ua-action` | Added in later versions for connection and action messaging [Unverified] |

**MQTT topic layout:** a topic prefix is configured by the user. Part 14 defines a recommended structure that combines the encoding, message type, PublisherId, WriterGroup, and DataSetWriter (for example `<prefix>/json/data/<PublisherId>/<WriterGroup>/<DataSetWriter>`), but the exact default layout varies between specification versions [Unverified]. Set queue and topic names explicitly in the writer-group and writer transport settings, and document them.

**Delivery guarantees:** the broker transport settings request one of *BestEffort*, *AtLeastOnce*, *AtMostOnce*, or *ExactlyOnce*, which map to MQTT QoS levels 0, 1, and 2. Higher QoS adds acknowledgement overhead and latency and can cause redelivery, so subscribers should treat the DataSetMessage SequenceNumber as the deduplication key.

#### Example: Python MQTT Subscriber for JSON PubSub

**Example**

```python
import json
import paho.mqtt.client as mqtt

BROKER = "broker.plant.local"
PORT = 8883
TOPIC = "plant/line1/json/data/#"


def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        print("Connect failed:", reason_code)
        return
    client.subscribe(TOPIC, qos=1)
    print("Subscribed to", TOPIC)


def on_message(client, userdata, msg):
    try:
        network_msg = json.loads(msg.payload)
    except json.JSONDecodeError:
        print("Ignoring non-JSON payload on", msg.topic)
        return

    if network_msg.get("MessageType") != "ua-data":
        return

    publisher = network_msg.get("PublisherId")
    for ds_msg in network_msg.get("Messages", []):
        writer = ds_msg.get("DataSetWriterId")
        seq = ds_msg.get("SequenceNumber")
        payload = ds_msg.get("Payload", {})
        print(f"{publisher}/writer {writer} seq {seq}: {payload}")


client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="historian01")
client.tls_set(ca_certs="ca.pem", certfile="client.pem", keyfile="client.key")
client.on_connect = on_connect
client.on_message = on_message
client.connect(BROKER, PORT, keepalive=30)
client.loop_forever()
```

**Output** (illustrative):

```text
Subscribed to plant/line1/json/data/#
PLC01/writer 1 seq 4211: {'Temperature': 23.7, 'Running': True, 'Speed': 1480.0}
PLC01/writer 1 seq 4212: {'Temperature': 23.8, 'Running': True, 'Speed': 1481.5}
```

Library APIs and defaults differ between versions. Check the documentation for the version you install.

### Discovery and Metadata

Subscribers need DataSetMetaData to decode messages, especially with RawData. There are several ways to get it:

| Method | Description |
| --- | --- |
| **Offline configuration** | Metadata is configured identically on both sides from an engineering tool or a configuration file. Most common in deterministic systems. |
| **Client/Server read** | A subscriber reads the PubSub configuration or DataSetMetaData from the publisher's address space. |
| **Discovery messages** | A subscriber sends a *DataSetMetaData discovery request* NetworkMessage (UADP), and the publisher answers with a *discovery response*. Publishers may also announce periodically. |
| **Retained broker message** | Metadata published as a retained MQTT message, so any new subscriber receives it immediately. |

The **ConfigurationVersion** (major and minor) increases when the DataSet layout changes. A major change breaks compatibility, so a subscriber must stop decoding until it has the new metadata.

### PubSub Configuration

#### Configuration Paths

| Path | Description |
| --- | --- |
| **Engineering tool** | The PLC vendor's tool defines connections, groups, writers, and readers and downloads them to the PLC |
| **Information model methods** | The PubSub object in the server's address space (for example `AddConnection`, `AddWriterGroup`, `AddDataSetWriter`, `AddPublishedDataItems`, `AddReaderGroup`, `AddDataSetReader`) allows runtime configuration over Client/Server |
| **Configuration file** | A binary configuration file (a PubSub configuration data type) uploaded or downloaded via the server's file transfer mechanism |
| **Application code or SDK** | Libraries such as open62541 expose a configuration API |

The ID-reservation mechanism (`ReserveIds`) lets configuration tools obtain unique WriterGroupIds and DataSetWriterIds from a publisher so independently engineered streams do not collide.

#### Typical PLC Configuration Checklist

**Publisher:**

1. Enable the PubSub (or UAFX) function on the controller. Check licensing and firmware support.
2. Create a PubSubConnection: transport profile, address (multicast group, MAC, or broker URL), and PublisherId.
3. Define a PublishedDataSet from PLC variables or a structure. Prefer a structure or a single global variable list so the snapshot is consistent.
4. Create a WriterGroup: WriterGroupId, publishing interval, encoding, priority/DSCP/PCP, and security group.
5. Add a DataSetWriter: DataSetWriterId, key-frame count, field encoding, and content mask.
6. Align the publishing interval with an integer multiple of the PLC task cycle, and choose the offset within the cycle.
7. Download and enable, then verify state *Operational*.

**Subscriber:**

1. Create the PubSubConnection with the same transport profile and address.
2. Create a ReaderGroup and, if needed, the same security group.
3. Create a DataSetReader with PublisherId, WriterGroupId, DataSetWriterId, the DataSetMetaData, and a receive timeout.
4. Map each received field to a PLC variable. Define behaviour on timeout (freeze, substitute, or fault).
5. Verify the reader reaches *Operational* and sequence numbers advance.

#### Example: Data Consistency and Timeout Handling in IEC 61131-3

The PLC program must treat subscribed data as potentially stale. This vendor-neutral Structured Text function block checks a producer-incremented counter once per task cycle, counts lost updates, and invalidates data after too many silent cycles.

**Example**

```iecst
TYPE ST_AxisCmd :
STRUCT
    TargetPosition : LREAL;
    TargetVelocity : REAL;
    Enable         : BOOL;
    CmdCounter     : UINT;   // incremented by the producer once per publish
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_SubscribedDataGuard
VAR_INPUT
    Cmd             : ST_AxisCmd;   // bound to the SubscribedDataSet variables
    MaxMissedCycles : UINT := 3;
END_VAR
VAR_OUTPUT
    Valid           : BOOL;
    LostCount       : UDINT;
END_VAR
VAR
    LastCounter     : UINT;
    StaleCycles     : UINT;
    Delta           : UINT;
    FirstScan       : BOOL := TRUE;
END_VAR

// Call exactly once per task cycle
IF FirstScan THEN
    LastCounter := Cmd.CmdCounter;
    FirstScan   := FALSE;
END_IF

// Difference modulo 65536
Delta := DINT_TO_UINT(MOD(UINT_TO_DINT(Cmd.CmdCounter) - UINT_TO_DINT(LastCounter) + 65536, 65536));

IF Delta = 0 THEN
    IF StaleCycles < 65535 THEN
        StaleCycles := StaleCycles + 1;
    END_IF
ELSE
    IF Delta > 1 THEN
        LostCount := LostCount + UINT_TO_UDINT(Delta - 1);
    END_IF
    StaleCycles := 0;
    LastCounter := Cmd.CmdCounter;
END_IF

Valid := StaleCycles < MaxMissedCycles;
END_FUNCTION_BLOCK
```

The counter is application-level. It is independent of the PubSub SequenceNumber, which many PLC runtimes do not expose to the program. If the publisher and subscriber tasks run at different rates, `Delta = 0` is normal and `MaxMissedCycles` must be scaled accordingly.

#### Example: Publisher Using open62541 (C)

The API is version-dependent. This outline follows the 1.3-style API. The 1.4 line reorganized PubSub, and the enabling call and transport-layer registration differ.

**Example**

```c
#include <open62541/server.h>
#include <open62541/server_config_default.h>
#include <open62541/plugin/log_stdout.h>
#include <signal.h>

static UA_NodeId connectionIdent, publishedDataSetIdent, writerGroupIdent;
static volatile UA_Boolean running = true;
static void stopHandler(int sig) { running = false; }

int main(void) {
    signal(SIGINT, stopHandler);
    UA_Server *server = UA_Server_new();
    UA_ServerConfig *config = UA_Server_getConfig(server);
    UA_ServerConfig_setDefault(config);
    /* 1.3: register the UDP multicast transport layer
       UA_ServerConfig_addPubSubTransportLayer(config, UA_PubSubTransportLayerUDPMP()); */

    /* PubSubConnection: UDP multicast, UADP */
    UA_PubSubConnectionConfig connCfg;
    memset(&connCfg, 0, sizeof(connCfg));
    connCfg.name = UA_STRING("UDP-UADP Connection");
    connCfg.transportProfileUri =
        UA_STRING("http://opcfoundation.org/UA-Profile/Transport/pubsub-udp-uadp");
    connCfg.enabled = UA_TRUE;
    UA_NetworkAddressUrlDataType url = {UA_STRING_NULL, UA_STRING("opc.udp://239.0.0.22:4840/")};
    UA_Variant_setScalar(&connCfg.address, &url,
                         &UA_TYPES[UA_TYPES_NETWORKADDRESSURLDATATYPE]);
    connCfg.publisherIdType = UA_PUBLISHERIDTYPE_UINT16;
    connCfg.publisherId.uint16 = 2234;
    UA_Server_addPubSubConnection(server, &connCfg, &connectionIdent);

    /* PublishedDataSet with one field: the server's current time */
    UA_PublishedDataSetConfig pdsCfg;
    memset(&pdsCfg, 0, sizeof(pdsCfg));
    pdsCfg.publishedDataSetType = UA_PUBSUB_DATASET_PUBLISHEDITEMS;
    pdsCfg.name = UA_STRING("Demo PDS");
    UA_Server_addPublishedDataSet(server, &pdsCfg, &publishedDataSetIdent);

    UA_DataSetFieldConfig fieldCfg;
    memset(&fieldCfg, 0, sizeof(fieldCfg));
    fieldCfg.dataSetFieldType = UA_PUBSUB_DATASETFIELD_VARIABLE;
    fieldCfg.field.variable.fieldNameAlias = UA_STRING("ServerTime");
    fieldCfg.field.variable.publishParameters.publishedVariable =
        UA_NODEID_NUMERIC(0, UA_NS0ID_SERVER_SERVERSTATUS_CURRENTTIME);
    fieldCfg.field.variable.publishParameters.attributeId = UA_ATTRIBUTEID_VALUE;
    UA_NodeId fieldIdent;
    UA_Server_addDataSetField(server, publishedDataSetIdent, &fieldCfg, &fieldIdent);

    /* WriterGroup: 100 ms interval, UADP encoding */
    UA_WriterGroupConfig wgCfg;
    memset(&wgCfg, 0, sizeof(wgCfg));
    wgCfg.name = UA_STRING("Demo WriterGroup");
    wgCfg.publishingInterval = 100;
    wgCfg.enabled = UA_FALSE;
    wgCfg.writerGroupId = 100;
    wgCfg.encodingMimeType = UA_PUBSUB_ENCODING_UADP;
    UA_Server_addWriterGroup(server, connectionIdent, &wgCfg, &writerGroupIdent);

    /* DataSetWriter: key frame every 10 messages */
    UA_DataSetWriterConfig dswCfg;
    memset(&dswCfg, 0, sizeof(dswCfg));
    dswCfg.name = UA_STRING("Demo DataSetWriter");
    dswCfg.dataSetWriterId = 62541;
    dswCfg.keyFrameCount = 10;
    UA_NodeId writerIdent;
    UA_Server_addDataSetWriter(server, writerGroupIdent, publishedDataSetIdent,
                               &dswCfg, &writerIdent);

    /* 1.3: UA_Server_setWriterGroupOperational(server, writerGroupIdent);
       1.4: UA_Server_enableWriterGroup(server, writerGroupIdent); */

    UA_Server_run(server, &running);
    UA_Server_delete(server);
    return 0;
}
```

A UADP multicast stream with this configuration should be visible in Wireshark (display filter `opcua` or `udp.port == 4840`) and decodable as an OPC UA PubSub NetworkMessage.

### PubSub Security

**UADP message security** is message-level and uses symmetric keys shared by a group, so it works for broker-less multicast where no per-peer session exists.

| Element | Description |
| --- | --- |
| **SecurityMode** | `None`, `Sign`, or `SignAndEncrypt`, set per WriterGroup and ReaderGroup |
| **Security policy** | PubSub-specific policies such as `PubSub-Aes128-CTR` and `PubSub-Aes256-CTR` (AES in counter mode for encryption, HMAC-SHA256 for signing) |
| **SecurityGroup** | A named group; all publishers and subscribers in the group use the same keys |
| **Security Key Service (SKS)** | A server that holds the group keys and distributes them over an authenticated, encrypted Client/Server session |
| **SecurityTokenId** | Identifies the current key set; carried in the message security header |
| **Key lifetime and rotation** | Keys are rotated every *KeyLifetime*. Publishers and subscribers pre-fetch future keys so rotation does not cause a gap |
| **Message nonce** | Combines a random part and a sequence-based part so a key and nonce pair is never reused |

```mermaid
sequenceDiagram
    participant P as Publisher
    participant SKS as Security Key Service
    participant S as Subscriber
    P->>SKS: Client/Server session, then GetSecurityKeys(SecurityGroupId, StartingTokenId, RequestedKeyCount)
    SKS-->>P: SecurityPolicyUri, FirstTokenId, Keys, TimeToNextKey, KeyLifetime
    S->>SKS: Client/Server session, then GetSecurityKeys(same SecurityGroupId)
    SKS-->>S: Same keys for the group
    P->>S: Signed and encrypted NetworkMessage (SecurityTokenId = current)
    Note over P,S: When KeyLifetime elapses, both sides switch to the next pre-fetched key
    P->>S: NetworkMessage (SecurityTokenId = next)
```

**Operational notes:**

- Access to `GetSecurityKeys` must be restricted by role so only authorized publishers and subscribers receive group keys.
- All participants need accurate clocks. Key validity windows and token timing assume synchronized time.
- Message-level security is defined for UADP. For JSON over MQTT or AMQP, security normally relies on transport security (TLS), broker authentication and ACLs, and topic permissions [Unverified for the latest specification version].
- A compromised member of a security group can forge or read all traffic of the group. Use small groups, short key lifetimes, and per-zone groups.
- Signing is the minimum for control data. Encrypt when confidentiality matters, noting the extra CPU cost on small controllers.

### Time-Sensitive Networking Fundamentals

TSN is a toolbox rather than a single protocol. Each standard addresses one need, and a deployment selects a subset, typically defined by an industry profile.

| Standard | Name | Function | Role for PubSub |
| --- | --- | --- | --- |
| **IEEE 802.1AS** | Timing and Synchronization (gPTP) | Network-wide clock synchronization, sub-microsecond targets | Common time base for schedules and timestamps |
| **IEEE 802.1Qbv** | Enhancements for Scheduled Traffic (time-aware shaper) | Gate control lists open and close queues at scheduled times | Reserves exclusive windows for cyclic streams |
| **IEEE 802.1Qbu / 802.3br** | Frame Preemption | Express frames interrupt preemptable frames | Cuts blocking by large best-effort frames |
| **IEEE 802.1Qav** | Credit-Based Shaper | Bandwidth-limited shaping for AV-type streams | Soft-real-time streams |
| **IEEE 802.1Qci** | Per-Stream Filtering and Policing | Drops or limits frames that violate stream contracts | Protects the schedule from faulty talkers |
| **IEEE 802.1CB** | Frame Replication and Elimination for Reliability (FRER) | Sends duplicates over disjoint paths, eliminates at the receiver | Seamless redundancy |
| **IEEE 802.1Qcc** | Stream Reservation Protocol Enhancements and Performance Improvements | Configuration models, user-to-network interface (UNI), CUC and CNC roles | Automated stream setup |
| **IEEE 802.1Qcr** | Asynchronous Traffic Shaping | Per-stream shaping without clock synchronization | Bounded latency for non-scheduled traffic |
| **IEC/IEEE 60802** | TSN Profile for Industrial Automation | Selects and constrains TSN options for factory automation | Interoperable industrial TSN network [Unverified current publication status] |

#### Clock Synchronization (gPTP)

IEEE 802.1AS (gPTP) elects a grandmaster and distributes time hop by hop using peer-to-peer delay measurement. Every bridge acts as a transparent-style relay and corrects for its own residence time. The profile uses Layer 2 transport and a default Sync interval of 125 ms.

The link propagation delay is measured with a Pdelay exchange. With $t_1$ the transmit time of the request at the initiator, $t_2$ its arrival at the responder, $t_3$ the response transmit time, and $t_4$ the response arrival at the initiator, and assuming a symmetric link:

$$d = \frac{(t_4 - t_1) - (t_3 - t_2)}{2}$$

Hardware timestamping in the NIC and switch PHY or MAC is needed for sub-microsecond accuracy. Software-only timestamping typically degrades accuracy considerably [Inference].

#### Time-Aware Shaper (IEEE 802.1Qbv)

Each egress port has a *gate* per traffic class queue. A **gate control list** (GCL) repeats with a cycle time $T_c$ and opens or closes gates at defined offsets. A frame from a queue may only start transmission when its gate is open and the remaining open time is enough for the whole frame (the guard-band rule), unless preemption is used.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="100%" role="img" aria-labelledby="tas-title">
<title id="tas-title">Time-Aware Shaper Cycle, 1 ms Example (svg_diagram)</title>
<rect width="780" height="330" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Time-Aware Shaper Cycle, 1 ms Example (svg_diagram)</text>
<line x1="60" y1="66" x2="720" y2="66" stroke="#333333" stroke-width="1.5" />
<line x1="60" y1="60" x2="60" y2="72" stroke="#333333" />
<line x1="192" y1="60" x2="192" y2="72" stroke="#333333" />
<line x1="639" y1="60" x2="639" y2="72" stroke="#333333" />
<line x1="720" y1="60" x2="720" y2="72" stroke="#333333" />
<text x="60" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">0 µs</text>
<text x="192" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">200 µs</text>
<text x="639" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">877 µs</text>
<text x="720" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">1000 µs</text>
<line x1="192" y1="72" x2="192" y2="260" stroke="#999999" stroke-dasharray="3,3" />
<line x1="639" y1="72" x2="639" y2="260" stroke="#999999" stroke-dasharray="3,3" />

<text x="60" y="100" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#1a1a1a`">Gate: scheduled traffic class (PubSub stream)</text>

<rect x="60" y="108" width="132" height="34" fill="`#dcfce7`" stroke="`#166534`" />

<text x="126" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Open</text>

<rect x="192" y="108" width="528" height="34" fill="`#f3f4f6`" stroke="`#374151`" />

<text x="456" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Closed</text>

<text x="60" y="164" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#1a1a1a`">Gates: best-effort traffic classes</text>

<rect x="60" y="172" width="132" height="34" fill="`#f3f4f6`" stroke="`#374151`" />

<text x="126" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Closed</text>

<rect x="192" y="172" width="447" height="34" fill="`#dbeafe`" stroke="`#1e40af`" />

<text x="415" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Open (677 µs)</text>

<rect x="639" y="172" width="81" height="34" fill="`#fef3c7`" stroke="`#92400e`" />

<text x="679" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Closed</text>

<text x="60" y="228" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#1a1a1a`">Resulting use of the link</text>

<rect x="60" y="236" width="132" height="34" fill="`#dcfce7`" stroke="`#166534`" />

<text x="126" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">20 stream frames</text>

<rect x="192" y="236" width="447" height="34" fill="`#dbeafe`" stroke="`#1e40af`" />

<text x="415" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Best-effort frames</text>

<rect x="639" y="236" width="81" height="34" fill="`#fef3c7`" stroke="`#92400e`" />

<text x="679" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Guard band</text>

<text x="60" y="296" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">100 Mbit/s link, 20 scheduled frames of 10 µs each, guard band equal to one maximum-size frame (123.36 µs).</text>

<text x="60" y="314" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">The guard band keeps a late best-effort frame from delaying the next cycle's scheduled window.</text>

</svg>

#### Frame Preemption

With IEEE 802.1Qbu and 802.3br, frames in the *express* MAC can interrupt frames in the *preemptable* MAC at fragment boundaries. The interrupted frame resumes afterwards. This replaces the long guard band with a much shorter blocking time. Both link partners must support and negotiate preemption, and the preemptable traffic classes must be configured.

#### Per-Stream Filtering and Policing (IEEE 802.1Qci)

A stream filter identifies frames by stream ID (destination MAC, VLAN, and optionally priority), checks them against a gate schedule, a maximum frame size, and a meter, and drops violating frames. This protects scheduled windows and other streams from a faulty or compromised talker.

#### Frame Replication and Elimination (IEEE 802.1CB)

FRER sends sequence-numbered copies of a frame along disjoint paths and removes duplicates at the receiver, giving seamless redundancy without switchover time. It is typically used on ring topologies. Its use must be planned together with the schedule, because it doubles the load on the redundant paths.

#### Configuration Models (IEEE 802.1Qcc)

| Model | Description | Typical Use |
| --- | --- | --- |
| **Fully centralized** | A *Centralized User Configuration* (CUC) collects end-station requirements, and a *Centralized Network Configuration* (CNC) computes paths and schedules and configures bridges | Industrial automation; the model usually assumed with OPC UA FX |
| **Centralized network / distributed user** | A CNC exists, but end stations signal requirements directly | Mixed environments |
| **Fully distributed** | End stations and bridges use a reservation protocol (SRP) | Audio/video bridging; limited for scheduled traffic |

In TSN terminology, a PubSub **publisher is a Talker** and a **subscriber is a Listener**.

```mermaid
sequenceDiagram
    participant T as Talker (publisher PLC)
    participant L as Listener (subscriber PLC)
    participant CUC as CUC
    participant CNC as CNC
    participant B as TSN bridges
    T->>CUC: Stream requirements (interval, frame size, latency)
    L->>CUC: Listener requirements for the stream
    CUC->>CNC: Join request with talker, listeners, traffic specification
    CNC->>B: Read topology and capabilities (NETCONF and YANG)
    CNC->>CNC: Compute paths and gate schedules
    CNC->>B: Configure gate control lists, stream filters, VLAN and priority
    CNC-->>CUC: Status, stream ID, VLAN, PCP, transmit offset
    CUC-->>T: Transmission parameters
    CUC-->>L: Reception parameters
    T->>L: Scheduled NetworkMessages every cycle
```

The 802.1Qcc user-to-network interface describes each stream with:

- A *traffic specification*: interval, maximum frames per interval, maximum frame size, and an optional transmit-offset window for time-aware talkers
- *User-to-network requirements*: maximum end-to-end latency and the number of redundant trees (for FRER)

### TSN Timing and Bandwidth Calculations

**Frame transmission time.** For a VLAN-tagged frame with Ethernet payload $L$ bytes (at least 42 B after padding) on a link of rate $R$ bit/s:

$$t_{tx} = \frac{8\,(L + 14 + 4 + 4 + 8 + 12)}{R}$$

**Example:** the 83 B Ethernet payload from the earlier size estimate gives a 125 B wire frame:

$$t_{tx}(100\ \text{Mbit/s}) = \frac{1000}{10^8} = 10\ \mu s \qquad t_{tx}(1\ \text{Gbit/s}) = \frac{1000}{10^9} = 1\ \mu s$$

**Maximum interfering frame.** A 1500 B payload frame occupies 1542 B on the wire, or 12 336 bits. Its transmission time, which is the guard band needed without preemption, is:

$$t_{guard}(100\ \text{Mbit/s}) = 123.36\ \mu s \qquad t_{guard}(1\ \text{Gbit/s}) = 12.336\ \mu s$$

With preemption, the blocking time shrinks to roughly the time of a minimum-size fragment plus overhead, on the order of a few to ten microseconds at 100 Mbit/s [Inference]. Check the vendor's documented preemption parameters.

**Cycle budget.** For $n$ scheduled frames on one egress port, the scheduled window and total reserved time are:

$$t_{win} = \sum_{i=1}^{n} t_{tx,i} \qquad T_c \ge t_{win} + t_{guard} + t_{BE,min}$$

**Example:** 20 scheduled frames at 100 Mbit/s with a 1 ms cycle:

$$t_{win} = 20 \times 10\ \mu s = 200\ \mu s \qquad U_{sched} = \frac{200}{1000} = 20\ \%$$



$$t_{BE} = 1000 - 200 - 123.36 = 676.64\ \mu s$$

**End-to-end latency.** For a frame crossing $n$ bridges (so $n+1$ links) with scheduled windows aligned along the path, the worst case is roughly:

$$D \approx \sum_{k=1}^{n+1} t_{tx,k} + \sum_{j=1}^{n} t_{br,j} + \sum_{k=1}^{n+1} t_{prop,k} + t_{queue}$$

where $t_{br}$ is the bridge residence time and $t_{queue}$ is queueing delay (near zero when windows are aligned, and larger when not). Propagation in copper is about 5 ns per metre.

**Illustrative numbers [Inference]:** with three bridges, four 100 Mbit/s links, $t_{tx} = 10\ \mu s$ per link, an assumed $t_{br} = 5\ \mu s$ per bridge, and 100 m per link ($0.5\ \mu s$ each):

$$D \approx 4 \times 10 + 3 \times 5 + 4 \times 0.5 = 57\ \mu s$$

Real figures depend on switch hardware and schedule alignment, so use values from vendor datasheets or measurements.

**Scaling comparison.** If $N_c$ clients each need a stream of rate $B_p$ from one server, unicast Client/Server load on the server link is about $N_c B_p$ (reduced where subscriptions send only changes), while one multicast PubSub stream is $B_p$. With 10 consumers and a 1 Mbit/s stream, that is 10 Mbit/s versus 1 Mbit/s.

### Mapping PubSub onto TSN

#### Requirements for a Deterministic Stream

| Requirement | How it is met |
| --- | --- |
| Cyclic, fixed-rate publishing | Publishing interval fixed; the publisher is triggered by a timer synchronized to network time |
| Fixed message size and layout | RawData encoding, key frames only, fixed-layout header configuration, no variable-length fields |
| No fragmentation | NetworkMessage plus headers fits in one Ethernet frame |
| Synchronized clocks | gPTP time on the publisher, subscriber, and all bridges |
| Reserved bandwidth and window | Gate schedule from the CNC or manual configuration; stream filter (802.1Qci) as protection |
| Priority marking | VLAN tag with the PCP mapped to the scheduled traffic class |
| Subscriber cycle alignment | Receive window and processing aligned to the publishing offset |
| Loss and timeout handling | Sequence numbers, receive timeout, defined substitute values |

Part 14 provides several mechanisms for this: a fixed-layout header (selected through a `HeaderLayoutUri` on the WriterGroup, with URI strings that should be verified for your version), a publishing offset within the cycle, a priority setting on the WriterGroup, QoS categories on datagram transports, and RawData field encoding. Implementations may offer *real-time levels* that restrict dynamic behaviour (for example, direct value access and fixed-size buffers) in return for predictable execution time. Names and capabilities vary between stacks and versions [Unverified].

#### Ethernet Addressing and VLAN

The `opc.eth` address URL can name the destination MAC and optionally the VLAN ID and priority, for example `opc.eth://01-00-5E-7F-00-16:100.7` for VLAN 100 and PCP 7 (illustrative). For UDP/IP streams, the priority is taken from the socket or QoS setting (PCP on the VLAN tag and DSCP in the IP header), and the egress queue mapping must match the TSN schedule.

#### Talker and Listener Behaviour on a PLC

- The publisher assembles the DataSet from a consistent snapshot of PLC variables, typically at the end of the control task, and releases the frame at its scheduled transmit offset.
- The subscriber's receive handling should be fast and bounded. It copies values into process-image variables at a defined point in the task cycle so that program logic sees consistent data.
- Publisher and subscriber task cycles should be integer multiples of one another, or phase-locked to network time, to avoid beat-frequency jitter in the age of the data.

**Age of data** seen by the consumer is the sum of publisher sampling delay, publishing offset, network latency $D$, and subscriber waiting time until the next task cycle:

$$A_{max} \approx T_{sample} + t_{offset} + D + T_{cons}$$

For a 1 ms producer cycle and a 1 ms consumer cycle with $D = 57\ \mu s$, the worst-case age is about 2 ms [Inference], so control loops closed across the network must tolerate that dead time.

### OPC UA FX

**OPC UA FX (Field eXchange)** extends OPC UA to the field level. It was developed by the OPC Foundation's Field Level Communications (FLC) Initiative together with automation vendors. The first release covers controller-to-controller communication. Part 80 gives an overview and the basic concepts, Part 82 describes networking services such as topology discovery and time synchronization, and Part 84 defines the Controller Profile with the conformance requirements. This release is the foundation for later extensions covering controller-to-device and device-to-device use cases, and application profiles for motion control devices, field instruments, and I/O peripherals. Other parts of the series may exist or be in progress, and their numbers and status should be checked in the current catalog [Unverified]. [opcfoundation](https://opcconnect.opcfoundation.org/?p=3956)[opcfoundation](https://opcconnect.opcfoundation.org/?p=3956)

**How FX uses PubSub and TSN:**

- Controllers share process data through UAFX Connections and PubSub mechanisms, running UDP/IP over wired Ethernet, Ethernet TSN, and 5G wireless links. [arcweb](https://www.arcweb.com/blog/opc-ua-field-exchange-uafx-specifications-released-opc-foundation)
- Controllers and field devices use OPC UA PubSub with UDP and UADP for the cyclic data exchange. [computer-automation](https://www.computer-automation.de/vernetzung/opc-ua-von-der-cloud-bis-zum-sensor.htm)
- Client/Server is used to establish and manage connections: a *Connection Manager* configures publisher and subscriber ends, and then the cyclic PubSub exchange starts.
- Each UAFX connection can be authenticated, and optionally encrypted, with the standard OPC UA security mechanisms of Client/Server and PubSub. [computer-automation](https://www.computer-automation.de/vernetzung/opc-ua-von-der-cloud-bis-zum-sensor.htm)
- Data classes include real-time cyclic data, on-demand data, and safety data (via OPC UA Safety, OPC 10000-15, as a black-channel protocol) [Unverified for your target profile].
- The OPC Foundation and FieldComm Group are jointly defining an instrumentation device profile that uses PubSub and can be combined with UDP/IP and physical layers such as Ethernet-APL, including safety instrumentation and TSN-based deterministic exchange where appropriate. [opcfoundation](https://opcconnect.opcfoundation.org/?p=3931)

**Stack summary:**

| Layer | Technology |
| --- | --- |
| Configuration and connection management | OPC UA Client/Server (Connection Manager) |
| Cyclic data exchange | OPC UA PubSub, UADP over UDP/IP (or Layer 2) |
| Network services | Topology discovery and time synchronization (Part 82) |
| Real-time transport | Ethernet TSN where deterministic latency is required; standard Ethernet or 5G otherwise |
| Security | OPC UA application certificates and PubSub security groups |

Product availability, supported profiles, and interoperability test status differ between vendors. Marketing summaries of vendor support are not a substitute for conformance statements, so check product documentation and OPC Foundation certification listings.

### Host-Side TSN Example on Linux

Software-based publishers and gateways on Linux often use `linuxptp` and the kernel's `taprio` qdisc. Hardware support (hardware timestamping, offloaded gate scheduling) is NIC-dependent, and the following commands are illustrative.

**Example**

```bash
# 1. Synchronize the NIC's PTP hardware clock using the gPTP profile
sudo ptp4l -i eth0 -f /usr/share/doc/linuxptp/configs/gPTP.cfg -m &

# 2. Synchronize the system clock from the PHC (transportSpecific=1 selects gPTP)
sudo phc2sys -s eth0 -c CLOCK_REALTIME --transportSpecific=1 -w -m &

# 3. Create a VLAN interface and map socket priority 7 to PCP 7
sudo ip link add link eth0 name eth0.100 type vlan id 100 egress-qos-map 7:7
sudo ip link set eth0.100 up

# 4. Time-aware scheduling on eth0: 1 ms cycle, 200 us window for traffic class 0
#    (priority 7), 800 us for the best-effort traffic class 1
sudo tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 2 \
    map 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 \
    queues 1@0 1@1 \
    base-time 1000000000 \
    sched-entry S 01 200000 \
    sched-entry S 02 800000 \
    clockid CLOCK_TAI \
    flags 0x2
```

**Output** (illustrative synchronization log):

```text
ptp4l[512.3]: rms   38 max   71 freq +1203 +/-  25 delay   410 +/-   3
phc2sys[513.1]: CLOCK_REALTIME phc offset   -12 s2 freq  +5400 delay   901
```

Notes:

- `flags 0x2` requests full hardware offload of the gate schedule and fails on NICs without support. Software modes use other flags, with higher jitter.
- The base-time must be aligned to the synchronized TAI clock, and all bridges and end stations must agree on the cycle. Schedule offsets across devices must be computed, not guessed.
- The publisher process should set `SO_PRIORITY`, run with a real-time scheduling policy, and ideally use launch-time transmit (`SO_TXTIME`) to place frames at precise offsets [Unverified for your kernel and NIC].
- The wire timing of a general-purpose OS is bounded by scheduler latency, so measure with a hardware capture or a TSN analyzer.

### Design Patterns and Selection Guidance

| Requirement | Recommended Approach |
| --- | --- |
| Browsing, methods, engineering, diagnostics | Client/Server |
| Few consumers, modest rates, simple integration | Client/Server subscriptions |
| Many consumers of the same data, plant network | PubSub over UDP multicast with security |
| Cloud, historian, or analytics integration across zones | PubSub over MQTT (JSON or UADP) through a broker, with TLS |
| Cyclic controller-to-controller exchange with bounded latency | PubSub over TSN, or OPC UA FX where both controllers support it |
| Sub-100 µs motion synchronization | A dedicated deterministic fieldbus or specialized TSN motion profile [Inference] |
| Safety data | OPC UA Safety, or an established safety protocol, as a black channel over the same network |

**Common architectures:**

- **Flat cell network:** controllers in a single TSN domain exchange FX/PubSub streams; an edge gateway subscribes and forwards to MQTT.
- **Zoned architecture:** deterministic traffic stays inside a cell (VLAN and TSN schedule). A gateway re-publishes selected data across a firewall to higher levels using brokered PubSub or Client/Server, in line with IEC 62443 zone and conduit practice.
- **Brokered telemetry:** PLCs publish JSON to a local broker, which bridges to a cloud broker; metadata is retained for late joiners.

### Sizing and Performance Checklist

- Compute wire size per stream including all headers, then the bitrate $B = 8 S_{wire}/T_{pub}$, then the sum over streams per link and per direction.
- Keep the scheduled load well below the link capacity, leaving room for gPTP, discovery, and best-effort traffic.
- Check the PLC's documented maxima for connections, groups, writers, readers, fields per DataSet, and minimum publishing interval.
- Confirm the NetworkMessage fits in one frame (or that chunking is supported on both ends).
- Verify hardware timestamping and gate scheduling capability on every NIC and switch in the path.
- Plan the topology depth, since each hop adds residence time and a possible misalignment of windows.
- Budget CPU for encryption and signing on small controllers [Inference]. Measure with security enabled.
- Validate with a packet capture and a TSN analyzer that actual transmit times match the schedule.

### Security Hardening

- Enable `SignAndEncrypt` (or at least `Sign`) on PubSub groups, and disable `None` outside isolated labs.
- Restrict the SKS and its `GetSecurityKeys` method to authenticated, authorized applications, and protect it like a certificate authority.
- Use short key lifetimes and small security groups, and rotate keys when members leave a group.
- Segment with VLANs, restrict multicast groups per VLAN, and apply 802.1Qci stream filters so a rogue talker cannot disturb scheduled traffic.
- Protect gPTP. A hostile grandmaster or forged time messages can desynchronize the network, so use port roles, authenticated management, and physical port security [Inference].
- Secure the CUC and CNC and their management interfaces (NETCONF over SSH or TLS) because they control the schedule.
- On broker transports, require TLS, client authentication, topic-level authorization, and rate limits.
- Log rejected messages, key-fetch failures, sequence gaps, and timeouts to a central system.

### Troubleshooting

| Symptom | Likely Cause | Typical Fix |
| --- | --- | --- |
| Subscriber receives nothing | Wrong multicast group, VLAN, or port; IGMP snooping/querier missing; firewall blocking | Compare addresses; capture on both ports; enable the IGMP querier; check TTL |
| Packets arrive but are ignored | PublisherId, WriterGroupId, or DataSetWriterId mismatch | Align the reader filter with the writer configuration |
| Values wrong or shifted | RawData layout or metadata mismatch; ConfigurationVersion differs | Reload identical metadata on both sides; check the version |
| Reader goes to error or timeout | Publisher stopped, timeout too short, or jitter above budget | Check publisher state; increase `MessageReceiveTimeout`; analyse jitter |
| Sequence gaps | Packet loss, queue overflow, schedule overrun, or policing drops | Capture; check queue statistics and 802.1Qci counters; reduce load |
| Security errors or silent drops | Different security group, key not yet fetched, expired key, or clock offset | Verify SKS access and time sync; inspect SecurityTokenId in captures |
| Jitter higher than expected | Software timestamping, OS scheduling latency, or schedules not aligned across hops | Use hardware timestamping and offload; real-time scheduling; recompute the schedule |
| Large clock offsets | Wrong gPTP domain or profile, non-TSN bridge in the path, asymmetric links | Verify the grandmaster; check `ptp4l` offset and path delay; replace non-gPTP devices |
| Best-effort traffic starves | Scheduled window or guard band too large | Recompute the cycle budget; enable preemption |
| Broker subscriber lacks metadata | Metadata not retained, or topic mismatch | Publish metadata with the retain flag; verify topic filters |
| Duplicate messages on MQTT | QoS 1 redelivery | Deduplicate on the DataSetMessage SequenceNumber |
| UADP frame too big or fragmented | Too many fields in one NetworkMessage | Split into several writers or groups; reduce the field count; use chunking where supported |
| Stream rejected by CNC | Requirements exceed capacity, or a bridge lacks a needed feature | Reduce frame size or rate; use a different path; upgrade hardware |

### Best Practices

- Use Client/Server for configuration and diagnostics and PubSub for the data path, and keep both secured.
- Document every stream: PublisherId, WriterGroupId, DataSetWriterId, address, VLAN, PCP, interval, offset, metadata version, and security group.
- Use RawData, key frames only, and fixed layouts for deterministic streams, and Variant or JSON for flexible telemetry.
- Treat metadata versions as part of the interface contract and gate changes through change control.
- Align task cycles, publishing intervals, and schedule offsets, and measure age of data end to end.
- Define behaviour for stale data in the PLC program, including substitute values and fault reactions.
- Start with a single stream on an isolated test network, validate timing with captures, then add streams and traffic.
- Use certified or interoperability-tested products where possible, and confirm profile support (PubSub facets, FX profiles, TSN profile) rather than relying on feature names.
- Keep firmware of PLCs, NICs, and switches current under change control, since TSN and PubSub implementations are still maturing.

**Key Points**

- OPC UA PubSub (Part 14) distributes DataSets as NetworkMessages through UDP, Ethernet, MQTT, or AMQP without per-subscriber sessions. It uses UADP (binary) or JSON encodings.
- The entity chain is PublishedDataSet, DataSetWriter, WriterGroup, PubSubConnection on the publisher side, and PubSubConnection, ReaderGroup, DataSetReader, SubscribedDataSet on the subscriber side. Filtering uses PublisherId, WriterGroupId, and DataSetWriterId.
- RawData encoding, fixed layouts, and key frames give compact, predictable messages. Metadata and ConfigurationVersion must match exactly on both sides.
- UADP security uses group keys distributed by a Security Key Service over Client/Server. JSON over brokers relies on transport security and broker authorization.
- TSN provides the deterministic Ethernet service: gPTP (802.1AS) for time, the time-aware shaper (802.1Qbv) for scheduled windows, preemption (802.1Qbu), per-stream policing (802.1Qci), FRER (802.1CB), and centralized configuration (802.1Qcc).
- Key timing relations: $t_{tx} = 8(L+42)/R$, guard band equal to the maximum frame time without preemption, and $T_c \ge t_{win} + t_{guard} + t_{BE,min}$.
- OPC UA FX combines Client/Server connection management with PubSub data exchange over Ethernet, TSN, or 5G. Its first release targets controller-to-controller use, with device-level profiles to follow.
- Determinism depends on the whole chain: synchronized clocks, correct schedules, bounded end-station timing, and fixed-size messages. A TSN-capable switch alone does not guarantee it.
- Vendor feature support, limits, and configuration paths are version-dependent and must be verified for each product.

**Conclusion**

PubSub adds the scalable, many-to-many, and optionally deterministic data path that Client/Server lacks, and TSN supplies the network guarantees that make cyclic exchange between controllers predictable. A reliable deployment starts from the stream requirements (rate, size, latency, consumers), selects the transport (multicast UDP, Layer 2 TSN, or a broker), fixes the data layout and metadata, secures the group keys, and then validates timing on real hardware with captures and measurement. Done well, the same OPC UA information model serves configuration, diagnostics, cloud telemetry, and controller-to-controller exchange.

**Next Steps**

- Build a two-node lab (two PLCs, soft controllers, or Linux hosts) exchanging a UADP multicast stream, and decode it with Wireshark.
- Add security: set up an SKS, create a security group, and confirm signed and encrypted messages and key rotation.
- Configure a gPTP domain and a time-aware schedule on a TSN switch, then measure latency and jitter with and without competing best-effort load.
- Publish the same DataSet as JSON to an MQTT broker with retained metadata and consume it from a Python client.
- Review the OPC UA FX parts and the vendor conformance statements for the controllers you plan to use.

**Related Topics**

- OPC UA Part 14 PubSub Information Model and Configuration Methods
- UADP Binary Encoding and Fixed-Layout Streams
- OPC UA over MQTT and Broker Topology Design
- OPC UA Security Key Service and Group Key Management
- IEEE 802.1AS gPTP Profiles and Clock Hierarchy
- IEEE 802.1Qbv Gate Scheduling and Schedule Synthesis
- IEEE 802.1Qbu Frame Preemption and 802.1Qci Stream Policing
- IEEE 802.1CB FRER and Ring Redundancy
- IEEE 802.1Qcc CUC and CNC Architecture
- IEC/IEEE 60802 TSN Profile for Industrial Automation
- OPC UA FX Connection Manager and Controller Profile
- OPC UA Safety over PubSub
- Ethernet-APL and OPC UA for Process Instrumentation
- Real-Time Linux for Industrial Publishers (PREEMPT_RT, SO_TXTIME)
- IEC 62443 Zones and Conduits for Industrial Multicast Traffic
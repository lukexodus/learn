## MQTT and Sparkplug


### Overview

**MQTT** (Message Queuing Telemetry Transport) is a lightweight, broker-based publish/subscribe protocol that runs over TCP/IP (or TLS, WebSocket, and QUIC in some brokers). It is standardized by OASIS (MQTT 3.1.1, also ISO/IEC 20922, and MQTT 5.0). The protocol deliberately says nothing about topic naming, payload format, or device state semantics.

**Sparkplug** is an open specification, governed by the Eclipse Foundation, that sits on top of MQTT. It defines a fixed topic namespace, a binary Protobuf payload with typed metrics, and a birth/death lifecycle for stateful, interoperable industrial data. Sparkplug 3.0 was published by the Eclipse Foundation and standardized as ISO/IEC 20237:2023. The Eclipse Tahu project provides reference implementations and the `.proto` definitions.

In robotics and automation, the combination is common for fleet telemetry, cell-level data collection (PLCs, robot controllers, vision systems), and bridging operational technology (OT) to IT systems such as historians, dashboards, and cloud analytics.

**Key Points**

- MQTT gives decoupled pub/sub with three delivery guarantees (QoS 0/1/2), retained messages, and a Last Will mechanism for failure notification.
- MQTT is payload-agnostic. Interoperability between vendors requires an additional convention, which is what Sparkplug provides.
- Sparkplug adds a topic structure (`spBv1.0/<group>/<type>/<node>[/<device>]`), typed metrics, birth certificates that declare all data points, death certificates built on the MQTT Will, sequence numbers, and a Host Application state model.
- Sparkplug traffic is mostly QoS 0 with report-by-exception, and it relies on sequence checks and rebirth requests rather than broker-side persistence for state recovery.
- MQTT over TCP is not a hard real-time or safety-rated transport. Keep safety interlocks and deterministic motion control on dedicated fieldbus or safety networks.
- Specific defaults, limits, and feature support differ between brokers and client libraries. Verify against the documentation of the broker and library version you deploy.

### MQTT Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 330" width="680" height="330" font-family="sans-serif" font-size="13">
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold">MQTT Publish/Subscribe Topology (svg_diagram)</text>
<rect x="30" y="60" width="150" height="46" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="88" text-anchor="middle">AMR / robot (client)</text>
<rect x="30" y="130" width="150" height="46" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="158" text-anchor="middle">PLC gateway (client)</text>
<rect x="30" y="200" width="150" height="46" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="228" text-anchor="middle">Sensor node (client)</text>
<rect x="265" y="90" width="150" height="130" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="340" y="132" text-anchor="middle" font-weight="bold">MQTT Broker</text>
<text x="340" y="154" text-anchor="middle">topic matching</text>
<text x="340" y="172" text-anchor="middle">sessions, QoS state</text>
<text x="340" y="190" text-anchor="middle">retained messages</text>
<text x="340" y="208" text-anchor="middle">ACLs, TLS</text>
<rect x="500" y="60" width="150" height="46" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="575" y="88" text-anchor="middle">Dashboard (client)</text>
<rect x="500" y="130" width="150" height="46" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="575" y="158" text-anchor="middle">Historian (client)</text>
<rect x="500" y="200" width="150" height="46" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="575" y="228" text-anchor="middle">Cloud bridge (client)</text>
<line x1="180" y1="83" x2="265" y2="125" stroke="#334155" stroke-width="1.5" />
<line x1="180" y1="153" x2="265" y2="155" stroke="#334155" stroke-width="1.5" />
<line x1="180" y1="223" x2="265" y2="185" stroke="#334155" stroke-width="1.5" />
<line x1="415" y1="125" x2="500" y2="83" stroke="#334155" stroke-width="1.5" />
<line x1="415" y1="155" x2="500" y2="153" stroke="#334155" stroke-width="1.5" />
<line x1="415" y1="185" x2="500" y2="223" stroke="#334155" stroke-width="1.5" />
<text x="105" y="290" text-anchor="middle">Publishers</text>
<text x="575" y="290" text-anchor="middle">Subscribers</text>
<text x="340" y="290" text-anchor="middle">Clients never connect to each other directly</text>
</svg>

Every participant is a **client** that holds one TCP connection to the **broker**. Publishers and subscribers are decoupled in space (they do not know each other's addresses), in time (retained messages and persistent sessions), and in synchronization (publishing does not block on subscriber processing).

### MQTT Protocol Fundamentals

#### Control Packets

| Packet | Direction | Purpose |
| --- | --- | --- |
| `CONNECT` / `CONNACK` | Client to broker / broker to client | Open a session: client id, keep alive, credentials, Will, session flags |
| `PUBLISH` | Both | Deliver an application message on a topic |
| `PUBACK` | Both | Acknowledge QoS 1 |
| `PUBREC`, `PUBREL`, `PUBCOMP` | Both | Four-part QoS 2 handshake |
| `SUBSCRIBE` / `SUBACK` | Client to broker / broker to client | Register topic filters with a maximum QoS |
| `UNSUBSCRIBE` / `UNSUBACK` | Client to broker / broker to client | Remove topic filters |
| `PINGREQ` / `PINGRESP` | Client to broker / broker to client | Keep-alive heartbeat |
| `DISCONNECT` | Client to broker (and broker to client in MQTT 5) | Orderly close |
| `AUTH` | Both (MQTT 5 only) | Enhanced authentication exchange |

#### Packet Layout

Each packet has a **fixed header** (one byte for packet type and flags, followed by the *remaining length*), an optional **variable header**, and an optional **payload**. The remaining length uses a variable-length integer: 7 data bits per byte plus a continuation bit, up to 4 bytes.

$$RL=\sum_{i=0}^{k-1}\left(b_i\,\&\,127\right)\cdot 128^{i},\qquad k\le 4,\qquad RL_{max}=128^4-1=268{,}435{,}455$$

The minimum framing cost of a `PUBLISH` is therefore:

$$O_{pub}=1+n_{RL}+2+|t|+2\cdot[QoS>0]$$

where $n_{RL}\in\{1,2,3,4\}$ is the number of remaining-length bytes, $|t|$ is the topic length in bytes, 2 bytes encode the topic length prefix, and 2 further bytes carry the packet identifier for QoS 1 and 2. For small telemetry, long topic names dominate the overhead, which is why MQTT 5 added topic aliases.

### Topic Structure and Wildcards

Topics are UTF-8 strings with levels separated by `/`. Subscribers use **topic filters** that may contain wildcards.

| Wildcard | Meaning | Example filter | Matches | Does not match |
| --- | --- | --- | --- | --- |
| `+` | Exactly one level | `acme/wh1/+/battery` | `acme/wh1/amr-017/battery` | `acme/wh1/amr-017/arm/battery` |
| `#` | Zero or more levels (must be last) | `acme/wh1/amr-017/#` | `acme/wh1/amr-017/nav/pose` | `acme/wh1/amr-018/nav/pose` |

**Rules and conventions**

- Wildcards are allowed only in filters, never in published topic names.
- Topics beginning with `$` (for example `$SYS/...` broker statistics) are not matched by a leading wildcard such as `#` or `+`. A subscription must name the `$` prefix explicitly.
- Topic names are case-sensitive. A leading `/` creates an empty first level, so avoid it.
- Prefer stable, hierarchical names that move from broad to specific, so access control lists and wildcards stay simple.

#### Recommended Naming for Robotics (Plain MQTT)

```text
<enterprise>/<site>/<area>/<robot-id>/<subsystem>/<signal>
acme/wh1/picking/amr-017/nav/pose
acme/wh1/picking/amr-017/battery/state
acme/wh1/picking/amr-017/cmd/velocity
acme/wh1/picking/amr-017/status          (retained, online/offline)
```

### Quality of Service

QoS is negotiated per hop (publisher to broker, broker to subscriber), not end to end.

| QoS | Guarantee | Packets | Typical use |
| --- | --- | --- | --- |
| 0 | At most once, no acknowledgment | `PUBLISH` | High-rate sensor streams where a missed sample is tolerable |
| 1 | At least once, possible duplicates | `PUBLISH`, `PUBACK` | Commands and events that are idempotent |
| 2 | Exactly once (per hop, within a session) | `PUBLISH`, `PUBREC`, `PUBREL`, `PUBCOMP` | Non-idempotent events where duplicates are harmful |

The QoS actually used for a delivery is the lower of the two ends:

$$QoS_{eff}=\min\left(QoS_{pub},\,QoS_{sub}\right)$$

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: PUBLISH QoS 2 (packet id 7)
    Note right of R: store message and packet id
    R->>S: PUBREC (7)
    S->>R: PUBREL (7)
    Note right of R: deliver once, release state
    R->>S: PUBCOMP (7)
```

**Key Points**

- QoS 1 and 2 state is only retained across reconnects if the session is persistent (see below).
- Higher QoS increases latency, memory use on the broker, and the number of packets. Choose QoS per data class instead of a global default.
- Because TCP already provides ordered, reliable delivery on a live connection, QoS 0 loses messages mainly when connections drop or when broker queues overflow.

### Sessions, Keep Alive, Retained Messages, and Last Will

#### Sessions

- **MQTT 3.1.1**: the `clean session` flag. If `false`, the broker keeps subscriptions and queued QoS 1/2 messages for the client id until it reconnects.
- **MQTT 5.0**: split into `clean start` and a **session expiry interval**, which lets a session survive for a bounded time.
- Client ids must be unique per broker. A second connection with the same id forces the broker to disconnect the first, which is a common cause of "flapping" clients in misconfigured fleets.

#### Keep Alive

The client declares a keep-alive interval $K$ in seconds. If the client sends nothing within $K$ it must send `PINGREQ`. The broker treats the client as dead if it hears nothing for roughly:

$$T_{timeout}=1.5\,K$$

Shorter $K$ detects failures faster but costs battery and bandwidth. Cellular and satellite links usually need longer values.

#### Retained Messages

A `PUBLISH` with the retain flag makes the broker store the last message for that topic and send it immediately to any new matching subscriber. Publishing an empty retained payload clears it. This is the standard way to expose "last known value" and presence state.

#### Last Will and Testament

At `CONNECT`, a client can register a **Will** (topic, payload, QoS, retain). The broker publishes it if the connection ends without a proper `DISCONNECT` (network failure, keep-alive timeout, protocol error). The standard presence pattern is:

1. Will: publish `offline` (retained) to `.../status`.
2. After connecting: publish `online` (retained) to the same topic.
3. On clean shutdown: publish `offline` explicitly before `DISCONNECT`, because a normal disconnect does not trigger the Will.

### MQTT 5.0 Features

| Feature | Benefit for robotics and automation |
| --- | --- |
| **Reason codes** on all acknowledgments | Precise failure causes (for example not authorized, quota exceeded) |
| **User properties** | Key-value metadata on messages (fleet id, schema version, trace id) |
| **Message expiry interval** | Stale commands are dropped instead of executed late |
| **Response topic and correlation data** | Standard request/response over pub/sub |
| **Topic aliases** | Replace long topic strings with 2-byte integers per connection |
| **Shared subscriptions** (`$share/<group>/<filter>`) | Load-balance consumers (for example worker pools processing telemetry) |
| **Receive maximum / flow control** | Limit in-flight QoS 1/2 messages to protect constrained clients |
| **Payload format indicator and content type** | Declare UTF-8 text versus binary and the media type |
| **Subscription options** (no local, retain as published, retain handling) | Avoid echo loops in bridges, control retained delivery |
| **Session expiry and will delay** | Ride through brief disconnects without triggering presence changes |
| **Server-initiated `DISCONNECT`, enhanced auth (`AUTH`)** | Better diagnostics and challenge-based authentication (for example SCRAM, token refresh) |

### Transport Security and Access Control

- **Ports**: 1883 (TCP, unencrypted) and 8883 (TLS) are the registered defaults. WebSocket listeners commonly use 8083/8084 or 443 behind a proxy.
- **TLS and mutual TLS (mTLS)**: encrypts traffic and lets the broker authenticate each device by its client certificate.
- **Authentication**: username/password, client certificates, or (MQTT 5) enhanced authentication.
- **Authorization**: per-client topic ACLs distinguishing publish from subscribe rights. Least privilege means each robot can publish only under its own prefix and subscribe only to its own command topics.

**Example** (Mosquitto broker with mTLS and pattern-based ACL)

```text
# mosquitto.conf
listener 8883
cafile      /etc/mosquitto/ca.crt
certfile    /etc/mosquitto/server.crt
keyfile     /etc/mosquitto/server.key
require_certificate true
use_identity_as_username true     # certificate CN becomes the username
allow_anonymous false
acl_file /etc/mosquitto/acl
```

```text
# /etc/mosquitto/acl  (%u = username = certificate CN = robot id)
pattern write acme/wh1/picking/%u/#
pattern read  acme/wh1/picking/%u/cmd/#
```

### Brokers, Scaling, and Bridging

| Concern | Typical approach |
| --- | --- |
| Brokers | Eclipse Mosquitto (lightweight, single node), EMQX, HiveMQ, VerneMQ, NanoMQ (clustered or high-throughput options). Feature sets differ, so verify support for MQTT 5, shared subscriptions, and clustering. |
| Horizontal scale | Broker clusters or per-site brokers connected by **bridges** |
| Edge to cloud | A local broker bridges selected topic prefixes to a cloud broker, buffering during WAN outages |
| High availability | Clustered brokers behind a load balancer, with clients configured for reconnect and persistent sessions |
| Flow control | Receive-maximum (MQTT 5), per-client queue limits, message expiry |

[Unverified] Throughput, connection counts, and clustering behavior vary widely with broker version, hardware, and message mix. Benchmark with your own payload sizes and QoS levels.

### Client Examples

#### Telemetry with Presence (Python, paho-mqtt 2.x, MQTT 3.1.1)

```python
import json
import time
import paho.mqtt.client as mqtt

ROBOT = "amr-017"
BASE = f"acme/wh1/picking/{ROBOT}"

def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        print("connect failed:", reason_code)
        return
    client.publish(f"{BASE}/status", "online", qos=1, retain=True)
    client.subscribe(f"{BASE}/cmd/#", qos=1)

def on_message(client, userdata, msg):
    print(msg.topic, msg.payload.decode())

client = mqtt.Client(
    mqtt.CallbackAPIVersion.VERSION2,
    client_id=ROBOT,
    protocol=mqtt.MQTTv311,
    clean_session=False,
)
client.tls_set(ca_certs="ca.pem", certfile=f"{ROBOT}.pem", keyfile=f"{ROBOT}.key")
client.will_set(f"{BASE}/status", "offline", qos=1, retain=True)
client.on_connect = on_connect
client.on_message = on_message
client.connect("broker.example.com", 8883, keepalive=30)
client.loop_start()

try:
    for i in range(5):
        pose = {"x": i * 0.1, "y": 0.0, "theta": 0.0, "ts": int(time.time() * 1000)}
        client.publish(f"{BASE}/nav/pose", json.dumps(pose), qos=0)
        time.sleep(0.2)
finally:
    client.publish(f"{BASE}/status", "offline", qos=1, retain=True).wait_for_publish()
    client.disconnect()
    client.loop_stop()
```

#### Request/Response with MQTT 5 Properties

```python
import paho.mqtt.client as mqtt
from paho.mqtt.properties import Properties
from paho.mqtt.packettypes import PacketTypes

# Requester: ask a robot for its configuration and say where to reply
req = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="fleet-manager", protocol=mqtt.MQTTv5)
req.connect("broker.example.com", 1883)
req.loop_start()
req.subscribe("acme/wh1/replies/fleet-manager", qos=1)

props = Properties(PacketTypes.PUBLISH)
props.ResponseTopic = "acme/wh1/replies/fleet-manager"
props.CorrelationData = b"req-0001"
props.MessageExpiryInterval = 5          # drop the request if undelivered after 5 s
req.publish("acme/wh1/picking/amr-017/cmd/get-config", b"max_speed", qos=1, properties=props)

# Responder (robot side), inside on_message:
def on_message(client, userdata, msg):
    rt = msg.properties.ResponseTopic
    cd = getattr(msg.properties, "CorrelationData", None)
    rprops = Properties(PacketTypes.PUBLISH)
    if cd:
        rprops.CorrelationData = cd
    client.publish(rt, b"1.2", qos=1, properties=rprops)
```

**Output** (illustrative)

```text
acme/wh1/replies/fleet-manager  1.2   (correlation: req-0001)
```

### Limits of Plain MQTT

- **No schema or semantics**: two vendors can both use MQTT and still be incompatible because topics and payloads are undefined.
- **No built-in device state model**: a subscriber cannot know which data points exist, what their types are, or whether a value is stale without a convention.
- **Broker dependency**: the broker is a single logical point of failure unless clustered or bridged.
- **TCP head-of-line blocking** and no priority lanes: a large payload can delay small control messages on the same connection.
- **Not deterministic**: latency depends on network and broker load, so it is unsuitable for closed-loop motion control or safety functions.

These gaps motivate Sparkplug.

### Sparkplug

#### Purpose and Scope

Sparkplug standardizes what MQTT leaves open for industrial data:

1. A **topic namespace** that identifies group, edge node, device, and message type.
2. A **payload format**: Protobuf (Google Protocol Buffers, a compact binary serialization with a schema defined in a `.proto` file) with typed, timestamped **metrics**.
3. A **state management** model: birth and death certificates so consumers always know what exists and whether it is online.
4. **Sequencing and recovery rules** so data consumers can detect loss and request a full refresh.

The "B" in the namespace `spBv1.0` refers to the Protobuf payload encoding. An earlier "A" encoding is obsolete.

#### Roles

| Role | Description |
| --- | --- |
| **Edge Node** | The MQTT client that bridges one or more physical devices or data sources (for example a robot cell gateway or an AMR's on-board agent) into Sparkplug. It owns the MQTT session and the Will. |
| **Device** | A logical or physical data source behind an Edge Node (a PLC, a gripper, a sensor). Devices have no MQTT connection of their own. |
| **Host Application** | A consumer, historically called the "Primary Application" or SCADA/IIoT host. It subscribes to Sparkplug topics, tracks state, and sends commands. |
| **MQTT Server** | A standard MQTT broker supporting QoS 0 and 1, retained messages, and Will messages. Sparkplug-aware brokers are optional. |
| **Group** | A logical grouping of Edge Nodes (a site, line, or fleet). Identified by the `group_id`. |

```mermaid
flowchart LR
    subgraph Edge["Edge of Network"]
        D1["Device: robot arm controller"]
        D2["Device: gripper"]
        EN["Edge Node: cell gateway"]
        D1 --- EN
        D2 --- EN
    end
    B["MQTT Server (broker)"]
    H1["Primary Host Application (SCADA / IIoT)"]
    H2["Other consumers: historian, analytics, UNS bridge"]
    EN <-->|"NBIRTH, NDATA, DBIRTH, DDATA, NCMD, DCMD"| B
    B <-->|"STATE and all Sparkplug topics"| H1
    B --> H2
```

#### Topic Namespace

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 150" width="700" height="150" font-family="monospace" font-size="13">
<text x="350" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold">Sparkplug Topic Anatomy (svg_diagram)</text>
<rect x="10" y="40" width="90" height="36" fill="#dbeafe" stroke="#1e40af" />
<text x="55" y="63" text-anchor="middle">spBv1.0</text>
<rect x="100" y="40" width="90" height="36" fill="#dcfce7" stroke="#166534" />
<text x="145" y="63" text-anchor="middle">plant1</text>
<rect x="190" y="40" width="90" height="36" fill="#fef9c3" stroke="#854d0e" />
<text x="235" y="63" text-anchor="middle">DDATA</text>
<rect x="280" y="40" width="110" height="36" fill="#fee2e2" stroke="#991b1b" />
<text x="335" y="63" text-anchor="middle">cell-a-gw</text>
<rect x="390" y="40" width="110" height="36" fill="#f3e8ff" stroke="#6b21a8" />
<text x="445" y="63" text-anchor="middle">robot-arm-1</text>
<text x="55" y="100" text-anchor="middle" font-family="sans-serif">namespace</text>
<text x="145" y="100" text-anchor="middle" font-family="sans-serif">group_id</text>
<text x="235" y="100" text-anchor="middle" font-family="sans-serif">message_type</text>
<text x="335" y="100" text-anchor="middle" font-family="sans-serif">edge_node_id</text>
<text x="445" y="100" text-anchor="middle" font-family="sans-serif">device_id</text>
<text x="350" y="132" text-anchor="middle" font-family="sans-serif">Host state topic: spBv1.0/STATE/host_id (no group, node, or device)</text>
</svg>

```text
spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]
spBv1.0/plant1/NBIRTH/cell-a-gw
spBv1.0/plant1/DDATA/cell-a-gw/robot-arm-1
spBv1.0/STATE/scada-primary
```

Identifiers are UTF-8 strings and must not contain the MQTT characters `+`, `/`, or `#`.

#### Message Types

| Type | Publisher | Purpose | QoS / Retain (Sparkplug 3.0) |
| --- | --- | --- | --- |
| `NBIRTH` | Edge Node | Announces the node and declares all its metrics with current values | QoS 0, not retained |
| `NDEATH` | Broker (as the node's Will) | Announces ungraceful loss of the node | Will QoS 1, not retained |
| `DBIRTH` | Edge Node | Announces a device and its metrics | QoS 0, not retained |
| `DDEATH` | Edge Node | Announces that a device is offline | QoS 0, not retained |
| `NDATA` | Edge Node | Reports changed node-level metrics | QoS 0, not retained |
| `DDATA` | Edge Node | Reports changed device-level metrics | QoS 0, not retained |
| `NCMD` | Host Application | Writes to node metrics or requests node control actions | QoS 0, not retained |
| `DCMD` | Host Application | Writes to device metrics | QoS 0, not retained |
| `STATE` | Host Application | Declares the host online or offline | QoS 1, retained |

[Unverified] Confirm the exact QoS and retain requirements for each message type against the specification version your clients and broker are certified for, because they are normative and have changed between 2.x and 3.0.

#### Payload and Metrics

The payload is a Protobuf `Payload` message with these main fields:

| Field | Meaning |
| --- | --- |
| `timestamp` | UTC milliseconds since the Unix epoch for the message |
| `metrics` | Repeated `Metric` entries |
| `seq` | Sequence number 0-255 (absent in `NDEATH`) |
| `uuid`, `body` | Optional identifier and opaque body (used, for example, for compression envelopes) |

Each `Metric` has:

| Field | Meaning |
| --- | --- |
| `name` | Hierarchical path such as `Nav/MaxSpeed` (required in births, optional in data when an alias is used) |
| `alias` | Numeric id assigned in the birth certificate and used in later data messages to save bytes |
| `timestamp` | Time the value was sampled |
| `datatype` | Numeric code for the type |
| `is_historical`, `is_transient`, `is_null` | Flags for back-filled values, values that should not be stored, and null values |
| `metadata`, `properties` | Extra descriptors, for example engineering units, ranges, and a `Quality` property using OPC UA-style codes (such as 192 for good) |
| value (one of) | `int_value`, `long_value`, `float_value`, `double_value`, `boolean_value`, `string_value`, `bytes_value`, `dataset_value`, `template_value`, and others |

**Data types** include signed and unsigned integers (8 to 64 bits), `Float`, `Double`, `Boolean`, `String`, `DateTime`, `Text`, `UUID`, `DataSet` (a table), `Bytes`, `File`, `Template`, `PropertySet`, `PropertySetList`, and (in 3.0) arrays of the numeric and string types.

**Templates** are user-defined types. A template definition declares a structure (for example a `RobotArm` with joint angles and a tool state) in the `NBIRTH`. Each instance in a `DBIRTH` then references the definition, so consumers get structured, reusable objects instead of flat tag lists.

#### Special Node Metrics

| Metric | Required in `NBIRTH` | Purpose |
| --- | --- | --- |
| `bdSeq` (Int64) | Yes | Birth/death sequence; links an `NBIRTH` to the `NDEATH` Will registered in the same MQTT session |
| `Node Control/Rebirth` (Boolean) | Yes | Writing `true` through an `NCMD` asks the node to republish its birth certificates |
| `Node Control/Reboot` | Optional | Request to restart the node |
| `Node Control/Next Server` | Optional | Request to move to the next configured broker |
| `Node Control/Scan Rate` | Optional | Request to change the data scan rate |

#### Sequence Numbers

The `seq` field counts messages published by an Edge Node (including device messages) and wraps at 256. The `NBIRTH` always carries `seq` $=0$:

$$seq_{k+1}=\left(seq_k+1\right)\bmod 256$$

A Host Application detects loss or reordering with:

$$\Delta=\left(seq_{rx}-seq_{prev}\right)\bmod 256,\qquad \Delta\ne 1\Rightarrow\text{request rebirth}$$

`bdSeq` is a separate counter that increments on each new MQTT session of the Edge Node (also modulo 256). The `bdSeq` in the Will (`NDEATH`) registered at `CONNECT` must equal the `bdSeq` in the `NBIRTH` of that same session. A Host Application compares them to ignore a stale `NDEATH` that arrives after the node has already reconnected.

#### Session Lifecycle

```mermaid
sequenceDiagram
    participant H as Host Application
    participant B as MQTT Server
    participant E as Edge Node
    H->>B: CONNECT with Will (STATE offline)
    H->>B: SUBSCRIBE to all Sparkplug topics
    H->>B: PUBLISH STATE online (QoS 1, retained)
    E->>B: CONNECT with Will (NDEATH, bdSeq)
    E->>B: SUBSCRIBE NCMD, DCMD, and STATE
    B->>E: STATE online (retained)
    E->>B: NBIRTH (seq 0, bdSeq, all metrics)
    B->>H: NBIRTH
    E->>B: DBIRTH (seq 1, device metrics)
    B->>H: DBIRTH
    loop Report by exception
        E->>B: DDATA (seq n, changed metrics by alias)
        B->>H: DDATA
    end
    H->>B: NCMD (Node Control/Rebirth = true)
    B->>E: NCMD
    E->>B: NBIRTH (seq 0, same bdSeq)
    E--xB: network failure
    B->>H: NDEATH (Will, bdSeq)
```

**Edge Node states**

```mermaid
stateDiagram-v2
    [*] --> Disconnected
    Disconnected --> WaitingForHost: MQTT connected and subscribed
    WaitingForHost --> Born: STATE online received, NBIRTH and DBIRTH sent
    Born --> Born: NDATA and DDATA by exception
    Born --> Born: Rebirth requested, births republished
    Born --> Disconnected: link loss or primary host offline
```

#### Host Application State and Primary Host

- In Sparkplug 3.0 the Host Application publishes a JSON payload `{"online": true, "timestamp": <ms>}` to `spBv1.0/STATE/<host_id>` as a retained QoS 1 message. Its MQTT Will publishes `{"online": false, ...}` to the same topic. (Sparkplug 2.2 used a plain-text `ONLINE`/`OFFLINE` payload on a `STATE/<host_id>` topic without the namespace prefix.)
- An Edge Node may be configured with a **primary host id**. In that case it subscribes to that STATE topic and does not publish its `NBIRTH` until the host is online. If the host goes offline, the node reconnects (typically trying the next broker) and rebirths when the host returns. This prevents data being published into a broker with no consumer that can build state.
- Edge Nodes use the `timestamp` in STATE messages to discard out-of-order or stale retained values.

#### Rebirth and Recovery

Because births are not retained and data is QoS 0, a Host Application that connects late, loses a message, or sees a sequence gap restores consistency by publishing an `NCMD` with `Node Control/Rebirth = true`. The Edge Node then republishes `NBIRTH` and all `DBIRTH` messages with current values and fresh aliases. A Host Application also marks the node's metrics stale on `NDEATH` and device metrics stale on `DDEATH`.

#### Report by Exception

Edge Nodes publish `NDATA`/`DDATA` only for metrics that changed, optionally applying deadbands. For $N$ metrics of size $s$ bytes sampled at frequency $f$, where $p$ is the fraction of samples that actually change:

$$B_{poll}=N\,s\,f,\qquad B_{rbe}=N\,s\,f\,p$$

Combined with metric aliases (small integers instead of long names), this makes Sparkplug efficient on constrained uplinks. For a robot with a mostly static configuration and a few fast-changing values, $p$ is typically much less than 1. [Inference] The actual saving depends on deadband settings and signal noise.

### Sparkplug Implementation Examples

The examples use the Protobuf definition `sparkplug_b.proto` from the Eclipse Tahu project, compiled for Python with `protoc --python_out=. sparkplug_b.proto`, which produces the module `sparkplug_b_pb2`.

#### Edge Node (Python, paho-mqtt 2.x)

```python
import json
import time
import paho.mqtt.client as mqtt
from sparkplug_b_pb2 import Payload

NS, GROUP, NODE = "spBv1.0", "plant1", "cell-a-gw"
DEVICE = "robot-arm-1"
HOST_ID = "scada-primary"

class DT:  # Sparkplug DataType codes used below
    Int32, Int64, Float, Double, Boolean, String = 3, 4, 9, 10, 11, 12

now_ms = lambda: int(time.time() * 1000)

def add_metric(p, name, dtype, value, alias=None):
    m = p.metrics.add()
    if name is not None:
        m.name = name
    if alias is not None:
        m.alias = alias
    m.timestamp = now_ms()
    m.datatype = dtype
    if dtype == DT.Int32:   m.int_value = value
    elif dtype == DT.Int64: m.long_value = value
    elif dtype == DT.Float: m.float_value = value
    elif dtype == DT.Double: m.double_value = value
    elif dtype == DT.Boolean: m.boolean_value = value
    elif dtype == DT.String: m.string_value = value
    return m

class EdgeNode:
    def __init__(self):
        self.seq = 0
        self.bd_seq = 0
        self.last_host_ts = 0
        self.max_speed = 1.2
        self.client = mqtt.Client(
            mqtt.CallbackAPIVersion.VERSION2,
            client_id=f"{GROUP}-{NODE}",
            protocol=mqtt.MQTTv311,
            clean_session=True,          # Sparkplug edge nodes use a clean session
        )
        self.client.on_connect = self.on_connect
        self.client.on_message = self.on_message

    def next_seq(self):
        s = self.seq
        self.seq = (self.seq + 1) % 256
        return s

    def connect(self, host, port=1883):
        # NDEATH Will: carries only the bdSeq metric, no seq
        self.bd_seq = (self.bd_seq + 1) % 256
        will = Payload()
        add_metric(will, "bdSeq", DT.Int64, self.bd_seq)
        self.client.will_set(f"{NS}/{GROUP}/NDEATH/{NODE}",
                             will.SerializeToString(), qos=1, retain=False)
        self.client.connect(host, port, keepalive=30)
        self.client.loop_start()

    def on_connect(self, client, userdata, flags, reason_code, properties):
        client.subscribe([
            (f"{NS}/STATE/{HOST_ID}", 1),
            (f"{NS}/{GROUP}/NCMD/{NODE}", 0),
            (f"{NS}/{GROUP}/DCMD/{NODE}/+", 0),
        ])

    def publish_birth(self):
        self.seq = 0
        p = Payload(); p.timestamp = now_ms(); p.seq = self.next_seq()
        add_metric(p, "bdSeq", DT.Int64, self.bd_seq)
        add_metric(p, "Node Control/Rebirth", DT.Boolean, False)
        self.client.publish(f"{NS}/{GROUP}/NBIRTH/{NODE}", p.SerializeToString(), qos=0)

        d = Payload(); d.timestamp = now_ms(); d.seq = self.next_seq()
        add_metric(d, "Nav/MaxSpeed", DT.Float, self.max_speed, alias=1)
        add_metric(d, "Joint1/Angle", DT.Double, 0.0, alias=2)
        add_metric(d, "Tool/State", DT.String, "IDLE", alias=3)
        self.client.publish(f"{NS}/{GROUP}/DBIRTH/{NODE}/{DEVICE}", d.SerializeToString(), qos=0)

    def publish_angle(self, angle):
        d = Payload(); d.timestamp = now_ms(); d.seq = self.next_seq()
        add_metric(d, None, DT.Double, angle, alias=2)       # alias only, name omitted
        self.client.publish(f"{NS}/{GROUP}/DDATA/{NODE}/{DEVICE}", d.SerializeToString(), qos=0)

    def on_message(self, client, userdata, msg):
        if msg.topic == f"{NS}/STATE/{HOST_ID}":
            st = json.loads(msg.payload)
            if st.get("timestamp", 0) < self.last_host_ts:
                return                                         # stale retained state
            self.last_host_ts = st["timestamp"]
            if st.get("online"):
                self.publish_birth()
            return
        p = Payload(); p.ParseFromString(msg.payload)
        for m in p.metrics:
            if m.name == "Node Control/Rebirth" and m.boolean_value:
                self.publish_birth()
            elif m.name == "Nav/MaxSpeed" or m.alias == 1:
                self.max_speed = m.float_value                # apply a write command

node = EdgeNode()
node.connect("broker.example.com")
while True:
    time.sleep(1)
    node.publish_angle(0.5)
```

#### Host Application (Python)

```python
import json
import time
import paho.mqtt.client as mqtt
from sparkplug_b_pb2 import Payload

NS, HOST_ID = "spBv1.0", "scada-primary"
nodes = {}      # (group, node) -> {"seq", "bd_seq", "online"}
aliases = {}    # (group, node, device) -> {alias: name}

def now_ms(): return int(time.time() * 1000)

def metric_value(m):
    which = m.WhichOneof("value")
    return None if which is None else getattr(m, which)

def request_rebirth(client, group, node):
    p = Payload(); p.timestamp = now_ms()
    m = p.metrics.add()
    m.name, m.timestamp, m.datatype, m.boolean_value = "Node Control/Rebirth", now_ms(), 11, True
    client.publish(f"{NS}/{group}/NCMD/{node}", p.SerializeToString(), qos=0)

def on_message(client, userdata, msg):
    parts = msg.topic.split("/")
    if len(parts) < 4 or parts[0] != NS:
        return
    group, mtype, node = parts[1], parts[2], parts[3]
    device = parts[4] if len(parts) > 4 else None
    p = Payload(); p.ParseFromString(msg.payload)
    key = (group, node)

    if mtype == "NBIRTH":
        bd = next((metric_value(m) for m in p.metrics if m.name == "bdSeq"), None)
        nodes[key] = {"seq": p.seq, "bd_seq": bd, "online": True}
        return
    if mtype == "NDEATH":
        bd = next((metric_value(m) for m in p.metrics if m.name == "bdSeq"), None)
        if key in nodes and nodes[key]["bd_seq"] == bd:      # ignore stale deaths
            nodes[key]["online"] = False                     # mark node metrics stale
        return

    st = nodes.get(key)
    if st is None or not st["online"]:
        request_rebirth(client, group, node)                 # data without a known birth
        return
    if (p.seq - st["seq"]) % 256 != 1:                       # sequence gap
        request_rebirth(client, group, node)
        return
    st["seq"] = p.seq

    amap = aliases.setdefault((group, node, device), {})
    for m in p.metrics:
        if m.name and m.HasField("alias"):
            amap[m.alias] = m.name                           # learn aliases from births
        name = m.name or amap.get(m.alias, f"alias:{m.alias}")
        print(msg.topic, name, metric_value(m))

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="scada-primary",
                     protocol=mqtt.MQTTv311)
ts = now_ms()
client.will_set(f"{NS}/STATE/{HOST_ID}",
                json.dumps({"online": False, "timestamp": ts}), qos=1, retain=True)
client.on_message = on_message
client.connect("broker.example.com", 1883, keepalive=30)
client.subscribe(f"{NS}/#", qos=0)
client.publish(f"{NS}/STATE/{HOST_ID}",
               json.dumps({"online": True, "timestamp": ts}), qos=1, retain=True)
client.loop_forever()
```

**Output** (illustrative)

```text
spBv1.0/plant1/DDATA/cell-a-gw/robot-arm-1 Joint1/Angle 0.5
spBv1.0/plant1/DDATA/cell-a-gw/robot-arm-1 Joint1/Angle 0.5
```

#### Inspecting Traffic

```bash
# Watch topics (payloads are binary Protobuf, so only the topics are readable)
mosquitto_sub -h localhost -t 'spBv1.0/#' -v

# Decode one payload using the Tahu schema (flags may vary by mosquitto version)
mosquitto_sub -h localhost -t 'spBv1.0/plant1/NBIRTH/cell-a-gw' -C 1 -N > nbirth.bin
protoc --decode=org.eclipse.tahu.protobuf.Payload sparkplug_b.proto < nbirth.bin
```

### Access Control for Sparkplug

Because the namespace encodes group and node, ACLs are straightforward.

```text
# Mosquitto ACL: Edge Node identified by certificate CN = edge_node_id
pattern write spBv1.0/plant1/NBIRTH/%u
pattern write spBv1.0/plant1/NDEATH/%u
pattern write spBv1.0/plant1/NDATA/%u
pattern write spBv1.0/plant1/DBIRTH/%u/+
pattern write spBv1.0/plant1/DDEATH/%u/+
pattern write spBv1.0/plant1/DDATA/%u/+
pattern read  spBv1.0/plant1/NCMD/%u
pattern read  spBv1.0/plant1/DCMD/%u/+
pattern read  spBv1.0/STATE/+

# Host Application user
user scada
topic readwrite spBv1.0/#
```

Command topics (`NCMD`, `DCMD`) deserve the strictest control: only authorized hosts should be able to publish to them, since a write command can change a setpoint on physical equipment.

### Sparkplug and the Unified Namespace

A **Unified Namespace (UNS)** is an architectural pattern, not a protocol: a single broker-centered hierarchy of topics, usually modeled on the ISA-95 equipment hierarchy (enterprise, site, area, line, cell), that holds the current state of the business. Sparkplug and UNS solve different problems.

| Aspect | Sparkplug | Typical UNS topics |
| --- | --- | --- |
| Topic structure | Fixed protocol namespace (`spBv1.0/...`) | Free-form hierarchy such as `enterprise/site/area/line/cell` |
| Payload | Protobuf with typed metrics | Often JSON, sometimes Sparkplug |
| State handling | Birth/death certificates, sequence numbers | Retained messages, application conventions |

A common industry pattern is to use Sparkplug between edge nodes and a host, and then republish selected metrics into an ISA-95-shaped UNS for IT consumers. This bridge is outside the Sparkplug specification.

### Design Patterns for Robotics

1. **One Edge Node per robot controller or cell gateway**, with each tool, gripper, or sensor as a Device. This keeps the MQTT session count low and mirrors the physical hierarchy.
2. **Use templates for repeated structures** such as arm kinematics or battery packs so fleet-wide dashboards bind to a type, not to dozens of loose tags.
3. **Fleet topology**: per-site broker with Edge Nodes connecting locally, bridged to a central broker. Configure a primary host id so nodes only birth when a consumer exists.
4. **Commands as writes**: send setpoints with `NCMD`/`DCMD` and confirm the new value through the resulting `NDATA`/`DDATA`. Treat the confirmation data message as the acknowledgment, because commands are QoS 0.
5. **Keep control loops off MQTT**: use Sparkplug for supervisory data and configuration, and use a deterministic transport for real-time control and safety.
6. **ROS 2 integration**: bridge ROS 2 topics to MQTT with a gateway (for example the `mqtt_client` ROS 2 package or a custom node). Map high-rate sensor topics to plain MQTT or to selected metrics, and expose supervisory state as Sparkplug metrics. Do not republish raw point clouds or images through Sparkplug.
7. **Time**: use UTC timestamps from a synchronized clock (NTP or PTP) so `timestamp` fields order correctly across devices.

### Common Pitfalls

- **Duplicate client ids** cause repeated forced disconnects. Derive the id from the Edge Node identity.
- **Persistent sessions for Sparkplug Edge Nodes**: Sparkplug expects a clean session, since state is rebuilt by births.
- **Missing `bdSeq` match** between the Will and `NBIRTH` leads Hosts to mishandle stale death certificates.
- **Not resetting `seq` to 0** at each `NBIRTH`, or wrapping at 255 incorrectly, triggers endless rebirth loops.
- **Assuming births are retained**: late-joining hosts must request a rebirth. Do not rely on the broker to replay them.
- **Metric alias drift**: aliases are only valid for the birth that declared them. A rebirth may assign new aliases, so consumers must rebuild their alias map.
- **Oversized payloads** on a shared connection delay small messages. Keep births compact and split very large datasets.
- **Using `#` subscriptions broadly** on a busy broker overloads constrained clients. Scope filters to the needed group.
- **Anonymous or shared credentials** leave command topics open. Use per-device certificates and least-privilege ACLs.
- **Broker feature gaps**: some brokers restrict retained messages, Will payload size, or MQTT 5 features. Test them against the Sparkplug TCK (Technology Compatibility Kit) or the vendor's conformance statement.

### Protocol Comparison

| Aspect | MQTT | Sparkplug (on MQTT) | OPC UA | Zenoh (key-expression pub/sub/query protocol) | AMQP |
| --- | --- | --- | --- | --- | --- |
| Model | Broker pub/sub | Broker pub/sub with state model | Client/server and pub/sub with rich information model | Brokerless or routed pub/sub, query, storage | Broker queues and exchanges |
| Semantics | None defined | Topics, metrics, birth/death | Typed address space | Key expressions, encodings | Message routing rules |
| Payload | Any | Protobuf | Binary or JSON | Any | Any |
| Device state | Will and retained | Built in | Session and subscription model | Liveliness tokens | Application-defined |
| Best fit | General IoT telemetry | Interoperable OT/IT data exchange | Machine-level data modeling | Edge-to-cloud robotics, mixed networks | Enterprise integration |

**Conclusion**

MQTT supplies a small, robust, broker-mediated transport with QoS levels, retained messages, and Last Will, and MQTT 5 adds the metadata, expiry, and flow-control features needed for larger fleets. Sparkplug fills in what MQTT leaves undefined: a topic namespace, typed binary metrics, birth and death certificates, sequence validation, and a host/edge state model that lets independent vendors interoperate. For robotics and automation, use MQTT and Sparkplug for supervisory telemetry, configuration, and cross-site data flow, secure them with mutual TLS and tight ACLs, and keep deterministic control and safety functions on dedicated transports.

**Related Topics**

- MQTT 5.0 deep dive: shared subscriptions, enhanced authentication, and session expiry tuning
- Broker clustering, bridging, and high-availability design (Mosquitto, EMQX, HiveMQ, VerneMQ, NanoMQ)
- Protocol Buffers: schema design, evolution, and code generation
- Sparkplug 3.0 specification and the Sparkplug TCK conformance tests
- Sparkplug templates and user-defined types for robot and cell modeling
- Unified Namespace architecture and ISA-95 equipment modeling
- OPC UA information models and OPC UA to Sparkplug bridging
- ROS 2 to MQTT bridging and message mapping strategies
- Zero-trust networking for OT: mTLS, certificate lifecycle, and ACL design
- Time synchronization (NTP, PTP) and timestamp semantics in distributed data pipelines
- Edge-to-cloud buffering, store-and-forward, and historian integration
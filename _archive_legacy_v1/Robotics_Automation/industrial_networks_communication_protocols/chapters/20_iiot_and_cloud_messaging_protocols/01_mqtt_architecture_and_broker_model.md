## MQTT Architecture and Broker Model


### Overview

**MQTT (Message Queuing Telemetry Transport)** is a lightweight publish/subscribe messaging protocol designed for constrained devices and unreliable or high-latency networks. It is standardized by **OASIS** (MQTT v3.1.1 is also published as ISO/IEC 20922:2016; **MQTT v5.0** is an OASIS standard released in 2019). MQTT runs over a reliable, ordered, byte-stream transport, most commonly **TCP**, with **TLS** for security and **WebSockets** for browser and proxy-friendly access.

In industrial and IIoT contexts, MQTT is the dominant transport for moving telemetry from edge devices and gateways to plant, enterprise, and cloud systems. It is the transport beneath Sparkplug B and can carry OPC UA PubSub messages.

**Key Points**

- MQTT is **brokered**: clients never talk to each other directly. All messages pass through a central **broker** (server).
- Publishers and subscribers are **decoupled in space** (they need not know each other), **time** (via persistent sessions and retained messages), and **synchronization** (asynchronous delivery).
- Routing is based on **topics** (hierarchical UTF-8 strings) and **topic filters** with wildcards.
- Three **Quality of Service (QoS)** levels trade delivery guarantees against overhead.
- The protocol is **payload-agnostic**: the broker treats payloads as opaque bytes. Semantics (JSON, Protobuf, CBOR, Sparkplug) are a client-side agreement.
- The fixed header is as small as 2 bytes, which suits low-bandwidth links.

### Architectural Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>MQTT Publish/Subscribe Architecture (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold">MQTT Publish/Subscribe Architecture (svg_diagram)</text>
<rect x="30" y="60" width="200" height="60" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="130" y="85" text-anchor="middle" font-weight="bold">Publisher A</text>
<text x="130" y="105" text-anchor="middle">Sensor / PLC gateway</text>
<rect x="30" y="150" width="200" height="60" fill="#e6f7ec" stroke="#1e8e3e" />
<text x="130" y="175" text-anchor="middle" font-weight="bold">Publisher B</text>
<text x="130" y="195" text-anchor="middle">Edge application</text>
<rect x="290" y="60" width="200" height="200" fill="#fce8e6" stroke="#d93025" />
<text x="390" y="88" text-anchor="middle" font-weight="bold">MQTT Broker</text>
<text x="390" y="115" text-anchor="middle">Session store</text>
<text x="390" y="135" text-anchor="middle">Subscription table</text>
<text x="390" y="155" text-anchor="middle">Retained message store</text>
<text x="390" y="175" text-anchor="middle">Topic matching + routing</text>
<text x="390" y="195" text-anchor="middle">AuthN / AuthZ (ACL)</text>
<text x="390" y="215" text-anchor="middle">QoS state machines</text>
<text x="390" y="235" text-anchor="middle">Will message handling</text>
<rect x="550" y="60" width="200" height="60" fill="#e8f0fe" stroke="#1a56db" />
<text x="650" y="85" text-anchor="middle" font-weight="bold">Subscriber X</text>
<text x="650" y="105" text-anchor="middle">SCADA / Historian</text>
<rect x="550" y="150" width="200" height="60" fill="#e8f0fe" stroke="#1a56db" />
<text x="650" y="175" text-anchor="middle" font-weight="bold">Subscriber Y</text>
<text x="650" y="195" text-anchor="middle">Analytics / Cloud</text>
<line x1="230" y1="90" x2="290" y2="110" stroke="#3c4043" stroke-width="2" />
<line x1="230" y1="180" x2="290" y2="170" stroke="#3c4043" stroke-width="2" />
<line x1="490" y1="110" x2="550" y2="90" stroke="#3c4043" stroke-width="2" />
<line x1="490" y1="170" x2="550" y2="180" stroke="#3c4043" stroke-width="2" />
<text x="260" y="85" text-anchor="middle">PUBLISH</text>
<text x="520" y="85" text-anchor="middle">PUBLISH</text>
<rect x="30" y="290" width="720" height="95" fill="#f1f3f4" stroke="#5f6368" />
<text x="390" y="315" text-anchor="middle" font-weight="bold">Transport</text>
<text x="390" y="338" text-anchor="middle">TCP (1883) / TLS (8883) / WebSocket (80, 443, or custom)</text>
<text x="390" y="360" text-anchor="middle">Ordered, lossless byte stream required beneath MQTT</text>
</svg>

### Core Concepts

| Concept | Description |
| --- | --- |
| **Client** | Any device or application that connects to a broker. It can publish, subscribe, or both |
| **Broker (Server)** | Receives messages, filters them by subscriptions, and forwards them to matching clients |
| **Topic** | Hierarchical string used as the routing key, for example `plant1/line2/pump1/temperature` |
| **Topic Filter** | A subscription pattern that may contain wildcards |
| **Subscription** | A client's registration of a topic filter with a maximum QoS |
| **Session** | State shared between a client and broker (subscriptions, in-flight QoS 1/2 messages, queued messages) |
| **Client Identifier (ClientId)** | Unique identifier per client, used to bind a session |
| **Retained Message** | Last message on a topic stored by the broker and delivered to new subscribers |
| **Will Message (LWT)** | Message registered at connect time and published by the broker on abnormal disconnect |
| **Keep Alive** | Interval within which the client must send a packet (or `PINGREQ`) to prove liveness |
| **Packet Identifier** | 16-bit identifier for correlating QoS 1 and QoS 2 acknowledgements |

### Control Packets

MQTT defines 14 control packet types in v3.1.1 and 15 in v5.0 (which adds `AUTH`).

| Packet | Direction | Purpose |
| --- | --- | --- |
| `CONNECT` | Client to broker | Open session: ClientId, credentials, keep alive, clean session/start, will |
| `CONNACK` | Broker to client | Accept or reject the connection; reports whether a session was present |
| `PUBLISH` | Both | Carry an application message |
| `PUBACK` | Both | Acknowledge QoS 1 publish |
| `PUBREC` | Both | QoS 2 step 1: publish received |
| `PUBREL` | Both | QoS 2 step 2: publish release |
| `PUBCOMP` | Both | QoS 2 step 3: publish complete |
| `SUBSCRIBE` | Client to broker | Register topic filters and requested QoS |
| `SUBACK` | Broker to client | Granted QoS (or failure) per filter |
| `UNSUBSCRIBE` | Client to broker | Remove subscriptions |
| `UNSUBACK` | Broker to client | Acknowledge unsubscribe |
| `PINGREQ` / `PINGRESP` | Client / broker | Keep alive |
| `DISCONNECT` | Both (v5), client (v3.1.1) | Orderly close |
| `AUTH` | Both (v5 only) | Enhanced authentication exchange |

#### Fixed Header

```plaintext
Bit      7  6  5  4 | 3  2  1  0
Byte 1   Packet Type | Flags
Byte 2+  Remaining Length (variable length, 1-4 bytes)
```

For `PUBLISH`, the flags carry `DUP`, `QoS` (2 bits), and `RETAIN`. The remaining length uses a variable-length encoding of 7 bits per byte with a continuation bit, and supports a maximum packet size of 268,435,455 bytes (about 256 MB).

The encoded length for a value $L$ uses $n$ bytes where:

$$n = \left\lceil \frac{\lfloor \log_2 L \rfloor + 1}{7} \right\rceil, \quad L \geq 1$$

### Connection Lifecycle

```mermaid
sequenceDiagram
    participant C as Client
    participant B as Broker
    C->>B: TCP / TLS handshake
    C->>B: CONNECT (ClientId, keepAlive, cleanStart, will, credentials)
    B->>B: Authenticate, authorize, locate or create session
    B-->>C: CONNACK (reason code, sessionPresent)
    C->>B: SUBSCRIBE (filter, QoS)
    B-->>C: SUBACK (granted QoS)
    loop Operation
        C->>B: PUBLISH (topic, payload, QoS)
        B-->>C: PUBLISH (matching subscriptions)
        C->>B: PINGREQ (if idle within keepAlive)
        B-->>C: PINGRESP
    end
    C->>B: DISCONNECT (orderly)
    Note over B: Will message NOT published on orderly DISCONNECT (v3.1.1)
    B->>B: Close connection, keep or discard session
```

**CONNECT fields**

| Field | Meaning |
| --- | --- |
| `ClientId` | Unique identity. An empty ClientId lets the broker assign one (behavior depends on version and clean session/start settings) |
| `Clean Session` (v3.1.1) / `Clean Start` (v5) | Start a fresh session, or resume an existing one |
| `Session Expiry Interval` (v5) | How long the broker retains session state after disconnect |
| `Keep Alive` | Maximum seconds between packets. The broker typically closes the connection after 1.5 times this interval without traffic |
| `Username` / `Password` | Credentials, which should be sent only over TLS |
| `Will Topic`, `Will Payload`, `Will QoS`, `Will Retain` | Last Will and Testament configuration |
| `Will Delay Interval` (v5) | Delay before the will is published, allowing quick reconnects to cancel it |

### Topics and Wildcards

#### Topic Rules

- Topic names are case-sensitive UTF-8 strings, with `/` as the level separator.
- A topic must be at least one character long and must not contain wildcard characters in a `PUBLISH`.
- Topics beginning with `$` are reserved for broker-internal use (for example `$SYS/`) and are not matched by wildcards that start at the first level.
- Avoid leading slashes, spaces, and non-ASCII characters in production designs.

#### Wildcards (in subscriptions only)

| Wildcard | Name | Scope | Example Filter | Matches |
| --- | --- | --- | --- | --- |
| `+` | Single-level | Exactly one level | `plant1/+/pump1/temperature` | `plant1/line2/pump1/temperature` |
| `#` | Multi-level | Zero or more levels, must be last | `plant1/line2/#` | `plant1/line2`, `plant1/line2/pump1`, `plant1/line2/pump1/temperature` |

**Matching examples**

| Topic | `plant1/+/status` | `plant1/#` | `+/line2/#` |
| --- | --- | --- | --- |
| `plant1/line2/status` | Match | Match | Match |
| `plant1/line2/pump1/status` | No match | Match | Match |
| `plant2/line2/status` | No match | No match | Match |
| `plant1` | No match | Match | No match |

#### Shared Subscriptions (MQTT v5; also common as a v3.1.1 vendor extension)

A shared subscription distributes messages among a group of subscribers for load balancing:

```plaintext
$share/<ShareName>/<topic filter>
Example: $share/analytics/plant1/+/telemetry
```

Each message matching the filter is delivered to **one** member of the `analytics` group, rather than to all. Distribution strategy (round robin, random, sticky) is implementation-defined.

#### Topic Design Guidance

| Guideline | Rationale |
| --- | --- |
| Go from general to specific (`site/area/line/asset/signal`) | Enables targeted wildcard subscriptions and ACLs |
| Put identity in the topic, not only in the payload | Allows broker-side authorization and filtering |
| Keep levels stable and bounded | Reduces subscription-table growth |
| Do not encode high-cardinality or unbounded values (timestamps, random IDs) in topic levels | Prevents memory growth from retained messages and topic trees |
| Separate data, commands, and state (`.../data`, `.../cmd`, `.../state`) | Simplifies permissions and semantics |
| Avoid subscribing to `#` in production clients | Causes excessive traffic and wide data exposure |

### Quality of Service (QoS)

QoS is applied **per hop**: once between publisher and broker, and again between broker and each subscriber. The effective QoS for delivery to a subscriber is the **minimum** of the publish QoS and the subscription's granted QoS.

$$QoS_{delivered} = \min\left(QoS_{publish},\ QoS_{subscription}\right)$$

| QoS | Name | Guarantee | Packets | Duplicates Possible | Typical Use |
| --- | --- | --- | --- | --- | --- |
| **0** | At most once | Best effort, no acknowledgement | `PUBLISH` | No (but may be lost) | High-rate telemetry where loss is tolerable |
| **1** | At least once | Delivered at least once | `PUBLISH`, `PUBACK` | Yes | Most telemetry and commands that are idempotent |
| **2** | Exactly once | Delivered once (per hop) | `PUBLISH`, `PUBREC`, `PUBREL`, `PUBCOMP` | No | Non-idempotent operations; higher cost |

#### QoS 1 and QoS 2 Flows

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    Note over S,R: QoS 1 (at least once)
    S->>R: PUBLISH (QoS1, packetId=7)
    R-->>S: PUBACK (packetId=7)
    Note over S,R: QoS 2 (exactly once)
    S->>R: PUBLISH (QoS2, packetId=8)
    R-->>S: PUBREC (packetId=8)
    S->>R: PUBREL (packetId=8)
    R-->>S: PUBCOMP (packetId=8)
```

**Key Points**

- If an acknowledgement is lost, the sender retransmits with the `DUP` flag set (QoS 1) or resends per state (QoS 2). In v3.1.1, retransmission happens on reconnect for persistent sessions; v5 forbids retransmission on a live connection except on reconnect.
- "Exactly once" holds at the MQTT protocol level per hop. It does not make the application end-to-end idempotent: a publisher crash before `PUBREC` may still cause a duplicate at the application level if the application republishes. [Inference: end-to-end duplicate behavior depends on client implementation]
- QoS 2 roughly doubles the round-trip count compared to QoS 1 and increases broker state.
- Messages queued for offline clients are only stored for **QoS 1 and QoS 2** subscriptions in persistent sessions. QoS 0 messages are not queued by spec, though some brokers offer options. [Unverified: per-broker queueing of QoS 0]
- Message ordering is preserved per topic and per QoS stream on a single connection, but ordering across different topics or across reconnects is not guaranteed.

### Sessions and Persistence

| Aspect | v3.1.1 | v5.0 |
| --- | --- | --- |
| Session control | `Clean Session` flag (true discards state, false keeps it indefinitely) | `Clean Start` flag plus `Session Expiry Interval` (seconds) |
| State kept in a persistent session | Subscriptions, unacknowledged QoS 1/2 messages, queued QoS 1/2 messages for offline client, in-flight QoS 2 state | Same, bounded by the expiry interval |
| Identifying a session | `ClientId` | `ClientId` |
| Session presence signal | `sessionPresent` in `CONNACK` | `Session Present` in `CONNACK` |

Session state is bounded by broker resources. Brokers commonly impose limits on queue length, queued bytes, and number of persistent sessions. [Inference: limits and overflow policies (drop oldest or newest) are broker-specific]

**Clean vs. persistent session choice**

| Scenario | Recommendation |
| --- | --- |
| Publish-only sensor that does not need downlink | Clean session; no stored state needed |
| Device receiving commands while possibly offline | Persistent session with QoS 1 subscriptions |
| Short-lived dashboard clients | Clean session, or persistent with a short expiry |
| Backend consumers that must not miss data | Persistent session, QoS 1, shared subscription for scaling |

### Retained Messages

A publisher sets the `RETAIN` flag to ask the broker to store the **last** message for that topic. A new subscriber immediately receives the retained message on subscribing, which gives it current state without waiting for the next publish.

| Behavior | Detail |
| --- | --- |
| One retained message per topic | A new retained publish replaces the previous one |
| Clearing | Publish a zero-length payload with `RETAIN = 1` |
| Delivery to new subscribers | Delivered with the RETAIN flag set |
| Delivery to existing subscribers | Normal forwarding; the RETAIN flag is typically cleared (v3.1.1) or per Retain As Published option (v5) |
| v5 options | `Retain Handling` (send at subscribe, send only if new subscription, or never) and `Retain As Published` |

Typical use: device **birth/status** topics (for example `plant1/line2/pump1/state = online`), configuration values, and last-known-good readings.

### Last Will and Testament (LWT)

The client registers a will in `CONNECT`. The broker publishes it if the connection ends **without** an orderly `DISCONNECT` (network failure, keep-alive timeout, protocol error, or in v5 a disconnect with a "disconnect with will" reason).

```plaintext
Connect:  will_topic   = plant1/line2/pump1/state
          will_payload = "offline"
          will_qos     = 1
          will_retain  = true
Then:     client publishes "online" (retained) right after CONNACK
```

This **online/offline pattern** gives consumers reliable presence information. In v5 the **Will Delay Interval** prevents a brief reconnect from triggering a false offline notification.

### Keep Alive and Liveness

The client promises to send a control packet at least every `KeepAlive` seconds; if it has nothing to publish it sends `PINGREQ`. If the broker receives nothing for **1.5 × KeepAlive**, it treats the client as disconnected, closes the connection, and publishes the will.

$$T_{timeout} = 1.5 \times T_{keepalive}$$

| Consideration | Guidance |
| --- | --- |
| Cellular or NAT-traversed links | Keep alive must be shorter than the NAT and firewall idle timeout, or connections silently die |
| Low-power devices | Longer keep alive saves energy but delays failure detection |
| Broker load | Very short keep alive multiplied by many clients increases broker CPU |

### The Broker Model

#### Responsibilities

1. **Accept and manage connections** (TCP, TLS, WebSocket), enforcing connection limits.
2. **Authenticate** clients (username/password, client certificates, tokens, enhanced authentication in v5) and **authorize** publish/subscribe per topic (ACLs).
3. **Manage sessions**: subscriptions, in-flight QoS state, offline queues.
4. **Match and route** each published message to all matching subscriptions.
5. **Store retained messages** and **deliver them** on subscribe.
6. **Run QoS state machines** and retransmission logic.
7. **Publish will messages** on abnormal disconnect.
8. **Enforce limits** (message size, rate, queue depth, topic depth).
9. **Expose observability** (`$SYS` topics, metrics, logs).
10. **Optionally cluster or bridge** with other brokers.

#### Internal Message Path

```mermaid
flowchart LR
    A[Inbound PUBLISH] --> B[Authenticate and ACL check]
    B -->|Denied| X[Drop or disconnect, reason code in v5]
    B -->|Allowed| C{Retain flag?}
    C -->|Yes| D[Update retained store]
    C -->|No| E[Topic match]
    D --> E
    E --> F[Subscription lookup<br/>topic tree / trie]
    F --> G[For each subscriber<br/>compute delivered QoS]
    G --> H{Subscriber online?}
    H -->|Yes| I[Send PUBLISH, run QoS state machine]
    H -->|No, persistent session, QoS>0| J[Queue for offline delivery]
    H -->|No, otherwise| K[Discard]
```

Brokers usually implement the subscription table as a **topic tree (trie)** keyed by topic level, so a publish is matched by walking the tree, handling `+` and `#` branches. Matching cost depends on topic depth and wildcard subscriptions rather than on total subscriber count alone. [Inference: actual complexity varies by implementation]

#### Broker Implementations

| Broker | Type | Notes |
| --- | --- | --- |
| **Eclipse Mosquitto** | Open source, C | Lightweight, single node, bridging support; clustering not built in |
| **EMQX** | Open source / commercial, Erlang | Clustering, rule engine, large-scale deployments |
| **HiveMQ** | Commercial (community edition available), Java | Clustering, extensions, enterprise features |
| **VerneMQ** | Open source, Erlang | Clustering, plugins |
| **NanoMQ** | Open source, C | Edge-oriented, small footprint |
| **RabbitMQ (MQTT plugin)** | Open source | MQTT mapped onto AMQP exchanges; feature subset |
| **Cloud services** (AWS IoT Core, Azure IoT Hub / Event Grid, Google-era offerings) | Managed | Feature subsets and service-specific limits; product offerings change [Unverified] |

Verify current feature support (MQTT v5, shared subscriptions, retained message limits) against each product's documentation.

### Broker Topologies

| Topology | Description | Use Case | Considerations |
| --- | --- | --- | --- |
| **Single broker** | One broker instance | Small sites, development | Single point of failure |
| **Clustered brokers** | Multiple nodes share session, subscription, and routing state | High availability and horizontal scale | Consistency model, network partitions, sticky sessions |
| **Broker bridging** | One broker acts as a client of another, forwarding selected topics | Edge-to-site-to-cloud hierarchy | Topic remapping, loop prevention, QoS downgrade, buffering |
| **Load-balanced brokers** | L4 load balancer in front of a cluster | Many connections | TLS termination and client identity visibility |
| **Edge broker plus cloud broker** | Local broker serves plant clients, bridges to cloud | Offline tolerance at remote sites | Retained and session state are per broker |

```mermaid
flowchart TD
    subgraph Edge_Site
        D1[Device 1] --> EB[Edge Broker]
        D2[Device 2] --> EB
        GW[OPC UA Gateway] --> EB
    end
    subgraph Plant_DMZ
        PB[Plant Broker Cluster]
    end
    subgraph Cloud
        CB[Cloud Broker / IoT Platform]
        AN[Analytics / Storage]
    end
    EB -->|Bridge: site/# out| PB
    PB -->|Bridge: selected topics| CB
    CB --> AN
    PB -->|Commands in| EB
```

**Bridging considerations**

- Define explicitly which topic patterns are forwarded, and in which direction, to avoid loops.
- Use topic prefix or remap rules (for example `edge1/` prefix added on the outbound side).
- Bridge connections use persistent sessions so data queued during link loss is delivered when the link returns; the queue is bounded by broker memory and disk settings.
- Retained messages and will messages are not automatically consistent across bridged brokers. [Inference: behavior is bridge-implementation dependent]

### MQTT v3.1.1 vs v5.0

| Feature | v3.1.1 | v5.0 |
| --- | --- | --- |
| Reason codes | Limited (CONNACK return codes) | Detailed reason codes on most acknowledgements and disconnects |
| Session expiry | Binary (clean/persistent) | `Session Expiry Interval` |
| User properties | No | Key/value pairs on most packets |
| Shared subscriptions | Vendor extension | Standardized (`$share/...`) |
| Message expiry | No | `Message Expiry Interval` |
| Topic aliases | No | Replace long topic strings with integers to save bandwidth |
| Request/response | Ad hoc | `Response Topic` and `Correlation Data` |
| Payload format indication | No | `Payload Format Indicator`, `Content Type` |
| Flow control | No | `Receive Maximum` limits in-flight QoS 1/2 messages |
| Enhanced authentication | No | `AUTH` packet (challenge/response, for example SCRAM, Kerberos, OAuth flows) |
| Server-initiated disconnect | No | Broker can send `DISCONNECT` with a reason code |
| Will delay | No | `Will Delay Interval` |
| Maximum packet size negotiation | No | Yes |
| Subscription options | QoS only | `No Local`, `Retain As Published`, `Retain Handling` |

### Security

| Layer | Mechanism | Guidance |
| --- | --- | --- |
| **Transport** | TLS 1.2 or later, port 8883 | Always use TLS for credentials and payloads |
| **Server authentication** | Broker X.509 certificate | Clients verify the chain and hostname |
| **Client authentication** | Mutual TLS (client certificates), username/password, token (JWT/OAuth via password field or v5 enhanced auth) | Prefer certificates or short-lived tokens; avoid shared credentials |
| **Authorization** | Broker ACLs per client identity, pattern-based (often with `%c` ClientId and `%u` username substitution) | Least privilege; restrict publish and subscribe separately |
| **Payload protection** | Application-level encryption or signing | MQTT has no built-in message signing; TLS protects hop by hop only, and the broker sees plaintext |
| **DoS mitigation** | Connection, rate, and message size limits | Restrict max packet size, in-flight messages, and queue depth |
| **Network placement** | Broker in a DMZ or zone boundary | Outbound-only connections from OT networks where possible |

Example ACL intent (syntax is broker-specific):

```plaintext
# Device clients: each device limited to its own subtree
pattern write  plant1/line2/%c/telemetry/#
pattern read   plant1/line2/%c/cmd/#

# Backend consumer
user analytics
topic read  plant1/+/+/telemetry/#

# Commands only from the control application
user scada
topic write plant1/+/+/cmd/#
```

**Key Points**

- The broker is a **trusted intermediary**: it decrypts TLS and can read or alter messages. If end-to-end confidentiality is required, apply payload encryption between publisher and subscriber.
- Enforce **ClientId binding** to certificate identity so one device cannot impersonate another by reusing its ClientId.
- Two clients with the same ClientId cause the broker to disconnect the older session, which can create reconnection loops when misconfigured.

### Practical Example: Publisher and Subscriber (Python, paho-mqtt)

The example uses `paho-mqtt` 2.x conventions. API details (callback signatures, `CallbackAPIVersion`) differ between 1.x and 2.x.

**Publisher with Last Will, retained status, and TLS**

```python
import json, time
import paho.mqtt.client as mqtt

BROKER, PORT = "broker.plant.local", 8883
CLIENT_ID = "pump1-gateway"
BASE = "plant1/line2/pump1"

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=CLIENT_ID, protocol=mqtt.MQTTv5)
client.tls_set(ca_certs="ca.pem", certfile="client.pem", keyfile="client.key")

# Last Will: published by the broker if the connection drops abnormally
client.will_set(f"{BASE}/state", payload="offline", qos=1, retain=True)

def on_connect(c, userdata, flags, reason_code, properties):
    if reason_code == 0:
        # Announce presence (retained) right after connecting
        c.publish(f"{BASE}/state", "online", qos=1, retain=True)

client.on_connect = on_connect
client.connect(BROKER, PORT, keepalive=30)
client.loop_start()

try:
    while True:
        msg = {"ts": int(time.time() * 1000), "temperature": 72.4, "unit": "degC"}
        client.publish(f"{BASE}/telemetry/temperature", json.dumps(msg), qos=1)
        time.sleep(5)
finally:
    client.publish(f"{BASE}/state", "offline", qos=1, retain=True).wait_for_publish()
    client.disconnect()
    client.loop_stop()
```

**Subscriber with persistent session and shared subscription**

```python
import paho.mqtt.client as mqtt
from paho.mqtt.properties import Properties
from paho.mqtt.packettypes import PacketTypes

def on_connect(c, userdata, flags, reason_code, properties):
    # Shared subscription: load-balanced across all members of group "analytics"
    c.subscribe("$share/analytics/plant1/+/+/telemetry/#", qos=1)
    c.subscribe("plant1/+/+/state", qos=1)   # retained state arrives immediately

def on_message(c, userdata, msg):
    print(f"{msg.topic} qos={msg.qos} retain={msg.retain} payload={msg.payload.decode()}")

c = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="analytics-worker-1",
                protocol=mqtt.MQTTv5)
c.tls_set(ca_certs="ca.pem")
c.username_pw_set("analytics", "use-a-secret-store")
c.on_connect = on_connect
c.on_message = on_message

props = Properties(PacketTypes.CONNECT)
props.SessionExpiryInterval = 3600   # keep session state for 1 hour after disconnect

# clean_start=False resumes an existing session if one exists
c.connect("broker.plant.local", 8883, keepalive=30, clean_start=False, properties=props)
c.loop_forever()
```

**Output** (conceptual): The subscriber immediately receives the retained `.../state` value (`online`) for each matching device, then receives telemetry messages distributed among `analytics` group members. If `pump1-gateway` loses connectivity, the broker publishes `offline` (retained) through the will, and subscribers see the state change.

### Practical Example: Mosquitto Broker Configuration

```plaintext
# /etc/mosquitto/mosquitto.conf (illustrative; options vary by version)
per_listener_settings true

listener 8883
protocol mqtt
cafile   /etc/mosquitto/certs/ca.pem
certfile /etc/mosquitto/certs/server.pem
keyfile  /etc/mosquitto/certs/server.key
tls_version tlsv1.2
require_certificate true
use_identity_as_username true     # map certificate CN to username for ACLs
acl_file /etc/mosquitto/acl.conf
allow_anonymous false

persistence true
persistence_location /var/lib/mosquitto/
max_queued_messages 1000
max_inflight_messages 20
message_size_limit 262144         # 256 KiB
max_keepalive 120
```

```plaintext
# /etc/mosquitto/acl.conf
pattern write plant1/line2/%u/telemetry/#
pattern read  plant1/line2/%u/cmd/#
```

Test with the command-line clients:

```bash
# Subscribe (terminal 1)
mosquitto_sub -h broker.plant.local -p 8883 --cafile ca.pem \
  --cert client.pem --key client.key -t 'plant1/+/+/telemetry/#' -q 1 -v

# Publish (terminal 2)
mosquitto_pub -h broker.plant.local -p 8883 --cafile ca.pem \
  --cert client.pem --key client.key \
  -t 'plant1/line2/pump1/telemetry/temperature' -q 1 \
  -m '{"ts":1735689600000,"temperature":72.4}'
```

### Performance and Scaling

| Factor | Effect | Mitigation |
| --- | --- | --- |
| **Connection count** | Memory per connection (buffers, session), file descriptors | Tune OS limits; use clustering; edge brokers |
| **Message rate** | CPU for matching and I/O | Batch payloads, reduce rates with deadbands, use QoS 0 or 1 where appropriate |
| **Fan-out** | One publish delivered to many subscribers multiplies outbound traffic | Shared subscriptions, aggregation tiers |
| **Retained messages** | Memory and disk use grow with topic count | Bound topic cardinality; clear obsolete topics |
| **Persistent sessions and queues** | Offline clients accumulate queued messages | Set session expiry and queue limits |
| **Large payloads** | Latency and memory pressure | Keep payloads small; use references for bulk data |
| **TLS** | CPU cost of handshakes at reconnection storms | TLS session resumption, jittered reconnect backoff |

Approximate outbound message rate at the broker:

$$R_{out} = \sum_{t} R_{pub,t} \cdot N_{sub,t}$$

where $R_{pub,t}$ is the publish rate on topic $t$ and $N_{sub,t}$ is the number of matching subscriptions. Shared subscriptions reduce the effective $N_{sub,t}$ for consumer groups to 1. [Inference: real throughput depends on broker implementation and hardware; benchmark the target deployment]

**Reconnect backoff guidance:** use exponential backoff with jitter to avoid **thundering herd** reconnects after a broker restart:

$$T_{retry} = \min\left(T_{max},\ T_{base} \cdot 2^{n}\right) \cdot (1 + \text{rand}(0, j))$$

### Design Patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| **Telemetry fan-in** | Many devices publish; a few backend subscribers consume | Use shared subscriptions for scale |
| **Command and control** | Backend publishes to a device-specific `cmd` topic | Use QoS 1, idempotent commands, response topic for results |
| **Request/response over MQTT v5** | `Response Topic` and `Correlation Data` properties | Not native in v3.1.1; correlate via payload conventions |
| **Device shadow / state** | Retained state topic holds last reported and desired state | Retained + persistent session |
| **Presence** | LWT plus retained online/offline state | Standard health signal |
| **Edge buffering** | Local broker or client queue while uplink is down | Bound queue size; define drop policy |
| **Topic-per-metric vs JSON-per-asset** | Fine-grained topics versus combined payloads | Fine-grained suits filtering and ACLs; combined suits fewer messages and atomic snapshots |
| **Event sourcing tap** | Broker-to-stream connector (Kafka, time-series DB) | Decouples storage from brokers |

### Industrial Context

| Industrial Concern | MQTT Consideration |
| --- | --- |
| **State awareness** | Plain MQTT has no standardized industrial state model; Sparkplug B adds birth/death and payload conventions |
| **Semantics** | Payload schemas are not defined by MQTT; define schemas and naming governance |
| **Determinism** | MQTT over TCP gives no latency bounds; it is not a hard real-time control transport |
| **OT/IT boundary** | Outbound-only connections from OT to a DMZ broker reduce inbound firewall exposure |
| **Gateways** | OPC UA, Modbus, and other gateways publish into MQTT; quality and timestamps must be mapped explicitly |
| **Safety** | Do not use brokered MQTT for safety-critical signaling without a specific safety assessment [Inference] |
| **Time** | Include source timestamps in payloads; broker receipt time is not event time |

### Design Checklist

1. **Choose the protocol version**: prefer MQTT v5 where clients and broker support it.
2. **Design the topic tree**: stable hierarchy, separate data, state, and commands.
3. **Choose QoS per flow**: 0 for high-rate tolerant data, 1 as default, 2 only when justified.
4. **Decide session policy**: clean or persistent, with session expiry and queue limits.
5. **Define presence**: LWT plus retained state topics.
6. **Define payload formats**: schema, units, timestamps, versioning, and content type.
7. **Secure**: TLS everywhere, per-client identity, least-privilege ACLs, no anonymous access.
8. **Set limits**: max packet size, in-flight, queued messages, connections, and rate.
9. **Plan topology**: single broker, cluster, or bridged hierarchy, with failover tested.
10. **Plan reconnection**: backoff with jitter, keep alive tuned to NAT timeouts.
11. **Monitor**: connection counts, queue depth, dropped messages, retained count, `$SYS` metrics, certificate expiry.
12. **Test failure modes**: broker restart, network partition, duplicate ClientId, slow consumer, large burst.

### Common Pitfalls

**Key Points**

- **Duplicate ClientIds** cause repeated takeover disconnects between two clients.
- **Assuming QoS 2 gives end-to-end exactly-once** semantics across publisher, broker, and subscriber applications.
- **Subscribing with `#` in production** floods clients and exposes all data.
- **Unbounded topic cardinality** (for example a timestamp or UUID per message in the topic) grows the topic tree and retained store.
- **Retained messages on high-churn topics** create stale or misleading state, and forgotten retained messages persist until cleared.
- **No ACLs**, so any authenticated client can publish commands or read every topic.
- **Persistent sessions without expiry or queue limits** exhaust broker memory and disk when devices disappear.
- **Keep alive longer than NAT timeouts**, causing half-open connections that the client believes are alive.
- **Ignoring flow control** (`Receive Maximum`), which lets a fast publisher overrun a slow subscriber.
- **Publishing large payloads** through the broker instead of passing references.
- **Missing will or presence design**, so consumers cannot distinguish "no data" from "device offline".
- **Treating MQTT as a queue with replay**: MQTT brokers do not provide log-style replay or consumer offsets like Kafka. [Inference: some brokers add extensions]
- **Clock assumptions**: using receive time instead of source timestamps, and unsynchronized device clocks.
- **Reconnect storms** after broker restart without jittered backoff.
- **Bridge loops** from bidirectional bridges with overlapping topic patterns.

### Comparison: MQTT vs Other Messaging Protocols

| Aspect | MQTT | AMQP 1.0 | Apache Kafka | OPC UA PubSub | HTTP/REST |
| --- | --- | --- | --- | --- | --- |
| Model | Brokered pub/sub | Brokered messaging, queues and exchanges | Distributed log, consumer groups | Pub/sub, brokered or brokerless | Request/response |
| Footprint | Very small | Larger | Larger (client libraries, cluster) | Moderate | Small to moderate |
| Message replay | No (retained last value only) | Limited | Yes (offset-based) | No | No |
| Delivery guarantees | QoS 0/1/2 | Settlement modes | At-least-once, exactly-once with transactions | Depends on transport | Application defined |
| Typical role | Device and gateway telemetry, edge to cloud | Enterprise integration | High-throughput streaming, analytics pipelines | Industrial semantics and real-time options | Configuration and APIs |
| Payload semantics | None (opaque) | Typed message model | Opaque bytes with schema registry options | Rich OPC UA DataSets | Media types |

### Conclusion

MQTT's architecture centers on a broker that decouples publishers from subscribers through hierarchical topics, wildcard subscriptions, three QoS levels, persistent sessions, retained messages, and Last Will messages. The broker model concentrates routing, state, authentication, and authorization in one component, which makes it simple for constrained clients but makes the broker's security, scaling, and availability the defining design concerns. Successful deployments standardize topic and payload design, choose QoS and session policies per data flow, apply least-privilege ACLs over TLS, plan bridged or clustered topologies for availability, and treat MQTT as a telemetry and integration transport rather than a deterministic control bus.

**Related Topics**

- MQTT v5 features in depth: properties, reason codes, shared subscriptions, and flow control
- MQTT Sparkplug B: topic namespace, birth/death certificates, and payload model
- MQTT broker clustering, bridging, and high-availability design
- MQTT security: mutual TLS, token authentication, and ACL design
- OPC UA PubSub over MQTT (UADP and JSON)
- Unified Namespace (UNS) topic and schema governance
- MQTT over WebSockets and browser clients
- MQTT-SN for non-TCP and constrained networks
- Integrating MQTT with Kafka, time-series databases, and cloud IoT platforms
- Broker observability: `$SYS` topics, metrics, and capacity planning
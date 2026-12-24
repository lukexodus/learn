## MQTT and Lightweight Messaging


### Introduction

MQTT (originally "MQ Telemetry Transport") is a publish/subscribe application-layer protocol designed for constrained devices and unreliable, high-latency, or low-bandwidth networks. It was created in 1999 by Andy Stanford-Clark (IBM) and Arlen Nipper (Arcom) to monitor oil pipelines over satellite links. It was standardized by OASIS as MQTT 3.1.1 (2014, also published as ISO/IEC 20922:2016) and MQTT 5.0 (2019).

In robotics and automation, MQTT typically occupies the **wide-area and cross-domain layer** of the messaging stack. Robots, PLCs, gateways, and cloud services exchange telemetry, state, events, and commands through a central or federated broker, while hard real-time control and high-bandwidth sensor streams stay on local transports.

**Key Points**

- MQTT is a broker-mediated, topic-based pub/sub protocol that runs over TCP (optionally TLS, WebSocket, or QUIC in some implementations).
- The fixed header is as small as 2 bytes, so per-message overhead is tiny compared with HTTP-based APIs.
- Three delivery guarantees (QoS 0, 1, 2) trade reliability against overhead.
- Persistent sessions, retained messages, and Last Will and Testament (LWT) give built-in support for intermittent connectivity and presence detection.
- Clients dial out to the broker, which suits robots behind NAT and firewalls.
- MQTT is not a hard real-time or safety-rated control transport. It runs over TCP and through a broker, so latency and jitter are not bounded.

### The Lightweight Messaging Landscape

"Lightweight messaging" covers protocols that minimize wire overhead, memory footprint, and connection cost. The right choice depends on topology (brokered vs. brokerless), transport (TCP vs. UDP), and the delivery semantics required.

| Protocol | Model | Typical Transport | Typical Robotics/Automation Use | Strengths | Limitations |
| --- | --- | --- | --- | --- | --- |
| MQTT 3.1.1 / 5.0 | Brokered pub/sub | TCP, TLS, WebSocket | Fleet telemetry, commands, IIoT, cloud uplink | Tiny header, mature ecosystem, sessions, LWT, retained | Broker is a hub, TCP head-of-line blocking, no native request/response in 3.1.1 |
| MQTT-SN 1.2 | Brokered pub/sub via gateway | UDP, Zigbee, BLE, serial | Battery-powered sensor nodes | Short topic IDs, sleeping-client support | Requires a gateway, less widely deployed |
| CoAP (RFC 7252) | RESTful request/response, with Observe (RFC 7641) for subscriptions | UDP (DTLS) | Constrained sensors and actuators, local resource access | 4-byte header, multicast, REST semantics | Reliability is handled by the application layer, no brokered fan-out by default |
| AMQP 1.0 | Peer-to-peer messaging with link-level flow control | TCP | Enterprise integration, back-office pipelines | Rich settlement and flow-control semantics | Heavier than MQTT, more complex |
| NATS | Brokered subject-based pub/sub, request/reply, JetStream persistence | TCP | Microservices, edge-to-cloud | Very low latency, simple, built-in request/reply | Different ecosystem; the server also offers an MQTT compatibility layer (verify supported features per version) |
| Zenoh | Pub/sub plus queries and storage, peer-to-peer or routed | TCP, UDP, QUIC, others | Robotics, edge-to-cloud, ROS 2 middleware (rmw_zenoh) | Low overhead, location transparency | Younger ecosystem than MQTT |
| DDS / RTPS | Brokerless, data-centric pub/sub | UDP (multicast discovery), shared memory | ROS 2 on-robot and LAN communication | Rich QoS policies, typed data, real-time friendly | Discovery traffic, awkward across NAT/WAN without routers or bridges |

**Selection heuristics**

- Many heterogeneous clients, unreliable links, and cloud integration point to MQTT.
- Intra-robot or intra-LAN high-rate typed data with fine-grained QoS points to DDS or Zenoh.
- Very constrained radio links without TCP point to MQTT-SN or CoAP.
- Complex enterprise routing and transactional semantics point to AMQP.

### Core Architecture

#### Roles

- **Client**: any publisher, subscriber, or both. A robot agent, a PLC gateway, a dashboard, and a historian ingestor are all clients.
- **Broker**: the server that accepts connections, authenticates and authorizes clients, matches published messages against subscription filters, stores session state and retained messages, and forwards messages.
- **Topic**: a hierarchical UTF-8 string (e.g., `acme/plant1/amr/r042/telemetry/pose`) used as the routing key.
- **Subscription (filter)**: a topic filter, possibly with wildcards, that a client registers with the broker.

#### Decoupling Dimensions

| Dimension | Meaning | Robotics Benefit |
| --- | --- | --- |
| Space | Publishers and subscribers do not know each other's addresses | Add a new analytics service without touching robot code |
| Time | With persistent sessions and QoS 1/2, delivery can occur after the subscriber reconnects | Commands survive brief robot Wi-Fi dropouts |
| Synchronization | Publishing does not block on subscriber processing | Robot control loops are not stalled by slow consumers |

```mermaid
flowchart LR
    subgraph Publishers
        P1["Robot r042: pose telemetry"]
        P2["Robot r042: battery state"]
    end
    B(("Broker<br/>topic matching, sessions,<br/>retained store, ACLs"))
    subgraph Subscribers
        S1["Fleet manager"]
        S2["Historian ingest"]
        S3["Dashboard via WebSocket"]
    end
    P1 -->|"PUBLISH telemetry/pose"| B
    P2 -->|"PUBLISH telemetry/battery"| B
    B -->|"filter amr/+/telemetry/+"| S1
    B -->|"filter amr/+/telemetry/+"| S2
    B -->|"filter amr/r042/#"| S3
```

#### Transport Options

| Transport | Typical Port | Notes |
| --- | --- | --- |
| TCP | 1883 | Plaintext, acceptable only on trusted loopback or isolated segments |
| TCP + TLS | 8883 | Default for production; supports mutual TLS (mTLS) with per-device certificates |
| WebSocket (optionally with TLS) | Broker-specific (commonly 8083, 8084, 9001, or 443 behind a proxy) | Browser dashboards and web tooling |
| QUIC | Broker-specific | Offered by some brokers; helps with connection migration for mobile robots. Verify support in your broker and client versions. |

### Reference Topology for Robot Fleets

A common architecture places a **site broker** inside each plant or warehouse and a **cloud broker cluster** above it. The site broker keeps local operation independent of the uplink. A bridge forwards selected topics in each direction.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="100%" role="img" aria-label="Fleet Messaging Topology (svg_diagram)" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Fleet Messaging Topology (svg_diagram)</title>
<rect width="800" height="440" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a202c">Fleet Messaging Topology (svg_diagram)</text>
<rect x="10" y="50" width="380" height="290" rx="10" fill="none" stroke="#718096" stroke-dasharray="6 4" />
<text x="22" y="70" fill="#4a5568" font-size="12">Plant network (local autonomy continues if uplink drops)</text>
<rect x="30" y="90" width="140" height="50" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="100" y="120" text-anchor="middle" fill="#1a202c">AMR r041</text>
<rect x="30" y="160" width="140" height="50" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="100" y="190" text-anchor="middle" fill="#1a202c">AMR r042</text>
<rect x="30" y="230" width="140" height="50" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="100" y="260" text-anchor="middle" fill="#1a202c">Arm cell A1 (PLC gateway)</text>
<rect x="225" y="130" width="150" height="110" rx="8" fill="#e3edf9" stroke="#4a5568" />
<text x="300" y="165" text-anchor="middle" font-weight="bold" fill="#1a202c">Site Broker</text>
<text x="300" y="187" text-anchor="middle" fill="#1a202c">Mosquitto / NanoMQ</text>
<text x="300" y="209" text-anchor="middle" font-size="12" fill="#1a202c">TLS, ACLs, persistence</text>
<line x1="170" y1="115" x2="225" y2="160" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="170" y1="185" x2="225" y2="185" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="170" y1="255" x2="225" y2="210" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="200" y="325" text-anchor="middle" font-size="12" fill="#4a5568">Robots dial out only; no inbound ports on robots</text>
<rect x="450" y="130" width="150" height="110" rx="8" fill="#fdf1e3" stroke="#4a5568" />
<text x="525" y="165" text-anchor="middle" font-weight="bold" fill="#1a202c">Cloud Broker Cluster</text>
<text x="525" y="187" text-anchor="middle" fill="#1a202c">EMQX / HiveMQ</text>
<text x="525" y="209" text-anchor="middle" font-size="12" fill="#1a202c">shared subscriptions</text>
<line x1="375" y1="185" x2="450" y2="185" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="412" y="175" text-anchor="middle" font-size="12" fill="#1a202c">bridge</text>
<rect x="650" y="90" width="140" height="50" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="720" y="120" text-anchor="middle" fill="#1a202c">Fleet Manager</text>
<rect x="650" y="160" width="140" height="50" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="720" y="190" text-anchor="middle" fill="#1a202c">Time-Series DB</text>
<rect x="650" y="230" width="140" height="50" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="720" y="260" text-anchor="middle" fill="#1a202c">Dashboards (WebSocket)</text>
<line x1="600" y1="170" x2="650" y2="115" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<line x1="600" y1="185" x2="650" y2="185" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="200" x2="650" y2="255" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arr)" />
<text x="400" y="385" text-anchor="middle" font-size="12" fill="#1a202c">Uplink: status (retained), telemetry (QoS 0), event (QoS 1). Downlink: cmd (QoS 1, with expiry).</text>
<text x="400" y="405" text-anchor="middle" font-size="12" fill="#1a202c">Topic ACLs are scoped per robot identity.</text>
</svg>

**Key Points**

- The site broker isolates the plant from WAN outages. Local consumers keep working when the uplink fails.
- The bridge forwards only the topics that need to leave the site, which limits bandwidth and exposure.
- Cloud-side consumers use shared subscriptions to scale ingestion horizontally.

### Protocol Fundamentals

#### Control Packet Types

| Type ID | Packet | Direction | Purpose |
| --- | --- | --- | --- |
| 1 | CONNECT | Client → Broker | Open a session (client ID, keep alive, credentials, Will) |
| 2 | CONNACK | Broker → Client | Accept or refuse; reports whether a session was resumed |
| 3 | PUBLISH | Both | Carry an application message |
| 4 | PUBACK | Both | QoS 1 acknowledgment |
| 5 | PUBREC | Both | QoS 2, step 1: received |
| 6 | PUBREL | Both | QoS 2, step 2: release |
| 7 | PUBCOMP | Both | QoS 2, step 3: complete |
| 8 | SUBSCRIBE | Client → Broker | Register topic filters |
| 9 | SUBACK | Broker → Client | Granted QoS or failure per filter |
| 10 | UNSUBSCRIBE | Client → Broker | Remove filters |
| 11 | UNSUBACK | Broker → Client | Confirm removal |
| 12 | PINGREQ | Client → Broker | Keep-alive probe |
| 13 | PINGRESP | Broker → Client | Keep-alive response |
| 14 | DISCONNECT | Both (Client → Broker only in 3.1.1) | Graceful close |
| 15 | AUTH | Both (5.0 only) | Enhanced authentication exchange |

#### Fixed Header and Remaining Length

Every packet begins with a one-byte header containing the packet type (high 4 bits) and type-specific flags (low 4 bits). It is followed by a variable-length **Remaining Length** field of 1 to 4 bytes. For PUBLISH, the flags are DUP (bit 3), QoS (bits 2–1), and RETAIN (bit 0).

Remaining Length uses a base-128 variable-length encoding. Each byte carries 7 value bits, and the high bit signals that another byte follows:

$$L = \sum_{i=0}^{k-1} (b_i \,\&\, 127)\cdot 128^{i}$$

| Bytes | Value Range |
| --- | --- |
| 1 | 0 to 127 |
| 2 | 128 to 16,383 |
| 3 | 16,384 to 2,097,151 |
| 4 | 2,097,152 to 268,435,455 |

The maximum encodable packet body is $268{,}435{,}455$ bytes (about 256 MiB). Brokers normally enforce much lower limits (for example, Mosquitto's `message_size_limit` option, or the 5.0 Maximum Packet Size property).

A PINGREQ is two bytes on the wire: `0xC0 0x00`.

#### Connection Lifecycle and Keep Alive

1. The client opens a TCP (and optionally TLS) connection.
2. The client sends CONNECT with a client identifier, keep-alive interval $K$ (seconds, a 16-bit value), credentials, optional Will, and session flags.
3. The broker replies with CONNACK containing a return or reason code and a Session Present flag.
4. The client exchanges PUBLISH, SUBSCRIBE, and acknowledgment packets.
5. If no other traffic flows within $K$ seconds, the client sends PINGREQ.
6. The broker must disconnect a client if it receives no packet within $1.5K$.

$$T_{detect} \le 1.5 \cdot K$$

The Keep Alive value therefore sets the upper bound on how long the broker takes to notice a silently dead peer, and hence when the Last Will is published. [Inference] For mobile robots on Wi-Fi or cellular links, values in the 10–30 second range are a common starting point. Shorter values detect failures faster but increase ping traffic and the risk of false disconnects on jittery links.

#### Worked Example: Packet Size Arithmetic

For an MQTT 3.1.1 PUBLISH, the packet size is:

$$S_{pub} = 1 + n_{RL} + 2 + |t| + 2\cdot[q>0] + |p|$$

where $n_{RL}$ is the number of Remaining Length bytes, $|t|$ is the topic length in bytes, $q$ is the QoS level, and $|p|$ is the payload length. In MQTT 5.0, add at least 1 byte for the property-length field (more if properties are present).

**Example**

Topic `acme/plant1/...` is too long for a clean count, so use a shorter one: `fleet/s1/r042/telemetry/pose`, which is 28 bytes. The payload is a 32-byte binary pose message published at $f = 50$ Hz.

```text
QoS 0:  1 (header) + 1 (remaining length) + 2 (topic length) + 28 (topic) + 32 (payload) = 64 bytes
QoS 1:  64 + 2 (packet identifier) = 66 bytes, plus a 4-byte PUBACK = 70 bytes per message round trip
```

**Output**

```text
QoS 0 bandwidth at 50 Hz: 64 * 50 = 3,200 B/s   (about 25.6 kbit/s at the MQTT layer)
QoS 1 bandwidth at 50 Hz: (66 + 4) * 50 = 3,500 B/s (about 28 kbit/s at the MQTT layer)
```

These figures exclude TCP/IP and TLS record overhead. At small payload sizes, that lower-layer overhead often exceeds the MQTT overhead, so measure real wire usage before sizing links.

### Topics and Wildcards

#### Rules

- Topics are case-sensitive UTF-8 strings with levels separated by `/`.
- A topic or filter must contain at least one character.
- Publishers use concrete topic names only. Wildcards are valid only in subscription filters.
- `+` matches exactly one level. `sensors/+/temp` matches `sensors/a/temp` but not `sensors/a/b/temp`.
- `#` matches any number of levels, including zero, and must be the last character. `sensors/#` matches `sensors` and `sensors/a/b`.
- Topics beginning with `$` (for example `$SYS/#`) are reserved for broker use. Wildcards at the first level do not match them. `$SYS` content is implementation-specific.
- A leading or trailing `/` creates an empty level. Avoid both.
- Topic names are limited to 65,535 bytes, but brokers and operators typically restrict depth and length far below that.

#### Namespace Design for Robotics

A stable, hierarchical convention keeps ACLs, bridging rules, and subscriptions simple:

```text
{org}/{site}/{asset_class}/{asset_id}/{category}/{stream}
acme/plant1/amr/r042/telemetry/pose
acme/plant1/amr/r042/status
acme/plant1/amr/r042/cmd/mission
```

| Message Class | Topic Suffix | QoS | Retain | Notes |
| --- | --- | --- | --- | --- |
| Presence | `status` | 1 | Yes | Paired with a retained Last Will |
| High-rate telemetry | `telemetry/pose` | 0 | No | Latest-value semantics, loss tolerated |
| State snapshot | `state` | 1 | Yes | Low rate, "reported" state |
| Events and alarms | `event/fault` | 1 | No | Include a unique event ID for deduplication |
| Commands | `cmd/mission` | 1 | **Never** | Include ID and expiry, require acknowledgment |
| Desired configuration | `cfg` | 1 | Yes | A robot that reconnects later receives the current target |
| Responses | `resp/{requester}` | 1 | No | Correlated to the request |
| Bulk reference | `blob/ref` | 1 | No | Carries a URL or object key, not the data |

**Design guidelines**

- Put the asset identifier in the topic so ACLs can use identity templates.
- Keep the data class (telemetry, event, cmd) as a distinct level so permissions can be granted per class.
- Do not encode high-cardinality or unbounded values (timestamps, sequence numbers, request UUIDs) in topic names for data topics, because each distinct topic consumes broker memory and subscription-tree nodes. Per-request response topics should be bounded (per requester, not per request).
- Use lowercase ASCII, avoid spaces, and consider a version indicator (for example a `v1` level or a payload field) so schemas can evolve.
- Never retain commands. A retained motion command would be replayed to any client that subscribes later, including a robot that reconnects after a long outage.

### Quality of Service

QoS is negotiated **per hop**, between a client and the broker, rather than end to end. The delivered QoS for a subscriber is the minimum of the publisher's QoS and the subscription's granted QoS:

$$QoS_{delivered} = \min(QoS_{pub},\; QoS_{sub})$$

#### QoS 0: At Most Once

The sender transmits PUBLISH once with no acknowledgment. Delivery relies only on the underlying TCP connection. If the connection drops, the message can be lost. This level has the lowest overhead and latency and suits high-rate telemetry where the next sample supersedes the last.

#### QoS 1: At Least Once

The sender stores the PUBLISH and retransmits it (with DUP set) until it receives PUBACK. The receiver may therefore see duplicates, so consumers must be idempotent.

```mermaid
sequenceDiagram
    participant P as Publisher
    participant B as Broker
    participant S as Subscriber
    P->>B: PUBLISH QoS1 PacketId 7
    B-->>P: PUBACK 7
    B->>S: PUBLISH QoS1 PacketId 3
    S-->>B: PUBACK 3
    Note over P,B: If PUBACK is lost, the sender retransmits with DUP flag set
```

#### QoS 2: Exactly Once (Per Hop)

A four-packet handshake ensures the receiver processes the message once, even if packets are retransmitted. The receiver remembers the packet identifier between PUBREC and PUBREL so a retransmitted PUBLISH is not processed twice.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: PUBLISH QoS2 PacketId 9
    R-->>S: PUBREC 9
    S->>R: PUBREL 9
    R-->>S: PUBCOMP 9
    Note over S,R: Receiver stores the message on PUBLISH and releases it on PUBREL
```

#### Practical Considerations

- **Per-hop semantics.** "Exactly once" covers the client-to-broker and broker-to-client hops separately. It does not make a downstream database write or a robot action idempotent. Application-level IDs remain necessary.
- **DUP flag.** DUP indicates a retransmission attempt, not a reliable duplicate filter. Deduplicate with application identifiers.
- **Ordering.** For a given publisher, topic, and QoS, messages are delivered in order. No global ordering exists across topics or across publishers.
- **Inflight window.** Clients and brokers cap the number of unacknowledged QoS 1/2 messages (MQTT 5.0 negotiates this as Receive Maximum; many brokers and libraries also expose a local limit). With window size $W$ and round-trip time $RTT$, the maximum sustained rate for QoS 1 is approximately:

$$\lambda_{max} \approx \frac{W}{RTT}$$

With $W = 20$ and $RTT = 100$ ms, this gives about $200$ messages per second per direction per client. QoS 2 holds each window slot for roughly two round trips, so its ceiling is about half of that. Actual limits depend on broker and client implementation and may vary.

- **Downgrading.** The broker may grant a lower QoS than requested in SUBACK. Check the granted values.
- **QoS cost.** Higher QoS increases packet count, state storage, and latency. Using QoS 2 for everything is a common anti-pattern. Most robotics workloads use QoS 0 for streams and QoS 1 for commands and events.
- **Managed brokers.** Some managed cloud MQTT services restrict QoS 2 or other features. Verify the feature matrix of the service you target.

### Sessions and Persistence

A **session** is the state associated with a client identifier that spans one or more network connections.

**What a session holds**

- The client's subscriptions.
- QoS 1/2 messages sent to the client that are not yet acknowledged.
- QoS 1/2 messages queued while the client was offline (and QoS 0 messages only if the broker is configured to queue them, for example Mosquitto's `queue_qos0_messages`).
- QoS 2 handshake state.

**MQTT 3.1.1 (Clean Session flag)**

- `cleanSession = true`: discard prior session state on connect and on disconnect.
- `cleanSession = false`: the broker keeps state across connections. CONNACK indicates whether a session was present.

**MQTT 5.0 (Clean Start plus Session Expiry Interval)**

- `Clean Start = 1` discards existing state at connect. `0` resumes it if present.
- `Session Expiry Interval` sets how long (in seconds) the broker retains state after disconnect. `0` ends the session at disconnect. `0xFFFFFFFF` means it never expires.
- This replaces the all-or-nothing 3.1.1 model and lets operators bound broker storage for devices that vanish permanently.

**Operational notes**

- Check `Session Present` after connecting and resubscribe only if the session was not resumed.
- Bound queue sizes (for example `max_queued_messages` in Mosquitto) so an offline robot cannot exhaust broker memory.
- **Client identifier uniqueness is critical.** When a second connection presents an identifier already in use, the broker disconnects the first (session takeover, reason code `0x8E` in MQTT 5.0). Two devices sharing an ID will repeatedly evict each other. Bind client IDs to certificate identity.
- Persistent sessions and queued commands interact with command freshness. Use Message Expiry Interval (MQTT 5.0) or an application-level expiry timestamp so a robot does not execute a stale command after reconnecting.

### Retained Messages

When a PUBLISH has the RETAIN flag set, the broker stores it as the last known message for that exact topic (any QoS). It delivers that message immediately to any new subscription whose filter matches.

- Only one retained message exists per topic. A new retained publish replaces the old one.
- Publishing a zero-length payload with RETAIN set clears the retained message.
- By default, the RETAIN flag is cleared on messages forwarded to already-existing subscribers. It is set only on messages delivered because of a new subscription. MQTT 5.0's Retain As Published subscription option can preserve the flag, which is useful for bridges.
- MQTT 5.0 Retain Handling options control whether retained messages are sent on subscribe: always, only for a new subscription, or never.
- Retained messages are global to the topic, not per client, so ACLs must restrict who may publish retained data to a given topic.
- Subscribing to a broad wildcard can trigger a burst of retained deliveries. Avoid `#` subscriptions on large namespaces.

**Appropriate uses:** presence (`status`), last-known state, desired configuration, and device capabilities. **Inappropriate uses:** commands, one-shot events, and high-rate streams.

### Last Will and Testament and Presence

At CONNECT, a client can register a **Will**: a topic, payload, QoS, and retain flag. The broker publishes the Will if the connection ends abnormally, meaning a network failure, keep-alive timeout, protocol error, or the client closing without a normal DISCONNECT. A normal DISCONNECT discards the Will (in MQTT 5.0, the client can request that the Will still be sent by using reason code `0x04`).

The standard presence pattern combines a retained Will and a retained "online" message:

```mermaid
sequenceDiagram
    participant R as Robot r042
    participant B as Broker
    participant F as Fleet manager
    F->>B: SUBSCRIBE status filter
    R->>B: CONNECT with Will status offline retained
    B-->>R: CONNACK
    R->>B: PUBLISH status online retained
    B->>F: PUBLISH status online
    Note over R,B: Wi-Fi drops and no DISCONNECT is sent
    B->>B: Keep alive timeout after 1.5 x K
    B->>F: PUBLISH Will status offline retained
```

**MQTT 5.0 Will Delay Interval.** The broker waits the specified number of seconds before publishing the Will, and cancels it if the client reconnects in time. This suppresses "offline/online" flapping caused by brief Wi-Fi roaming events.

**Consumer guidance.** Treat presence as eventually consistent and debounce alerts. A graceful shutdown should publish an explicit retained `offline` state before sending DISCONNECT.

### MQTT 5.0 Features

MQTT 5.0 is not wire-compatible with 3.1.1, so both client and broker must support it. It is generally the better choice when available. MQTT 3.1.1 remains common on constrained microcontrollers and older gateways.

| Feature | Description | Robotics Use |
| --- | --- | --- |
| Reason codes and reason strings | Most acknowledgments and DISCONNECT carry a reason code | Precise diagnostics (for example "not authorized" vs. "quota exceeded") |
| User Properties | Key-value metadata on most packets | Trace IDs, schema versions, robot firmware version |
| Session / Message Expiry | Bound session lifetime and message lifetime | Drop stale commands, reclaim broker memory |
| Topic Alias | Replace long topic strings with a 2-byte alias after first use | Saves bandwidth on high-rate streams over cellular |
| Shared Subscriptions | Load-balance a stream across a consumer group | Scale ingestion workers |
| Request/Response | Response Topic and Correlation Data properties | Command acknowledgment, remote queries |
| Flow control | Receive Maximum and Maximum Packet Size | Protect constrained robots and brokers from overload |
| Subscription options | No Local, Retain As Published, Retain Handling | Bridge loop prevention and retained message control |
| Payload Format Indicator and Content Type | Declare UTF-8 vs. binary and a MIME type | Mixed JSON and Protobuf deployments |
| Will Delay Interval | Delay Will publication | Tolerate brief link outages |
| Enhanced Authentication | AUTH packets for challenge/response (SASL-style) | Stronger credential schemes |
| Server-assigned client ID, Server Keep Alive, Server Reference | Broker can influence client parameters or redirect | Operational control and load balancing |

**Selected reason codes**

| Code | Meaning |
| --- | --- |
| `0x00` | Success |
| `0x04` | Disconnect with Will Message |
| `0x80` | Unspecified error |
| `0x87` | Not authorized |
| `0x8D` | Keep Alive timeout |
| `0x8E` | Session taken over |
| `0x97` | Quota exceeded |
| `0x99` | Payload format invalid |

### Shared Subscriptions and Fan-Out

A normal subscription delivers every matching message to every subscriber. A **shared subscription** uses a filter of the form `$share/{group}/{filter}` and delivers each message to **one** member of the group.

```text
$share/ingest/acme/+/amr/+/telemetry/#
```

- Backend ingestion workers join the same group to share the load.
- Ordering across the group is not preserved, because messages are distributed among members.
- What happens to unacknowledged messages when a group member disconnects (redelivery to another member or wait for the same member) is implementation-specific and may vary by broker.
- Shared subscriptions are an MQTT 5.0 feature. Some brokers also offer them for 3.1.1 clients as an extension.

### Payload Design and Serialization

MQTT does not constrain payload format. It carries opaque bytes.

| Format | Size | Schema | Human Readable | Notes |
| --- | --- | --- | --- | --- |
| JSON | Largest | Optional (JSON Schema) | Yes | Simplest for dashboards and debugging |
| MessagePack | Smaller | None | No | Drop-in binary JSON |
| CBOR | Smaller | Optional (CDDL) | No | Common in constrained IoT |
| Protocol Buffers | Smallest typically | Required (`.proto`) | No | Strong typing, schema evolution rules |
| Custom binary | Minimal | Own spec | No | Highest effort, use only when necessary |

For a pose with three single-precision floats and a 64-bit timestamp, Protocol Buffers uses roughly 24 bytes, while an equivalent JSON object is typically over 50 bytes. These figures are approximate and depend on field names and number formatting.

**Message envelope**

Use a consistent envelope so consumers can detect gaps, order, and schema version:

```json
{
  "v": 1,
  "id": "r042",
  "seq": 18233,
  "t_ns": 1767225600123456789,
  "type": "pose",
  "data": { "x": 12.41, "y": -3.07, "yaw": 1.571, "frame": "map" }
}
```

- Include a **source timestamp** from the originating clock (with NTP or PTP synchronization) rather than relying on broker receive time.
- Include a **sequence number** so consumers can detect loss on QoS 0 streams.
- Include a **schema version** and plan for forward and backward compatibility.
- MQTT 5.0 Content Type and Payload Format Indicator can describe the encoding, and User Properties can carry metadata outside the payload.

**Sparkplug B**

Eclipse Sparkplug is a specification layered on MQTT for industrial automation. It defines a topic namespace, a Protocol Buffers payload format, and state management. The namespace is:

```text
spBv1.0/{group_id}/{message_type}/{edge_node_id}/[{device_id}]
```

Message types include NBIRTH/NDEATH (node birth and death), DBIRTH/DDEATH (device birth and death), NDATA/DDATA (data), NCMD/DCMD (commands), and STATE (the primary host application's state). Birth certificates publish the full set of metrics, and death certificates (implemented with LWT) signal loss. Sparkplug is useful when integrating with SCADA and MES systems that expect it, while custom namespaces give more freedom for robot-specific data.

**Large data (claim-check pattern)**

Images, point clouds, and map files are poorly suited to MQTT. Large messages occupy a connection and cause head-of-line blocking for control traffic on the same TCP stream. Publish a small metadata message containing a URL or object-store key (for example a pre-signed URL), and move the bulk data over HTTP, object storage, a video transport, or a dedicated streaming middleware.

### Command, Control, and State Patterns

#### Separate Telemetry, State, Events, and Commands

Different message classes have different semantics (see the QoS table above). Keeping them on distinct topic branches lets you apply different QoS, retention, ACLs, bridging rules, and rate limits to each.

#### Request/Response

**MQTT 5.0 native approach:** the requester sets Response Topic and Correlation Data in the PUBLISH properties, and the responder publishes the reply to the Response Topic with the same Correlation Data.

**MQTT 3.1.1 convention:** embed a reply topic and request ID in the payload, or use a fixed `.../cmd/req` and `.../cmd/resp` topic pair.

In both cases, the requester must subscribe to its response topic **before** sending the request, apply a timeout, and tolerate duplicates.

#### Desired and Reported State

A robust pattern borrowed from "device shadow" designs:

- The controller publishes **desired** state or configuration (retained) to `.../cfg`.
- The robot publishes **reported** state (retained) to `.../state`.
- A reconciler compares them and acts on differences.

Because both are retained, a robot that reconnects immediately receives its target configuration, and a controller that restarts immediately sees the last reported state.

#### Idempotency, Expiry, and Acknowledgment

- Give each command a unique ID. The robot caches recent IDs and results, and re-acknowledges rather than re-executes a duplicate.
- Set an expiry (MQTT 5.0 Message Expiry Interval, plus an application-level deadline) so stale commands are discarded.
- Acknowledge acceptance, progress, and completion as separate events when the task is long-running.

**Safety boundary.** MQTT is unsuitable for hard real-time control loops and safety functions. An emergency stop, safety-rated speed monitoring, and collision avoidance should be implemented with dedicated safety hardware or local safety-rated networks, with MQTT used only for supervisory commands and monitoring.

### Security

**Threats and mitigations**

| Threat | Mitigation |
| --- | --- |
| Eavesdropping or tampering in transit | TLS 1.2 or later (prefer 1.3), with server certificate and hostname validation |
| Device impersonation | Mutual TLS with a unique X.509 certificate per robot, keys held in a TPM or secure element where available |
| Over-broad access | Topic ACLs with least privilege, scoped by authenticated identity |
| Session hijack through client ID reuse | Bind client ID to certificate identity and reject mismatches |
| Compromised or untrusted broker | Payload-level signing or encryption (for example JWS or COSE) for sensitive commands |
| Resource exhaustion or abuse | Limits on connections, packet size, subscriptions per client, topic depth, message rate, and queue size |
| Credential lifecycle failures | Automated enrollment (for example EST, RFC 7030), short-lived certificates or rotation, revocation via CRL or OCSP |
| Retained message poisoning | Restrict publish rights on retained topics |

**Additional notes**

- Robots initiate outbound connections only, so no inbound ports need to be opened on them.
- Many brokers support token-based authentication (for example JWT in the password field) and external authorization backends. These mechanisms are broker-specific.
- MQTT 5.0 Enhanced Authentication enables challenge/response schemes through AUTH packets.
- Log and alert on authentication failures, unexpected subscription patterns, and connection storms.
- Default broker settings vary by version. For example, recent Mosquitto versions restrict unconfigured listeners to local connections and require explicit authentication settings. Review your broker's defaults for your version.

### Brokers and Deployment

| Broker | Implementation | Strengths | Typical Role |
| --- | --- | --- | --- |
| Eclipse Mosquitto | C | Lightweight, easy configuration, bridging, widely used | Edge or site broker, development |
| EMQX | Erlang/OTP | Clustering, MQTT 5.0, rule engine, high connection counts | Cloud or core broker |
| HiveMQ | Java | Enterprise clustering, extension SDK (Community Edition is open source) | Enterprise deployments |
| VerneMQ | Erlang/OTP | Clustering, MQTT 5.0 | Cloud or core broker |
| NanoMQ | C | Edge-focused, multi-threaded, bridging | Gateways and edge nodes |
| RabbitMQ (MQTT plugin) | Erlang/OTP | Unifies AMQP and MQTT in one broker; native MQTT 5.0 in newer releases | Mixed-protocol environments |

Capabilities such as MQTT 5.0 coverage, clustering, QoS 2 handling, and persistence differ across brokers and versions. Verify against current documentation. [Unverified] Relative throughput and latency comparisons between brokers depend heavily on hardware, QoS, payload size, and subscription fan-out, so benchmark with your own workload.

**Clustering versus bridging**

- **Clustering** presents multiple broker nodes as one logical broker for horizontal scale and high availability. It is supported natively by brokers such as EMQX, HiveMQ, and VerneMQ.
- **Bridging** connects independent brokers by having one broker act as a client of another and forward selected topics. It suits edge-to-cloud topologies. Avoid loops by using disjoint topic mappings or prefix rewriting for bidirectional bridges, and consider MQTT 5.0 No Local on bridge subscriptions where supported.

#### Example: Mosquitto Site Broker Configuration

```conf
per_listener_settings true

listener 8883
protocol mqtt
cafile   /etc/mosquitto/certs/ca.crt
certfile /etc/mosquitto/certs/broker.crt
keyfile  /etc/mosquitto/certs/broker.key
require_certificate true
use_identity_as_username true
allow_anonymous false
acl_file /etc/mosquitto/acl

persistence true
persistence_location /var/lib/mosquitto/
max_queued_messages 1000
max_inflight_messages 20
message_size_limit 262144
```

With `use_identity_as_username true`, the client certificate's common name becomes the username, which the ACL can reference as `%u`. Option names and defaults may vary across Mosquitto versions.

#### Example: ACL File

```conf
# Robots: identity comes from the certificate common name, for example r042
pattern write acme/plant1/amr/%u/status
pattern write acme/plant1/amr/%u/state
pattern write acme/plant1/amr/%u/telemetry/#
pattern write acme/plant1/amr/%u/event/#
pattern write acme/plant1/amr/%u/resp/#
pattern read  acme/plant1/amr/%u/cmd/#
pattern read  acme/plant1/amr/%u/cfg

# Fleet manager
user fleetmgr
topic read  acme/plant1/amr/+/status
topic read  acme/plant1/amr/+/state
topic read  acme/plant1/amr/+/telemetry/#
topic read  acme/plant1/amr/+/event/#
topic read  acme/plant1/amr/+/resp/#
topic write acme/plant1/amr/+/cmd/#
topic write acme/plant1/amr/+/cfg
```

#### Example: Site-to-Cloud Bridge

```conf
connection site-plant1-to-cloud
address cloud-broker.example.com:8883
bridge_cafile   /etc/mosquitto/certs/ca.crt
bridge_certfile /etc/mosquitto/certs/bridge.crt
bridge_keyfile  /etc/mosquitto/certs/bridge.key
remote_clientid bridge-plant1
cleansession false
start_type automatic
try_private true
keepalive_interval 30

topic acme/plant1/amr/+/status      out 1
topic acme/plant1/amr/+/state       out 1
topic acme/plant1/amr/+/event/#     out 1
topic acme/plant1/amr/+/telemetry/# out 0
topic acme/plant1/amr/+/cmd/#       in  1
topic acme/plant1/amr/+/cfg         in  1
```

Each `topic` line takes a pattern, a direction (`out`, `in`, or `both`), and a QoS level. Bridge options may vary across versions, and bridge protocol version settings differ between 3.1.1 and 5.0.

### Client Implementation

Widely used client libraries include Eclipse Paho (C, C++, Python, Java, Go, embedded C), libmosquitto, MQTT.js, rumqttc (Rust), the HiveMQ MQTT Client (Java), ESP-IDF's `esp-mqtt`, and Zephyr's MQTT library.

#### Example: Robot Agent (Python, paho-mqtt 2.x, MQTT 5.0)

```python
#!/usr/bin/env python3
"""Robot-side MQTT 5.0 agent: presence, telemetry, and command handling."""
import json
import time

import paho.mqtt.client as mqtt
from paho.mqtt.packettypes import PacketTypes
from paho.mqtt.properties import Properties

BROKER_HOST = "broker.plant1.example.com"
BROKER_PORT = 8883
ROBOT_ID = "r042"
BASE = f"acme/plant1/amr/{ROBOT_ID}"

seen_commands = {}  # command id -> cached result (bound this cache in production)


def execute(cmd):
    # Dispatch to the robot application. Keep this fast and non-blocking.
    return {"id": cmd["id"], "status": "accepted"}


def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        print(f"connect refused: {reason_code}")
        return
    client.publish(f"{BASE}/status",
                   json.dumps({"state": "online", "fw": "1.8.2"}),
                   qos=1, retain=True)
    if not flags.session_present:  # subscriptions persist inside a resumed session
        client.subscribe(f"{BASE}/cmd/#", qos=1)


def on_disconnect(client, userdata, disconnect_flags, reason_code, properties):
    print(f"disconnected: {reason_code}")


def on_message(client, userdata, msg):
    try:
        cmd = json.loads(msg.payload)
        cmd_id = cmd["id"]
    except (ValueError, KeyError, TypeError):
        return  # drop malformed commands
    if cmd_id not in seen_commands:  # idempotent handling of QoS 1 duplicates
        seen_commands[cmd_id] = execute(cmd)

    props = getattr(msg, "properties", None)
    response_topic = getattr(props, "ResponseTopic", None) if props is not None else None
    if response_topic:
        out_props = Properties(PacketTypes.PUBLISH)
        corr = getattr(props, "CorrelationData", None)
        if corr:
            out_props.CorrelationData = corr
        client.publish(response_topic, json.dumps(seen_commands[cmd_id]),
                       qos=1, properties=out_props)


def main():
    client = mqtt.Client(
        mqtt.CallbackAPIVersion.VERSION2,
        client_id=f"amr-{ROBOT_ID}",
        protocol=mqtt.MQTTv5,
    )
    client.tls_set(ca_certs="/etc/robot/ca.crt",
                   certfile="/etc/robot/robot.crt",
                   keyfile="/etc/robot/robot.key")

    will_props = Properties(PacketTypes.WILLMESSAGE)
    will_props.WillDelayInterval = 15  # tolerate brief Wi-Fi roaming gaps
    client.will_set(f"{BASE}/status", json.dumps({"state": "offline"}),
                    qos=1, retain=True, properties=will_props)

    client.on_connect = on_connect
    client.on_disconnect = on_disconnect
    client.on_message = on_message
    client.reconnect_delay_set(min_delay=1, max_delay=60)

    connect_props = Properties(PacketTypes.CONNECT)
    connect_props.SessionExpiryInterval = 3600  # keep session for up to 1 hour
    client.connect_async(BROKER_HOST, BROKER_PORT, keepalive=20,
                         clean_start=False, properties=connect_props)
    client.loop_start()

    seq = 0
    try:
        while True:
            seq += 1
            sample = {"v": 1, "seq": seq, "t_ns": time.time_ns(),
                      "x": 12.41, "y": -3.07, "yaw": 1.571}
            client.publish(f"{BASE}/telemetry/pose", json.dumps(sample), qos=0)
            time.sleep(0.2)
    finally:
        # Graceful shutdown: a normal DISCONNECT discards the Will, so publish "offline" first.
        info = client.publish(f"{BASE}/status", json.dumps({"state": "offline"}),
                              qos=1, retain=True)
        info.wait_for_publish(timeout=5)
        client.disconnect()
        client.loop_stop()


if __name__ == "__main__":
    main()
```

Library behavior, such as how QoS 0 and QoS 1 publishes are handled while disconnected, may vary by client library and version. Test it against your target version.

#### Example: Controller Sending a Request

```python
import json
import uuid

from paho.mqtt.packettypes import PacketTypes
from paho.mqtt.properties import Properties


def send_goto(client, robot_id, target):
    cmd_id = str(uuid.uuid4())
    props = Properties(PacketTypes.PUBLISH)
    props.ResponseTopic = f"acme/plant1/amr/{robot_id}/resp/fleetmgr"
    props.CorrelationData = cmd_id.encode()
    props.MessageExpiryInterval = 30  # discard if undelivered after 30 s
    client.publish(
        f"acme/plant1/amr/{robot_id}/cmd/mission",
        json.dumps({"id": cmd_id, "type": "goto", "target": target}),
        qos=1,
        properties=props,
    )
    return cmd_id
```

The controller must subscribe to `acme/plant1/amr/+/resp/fleetmgr` before sending and apply a timeout while waiting for the correlated reply.

#### Command-Line Tools

```bash
# Watch all robot status messages (single quotes prevent shell expansion of special characters)
mosquitto_sub -h localhost -p 1883 -v -t 'acme/plant1/amr/+/status'

# Send a command with QoS 1
mosquitto_pub -h localhost -t 'acme/plant1/amr/r042/cmd/mission' -q 1 \
  -m '{"id":"c-1001","type":"goto","target":"dock_A"}'

# Clear a retained message by publishing a zero-length retained payload
mosquitto_pub -h localhost -t 'acme/plant1/amr/r042/status' -r -n

# Inspect broker statistics
mosquitto_sub -h localhost -t '$SYS/#' -v
```

**Output**

```text
acme/plant1/amr/r042/status {"state": "online", "fw": "1.8.2"}
acme/plant1/amr/r041/status {"state": "online", "fw": "1.8.2"}
```

### Integration with ROS 2 and Industrial Systems

#### ROS 2 Bridging

ROS 2 uses a middleware abstraction layer (RMW). Its default implementations are based on DDS (Data Distribution Service, an OMG data-centric publish/subscribe standard that uses the RTPS wire protocol with multicast-based discovery on a LAN). DDS excels inside a robot or LAN but is awkward across NAT, WAN links, and lossy networks. A **bridge node** runs on the robot or an edge gateway, subscribes to selected ROS 2 topics, converts them to compact MQTT payloads, and publishes them to the broker. The inverse path turns MQTT commands into ROS 2 messages. Existing bridge packages are available, and their features and distro support vary, so verify them before adopting one.

```mermaid
flowchart LR
    subgraph Robot["Robot host (DDS domain)"]
        N["Navigation stack"] -->|"pose, battery"| Br["MQTT bridge node"]
        Br -->|"mission_request"| N
    end
    Br <-->|"MQTT 5 over TLS"| B["Site broker"]
    B <--> C["Fleet manager"]
```

**Bridge design guidance**

- Forward only the topics that need to leave the robot, and downsample high-rate streams (for example, summarize a 50 Hz IMU stream to 1 Hz).
- Convert to compact, versioned payloads and include source timestamps from the ROS clock.
- Map namespaces deliberately and avoid feedback loops (a topic the bridge publishes to MQTT must not be re-ingested back into the same ROS topic).
- Validate and rate-limit inbound commands before republishing them into ROS 2.
- Decouple the MQTT client thread from the ROS 2 executor using a thread-safe queue.

**Approximate QoS mapping**

| ROS 2 QoS Policy | MQTT Analogue | Caveat |
| --- | --- | --- |
| Reliability: BEST_EFFORT | QoS 0 | Close match |
| Reliability: RELIABLE | QoS 1 | MQTT QoS 1 may duplicate |
| Durability: TRANSIENT_LOCAL | Retained message | Last value only, not a history |
| Durability: VOLATILE | No retain | Close match |
| History: KEEP_LAST depth N | None directly | Approximated by broker queue limits |
| Lifespan | Message Expiry Interval | Similar intent |
| Liveliness | Keep alive plus Last Will | Loose analogue |

The semantics are not identical, so treat this as a starting point.

#### Example: ROS 2 to MQTT Bridge Node (rclpy)

```python
import json
import math
import queue

import paho.mqtt.client as mqtt
import rclpy
from geometry_msgs.msg import PoseStamped
from rclpy.node import Node
from rclpy.qos import HistoryPolicy, QoSProfile, ReliabilityPolicy
from std_msgs.msg import String


class MqttBridge(Node):
    def __init__(self):
        super().__init__("mqtt_bridge")
        self.declare_parameter("robot_id", "r042")
        self.declare_parameter("broker_host", "localhost")
        self.declare_parameter("publish_hz", 2.0)

        rid = self.get_parameter("robot_id").value
        self.base = f"acme/plant1/amr/{rid}"
        self.latest_pose = None
        self.inbound = queue.Queue(maxsize=100)

        sensor_qos = QoSProfile(history=HistoryPolicy.KEEP_LAST, depth=1,
                                reliability=ReliabilityPolicy.BEST_EFFORT)
        self.create_subscription(PoseStamped, "pose", self.on_pose, sensor_qos)
        self.mission_pub = self.create_publisher(String, "mission_request", 10)

        self.client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                                  client_id=f"bridge-{rid}",
                                  protocol=mqtt.MQTTv5)
        self.client.on_connect = self.on_mqtt_connect
        self.client.on_message = self.on_mqtt_message
        # Plain TCP to a local broker; use TLS for any non-loopback connection.
        self.client.connect_async(self.get_parameter("broker_host").value, 1883,
                                  keepalive=20)
        self.client.loop_start()

        period = 1.0 / float(self.get_parameter("publish_hz").value)
        self.create_timer(period, self.flush_telemetry)  # downsample to publish_hz
        self.create_timer(0.05, self.drain_inbound)      # hand commands to ROS thread

    def on_pose(self, msg):
        self.latest_pose = msg

    def flush_telemetry(self):
        msg = self.latest_pose
        if msg is None or not self.client.is_connected():
            return
        q = msg.pose.orientation
        yaw = math.atan2(2.0 * (q.w * q.z + q.x * q.y),
                         1.0 - 2.0 * (q.y * q.y + q.z * q.z))
        payload = {
            "v": 1,
            "t_ns": msg.header.stamp.sec * 1_000_000_000 + msg.header.stamp.nanosec,
            "frame": msg.header.frame_id,
            "x": msg.pose.position.x,
            "y": msg.pose.position.y,
            "yaw": yaw,
        }
        self.client.publish(f"{self.base}/telemetry/pose", json.dumps(payload), qos=0)
        self.latest_pose = None  # publish only fresh samples

    def on_mqtt_connect(self, client, userdata, flags, reason_code, properties):
        if not reason_code.is_failure:
            client.subscribe(f"{self.base}/cmd/mission", qos=1)

    def on_mqtt_message(self, client, userdata, msg):
        # Runs on the paho network thread: only enqueue, never touch ROS objects here.
        try:
            self.inbound.put_nowait(msg.payload.decode("utf-8"))
        except queue.Full:
            pass  # shed load; commands carry IDs and the sender can retry

    def drain_inbound(self):
        while True:
            try:
                text = self.inbound.get_nowait()
            except queue.Empty:
                return
            try:
                json.loads(text)
            except ValueError:
                self.get_logger().warn("dropping malformed command")
                continue
            self.mission_pub.publish(String(data=text))


def main():
    rclpy.init()
    node = MqttBridge()
    try:
        rclpy.spin(node)
    finally:
        node.client.loop_stop()
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

#### Industrial Systems

- **PLC and fieldbus gateways** (for example Node-RED or vendor gateways) translate between fieldbus or OPC UA data and MQTT topics.
- **OPC UA PubSub** defines an MQTT transport mapping, which lets OPC UA information models travel over a broker.
- **Sparkplug B** gives SCADA and MES systems a standard namespace and state model on top of MQTT.
- Keep deterministic control loops on the fieldbus or controller, and use MQTT for supervisory data, recipes, and events.

### Resilience for Mobile Robots

#### Reconnect Backoff with Jitter

After a connection loss, many robots reconnecting at the same moment can overload the broker. Use exponential backoff with full jitter:

$$t_k = \text{Uniform}\left(0,\; \min\left(t_{max},\; t_0 \cdot 2^{k}\right)\right)$$

where $k$ is the attempt number, $t_0$ the base delay, and $t_{max}$ the cap. Most client libraries expose this as a configurable delay range (for example `reconnect_delay_set` in paho). Brokers should also enforce connection-rate limits.

#### Offline Behavior

- **Telemetry:** prefer latest-value-only behavior, so the robot reports current state after reconnecting instead of replaying a stale backlog.
- **Events and alarms:** buffer locally in a bounded store (with a clear drop policy), publish with QoS 1 on reconnect, and include IDs so the consumer can deduplicate.
- **Commands:** use persistent sessions with message expiry, or an application-level deadline, to avoid executing outdated instructions.
- **Autonomy:** the robot's local behavior must remain safe and useful with no broker connection at all.

#### Network Issues

- **Wi-Fi roaming:** TCP connections often break when a robot changes access point or IP address. Combine reasonable keep-alive values, Will Delay Interval, and fast reconnection.
- **Half-open connections:** a peer can disappear without a TCP reset. Keep alive is the mechanism that eventually detects this, with detection time bounded by $1.5K$.
- **Head-of-line blocking:** a large or retransmitted packet delays every message behind it on the same TCP stream. Isolate bulk or low-priority traffic from control traffic by using separate connections, and avoid large payloads.
- **Mobile networks:** consider Topic Aliases and compact payload formats to reduce data usage, and QUIC-based transport where your broker and client support it.

### Observability and Testing

**Broker metrics**

Brokers commonly publish statistics under `$SYS` topics. The content is implementation-specific, and names differ by broker and version. Mosquitto examples include:

```text
$SYS/broker/clients/connected
$SYS/broker/clients/total
$SYS/broker/messages/received
$SYS/broker/messages/sent
$SYS/broker/subscriptions/count
```

Many brokers also expose Prometheus-compatible metrics endpoints or management APIs. Track connected clients, connection rate, authentication failures, inflight and queued message counts, dropped messages, retained message count, and per-listener bandwidth.

**Latency measurement**

- One-way latency using a source timestamp requires synchronized clocks (NTP or PTP): $L = t_{recv} - t_{src}$.
- Without clock synchronization, measure round-trip time by echoing a message through the broker from a single client. Approximating one-way latency as $RTT/2$ assumes a symmetric path.

**Fault injection**

Test degraded networks on a Linux host using traffic control:

```bash
# Add 100 ms delay with 20 ms jitter and 2% packet loss on eth0
sudo tc qdisc add dev eth0 root netem delay 100ms 20ms loss 2%

# Remove the emulation
sudo tc qdisc del dev eth0 root
```

**Testing checklist**

- Verify Last Will delivery by killing the client process or cutting the network without a DISCONNECT.
- Verify session resumption and queued command delivery after an offline period.
- Verify that expired commands are discarded.
- Verify duplicate handling by forcing QoS 1 retransmissions.
- Run a reconnect storm test with the expected fleet size.
- Verify ACLs by attempting forbidden publishes and subscriptions.

For graphical inspection, tools such as MQTT Explorer and MQTTX are useful, and load-testing tools such as emqtt-bench can generate large client populations. Check each tool's documentation for current options.

### Common Pitfalls

- **Streaming bulk sensor data** (images, point clouds, video) through MQTT instead of using claim-check references or a dedicated transport.
- **Using QoS 2 everywhere**, which adds latency and state cost with little benefit when consumers are idempotent anyway.
- **Retaining commands**, which replays stale motion requests to reconnecting robots.
- **Duplicate client IDs**, which cause endless session takeover loops.
- **Subscribing to `#` in production**, which floods clients and exposes the entire namespace.
- **Unbounded queues**, which let offline clients exhaust broker memory.
- **No consumer idempotency** under QoS 1.
- **Relying on broker receive time** instead of source timestamps and sequence numbers.
- **Treating presence as instantaneous**, which causes alert storms when flapping connections are not debounced (use Will Delay Interval and consumer-side debouncing).
- **Wide-open ACLs**, such as giving every robot read access to every other robot's command topic.
- **Putting safety functions on MQTT**, which cannot provide deterministic latency.
- **Skipping TLS on the assumption that the network is trusted.**
- **Creating a distinct topic per message or per request**, which bloats broker routing state.

**Conclusion**

MQTT provides a compact, widely supported publish/subscribe backbone for connecting robots, gateways, and cloud services across unreliable networks. A robust design combines these elements:

- A hierarchical, ACL-friendly topic namespace.
- QoS 0 for streams and QoS 1 for commands and events, with idempotent consumers.
- Retained messages and Last Will for presence and state.
- MQTT 5.0 features (expiry, shared subscriptions, request/response, flow control) where available.
- Mutual TLS identities with least-privilege ACLs.
- Site brokers bridged to a clustered cloud broker so plants stay autonomous when the uplink fails.

Keep real-time control and safety functions off the broker path, and move bulk data to transports suited to it.

**Related Topics**

- MQTT 5.0 enhanced authentication and token-based authorization
- Sparkplug B state management and primary host applications
- MQTT-SN gateways and constrained-device messaging
- CoAP and Observe for constrained devices
- DDS, RTPS, and ROS 2 RMW layers, including rmw_zenoh and DDS routers
- Zenoh for edge-to-cloud robotics data distribution
- NATS and JetStream for low-latency messaging
- AMQP 1.0 and enterprise integration patterns
- Broker clustering, bridging topologies, and high-availability design
- Device provisioning, certificate lifecycle management, and PKI for robot fleets
- Time-series ingestion pipelines and stream processing for robot telemetry
- Digital twins and device shadow architectures
- MQTT over QUIC and mobile network optimization
- Network emulation, chaos testing, and broker load testing
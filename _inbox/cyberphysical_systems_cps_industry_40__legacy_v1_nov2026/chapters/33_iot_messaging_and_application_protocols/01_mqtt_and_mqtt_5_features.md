## MQTT and MQTT 5 Features


### Overview

**MQTT** (Message Queuing Telemetry Transport) is a lightweight, binary, publish/subscribe application protocol that normally runs over TCP/IP (with TLS) or WebSockets. It was designed for constrained devices and unreliable, high-latency, or bandwidth-limited networks, which makes it a de facto standard for telemetry in **Cyber-Physical Systems (CPS)** and **Industry 4.0** deployments.

Instead of clients talking to each other directly, every client talks to a central **broker**. Publishers send messages to hierarchical **topics**. Subscribers register **topic filters**, and the broker routes each message to every matching subscriber. The two sides are decoupled in three ways:

- **Space:** publishers and subscribers do not know each other's addresses.
- **Time:** persistent sessions and retained messages let a subscriber receive data published while it was offline.
- **Synchronization:** publishing never blocks on subscriber processing.

**Key Points**

- MQTT carries opaque binary payloads. Serialization (JSON, Protobuf, CBOR, and so on) is the application's responsibility.
- A minimal control packet is only 2 bytes, so protocol overhead is very small compared with HTTP.
- Three Quality of Service levels trade delivery assurance against overhead.
- MQTT 5.0 keeps this model and adds reason codes, user properties, session and message expiry, shared subscriptions, topic aliases, request/response support, flow control, and enhanced authentication.

### History and Versions

MQTT was created in 1999 by Andy Stanford-Clark (IBM) and Arlen Nipper (Arcom, later Eurotech) to monitor oil pipeline SCADA systems over satellite links, where bandwidth was expensive and connectivity was intermittent.

| Version | Protocol Level Byte | Status |
| --- | --- | --- |
| MQTT 3.1 | 3 (protocol name `MQIsdp`) | Legacy, originally published by IBM |
| MQTT 3.1.1 | 4 (protocol name `MQTT`) | OASIS Standard (2014), also ISO/IEC 20922:2016 |
| MQTT 5.0 | 5 (protocol name `MQTT`) | OASIS Standard (2019) |

MQTT 5.0 is not wire-compatible with 3.1.1. Most modern brokers accept several protocol versions on the same listener and select behavior from the Protocol Level in each CONNECT packet. Support for specific MQTT 5 features varies by broker and version, so verify against the documentation of the broker you deploy.

### Why MQTT Fits CPS and Industry 4.0

| Requirement | MQTT Characteristic |
| --- | --- |
| Thousands to millions of field devices | Small per-connection footprint; brokers can be clustered |
| Intermittent cellular, satellite, or radio links | Persistent sessions, QoS 1/2, Last Will, keep alive |
| Many consumers per data source (SCADA, historian, analytics, digital twin) | Publish/subscribe fan-out via topics |
| Command and control to actuators | Bidirectional: devices both publish and subscribe |
| Brownfield integration with PLCs and fieldbuses | Protocol gateways translate Modbus, OPC UA, and similar into topics |
| IT/OT convergence | Topic namespaces map onto the ISA-95 equipment hierarchy |

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>MQTT Publish/Subscribe Topology (svg_diagram)</title>
<rect width="760" height="340" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">MQTT Publish/Subscribe Topology (svg_diagram)</text>
<rect x="20" y="60" width="190" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="115" y="84" text-anchor="middle" font-weight="bold" fill="#0d47a1">Temperature Sensor</text>
<text x="115" y="102" text-anchor="middle" fill="#263238">Publisher (QoS 0 or 1)</text>
<rect x="20" y="140" width="190" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="115" y="164" text-anchor="middle" font-weight="bold" fill="#0d47a1">PLC Protocol Gateway</text>
<text x="115" y="182" text-anchor="middle" fill="#263238">Publisher (retained status)</text>
<rect x="20" y="220" width="190" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="115" y="244" text-anchor="middle" font-weight="bold" fill="#0d47a1">Edge Controller</text>
<text x="115" y="262" text-anchor="middle" fill="#263238">Publisher and Subscriber</text>
<rect x="280" y="60" width="200" height="216" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="380" y="90" text-anchor="middle" font-size="14" font-weight="bold" fill="#bf360c">MQTT Broker</text>
<text x="380" y="122" text-anchor="middle" fill="#263238">Topic filter matching</text>
<text x="380" y="146" text-anchor="middle" fill="#263238">Session store</text>
<text x="380" y="170" text-anchor="middle" fill="#263238">Retained message store</text>
<text x="380" y="194" text-anchor="middle" fill="#263238">QoS 1/2 state machines</text>
<text x="380" y="218" text-anchor="middle" fill="#263238">Authentication and ACLs</text>
<text x="380" y="242" text-anchor="middle" fill="#263238">Will message handling</text>
<rect x="550" y="60" width="190" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="645" y="84" text-anchor="middle" font-weight="bold" fill="#1b5e20">SCADA / HMI</text>
<text x="645" y="102" text-anchor="middle" fill="#263238">Subscriber</text>
<rect x="550" y="140" width="190" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="645" y="164" text-anchor="middle" font-weight="bold" fill="#1b5e20">Analytics Workers</text>
<text x="645" y="182" text-anchor="middle" fill="#263238">Shared subscription (MQTT 5)</text>
<rect x="550" y="220" width="190" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="645" y="244" text-anchor="middle" font-weight="bold" fill="#1b5e20">MES / Cloud Bridge</text>
<text x="645" y="262" text-anchor="middle" fill="#263238">Subscriber</text>
<line x1="210" y1="88" x2="278" y2="88" stroke="#37474f" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="210" y1="168" x2="278" y2="168" stroke="#37474f" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="210" y1="248" x2="278" y2="248" stroke="#37474f" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="482" y1="88" x2="548" y2="88" stroke="#37474f" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="482" y1="168" x2="548" y2="168" stroke="#37474f" stroke-width="1.5" marker-end="url(#arrowhead)" />
<line x1="482" y1="248" x2="548" y2="248" stroke="#37474f" stroke-width="1.5" marker-end="url(#arrowhead)" />
<text x="245" y="80" text-anchor="middle" font-size="10" fill="#37474f">PUBLISH</text>
<text x="515" y="80" text-anchor="middle" font-size="10" fill="#37474f">PUBLISH</text>
<text x="380" y="316" text-anchor="middle" font-size="12" fill="#37474f">Clients never address each other; the broker routes by topic.</text>
</svg>

#### Roles

- **Client:** any publisher, subscriber, or both. It opens one TCP (or TLS, or WebSocket) connection to the broker.
- **Broker (server):** authenticates clients, manages sessions, matches topics, enforces QoS, stores retained messages, and delivers messages.
- **Topic:** a UTF-8 string, separated by `/`, that labels a message stream.
- **Topic filter:** a topic pattern, possibly with wildcards, used in a subscription.
- **Session:** the broker-side (and client-side) state that makes QoS guarantees and offline delivery possible.

### Topics and Wildcards

A **topic name** is a UTF-8 string of at least one character and at most 65,535 bytes. It is case-sensitive, and `/` separates hierarchy levels. Publishers must use concrete topic names. Wildcards are allowed only in subscriptions.

| Wildcard | Name | Matches | Example Filter | Matches | Does Not Match |
| --- | --- | --- | --- | --- | --- |
| `+` | Single-level | Exactly one level | `factory/+/press7/temp` | `factory/line1/press7/temp` | `factory/line1/cell3/press7/temp` |
| `#` | Multi-level | Zero or more levels; must be the last character, preceded by `/` unless it is the entire filter | `factory/line1/#` | `factory/line1`, `factory/line1/cell3/press7/temp` | `factory/line2/x` |

**Rules**

- `+` must occupy an entire level, so `factory/li+ne` is invalid.
- Topics beginning with `$` (for example `$SYS/...`, a convention many brokers use for statistics) are not matched by a wildcard in the first level. Subscribing to `#` does not deliver `$SYS` topics, and a subscription must name that prefix explicitly.
- Topic names with a leading `/` create an empty first level. This is legal but usually unintended.
- Brokers enforce limits on topic depth and length that vary by implementation.

### Control Packets and Wire Format

All MQTT traffic consists of **control packets**. Each packet has a fixed header (1 byte for type and flags, followed by a 1 to 4 byte Variable Byte Integer called Remaining Length), an optional variable header, and an optional payload. The maximum packet size is 268,435,455 bytes (about 256 MB), though practical brokers set much lower limits.

| Value | Packet | Direction | Purpose |
| --- | --- | --- | --- |
| 1 | CONNECT | Client to Server | Open a session |
| 2 | CONNACK | Server to Client | Accept or reject connection |
| 3 | PUBLISH | Both | Deliver an application message |
| 4 | PUBACK | Both | QoS 1 acknowledgment |
| 5 | PUBREC | Both | QoS 2 step 1: received |
| 6 | PUBREL | Both | QoS 2 step 2: release |
| 7 | PUBCOMP | Both | QoS 2 step 3: complete |
| 8 | SUBSCRIBE | Client to Server | Register topic filters |
| 9 | SUBACK | Server to Client | Subscription results |
| 10 | UNSUBSCRIBE | Client to Server | Remove subscriptions |
| 11 | UNSUBACK | Server to Client | Unsubscribe results |
| 12 | PINGREQ | Client to Server | Keep alive probe |
| 13 | PINGRESP | Server to Client | Keep alive reply |
| 14 | DISCONNECT | Both (Server to Client in v5 only) | Orderly close |
| 15 | AUTH | Both (v5 only) | Enhanced authentication exchange |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 210" width="760" height="210" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>MQTT PUBLISH Packet Layout (svg_diagram)</title>
<rect width="760" height="210" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">MQTT PUBLISH Packet Layout (svg_diagram)</text>
<rect x="20" y="50" width="110" height="64" fill="#e3f2fd" stroke="#1565c0" />
<text x="75" y="76" text-anchor="middle" font-weight="bold" fill="#0d47a1">Byte 1</text>
<text x="75" y="94" text-anchor="middle" fill="#263238">Type 3, DUP,</text>
<text x="75" y="107" text-anchor="middle" fill="#263238">QoS, RETAIN</text>
<rect x="130" y="50" width="90" height="64" fill="#e3f2fd" stroke="#1565c0" />
<text x="175" y="76" text-anchor="middle" font-weight="bold" fill="#0d47a1">Remaining</text>
<text x="175" y="90" text-anchor="middle" font-weight="bold" fill="#0d47a1">Length</text>
<text x="175" y="106" text-anchor="middle" fill="#263238">1-4 bytes</text>
<rect x="220" y="50" width="150" height="64" fill="#fff3e0" stroke="#e65100" />
<text x="295" y="76" text-anchor="middle" font-weight="bold" fill="#bf360c">Topic Name</text>
<text x="295" y="94" text-anchor="middle" fill="#263238">2-byte length +</text>
<text x="295" y="107" text-anchor="middle" fill="#263238">UTF-8 string</text>
<rect x="370" y="50" width="110" height="64" fill="#fff3e0" stroke="#e65100" />
<text x="425" y="76" text-anchor="middle" font-weight="bold" fill="#bf360c">Packet ID</text>
<text x="425" y="94" text-anchor="middle" fill="#263238">2 bytes, only</text>
<text x="425" y="107" text-anchor="middle" fill="#263238">for QoS 1 and 2</text>
<rect x="480" y="50" width="130" height="64" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="545" y="76" text-anchor="middle" font-weight="bold" fill="#4a148c">Properties</text>
<text x="545" y="94" text-anchor="middle" fill="#263238">MQTT 5 only:</text>
<text x="545" y="107" text-anchor="middle" fill="#263238">length + property list</text>
<rect x="610" y="50" width="130" height="64" fill="#e8f5e9" stroke="#2e7d32" />
<text x="675" y="76" text-anchor="middle" font-weight="bold" fill="#1b5e20">Payload</text>
<text x="675" y="94" text-anchor="middle" fill="#263238">Opaque bytes</text>
<text x="675" y="107" text-anchor="middle" fill="#263238">(may be empty)</text>
<line x1="20" y1="134" x2="220" y2="134" stroke="#1565c0" stroke-width="2" />
<text x="120" y="152" text-anchor="middle" fill="#0d47a1">Fixed header</text>
<line x1="220" y1="134" x2="610" y2="134" stroke="#e65100" stroke-width="2" />
<text x="415" y="152" text-anchor="middle" fill="#bf360c">Variable header</text>
<line x1="610" y1="134" x2="740" y2="134" stroke="#2e7d32" stroke-width="2" />
<text x="675" y="152" text-anchor="middle" fill="#1b5e20">Payload</text>
<text x="380" y="190" text-anchor="middle" fill="#37474f">Remaining Length counts every byte after the Remaining Length field itself.</text>
</svg>

#### CONNECT Contents

- **Variable header:** Protocol Name (`MQTT`), Protocol Level (4 or 5), Connect Flags, Keep Alive (16-bit seconds), and in v5 a property list.
- **Connect Flags:** User Name, Password, Will Retain, Will QoS (2 bits), Will Flag, Clean Start (called Clean Session in 3.1.1), and one reserved bit.
- **Payload:** Client Identifier, optional Will Properties (v5), Will Topic, Will Payload, User Name, and Password.

#### Minimal Packet Size Estimation

For a QoS 0 PUBLISH, the encoded size in bytes is:

$$S = 1 + L_{rem} + 2 + L_t + L_{prop} + L_p$$

where $L_{rem}$ is the Remaining Length field size (1 to 4 bytes), $L_t$ is the topic byte length, $L_{prop}$ is the property section size (0 in 3.1.1; at least 1 byte in v5 for the property length), and $L_p$ is the payload size. This excludes TCP, IP, and TLS overhead.

### Connection Lifecycle and Keep Alive

1. The client opens a TCP connection (port 1883 for plaintext, 8883 for TLS by IANA convention, or a WebSocket endpoint) and sends CONNECT.
2. The broker responds with CONNACK. It carries a return code (3.1.1) or reason code (v5) and a **Session Present** flag.
3. The client subscribes, publishes, or both.
4. The client sends PINGREQ whenever it has sent nothing else for one Keep Alive interval.
5. The connection ends with DISCONNECT (clean) or a dropped network (unclean).

**Keep Alive.** The client declares a Keep Alive interval $K$ in seconds. If the broker receives no packet within 1.5 times that interval, it treats the client as dead and closes the connection:

$$t_{timeout} = 1.5 \times K$$

A value of 0 disables the mechanism. Short intervals detect failures quickly but cost battery and bandwidth. Long intervals may exceed NAT or firewall idle timeouts, which vary widely by network, so tune $K$ against the shortest idle timeout on the path.

**Client Identifier rules**

- Must be unique per broker. If a second connection uses an active ID, the broker closes the older connection (the "session takeover" behavior).
- In 3.1.1 a zero-length ID requires Clean Session = 1. In MQTT 5 a zero-length ID lets the broker assign one, returned as the Assigned Client Identifier property in CONNACK.

### Quality of Service

QoS is negotiated per hop, not end-to-end. The publisher-to-broker leg and the broker-to-subscriber leg each have their own QoS, and the delivered QoS is the lower of the publish QoS and the subscription's granted maximum QoS:

$$QoS_{eff} = \min(QoS_{pub}, QoS_{sub})$$

| QoS | Name | Guarantee | Packets per Hop | Duplicates Possible |
| --- | --- | --- | --- | --- |
| 0 | At most once | Best effort, no ack | 1 (PUBLISH) | No (but loss possible) |
| 1 | At least once | Acknowledged, resent until PUBACK | 2 (PUBLISH, PUBACK) | Yes |
| 2 | Exactly once | Four-part handshake | 4 (PUBLISH, PUBREC, PUBREL, PUBCOMP) | No (per hop, within a session) |

```mermaid
sequenceDiagram
    participant P as Publisher
    participant B as Broker
    participant S as Subscriber
    Note over P,B: QoS 1 hop
    P->>B: PUBLISH (QoS 1, PacketId 7)
    B-->>P: PUBACK (PacketId 7)
    Note over B,S: QoS 2 hop
    B->>S: PUBLISH (QoS 2, PacketId 21)
    S-->>B: PUBREC (PacketId 21)
    B->>S: PUBREL (PacketId 21)
    S-->>B: PUBCOMP (PacketId 21)
```

**Practical guidance**

- **QoS 0:** high-rate, replaceable samples (temperature at 1 Hz), where the next sample supersedes a lost one.
- **QoS 1:** the common default for telemetry and events. Make consumers **idempotent** (for example, deduplicate by a sequence number or timestamp in the payload), because the DUP flag and retries can produce duplicates.
- **QoS 2:** commands whose repetition is harmful (open valve, dispense batch). It has the highest latency and state cost. Applications still often add their own sequence checks, since exactly-once holds only per hop and within the session lifetime.
- Ordering: a broker is expected to preserve order for messages on the same topic at the same QoS from a given publisher. Do not rely on ordering across different topics.
- Behavior around in-flight limits and retransmission timers varies by client library and broker.

### Persistent Sessions

A **session** is the state that spans one or more network connections.

**Stored by the broker**

- The client's subscriptions.
- QoS 1 and 2 messages sent to the client but not yet acknowledged.
- QoS 1 and 2 messages queued while the client was offline (queue limits are broker-configurable, and some brokers may also queue QoS 0).
- QoS 2 messages received from the client whose handshake is incomplete.

**Stored by the client**

- QoS 1 and 2 messages it sent but has not seen acknowledged.
- QoS 2 messages it received but not fully acknowledged.

| Concept | MQTT 3.1.1 | MQTT 5 |
| --- | --- | --- |
| Start fresh | Clean Session = 1 | Clean Start = 1 |
| Resume session | Clean Session = 0 | Clean Start = 0 and session still exists |
| Session lifetime | Until the client next connects with Clean Session = 1, or broker-defined expiry | Explicit **Session Expiry Interval** (seconds) |

In MQTT 5, Clean Start only controls whether an existing session is discarded at connect time. The Session Expiry Interval controls how long the session survives after disconnect: 0 ends it when the connection closes, and 0xFFFFFFFF means it never expires.

Retained messages are not part of session state. They are stored per topic, independent of any client.

### Retained Messages

If a PUBLISH has the **RETAIN** flag set, the broker stores the last such message per topic (one message per topic) and delivers it to any new subscriber whose filter matches, immediately upon subscribing. Publishing a retained message with a zero-length payload clears the retained message for that topic.

Typical uses are last-known device state (`online`/`offline`), configuration, and slow-changing setpoints. Do not retain high-frequency telemetry, because a new subscriber would receive stale data as if it were current.

### Last Will and Testament

A client may register a **Will** (topic, payload, QoS, retain flag) in CONNECT. The broker publishes it on the client's behalf if the connection ends abnormally: network failure, keep alive timeout, protocol error, or a connection closed without a normal DISCONNECT. A normal DISCONNECT (reason code 0x00) discards the Will. In MQTT 5 a client can send DISCONNECT with reason code 0x04 to request that the Will still be published.

A common pattern combines a retained Will with a retained "online" birth message:

1. Connect with Will: topic `factory/line1/press7/status`, payload `offline`, retain = true.
2. After CONNACK, publish `online` (retained) to the same topic.
3. On clean shutdown, publish `offline` (retained) explicitly, then DISCONNECT.

### Security

MQTT itself provides little security. It relies on layers around it.

| Layer | Mechanism | Notes |
| --- | --- | --- |
| Transport | TLS 1.2 or 1.3 (port 8883 convention), WebSocket over TLS | Verify the broker certificate; consider constrained-device CPU and RAM cost |
| Client identity | X.509 client certificates (mutual TLS), username/password, token in password field, MQTT 5 enhanced authentication | Prefer per-device credentials, never shared ones |
| Authorization | Broker ACLs per client or role, per topic and per action (publish, subscribe) | Enforce least privilege |
| Payload | Application-level encryption or signing | Needed when the broker or a bridge is untrusted |
| Availability | Connection rate limits, max packet size, max in-flight, quotas | MQTT 5 reason codes 0x96, 0x97, 0x9F report some of these |

**Hardening checklist**

- Disable anonymous access.
- Do not expose the broker directly to the internet without TLS, authentication, and rate limits.
- Restrict `#` and `$SYS/#` subscriptions to administrative identities.
- Embed the device identity in the topic path and enforce it through ACL patterns, so a device can publish only under its own subtree.
- Rotate credentials and certificates.

### MQTT 5 Features

MQTT 5 retains the 3.1.1 packet set and adds a **Properties** section (a length-prefixed list of identifier/value pairs) to most packets, plus the AUTH packet. The sections below cover each major feature.

#### Reason Codes and Reason Strings

In 3.1.1 most acknowledgments carried no failure detail, and a failed subscription was a single 0x80 byte. In MQTT 5, CONNACK, PUBACK, PUBREC, PUBREL, PUBCOMP, SUBACK, UNSUBACK, DISCONNECT, and AUTH all carry a **Reason Code**. Values below 0x80 indicate success; values of 0x80 and above indicate failure. An optional human-readable **Reason String** property can add diagnostic text.

| Code | Name | Typical Meaning |
| --- | --- | --- |
| 0x00 | Success / Normal disconnection / Granted QoS 0 | Operation succeeded |
| 0x01, 0x02 | Granted QoS 1, 2 | SUBACK results |
| 0x04 | Disconnect with Will Message | Client leaves but still wants the Will published |
| 0x10 | No matching subscribers | PUBACK/PUBREC: accepted but nobody subscribed |
| 0x80 | Unspecified error | Generic failure |
| 0x81 | Malformed Packet | Packet could not be parsed |
| 0x82 | Protocol Error | Packet violated the protocol |
| 0x86 | Bad User Name or Password | Authentication failed |
| 0x87 | Not authorized | ACL denied |
| 0x89 | Server busy | Back off and retry |
| 0x8B | Server shutting down | Planned shutdown |
| 0x8D | Keep Alive timeout | Missed keep alive |
| 0x8E | Session taken over | Another connection used the same Client ID |
| 0x8F | Topic Filter invalid | Bad subscription filter |
| 0x93 | Receive Maximum exceeded | In-flight limit violated |
| 0x94 | Topic Alias invalid | Unknown or out-of-range alias |
| 0x95 | Packet too large | Exceeds Maximum Packet Size |
| 0x97 | Quota exceeded | Resource quota hit |
| 0x99 | Payload format invalid | Payload does not match declared format |
| 0x9A | Retain not supported | Broker cannot retain |
| 0x9B | QoS not supported | Requested QoS above broker maximum |
| 0x9C / 0x9D | Use another server / Server moved | Redirection |
| 0x9E | Shared Subscriptions not supported | Capability missing |
| 0xA2 | Wildcard Subscriptions not supported | Capability missing |

#### Properties and User Properties

Properties are typed values identified by a one-byte ID. A selection of the most important ones:

| ID | Property | Used In | Meaning |
| --- | --- | --- | --- |
| 0x01 | Payload Format Indicator | PUBLISH, Will | 0 = bytes, 1 = UTF-8 text |
| 0x02 | Message Expiry Interval | PUBLISH, Will | Seconds a message remains valid |
| 0x03 | Content Type | PUBLISH, Will | MIME-style type, for example `application/json` |
| 0x08 | Response Topic | PUBLISH, Will | Where to send a reply |
| 0x09 | Correlation Data | PUBLISH, Will | Opaque token matching reply to request |
| 0x0B | Subscription Identifier | PUBLISH, SUBSCRIBE | Tag linking messages to subscriptions |
| 0x11 | Session Expiry Interval | CONNECT, CONNACK, DISCONNECT | Session lifetime after disconnect |
| 0x12 | Assigned Client Identifier | CONNACK | Server-chosen ID |
| 0x13 | Server Keep Alive | CONNACK | Server overrides keep alive |
| 0x15 / 0x16 | Authentication Method / Data | CONNECT, CONNACK, AUTH | Enhanced authentication |
| 0x18 | Will Delay Interval | Will properties | Delay before publishing the Will |
| 0x1F | Reason String | Acks, DISCONNECT | Diagnostic text |
| 0x21 | Receive Maximum | CONNECT, CONNACK | Flow control window |
| 0x22 | Topic Alias Maximum | CONNECT, CONNACK | Number of aliases accepted |
| 0x23 | Topic Alias | PUBLISH | Integer standing in for a topic name |
| 0x24 | Maximum QoS | CONNACK | Highest QoS the broker supports |
| 0x25 | Retain Available | CONNACK | Whether retained messages are supported |
| 0x26 | User Property | Most packets | Arbitrary UTF-8 key/value pair (repeatable) |
| 0x27 | Maximum Packet Size | CONNECT, CONNACK | Largest acceptable packet |

**User Properties** are application-defined metadata (key/value string pairs) that travel with the message without altering the payload. In CPS they are useful for tenant or site tags, schema versions, trace IDs, and routing hints.

#### Session Expiry

The **Session Expiry Interval** (CONNECT property, in seconds) defines how long the broker keeps session state after the connection drops. It replaces the broker-specific, often indefinite session retention of 3.1.1 with a client-specified bound, which prevents orphaned sessions of decommissioned devices from accumulating queued messages. A client may also update the interval in DISCONNECT, for example to set it to 0 on a final shutdown. The broker may cap the value; the effective value can be read from CONNACK.

#### Message Expiry

The **Message Expiry Interval** (PUBLISH property, in seconds) tells the broker to discard the message if it has not been delivered within the interval. This applies to messages queued for offline sessions and to retained messages. When the broker forwards the message, it reduces the interval by the time it spent waiting. It is useful for commands that become dangerous when stale (for example, "start motor" delivered an hour late).

#### Will Delay

The **Will Delay Interval** postpones publication of the Will message after an unexpected disconnect. If the client reconnects (with the same Client ID) before the delay elapses, the Will is not published. This prevents false "device offline" alarms during brief network glitches. The Will is published at the earlier of the Will Delay Interval and the Session Expiry Interval. In v5 the Will can also carry its own properties (content type, message expiry, user properties, and so on).

#### Shared Subscriptions

A **shared subscription** lets a group of subscribers divide the messages that match a filter, instead of each receiving every message. The filter takes the form:



```
$share/{ShareName}/{TopicFilter}
```

Consumers using the same `ShareName` and `TopicFilter` form a group, and each matching message goes to one member of the group. This enables horizontal scaling of consumers, such as a pool of analytics workers processing a telemetry stream. How the broker picks a member (round-robin, random, least loaded) is not mandated, so treat the distribution policy as implementation-specific [Inference: most brokers use round-robin or random selection, but this varies].

```mermaid
flowchart LR
    PUB[Publishers] -->|factory/line1/telemetry| BRK[Broker]
    BRK -->|each message to one member| W1[Worker 1]
    BRK --> W2[Worker 2]
    BRK --> W3[Worker 3]
    subgraph G["Shared group: $share/analytics/factory/+/telemetry"]
        W1
        W2
        W3
    end
```

Shared subscriptions are not delivered with the No Local option (it is a protocol error to combine them). Check the broker's Shared Subscription Available capability in CONNACK before relying on them.

#### Subscription Options

In 3.1.1 a SUBSCRIBE entry carried only a requested QoS. MQTT 5 adds a full options byte per filter:

| Option | Values | Effect |
| --- | --- | --- |
| Maximum QoS | 0, 1, 2 | Highest QoS the client accepts |
| **No Local** | 0 or 1 | If 1, the broker does not send the client messages that it published itself. This avoids echo loops in bridges. |
| **Retain As Published** | 0 or 1 | If 1, forwarded messages keep the RETAIN flag as the publisher set it. Default 0 clears it on forwarding, which bridges must handle. |
| **Retain Handling** | 0, 1, 2 | 0: send retained messages at subscribe time. 1: send only if the subscription is new. 2: never send retained messages. |

Retain Handling = 1 or 2 avoids a flood of retained messages every time a client with a persistent session re-subscribes.

#### Subscription Identifiers

A client may attach a numeric **Subscription Identifier** (1 to 268,435,455) to a SUBSCRIBE. When a message matches that subscription, the broker includes the identifier in the PUBLISH. Clients with many overlapping filters can then dispatch a message to the correct handler without re-matching the topic string. A message that matches several subscriptions can carry several identifiers.

#### Topic Aliases

A **Topic Alias** replaces a long topic name with a 16-bit integer for the lifetime of the network connection. The sender includes both the topic name and the alias in the first PUBLISH; later PUBLISH packets send a zero-length topic name with only the alias.

- Each direction has its own alias table. The receiver declares how many it accepts through Topic Alias Maximum (in CONNECT for server-to-client, in CONNACK for client-to-server). 0 means aliases are not accepted.
- Alias 0 is not allowed.
- Aliases do not survive reconnection and are not part of the session.

**Example**

The topic `factory/line1/cell3/press7/telemetry/temperature` is 48 bytes. With an 8-byte payload and a QoS 0 PUBLISH in v5:

- Without alias: $S = 1 + 1 + 2 + 48 + 1 + 8 = 61$ bytes.
- With alias: the topic length field stays at 2 bytes (value 0), and the alias property costs 3 bytes (1 ID byte plus 2 value bytes), so $S = 1 + 1 + 2 + 0 + (1 + 3) + 8 = 16$ bytes.

This saves 45 bytes per message. At 10,000 messages per second, that is $45 \times 10{,}000 = 450{,}000$ bytes per second, or about 3.6 Mbit/s of application-layer traffic, before TCP, IP, and TLS overhead.

#### Request/Response Pattern

MQTT 5 standardizes a request/response convention on top of publish/subscribe using two properties:

- **Response Topic:** the topic on which the requester expects the reply.
- **Correlation Data:** opaque bytes the responder copies into the reply so the requester can match it to the request.

The CONNECT property **Request Response Information** asks the broker to return a **Response Information** string in CONNACK, which the client can use as the basis for building unique response topics.

```mermaid
sequenceDiagram
    participant R as Requester (SCADA)
    participant B as Broker
    participant D as Responder (Device)
    R->>B: SUBSCRIBE factory/scada01/replies
    R->>B: PUBLISH factory/press7/cmd/read (ResponseTopic, CorrelationData)
    B->>D: PUBLISH factory/press7/cmd/read (ResponseTopic, CorrelationData)
    D->>B: PUBLISH factory/scada01/replies (same CorrelationData)
    B->>R: PUBLISH factory/scada01/replies (same CorrelationData)
```

#### Flow Control (Receive Maximum)

The **Receive Maximum** property bounds the number of QoS 1 and 2 PUBLISH packets a sender may have in flight (unacknowledged) toward the receiver. Its default is 65,535.

- A client declares it in CONNECT to limit what the broker sends it. A constrained device can set a small value to protect its memory.
- The broker declares it in CONNACK to limit what the client may send.
- QoS 0 messages are not counted.
- Exceeding the limit is a protocol violation (reason code 0x93).

This protects slow consumers and avoids the broker overrunning a device's memory. The effective throughput of a QoS 1 stream is bounded by the window and the round-trip time $RTT$:

$$R_{max} \approx \frac{W}{RTT}$$

where $W$ is the Receive Maximum and $R_{max}$ is the maximum sustained message rate in messages per second. For example, $W = 20$ and $RTT = 100$ ms give at most about 200 messages per second on that connection. This is an upper bound that ignores processing delays.

#### Maximum Packet Size

Either side may declare a **Maximum Packet Size** it will accept. The sender must not exceed it. A violating packet causes disconnection with reason code 0x95. This lets small devices refuse large payloads, and lets brokers protect themselves.

#### Payload Format Indicator and Content Type

The **Payload Format Indicator** (0 or 1) marks the payload as unspecified bytes or UTF-8 text. The broker may validate UTF-8 payloads and reject invalid ones (reason code 0x99). **Content Type** describes the payload semantics (for example `application/json`, `application/x-protobuf`). Together they make payloads self-describing, so a generic consumer can choose a decoder without topic-name conventions.

#### Enhanced Authentication

MQTT 3.1.1 offered only username and password in CONNECT. MQTT 5 adds a challenge/response framework through the **Authentication Method** and **Authentication Data** properties and the **AUTH** packet. This supports mechanisms such as SCRAM, Kerberos, or token exchanges.

1. The client sends CONNECT with an Authentication Method (for example `SCRAM-SHA-256`) and initial Authentication Data.
2. The broker replies with AUTH (reason code 0x18, Continue Authentication) carrying its challenge.
3. The client answers with AUTH (0x18) carrying its response. Steps 2 and 3 may repeat.
4. The broker sends CONNACK (success) with final data, or CONNACK with a failure code.
5. At any time later the client may send AUTH with reason code 0x19 (Re-authenticate), for example before a token expires.

Which methods are available depends on the broker, so check its documentation.

#### Server-Initiated DISCONNECT, Server Keep Alive, and Assigned Client ID

- **Server-initiated DISCONNECT:** the broker can tell the client why it is closing the connection (for example 0x8E Session taken over, 0x98 Administrative action, 0x8B Server shutting down) instead of silently dropping the TCP link.
- **Server Keep Alive:** the broker can override the client's Keep Alive in CONNACK, which allows the operator to enforce limits centrally.
- **Assigned Client Identifier:** a client may connect with an empty ID and learn the ID the broker generated.

#### Server Redirection

When a broker is busy, shutting down, or the client belongs elsewhere, it can send a **Server Reference** property in CONNACK or DISCONNECT, with reason code 0x9C (Use another server, temporary) or 0x9D (Server moved, permanent). This supports basic load distribution and migration without external redirection logic.

#### Capability Discovery

CONNACK properties tell the client what the broker supports: Maximum QoS, Retain Available, Wildcard Subscription Available, Subscription Identifiers Available, Shared Subscription Available, Maximum Packet Size, Topic Alias Maximum, Receive Maximum, and Server Keep Alive. A robust client reads these and adapts, instead of assuming every MQTT 5 feature is present.

### MQTT 3.1.1 versus MQTT 5

| Aspect | 3.1.1 | 5.0 |
| --- | --- | --- |
| Failure detail | Minimal return codes | Reason codes on all acknowledgments, plus Reason String |
| Metadata | None | Properties and User Properties |
| Session control | Clean Session flag | Clean Start flag plus Session Expiry Interval |
| Message lifetime | Not available | Message Expiry Interval |
| Will behavior | Immediate | Will Delay Interval, will properties |
| Consumer scaling | Broker-specific extensions only | Standard shared subscriptions |
| Loop prevention | Not standardized | No Local subscription option |
| Retained handling | Always delivered on subscribe | Retain Handling option, Retain As Published |
| Bandwidth | Full topic every PUBLISH | Topic aliases |
| Request/response | Convention only | Response Topic and Correlation Data |
| Back pressure | Not available | Receive Maximum, Maximum Packet Size |
| Authentication | Username/password | Enhanced authentication with AUTH packet |
| Server-to-client DISCONNECT | Not available | Available with reason codes |
| Redirection | Not available | Server Reference |
| Per-packet overhead | Lower | Slightly higher (at least one property-length byte on most packets) |

### Practical Examples

#### Example: Broker Configuration (Eclipse Mosquitto)

This is a sketch of a TLS-secured listener with client certificates and ACLs. Option names and defaults can differ between Mosquitto versions.



```
# /etc/mosquitto/conf.d/secure.conf
listener 8883
cafile /etc/mosquitto/certs/ca.crt
certfile /etc/mosquitto/certs/server.crt
keyfile /etc/mosquitto/certs/server.key
require_certificate true
use_identity_as_username true

allow_anonymous false
acl_file /etc/mosquitto/acl

persistence true
persistence_location /var/lib/mosquitto/
persistent_client_expiration 7d
max_inflight_messages 20
max_queued_messages 1000
message_size_limit 262144
```



```
# /etc/mosquitto/acl  (user matches the certificate Common Name)
user press7-gw
topic write factory/line1/cell3/press7/telemetry/#
topic write factory/line1/cell3/press7/status
topic read  factory/line1/cell3/press7/cmd/#

user scada01
topic read  factory/#
topic write factory/+/+/+/cmd/#
```

#### Example: Command Line (MQTT 5)

```bash
# Subscriber with a persistent MQTT 5 session (1 hour expiry)
mosquitto_sub -h broker.example.local -p 8883 --cafile ca.crt \
  --cert scada01.crt --key scada01.key \
  -V mqttv5 -i scada01 -c -q 1 \
  -D connect session-expiry-interval 3600 \
  -t 'factory/+/+/+/telemetry/#' -v

# Publisher with message expiry and user property
mosquitto_pub -h broker.example.local -p 8883 --cafile ca.crt \
  --cert press7.crt --key press7.key \
  -V mqttv5 -q 1 \
  -t 'factory/line1/cell3/press7/telemetry/temperature' \
  -m '{"value":71.4,"unit":"C"}' \
  -D publish message-expiry-interval 30 \
  -D publish content-type application/json \
  -D publish user-property site plant-a
```

**Output**

An illustrative subscriber line (exact formatting depends on client options):



```
factory/line1/cell3/press7/telemetry/temperature {"value":71.4,"unit":"C"}
```

#### Example: Python Device Publisher with Will and Properties

This uses `paho-mqtt` 2.x, where callbacks use the `CallbackAPIVersion.VERSION2` signature. Behavior and signatures differ in 1.x versions.

```python
import json
import time
import paho.mqtt.client as mqtt
from paho.mqtt.packettypes import PacketTypes
from paho.mqtt.properties import Properties

BROKER = "broker.example.local"
BASE = "factory/line1/cell3/press7"

def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        print(f"Connection refused: {reason_code}")
        return
    print(f"Connected. session_present={flags.session_present}")
    # Birth message: retained "online" status
    client.publish(f"{BASE}/status", "online", qos=1, retain=True)
    client.subscribe(f"{BASE}/cmd/#", qos=1)

def on_message(client, userdata, msg):
    print(f"Command on {msg.topic}: {msg.payload.decode()}")

def on_disconnect(client, userdata, disconnect_flags, reason_code, properties):
    print(f"Disconnected: {reason_code}")

client = mqtt.Client(
    callback_api_version=mqtt.CallbackAPIVersion.VERSION2,
    client_id="press7-gw",
    protocol=mqtt.MQTTv5,
)
client.tls_set(ca_certs="ca.crt", certfile="press7.crt", keyfile="press7.key")
client.on_connect = on_connect
client.on_message = on_message
client.on_disconnect = on_disconnect

# Will: published if the connection drops unexpectedly, after a 30 s grace period
will_props = Properties(PacketTypes.WILLMESSAGE)
will_props.WillDelayInterval = 30
client.will_set(f"{BASE}/status", "offline", qos=1, retain=True, properties=will_props)

# Persistent session that survives for 1 hour after disconnect
conn_props = Properties(PacketTypes.CONNECT)
conn_props.SessionExpiryInterval = 3600
client.connect(BROKER, 8883, keepalive=30, clean_start=False, properties=conn_props)
client.loop_start()

try:
    seq = 0
    while True:
        seq += 1
        props = Properties(PacketTypes.PUBLISH)
        props.MessageExpiryInterval = 60
        props.PayloadFormatIndicator = 1
        props.ContentType = "application/json"
        props.UserProperty = [("site", "plant-a"), ("schema", "v2")]
        payload = json.dumps({"seq": seq, "value": 71.4, "unit": "C", "ts": time.time()})
        client.publish(f"{BASE}/telemetry/temperature", payload, qos=1, properties=props)
        time.sleep(1)
except KeyboardInterrupt:
    client.publish(f"{BASE}/status", "offline", qos=1, retain=True)
    client.disconnect()
    client.loop_stop()
```

#### Example: Python Shared-Subscription Consumer

```python
import json
import paho.mqtt.client as mqtt
from paho.mqtt.subscribeoptions import SubscribeOptions

def on_connect(client, userdata, flags, reason_code, properties):
    opts = SubscribeOptions(qos=1, noLocal=False, retainAsPublished=False,
                            retainHandling=SubscribeOptions.RETAIN_DO_NOT_SEND)
    client.subscribe([("$share/analytics/factory/+/+/+/telemetry/#", opts)])

def on_subscribe(client, userdata, mid, reason_code_list, properties):
    for rc in reason_code_list:
        print(f"Subscription result: {rc}")

def on_message(client, userdata, msg):
    data = json.loads(msg.payload)
    user_props = dict(getattr(msg.properties, "UserProperty", []))
    # Idempotent processing: deduplicate on (topic, seq) because QoS 1 can repeat
    print(msg.topic, data.get("seq"), user_props.get("site"))

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="analytics-worker-1",
                     protocol=mqtt.MQTTv5)
client.tls_set(ca_certs="ca.crt")
client.username_pw_set("analytics", "change-me")
client.on_connect = on_connect
client.on_subscribe = on_subscribe
client.on_message = on_message
client.connect("broker.example.local", 8883, keepalive=30)
client.loop_forever()
```

#### Example: Request/Response Responder

```python
import json
import paho.mqtt.client as mqtt
from paho.mqtt.packettypes import PacketTypes
from paho.mqtt.properties import Properties

def on_message(client, userdata, msg):
    p = msg.properties
    if not hasattr(p, "ResponseTopic"):
        return
    reply = Properties(PacketTypes.PUBLISH)
    if hasattr(p, "CorrelationData"):
        reply.CorrelationData = p.CorrelationData
    reply.MessageExpiryInterval = 10
    body = json.dumps({"status": "ok", "setpoint": 72.0})
    client.publish(p.ResponseTopic, body, qos=1, properties=reply)
```

### Industrial Topic Design

#### Unified Namespace Pattern

A **Unified Namespace (UNS)** is an architecture in which all plant data is published to a single, hierarchical broker namespace, so any consumer finds data by path rather than point-to-point integration. A common structure follows the **ISA-95** equipment hierarchy (an international standard that models enterprise, site, area, line, and cell levels):



```
{enterprise}/{site}/{area}/{line}/{cell}/{device}/{category}/{metric}
acme/plant-a/stamping/line1/cell3/press7/telemetry/temperature
acme/plant-a/stamping/line1/cell3/press7/cmd/setpoint
acme/plant-a/stamping/line1/cell3/press7/status
```

**Design guidelines**

- Order levels from general to specific, so wildcard filters stay useful.
- Keep names lowercase, ASCII, and free of spaces.
- Put the device identity in the path so ACL patterns can restrict publishing to its own subtree.
- Separate telemetry, events, commands, and status into distinct sub-branches with different QoS and retention policies.
- Do not put variable data (timestamps, sequence numbers) in topic names. Use payload or properties.
- Avoid very deep trees and a very large number of distinct topics, because they increase broker memory use and matching cost (the limits are broker-dependent).

#### Sparkplug B

**Sparkplug** is an Eclipse Foundation specification that defines a fixed topic namespace, a Protobuf payload format, and a state-management protocol on top of MQTT for industrial SCADA and IIoT interoperability. Its namespace is:



```
spBv1.0/{group_id}/{message_type}/{edge_node_id}[/{device_id}]
```

| Message Type | Purpose |
| --- | --- |
| NBIRTH / DBIRTH | Node or device announces its full metric set when it comes online |
| NDEATH / DDEATH | Node or device death certificate (NDEATH is typically registered as the MQTT Will) |
| NDATA / DDATA | Metric updates (report by exception) |
| NCMD / DCMD | Commands to a node or device |
| STATE | Primary application online/offline state |

Sparkplug builds on MQTT's Will mechanism and clean-session behavior. Version 3.0 of the specification is written around MQTT 3.1.1, so check the specification and your broker before combining it with MQTT 5-specific features.

#### Store-and-Forward at the Edge

For plants with unreliable uplinks, run a local broker on the edge and bridge it to a central or cloud broker. The bridge buffers messages while the uplink is down, using a persistent session with queued QoS 1 messages. An illustrative Mosquitto bridge sketch (directive availability depends on version):



```
connection edge-to-cloud
address cloud.example.com:8883
bridge_protocol_version mqttv50
bridge_cafile /etc/mosquitto/certs/ca.crt
remote_clientid plant-a-edge
topic acme/plant-a/# out 1
topic acme/+/+/+/+/+/+/cmd/# in 1
```

Use the No Local and Retain As Published options (or the broker's equivalent bridge settings) to prevent messages looping between brokers.

### Scaling and Broker Ecosystem

- **Brokers:** Eclipse Mosquitto, EMQX, HiveMQ, VerneMQ, NanoMQ, RabbitMQ with its MQTT plugin, and managed cloud services (for example AWS IoT Core). MQTT 5 support and extensions vary by product and version.
- **Clients:** Eclipse Paho (C, Java, Python, and others), MQTT.js, HiveMQ MQTT Client, MQTTnet, rumqttc.
- **Clustering:** most scalable brokers distribute subscriptions and sessions across nodes. Design for client reconnection to any node behind a load balancer.
- **MQTT over WebSockets:** carries MQTT frames in WebSocket binary messages with the `mqtt` subprotocol, which allows browser dashboards to subscribe directly.
- **MQTT-SN:** a variant for non-TCP networks (for example UDP or Zigbee), with a gateway to a standard broker.
- **MQTT over QUIC:** offered by some vendors for connection migration and reduced head-of-line blocking. It is not part of the OASIS standard [Unverified: interoperability across vendors].
- **Fan-out cost:** total broker delivery rate is roughly $D = R \times S$, where $R$ is the inbound publish rate and $S$ is the average number of matching subscriptions. With 10,000 messages per second and an average of 3 subscribers, the broker performs about 30,000 deliveries per second.

### Common Pitfalls

- **Duplicate Client IDs:** two devices sharing an ID repeatedly kick each other off, producing reconnect loops (MQTT 5 shows this as reason code 0x8E).
- **Wildcards in PUBLISH topics:** not allowed; the broker closes the connection.
- **Subscribing to `#` in production:** causes enormous fan-out and load. Restrict it by ACL.
- **Retaining telemetry:** new subscribers receive stale values as if they were live.
- **QoS 2 everywhere:** costs latency and broker state with little benefit when consumers are idempotent.
- **Non-idempotent QoS 1 consumers:** duplicates cause double actions.
- **Unbounded offline queues:** a session with no expiry and no queue limit can exhaust broker memory. Use Session Expiry Interval and broker limits.
- **Keep Alive longer than the NAT or firewall idle timeout:** connections appear alive to the client but are silently dropped.
- **Assuming the Will is always sent:** a clean DISCONNECT discards it, and in MQTT 5 the Will Delay can postpone it.
- **Assuming every MQTT 5 feature is available:** always read the capability properties in CONNACK.
- **Large payloads:** MQTT is not designed for bulk transfer. Send a reference (URL or object key) instead.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Connection refused with 0x86 or 0x87 | Bad credentials or ACL denial | Broker auth logs, certificate Common Name, ACL file |
| Client keeps reconnecting | Duplicate Client ID, keep alive timeout, or proxy idle timeout | Reason code on DISCONNECT (0x8E, 0x8D), Keep Alive vs network idle timeout |
| Subscriber gets no messages | Filter mismatch, ACL, or QoS downgrade | Topic case, wildcard placement, SUBACK reason codes |
| No messages after reconnect | Clean Start = 1 discarded the session, or session expired | Session Present flag in CONNACK, Session Expiry Interval |
| Disconnect after publish with 0x95 / 0x93 / 0x94 | Packet too large, window exceeded, invalid alias | Maximum Packet Size, Receive Maximum, alias table |
| Duplicate messages | QoS 1 retransmission | Make handlers idempotent |

Useful tools include the Wireshark MQTT dissector (decrypted traffic only), `mosquitto_sub -t '$SYS/#' -v` for Mosquitto broker statistics (topics like connected clients and message rates; names are broker-specific), and verbose client or broker logging.

**Conclusion**

MQTT provides a compact, decoupled publish/subscribe transport that suits the scale, connectivity, and integration demands of CPS and Industry 4.0. Version 3.1.1 supplies the core: topics, three QoS levels, sessions, retained messages, and the Last Will. MQTT 5 builds on that core with operational features that production industrial systems depend on: reason codes for diagnosis, session and message expiry for resource control, shared subscriptions for scaling consumers, topic aliases for bandwidth, request/response for command patterns, flow control for constrained devices, and enhanced authentication for stronger identity. A sound deployment pairs the protocol with disciplined topic design, TLS and least-privilege ACLs, idempotent consumers, and capability checks against the specific broker in use.

**Related Topics**

- Sparkplug B topic namespace and Protobuf payload specification
- Unified Namespace architecture and ISA-95 modeling
- OPC UA PubSub over MQTT
- MQTT broker clustering, bridging, and high availability
- MQTT-SN and MQTT over WebSockets or QUIC
- Security hardening: mutual TLS, PKI lifecycle, and device identity
- Comparing MQTT with AMQP, CoAP, DDS, and Kafka for industrial messaging
- Edge gateways, protocol translation (Modbus, OPC UA), and store-and-forward design
- Observability for MQTT: broker metrics, tracing with user properties, and alerting
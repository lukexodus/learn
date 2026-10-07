## MQTT 5 Features


### Overview

MQTT is a publish/subscribe protocol in which clients exchange binary **control packets** (CONNECT, PUBLISH, SUBSCRIBE, PINGREQ, DISCONNECT and others) with a central **broker** over an ordered, reliable transport, normally TCP, optionally wrapped in TLS or WebSocket. Delivery is governed by three **QoS** levels: QoS 0 (at most once), QoS 1 (at least once, acknowledged by PUBACK) and QoS 2 (exactly once, four-packet handshake).

**MQTT 5.0** is the OASIS standard ratified in March 2019 and identifies itself with protocol level `5` in the CONNECT packet. It is not wire-compatible with MQTT 3.1.1 (protocol level `4`), but a broker may serve both versions on the same listener and distinguishes them per connection. The design goals of 5.0 were:

- Better error reporting (reason codes and reason strings).
- Scalability and flow control (Receive Maximum, Topic Alias, Maximum Packet Size, shared subscriptions).
- Richer metadata (user properties, content type, payload format).
- Standardized request/response.
- Finer session and expiry control.
- Extensible authentication.

For Industrial Networks these map directly to recurring problems: diagnosing why a device is refused, protecting constrained links and brokers from overload, balancing ingest across consumer pools, carrying schema and trace metadata, and expiring stale commands.

---

### MQTT 3.1.1 versus 5.0 at a Glance

| Area | MQTT 3.1.1 | MQTT 5.0 |
| --- | --- | --- |
| Extensibility | Fixed headers only | Typed **properties** on most packets |
| Error feedback | CONNACK return code (6 values), SUBACK 0x80, no PUBLISH NAK | **Reason codes** on all acknowledgments, plus optional Reason String |
| Broker-initiated disconnect | Silent socket close | DISCONNECT packet with reason code |
| Session control | Clean Session flag | Clean Start flag + Session Expiry Interval |
| Message lifetime | Not available | Message Expiry Interval |
| Will control | Will only | Will Delay Interval + Will Properties |
| Subscription options | QoS only | Max QoS, No Local, Retain As Published, Retain Handling |
| Load balancing | Vendor extensions only | Standard **shared subscriptions** |
| Request/response | Application convention | Response Topic + Correlation Data |
| Flow control | Vendor-specific | Receive Maximum, Maximum Packet Size |
| Bandwidth reduction | None | Topic Alias |
| Authentication | Username/password only | Enhanced authentication with AUTH packet |
| Capability discovery | None | Broker announces limits and supported features in CONNACK |
| Payload typing | None | Payload Format Indicator, Content Type |
| Server redirection | None | Server Reference with reason codes 0x9C, 0x9D |

---

### Protocol Foundations: Properties and Reason Codes

#### Property Encoding

In 5.0, most packets carry a **Properties** section. It begins with a **Property Length** encoded as a **Variable Byte Integer**, followed by a sequence of `property identifier + value` pairs.

- **Variable Byte Integer:** 1 to 4 bytes, 7 data bits per byte, the high bit is a continuation flag, and the maximum value is 268,435,455.
- **Property data types:** Byte, Two Byte Integer, Four Byte Integer, Variable Byte Integer, UTF-8 Encoded String, Binary Data, and UTF-8 String Pair.
- A property must not appear more than once in a packet, except **User Property** (any number) and **Subscription Identifier** (multiple in PUBLISH).

#### Property Reference

| ID | Property | Type | Appears in |
| --- | --- | --- | --- |
| 0x01 | Payload Format Indicator | Byte | PUBLISH, Will |
| 0x02 | Message Expiry Interval | Four Byte Int | PUBLISH, Will |
| 0x03 | Content Type | UTF-8 String | PUBLISH, Will |
| 0x08 | Response Topic | UTF-8 String | PUBLISH, Will |
| 0x09 | Correlation Data | Binary | PUBLISH, Will |
| 0x0B | Subscription Identifier | Variable Byte Int | PUBLISH, SUBSCRIBE |
| 0x11 | Session Expiry Interval | Four Byte Int | CONNECT, CONNACK, DISCONNECT |
| 0x12 | Assigned Client Identifier | UTF-8 String | CONNACK |
| 0x13 | Server Keep Alive | Two Byte Int | CONNACK |
| 0x15 | Authentication Method | UTF-8 String | CONNECT, CONNACK, AUTH |
| 0x16 | Authentication Data | Binary | CONNECT, CONNACK, AUTH |
| 0x17 | Request Problem Information | Byte | CONNECT |
| 0x18 | Will Delay Interval | Four Byte Int | Will Properties |
| 0x19 | Request Response Information | Byte | CONNECT |
| 0x1A | Response Information | UTF-8 String | CONNACK |
| 0x1C | Server Reference | UTF-8 String | CONNACK, DISCONNECT |
| 0x1F | Reason String | UTF-8 String | Acknowledgment packets, DISCONNECT, AUTH |
| 0x21 | Receive Maximum | Two Byte Int | CONNECT, CONNACK |
| 0x22 | Topic Alias Maximum | Two Byte Int | CONNECT, CONNACK |
| 0x23 | Topic Alias | Two Byte Int | PUBLISH |
| 0x24 | Maximum QoS | Byte | CONNACK |
| 0x25 | Retain Available | Byte | CONNACK |
| 0x26 | User Property | String Pair | Most packets |
| 0x27 | Maximum Packet Size | Four Byte Int | CONNECT, CONNACK |
| 0x28 | Wildcard Subscription Available | Byte | CONNACK |
| 0x29 | Subscription Identifiers Available | Byte | CONNACK |
| 0x2A | Shared Subscription Available | Byte | CONNACK |

#### Reason Codes

Reason codes are single-byte values returned in CONNACK, PUBACK, PUBREC, PUBREL, PUBCOMP, SUBACK, UNSUBACK, DISCONNECT and AUTH. **Values of 0x80 and above indicate failure.** Selected codes:

| Code | Name | Typical packet(s) |
| --- | --- | --- |
| 0x00 | Success / Normal disconnection / Granted QoS 0 | Most |
| 0x01, 0x02 | Granted QoS 1, Granted QoS 2 | SUBACK |
| 0x04 | Disconnect with Will Message | DISCONNECT (client) |
| 0x10 | No matching subscribers | PUBACK, PUBREC |
| 0x11 | No subscription existed | UNSUBACK |
| 0x18 | Continue authentication | AUTH |
| 0x19 | Re-authenticate | AUTH |
| 0x80 | Unspecified error | Most |
| 0x81 | Malformed Packet | CONNACK, DISCONNECT |
| 0x82 | Protocol Error | CONNACK, DISCONNECT |
| 0x84 | Unsupported Protocol Version | CONNACK |
| 0x85 | Client Identifier not valid | CONNACK |
| 0x86 | Bad User Name or Password | CONNACK |
| 0x87 | Not authorized | CONNACK, PUBACK, SUBACK, DISCONNECT |
| 0x88 | Server unavailable | CONNACK |
| 0x89 | Server busy | CONNACK, DISCONNECT |
| 0x8A | Banned | CONNACK |
| 0x8B | Server shutting down | DISCONNECT |
| 0x8C | Bad authentication method | CONNACK, DISCONNECT |
| 0x8D | Keep Alive timeout | DISCONNECT |
| 0x8E | Session taken over | DISCONNECT |
| 0x8F | Topic Filter invalid | SUBACK, UNSUBACK, DISCONNECT |
| 0x90 | Topic Name invalid | CONNACK, PUBACK, DISCONNECT |
| 0x93 | Receive Maximum exceeded | DISCONNECT |
| 0x95 | Packet too large | CONNACK, DISCONNECT |
| 0x96 | Message rate too high | DISCONNECT |
| 0x97 | Quota exceeded | Acknowledgments, DISCONNECT |
| 0x98 | Administrative action | DISCONNECT |
| 0x99 | Payload format invalid | PUBACK, DISCONNECT |
| 0x9A | Retain not supported | CONNACK, DISCONNECT |
| 0x9B | QoS not supported | CONNACK, DISCONNECT |
| 0x9C | Use another server | CONNACK, DISCONNECT |
| 0x9D | Server moved | CONNACK, DISCONNECT |
| 0x9E | Shared Subscriptions not supported | SUBACK, DISCONNECT |
| 0x9F | Connection rate exceeded | CONNACK, DISCONNECT |
| 0xA1 | Subscription Identifiers not supported | SUBACK, DISCONNECT |
| 0xA2 | Wildcard Subscriptions not supported | SUBACK, DISCONNECT |

The optional **Reason String** property carries human-readable diagnostics for logs. It is not intended for program logic. A client can set **Request Problem Information = 0** in CONNECT to tell the broker not to send Reason Strings and User Properties on packets other than CONNACK and DISCONNECT, which saves bandwidth on constrained links.

---

### Session and Lifetime Controls

**Session refresher:** an MQTT session is the state a broker keeps for a ClientId, including subscriptions and in-flight or queued QoS 1/2 messages. MQTT 5.0 separates two concerns that 3.1.1 combined in one flag:

- **Clean Start** (CONNECT flag bit 1): 1 discards any existing session at connect, 0 resumes it if present.
- **Session Expiry Interval** (0x11): seconds the session survives after the connection closes. `0` or absent means the session ends at disconnect, `0xFFFFFFFF` means it never expires, and any other value is a countdown. A client may shorten or lengthen it in DISCONNECT, but may not change it from zero to non-zero.

The broker may override the value in CONNACK, and the client must honor the override.

Related lifetime features:

| Feature | Property | Behavior |
| --- | --- | --- |
| **Message Expiry Interval** | 0x02 in PUBLISH | Seconds a message may wait in the broker queue. On delivery the broker subtracts the time already spent queued. Expired messages are discarded. |
| **Will Delay Interval** | 0x18 in Will Properties | The will is published when the delay elapses or the session ends, whichever comes first. A reconnect within the delay cancels it. |
| **Server Keep Alive** | 0x13 in CONNACK | Broker forces the Keep Alive interval the client must use. |
| **Assigned Client Identifier** | 0x12 in CONNACK | Returned when the client connected with a zero-length ClientId. The client must reuse it to resume the session. |
| **DISCONNECT 0x04** | Reason code | Client disconnects but asks the broker to still publish the will. |

For industrial command topics, Message Expiry is a safety control: a "start pump" command queued during a network outage should expire rather than be executed when the device returns hours later.

---

### Flow Control and Resource Limits

MQTT 5.0 lets both sides declare what they can handle, and lets the broker advertise its capabilities in CONNACK so clients can adapt instead of failing.

| Property | Declared by | Meaning |
| --- | --- | --- |
| **Receive Maximum** (0x21) | Client in CONNECT, broker in CONNACK | Maximum number of unacknowledged QoS 1 and QoS 2 PUBLISH packets the sender of the property is willing to process concurrently. Default 65,535. Value 0 is a protocol error. Does not apply to QoS 0. |
| **Maximum Packet Size** (0x27) | Either side | Largest packet the declaring side accepts. Default is the protocol limit of 268,435,455 bytes. The other side must not send larger packets. |
| **Topic Alias Maximum** (0x22) | Either side | Number of topic aliases the declaring side accepts. Default 0 (aliases disabled). |
| **Maximum QoS** (0x24) | Broker | 0 or 1 when the broker does not support QoS 2 (or QoS 1). |
| **Retain Available** (0x25) | Broker | 0 means retained messages are not supported. |
| **Wildcard Subscription Available** (0x28) | Broker | 0 means `+` and `#` filters are refused. |
| **Subscription Identifiers Available** (0x29) | Broker | 0 means subscription identifiers are refused. |
| **Shared Subscription Available** (0x2A) | Broker | 0 means `$share/` filters are refused. |

A sender that would exceed Receive Maximum must wait for acknowledgments before sending more. A sender that exceeds it anyway can be disconnected with reason code 0x93.

#### Throughput Bound from Receive Maximum

If the receiver allows $W$ in-flight QoS 1 messages and each message waits one acknowledgment round trip of $R$ seconds, the maximum sustained rate over one connection is:

$$\text{Rate}_{max} \le \frac{W}{R}$$

**Example:** with $W = 20$ and a satellite-like $R = 0.6$ s, the ceiling is about $33$ messages per second. On the same link, $W = 100$ raises it to about $167$ messages per second. Raising Receive Maximum on high-latency links increases throughput, at the cost of more broker memory per client.

---

### Topic Aliases

A **Topic Alias** replaces a long topic name with a 2-byte integer on a single connection, reducing overhead for repetitive publishes such as `plant/site1/area3/line2/plc01/telemetry/temperature`.

1. The sender publishes once with the full topic name **and** a Topic Alias property, which establishes the mapping.
2. Subsequent PUBLISH packets carry a **zero-length topic name** plus the same alias.
3. Limits: an alias must be between 1 and the receiver's Topic Alias Maximum. Aliases are **per connection, per direction**, and are **not preserved** across reconnects, so they must be re-established after every CONNECT.

Bytes saved for a topic of $L$ bytes published $n$ times (each PUBLISH normally carries a 2-byte length prefix plus the name, and with an alias the later packets carry a 2-byte empty topic plus a 3-byte alias property):

$$S = (n-1)\,L - 3n$$

**Example:** $L = 48$, $n = 1000$ gives $S = 999 \cdot 48 - 3000 = 44{,}952$ bytes saved, roughly 45 KB per thousand messages before TCP and TLS overhead. The benefit is largest for long topic names on metered links.

---

### Subscription Enhancements

#### Subscription Options

Each topic filter in SUBSCRIBE is followed by an **options byte**:

| Bits | Field | Values |
| --- | --- | --- |
| 0-1 | Maximum QoS | 0, 1, 2 |
| 2 | **No Local** | 1 means messages published by this same client connection are not forwarded back to it |
| 3 | **Retain As Published** | 1 keeps the original RETAIN flag on forwarded messages. 0 (default) clears it on normal forwarding |
| 4-5 | **Retain Handling** | 0 send retained messages at subscribe time. 1 send them only if the subscription did not already exist. 2 never send them |
| 6-7 | Reserved | Must be 0 |

Uses:

- **No Local** prevents echo in bridges and in clients that both publish and subscribe to the same topic tree. Setting it on a shared subscription is a protocol error.
- **Retain As Published** is essential for bridges, because a bridge needs the retain flag preserved so it can replicate retained state to another broker.
- **Retain Handling 1** avoids re-delivering retained state on every reconnect with a resumed session. **Retain Handling 2** suits consumers that only want live data.

Example options bytes: QoS 1 + No Local + Retain Handling 2 is `0x20 | 0x04 | 0x01 = 0x25`. QoS 2 + Retain As Published + Retain Handling 1 is `0x10 | 0x08 | 0x02 = 0x1A`.

#### Subscription Identifier

A client can attach a numeric **Subscription Identifier** (1 to 268,435,455) to a SUBSCRIBE. The broker echoes it in every matching PUBLISH. The client can then route incoming messages to handlers by identifier rather than re-matching topic strings. If a message matches several overlapping subscriptions, the broker may deliver one copy with several identifiers or several copies, each with its own.

#### Shared Subscriptions

A **shared subscription** distributes messages among a group of subscribers so each message is delivered to **only one member** of the group. This enables horizontal scaling of consumers such as historians, stream processors and alarm engines. The filter syntax is:



```
$share/{ShareName}/{TopicFilter}
```

`ShareName` must not contain `/`, `+` or `#`. Clients that subscribe with the same ShareName and TopicFilter form one group. The member-selection strategy (round-robin, random, hash and so on) is implementation-defined. Retained message delivery to shared subscriptions is narrowly defined by the specification and varies by broker, so verify it on your broker.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="700" height="260" font-family="sans-serif" font-size="12">
<title>Shared Subscription Load Balancing (svg_diagram)</title>
<rect x="0" y="0" width="700" height="260" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="#000000">Shared Subscription Load Balancing (svg_diagram)</text>
<rect x="20" y="80" width="140" height="110" fill="#e3f2fd" stroke="#1565c0" />
<text x="90" y="110" text-anchor="middle" fill="#000000" font-weight="bold">Publishers</text>
<text x="90" y="134" text-anchor="middle" fill="#000000">plc01</text>
<text x="90" y="152" text-anchor="middle" fill="#000000">plc02</text>
<text x="90" y="170" text-anchor="middle" fill="#000000">plc03</text>
<rect x="270" y="80" width="160" height="110" fill="#fff3e0" stroke="#ef6c00" />
<text x="350" y="108" text-anchor="middle" fill="#000000" font-weight="bold">Broker</text>
<text x="350" y="130" text-anchor="middle" fill="#000000" font-size="10">$share/historian/</text>
<text x="350" y="146" text-anchor="middle" fill="#000000" font-size="10">plant/+/telemetry</text>
<text x="350" y="172" text-anchor="middle" fill="#000000" font-size="10">one member per message</text>
<rect x="540" y="50" width="140" height="40" fill="#c8e6c9" stroke="#2e7d32" />
<text x="610" y="75" text-anchor="middle" fill="#000000">hist-a</text>
<rect x="540" y="110" width="140" height="40" fill="#c8e6c9" stroke="#2e7d32" />
<text x="610" y="135" text-anchor="middle" fill="#000000">hist-b</text>
<rect x="540" y="170" width="140" height="40" fill="#c8e6c9" stroke="#2e7d32" />
<text x="610" y="195" text-anchor="middle" fill="#000000">hist-c</text>
<line x1="160" y1="135" x2="268" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="125" x2="538" y2="72" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="135" x2="538" y2="131" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="430" y1="145" x2="538" y2="192" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="350" y="240" text-anchor="middle" fill="#000000">Consumers share the workload as one logical subscriber</text>
</svg>

---

### Request/Response Pattern

MQTT 5.0 standardizes the request/response idiom on top of publish/subscribe with two PUBLISH properties:

- **Response Topic (0x08):** topic where the responder should publish its reply. It must not contain wildcards.
- **Correlation Data (0x09):** opaque binary token echoed back in the reply so the requester can match responses to requests.

The optional **Request Response Information** flag (CONNECT) asks the broker to return a **Response Information** string in CONNACK, which the client can use as the base for its reply topics. Broker support varies.

```mermaid
sequenceDiagram
    participant R as Requester hmi-01
    participant B as Broker
    participant D as Device plc01
    R->>B: SUBSCRIBE resp/hmi-01 (QoS 1)
    B-->>R: SUBACK
    D->>B: SUBSCRIBE plant/line2/plc01/cmd/set (QoS 1)
    B-->>D: SUBACK
    R->>B: PUBLISH plant/line2/plc01/cmd/set<br/>ResponseTopic=resp/hmi-01<br/>CorrelationData=0xA1B2<br/>MessageExpiry=10
    B->>D: PUBLISH (same properties forwarded)
    D->>D: Execute command
    D->>B: PUBLISH resp/hmi-01<br/>CorrelationData=0xA1B2
    B->>R: PUBLISH (reply)
    R->>R: Match CorrelationData, complete request
```

Design notes:

- Each requester should use a **unique** response topic such as `resp/<clientId>` and restrict it with ACLs, so other clients cannot read or spoof replies.
- Always set a **Message Expiry Interval** on requests so late requests are not executed.
- The requester implements its own timeout, since MQTT provides no delivery guarantee that a responder exists. Reason code 0x10 (No matching subscribers) in PUBACK can give early warning that nobody is listening.

---

### Metadata: User Properties, Payload Format, Content Type

| Feature | Purpose | Industrial example |
| --- | --- | --- |
| **User Property** (0x26) | Arbitrary UTF-8 key/value pairs, repeatable, order preserved, forwarded unchanged by the broker | `site=plant-a`, `schema=v3`, `trace-id=...`, `quality=good` |
| **Payload Format Indicator** (0x01) | 0 = unspecified bytes, 1 = UTF-8 text. A broker may validate the payload and reject invalid UTF-8 with reason code 0x99 | Mark JSON telemetry as text |
| **Content Type** (0x03) | MIME-style descriptor of the payload | `application/json`, `application/x-protobuf` |

With these properties a consumer can pick the correct decoder without parsing the payload or hard-coding topic-to-format rules, which helps when one broker carries mixed JSON and Protobuf traffic.

---

### Enhanced Authentication

MQTT 3.1.1 offers only username and password in CONNECT. MQTT 5.0 adds a **challenge/response** framework using the **AUTH packet** (type 15):

- CONNECT carries **Authentication Method** (for example `SCRAM-SHA-256`) and initial **Authentication Data**.
- The broker replies with AUTH, reason code **0x18 (Continue authentication)**, and its own Authentication Data, and the client answers the same way. This repeats until the broker sends CONNACK with success, or failure.
- After connection, the client may send AUTH with reason code **0x19 (Re-authenticate)** to refresh credentials, for example when a token is about to expire, without dropping the connection.
- Method names and their data formats are **not standardized** by MQTT. Support for SCRAM, Kerberos, or token-based methods depends on the broker and its plugins.

```mermaid
sequenceDiagram
    participant C as Client
    participant B as Broker
    C->>B: CONNECT (AuthMethod=SCRAM-SHA-256, AuthData=client-first)
    B-->>C: AUTH 0x18 Continue (AuthData=server-first)
    C->>B: AUTH 0x18 Continue (AuthData=client-final)
    B-->>C: CONNACK 0x00 Success (AuthData=server-final)
    Note over C,B: Session established
    C->>B: AUTH 0x19 Re-authenticate (AuthData=new credentials)
    B-->>C: AUTH 0x00 Success
```

If the broker does not support the requested method, it answers CONNACK 0x8C (Bad authentication method).

---

### Server-Initiated DISCONNECT and Redirection

In 3.1.1 the broker could only close the socket, leaving the client guessing. In 5.0 the broker sends **DISCONNECT with a reason code** (and optional Reason String) before closing. A client can then react precisely:

| Reason code | Sensible client reaction |
| --- | --- |
| 0x8B Server shutting down | Reconnect with backoff, possibly to another node |
| 0x8E Session taken over | Do **not** reconnect blindly. Another client is using the same ClientId |
| 0x93 / 0x96 / 0x97 | Reduce publish rate or in-flight count |
| 0x95 Packet too large | Fix payload size, do not retry unchanged |
| 0x87 Not authorized | Fix credentials or ACLs, do not hammer the broker |
| 0x9C / 0x9D | Connect to the address in **Server Reference** (temporary or permanent move) |

The Server Reference mechanism allows a cluster to shed load or migrate clients during maintenance without changing device firmware.

---

### Packet-Level Examples

**Example**

MQTT 5.0 CONNECT: ClientId `plc1`, Clean Start 1, Keep Alive 30 s, Session Expiry 3600 s, Topic Alias Maximum 10.



```
10 19                          Fixed header: CONNECT, remaining length 25
00 04 4D 51 54 54              Protocol name "MQTT"
05                             Protocol level 5 (MQTT 5.0)
02                             Connect flags: Clean Start = 1
00 1E                          Keep Alive = 30 s
08                             Property length = 8
   11 00 00 0E 10                Session Expiry Interval = 3600 (0x0E10)
   22 00 0A                      Topic Alias Maximum = 10
00 04 70 6C 63 31              ClientId "plc1"
```

A matching CONNACK announcing broker limits (Receive Maximum 20, Maximum QoS 1, Topic Alias Maximum 16):



```
20 0B                          Fixed header: CONNACK, remaining length 11
00                             Acknowledge flags: Session Present = 0
00                             Reason code 0x00 (Success)
08                             Property length = 8
   21 00 14                      Receive Maximum = 20
   24 01                         Maximum QoS = 1 (QoS 2 not supported)
   22 00 10                      Topic Alias Maximum = 16
```

A SUBSCRIBE for `a/b` with Subscription Identifier 7, QoS 1, No Local, Retain Handling 2:



```
82 0B                          Fixed header: SUBSCRIBE, remaining length 11
00 0A                          Packet Identifier = 10
02                             Property length = 2
   0B 07                         Subscription Identifier = 7
00 03 61 2F 62                 Topic filter "a/b"
25                             Options: RH=2, NL=1, QoS=1
```

---

### Implementation Examples

API names below follow paho-mqtt 2.x for Python and Mosquitto 2.x tools. Verify exact names and flags against your installed versions.

#### Python: Connect, Session, Will and Capability Discovery

```python
import paho.mqtt.client as mqtt
from paho.mqtt.packettypes import PacketTypes
from paho.mqtt.properties import Properties

BROKER = "broker.plant.local"
CLIENT_ID = "plc-line2-01"
STATUS = "plant/line2/plc01/status"


def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        print(f"Refused: {reason_code}")
        return
    # Broker-advertised limits arrive as CONNACK properties
    print("session_present:", flags.session_present)
    print("receive_maximum:", getattr(properties, "ReceiveMaximum", 65535))
    print("max_qos:", getattr(properties, "MaximumQoS", 2))
    print("topic_alias_max:", getattr(properties, "TopicAliasMaximum", 0))
    client.publish(STATUS, "online", qos=1, retain=True)


def on_disconnect(client, userdata, flags, reason_code, properties):
    # Server-initiated DISCONNECT exposes the reason code
    print("Disconnected:", reason_code)


client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                     client_id=CLIENT_ID, protocol=mqtt.MQTTv5)
client.on_connect = on_connect
client.on_disconnect = on_disconnect

will_props = Properties(PacketTypes.WILLMESSAGE)
will_props.WillDelayInterval = 10
client.will_set(STATUS, "offline", qos=1, retain=True, properties=will_props)

conn_props = Properties(PacketTypes.CONNECT)
conn_props.SessionExpiryInterval = 3600
conn_props.ReceiveMaximum = 20
conn_props.TopicAliasMaximum = 10

client.connect(BROKER, 1883, keepalive=30,
               clean_start=mqtt.MQTT_CLEAN_START_FIRST_ONLY,
               properties=conn_props)
client.loop_forever()
```

#### Python: Publish with Metadata, Expiry and Topic Alias

```python
pub_props = Properties(PacketTypes.PUBLISH)
pub_props.MessageExpiryInterval = 60
pub_props.ContentType = "application/json"
pub_props.PayloadFormatIndicator = 1
pub_props.UserProperty = [("site", "plant-a"), ("schema", "v3")]
pub_props.TopicAlias = 1

topic = "plant/site1/area3/line2/plc01/telemetry/temperature"

# First publish establishes the alias mapping (full topic + alias)
client.publish(topic, '{"t": 21.4}', qos=1, properties=pub_props)

# Later publishes may use an empty topic with the same alias
client.publish("", '{"t": 21.5}', qos=1, properties=pub_props)
```

Whether your client library allows an empty topic name with an alias can vary, so test it. Aliases must be re-established after each reconnect.

#### Python: Subscription Options, Identifier and Shared Subscription

```python
from paho.mqtt.subscribeoptions import SubscribeOptions

opts = SubscribeOptions(
    qos=1,
    noLocal=True,
    retainAsPublished=False,
    retainHandling=SubscribeOptions.RETAIN_DO_NOT_SEND,
)
sub_props = Properties(PacketTypes.SUBSCRIBE)
sub_props.SubscriptionIdentifier = 7

client.subscribe("plant/line2/+/status", options=opts, properties=sub_props)

# Shared subscription: one member of group "historian" receives each message
client.subscribe("$share/historian/plant/+/+/telemetry", qos=1)
```

#### Python: Request/Response

```python
import uuid

# Requester
RESP_TOPIC = f"resp/{CLIENT_ID}"
client.subscribe(RESP_TOPIC, qos=1)

req_props = Properties(PacketTypes.PUBLISH)
req_props.ResponseTopic = RESP_TOPIC
req_props.CorrelationData = uuid.uuid4().bytes
req_props.MessageExpiryInterval = 10
client.publish("plant/line2/plc01/cmd/set", '{"sp": 75}', qos=1,
               properties=req_props)


# Responder (inside on_message)
def on_message(client, userdata, msg):
    resp_topic = getattr(msg.properties, "ResponseTopic", None)
    corr = getattr(msg.properties, "CorrelationData", None)
    if resp_topic:
        rp = Properties(PacketTypes.PUBLISH)
        rp.CorrelationData = corr            # echo the token back
        client.publish(resp_topic, '{"ok": true}', qos=1, properties=rp)
```

#### Mosquitto Command-Line Clients

```bash
# Publish with MQTT 5.0 properties
mosquitto_pub -V mqttv5 -h broker.plant.local -q 1 \
  -t plant/line2/plc01/telemetry -m '{"t":21.4}' \
  -D publish message-expiry-interval 60 \
  -D publish content-type application/json \
  -D publish user-property site plant-a

# Shared subscriber, persistent session for 1 hour, no retained delivery
mosquitto_sub -V mqttv5 -h broker.plant.local -i hist-a -c -x 3600 -q 1 \
  -t '$share/historian/plant/+/+/telemetry' -F '%t %p'

# No Local and Retain Handling example
mosquitto_sub -V mqttv5 -h broker.plant.local -t 'plant/#' \
  --no-local --retain-handling never
```

Single quotes keep the shell from expanding `$share`. Flag names vary by release, so confirm them with `--help`.

#### Mosquitto Broker Settings Relevant to MQTT 5

```conf
listener 1883

# Advertised through CONNACK properties
max_packet_size 1048576
max_topic_alias 32
max_keepalive 120
max_qos 2
retain_available true

# Protocol-level flow control and queues
max_inflight_messages 20
max_queued_messages 1000

# Persistent sessions
persistence true
persistent_client_expiration 7d
```

Option names follow Mosquitto 2.x documentation. Other brokers (EMQX, HiveMQ, VerneMQ, NanoMQ) expose equivalents under different names and differ in which MQTT 5 features they fully implement.

---

### Industrial and IIoT Design Patterns

| Need | MQTT 5 feature | Pattern |
| --- | --- | --- |
| Scale ingest from thousands of devices | Shared subscriptions | Historian workers join `$share/historian/...` so each reading is stored once |
| Avoid executing stale commands | Message Expiry Interval | Commands expire in seconds, telemetry may expire in minutes |
| Device status without false alarms | Will Delay Interval + retained birth/death | Will delay of several seconds absorbs Wi-Fi roaming glitches |
| Protect brokers from overload | Receive Maximum, Maximum Packet Size, reason codes 0x93/0x95/0x96/0x97 | Limits are declared up front and violations are reported explicitly |
| Reduce cellular data usage | Topic Alias, Request Problem Information = 0 | Long hierarchical topics are sent once per connection |
| Bridge two brokers without loops | No Local, Retain As Published | Bridge subscribes with both flags so echoes are suppressed and retained state is preserved |
| Command with acknowledgment | Response Topic + Correlation Data | HMI sends a setpoint and receives a reply on its own topic |
| Mixed payload formats | Content Type, Payload Format Indicator, User Properties | Consumers pick a decoder from metadata instead of topic conventions |
| Credential rotation for long-lived links | Enhanced authentication re-authentication | Edge gateway refreshes its token without disconnecting |
| Cluster maintenance | Server Reference with 0x9C/0x9D | Drain a node by redirecting clients |
| Diagnose field failures | Reason codes and Reason String | Logs show "not authorized" or "quota exceeded" instead of "connection closed" |

Note: the Sparkplug specification for industrial MQTT payloads and state management was written around MQTT 3.1.1 semantics. Whether and how a given Sparkplug version supports MQTT 5 features should be verified against the version you implement.

---

### Migration and Compatibility

1. **Protocol level is negotiated per connection.** A broker supporting both versions treats a level-4 client and a level-5 client separately, and they can exchange messages. A 3.1.1 subscriber simply does not see 5.0 properties.
2. **Unsupported version:** a broker that does not support 5.0 may reject the connection (CONNACK return code 0x01 in 3.1.1 semantics, or 0x84 when it answers in 5.0 format) or simply close the socket. Clients should handle both.
3. **Managed cloud brokers differ.** Some managed MQTT services implement MQTT 5 fully, some partially, and some only 3.1.1 [Inference]. Check the provider's current documentation before designing around a feature.
4. **Bridges:** configure bridge connections with an MQTT 5 protocol version if you need properties, No Local or Retain As Published to cross the bridge.
5. **Behavioral differences to audit when upgrading a client:**
   - Clean Session = 0 becomes Clean Start = 0 **plus** a Session Expiry Interval. Forgetting the expiry yields a session that ends at disconnect.
   - Zero-length ClientIds become legal with persistent sessions, using the Assigned Client Identifier.
   - Retransmission happens only on reconnect, never on a live connection.
   - Client code must check both the broker's advertised limits and reason codes in every acknowledgment.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Setting Clean Start = 0 but no Session Expiry Interval | Session is discarded at disconnect, so queued QoS 1 messages are lost | Always set Session Expiry when persistence is needed |
| Using a Topic Alias after a reconnect without re-sending the full topic | Protocol error and disconnect | Reset alias state in the connect handler |
| Exceeding the broker's Receive Maximum | DISCONNECT 0x93 | Read Receive Maximum from CONNACK and throttle in-flight QoS 1/2 messages |
| Publishing to a broker that does not support QoS 2 or retain | DISCONNECT 0x9B / 0x9A | Check Maximum QoS and Retain Available in CONNACK |
| Setting No Local on a shared subscription | Protocol error | Do not combine them |
| Ignoring reason codes in PUBACK and SUBACK | Silent data loss (for example 0x87 Not authorized goes unnoticed) | Handle every reason code >= 0x80 |
| Wildcards in Response Topic | Malformed request | Use a concrete topic |
| Shared request/response topic for all requesters | Replies are read by the wrong client | Use a unique per-client response topic with ACLs |
| Invalid UTF-8 with Payload Format Indicator = 1 | Reason code 0x99 or disconnect | Only set the indicator on valid UTF-8 text |
| Packets larger than the receiver's Maximum Packet Size | DISCONNECT 0x95 | Respect the peer's declared limit |
| Duplicate ClientIds | Endless session takeover (0x8E) | Derive ClientId from a unique hardware identity |
| Assuming all brokers implement every feature | Features silently unavailable | Read CONNACK capability properties and test against the real broker |
| Relying on Reason String for logic | Text can change between versions | Branch on the numeric reason code |

---

**Key Points**

- MQTT 5.0 (OASIS, 2019, protocol level 5) extends 3.1.1 with typed **properties**, **reason codes** on all acknowledgments, and server-sent DISCONNECT packets.
- Session lifetime is now controlled by **Clean Start** plus **Session Expiry Interval**, message lifetime by **Message Expiry Interval**, and will timing by **Will Delay Interval**.
- **Receive Maximum**, **Maximum Packet Size** and broker-advertised capabilities in CONNACK give both sides standard flow control and feature discovery, and $\text{Rate}_{max} \le W/R$ bounds QoS 1 throughput per connection.
- **Topic Aliases** cut repeated topic bytes with savings of $(n-1)L - 3n$ bytes, but mappings are per connection and must be re-established after reconnect.
- Subscription options (**No Local**, **Retain As Published**, **Retain Handling**), **Subscription Identifiers** and **shared subscriptions** (`$share/group/filter`) enable bridging, routing and horizontal scaling.
- **Response Topic** and **Correlation Data** standardize request/response, and should be paired with Message Expiry and per-client ACLs.
- **User Properties**, **Content Type** and **Payload Format Indicator** carry metadata without altering payloads.
- **Enhanced authentication** uses the AUTH packet for multi-step challenge/response and in-session re-authentication, but the methods themselves are broker-specific.
- Broker and client-library support for individual features varies, so verify against the real environment.

**Conclusion**

MQTT 5.0 turns a minimalist transport into one that can explain its failures, negotiate its limits and scale its consumers. For industrial and IIoT systems these changes show up as fewer silent failures, safer command handling through expiry, better behavior on constrained links, and cleaner multi-broker and multi-consumer architectures. The practical approach is to adopt features selectively: start with reason codes, Session Expiry and Message Expiry, then add shared subscriptions, flow-control limits and request/response where the architecture needs them, testing each against the actual broker in use.

**Related Topics**

- MQTT sessions, Last Will and Keep Alive in depth
- QoS 0/1/2 handshakes and in-flight window management
- Retained messages and birth/death status design
- Sparkplug B topic namespace and state management
- MQTT broker clustering, bridging and session migration
- TLS, client certificates, ACL design and SCRAM/token-based authentication for MQTT
- MQTT over WebSocket and NAT traversal
- Comparison of MQTT with AMQP, Kafka, OPC UA PubSub and DDS
- MQTT-SN for constrained devices
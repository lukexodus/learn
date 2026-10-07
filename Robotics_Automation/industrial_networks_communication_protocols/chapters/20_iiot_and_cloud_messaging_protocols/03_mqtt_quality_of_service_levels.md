## MQTT Quality of Service Levels


### Overview

**Quality of Service (QoS)** in MQTT is a per-message and per-subscription setting that defines the **delivery guarantee** between two MQTT endpoints (a client and a broker). MQTT defines three levels: **QoS 0 (at most once)**, **QoS 1 (at least once)**, and **QoS 2 (exactly once)**. The levels trade delivery assurance against bandwidth, latency, client state, and broker resources.

QoS is defined in the OASIS MQTT specifications (v3.1.1, also ISO/IEC 20922, and v5.0). The core mechanics are the same in both versions. MQTT v5 adds reason codes, flow control (`Receive Maximum`), and stricter retransmission rules.

**Key Points**

- QoS is negotiated **per hop**, not end to end. A message travels publisher to broker at one QoS, then broker to each subscriber at a possibly different QoS.
- The QoS delivered to a subscriber is the **minimum** of the publish QoS and the QoS granted to the subscription.
- QoS only applies on top of a **reliable, ordered transport** (TCP, TLS, WebSocket). It protects against loss caused by connection failures, not against loss inside a healthy TCP stream.
- Higher QoS increases packet count, latency, and stored state on both client and broker.
- QoS governs the **MQTT protocol exchange**. It does not guarantee that an application has processed the message.

### Why QoS Exists

TCP already guarantees ordered delivery while a connection is alive. MQTT QoS addresses what TCP cannot:

| Problem | How QoS Helps |
| --- | --- |
| Connection drops after a packet is handed to TCP but before the peer processes it | Acknowledgements let the sender know whether the peer accepted the message |
| Client reconnects and does not know which messages were received | Persistent sessions with packet identifiers allow retransmission of unacknowledged messages |
| Duplicate delivery after a retry | QoS 2 handshake lets the receiver suppress duplicates |
| Offline subscribers miss messages | Persistent sessions queue QoS 1 and QoS 2 messages for later delivery |

### The Three QoS Levels

| Attribute | QoS 0 | QoS 1 | QoS 2 |
| --- | --- | --- | --- |
| **Name** | At most once | At least once | Exactly once |
| **Guarantee** | Best effort; may be lost | Delivered one or more times | Delivered once (per hop, at the protocol level) |
| **Packets per message** | 1 (`PUBLISH`) | 2 (`PUBLISH`, `PUBACK`) | 4 (`PUBLISH`, `PUBREC`, `PUBREL`, `PUBCOMP`) |
| **Packet identifier** | Not used | Required | Required |
| **Sender stores message** | No | Until `PUBACK` | Until `PUBREC`, then state until `PUBCOMP` |
| **Duplicates possible** | No | Yes | No (at protocol level) |
| **Loss possible** | Yes | No (while session state is kept) | No (while session state is kept) |
| **Queued for offline subscriber** | Not by specification | Yes (persistent session) | Yes (persistent session) |
| **Relative overhead** | Lowest | Moderate | Highest |
| **Typical use** | High-rate telemetry, non-critical updates | Most telemetry, idempotent commands | Non-idempotent actions, billing-like events |

### QoS 0: At Most Once

The sender transmits one `PUBLISH` packet and does not wait for an acknowledgement. Delivery relies solely on the underlying TCP connection.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: PUBLISH (QoS 0, no packet id)
    Note over S: Fire and forget. No retransmission.
```

| Property | Detail |
| --- | --- |
| Acknowledgement | None |
| Retransmission | Never |
| Loss scenarios | Connection drops before the receiver reads the packet; receiver or broker discards due to limits; subscriber offline |
| Ordering | Preserved within a live connection |
| `DUP` flag | Must be 0 |
| Broker queueing for offline clients | Not required by the specification; some brokers offer it as an option. [Unverified: per-broker behavior] |

**Suitable for:** frequent periodic samples where the next value supersedes a lost one, non-critical dashboards, and links where bandwidth and power are constrained.

### QoS 1: At Least Once

The sender stores the message and retransmits until it receives a `PUBACK` with the same packet identifier. A lost `PUBACK` leads to a retransmission, so the receiver can see the same message twice.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: PUBLISH (QoS 1, packetId=7, DUP=0)
    R->>R: Deliver to application / forward
    R-->>S: PUBACK (packetId=7)
    Note over S: Message discarded after PUBACK
    Note over S,R: If PUBACK is lost
    S->>R: PUBLISH (QoS 1, packetId=7, DUP=1) on reconnect
    R-->>S: PUBACK (packetId=7)
    Note over R: Application may see a duplicate
```

| Property | Detail |
| --- | --- |
| Acknowledgement | `PUBACK` carrying the packet identifier |
| Retransmission trigger | v3.1.1: client may retransmit on timeout; both versions retransmit on reconnect with a persistent session. v5: retransmission only on reconnect, not on a live connection |
| Duplicate marker | `DUP=1` on retransmitted `PUBLISH` (informational; a receiver must not rely on it to detect duplicates) |
| Receiver responsibility | Forward or deliver before sending `PUBACK` (or take ownership of the message) |
| Duplicate handling | Application must be **idempotent** or deduplicate (for example by message ID or timestamp) |

**Suitable for:** the default choice for most industrial telemetry, status updates, and commands that can be safely applied twice (for example "set setpoint to 1500").

### QoS 2: Exactly Once

QoS 2 uses a four-packet handshake so both sides agree that the message was received once, and so the receiver can discard duplicates before the handshake completes.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: PUBLISH (QoS 2, packetId=8)
    R->>R: Store packetId, deliver message once
    R-->>S: PUBREC (packetId=8)
    S->>R: PUBREL (packetId=8)
    R->>R: Release packetId state
    R-->>S: PUBCOMP (packetId=8)
    Note over S: Sender state discarded after PUBCOMP
```

| Step | Packet | Meaning |
| --- | --- | --- |
| 1 | `PUBLISH` | Sender offers the message with a packet identifier |
| 2 | `PUBREC` | Receiver has the message and stored its identifier; sender may discard the payload |
| 3 | `PUBREL` | Sender releases the message; receiver may discard the identifier state |
| 4 | `PUBCOMP` | Receiver confirms completion; sender discards the identifier |

MQTT defines two permissible receiver strategies for when the message is handed onward (on `PUBLISH` receipt, or on `PUBREL` receipt), as long as it is handed on only once. Consequently, the moment a subscriber application sees the message can vary by broker. [Unverified: per-broker strategy]

**Recovery rules**

| Failure Point | Recovery |
| --- | --- |
| `PUBLISH` lost | Sender resends `PUBLISH` (`DUP=1`) |
| `PUBREC` lost | Sender resends `PUBLISH`; receiver recognizes the identifier and replies `PUBREC` again without redelivering |
| `PUBREL` lost | Sender resends `PUBREL`; receiver replies `PUBCOMP` |
| `PUBCOMP` lost | Sender resends `PUBREL`; receiver replies `PUBCOMP` again |

**Key Points**

- Once a sender has received `PUBREC`, it must resend `PUBREL` (not `PUBLISH`) after a reconnect.
- "Exactly once" applies to the **MQTT delivery protocol on each hop**. If a publisher application crashes and republishes the same logical event as a new MQTT message, the broker sees two separate messages. End-to-end exactly-once behavior requires application-level design (idempotency keys). [Inference: real end-to-end semantics depend on client implementation]

### End-to-End Flow Across a Broker

QoS is applied independently on each hop.

```mermaid
flowchart LR
    P[Publisher<br/>publishes at QoS 2] -->|hop 1: QoS 2| B[Broker]
    B -->|hop 2: min 2,1 = QoS 1| S1[Subscriber A<br/>subscribed at QoS 1]
    B -->|hop 2: min 2,0 = QoS 0| S2[Subscriber B<br/>subscribed at QoS 0]
    B -->|hop 2: min 2,2 = QoS 2| S3[Subscriber C<br/>subscribed at QoS 2]
```

Delivered QoS per subscriber:

$$QoS_{delivered} = \min\left(QoS_{publish},\ QoS_{subscription}\right)$$

| Publish QoS | Subscription QoS | Delivered QoS |
| --- | --- | --- |
| 0 | 0, 1, or 2 | 0 |
| 1 | 0 | 0 |
| 1 | 1 or 2 | 1 |
| 2 | 0 | 0 |
| 2 | 1 | 1 |
| 2 | 2 | 2 |

**Consequences**

- A QoS 2 publish does **not** guarantee QoS 2 delivery to every subscriber. The publisher cannot know each subscriber's granted QoS.
- A QoS 0 publish is never upgraded, even if the subscriber requested QoS 2.
- The broker may grant a **lower QoS than requested** in `SUBACK`. Clients must read the granted value.
- In v5, `SUBACK` reason codes `0x00`, `0x01`, `0x02` indicate granted QoS 0, 1, 2; values of `0x80` or above indicate failure.

### Packet Identifiers

| Property | Detail |
| --- | --- |
| Size | 16 bits (1 to 65,535; 0 is invalid) |
| Used by | QoS 1 and QoS 2 `PUBLISH`, `PUBACK`, `PUBREC`, `PUBREL`, `PUBCOMP`, and `SUBSCRIBE`/`SUBACK`/`UNSUBSCRIBE`/`UNSUBACK` |
| Scope | Per client and per direction (client to server and server to client identifiers are independent) |
| Reuse | An identifier becomes reusable once the exchange completes (`PUBACK` for QoS 1, `PUBCOMP` for QoS 2) |
| Maximum in flight | Up to 65,535 unacknowledged messages per direction by identifier space; practical limits are lower (see in-flight windows) |

The identifier space bounds the theoretical in-flight window:

$$W_{max} = 2^{16} - 1 = 65{,}535$$

### Sessions, Persistence, and QoS

QoS 1 and QoS 2 guarantees depend on **session state** surviving a disconnect. State includes unacknowledged messages, in-flight QoS 2 state, subscriptions, and queued messages for offline clients.

| Setting | v3.1.1 | v5.0 |
| --- | --- | --- |
| Discard state on connect | `Clean Session = 1` | `Clean Start = 1` |
| Keep state | `Clean Session = 0` | `Clean Start = 0` with `Session Expiry Interval > 0` |
| Expiry | None specified (broker policy) | `Session Expiry Interval` in seconds |
| Session Present indicator | `CONNACK` `sessionPresent` | `CONNACK` `Session Present` |

| Client Session | Effect on QoS |
| --- | --- |
| **Clean session** | QoS 1/2 guarantees apply only while the connection is alive. After disconnect, in-flight and queued messages are discarded |
| **Persistent session** | Unacknowledged QoS 1/2 messages from the client are retransmitted on reconnect; the broker queues QoS 1/2 messages for an offline subscriber and delivers them after reconnect |

**Key Points**

- A subscriber using **QoS 1 subscriptions without a persistent session** will not receive messages published while it was offline.
- The client must reuse the **same ClientId** to resume a session.
- Queue sizes, retention time, and overflow policy are broker configuration. When a queue is full, brokers typically drop the oldest or newest message, which silently weakens the QoS guarantee. [Inference: behavior is broker-specific]
- A client checking `sessionPresent = 0` after expecting a resumed session should assume that state was lost and re-subscribe.

### Message Ordering

| Scope | Ordering Guarantee |
| --- | --- |
| Same client, same connection, QoS 0 | In order as sent |
| Same client, same topic, QoS 1 or 2 | The specification requires a broker to deliver messages from one publisher on one topic in the order received, for messages of the same QoS. Retransmissions after failures can lead a QoS 1 subscriber to see reordering |
| Mixed QoS on one topic | No ordering guarantee between QoS 0 messages and QoS 1/2 messages on the same stream |
| Across different topics | No ordering guarantee |
| Across reconnects | Retransmitted messages are resent in original order per the specification, but interleaving with new messages is implementation-dependent |
| Multiple publishers | No global order |

v5 tightens the rules: retransmission occurs only on reconnect, which reduces the chance of in-session reordering. Applications that need strict ordering should include **sequence numbers** in the payload.

### Flow Control and In-Flight Windows

A sender that publishes faster than the receiver acknowledges accumulates unacknowledged messages. Limiting these prevents memory exhaustion.

| Mechanism | Version | Description |
| --- | --- | --- |
| **Receive Maximum** | v5 | Each side declares the maximum number of concurrent unacknowledged QoS 1/2 messages it will accept (default 65,535) |
| **Broker-specific in-flight limit** | v3.1.1 and v5 | Setting such as `max_inflight_messages` in Mosquitto; excess messages wait in a queue |
| **Client library window** | Both | Most clients cap outstanding publishes |
| **Maximum Packet Size** | v5 | Negotiated upper bound on packet size |
| **Quota exceeded reason code** | v5 | `0x97` (Quota exceeded) may be returned when limits are exceeded |

With round-trip time $T_{RTT}$ and an in-flight window of $W$ messages, the maximum sustained QoS 1 throughput of a single connection is approximately:

$$R_{max} \approx \frac{W}{T_{RTT}}$$

For QoS 2, each message needs two round trips (`PUBLISH`/`PUBREC` and `PUBREL`/`PUBCOMP`), so:

$$R_{max,QoS2} \approx \frac{W}{2\,T_{RTT}}$$

**Worked example:** with $W = 20$ and $T_{RTT} = 100\ \text{ms}$, QoS 1 caps near 200 messages per second, and QoS 2 near 100 messages per second per connection. Real throughput also depends on broker and client processing. [Inference: figures are first-order estimates]

### Overhead Comparison

For a small telemetry payload, per-message packet count drives bandwidth and latency.

| Metric | QoS 0 | QoS 1 | QoS 2 |
| --- | --- | --- | --- |
| Packets in the publish direction | 1 | 1 (plus retransmissions) | 2 (`PUBLISH`, `PUBREL`) |
| Packets in the reverse direction | 0 | 1 | 2 |
| Round trips before sender can release state | 0 | 1 | 2 |
| Approximate fixed-header bytes per control packet | not applicable for acks | 4 bytes for `PUBACK` (2-byte fixed header + 2-byte identifier, v3.1.1) | 4 bytes each for `PUBREC`, `PUBREL`, `PUBCOMP` |
| Broker per-message state | None | Until `PUBACK` | Until `PUBCOMP` |

v5 acknowledgement packets may be slightly larger when they carry reason codes and properties; when the reason code is `0x00` and there are no properties, the remaining-length can be shortened to 2.

### Retransmission and Duplicate Handling

| Item | Detail |
| --- | --- |
| `DUP` flag | Set to 1 on retransmitted `PUBLISH`. It is a hint, not a reliable duplicate detector, because the receiver might not have seen the original |
| Duplicate detection at the application | Include a message ID, sequence number, or source timestamp in the payload |
| Idempotent operations | "Set value to X" tolerates duplicates; "increment counter" does not |
| QoS 2 deduplication | Performed at the protocol level by identifier state, not by payload comparison |
| Retry timeouts | Not standardized in v3.1.1; client libraries define them. v5 forbids retransmission on a live connection |

Example application-level deduplication record:

```plaintext
{
  "msgId": "f7c2a91e-4c1b-4a0e-9d3e-2b1f0c6a8e11",
  "seq": 48213,
  "ts": 1735689600000,
  "v": 1498.7
}
```

The consumer keeps a bounded recent-ID set (or the last processed `seq` per source) and ignores repeats.

### Choosing a QoS Level

```mermaid
flowchart TD
    A[New message flow] --> B{Is loss acceptable?}
    B -->|Yes, next sample supersedes| Q0[QoS 0]
    B -->|No| C{Are duplicates harmless<br/>or deduplicated by app?}
    C -->|Yes| Q1[QoS 1]
    C -->|No| D{Is the overhead and<br/>state of QoS 2 acceptable?}
    D -->|Yes| Q2[QoS 2]
    D -->|No| E[QoS 1 plus application-level<br/>idempotency key]
```

| Data Class | Recommended QoS | Rationale |
| --- | --- | --- |
| High-rate process samples (for example 1 Hz to 100 Hz) | 0 | The next sample replaces a lost one; overhead matters |
| Slowly changing state and status | 1 (often retained) | Loss would leave stale state; duplicates harmless |
| Alarms and events | 1 | Must arrive; consumers deduplicate by event ID |
| Setpoints and idempotent commands | 1 | Re-applying a setpoint is safe |
| Non-idempotent commands (for example "dispense one batch") | 2, or QoS 1 with an idempotency key | Avoid double execution |
| Presence (LWT and online/offline) | 1 | Reliable presence changes |
| Bulk or batched uploads after an outage | 1 | Throughput and reliability balance |
| Firmware or configuration trigger messages | 1 or 2 | Correctness matters more than speed |

Many industrial designs standardize on **QoS 0 for high-rate telemetry and QoS 1 for everything else**, using QoS 2 sparingly. Sparkplug B, for example, specifies QoS 0 for most data messages and QoS 1 for certain messages; confirm the exact requirements against the specification version in use. [Unverified: per-message QoS details vary across revisions]

### Interaction with Other MQTT Features

| Feature | Interaction with QoS |
| --- | --- |
| **Retained messages** | Stored with the original publish QoS and delivered at the minimum of stored QoS and subscription QoS |
| **Last Will** | Has its own `Will QoS` (0, 1, or 2), applied when the broker publishes the will |
| **Persistent sessions** | Required for QoS 1/2 guarantees across disconnects |
| **Shared subscriptions (v5)** | QoS is per member subscription; if a member disconnects without acknowledging, the broker may redeliver to another member, which can create duplicates |
| **Message expiry (v5)** | A queued QoS 1/2 message may expire before delivery; the remaining interval is adjusted on delivery |
| **Bridging** | Each bridge link has its own QoS; the bridge subscription QoS can downgrade messages |
| **Clustered brokers** | Delivery guarantees between nodes are implementation-specific. [Unverified: behavior varies by product] |
| **Keep alive** | Detects dead connections so retransmission can occur on reconnect |

### QoS and Network Conditions

| Condition | Effect |
| --- | --- |
| **High latency link** | QoS 1/2 throughput per connection falls as $W/T_{RTT}$; raise the in-flight window or use QoS 0 |
| **Lossy link with frequent drops** | QoS 1/2 with persistent session provides recovery; QoS 0 loses in-flight messages on each drop |
| **Half-open TCP connection** | Sender may believe messages are delivered; acknowledgements never arrive; keep alive and acknowledgement timeouts expose the problem |
| **Reconnect storm** | Many clients retransmitting unacknowledged messages at once; use jittered backoff |
| **Broker restart** | In-flight and queued state survives only if broker persistence is enabled |
| **Slow consumer** | Broker queue grows up to its limit, then drops messages according to policy |

### Practical Example: Setting QoS in Python (paho-mqtt)

The example uses `paho-mqtt` 2.x with MQTT v5. Callback signatures and constants differ between library versions.

```python
import json, time, uuid
import paho.mqtt.client as mqtt
from paho.mqtt.properties import Properties
from paho.mqtt.packettypes import PacketTypes
from paho.mqtt.subscribeoptions import SubscribeOptions

BROKER, PORT = "broker.plant.local", 8883
BASE = "acme/manila/packaging/line2/filler01"

# ---------- Publisher ----------
pub = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                  client_id="filler01-pub", protocol=mqtt.MQTTv5)
pub.tls_set(ca_certs="ca.pem", certfile="client.pem", keyfile="client.key")

# Persistent session so unacknowledged QoS 1/2 messages survive a reconnect
conn_props = Properties(PacketTypes.CONNECT)
conn_props.SessionExpiryInterval = 3600          # seconds
conn_props.ReceiveMaximum = 20                   # in-flight window we accept

pub.connect(BROKER, PORT, keepalive=30, clean_start=False, properties=conn_props)
pub.loop_start()

# QoS 0: high-rate telemetry, loss tolerated
pub.publish(f"{BASE}/telemetry/speed",
            json.dumps({"ts": int(time.time() * 1000), "v": 1498.7}), qos=0)

# QoS 1: alarm with an application-level ID for deduplication
alarm = {"id": str(uuid.uuid4()), "ts": int(time.time() * 1000), "code": "OVERTEMP"}
info = pub.publish(f"{BASE}/event/alarm", json.dumps(alarm), qos=1)
info.wait_for_publish(timeout=10)                # returns after PUBACK

# QoS 2: non-idempotent command
cmd = pub.publish(f"{BASE}/cmd/dispense", json.dumps({"batch": 42}), qos=2)
cmd.wait_for_publish(timeout=10)                 # returns after PUBCOMP

# ---------- Subscriber ----------
seen_ids = set()

def on_connect(client, userdata, flags, reason_code, properties):
    # Request QoS 1; inspect the granted QoS in on_subscribe
    client.subscribe(f"{BASE}/event/#", options=SubscribeOptions(qos=1))

def on_subscribe(client, userdata, mid, reason_codes, properties):
    for rc in reason_codes:
        print("granted QoS / result:", rc)       # 0, 1, 2 granted; >= 0x80 failure

def on_message(client, userdata, msg):
    body = json.loads(msg.payload)
    if body.get("id") in seen_ids:               # application-level dedup (QoS 1 duplicates)
        return
    seen_ids.add(body["id"])
    print(f"{msg.topic} qos={msg.qos} dup={msg.dup} payload={body}")

sub = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                  client_id="alarm-consumer", protocol=mqtt.MQTTv5)
sub.tls_set(ca_certs="ca.pem")
sub.username_pw_set("monitor", "use-a-secret-store")
sub.on_connect, sub.on_subscribe, sub.on_message = on_connect, on_subscribe, on_message
sub.connect(BROKER, PORT, keepalive=30, clean_start=False, properties=conn_props)
sub.loop_forever()
```

**Output** (conceptual): The QoS 0 sample may be lost if the link drops at that moment. The QoS 1 alarm is delivered at least once; the consumer discards a repeated `id`. The QoS 2 command completes the four-packet handshake, and `wait_for_publish` returns only after `PUBCOMP`. Because the subscriber has a persistent session, alarms published while it was offline are delivered after it reconnects, subject to broker queue limits.

### Practical Example: Observing QoS with Mosquitto Clients

```bash
# Subscriber requesting QoS 2, persistent session (-c), fixed client id (-i)
mosquitto_sub -h broker.plant.local -p 8883 --cafile ca.pem \
  --cert client.pem --key client.key \
  -i alarm-consumer -c -q 2 -t 'acme/manila/packaging/line2/+/event/#' -v

# Publishers at different QoS levels
mosquitto_pub -h broker.plant.local -p 8883 --cafile ca.pem \
  --cert client.pem --key client.key -q 0 \
  -t 'acme/manila/packaging/line2/filler01/event/test' -m 'qos0'

mosquitto_pub -h broker.plant.local -p 8883 --cafile ca.pem \
  --cert client.pem --key client.key -q 1 \
  -t 'acme/manila/packaging/line2/filler01/event/test' -m 'qos1'

mosquitto_pub -h broker.plant.local -p 8883 --cafile ca.pem \
  --cert client.pem --key client.key -q 2 \
  -t 'acme/manila/packaging/line2/filler01/event/test' -m 'qos2'
```

Running a packet capture (for example Wireshark with its MQTT dissector, decrypting TLS or using an unencrypted test broker) shows the packet sequences: one packet for QoS 0, two for QoS 1, and four for QoS 2.

### Broker Configuration Considerations (Mosquitto Example)

```plaintext
# Illustrative options; names and defaults vary by broker and version
persistence true
persistence_location /var/lib/mosquitto/

max_inflight_messages 20          # unacknowledged QoS 1/2 messages per client
max_queued_messages 1000          # queued messages for offline persistent sessions
max_queued_bytes 0                # 0 = no byte limit
queue_qos0_messages false         # queue QoS 0 for offline persistent clients (off by default)
upgrade_outgoing_qos false        # do not raise delivered QoS above the publish QoS
persistent_client_expiration 1d   # discard idle persistent sessions after one day
```

| Setting Concept | Purpose |
| --- | --- |
| In-flight limit | Bounds unacknowledged messages and memory per client |
| Queue limit | Bounds offline storage; overflow silently drops messages |
| QoS 0 queueing | Optional behavior outside the core specification |
| QoS upgrade | Some brokers can upgrade delivery QoS to the subscription QoS. Not specification-conformant behavior by default, so use with care |
| Session expiry | Reclaims state from devices that never return |

### Monitoring and Diagnostics

| Signal | What It Indicates |
| --- | --- |
| Growing in-flight count | Slow or stalled acknowledgements from a peer |
| Growing offline queue depth | Subscriber disconnected or too slow |
| Dropped-message counters | Queue overflow or limit violations |
| High retransmission or `DUP` rate | Unstable links or acknowledgement loss |
| Repeated reconnects with `sessionPresent = 0` | Session state is being lost (Clean Session set, expiry, or broker restart) |
| `$SYS` broker metrics (for example messages dropped, inflight, stored) | Broker-level view; names vary by broker |
| Client-side publish latency (time to `PUBACK` or `PUBCOMP`) | Round-trip and broker processing delay |

### Design Checklist

1. **Classify each data flow**: sample, state, event, command, presence.
2. **Assign QoS per flow**: 0 for tolerant high-rate data, 1 as the default, 2 only where duplicates are harmful.
3. **Make consumers idempotent** or add message IDs and sequence numbers for deduplication.
4. **Select session policy**: persistent sessions with a bounded expiry for consumers that must not miss QoS 1/2 messages.
5. **Use stable ClientIds** so sessions can resume.
6. **Verify granted QoS** in `SUBACK` and handle downgrades.
7. **Set in-flight windows** (`Receive Maximum`, broker limits) to match link latency and throughput needs.
8. **Bound queues** and decide the overflow policy; monitor drops.
9. **Include source timestamps** in payloads; QoS does not convey event time or freshness.
10. **Tune keep alive and acknowledgement timeouts** to detect half-open connections before NAT or firewall idle timers fire.
11. **Use jittered exponential backoff** on reconnect to avoid retransmission storms.
12. **Test failure modes**: drop the connection mid-handshake, restart the broker, fill the offline queue, reconnect with a clean session, and inject duplicate ClientIds.

### Common Pitfalls

**Key Points**

- **Assuming end-to-end QoS**: a QoS 2 publish can still reach a subscriber at QoS 0 or 1.
- **Believing QoS 2 means exactly-once application processing**: it covers the MQTT hop only, so non-idempotent operations still need application-level safeguards.
- **QoS 1 or 2 subscription without a persistent session**: offline periods lose messages despite the QoS setting.
- **Clean session on reconnect by default** in some client libraries, which discards in-flight state without warning.
- **Ignoring duplicates at QoS 1**, which causes double counting or repeated actions.
- **Unbounded or overflowing offline queues**: messages are dropped silently once limits are hit.
- **Using QoS 2 for high-rate telemetry**, which reduces throughput and raises broker state with little benefit.
- **Using QoS 0 for alarms or commands**, which can lose critical messages during brief disconnects.
- **Unacknowledged publishes piling up** because the client never processes network events (for example a blocked event loop), leading to timeouts and disconnects.
- **Expecting ordering across topics or QoS levels**, which MQTT does not provide.
- **Assuming a `DUP` flag reliably identifies duplicates**: use payload-level identifiers.
- **Reusing a ClientId across devices**: the broker disconnects the older session, causing repeated takeover loops and lost session state.
- **Expecting QoS to guarantee freshness**: a delayed QoS 1 message may arrive long after it was generated; check timestamps or use v5 message expiry.
- **Ignoring broker limits** on in-flight messages, queue depth, and maximum QoS, and therefore assuming granted behavior without verification.

### Comparison: MQTT QoS vs. Delivery Semantics in Other Protocols

| Aspect | MQTT | AMQP 1.0 | Apache Kafka | OPC UA Subscriptions | CoAP |
| --- | --- | --- | --- | --- | --- |
| Delivery modes | QoS 0, 1, 2 | Settlement modes (at-most-once, at-least-once, exactly-once) | At-least-once by default; exactly-once with idempotent producers and transactions | Publish/acknowledge with retransmission via `Republish` and sequence numbers | Non-confirmable and confirmable messages |
| Scope of guarantee | Per hop | Per link | Producer to broker, broker to consumer offset | Per session and subscription | Per request/response pair |
| Replay | Not supported (retained last value only) | Limited | Yes (offset-based) | Limited (`Republish` of recent notifications) | No |
| Acknowledgement granularity | Per message | Per delivery | Per batch or offset commit | Per Publish response sequence | Per message |
| Typical role | Device telemetry and commands | Enterprise messaging | Stream processing | Machine-level data access | Constrained device REST |

### Conclusion

MQTT QoS provides three delivery-assurance tiers applied independently on each hop between client and broker. QoS 0 offers fire-and-forget delivery with minimal overhead, QoS 1 guarantees delivery at the cost of possible duplicates, and QoS 2 uses a four-packet handshake to suppress duplicates at the protocol level. The effective guarantee depends on the minimum of publish and subscription QoS, on persistent session configuration, on broker queue and in-flight limits, and on the idempotency of the application consuming the data. Practical designs use QoS 0 for tolerant high-rate telemetry, QoS 1 as the default for state, alarms, and idempotent commands, and QoS 2 or application-level idempotency keys where duplicate execution is unacceptable, and they verify these choices by testing disconnection, restart, and overflow scenarios.

**Related Topics**

- MQTT sessions, persistent sessions, and session expiry in v5
- MQTT v5 flow control: Receive Maximum, Maximum Packet Size, and reason codes
- MQTT Topics, Wildcards, and Retained Messages
- MQTT Last Will and Testament and presence design
- MQTT shared subscriptions and delivery semantics
- MQTT broker clustering, bridging, and message durability
- Idempotent consumer design and application-level deduplication
- MQTT Sparkplug B QoS and state management requirements
- MQTT performance tuning: in-flight windows, batching, and TLS overhead
- Comparing MQTT QoS with AMQP settlement and Kafka delivery semantics
## MQTT Sessions, Last Will, and Keep Alive


### Overview

MQTT is a publish/subscribe protocol in which clients exchange **control packets** (CONNECT, PUBLISH, SUBSCRIBE, PINGREQ and so on) with a central **broker** over a long-lived, ordered, reliable transport, normally TCP, optionally wrapped in TLS or WebSocket. Delivery guarantees are expressed as three **QoS** levels: QoS 0 (at most once), QoS 1 (at least once, acknowledged by PUBACK) and QoS 2 (exactly once, a four-packet handshake using PUBREC, PUBREL and PUBCOMP).

Industrial and IIoT deployments often run MQTT over unreliable links such as cellular, satellite and congested plant Wi-Fi, so three mechanisms decide whether the system behaves predictably:

| Mechanism | Question it answers |
| --- | --- |
| **Session** | What state survives a network drop, and for how long? |
| **Last Will and Testament (LWT)** | What should the rest of the system be told if a client vanishes without saying goodbye? |
| **Keep Alive** | How quickly can the broker (and client) notice a silent, half-open connection? |

This document covers all three for MQTT 3.1.1 and MQTT 5.0 and shows how they interact.

---

### MQTT Sessions

#### What a Session Is

An MQTT **session** is the stateful relationship between a client identifier and a broker. A session can outlive a single network connection. The specification defines what state must be kept:

| Held by | Session state |
| --- | --- |
| **Client** | QoS 1 and QoS 2 messages sent to the broker that are not yet completely acknowledged; QoS 2 messages received from the broker that are not yet completely acknowledged |
| **Broker** | The existence of the session; all of the client's subscriptions; QoS 1 and QoS 2 messages sent to the client that are not yet completely acknowledged; QoS 1 and QoS 2 messages pending transmission to the client (QoS 0 queuing is optional); QoS 2 messages received from the client that are not yet completely acknowledged; in MQTT 5.0, the will message and Will Delay Interval |

**Retained messages are not session state.** A retained message is stored per topic by the broker and is independent of any client session. It is delivered to new subscribers at subscription time.

#### Client Identifier

The Client Identifier (ClientId) is the key that names a session on a broker.

- It must be unique per broker among concurrently connected clients.
- Brokers must accept ClientIds of 1 to 23 bytes using the characters `0-9a-zA-Z`. Many brokers accept longer and broader IDs.
- **MQTT 3.1.1:** a zero-length ClientId is permitted only with Clean Session = 1. The broker assigns an internal ID and the client cannot resume that session. With Clean Session = 0 the broker must reject the connection (CONNACK return code 0x02, identifier rejected).
- **MQTT 5.0:** a zero-length ClientId is allowed. The broker returns the **Assigned Client Identifier** property in CONNACK, and the client must use that value to resume the session later.

#### Session Control: 3.1.1 versus 5.0

MQTT 3.1.1 uses a single **Clean Session** flag in the CONNECT packet. MQTT 5.0 splits that into two independent controls, **Clean Start** and the **Session Expiry Interval** property (property ID `0x11`, a four-byte integer in seconds).

| Aspect | MQTT 3.1.1 | MQTT 5.0 |
| --- | --- | --- |
| Discard prior session on connect | Clean Session = 1 | Clean Start = 1 |
| Resume if it exists, else create | Clean Session = 0 | Clean Start = 0 |
| When the session ends | Clean Session = 1: at disconnect. Clean Session = 0: never, unless the broker decides to drop it (broker policy) | Session Expiry Interval = 0 or absent: at network close. Value N: N seconds after close. `0xFFFFFFFF`: never expires |
| Update lifetime mid-connection | Not possible | Client may send a new Session Expiry Interval in DISCONNECT (not non-zero if CONNECT set it to 0) |
| Broker override | Not applicable | Broker may return its own Session Expiry Interval in CONNACK; the client must honor it |
| Zero-length ClientId | Only with Clean Session = 1 | Allowed; Assigned Client Identifier returned |

In 3.1.1, Clean Session = 0 gives a session with no defined expiry, so stale sessions accumulate unless the broker enforces its own cleanup policy. The 5.0 Session Expiry Interval fixes that design gap.

#### The Session Present Flag

The CONNACK variable header contains a **Session Present** bit (bit 0 of the acknowledge flags byte):

- If the client connected with Clean Session / Clean Start = 1, Session Present is always 0.
- If it connected with 0 and the broker holds a session for that ClientId, Session Present = 1. Otherwise it is 0.

A well-written client **must check this flag**. If the client expected a resumed session but receives 0, the broker has lost its state, for example after a broker restart without persistence, an expired session or a cluster failover. The client then has to re-subscribe and treat any in-flight QoS 1/2 messages as undeliverable.



```
CONNACK, MQTT 3.1.1, session resumed:     20 02 01 00
CONNACK, MQTT 3.1.1, no session present:  20 02 00 00
|  |  |  +-- return code 0x00 (accepted)
|  |  +----- Session Present flag
|  +-------- remaining length
                                           +----------- packet type 2 (CONNACK)
```

#### Redelivery and Queuing Behavior

1. **Queuing while offline.** With a persistent session and a subscription at QoS 1 or 2, the broker queues matching messages while the client is offline. The delivered QoS is the minimum of the publish QoS and the subscription QoS. A QoS 0 subscription gets no queue by default (broker-dependent).
2. **Retransmission on reconnect.** When a client reconnects and a session is present, both sides must resend unacknowledged PUBLISH packets (QoS > 0, with DUP = 1) and PUBREL packets using their original Packet Identifiers. In MQTT 5.0 this is the only time retransmission occurs. A broker or client must not resend on a live connection, because TCP already guarantees ordered delivery on it.
3. **Ordering.** The broker must preserve message order per topic for a client at a given QoS, including across resumption.
4. **Limits.** Queue depth, in-flight window and session lifetime are broker-specific. Examples in Mosquitto 2.x are `max_queued_messages`, `max_inflight_messages` and `persistent_client_expiration`. MQTT 5.0 adds Receive Maximum for protocol-level flow control. Verify exact names and defaults against your broker version.
5. **Message Expiry Interval (5.0).** A publisher can set a per-message lifetime. The broker discards queued messages that expire before delivery and decrements the remaining interval on forwarding. This is essential for time-sensitive commands such as "start pump", which are dangerous if delivered hours late.

#### Session Takeover

If a client connects with a ClientId that already has an active connection, the broker disconnects the existing connection and accepts the new one. In MQTT 5.0 the old connection receives a DISCONNECT with reason code `0x8E` (Session taken over). Two physical devices that share a ClientId, often from a cloned firmware image, will evict each other in a tight reconnect loop.

#### Choosing Session Settings by Role

| Client role | Suggested session config | Rationale |
| --- | --- | --- |
| Historian / ingest consumer that must not lose data | Persistent session (Clean Start 0, long Session Expiry), subscription QoS 1 | The broker buffers while the consumer restarts |
| Operator HMI or ad hoc dashboard | Clean session (Clean Start 1, Expiry 0) | Stale queued data is useless, and a fresh subscription plus retained messages gives current state |
| Edge gateway publishing telemetry over cellular | Persistent or short-expiry session if QoS 1 publishes must survive reconnects; otherwise clean | In-flight QoS 1 state is preserved across short drops |
| Command-receiving actuator controller | Persistent session with Message Expiry on commands | Commands are queued during brief outages but not executed when stale |
| Sparkplug edge node | Clean session (Sparkplug specifies its own session and will rules) | State is rebuilt through birth certificates |

These roles are design guidance rather than protocol requirements.

---

### Last Will and Testament

#### Purpose

The **Last Will and Testament (LWT)** is a message that a client registers with the broker inside its CONNECT packet. If the client later disappears ungracefully, the **broker** publishes that message on the client's behalf. Subscribers get an in-band signal that the device is gone, which they would otherwise learn only by noticing missing data.

#### Will Fields in CONNECT

The CONNECT packet carries the following, all optional and controlled by the Will Flag:

| Field | Location | Meaning |
| --- | --- | --- |
| Will Flag | Connect flags, bit 2 | 1 means a will is present. If 0, Will QoS and Will Retain must be 0 and the will fields are absent |
| Will QoS | Connect flags, bits 4-3 | QoS used when the broker publishes the will (0, 1 or 2) |
| Will Retain | Connect flags, bit 5 | If 1, the will is published as a retained message |
| Will Topic | Payload | UTF-8 topic name, which must not contain wildcards |
| Will Message | Payload | Binary payload |
| Will Properties (5.0 only) | Payload, before Will Topic | Will Delay Interval (`0x18`), Payload Format Indicator, Message Expiry Interval, Content Type, Response Topic, Correlation Data, User Properties |

#### When the Will Is Published

| Event | 3.1.1 | 5.0 |
| --- | --- | --- |
| Network I/O error detected by the broker (for example TCP reset) | Published | Published |
| Client fails to communicate within the Keep Alive period | Published | Published |
| Client closes the network connection without sending DISCONNECT | Published | Published |
| Broker closes the connection because of a protocol error | Published | Published |
| Client sends DISCONNECT | **Will discarded**, not published | Reason code `0x00` (Normal disconnection): **discarded**. Reason code `0x04` (Disconnect with Will Message): **published** |
| Another client takes over the session | Old connection closed. Will behavior follows the implementation | Follows the Will Delay and session rules below |

The will is cleared once it has been published or once the client has disconnected gracefully. A new CONNECT registers a new will if desired.

#### Will Delay Interval (MQTT 5.0)

A short network glitch should not trigger an "offline" alarm if the device reconnects a few seconds later. The **Will Delay Interval** (seconds) makes the broker wait:

- The will is published when the delay elapses **or** when the session ends, whichever comes first.
- If the client reconnects to the same session before the delay expires, the will is **not** sent.
- Setting the delay larger than the Session Expiry Interval has no extra effect, because the session end triggers publication.

```mermaid
flowchart TD
    A["Connection ends"] --> B{"DISCONNECT received?"}
    B -- "Yes, normal (0x00) or any DISCONNECT in 3.1.1" --> C["Discard Will"]
    B -- "Yes, reason 0x04 in 5.0" --> D["Will pending"]
    B -- "No, ungraceful loss" --> D
    D --> E{"Will Delay Interval greater than 0?"}
    E -- "No" --> F["Publish Will now"]
    E -- "Yes" --> G{"Client reconnects to session before delay or session end?"}
    G -- "Yes" --> C
    G -- "No" --> F
```

#### Birth and Death Pattern with Retained Status

A widely used pattern pairs a retained "online" message on connect with a retained will of "offline". Because both are retained on the same topic, any subscriber that connects later immediately sees the **current** status.



```
Topic:  plant/line2/plc01/status
Connect time:  Will = "offline" (QoS 1, retained)
After CONNACK: client publishes "online" (QoS 1, retained)
Graceful exit: client publishes "offline" (retained), then sends DISCONNECT
Ungraceful:    broker publishes the will "offline" (retained)
```

Because a normal DISCONNECT discards the will, the client must publish its own "offline" message before disconnecting gracefully. Forgetting this leaves a stale retained "online" on the topic.

#### Sparkplug Example

The Sparkplug specification, an MQTT-based IIoT payload and state-management standard, uses the MQTT will as its **NDEATH** (node death) certificate. The edge node registers NDEATH as its will (Will QoS 1, not retained, carrying a birth/death sequence number) and publishes NBIRTH after connecting. Host applications use the death message to mark all of the node's metrics stale. Verify the exact requirements against the Sparkplug version you implement.

#### Will Design Notes

- **Authorization:** the broker typically applies publish ACLs to the will topic. A will to a forbidden topic can be rejected at connect time (in 5.0, with reason code `0x87`, Not authorized) or silently dropped, depending on the broker.
- **Payload size:** keep wills small, because they are stored by the broker for the life of the connection.
- **Ownership:** will topics should be namespaced per device (for example `.../<deviceId>/status`) so one device cannot spoof another's death.
- **Will Message Expiry (5.0):** use it when an "offline" message should not linger for late subscribers.

---

### Keep Alive

#### Mechanism

Keep Alive is a two-byte value in the CONNECT variable header, in seconds, from 0 to 65535. It is the **maximum time interval allowed between the end of transmission of one control packet and the start of the next** from the client.

- If the client has no data to send, it sends **PINGREQ** (`C0 00`). The broker answers with **PINGRESP** (`D0 00`).
- Any control packet counts as activity, including PUBLISH, ACKs and SUBSCRIBE, so busy clients never need pings.
- If the broker receives nothing from the client for **1.5 times the Keep Alive period**, it must treat the connection as dead, close it and publish the will. In 5.0 the DISCONNECT reason code for this case is `0x8D` (Keep Alive timeout), though a broker may simply close the socket.
- If the client does not receive PINGRESP (or any other packet) within a reasonable time after PINGREQ, it should close the connection and reconnect. The spec leaves "reasonable" to the implementation.
- **Keep Alive = 0** disables the mechanism entirely. The broker never times the client out, so half-open connections persist until TCP keepalive or an application-level signal intervenes.

#### Timing Math

The broker's disconnect threshold is:

$$T_{timeout} = 1.5 \times K$$

Assuming the client sends something at least every $K$ seconds while idle, the delay between an actual silent failure and broker detection is bounded by:

$$0.5K \le T_{detect} \le 1.5K$$

The lower bound occurs when the client dies just before its next scheduled ping, and the upper bound when it dies right after sending a packet. A clean TCP close (FIN or RST) is noticed immediately and does not wait for this timer.

Application-layer ping overhead per day is:

$$N_{ping/day} = \frac{86400}{K}$$

For $K = 30$ this is 2880 ping exchanges per day. With 2 bytes each way that is about 11.5 KB per day at the MQTT layer. TCP, IP and TLS overhead is typically a larger share of the cost [Inference], which matters on metered cellular links.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 210" width="640" height="210" font-family="sans-serif" font-size="12">
<title>Keep Alive Timeline (svg_diagram)</title>
<rect x="0" y="0" width="640" height="210" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="14" font-weight="bold">Keep Alive Timeline, K = 30 s (svg_diagram)</text>
<rect x="40" y="60" width="270" height="36" fill="#c8e6c9" stroke="#2e7d32" />
<rect x="310" y="60" width="135" height="36" fill="#ffe0b2" stroke="#ef6c00" />
<text x="175" y="83" text-anchor="middle">Client must send a packet</text>
<text x="377" y="83" text-anchor="middle">Broker grace</text>
<line x1="40" y1="110" x2="580" y2="110" stroke="#333333" stroke-width="2" />
<line x1="40" y1="52" x2="40" y2="120" stroke="#333333" stroke-width="2" />
<line x1="310" y1="52" x2="310" y2="120" stroke="#333333" stroke-width="2" />
<line x1="445" y1="52" x2="445" y2="120" stroke="#c62828" stroke-width="2" />
<text x="40" y="142" text-anchor="start">t = 0 s</text>
<text x="40" y="160" text-anchor="start">last packet sent</text>
<text x="310" y="142" text-anchor="middle">t = K = 30 s</text>
<text x="310" y="160" text-anchor="middle">PINGREQ due</text>
<text x="445" y="142" text-anchor="middle">t = 1.5K = 45 s</text>
<text x="445" y="160" text-anchor="middle">Broker closes, Will published</text>
<text x="590" y="114" text-anchor="start">time</text>
</svg>

#### Choosing a Keep Alive Value

| Factor | Effect |
| --- | --- |
| NAT and firewall idle timeouts (often tens of seconds to several minutes on cellular and carrier-grade NAT; values vary by operator) | Keep Alive must be shorter than the shortest idle timeout on the path, or the mapping is dropped and both ends believe the connection is alive |
| Desired failure-detection speed | Smaller $K$ gives faster will publication and failover |
| Bandwidth and battery cost | Smaller $K$ means more pings, more radio wake-ups and more data |
| Broker resource usage | Very large values or 0 leave dead connections occupying resources |

Practical starting points (guidance, not protocol requirements) [Inference]: 10 to 30 s for plant-floor Ethernet with fast-failover needs, 30 to 60 s for typical cellular gateways, and longer only for battery-constrained devices where late detection is acceptable.

#### Server Keep Alive (MQTT 5.0)

The broker can return the **Server Keep Alive** property (`0x13`, two bytes) in CONNACK. The client must then use that value instead of the one it requested. This lets an operator enforce a policy such as "no more than 120 s" without rejecting clients. In MQTT 3.1.1, brokers can only reject or accept the client's value. Mosquitto 2.x exposes this through `max_keepalive`, and its 3.1.1 clients that exceed it are rejected (verify for your version).

#### Client Implementation Requirements

- The client's network loop must run on a thread that cannot be starved. A blocked loop, for example one waiting on a slow database write inside a message callback, stops PINGREQ transmission and gets the client disconnected by the broker.
- On slow links, a large PUBLISH can occupy the connection for longer than $K$. The interval is measured from the end of one packet to the start of the next, but implementations vary in how they schedule pings during large transfers, so test this.
- Keep Alive detects failures only at the MQTT layer. It does not replace TCP keepalive or TLS session management, but it is usually sufficient and more portable.

---

### How the Three Mechanisms Interact

```mermaid
sequenceDiagram
    participant C as Client plc01
    participant B as Broker
    participant S as Subscriber
    C->>B: CONNECT (Clean Start 0, Keep Alive 30, Will offline retained QoS 1)
    B-->>C: CONNACK (Session Present 0)
    C->>B: SUBSCRIBE plant/line2/plc01/cmd/+ (QoS 1)
    B-->>C: SUBACK
    C->>B: PUBLISH plant/line2/plc01/status online (retained)
    B->>S: PUBLISH online
    C->>B: PINGREQ (after 30 s idle)
    B-->>C: PINGRESP
    Note over C: Power lost, no DISCONNECT sent
    Note over B: No packet for 45 s (1.5 x 30)
    B->>B: Close connection
    B->>S: PUBLISH plant/line2/plc01/status offline (Will)
    Note over B: Session kept, commands queue (QoS 1)
    C->>B: CONNECT (Clean Start 0, same ClientId)
    B-->>C: CONNACK (Session Present 1)
    B->>C: PUBLISH queued commands
    C-->>B: PUBACK
```

Reading the sequence:

1. **Keep Alive** detects the silent failure after between 0.5K and 1.5K seconds.
2. The broker then fires the **will**, so subscribers see "offline" immediately.
3. The **session** persists (if configured), so subscriptions and queued QoS 1 messages survive until the device returns.
4. On reconnect, **Session Present = 1** tells the client it need not re-subscribe, and unacknowledged messages are retransmitted.

In MQTT 5.0 a Will Delay Interval inserts a grace window between steps 1 and 2, so a device that returns within the window never produces an "offline" event.

---

### Packet-Level Example

A MQTT 3.1.1 CONNECT with ClientId `plc1`, Keep Alive 30 s, Clean Session 0, and a retained QoS 1 will of `offline` on topic `p/l1/status`:

**Example**



```
10 26                          Fixed header: CONNECT, remaining length 38
00 04 4D 51 54 54              Protocol name "MQTT"
04                             Protocol level 4 (3.1.1)
2C                             Connect flags: 0010 1100
                                 bit 5 Will Retain = 1
                                 bits 4-3 Will QoS = 01
                                 bit 2 Will Flag = 1
                                 bit 1 Clean Session = 0
00 1E                          Keep Alive = 30 s
00 04 70 6C 63 31              ClientId "plc1"
00 0B 70 2F 6C 31 2F 73 74 61 74 75 73    Will Topic "p/l1/status"
00 07 6F 66 66 6C 69 6E 65     Will Message "offline"
```

Total length is 40 bytes (2-byte fixed header plus 38 bytes remaining). The keep-alive cycle uses:



```
Client -> Broker:  C0 00    PINGREQ
Broker -> Client:  D0 00    PINGRESP
Client -> Broker:  E0 00    DISCONNECT (3.1.1, discards the will)
```

In MQTT 5.0, bit 1 of the flags is **Clean Start**, and a **properties** section follows the Keep Alive field. A Session Expiry Interval of 3600 s is encoded as `05 11 00 00 0E 10` (property length 5, ID `0x11`, four-byte value). Will Properties, including Will Delay Interval (`0x18`), precede the Will Topic in the payload.

---

### Implementation Examples

#### Python with paho-mqtt 2.x (MQTT 5.0)

API names below follow paho-mqtt 2.x. Verify them against your installed version.

```python
import paho.mqtt.client as mqtt
from paho.mqtt.packettypes import PacketTypes
from paho.mqtt.properties import Properties

BROKER = "broker.plant.local"
CLIENT_ID = "plc-line2-01"
STATUS_TOPIC = "plant/line2/plc01/status"
CMD_TOPIC = "plant/line2/plc01/cmd/+"


def on_connect(client, userdata, connect_flags, reason_code, properties):
    if reason_code.is_failure:
        print(f"Connect refused: {reason_code}")
        return
    print(f"Connected. session_present={connect_flags.session_present}")
    # Re-subscribe only if the broker lost (or never had) our session
    if not connect_flags.session_present:
        client.subscribe(CMD_TOPIC, qos=1)
    client.publish(STATUS_TOPIC, "online", qos=1, retain=True)


def on_disconnect(client, userdata, disconnect_flags, reason_code, properties):
    print(f"Disconnected: {reason_code}")


def on_message(client, userdata, msg):
    print(f"{msg.topic}: {msg.payload!r}")


client = mqtt.Client(
    mqtt.CallbackAPIVersion.VERSION2,
    client_id=CLIENT_ID,
    protocol=mqtt.MQTTv5,
)
client.on_connect = on_connect
client.on_disconnect = on_disconnect
client.on_message = on_message

# Last Will: retained "offline", published 10 s after the session drops
will_props = Properties(PacketTypes.WILLMESSAGE)
will_props.WillDelayInterval = 10
client.will_set(STATUS_TOPIC, payload="offline", qos=1, retain=True,
                properties=will_props)

# Session lives 1 hour after the connection closes
connect_props = Properties(PacketTypes.CONNECT)
connect_props.SessionExpiryInterval = 3600

client.connect(
    BROKER, 1883,
    keepalive=30,
    clean_start=mqtt.MQTT_CLEAN_START_FIRST_ONLY,
    properties=connect_props,
)

try:
    client.loop_forever()
except KeyboardInterrupt:
    # Graceful exit: the will is discarded, so publish "offline" ourselves
    info = client.publish(STATUS_TOPIC, "offline", qos=1, retain=True)
    info.wait_for_publish()
    client.disconnect()
```

`MQTT_CLEAN_START_FIRST_ONLY` sends Clean Start = 1 on the first connection only, so later automatic reconnects resume the session.

#### Python with paho-mqtt 2.x (MQTT 3.1.1)

```python
client = mqtt.Client(
    mqtt.CallbackAPIVersion.VERSION2,
    client_id="hist-ingest-01",
    protocol=mqtt.MQTTv311,
    clean_session=False,      # persistent session, no expiry control in 3.1.1
)
client.will_set("plant/ingest/hist01/status", "offline", qos=1, retain=True)
client.connect("broker.plant.local", 1883, keepalive=30)
```

#### Mosquitto Command-Line Clients

```bash
# Persistent subscriber, MQTT 5.0, session expiry 1 hour, keep alive 30 s
mosquitto_sub -h broker.plant.local -p 1883 -V mqttv5 \
  -i hmi-01 -c -x 3600 -k 30 -q 1 -t 'plant/line2/+/status' -v

# Client that registers a retained will, for failure testing
mosquitto_pub -h broker.plant.local -V mqttv5 -i plc01 -k 10 \
  --will-topic plant/line2/plc01/status --will-payload offline \
  --will-qos 1 --will-retain \
  -t plant/line2/plc01/status -m online -r -q 1 -l
```

Flag spellings can differ between Mosquitto releases, so confirm them with `--help`.

#### Mosquitto Broker Settings Relevant to These Features

```conf
listener 1883

# Persist sessions and queued messages across broker restarts
persistence true
persistence_location /var/lib/mosquitto/

# Drop persistent sessions not seen for 7 days
persistent_client_expiration 7d

# Per-client in-flight window and offline queue depth
max_inflight_messages 20
max_queued_messages 1000
queue_qos0_messages false

# Bound client-requested keep alive (MQTT 5.0 gets a Server Keep Alive override)
max_keepalive 120

allow_zero_length_clientid false
```

Option names and defaults follow Mosquitto 2.x documentation. Other brokers (EMQX, HiveMQ, VerneMQ, NanoMQ) expose equivalent settings under different names.

---

### Testing and Observing Behavior

**Output**

A status-topic subscriber watching a device that loses power:



```
$ mosquitto_sub -h broker.plant.local -t 'plant/line2/+/status' -v
plant/line2/plc01/status online        <- retained birth at connect
plant/line2/plc01/status offline       <- will, about 0.5K to 1.5K after power loss
                                          (plus any Will Delay Interval)
```

| Test | Procedure | Expected result |
| --- | --- | --- |
| Ungraceful will | Kill the client process with `kill -9`, or cut the link | Will published after the Keep Alive timeout |
| Graceful will suppression | Send DISCONNECT (reason 0x00) | No will published |
| Will Delay | Set Will Delay 30 s, drop and restore the link within 10 s | No will published |
| Session resume | Connect with Clean Start 0, subscribe, disconnect, publish QoS 1 from another client, reconnect | CONNACK Session Present = 1 and the queued message is delivered |
| Session expiry | Set Session Expiry 30 s, disconnect, wait 60 s, reconnect | Session Present = 0 and the queued messages are gone |
| Takeover | Start two clients with the same ClientId | First receives DISCONNECT 0x8E (5.0) or loses its socket (3.1.1) |
| Keep Alive | Use a packet capture (Wireshark `mqtt` filter) and observe idle traffic | PINGREQ and PINGRESP at intervals close to $K$ |

---

### Security Considerations

- **ClientId spoofing and takeover:** any authenticated client that knows another device's ClientId can evict it and inherit its persistent session. Bind ClientId to credentials (for example require ClientId to equal the TLS certificate CN or username) using broker plugins or ACLs.
- **Will abuse:** restrict which topics a client may publish to, including through its will, so a compromised device cannot forge another device's death or birth message.
- **Resource exhaustion:** unbounded persistent sessions and very large Keep Alive values let clients consume memory and sockets. Cap session expiry, queue depth, in-flight messages and Keep Alive.
- **Transport security:** use TLS so that session identifiers, will payloads and credentials are not exposed on the wire.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Duplicate ClientIds (cloned images, hard-coded IDs) | Clients evict each other in a reconnect loop | Derive ClientId from a unique hardware ID |
| Keep Alive longer than the NAT or firewall idle timeout | Silent drops and half-open connections | Use a Keep Alive below the shortest path timeout |
| Keep Alive = 0 | Dead connections are never detected by the broker | Set a finite value |
| Blocking the client network loop | PINGREQ is not sent and the broker disconnects the client | Do heavy work in a separate thread or queue |
| Assuming a graceful DISCONNECT triggers the will | Retained "online" remains stale | Publish an explicit retained "offline" before disconnecting |
| Will Delay of 0 on flaky links | Status flapping and false alarms | Use a Will Delay of several seconds (5.0) |
| Persistent session with no expiry (3.1.1) or unlimited queue | Broker memory or disk growth | Apply broker-side expiry and queue limits, or use 5.0 Session Expiry |
| QoS 0 subscription with a persistent session | Nothing is queued offline | Subscribe at QoS 1 or 2 when offline buffering is required |
| Ignoring Session Present = 0 | Client believes it is subscribed when it is not | Re-subscribe when the flag is 0 |
| Queued commands delivered very late | Stale actuator commands executed | Use Message Expiry Interval (5.0) |
| Zero-length ClientId with persistent session in 3.1.1 | Connection rejected | Use a fixed ClientId, or MQTT 5.0 Assigned Client Identifier |

---

**Key Points**

- A session binds subscriptions and in-flight QoS 1/2 state to a ClientId. 3.1.1 controls it with Clean Session. 5.0 uses Clean Start plus a Session Expiry Interval.
- Always check the CONNACK Session Present flag and re-subscribe when it is 0.
- Retransmission of unacknowledged messages happens on session resumption only.
- The will is published on ungraceful loss (network error, Keep Alive timeout, protocol error), and is discarded after a normal DISCONNECT. In 5.0, reason code 0x04 forces the will to be published.
- Will Delay Interval (5.0) suppresses false offline events caused by brief disconnections.
- The broker drops a silent client after 1.5 × Keep Alive, so detection latency lies between 0.5K and 1.5K for silent failures.
- Choose Keep Alive below the shortest NAT or firewall idle timeout on the path, and avoid 0.
- The retained birth/death pattern (retained "online" at connect, retained "offline" as the will) gives late subscribers accurate device status.
- Bind ClientIds to credentials, restrict will topics with ACLs and cap session and queue resources.

**Conclusion**

Sessions, the will and Keep Alive form the reliability layer of MQTT in unreliable industrial networks. Keep Alive detects the failure, the will announces it, and the session preserves state so the device can resume cleanly. Choosing these parameters per client role, and testing them by deliberately severing links, is what turns an MQTT deployment from "works in the lab" into "behaves predictably on the plant floor".

**Related Topics**

- MQTT QoS 0/1/2 handshakes and in-flight window management
- MQTT 5.0 flow control (Receive Maximum, Topic Alias, Maximum Packet Size)
- Retained messages and birth/death status design
- Sparkplug B topic namespace, NBIRTH/NDEATH/DBIRTH/DDEATH and host application state
- Shared subscriptions for load-balanced consumers
- MQTT broker clustering, session migration and persistence
- TLS, client certificates and ACL design for MQTT
- MQTT over WebSocket, NAT traversal and TCP keepalive tuning
- MQTT-SN for constrained devices and sleeping clients
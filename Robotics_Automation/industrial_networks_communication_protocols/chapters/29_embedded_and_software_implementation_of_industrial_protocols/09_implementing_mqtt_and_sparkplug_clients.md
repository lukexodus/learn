## Implementing MQTT and Sparkplug Clients


### Scope and Context

This reference covers building production-grade MQTT clients and Sparkplug B (Eclipse Sparkplug 3.0) Edge Node, Device, and Host Application clients for industrial systems. It covers the wire protocol, client architecture, embedded constraints, Sparkplug state management, working code in C, Python, and TypeScript, security, conformance testing, and troubleshooting.

**Key Points**

- MQTT is a broker-mediated publish/subscribe transport. Sparkplug is a specification layered on MQTT that standardizes the topic namespace, payload encoding (Protobuf), and session state management for industrial data.
- A correct client is mostly a state machine: connection, session, QoS in-flight tracking, reconnect, and (for Sparkplug) birth/death lifecycle.
- Sparkplug 3.0 is defined against MQTT 3.1.1 semantics. Use of MQTT 5.0 features with Sparkplug is not normatively defined by that version [Unverified for later spec revisions].
- Embedded implementations are dominated by memory budget, TLS cost, and network instability, not by protocol complexity.

---

### MQTT Protocol Refresher for Client Authors

MQTT (OASIS MQTT 3.1.1, ISO/IEC 20922:2016, and MQTT 5.0) is a binary, session-oriented protocol that runs over a reliable ordered transport: TCP (port 1883), TLS over TCP (port 8883), or WebSocket.

#### Control Packets

| Packet | Direction | Purpose |
| --- | --- | --- |
| CONNECT / CONNACK | C→S / S→C | Open session, negotiate keep alive, Will, credentials |
| PUBLISH | both | Application message |
| PUBACK | both | QoS 1 acknowledgment |
| PUBREC / PUBREL / PUBCOMP | both | QoS 2 four-step handshake |
| SUBSCRIBE / SUBACK | C→S / S→C | Register topic filters |
| UNSUBSCRIBE / UNSUBACK | C→S / S→C | Remove topic filters |
| PINGREQ / PINGRESP | C→S / S→C | Keep-alive probe |
| DISCONNECT | C→S (v5: both) | Graceful close |
| AUTH | both (v5 only) | Enhanced authentication exchange |

#### Fixed Header and Remaining Length

Every packet begins with one byte holding the packet type in the upper nibble and flags in the lower nibble. A variable-length integer, the **Remaining Length**, follows. Each byte carries 7 data bits plus a continuation bit, for a maximum of 4 bytes (268,435,455 bytes).

$$RL = \sum_{i=0}^{n-1} (b_i \,\&\, 0x7F) \cdot 128^{i}$$

| Value | Encoded bytes |
| --- | --- |
| 127 | `7F` |
| 128 | `80 01` |
| 16,383 | `FF 7F` |
| 16,384 | `80 80 01` |

#### Quality of Service

| QoS | Guarantee | Packets | Client state required |
| --- | --- | --- | --- |
| 0 | At most once | PUBLISH | None |
| 1 | At least once (duplicates possible, DUP flag) | PUBLISH, PUBACK | Packet ID plus payload until PUBACK |
| 2 | Exactly once | PUBLISH, PUBREC, PUBREL, PUBCOMP | Packet ID plus handshake state until PUBCOMP |

The effective delivery QoS to a subscriber is the minimum of the publish QoS and the subscription QoS. Packet identifiers are 16-bit, non-zero, and must be unique among in-flight packets for a given direction.

#### Session, Will, Retain, Keep Alive

- **Session**: In 3.1.1 the `CleanSession` flag decides whether the broker discards or preserves subscriptions and queued QoS 1/2 messages across connections. A zero-length client ID requires `CleanSession=1`. MQTT 5 splits this into `Clean Start` plus `Session Expiry Interval`.
- **Will message**: A message registered at CONNECT that the broker publishes if the connection ends without a DISCONNECT (network failure, keep-alive timeout, protocol error). In 3.1.1, a clean DISCONNECT discards the Will, so a client that wants a death message on an intentional disconnect must publish it explicitly.
- **Retained message**: The broker stores the last retained message per topic and delivers it to new subscribers immediately. Publishing a zero-length retained payload clears it.
- **Keep alive**: Interval $K$ in seconds (0–65535). If the broker receives no packet for $1.5 \times K$, it closes the connection:

$$t_{timeout} = 1.5 \cdot K$$

The client must send PINGREQ if it has been idle for $K$. Choose $K$ shorter than the smallest idle timeout of any NAT, firewall, or cellular middlebox on the path.

- **Duplicate client ID**: The broker disconnects the existing session (session takeover). Two devices sharing one client ID will fight each other in a reconnect loop.
- **Reserved topics**: Topics beginning with `$` (for example `$SYS`) are reserved for broker use and are not matched by a leading wildcard.

#### MQTT 5.0 Additions Relevant to Clients

| Feature | Client-side effect |
| --- | --- |
| Reason codes on all ACKs and DISCONNECT | Precise failure handling (`0x87` Not authorized, `0x8E` Session taken over) |
| Session Expiry Interval | Bounded persistent session lifetime |
| Receive Maximum | Server-advertised flow control; client must not exceed in-flight limit |
| Topic Aliases | Reduces bytes on repeated topics |
| User Properties | Key/value metadata on most packets |
| Message Expiry Interval | Broker drops stale queued messages |
| Request/Response (Response Topic, Correlation Data) | RPC pattern over pub/sub |
| Shared Subscriptions | Load-balanced consumers (broker-side feature, `$share/group/filter`) |
| Enhanced Authentication (AUTH) | SASL-style challenge/response |

---

### Client Architecture

#### Layered Model

Separate concerns so each layer can be tested and replaced independently.

| Layer | Responsibility |
| --- | --- |
| Transport | Socket or TLS read/write with timeouts; abstracted behind a send/recv interface |
| Packet codec | Serialize and parse control packets; bounds-checked, no heap use on the hot path |
| Session engine | Connection state machine, packet ID allocation, in-flight store, keep-alive timer |
| Dispatcher | Match incoming PUBLISH topics to handlers; enforce QoS acknowledgment |
| Protocol profile | Sparkplug state machine (births, deaths, sequence numbers, commands) |
| Application | Data acquisition, local protocol drivers (Modbus, OPC UA, GPIO), command execution |

#### Connection State Machine

```mermaid
stateDiagram-v2
    [*] --> Disconnected
    Disconnected --> Connecting : backoff timer expires
    Connecting --> TLSHandshake : TCP established
    Connecting --> Disconnected : connect timeout
    TLSHandshake --> MQTTConnect : certificate verified
    TLSHandshake --> Disconnected : handshake failure
    MQTTConnect --> Connected : CONNACK accepted
    MQTTConnect --> Disconnected : CONNACK refused or timeout
    Connected --> Disconnected : socket error or keepalive timeout
    Connected --> Closing : application requests shutdown
    Closing --> [*]
```

#### Reconnect with Exponential Backoff and Jitter

Reconnecting immediately and repeatedly after a broker restart causes a thundering herd across a fleet of devices. Use capped exponential backoff with random jitter:

$$t_n = \min\left(t_{max},\; t_0 \cdot 2^{n}\right) + U(0, j)$$

Here $t_0$ is the base delay (for example 1 s), $t_{max}$ the cap (for example 60 s), $n$ the consecutive-failure count, and $U(0,j)$ a uniform random jitter. Reset $n$ to 0 only after the connection has been stable for a minimum period, not merely after CONNACK.

#### In-Flight Tracking and Memory

For QoS 1/2 the client must retain each outbound message until acknowledged, and retransmit with the DUP flag after reconnect when a persistent session applies. Memory for the in-flight window of size $W$ is:

$$M_{inflight} = W \cdot \left(S_{pkt} + S_{ctx}\right)$$

Here $S_{pkt}$ is the maximum encoded packet size and $S_{ctx}$ the per-entry bookkeeping (packet ID, state, timestamp, retry count). Bound $W$ explicitly. On MQTT 5, never exceed the broker's advertised Receive Maximum.

#### Concurrency Rules

1. **Never block inside a message callback.** The network loop cannot service keep-alive or ACKs while a callback blocks, which leads to broker-initiated disconnects. Push work onto a queue.
2. **Serialize writes to the socket.** Either use a single I/O thread or guard sends with a mutex.
3. **Treat publish as asynchronous.** A successful `publish()` call usually means "queued", not "delivered". Delivery for QoS 1/2 is confirmed only by the ACK callback.
4. **Bound the outbound queue.** When disconnected, decide per message class whether to drop, overwrite (latest value wins), or persist (store-and-forward).

---

### Embedded Implementation Considerations

#### Library Selection

| Library | Language | Notes |
| --- | --- | --- |
| Eclipse Paho Embedded C (MQTTPacket / MQTTClient-C) | C | Very small; packet codec separable from the client |
| coreMQTT (AWS) | C | Transport-interface agnostic, no dynamic allocation requirement, MQTT 3.1.1 |
| MQTT-C | C | Single-header-style, portable, MQTT 3.1.1 |
| wolfMQTT | C | Pairs with wolfSSL, supports MQTT 5 |
| Zephyr MQTT client | C | Integrated with Zephyr networking and TLS sockets |
| ESP-IDF `esp-mqtt` | C | Event-driven, MQTT 3.1.1 and 5 |
| Eclipse Paho C / C++ | C/C++ | Full-featured async clients for gateways |
| libmosquitto | C | Mature, used for gateways and Linux-class devices |
| Eclipse Paho Python (`paho-mqtt`) | Python | Convenient for gateways and tooling |
| MQTT.js | TypeScript/JS | Node.js and browser |
| Eclipse Tahu | Java, C, Python, JS | Reference Sparkplug implementations |
| nanopb | C | Protobuf encoder/decoder for microcontrollers; used for Sparkplug payloads |

#### Resource Budgeting

| Concern | Guidance |
| --- | --- |
| Buffers | Size the TX/RX buffer to the largest expected packet (a Sparkplug BIRTH is the largest message, since it lists all metrics). Reject oversized inbound packets rather than truncating |
| Allocation | Prefer static allocation. Fragmentation on long-lived devices is a common field failure |
| TLS | The handshake dominates RAM and CPU. mbedTLS and wolfSSL can be tuned (cipher subset, fragment length). Session resumption reduces reconnect cost |
| Certificates | Store the CA and client key in protected storage (secure element, TrustZone, or encrypted flash). Plan for rotation |
| Time | TLS certificate validation and Sparkplug timestamps both need a correct clock. Use SNTP or an RTC and handle the "clock not yet set" boot case |
| Watchdog | Feed the watchdog from the main loop, not from the network callback, so a hung stack triggers a reset |
| Flash wear | Persisting QoS state on every message wears flash. Persist only what must survive power loss |
| Power | For battery devices use QoS 0 or QoS 1 with long sleep, a short-lived connection, and Session Expiry (MQTT 5) or persistent sessions (3.1.1) to retrieve queued commands |

#### Wire-Level Example in C: MQTT 3.1.1 CONNECT and PUBLISH Encoder

This demonstrates the codec layer without any library. It is bounds-checked and uses no dynamic allocation.

```c
#include <stdint.h>
#include <stddef.h>
#include <string.h>

/* Encode MQTT Remaining Length (variable-length integer, max 4 bytes). */
static size_t mqtt_encode_rl(uint32_t len, uint8_t out[4])
{
    size_t n = 0;
    do {
        uint8_t b = (uint8_t)(len % 128u);
        len /= 128u;
        if (len > 0) b |= 0x80u;
        out[n++] = b;
    } while (len > 0 && n < 4);
    return n;
}

/* Write a 2-byte length-prefixed UTF-8 string. Returns bytes written. */
static size_t put_str(uint8_t *p, const char *s)
{
    uint16_t l = (uint16_t)strlen(s);
    p[0] = (uint8_t)(l >> 8);
    p[1] = (uint8_t)(l & 0xFF);
    memcpy(p + 2, s, l);
    return (size_t)2 + l;
}

/* Build CONNECT (clean session, optional Will). Returns total length or 0 on overflow. */
size_t mqtt311_build_connect(uint8_t *buf, size_t cap,
                             const char *client_id, uint16_t keepalive_s,
                             const char *will_topic,
                             const uint8_t *will_msg, uint16_t will_len,
                             uint8_t will_qos)
{
    size_t cid_len = strlen(client_id);
    size_t wt_len  = will_topic ? strlen(will_topic) : 0;

    /* variable header = 10 bytes; payload = client id [+ will topic + will msg] */
    uint32_t rl = 10u + 2u + (uint32_t)cid_len;
    if (will_topic) rl += 2u + (uint32_t)wt_len + 2u + will_len;

    uint8_t rl_buf[4];
    size_t rl_n = mqtt_encode_rl(rl, rl_buf);
    if (cap < 1 + rl_n + rl) return 0;

    uint8_t *p = buf;
    *p++ = 0x10;                                   /* CONNECT, flags = 0 */
    memcpy(p, rl_buf, rl_n); p += rl_n;

    static const uint8_t proto[] = {0x00, 0x04, 'M', 'Q', 'T', 'T', 0x04}; /* level 4 = 3.1.1 */
    memcpy(p, proto, sizeof proto); p += sizeof proto;

    uint8_t flags = 0x02;                          /* Clean Session */
    if (will_topic) flags |= (uint8_t)(0x04 | ((will_qos & 0x03) \<\< 3)); /* Will flag + Will QoS */
    *p++ = flags;
    *p++ = (uint8_t)(keepalive_s \>\> 8);
    *p++ = (uint8_t)(keepalive_s & 0xFF);

    p += put_str(p, client_id);
    if (will_topic) {
        p += put_str(p, will_topic);
        *p++ = (uint8_t)(will_len >> 8);
        *p++ = (uint8_t)(will_len & 0xFF);
        memcpy(p, will_msg, will_len); p += will_len;
    }
    return (size_t)(p - buf);
}

/* Build a QoS 0 PUBLISH. Returns total length or 0 on overflow. */
size_t mqtt311_build_publish_qos0(uint8_t *buf, size_t cap,
                                  const char *topic,
                                  const uint8_t *payload, size_t plen,
                                  int retain)
{
    size_t tl = strlen(topic);
    uint32_t rl = (uint32_t)(2 + tl + plen);
    uint8_t rl_buf[4];
    size_t rl_n = mqtt_encode_rl(rl, rl_buf);
    if (cap < 1 + rl_n + rl) return 0;

    uint8_t *p = buf;
    *p++ = (uint8_t)(0x30 | (retain ? 0x01 : 0x00));
    memcpy(p, rl_buf, rl_n); p += rl_n;
    p += put_str(p, topic);
    memcpy(p, payload, plen); p += plen;
    return (size_t)(p - buf);
}
```

**Output**

`mqtt311_build_connect(..., "edge1", 60, NULL, NULL, 0, 0)` yields 19 bytes:



```
10 11 00 04 4D 51 54 54 04 02 00 3C 00 05 65 64 67 65 31
```

`mqtt311_build_publish_qos0(..., "a/b", "hi", 2, 0)` yields 9 bytes:



```
30 07 00 03 61 2F 62 68 69
```

---

### MQTT 5 Client Example (Python)

```python
import paho.mqtt.client as mqtt
from paho.mqtt.enums import CallbackAPIVersion
from paho.mqtt.packettypes import PacketTypes
from paho.mqtt.properties import Properties

def on_connect(client, userdata, flags, reason_code, properties):
    if reason_code.is_failure:
        print("CONNECT refused:", reason_code)
        return
    client.subscribe("plant1/line3/cmd/#", qos=1)

def on_message(client, userdata, msg):
    print(msg.topic, msg.payload)

c = mqtt.Client(CallbackAPIVersion.VERSION2, client_id="sensor-17", protocol=mqtt.MQTTv5)
c.tls_set(ca_certs="ca.pem", certfile="client.pem", keyfile="client.key")
c.on_connect, c.on_message = on_connect, on_message

cp = Properties(PacketTypes.CONNECT)
cp.SessionExpiryInterval = 300          # keep session 5 min after disconnect
c.connect("broker.example.com", 8883, keepalive=30,
          clean_start=mqtt.MQTT_CLEAN_START_FIRST_ONLY, properties=cp)
c.loop_start()

pp = Properties(PacketTypes.PUBLISH)
pp.MessageExpiryInterval = 30           # broker drops if undelivered after 30 s
pp.UserProperty = [("unit", "degC")]
c.publish("plant1/line3/temp", b"21.5", qos=1, properties=pp)
```

**Key Points**

- `loop_start()` runs the network loop in a background thread, which also handles keep-alive and automatic reconnect.
- Callback signatures differ between callback API versions. The example uses `VERSION2`.

---

### Sparkplug Specification Essentials

Sparkplug (Eclipse Sparkplug 3.0, also published as ISO/IEC 20237:2023) defines three things on top of MQTT:

1. A **topic namespace** that encodes group, edge node, and device identity.
2. A **payload format** (Protobuf, "Sparkplug B") with typed, named, optionally aliased metrics.
3. **Session state management**: how producers announce (BIRTH) and retract (DEATH) data, and how consumers know whether the data is current.

#### Roles

| Role | Description |
| --- | --- |
| **Edge Node** | The MQTT client that owns a session with the broker (a gateway or PLC). It reports its own metrics and those of attached Devices |
| **Device** | A logical entity (sensor, drive, PLC) that appears only through its Edge Node. It has no MQTT session of its own |
| **Host Application** | A consumer (SCADA, historian, MES, IIoT platform). A **Primary Host** is one that edge nodes are configured to wait for |
| **Group** | A logical grouping of Edge Nodes (plant, line, site) |
| **MQTT Server** | The broker, which must support QoS 0/1, retained messages, and Will messages |

#### Topic Namespace



```
spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]
spBv1.0/STATE/<sparkplug_host_id>
```

Identifiers must not contain the MQTT special characters `+`, `#`, or `/`.

#### Message Types

| Type | Publisher | Scope | Typical QoS / Retain | Purpose |
| --- | --- | --- | --- | --- |
| NBIRTH | Edge Node | Node | 0 / false | Announce node, full metric list with names, aliases, types, current values |
| NDEATH | Broker (Will) or Edge Node | Node | Will: 1 / false | Mark node and all its devices stale |
| DBIRTH | Edge Node | Device | 0 / false | Announce device and its full metric list |
| DDEATH | Edge Node | Device | 0 / false | Mark device stale |
| NDATA | Edge Node | Node | 0 / false | Changed node metrics |
| DDATA | Edge Node | Device | 0 / false | Changed device metrics |
| NCMD | Host | Node | 0 / false | Command to node (for example rebirth) |
| DCMD | Host | Device | 0 / false | Command or write to device |
| STATE | Host | Host | 1 / **true** | Host online/offline status |

The QoS of an explicitly published NDEATH (as opposed to the Will) and the exact handling of a primary host going offline should be verified against the normative text and the TCK for the specification version in use [Unverified].

#### Payload Structure (Protobuf, proto2 excerpt)

```proto
package org.eclipse.tahu.protobuf;

message Payload {
  optional uint64 timestamp = 1;   // ms since Unix epoch, UTC
  repeated Metric metrics   = 2;
  optional uint64 seq       = 3;   // 0..255, wraps
  optional string uuid      = 4;
  optional bytes  body      = 5;

  message Metric {
    optional string name        = 1;
    optional uint64 alias       = 2;
    optional uint64 timestamp   = 3;
    optional uint32 datatype    = 4;
    optional bool   is_historical = 5;
    optional bool   is_transient  = 6;
    optional bool   is_null       = 7;
    optional MetaData metadata    = 8;
    optional PropertySet properties = 9;
    oneof value {
      uint32 int_value     = 10;
      uint64 long_value    = 11;
      float  float_value   = 12;
      double double_value  = 13;
      bool   boolean_value = 14;
      string string_value  = 15;
      bytes  bytes_value   = 16;
      DataSet  dataset_value  = 17;
      Template template_value = 18;
      MetricValueExtension extension_value = 19;
    }
  }
}
```

The complete `sparkplug_b.proto` (including `Template`, `DataSet`, `PropertySet`, `MetaData`) is distributed with Eclipse Tahu. Generate language bindings with `protoc`, or `nanopb` for microcontrollers.

#### Data Types

| ID | Type | Value field |  | ID | Type | Value field |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Int8 | int_value |  | 12 | String | string_value |
| 2 | Int16 | int_value |  | 13 | DateTime | long_value (ms epoch) |
| 3 | Int32 | int_value |  | 14 | Text | string_value |
| 4 | Int64 | long_value |  | 15 | UUID | string_value |
| 5 | UInt8 | int_value |  | 16 | DataSet | dataset_value |
| 6 | UInt16 | int_value |  | 17 | Bytes | bytes_value |
| 7 | UInt32 | int_value |  | 18 | File | bytes_value |
| 8 | UInt64 | long_value |  | 19 | Template | template_value |
| 9 | Float | float_value |  | 20 | PropertySet | in properties |
| 10 | Double | double_value |  | 22–34 | Int8Array … DateTimeArray | bytes_value (packed) |
| 11 | Boolean | boolean_value |  | 0 | Unknown | n/a |

**Signed integer encoding**: `int_value` is `uint32` and `long_value` is `uint64`. A signed value is transmitted as the two's-complement bit pattern at its declared width. For example, Int32 −1 is sent as `0xFFFFFFFF`, and Int8 −1 as `0xFF`. Mask before assigning and sign-extend when decoding.

#### Aliases

A BIRTH message carries both `name` and `alias` for every metric. Subsequent DATA messages may carry only the `alias`, which saves substantial bandwidth. Aliases are scoped to the publishing Edge Node or Device and must be unique within that scope. A consumer must therefore cache the name↔alias map from the BIRTH, and any lost BIRTH makes later DATA undecodable by name, which is why rebirth exists.

#### Metric Properties and Quality

Metrics may carry a `PropertySet`. A commonly used property is `Quality` (Int32), following OPC UA-style status semantics: 0 = Bad, 192 = Good, 500 = Stale.

#### Sequence Numbers

| Counter | Scope | Range | Rules |
| --- | --- | --- | --- |
| `seq` | Payload field | 0–255 wrapping | NBIRTH has `seq = 0`. Each following NDATA, DBIRTH, DDATA, DDEATH increments by 1. NDEATH carries no `seq` |
| `bdSeq` | Metric named `bdSeq` (Int64) | 0–255 wrapping | Increments once per MQTT connection attempt. The value in the Will NDEATH must equal the value in the matching NBIRTH |

`bdSeq` lets a host distinguish a genuine NDEATH for the current session from a stale Will delivered late from an earlier session.

#### Edge Node Session Rules (Summary)

Treat this as a summary. The normative requirements and the TCK assertions are authoritative.

1. Set the MQTT Will to an **NDEATH** carrying `bdSeq`, QoS 1, retain false, before connecting.
2. Use a clean session (`CleanSession=1`, or `Clean Start=1` with Session Expiry 0 for MQTT 5).
3. After CONNACK, subscribe to `NCMD`, `DCMD` (node-level wildcard), and, if a Primary Host is configured, the `STATE` topic for that host.
4. If a Primary Host is configured, wait for its retained `STATE` message with `online: true` before publishing the NBIRTH.
5. Publish **NBIRTH** (`seq = 0`, same `bdSeq` as the Will, including a `Node Control/Rebirth` boolean metric set to false), then one **DBIRTH** per device.
6. Publish only changes after birth (report by exception).
7. On receiving `Node Control/Rebirth = true` in an NCMD, republish NBIRTH and DBIRTHs with `seq` reset to 0 and the **same** `bdSeq`.
8. To disconnect intentionally, publish an NDEATH explicitly before the DISCONNECT, because MQTT 3.1.1 brokers discard the Will on a clean disconnect.
9. On any reconnect, increment `bdSeq` and set a new Will before the CONNECT.

#### Host Application Rules (Summary)

1. Connect with a Will on `spBv1.0/STATE/<host_id>` carrying `{"online": false, "timestamp": <ms>}`, QoS 1, retain true.
2. **Subscribe first** to the Sparkplug namespace (`spBv1.0/#`), then publish the retained `STATE` with `{"online": true, "timestamp": <ms>}`. The timestamp should equal the one in the Will.
3. For each node, track `seq` and `bdSeq`. If a message arrives with a gap in `seq`, or data arrives before a BIRTH, send an `NCMD` with `Node Control/Rebirth = true`.
4. Treat an NDEATH whose `bdSeq` does not match the last NBIRTH as stale and ignore it.
5. On NDEATH or DDEATH, mark every metric of the affected scope stale (quality bad or stale) rather than deleting it.

#### Topology (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="t">
<title id="t">Sparkplug Topology (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Sparkplug Topology (svg_diagram)</text>
<rect x="10" y="100" width="140" height="90" rx="8" fill="#e8f1ff" stroke="#336" />
<text x="80" y="130" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Device / PLC</text>
<text x="80" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">Modbus, OPC UA, I/O</text>
<rect x="210" y="100" width="150" height="90" rx="8" fill="#e9f8ec" stroke="#363" />
<text x="285" y="130" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Edge Node</text>
<text x="285" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">Sparkplug MQTT client</text>
<text x="285" y="166" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">Will = NDEATH(bdSeq)</text>
<rect x="420" y="100" width="130" height="90" rx="8" fill="#fff4e0" stroke="#963" />
<text x="485" y="130" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">MQTT Broker</text>
<text x="485" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">QoS, retain, Will</text>
<rect x="610" y="100" width="140" height="90" rx="8" fill="#f4e8ff" stroke="#636" />
<text x="680" y="130" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Host Application</text>
<text x="680" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">Primary Host, SCADA</text>
<line x1="150" y1="135" x2="208" y2="135" stroke="#444" stroke-width="1.5" marker-end="url(#a)" />
<line x1="208" y1="160" x2="150" y2="160" stroke="#444" stroke-width="1.5" marker-end="url(#a)" />
<line x1="360" y1="135" x2="418" y2="135" stroke="#444" stroke-width="1.5" marker-end="url(#a)" />
<line x1="418" y1="160" x2="360" y2="160" stroke="#444" stroke-width="1.5" marker-end="url(#a)" />
<line x1="550" y1="135" x2="608" y2="135" stroke="#444" stroke-width="1.5" marker-end="url(#a)" />
<line x1="608" y1="160" x2="550" y2="160" stroke="#444" stroke-width="1.5" marker-end="url(#a)" />
<text x="285" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">NBIRTH / DBIRTH / NDATA / DDATA / DDEATH →</text>
<text x="485" y="245" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">← NCMD / DCMD (rebirth, writes)</text>
<text x="680" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">STATE (retained, QoS 1)</text>
<text x="380" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666">Namespace: spBv1.0/group/type/edge_node[/device]</text>
</svg>

#### Session Lifecycle Sequence

```mermaid
sequenceDiagram
    participant H as Host Application
    participant B as MQTT Broker
    participant E as Edge Node
    H->>B: CONNECT with Will STATE online false QoS1 retain
    H->>B: SUBSCRIBE spBv1.0 namespace wildcard
    H->>B: PUBLISH STATE online true QoS1 retain
    E->>B: CONNECT with Will NDEATH bdSeq n QoS1
    E->>B: SUBSCRIBE NCMD, DCMD, STATE
    B-->>E: STATE online true retained
    E->>B: PUBLISH NBIRTH seq 0 bdSeq n
    E->>B: PUBLISH DBIRTH seq 1
    B-->>H: NBIRTH, DBIRTH
    E->>B: PUBLISH DDATA seq 2 by exception
    B-->>H: DDATA
    H->>B: PUBLISH NCMD Node Control Rebirth true
    B-->>E: NCMD
    E->>B: PUBLISH NBIRTH seq 0 bdSeq n
    Note over E,B: Network failure
    B-->>H: NDEATH bdSeq n from Will
    Note over H: Mark node and devices stale
```

---

### Implementation: Sparkplug Edge Node (Python)

Prerequisites: `pip install paho-mqtt protobuf`, and generate bindings from the Tahu proto with `protoc --python_out=. sparkplug_b.proto`.

```python
#!/usr/bin/env python3
"""Sparkplug B Edge Node with one Device. paho-mqtt 2.x, MQTT 3.1.1."""
import json
import random
import threading
import time

import paho.mqtt.client as mqtt
from paho.mqtt.enums import CallbackAPIVersion
import sparkplug_b_pb2 as spb  # generated from sparkplug_b.proto

NS, GROUP, NODE, DEVICE, HOST_ID = "spBv1.0", "Plant1", "Gateway3", "PLC01", "scada01"

# Sparkplug DataType IDs
INT32, INT64, FLOAT, DOUBLE, BOOLEAN, STRING = 3, 4, 9, 10, 11, 12


def now_ms() -> int:
    return int(time.time() * 1000)


def set_value(m, dtype, v):
    """Assign datatype and value using the correct oneof field."""
    m.datatype = dtype
    if dtype == DOUBLE:
        m.double_value = float(v)
    elif dtype == FLOAT:
        m.float_value = float(v)
    elif dtype == BOOLEAN:
        m.boolean_value = bool(v)
    elif dtype == STRING:
        m.string_value = str(v)
    elif dtype == INT32:
        m.int_value = int(v) & 0xFFFFFFFF            # two's complement at width
    elif dtype == INT64:
        m.long_value = int(v) & 0xFFFFFFFFFFFFFFFF
    else:
        raise ValueError(f"unsupported datatype {dtype}")


class EdgeNode:
    def __init__(self):
        self.bd_seq = 0
        self.seq = 0
        self.birthed = False
        self.lock = threading.Lock()
        # name -> [alias, datatype, value]; aliases unique within the device scope
        self.tags = {
            "Temperature": [1, DOUBLE, 21.5],
            "Running":     [2, BOOLEAN, True],
            "SetPoint":    [3, DOUBLE, 22.0],
        }
        self.client = mqtt.Client(
            CallbackAPIVersion.VERSION2,
            client_id=f"{GROUP}-{NODE}",
            protocol=mqtt.MQTTv311,
            clean_session=True,
        )

    # ---- topic and sequence helpers -------------------------------------
    def topic(self, mtype, device=None):
        base = f"{NS}/{GROUP}/{mtype}/{NODE}"
        return f"{base}/{device}" if device else base

    def next_seq(self):
        s = self.seq
        self.seq = (self.seq + 1) % 256
        return s

    def add_bdseq(self, payload):
        m = payload.metrics.add()
        m.name = "bdSeq"
        m.timestamp = now_ms()
        set_value(m, INT64, self.bd_seq)

    # ---- payload builders -----------------------------------------------
    def ndeath_bytes(self):
        p = spb.Payload()
        self.add_bdseq(p)               # NDEATH carries bdSeq only, no seq
        return p.SerializeToString()

    def build_nbirth(self):
        self.seq = 0                    # NBIRTH always seq 0
        p = spb.Payload()
        p.timestamp = now_ms()
        p.seq = self.next_seq()
        self.add_bdseq(p)               # must equal the Will's bdSeq
        rb = p.metrics.add()
        rb.name, rb.timestamp = "Node Control/Rebirth", p.timestamp
        set_value(rb, BOOLEAN, False)
        return p.SerializeToString()

    def build_dbirth(self):
        p = spb.Payload()
        p.timestamp = now_ms()
        p.seq = self.next_seq()
        for name, (alias, dt, val) in self.tags.items():
            m = p.metrics.add()
            m.name, m.alias, m.timestamp = name, alias, p.timestamp
            set_value(m, dt, val)
        return p.SerializeToString()

    # ---- publishing -----------------------------------------------------
    def publish_births(self):
        with self.lock:
            self.client.publish(self.topic("NBIRTH"), self.build_nbirth(), qos=0, retain=False)
            self.client.publish(self.topic("DBIRTH", DEVICE), self.build_dbirth(), qos=0, retain=False)
            self.birthed = True

    def publish_changes(self, changes: dict):
        with self.lock:
            if not self.birthed:
                return
            p = spb.Payload()
            p.timestamp = now_ms()
            p.seq = self.next_seq()
            for name, val in changes.items():
                alias, dt, _ = self.tags[name]
                m = p.metrics.add()
                m.alias, m.timestamp = alias, p.timestamp   # alias only, name omitted
                set_value(m, dt, val)
                self.tags[name][2] = val
            self.client.publish(self.topic("DDATA", DEVICE), p.SerializeToString(), qos=0, retain=False)

    def shutdown(self):
        """Intentional disconnect: publish NDEATH explicitly (the Will is not sent on clean DISCONNECT)."""
        with self.lock:
            if self.birthed:
                self.client.publish(self.topic("NDEATH"), self.ndeath_bytes(), qos=0, retain=False)
                self.birthed = False
        time.sleep(0.2)
        self.client.disconnect()

    # ---- MQTT callbacks (never block here) -------------------------------
    def on_connect(self, client, userdata, flags, reason_code, properties):
        if reason_code.is_failure:
            print("CONNECT refused:", reason_code)
            return
        self.birthed = False
        client.subscribe([
            (self.topic("NCMD"), 0),
            (f"{NS}/{GROUP}/DCMD/{NODE}/#", 0),
            (f"{NS}/STATE/{HOST_ID}", 1),            # only when a Primary Host is configured
        ])

    def on_disconnect(self, client, userdata, flags, reason_code, properties):
        # New connection attempt => new bdSeq and a Will carrying it.
        self.birthed = False
        self.bd_seq = (self.bd_seq + 1) % 256
        client.will_set(self.topic("NDEATH"), self.ndeath_bytes(), qos=1, retain=False)

    def on_message(self, client, userdata, msg):
        parts = msg.topic.split("/")
        if len(parts) >= 3 and parts[1] == "STATE":
            state = json.loads(msg.payload)
            if state.get("online") and not self.birthed:
                self.publish_births()
            elif not state.get("online"):
                print("Primary Host offline; withholding data until it returns")
                self.birthed = False
            return
        mtype = parts[2]
        p = spb.Payload()
        p.ParseFromString(msg.payload)
        for m in p.metrics:
            if mtype == "NCMD" and m.name == "Node Control/Rebirth" and m.boolean_value:
                self.publish_births()                # same bdSeq, seq restarts at 0
            elif mtype == "DCMD":
                self.handle_write(m)

    def handle_write(self, m):
        name = m.name or next((n for n, t in self.tags.items() if t[0] == m.alias), None)
        if name not in self.tags:
            return
        field = m.WhichOneof("value")
        val = getattr(m, field)
        # Validate range, write to the real device, read back, then publish the confirmed value.
        self.publish_changes({name: val})

    # ---- lifecycle ------------------------------------------------------
    def start(self, host, port=8883):
        c = self.client
        c.tls_set(ca_certs="ca.pem", certfile="node.pem", keyfile="node.key")
        c.will_set(self.topic("NDEATH"), self.ndeath_bytes(), qos=1, retain=False)
        c.reconnect_delay_set(min_delay=1, max_delay=60)
        c.on_connect, c.on_disconnect, c.on_message = self.on_connect, self.on_disconnect, self.on_message
        c.connect_async(host, port, keepalive=30)
        c.loop_start()


if __name__ == "__main__":
    node = EdgeNode()
    node.start("broker.example.com")
    try:
        while True:
            time.sleep(1.0)
            t = round(node.tags["Temperature"][2] + random.uniform(-0.3, 0.3), 2)
            if abs(t - node.tags["Temperature"][2]) >= 0.2:       # deadband
                node.publish_changes({"Temperature": t})
    except KeyboardInterrupt:
        node.shutdown()
```

**Key Points**

- The Will is updated inside `on_disconnect` so the automatic reconnect carries a fresh `bdSeq`. Documentation for `will_set` states it must be called before `connect()`, and re-reading the Will at each reconnect is an implementation detail of the library, so verify this against the installed `paho-mqtt` version [Inference]. A stricter alternative is to create a new client object per connection attempt.
- Metric `Temperature` in the DDATA carries only `alias`, `timestamp`, `datatype`, and the value.
- All publishes are non-blocking enqueues. Confirm delivery of QoS 1 messages through the library's publish-complete callback.

**Output**

A decoded NBIRTH, shown here in Protobuf text format for illustration:



```
timestamp: 1767225600000
seq: 0
metrics { name: "bdSeq" timestamp: 1767225600000 datatype: 4 long_value: 7 }
metrics { name: "Node Control/Rebirth" timestamp: 1767225600000 datatype: 11 boolean_value: false }
```

A decoded DDATA that reports one changed metric:



```
timestamp: 1767225603120
seq: 2
metrics { alias: 1 timestamp: 1767225603120 datatype: 10 double_value: 21.8 }
```

---

### Implementation: Sparkplug Host Application (TypeScript)

Prerequisites: `npm i mqtt sparkplug-payload`. The `sparkplug-payload` package is the Tahu JavaScript encoder/decoder. It may need a local type declaration. Decoded 64-bit values are returned as `Long` objects.

```ts
import mqtt from "mqtt";
import { get } from "sparkplug-payload";

const sparkplug = get("spBv1.0");
const HOST_ID = "scada01";
const STATE_TOPIC = `spBv1.0/STATE/${HOST_ID}`;

const num = (x: any): number => (typeof x === "number" ? x : x?.toNumber?.() ?? Number(x));

interface NodeState {
  bdSeq: number;
  seq: number;
  birthed: boolean;
  aliases: Map<string, string>;            // "<device|node>/<alias>" -> metric name
}
const nodes = new Map<string, NodeState>();

// One timestamp shared by the Will and the later online STATE message.
const birthTs = Date.now();

const client = mqtt.connect("mqtts://broker.example.com:8883", {
  clientId: `host-${HOST_ID}`,
  protocolVersion: 4,                       // MQTT 3.1.1
  clean: true,
  keepalive: 30,
  reconnectPeriod: 2000,
  will: {
    topic: STATE_TOPIC,
    payload: Buffer.from(JSON.stringify({ online: false, timestamp: birthTs })),
    qos: 1,
    retain: true,
  },
  // ca, cert, key: TLS material
});

client.on("connect", () => {
  // Subscribe first, then announce ONLINE, so no BIRTH can be missed.
  client.subscribe("spBv1.0/#", { qos: 1 }, (err) => {
    if (err) throw err;
    client.publish(
      STATE_TOPIC,
      JSON.stringify({ online: true, timestamp: birthTs }),
      { qos: 1, retain: true }
    );
  });
});

function requestRebirth(group: string, node: string) {
  const payload = sparkplug.encodePayload({
    timestamp: Date.now(),
    metrics: [{ name: "Node Control/Rebirth", type: "Boolean", value: true }],
  });
  client.publish(`spBv1.0/${group}/NCMD/${node}`, Buffer.from(payload), { qos: 0, retain: false });
}

client.on("message", (topic, buf) => {
  const [ns, group, mtype, node, device] = topic.split("/");
  if (group === "STATE") return;            // other hosts' state; ignore here
  const key = `${group}/${node}`;
  const p = sparkplug.decodePayload(buf);
  const st = nodes.get(key);

  switch (mtype) {
    case "NBIRTH": {
      const bd = num(p.metrics?.find((m: any) => m.name === "bdSeq")?.value);
      const aliases = new Map<string, string>();
      for (const m of p.metrics ?? []) if (m.alias != null) aliases.set(`node/${num(m.alias)}`, m.name);
      nodes.set(key, { bdSeq: bd, seq: num(p.seq), birthed: true, aliases });
      break;
    }
    case "DBIRTH": {
      if (!st?.birthed) return requestRebirth(group, node);
      for (const m of p.metrics ?? []) if (m.alias != null) st.aliases.set(`${device}/${num(m.alias)}`, m.name);
      st.seq = checkSeq(st, num(p.seq), group, node);
      break;
    }
    case "NDATA":
    case "DDATA": {
      if (!st?.birthed) return requestRebirth(group, node);   // data before birth
      st.seq = checkSeq(st, num(p.seq), group, node);
      for (const m of p.metrics ?? []) {
        const name = m.name ?? st.aliases.get(`${device ?? "node"}/${num(m.alias)}`);
        // forward { group, node, device, name, value: m.value, ts: num(m.timestamp) } to the pipeline
      }
      break;
    }
    case "NDEATH": {
      const bd = num(p.metrics?.find((m: any) => m.name === "bdSeq")?.value);
      if (st && st.bdSeq === bd) {
        st.birthed = false;                                   // mark all node/device metrics stale
      } // else: stale Will from an earlier session, ignore
      break;
    }
    case "DDEATH":
      st && (st.seq = checkSeq(st, num(p.seq), group, node)); // mark that device's metrics stale
      break;
  }
});

function checkSeq(st: NodeState, seq: number, group: string, node: string): number {
  if (seq !== (st.seq + 1) % 256) requestRebirth(group, node); // gap detected
  return seq;
}
```

**Key Points**

- The host keeps an alias map per node and device and discards it on every NBIRTH. A missed BIRTH is recovered by `requestRebirth`.
- A host must not delete stale metrics, only change their quality. Downstream systems rely on last-known values with stale markers.
- For horizontal scaling, several host instances can consume the same namespace. Only the Primary Host publishes the `STATE` that edge nodes wait for. Treat any broker-level shared-subscription use as a deployment decision outside the base specification [Inference].

---

### Implementation: Sparkplug on Microcontrollers (C)

A microcontroller edge node typically combines:

1. A small MQTT 3.1.1 client (coreMQTT, Paho Embedded C, MQTT-C, or the codec above) running over a TLS socket (mbedTLS or wolfSSL).
2. nanopb for Protobuf encoding of the Sparkplug `Payload`. Eclipse Tahu ships a C reference using nanopb.
3. A tag table that drives both BIRTH generation and change detection.

Structure of the encode path (identifiers are illustrative, since the exact generated names depend on the `.proto` and nanopb options used):

```c
/* Pseudocode of the nanopb encode flow for an NDATA/DDATA message */
uint8_t buf[256];
pb_ostream_t os = pb_ostream_from_buffer(buf, sizeof buf);

Payload p = Payload_init_zero;
p.has_timestamp = true;  p.timestamp = now_ms();
p.has_seq       = true;  p.seq       = next_seq();          /* 0..255 wrap */
p.metrics_count = n_changed;
for (size_t i = 0; i < n_changed; i++) {
    p.metrics[i].has_alias     = true; p.metrics[i].alias     = tag[i].alias;
    p.metrics[i].has_timestamp = true; p.metrics[i].timestamp = p.timestamp;
    p.metrics[i].has_datatype  = true; p.metrics[i].datatype  = tag[i].dtype;
    /* select oneof arm and set value, e.g. which_value = Metric_float_value_tag */
}
if (!pb_encode(&os, Payload_fields, &p)) { /* handle error */ }
mqtt_publish(topic, buf, os.bytes_written, /*qos*/0, /*retain*/0);
```

**Embedded-specific rules**

- Size the buffer for the **BIRTH**, the largest message. Compute it from the tag table at build time and assert on overflow.
- Use `callbacks` or fixed-size arrays in nanopb (`max_count`, `max_size` in the `.options` file) to avoid dynamic allocation.
- Keep the NDEATH Will payload small and prebuilt. It must be ready before CONNECT.
- Persist `bdSeq` only if the device must continue a monotonic sequence across reboots. Starting from a pseudo-random or incremented-in-RAM value is acceptable, since `bdSeq` is only compared within a session pair.
- Rebuild the Will with the incremented `bdSeq` at every connection attempt, including attempts after TCP timeouts.

---

### Bandwidth and Sizing

Approximate steady-state bandwidth for report-by-exception traffic:

$$B \approx R \cdot \left(H_{mqtt} + H_{topic} + H_{payload} + n \cdot m\right)$$

Here $R$ is messages per second, $H_{mqtt}$ the MQTT fixed header plus topic length field (about 4 bytes for small packets), $H_{topic}$ the topic string length, $H_{payload}$ the Protobuf header (`timestamp` and `seq`, roughly 10 bytes), $n$ the metrics per message, and $m$ the bytes per metric.

A metric using an alias, a millisecond timestamp, an explicit datatype, and a small scalar value encodes to roughly 15–20 bytes [Inference, based on Protobuf varint sizes: a millisecond epoch timestamp needs 6 bytes]. Omitting per-metric timestamps (relying on the payload timestamp where the specification permits) and batching several changed metrics per message are the two largest savings. Always use aliases for DATA messages.

---

### Security

| Control | Implementation |
| --- | --- |
| Transport | TLS 1.2 or later on port 8883. Verify the broker certificate chain and hostname |
| Client identity | Mutual TLS with per-device certificates, or username/password where mTLS is not feasible |
| Authorization | Broker ACLs scoped by identity: an Edge Node may publish only to `spBv1.0/<its group>/{NBIRTH,NDATA,NDEATH,DBIRTH,DDATA,DDEATH}/<its node id>[/#]` and subscribe only to its own `NCMD`/`DCMD` and the host `STATE` topic |
| Host privileges | Only host identities may publish NCMD/DCMD and `STATE`. Without this, any compromised node can issue commands |
| Credential storage | Secure element or protected flash. Never embed shared credentials in firmware images |
| Clock | Required for certificate validity checks |
| Command validation | Range-check and authorize every DCMD write before it reaches the process. Treat the command channel as an actuation path |
| Denial of service | Cap inbound packet size, rate-limit reconnects (backoff plus jitter), and bound in-flight state |

---

### Testing and Conformance

| Tool | Use |
| --- | --- |
| Eclipse Sparkplug TCK | Conformance test suite for Edge Nodes, Host Applications, and brokers against the Sparkplug specification |
| Eclipse Mosquitto | Local broker for development. `mosquitto_sub -h localhost -t 'spBv1.0/#' -v` shows topics (payloads are binary) |
| MQTT Explorer / MQTTX | GUI inspection of topics and retained messages |
| Wireshark | MQTT dissector for wire-level debugging (disable TLS or supply keys) |
| Fault injection | Kill the TCP connection mid-session, drop the broker, skew the clock, restart the host, and verify that NDEATH, rebirth, and reconnect behave correctly |

Test cases that find real defects:

1. Hard-kill the edge node's network and confirm the host receives the Will NDEATH with the expected `bdSeq`, then reconnect and confirm the new NBIRTH has an incremented `bdSeq`.
2. Delete the host's cached state and confirm the `seq` check triggers a rebirth.
3. Publish 300 DATA messages and confirm `seq` wraps from 255 to 0 without a false gap.
4. Restart the host while nodes remain connected and confirm retained `STATE` ordering (subscribe before online).
5. Send a DCMD with an out-of-range value and confirm it is rejected without a state change.

---

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Client connects and disconnects every few seconds | Duplicate client ID, causing session takeover | Make client IDs unique per device (include a hardware ID) |
| Will/NDEATH never arrives | Clean DISCONNECT was sent, or the Will was not registered before CONNECT | Publish NDEATH explicitly on intentional shutdown. Set the Will before every connect |
| Host ignores a valid NDEATH | `bdSeq` in the Will does not match the NBIRTH | Increment `bdSeq` per connection attempt and use the same value in the NBIRTH |
| Host sees `seq` gaps constantly | QoS 0 loss, or `seq` not reset to 0 on rebirth | Reset `seq` at each NBIRTH, and make the host request a rebirth rather than log silently |
| DATA cannot be decoded by name | Missed BIRTH, or aliases collide | Rebirth on demand. Ensure aliases are unique within the scope |
| Negative integers decode as huge numbers | Signed value stored without width masking or sign extension | Mask on encode and sign-extend on decode |
| Keep-alive disconnects on cellular | Keep alive longer than carrier NAT idle timeout | Reduce $K$ and test on the real network |
| Intermittent failures after hours | Heap fragmentation, or watchdog not covering the network task | Use static buffers and monitor free heap and task liveness |
| Blocked publishes or stalled ACKs | Long-running work inside a callback | Hand off to a worker queue |
| Retained STATE stuck at online after host crash | Host Will missing or not retained | Register the Will with `retain=true` and QoS 1 at CONNECT |
| Broker rejects BIRTH | Packet exceeds broker max packet size | Raise the broker limit, or split metrics across devices |

---

**Conclusion**

A robust MQTT client is a disciplined connection and session state machine with bounded memory, non-blocking callbacks, and jittered reconnection. A Sparkplug client adds a strict lifecycle: a Will-backed NDEATH with `bdSeq`, ordered BIRTH publication gated on the Primary Host, `seq` tracking, aliasing, and rebirth on demand. Producing correct Sparkplug traffic depends on the details that only appear under failure: Will construction per connection attempt, stale-death filtering, sequence wrap-around, and recovery from missed births. Validate with the Eclipse Sparkplug TCK and with deliberate fault injection.

**Related Topics**

- MQTT 5.0 enhanced authentication and flow control in depth
- Sparkplug Templates (UDTs) and DataSets for structured data
- Store-and-forward with `is_historical` metrics
- MQTT-SN for constrained and non-IP networks
- Broker clustering, bridging, and high availability for Sparkplug (including multi-broker Primary Host behavior)
- Protocol gateways: Modbus, OPC UA, and EtherNet/IP to Sparkplug mapping
- Protobuf with nanopb: schema options and memory control
- TLS on constrained devices: mbedTLS and wolfSSL tuning, session resumption, certificate rotation
- Time synchronization (SNTP, PTP) for industrial timestamping
- Sparkplug TCK usage and CI integration
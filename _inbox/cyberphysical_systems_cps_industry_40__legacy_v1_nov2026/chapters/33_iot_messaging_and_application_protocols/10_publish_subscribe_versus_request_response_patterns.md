## Publish Subscribe versus Request Response Patterns


### Overview

Two interaction patterns underlie almost every distributed system:

- **Request/Response (RR):** a client sends a request to a specific server, which processes it and returns a response. The client asks a question and expects a particular answer.
- **Publish/Subscribe (pub/sub):** publishers emit messages to a named channel (a topic, subject, or data stream) without knowing who receives them. Subscribers register interest in channels and receive matching messages. The publisher announces a fact, and an intermediary (a broker, or the network itself) delivers it to whoever cares.

In Cyber-Physical Systems (CPS) and Industry 4.0, both patterns appear in the same architecture. Typical examples:

- A gateway **polls** a PLC with request/response (Modbus, OPC UA Read) and **publishes** the values northbound to many consumers.
- A dashboard **subscribes** to telemetry, while an operator **requests** a configuration change and waits for confirmation.
- A maintenance system **subscribes** to alarms, and a robot cell exposes a **callable service** (start job, move to pose) with a defined result.

Choosing the right pattern for each interaction determines coupling, scalability, latency, failure behavior, and security posture.

**Key Points**

- Request/response is about *asking and answering*. Pub/sub is about *announcing and reacting*.
- Pub/sub decouples producers from consumers in identity, time, and flow. Request/response couples a caller to a specific callee and, typically, to its availability.
- Neither is strictly better. Mature CPS architectures use pub/sub for telemetry and events, request/response for queries and commands that need an explicit outcome, and hybrid patterns (request/reply over pub/sub) where needed.

### Request/Response Pattern

#### Characteristics

- **Addressing:** the client addresses a specific endpoint (URL, node ID, service name).
- **Correlation:** each response belongs to exactly one request. Over connection-oriented transports (HTTP/1.1, gRPC streams) the connection implies correlation. Over asynchronous transports, a **correlation ID** links them.
- **Synchronous or asynchronous:** the caller may block until the reply arrives or continue and handle the reply with a callback, future, or promise. Even then, the *logical* contract is "one request yields one response".
- **State:** the server typically holds the authoritative state. Clients pull it on demand.
- **Explicit outcome:** the response carries success, a result, or an error. This is essential for commands, where "was it done?" matters.

#### Common Implementations in CPS

| Technology | Notes |
| --- | --- |
| **HTTP/REST** (RFC 9110 semantics) | Methods have defined properties: `GET`, `PUT`, `DELETE` are idempotent, `POST` is not by default. Status codes convey outcome. |
| **gRPC** | Protobuf over HTTP/2 with four call types: unary, server-streaming, client-streaming, and bidirectional streaming. Unary calls are classic request/response. |
| **CoAP** (RFC 7252) | A UDP-based, REST-like protocol for constrained devices. Confirmable requests are retransmitted until acknowledged, and responses may be piggybacked on the acknowledgment. |
| **OPC UA Client/Server** | OPC UA is a platform-independent industrial interoperability standard. Services such as Read, Write, Browse, and Call are request/response. |
| **Modbus** | A master/slave protocol where a master polls registers on devices. It is request/response by design. |
| **AMQP / RabbitMQ RPC, NATS request-reply** | Request/reply built on messaging, using a reply address and a correlation ID. |
| **MQTT 5 request/response** | Uses the Response Topic and Correlation Data properties on top of pub/sub. |

### Publish/Subscribe Pattern

#### Characteristics

Pub/sub is defined by three kinds of **decoupling** (Eugster et al., "The Many Faces of Publish/Subscribe"):

| Decoupling | Meaning | Practical Effect |
| --- | --- | --- |
| **Space** | Publishers and subscribers do not know each other's identity or location. | Add a new consumer (analytics, twin, alerting) without touching producers. |
| **Time** | Parties need not be active at the same moment (when the system stores messages). | A consumer that restarts can still receive data via persistent sessions, retained messages, or log replay. |
| **Synchronization** | Publishing and consuming do not block each other's control flow. | A slow consumer does not stall a sensor, subject to broker buffering and flow-control policy. |

#### Subscription Models

- **Topic-based:** subscribers select by topic name or pattern, usually hierarchical with wildcards. MQTT uses `+` (one level) and `#` (all remaining levels). AMQP topic exchanges use `*` and `#`. NATS uses `*` and `>`.
- **Content-based:** subscribers select by message attributes or content. Examples include content-filtered topics in DDS and filters on message properties.
- **Type-based:** subscribers select by data type, as in DDS typed topics.

#### Architectures

| Architecture | Description | Examples |
| --- | --- | --- |
| **Broker-based** | A central or clustered intermediary routes messages and may store them. | MQTT brokers (Mosquitto, EMQX, HiveMQ), RabbitMQ, NATS, Kafka |
| **Brokerless (peer-to-peer)** | Participants discover each other and exchange data directly, often over multicast or UDP. | DDS (Data Distribution Service, the OMG data-centric middleware used in real-time and robotic systems), OPC UA PubSub over UDP or Ethernet |
| **Hybrid / routed** | Peers connect through routers that forward by interest. | Zenoh, which also offers query-style access |

Kafka is a distributed, partitioned commit log in which consumers pull data at their own pace and can replay retained history. It is pub/sub with persistence.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 380" width="960" height="380" font-family="Arial, Helvetica, sans-serif">
<title>Request/Response versus Publish/Subscribe Topologies (svg_diagram)</title>
<rect width="960" height="380" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">Request/Response versus Publish/Subscribe (svg_diagram)</text>
<text x="240" y="66" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Request/Response</text>
<text x="720" y="66" text-anchor="middle" font-size="15" font-weight="bold" fill="#1a1a1a">Publish/Subscribe</text>
<line x1="480" y1="45" x2="480" y2="340" stroke="#bbbbbb" stroke-dasharray="5,4" />
<rect x="40" y="100" width="110" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="95" y="130" text-anchor="middle" font-size="13" fill="#1a1a1a">Client A</text>
<rect x="40" y="220" width="110" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="95" y="250" text-anchor="middle" font-size="13" fill="#1a1a1a">Client B</text>
<rect x="300" y="90" width="130" height="190" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="365" y="180" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Server</text>
<text x="365" y="200" text-anchor="middle" font-size="12" fill="#1a1a1a">owns state</text>
<line x1="150" y1="115" x2="300" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="300" y1="135" x2="150" y2="135" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="225" y="108" text-anchor="middle" font-size="11" fill="#1a1a1a">request</text>
<text x="225" y="152" text-anchor="middle" font-size="11" fill="#1a1a1a">response</text>
<line x1="150" y1="235" x2="300" y2="235" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="300" y1="255" x2="150" y2="255" stroke="#333333" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="225" y="228" text-anchor="middle" font-size="11" fill="#1a1a1a">request</text>
<text x="225" y="272" text-anchor="middle" font-size="11" fill="#1a1a1a">response</text>
<text x="240" y="315" text-anchor="middle" font-size="12" fill="#1a1a1a">1:1 coupling, caller awaits a specific reply</text>
<rect x="500" y="100" width="110" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="555" y="130" text-anchor="middle" font-size="13" fill="#1a1a1a">Publisher 1</text>
<rect x="500" y="220" width="110" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="555" y="250" text-anchor="middle" font-size="13" fill="#1a1a1a">Publisher 2</text>
<rect x="660" y="90" width="130" height="190" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="725" y="170" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Broker</text>
<text x="725" y="190" text-anchor="middle" font-size="11" fill="#1a1a1a">topic filters,</text>
<text x="725" y="206" text-anchor="middle" font-size="11" fill="#1a1a1a">queues, retention</text>
<line x1="610" y1="125" x2="660" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="610" y1="245" x2="660" y2="245" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="790" y1="100" x2="840" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="790" y1="185" x2="840" y2="185" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="790" y1="270" x2="840" y2="270" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="840" y="75" width="100" height="50" rx="6" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="890" y="105" text-anchor="middle" font-size="12" fill="#1a1a1a">Subscriber A</text>
<rect x="840" y="160" width="100" height="50" rx="6" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="890" y="190" text-anchor="middle" font-size="12" fill="#1a1a1a">Subscriber B</text>
<rect x="840" y="245" width="100" height="50" rx="6" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="890" y="275" text-anchor="middle" font-size="12" fill="#1a1a1a">Subscriber C</text>
<text x="720" y="315" text-anchor="middle" font-size="12" fill="#1a1a1a">N:M fan-out, publishers do not know the receivers</text>
<text x="480" y="360" text-anchor="middle" font-size="12" fill="#1a1a1a">Dashed arrows are replies. Pub/sub deliveries carry no per-message reply to the publisher.</text>
</svg>

### Message Flows

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: Request (method, parameters, correlation ID)
    S->>S: Validate and process
    S-->>C: Response (result or error)
    Note over C,S: Client awaits the reply, bounded by a timeout
```

```mermaid
sequenceDiagram
    participant P as Publisher
    participant B as Broker
    participant S1 as Subscriber A
    participant S2 as Subscriber B
    S1->>B: SUBSCRIBE acme/plant1/+/telemetry
    S2->>B: SUBSCRIBE acme/plant1/line2 and all levels below
    P->>B: PUBLISH acme/plant1/line2/telemetry (QoS 1)
    B-->>P: PUBACK
    B->>S1: PUBLISH (copy of message)
    B->>S2: PUBLISH (copy of message)
    S1-->>B: PUBACK
    S2-->>B: PUBACK
```

### Detailed Comparison

| Dimension | Request/Response | Publish/Subscribe |
| --- | --- | --- |
| **Primary intent** | Query, command, or computation with a specific answer | Event notification, telemetry distribution, state change |
| **Cardinality** | 1 caller to 1 callee per exchange | 1 to N, N to 1, N to M |
| **Addressing** | Callee identity or endpoint | Topic or subject (logical channel) |
| **Space coupling** | Tight (caller must know the callee) | Loose (identities hidden behind topics) |
| **Time coupling** | Tight (callee must be up at call time, unless a queue sits in between) | Loose with persistence (retained messages, persistent sessions, log retention) |
| **Flow coupling** | Caller awaits the response (or manages a pending future) | Asynchronous. Publishers continue immediately |
| **Who controls timing** | Consumer (pull on demand) | Producer (push on change), although log-based systems such as Kafka give consumers pull control |
| **State location** | Authoritative at the server, queried on demand | Distributed copies or last-known values, with consumers building local state |
| **Outcome feedback** | Built in (status, result, error) | Not built in. Publisher gets a delivery acknowledgment from the broker at best, not confirmation from subscribers |
| **Discovery** | Service registry, DNS, browse | Topic namespace conventions, schema or catalog |
| **Adding a consumer** | May require producer or server changes and capacity planning | Subscribe to an existing topic. Broker fan-out absorbs the cost |
| **Late joiners** | Query current state at any time | Need retained messages, replay, or birth messages to learn current state |
| **Backpressure** | Natural. The server can slow or reject callers (HTTP 429/503) | Must be designed (queue limits, flow control, drop policy, pull consumers) |
| **Ordering** | Per connection or per call chain | Typically per topic, partition, or session, and not across topics |
| **Failure visibility** | Immediate (timeout, connection error) | Often silent (a publisher does not learn that no one is listening) |
| **Central dependency** | Each server | Broker or messaging fabric (unless brokerless) |
| **Typical latency** | One round trip plus service time | Two hops through a broker (publisher to broker to subscriber), or direct delivery in brokerless systems |
| **Access control** | Per endpoint or operation | Per topic (publish and subscribe rights, wildcard exposure) |
| **Observability** | Straightforward request tracing | Requires correlation and trace context propagated in message metadata |

### Quantitative Analysis

#### Polling versus Push Load

Consider $n$ consumers that need a value, and a polling interval $T_p$ seconds. Each poll costs one request and one response (2 messages):

$$L_{poll} = \frac{2n}{T_p}\ \text{messages/s}$$

With pub/sub, the source publishes only on change at rate $\lambda$ (changes per second), and the broker delivers a copy to each of the $n$ subscribers:

$$L_{ps} = \lambda\,(1 + n)\ \text{messages/s}$$

Pub/sub reduces load when $L_{ps} < L_{poll}$, which gives the crossover update rate:

$$\lambda^{*} = \frac{2n}{(1+n)\,T_p} \approx \frac{2}{T_p}$$

Worked example: $n = 200$ consumers, $T_p = 1$ s.

- Polling: $L_{poll} = 400$ messages/s, with mean staleness $T_p/2 = 0.5$ s (worst case $1$ s plus latency).
- Pub/sub at $\lambda = 0.2$ changes/s: $L_{ps} = 0.2 \times 201 = 40.2$ messages/s, with staleness roughly equal to delivery latency.
- Pub/sub at $\lambda = 50$ changes/s: $L_{ps} = 10{,}050$ messages/s, which is *worse* than polling. The crossover is $\lambda^* \approx 1.99$ changes/s.

For fast-changing signals, use **report by exception** (publish only when a value moves outside a deadband), publisher-side or subscriber-side rate limiting, or batching, so that pub/sub load stays bounded.

#### Latency

For request/response, round-trip time is approximately:

$$RTT \approx 2\,L_{net} + L_{svc}$$

where $L_{net}$ is one-way network latency and $L_{svc}$ is service processing time. For broker-based pub/sub, end-to-end delivery latency is:

$$L_{ps} \approx L_{pub\rightarrow b} + L_{broker} + L_{b\rightarrow sub}$$

Neither expression is deterministic in general-purpose IP networks. Real-time guarantees require specific transports and QoS (see the section on determinism).

#### Reliability and Failure Amplification

- **Availability of a request chain:** if a request passes through $k$ services in series with availabilities $A_i$, the combined availability is $A = \prod_{i=1}^{k} A_i$. Three services at 99.9% each give $0.999^3 \approx 99.70\%$.
- **Retry success:** with independent per-attempt success probability $p$ and $k$ attempts, $P_{success} = 1 - (1-p)^k$.
- **Retry storms:** if each of $d$ layers in a call chain retries up to $r$ times, worst-case load on the deepest service is multiplied by $(1+r)^d$. With $r = 2$ and $d = 3$, that is $27\times$. Limit retries to one layer, use budgets, and apply backoff.
- **Exponential backoff with full jitter:** $t_k = \text{rand}(0, \min(t_{max},\, t_0 \cdot 2^k))$.
- **In-flight concurrency (Little's law):** $L = \lambda W$, where $L$ is average requests in flight, $\lambda$ is arrival rate, and $W$ is mean time in system. Use it to size connection pools, thread pools, and queue depth.
- **Timeouts:** set a request timeout above a high percentile (such as p99) of observed RTT plus margin, and make it consistent with the caller's own deadline.

### Pub/Sub Semantics in Detail (MQTT as the Reference)

MQTT is a lightweight broker-based pub/sub protocol widely used in IoT. MQTT 3.1.1 is ISO/IEC 20922. MQTT 5 is an OASIS standard.

| Feature | Behavior |
| --- | --- |
| **QoS 0 / 1 / 2** | At most once, at least once (may duplicate), exactly once (four-step handshake). QoS applies **per hop**: the effective QoS to a subscriber is the lower of the publish QoS and the subscription QoS. |
| **Retained messages** | The broker stores the last retained message per topic and delivers it to new subscribers. Publishing an empty retained payload clears it. Good for last-known state. |
| **Persistent sessions** | With a persistent session, the broker keeps subscriptions and queued QoS 1/2 messages for an offline client (MQTT 5 uses Clean Start and Session Expiry Interval). |
| **Last Will and Testament (LWT)** | A message the broker publishes if a client disconnects ungracefully. Common for online/offline status. |
| **Shared subscriptions (MQTT 5)** | `$share/<group>/<filter>` load-balances messages across group members, providing queue-like work distribution. |
| **Message Expiry Interval (MQTT 5)** | Stale messages are discarded instead of delivered late. |
| **Request/Response properties (MQTT 5)** | Response Topic and Correlation Data let a requester name its reply channel. |
| **User Properties (MQTT 5)** | Key/value metadata, useful for trace context and schema identifiers. |
| **Receive Maximum (MQTT 5)** | Flow control on in-flight QoS 1/2 messages. |

**Ordering note:** MQTT generally preserves order for messages on one topic delivered at the same QoS to one session, but shared subscriptions, mixed QoS levels, and broker clustering can alter ordering. Verify guarantees for your broker.

**Example**

```bash
# Subscribe to all line-level telemetry under a plant (QoS 1, print topics)
mosquitto_sub -h broker.plant1.local -t 'acme/plant1/+/+/telemetry/#' -q 1 -v

# Publish a retained "online" status (last known state for late subscribers)
mosquitto_pub -h broker.plant1.local -t 'acme/plant1/line2/press-01/status' \
  -m 'online' -r -q 1

# Publish with a Last Will so the broker marks the device offline if it drops
mosquitto_pub -h broker.plant1.local -t 'acme/plant1/line2/press-01/telemetry/temp' \
  -m '{"v":23.5}' -q 1 \
  --will-topic 'acme/plant1/line2/press-01/status' --will-payload 'offline' \
  --will-retain --will-qos 1
```

**Output**

```text
acme/plant1/line2/press-01/telemetry/temp {"v":23.5}
```

### Request/Response over Pub/Sub

Messaging systems can carry request/reply by combining a **request channel**, a **per-requester reply channel**, and a **correlation ID**. This retains pub/sub's decoupling in space (callers need not know the responder's address) while restoring a logical request/response contract.

```mermaid
sequenceDiagram
    participant R as Requester
    participant B as Broker
    participant S as Responder
    R->>B: SUBSCRIBE replies/requester-7f3a
    S->>B: SUBSCRIBE acme/plant1/line2/press-01/cmd/get-config
    R->>B: PUBLISH cmd/get-config with ResponseTopic and CorrelationData
    B->>S: Deliver request with the same properties
    S->>S: Process request
    S->>B: PUBLISH to ResponseTopic with the same CorrelationData
    B->>R: Deliver response
    R->>R: Match CorrelationData to the pending request
```

Equivalent mechanisms exist elsewhere: AMQP's `reply_to` and `correlation_id` message properties, and NATS reply inboxes.

**Example**

Requester (Python, paho-mqtt 2.x, MQTT 5):

```python
import json
import threading
import uuid

import paho.mqtt.client as mqtt
from paho.mqtt.packettypes import PacketTypes
from paho.mqtt.properties import Properties


class MqttRequester:
    def __init__(self, host, port=1883):
        self.reply_topic = f"replies/{uuid.uuid4()}"
        self.pending = {}
        self.lock = threading.Lock()
        self.ready = threading.Event()

        self.client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                                  protocol=mqtt.MQTTv5)
        self.client.on_connect = self._on_connect
        self.client.on_subscribe = self._on_subscribe
        self.client.on_message = self._on_message
        self.client.connect(host, port)
        self.client.loop_start()
        if not self.ready.wait(5):
            raise TimeoutError("could not subscribe to the reply topic")

    def _on_connect(self, client, userdata, flags, reason_code, properties):
        client.subscribe(self.reply_topic, qos=1)

    def _on_subscribe(self, client, userdata, mid, reason_codes, properties):
        self.ready.set()

    def _on_message(self, client, userdata, msg):
        corr = getattr(msg.properties, "CorrelationData", None)
        with self.lock:
            slot = self.pending.pop(corr, None)
        if slot is not None:
            slot["payload"] = msg.payload
            slot["event"].set()

    def request(self, topic, body, timeout=2.0):
        corr = uuid.uuid4().bytes
        slot = {"event": threading.Event(), "payload": None}
        with self.lock:
            self.pending[corr] = slot

        props = Properties(PacketTypes.PUBLISH)
        props.ResponseTopic = self.reply_topic
        props.CorrelationData = corr
        props.MessageExpiry = int(timeout) + 1   # discard stale requests

        self.client.publish(topic, json.dumps(body), qos=1, properties=props)

        if not slot["event"].wait(timeout):
            with self.lock:
                self.pending.pop(corr, None)
            raise TimeoutError(f"no reply within {timeout} s")
        return json.loads(slot["payload"])


if __name__ == "__main__":
    requester = MqttRequester("broker.plant1.local")
    reply = requester.request("acme/plant1/line2/press-01/cmd/get-config",
                              {"keys": ["setpoint_bar"]})
    print("reply:", reply)
```

Responder:

```python
import json

import paho.mqtt.client as mqtt
from paho.mqtt.packettypes import PacketTypes
from paho.mqtt.properties import Properties

CMD_TOPIC = "acme/plant1/line2/press-01/cmd/get-config"


def on_connect(client, userdata, flags, reason_code, properties):
    client.subscribe(CMD_TOPIC, qos=1)


def on_message(client, userdata, msg):
    response_topic = getattr(msg.properties, "ResponseTopic", None)
    if response_topic is None:
        return                                   # not a request/response message
    corr = getattr(msg.properties, "CorrelationData", None)

    request = json.loads(msg.payload)
    result = {"asset": "press-01", "setpoint_bar": 120.0, "status": "ok",
              "requested": request.get("keys", [])}

    props = Properties(PacketTypes.PUBLISH)
    if corr is not None:
        props.CorrelationData = corr
    client.publish(response_topic, json.dumps(result), qos=1, properties=props)


client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, protocol=mqtt.MQTTv5)
client.on_connect = on_connect
client.on_message = on_message
client.connect("broker.plant1.local", 1883)
client.loop_forever()
```

**Output**

```text
reply: {'asset': 'press-01', 'setpoint_bar': 120.0, 'status': 'ok', 'requested': ['setpoint_bar']}
```

If no responder is running, the requester raises `TimeoutError: no reply within 2.0 s`, which illustrates a key point: with pub/sub, a missing responder is not an immediate connection error, so the **timeout** becomes the failure signal. API names and callback signatures vary across paho-mqtt versions.

### Hybrid Patterns in Industry 4.0

#### Protocol-Bridging Gateway (Poll South, Publish North)

A common architecture places an edge gateway between field devices and enterprise consumers:

- **Southbound:** the gateway **polls** PLCs and drives with request/response (Modbus reads, OPC UA Read or monitored items). This keeps the device load predictable, because one client polls on a schedule rather than dozens of consumers.
- **Northbound:** the gateway **publishes** normalized events to a broker, which fans out to historians, dashboards, twins, and analytics.

This also isolates the control network from consumer growth, which is a segmentation benefit under zone-and-conduit models such as IEC 62443 (the industrial automation security standard series).

#### OPC UA: Both Patterns in One Standard

- **Client/Server:** request/response services (Read, Write, Call). **Subscriptions** and **MonitoredItems** give push-like notifications within the client/server session. The client issues Publish requests that the server answers when data changes, with sampling interval, queue size, and deadband filters controlling load.
- **PubSub (OPC UA Part 14):** a publisher sends DataSets without per-subscriber sessions. Transports include brokerless UDP or Ethernet (including TSN, Time-Sensitive Networking, the IEEE 802.1 extensions for deterministic Ethernet), and broker-based MQTT or AMQP with JSON or UADP encodings.

#### Sparkplug B: Commands as Pub/Sub

Sparkplug B is an Eclipse specification that defines an MQTT topic namespace and Protobuf payload for industrial devices:

```text
spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]
```

Message types include `NBIRTH`/`DBIRTH` (state announcements on connect), `NDATA`/`DDATA` (changes), `NDEATH`/`DDEATH` (disconnect), and `NCMD`/`DCMD` (commands to nodes and devices). Telemetry and commands both use pub/sub topics, and birth messages solve the late-joiner problem by announcing current state. Command semantics (who may publish `NCMD`, what acknowledges completion) must be defined by application design.

#### Streaming RPC (gRPC) as a Bridge

gRPC server-streaming gives a request/response-initiated subscription: the client makes one request and receives a stream of updates.

```proto
syntax = "proto3";

package acme.telemetry.v1;

service Telemetry {
  rpc GetLatest(AssetRef) returns (Reading);              // request/response
  rpc Watch(AssetRef) returns (stream Reading);           // server streaming (subscription-like)
  rpc SetSetpoint(SetpointRequest) returns (SetpointAck); // command with explicit result
}

message AssetRef { string asset_id = 1; }
message Reading { int64 t = 1; double v = 2; }
message SetpointRequest { string asset_id = 1; double value = 2; string command_id = 3; }
message SetpointAck { bool accepted = 1; string reason = 2; }
```

#### CoAP Observe

CoAP Observe (RFC 7641) lets a client register interest in a resource with one request and then receive notifications when its representation changes, which is subscription semantics inside a request/response protocol suited to constrained devices. An IETF specification for a CoAP publish/subscribe broker has also been developed; check its current status before relying on it.

#### Web Delivery

Browsers use long polling, Server-Sent Events, WebSockets, or MQTT over WebSockets to receive pushed updates. **Webhooks** invert request/response: a producer sends an HTTP request to a consumer-registered URL when events occur.

### Commands, Control, and Safety

Commands deserve distinct design treatment because they cause physical effects.

- **Prefer request/response semantics for commands** that need an explicit accept/reject result. If commands travel over pub/sub, add an acknowledgment flow: a command ID, an accepted/rejected/completed status published on a response or status topic, and timeouts.
- **Never retain command messages.** A retained command is redelivered to every new or reconnecting subscriber, which can trigger unintended repeated actuation.
- **Expire stale commands** (MQTT 5 Message Expiry Interval, or an explicit `valid_until` field) so a delayed message does not act on outdated conditions.
- **Make commands idempotent** or carry a unique command ID so duplicates from at-least-once delivery are ignored.
- **Authorize at the receiver:** publish permission on a command topic is effectively actuation permission. Validate source, range, and machine state at the device or service.
- **Safety functions must not depend on general-purpose messaging.** Emergency stops and safety interlocks belong to certified safety-rated mechanisms (for example, safety fieldbus protocols and hardwired circuits). Pub/sub and REST are supervisory layers.

### Determinism and Real-Time Behavior

- Pub/sub and request/response over general IP networks are **not inherently real-time**. Broker queues, retransmissions, TLS handshakes, and garbage collection add jitter.
- **DDS** provides explicit Quality-of-Service policies (reliability, durability, deadline, liveliness, history, latency budget) for brokerless real-time data distribution, and a request/reply specification (DDS-RPC) exists.
- **OPC UA PubSub over TSN** targets deterministic cyclic exchange between controllers and devices.
- Periodic control-loop data (fixed cycle, small payload) is a poor fit for brokered pub/sub and better served by fieldbus or TSN-based mechanisms. Brokered pub/sub suits supervisory telemetry and events.
- Typical broker-added latency in a tuned LAN is often small, but it depends on broker load, persistence, and QoS [Inference: measure on your own deployment].

### Failure Modes and Mitigations

| Pattern | Failure Mode | Mitigation |
| --- | --- | --- |
| RR | Callee down or slow | Timeouts, circuit breakers, bulkheads, fallbacks, redundant instances behind a load balancer |
| RR | Retry storms and cascading failure | Retry budgets, exponential backoff with jitter, rate limiting, load shedding (429/503) |
| RR | Non-idempotent retries cause duplicate actions | Idempotent methods or idempotency keys (the IETF `Idempotency-Key` header is a draft convention [status may have changed]) |
| RR | Chatty polling overloads PLCs or servers | Gateway concentration, caching, subscriptions or push instead of polling |
| Pub/sub | Broker is a single point of failure or bottleneck | Clustering, replication, failover, load-balanced listeners, local edge brokers |
| Pub/sub | Slow consumers cause buffer growth | Queue limits, TTLs, drop-oldest policies, flow control, pull-based consumers, consumer-side lag alerts |
| Pub/sub | Lost or duplicate messages | Choose QoS or acknowledgments deliberately, use sequence numbers and idempotent handlers |
| Pub/sub | Stale retained or last-known values hide a dead publisher | LWT or heartbeat, timestamps and quality in payloads, staleness checks in consumers |
| Pub/sub | Message storms or topic explosion | Deadband and rate limits, topic design review, quotas |
| Pub/sub | Silent loss (nobody subscribed) | Subscription monitoring, birth/ready messages, health topics |
| Both | Lack of traceability | Propagate a correlation or trace ID (W3C Trace Context `traceparent` in HTTP headers or MQTT 5 User Properties) |

### Security

| Concern | Request/Response | Pub/Sub |
| --- | --- | --- |
| **Authentication** | Per connection (mTLS, tokens) | Per client connection to broker (mTLS, SASL, tokens) |
| **Authorization** | Per endpoint, method, and resource | Per topic filter for publish and subscribe, which requires careful ACL design |
| **Wildcard risk** | Not applicable | A broad subscription (`#`) can expose all data, so restrict by ACL |
| **Spoofing** | Server identity via TLS | A publisher can impersonate another unless topic ACLs bind clients to their own topics (for example `acme/plant1/line2/<client_id>/#`) |
| **Reply channel risk** | Not applicable | A malicious client may supply a response topic to redirect or flood a victim. Validate or restrict allowed response topics |
| **Payload confidentiality** | TLS end to end | TLS hops to the broker, and the broker sees plaintext unless payloads are encrypted end to end |
| **Integrity and provenance** | TLS, signed tokens | Sign payloads when subscribers must trust the original publisher rather than the broker |
| **Network segmentation** | Firewall rules per service | Place brokers in controlled zones and control conduits between OT and IT |

### Selection Guide

```mermaid
flowchart TD
    A["Interaction to design"] --> B{"Does the caller need a specific answer to a specific question?"}
    B -- Yes --> C{"Is the result needed now and the operation short?"}
    C -- Yes --> D["Request/response: REST, gRPC, OPC UA Call, CoAP"]
    C -- No --> E["Asynchronous request/response: command topic and reply topic, or job resource with status polling"]
    B -- No --> F{"Many consumers or unknown future consumers?"}
    F -- Yes --> G{"Must late joiners receive history?"}
    G -- Yes --> H["Pub/sub with retention or replay: Kafka, persistent sessions, DDS durability"]
    G -- No --> I["Pub/sub with retained last value or live-only delivery"]
    F -- No --> J{"Is the update rate high?"}
    J -- No --> K["Either works: prefer request/response polling for simplicity"]
    J -- Yes --> L["Pub/sub or streaming with deadband and rate limits"]
```

| Scenario | Preferred Pattern | Rationale |
| --- | --- | --- |
| Streaming sensor telemetry to many consumers | Pub/sub | Fan-out, decoupling, push on change |
| Reading a device's configuration or nameplate | Request/response | Specific, on-demand answer |
| Starting a machine program or recipe download | Request/response (or command with acknowledgment) | Needs explicit success or failure |
| Alarm and event distribution | Pub/sub | Unknown set of interested consumers, timely push |
| Long-running job (calibration, batch run) | Asynchronous RR: submit job, receive job ID, then subscribe to status or poll | Avoids holding a connection open |
| Dashboard live view | Pub/sub (MQTT over WebSockets, SSE) with initial state fetch | Push updates and a snapshot for the first render |
| Historian backfill and reprocessing | Log-based pub/sub (replay) or batch request | Needs history and replay |
| Work distribution among workers | Pub/sub with shared subscription or queue | Load balancing across competing consumers |
| Real-time control loop data | Fieldbus, TSN, or DDS with deterministic QoS | Determinism requirements exceed brokered messaging |
| Rare, low-rate administrative query | Request/response | Simplicity and direct feedback |

### Best Practices and Anti-Patterns

**Key Points**

- Design topic namespaces deliberately: hierarchical, stable, aligned with the asset model (for example enterprise, site, area, line, device, signal), with separate subtrees for telemetry, state, events, and commands.
- Include timestamp, quality, unit, and a sequence number or message ID in payloads, so consumers can detect staleness, loss, and duplicates.
- Use retained messages (or equivalent last-value caches) for state, and not for commands.
- Combine publish-on-change with a periodic heartbeat so consumers can tell "unchanged" from "publisher dead".
- Apply deadbands and rate limits at the source to keep pub/sub load below the polling crossover.
- Give every request a timeout, a correlation ID, and an idempotency strategy.
- Keep the poll loop on the device side to a single, scheduled client (a gateway).
- Avoid using pub/sub as a disguised synchronous RPC without timeouts and correlation.
- Avoid one-topic-per-message designs and unbounded wildcard subscriptions.
- Avoid assuming a successful `publish()` means any subscriber received or acted on the message.
- Avoid HTTP polling at high frequency from many clients against constrained devices.
- Test failure paths: broker failover, slow consumer, duplicate delivery, reconnect storms, and timeouts.

**Conclusion**

Request/response and publish/subscribe are complementary tools. Request/response gives direct, correlated, explicitly acknowledged interactions and natural backpressure, at the price of tighter coupling and per-caller load. Publish/subscribe gives decoupled, scalable one-to-many distribution of events and state, at the price of weaker feedback, a shared messaging dependency, and the need to design for delivery guarantees, staleness, and flow control. Industry 4.0 architectures typically assign pub/sub to telemetry, events, and state distribution, reserve request/response for queries and acknowledged commands, and bridge the two with gateways and request/reply conventions, while keeping safety and hard real-time functions in dedicated deterministic mechanisms.

**Related Topics**

- MQTT 5 Features: Shared Subscriptions, Session Expiry, and Flow Control
- AMQP Exchanges, Queues, and Routing Patterns
- DDS Quality-of-Service Policies and Discovery
- OPC UA PubSub and Subscription Tuning (Sampling, Publishing, Deadband)
- CoAP Observe and Constrained RESTful Environments
- gRPC Streaming and HTTP/2 Flow Control
- Sparkplug B Birth/Death Semantics and State Management
- Unified Namespace Topic Design
- Command and Control Reliability: Idempotency, Acknowledgment, and Expiry
- Backpressure, Rate Limiting, and Load Shedding
- Distributed Tracing Across Messaging Systems
- Time-Sensitive Networking and Deterministic Communication
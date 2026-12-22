## Communication Models: Master/Slave, Client/Server, Producer/Consumer, Publish/Subscribe


### Introduction

A **communication model** defines the roles that nodes play in an exchange, who initiates a transfer, how data is addressed and how many parties take part. It is distinct from the **media access method** (which decides who may use the physical medium at a given instant) and from the **physical layer** (which defines signaling). A single network can host several models at once. For example, an Ethernet network can carry Modbus/TCP client/server traffic, EtherNet/IP producer/consumer implicit messaging and MQTT publish/subscribe telemetry over the same cabling.

Industrial networks care about the communication model because it determines:

- **Determinism**: whether data arrives on a predictable schedule or only when requested.
- **Bandwidth efficiency**: whether a value is transmitted once for many receivers or once per receiver.
- **Coupling**: how much a sender must know about its receivers (address, availability, count).
- **Fault behavior**: what happens when the master, server or broker fails.
- **Scalability**: how traffic and configuration effort grow with node count $N$.

This reference covers four classic models: master/slave, client/server, producer/consumer and publish/subscribe. For each it gives the mechanism, message flow, timing and traffic models, industrial implementations, strengths and limitations.

### Classification of Communication Models

Models can be compared along three axes.

- **Initiation**: who starts a transfer. In request/response models the requester initiates. In data-distribution models the data source initiates.
- **Cardinality**: one-to-one (unicast), one-to-many (multicast/broadcast), or many-to-many.
- **Coupling**: how tightly sender and receiver depend on each other in identity, time and lifecycle.

```mermaid
flowchart LR
    CM["Communication Models"] --> RR["Request-driven"]
    CM --> DD["Data-distribution"]
    RR --> MS["Master/Slave - polled, one controlling node"]
    RR --> CS["Client/Server - on-demand services, many clients"]
    DD --> PC["Producer/Consumer - source-addressed multicast data"]
    DD --> PS["Publish/Subscribe - topic-based, often broker-mediated"]
```

| Model | Initiator | Typical cardinality | Coupling | Typical traffic pattern |
| --- | --- | --- | --- | --- |
| Master/Slave | Master | 1 master to N slaves, one at a time | Tight (master knows every slave) | Cyclic polling |
| Client/Server | Client | M clients to N servers | Moderate (client knows server address and service) | On-demand request/response |
| Producer/Consumer | Producer (or a connection trigger) | 1 producer to many consumers | Moderate (connection configured once) | Cyclic or change-of-state data |
| Publish/Subscribe | Publisher | Many publishers to many subscribers | Loose (topic-based) | Event-driven or periodic |

### Foundational Concepts

#### Roles and Message Patterns

Three message patterns underlie all four models.

- **Request/response**: one node sends a request and waits for a reply. Used for reads, writes and service invocations.
- **One-way push (notification)**: a node sends data without expecting a reply.
- **Multicast distribution**: one transmission is delivered to several receivers, either through network-level multicast/broadcast or through an intermediary that replicates the data.

#### Coupling Dimensions

Coupling is often analyzed in three dimensions.

| Dimension | Tightly coupled | Loosely coupled |
| --- | --- | --- |
| Space (identity) | Sender addresses each receiver explicitly | Sender knows only a topic or identifier |
| Time | Both sides must be active simultaneously | Receiver may join or consume later (with a broker or retained data) |
| Synchronization | Sender blocks waiting for a reply | Sender continues without waiting |

Master/slave and client/server are coupled in space and typically in synchronization. Publish/subscribe with a broker decouples all three dimensions to some degree.

#### Pull versus Push

- **Pull**: the consumer asks for data when it needs it. The data is always as fresh as the request, but bandwidth is spent on requests even when nothing changed.
- **Push**: the producer sends data when it is ready or when it changes. Bandwidth is saved for slowly changing data, but a late-joining receiver may lack the current value unless the system retains it.

Master/slave and client/server are pull models. Producer/consumer and publish/subscribe are push models.

#### Traffic Scaling

Let $N$ be the number of receivers of the same data item, and assume one update per cycle.

| Approach | Transmissions per update |
| --- | --- |
| Unicast request/response from $N$ clients | $2N$ messages (N requests plus N responses) |
| Multicast push (producer/consumer, UDP multicast) | $1$ message on the wire |
| Broker-based publish/subscribe | $1$ inbound to the broker plus $N$ outbound deliveries |

Multicast therefore scales best on the wire, while brokered pub/sub scales best in configuration and decoupling.

### Master/Slave Model

#### Principle

In the **master/slave** (primary/secondary) model, one node, the **master**, controls all communication on the segment. **Slaves** never transmit unsolicited. They respond only when addressed by the master. This model combines a communication pattern with a control hierarchy, so it is often used together with a polling access method.

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave 1
    participant S2 as Slave 2
    participant S3 as Slave 3
    M->>S1: Request - read inputs
    S1-->>M: Response - input data
    M->>S2: Request - write outputs
    S2-->>M: Response - acknowledge
    M->>S3: Broadcast - no reply expected
    Note over M: Cycle repeats at the configured cycle time
```

#### Characteristics

- **Single controlling node**: one master per bus or network segment (multi-master variants use a token to pass the master role).
- **Addressing**: each slave has a unique address (for example 1–247 in Modbus). A reserved address, such as Modbus address 0, is used for broadcast, and slaves do not reply to broadcasts.
- **Cyclic exchange**: the master repeats a polling cycle. Cycle time grows with the number of slaves and the data volume.
- **Slave simplicity**: slaves need only a small protocol implementation, with no arbitration or connection management. This keeps device cost low.
- **Master state**: the master maintains the slave list, timeouts, retries and diagnostics.

#### Cycle Time

For $N$ slaves polled sequentially:

$$T_{cycle} = \sum_{i=1}^{N} \left( T_{req,i} + T_{turn,i} + T_{resp,i} + T_{gap} \right)$$

Here $T_{req}$ and $T_{resp}$ are frame transmission times, $T_{turn}$ is the slave turnaround time and $T_{gap}$ is the inter-frame gap. Unresponsive slaves add timeout and retry time to $T_{cycle}$.

**Example**

Master polling 10 slaves at 115200 baud, with 11 bits per character, an 8-byte request, a 25-byte response, a 2 ms slave turnaround and a 3.5-character inter-frame gap:

```python
baud = 115200
bits_per_char = 11
t_char = bits_per_char / baud
req, resp = 8, 25
t_turn = 2e-3
t_gap = 3.5 * t_char

t_slave = (req + resp) * t_char + t_turn + t_gap
n = 10
print(f"per slave : {t_slave*1e3:.2f} ms")
print(f"cycle     : {n * t_slave * 1e3:.2f} ms")
```

**Output**

```plaintext
per slave : 6.15 ms
cycle     : 61.50 ms
```

#### Industrial Implementations

| Protocol | Master/slave characteristics |
| --- | --- |
| Modbus RTU/ASCII | One master, up to 247 slaves on RS-485, frames delimited by silent intervals (RTU) or colons and line feed (ASCII) |
| PROFIBUS-DP | A master (class 1) cyclically exchanges I/O data with slaves. Several masters share the bus through a token (see below). |
| AS-Interface | Single master polls up to 31 or 62 slaves cyclically over a two-wire cable |
| HART | A primary and secondary master address a field device over the 4–20 mA loop |
| IO-Link | A master port communicates point-to-point with one device |
| EtherCAT | A single master sends frames that pass through all slaves, which process data on the fly |
| CANopen NMT | A network management master controls the state of slave nodes, while data exchange itself uses producer/consumer PDOs |

[Note] Terminology is changing. Newer specifications and documents increasingly use terms such as controller/device, primary/secondary or manager/subordinate in place of master/slave, but the model itself is unchanged.

#### Multi-Master Variants

When more than one node needs to initiate transfers, the master role is shared:

- **Token passing among masters** (PROFIBUS, BACnet MS/TP): only the token holder acts as master, then passes the token on.
- **Master arbitration** (some multi-master RS-485 designs): masters negotiate bus access, which adds complexity and risk of collisions.
- **Redundant masters**: a standby master monitors the active one and takes over on failure (hot or warm standby).

#### Strengths and Weaknesses

- **Strengths**: simple slave implementation, collision-free access, easy cycle-time calculation, central diagnostics, and low device cost.
- **Weaknesses**: the master is a single point of failure, slaves cannot report urgent events immediately, polling bandwidth is wasted on idle slaves, and latency scales with $N$.

### Client/Server Model

#### Principle

In the **client/server** model, a **server** exposes data and services. A **client** connects to it and sends requests, and the server returns responses. Unlike master/slave, a server can serve **many clients** at once, and a single device can act as both client and server for different services. Communication is typically session-based, using TCP or a transaction identifier over UDP.

```mermaid
sequenceDiagram
    participant C1 as Client 1 - HMI
    participant C2 as Client 2 - SCADA
    participant S as Server - PLC
    C1->>S: Connect
    C1->>S: Read request - holding registers
    S-->>C1: Response - register values
    C2->>S: Write request - setpoint
    S-->>C2: Response - confirmation
    C1->>S: Read request
    S-->>C1: Exception response - illegal address
```

#### Characteristics

- **Many-to-many topology**: multiple clients can access multiple servers over a routed network.
- **Explicit addressing**: the client needs the server's network address (IP and port) and knowledge of the data layout (register map, node IDs, object model).
- **Transaction semantics**: every request has a matching response, which can report success, data or a defined error (exception).
- **Service-oriented**: servers expose operations such as read, write, browse, subscribe or call method.
- **Stateless or stateful**: Modbus is essentially stateless per request, whereas OPC UA keeps sessions with security context and subscriptions.

#### Industrial Implementations

| Protocol | Client/server characteristics |
| --- | --- |
| Modbus/TCP | Client sends an MBAP header (transaction ID, protocol ID, length, unit ID) plus a PDU to port 502. Server replies with matching transaction ID. |
| OPC UA (client/server mode) | Sessions, secure channels, browse, read, write, method calls, and monitored-item subscriptions |
| EtherNet/IP explicit messaging | Request/response over TCP port 44818 for configuration and diagnostics |
| PROFINET acyclic services (RPC) | Record data read/write for parameters and diagnostics |
| HTTP/REST on devices | Web servers on PLCs and gateways, JSON or XML resources |
| S7 communication, MMS (IEC 61850) | Vendor and domain-specific client/server services |
| SNMP | Manager (client) queries agents (servers) for management information |

#### Modbus/TCP Frame Example

The MBAP header is 7 bytes, followed by the function code and its data.

| Field | Size | Example value | Meaning |
| --- | --- | --- | --- |
| Transaction ID | 2 bytes | `0x0001` | Matches response to request |
| Protocol ID | 2 bytes | `0x0000` | Always 0 for Modbus |
| Length | 2 bytes | `0x0006` | Number of following bytes |
| Unit ID | 1 byte | `0x01` | Target device behind a gateway |
| Function code | 1 byte | `0x03` | Read holding registers |
| Start address | 2 bytes | `0x006B` | First register |
| Quantity | 2 bytes | `0x0003` | Number of registers |

Raw request: `00 01 00 00 00 06 01 03 00 6B 00 03`

**Example**

A minimal Modbus/TCP client written with raw sockets:

```python
import socket
import struct

def read_holding(host, unit, start, qty, port=502, tid=1):
    pdu = struct.pack(">BHH", 0x03, start, qty)
    mbap = struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit)
    with socket.create_connection((host, port), timeout=2) as s:
        s.sendall(mbap + pdu)
        hdr = s.recv(7)
        _, _, length, _ = struct.unpack(">HHHB", hdr)
        body = s.recv(length - 1)
    func = body[0]
    if func & 0x80:
        raise RuntimeError(f"Modbus exception code {body[1]}")
    count = body[1]
    return struct.unpack(f">{count // 2}H", body[2:2 + count])

# values = read_holding("192.168.1.10", unit=1, start=107, qty=3)
```

This simplified client assumes complete reads from `recv`. A production implementation should loop until the expected number of bytes arrives, because TCP is a stream and may split messages.

#### Polling versus Subscription

A client can obtain updates in two ways:

- **Polling**: repeated read requests. Simple, but traffic is proportional to polling rate and number of clients.
- **Subscription (where supported)**: the client creates a subscription and the server sends notifications when monitored values change or on a publishing interval. OPC UA does this with monitored items and publish requests, which keeps the model client/server while avoiding wasteful polling.

#### Strengths and Weaknesses

- **Strengths**: flexible many-to-many access, rich services and error reporting, works across routed IP networks, and is well supported by standard stacks and tools.
- **Weaknesses**: per-client load on the server grows with the number of clients, request/response latency depends on round-trip time, clients must know server addresses and data maps, and there are no inherent timing guarantees (without a real-time transport underneath).

### Producer/Consumer Model

#### Principle

In the **producer/consumer** model, a **producer** sends data identified by a **data identifier** instead of a destination address, and any number of **consumers** that are configured to accept that identifier receive it. The data is transmitted **once**, regardless of how many consumers there are. The model is therefore efficient for control data that several devices need at once, such as a drive speed reference that a PLC, a monitoring node and a safety controller all use.

```mermaid
flowchart LR
    P["Producer - sensor node"] -->|"Data ID 0x180 - one transmission"| B["Network medium or multicast group"]
    B --> C1["Consumer 1 - controller"]
    B --> C2["Consumer 2 - drive"]
    B --> C3["Consumer 3 - data logger"]
```

#### Characteristics

- **Identifier-based distribution**: data is tagged with an ID (CAN identifier, connection ID, multicast address, tag name).
- **One transmission, many receivers**: the producer does not know how many consumers exist.
- **Time-based or event-based production**: cyclic, change-of-state or triggered by a consumer's request, depending on the configured production trigger.
- **Connection-oriented setup**: consumers and producers typically agree on a connection (data size, rate, trigger) before data flows.
- **Freshness over reliability**: cyclic data is usually sent without retransmission, because a newer value arrives soon. A lost value is replaced by the next update.
- **Timeout supervision**: consumers monitor update arrival. If the connection times out, outputs move to a defined safe state.

#### Industrial Implementations

| Protocol | Producer/consumer characteristics |
| --- | --- |
| CAN / CANopen PDOs | Identifier-based broadcast. A node produces a PDO, and any node configured with that COB-ID consumes it. Triggers include event, timer, SYNC-based and remote request. |
| EtherNet/IP (CIP) implicit I/O | UDP port 2222 with multicast or unicast, connection with RPI (requested packet interval), and a connection timeout multiplier |
| DeviceNet (CIP) | CAN-based producer/consumer with connection sets |
| Foundation Fieldbus H1 | Publisher/subscriber data between function blocks, scheduled by the Link Active Scheduler (LAS) |
| ControlNet | Scheduled producer/consumer data in the Network Update Time cycle |
| PROFINET RT (cyclic IO) | Provider/consumer relationships with cyclic Ethernet frames |
| Logix tag produce/consume | Controllers share named tags over EtherNet/IP |

[Note] Different vendors use different names for the same concept. Foundation Fieldbus calls it publisher/subscriber and PROFINET calls it provider/consumer, but all share the identifier-based, one-to-many characteristic described here.

#### EtherNet/IP Implicit Connection Timing

An implicit I/O connection is configured with:

- **RPI (Requested Packet Interval)**: how often each side produces data.
- **Connection timeout**: $T_{timeout} = RPI \times 2^{(multiplier)+2}$ in CIP terms (multiplier values of 0–7 give factors 4, 8, 16, 32, 64, 128, 256, 512 of the RPI). If no packet arrives within this time, the consumer closes the connection and applies fault actions.

For example, with an RPI of 10 ms and a multiplier giving a factor of 4, the consumer allows 40 ms without a packet. That tolerates three consecutive lost packets before the timeout.

#### CAN PDO Example

On CANopen, a PDO mapping assigns process variables to the data bytes of a CAN frame:

| Element | Example |
| --- | --- |
| COB-ID (TPDO1 of node 5) | `0x185` (0x180 + node ID) |
| Data length | 4 bytes |
| Mapped objects | Statusword (2 bytes, object 0x6041), actual velocity low word (2 bytes) |
| Transmission type | Event-driven with 100 ms event timer |
| Consumers | PLC RPDO and logger RPDO both configured to receive `0x185` |

The producing node transmits one frame. Every consumer whose acceptance filter matches `0x185` receives it, and the bus carries a single frame.

#### Multicast Considerations on Ethernet

Implicit I/O often uses IP multicast. A few details determine network behavior:

- **IGMP snooping**: without it, switches flood multicast to all ports, which can overload low-bandwidth nodes. With it, switches forward multicast only to subscribed ports.
- **IGMP querier**: an active querier must exist on the segment, otherwise snooping entries age out and multicast stops reaching consumers.
- **TTL**: multicast TTL values determine whether packets cross routers. Some stacks default to a TTL of 1, which confines traffic to the local subnet.
- Unicast is usually preferred for one-to-one connections to avoid flooding.

#### Strengths and Weaknesses

- **Strengths**: bandwidth-efficient for one-to-many data, low latency, no per-consumer request traffic, natural fit for cyclic control data, and producers are unaware of consumer count.
- **Weaknesses**: connection configuration effort, cyclic data wastes bandwidth when values rarely change (unless change-of-state is used), unreliable delivery by design for cyclic data, and multicast requires careful network setup.

### Publish/Subscribe Model

#### Principle

In **publish/subscribe** (pub/sub), **publishers** emit messages on a named **topic** (or content category), and **subscribers** register interest in topics. An intermediary called a **broker** often receives published messages and forwards them to matching subscribers. Publishers and subscribers do not know each other. They share only the topic naming scheme and the payload format.

```mermaid
flowchart LR
    P1["Publisher - PLC line 1"] -->|"publish plant1/line1/temp"| B["Broker"]
    P2["Publisher - Gateway"] -->|"publish plant1/line2/temp"| B
    B -->|"deliver plant1/line1/temp"| S1["Subscriber - SCADA"]
    B -->|"deliver plant1/+/temp"| S2["Subscriber - Historian"]
    B -->|"deliver plant1/#"| S3["Subscriber - Cloud gateway"]
```

#### Characteristics

- **Topic-based filtering**: subscribers use topic names or wildcard patterns to select messages.
- **Space decoupling**: publishers and subscribers need no addresses of each other.
- **Time decoupling (broker-based)**: a broker can retain the last message per topic and queue messages for offline subscribers with persistent sessions.
- **Synchronization decoupling**: publishing does not block waiting for subscribers.
- **Many-to-many**: any number of publishers and subscribers can use the same topics.

#### Variants

| Variant | Mechanism | Example |
| --- | --- | --- |
| Broker-based, topic-based | Central or clustered broker routes messages by topic string | MQTT, AMQP topic exchange |
| Brokerless | Publishers send directly to subscribers, typically through multicast | OPC UA PubSub over UDP, DDS |
| Data-centric | Typed data spaces with QoS policies and discovery | DDS (Data Distribution Service) |
| Content-based | Subscribers filter on message content, not only topic | Some enterprise message systems |

#### MQTT in Detail

**MQTT** (OASIS standard, versions 3.1.1 and 5.0) is the most widely used pub/sub protocol in industrial IoT. It runs over TCP (port 1883, or 8883 with TLS) and uses a small binary header.

**Topic structure**: hierarchical strings separated by `/`, for example `plant1/line2/press3/temperature`. Wildcards in subscriptions:

| Wildcard | Meaning | Example filter | Matches |
| --- | --- | --- | --- |
| `+` | Exactly one level | `plant1/+/press3/temperature` | `plant1/line2/press3/temperature` |
| `#` | Any number of remaining levels (must be last) | `plant1/#` | All topics under `plant1/` |

**Quality of Service levels**:

| QoS | Name | Delivery guarantee | Handshake |
| --- | --- | --- | --- |
| 0 | At most once | May be lost, never duplicated | None (fire and forget) |
| 1 | At least once | Delivered, possible duplicates | PUBLISH then PUBACK |
| 2 | Exactly once | Delivered once | PUBLISH, PUBREC, PUBREL, PUBCOMP |

The effective QoS for a subscriber is the lower of the publisher's QoS and the subscription's QoS.

**Other MQTT features**:

- **Retained messages**: the broker stores the last retained message per topic and delivers it immediately to new subscribers, so a late joiner gets the current value.
- **Last Will and Testament (LWT)**: a message the broker publishes on behalf of a client that disconnects ungracefully, used to signal device failure.
- **Persistent sessions** (clean session flag false in 3.1.1, session expiry in 5.0): the broker keeps subscriptions and queued QoS 1/2 messages for an offline client.
- **Keep-alive**: the client sends periodic PINGREQ packets so the broker detects dead connections.

**Example**

Publish and subscribe with the Eclipse Paho Python client (version 2.x callback API):

```python
import json
import paho.mqtt.client as mqtt

BROKER = "broker.example.local"

def on_message(client, userdata, msg):
    data = json.loads(msg.payload)
    print(f"{msg.topic}: {data}")

# Subscriber
sub = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="historian")
sub.on_message = on_message
sub.connect(BROKER, 1883, keepalive=30)
sub.subscribe("plant1/+/press3/temperature", qos=1)
sub.loop_start()

# Publisher with Last Will
pub = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="press3-gw")
pub.will_set("plant1/line2/press3/status", "offline", qos=1, retain=True)
pub.connect(BROKER, 1883, keepalive=30)
pub.loop_start()
pub.publish("plant1/line2/press3/status", "online", qos=1, retain=True)
pub.publish("plant1/line2/press3/temperature",
            json.dumps({"value": 72.4, "unit": "C"}), qos=1)
```

API details differ between Paho versions, so verify the constructor and callback signatures against the installed release.

#### Sparkplug B (MQTT for Industrial Use)

**Sparkplug** (Eclipse Foundation specification, payload encoding based on Protocol Buffers) standardizes the topic namespace, payload structure and state management on top of MQTT for industrial use. Topic structure:

`spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]`

Message types include NBIRTH/DBIRTH (publish the full set of metrics when a node or device comes online), NDATA/DDATA (report changes), NDEATH/DDEATH (signal loss) and NCMD/DCMD (commands to the edge). The birth/death certificate mechanism with LWT provides explicit state awareness, which plain MQTT does not.

#### OPC UA PubSub

OPC UA Part 14 defines a publish/subscribe mode for OPC UA, separate from its client/server mode. Key points:

- **Publishers** send **DataSetMessages** grouped into NetworkMessages, which are defined by a **PublishedDataSet** and a **WriterGroup**. **Subscribers** use a **ReaderGroup** with **DataSetReaders** to receive them.
- Two transport families exist: **broker-based** (MQTT, AMQP) and **brokerless** (UDP multicast, or Ethernet layer 2 with the UADP encoding).
- Encodings: UADP (compact binary) and JSON.
- When combined with **TSN**, OPC UA PubSub over layer 2 aims at deterministic, real-time delivery, which is the direction of the OPC Foundation's Field Level Communications initiative. [Inference] Practical deployments depend on vendor support and TSN-capable infrastructure.

#### DDS (Data Distribution Service)

DDS (OMG standard) is data-centric, brokerless pub/sub using the RTPS wire protocol over UDP. Its distinguishing features are:

- **Automatic discovery** of publishers and subscribers (no central broker).
- **Typed topics** defined in IDL.
- **Rich QoS policies**: reliability, durability, deadline, latency budget, liveliness, history depth, ownership and time-based filter.
- **Typical use**: robotics (ROS 2), defense, autonomous systems, medical and some industrial automation.

#### Delivery Semantics and Ordering

Pub/sub systems offer different guarantees, and the system designer must check each:

- **Delivery**: at most once, at least once or exactly once. Stronger guarantees cost latency and state.
- **Ordering**: messages on the same topic from one publisher are usually ordered, but ordering across topics or publishers is generally not guaranteed.
- **Idempotency**: with at-least-once delivery, subscribers must handle duplicates safely, for example by using sequence numbers or timestamps.

#### Broker Architecture and Scaling

- **Single broker**: simple, but a single point of failure and a throughput bottleneck.
- **Clustered brokers**: share load and provide high availability. Commercial and open-source brokers (EMQX, HiveMQ, VerneMQ, Mosquitto with bridging) offer clustering or bridging with different consistency tradeoffs.
- **Edge brokers and bridges**: a local broker at the plant collects data and forwards a filtered subset to a cloud broker, so local operation continues during WAN outages.
- **Broker throughput** depends on payload size, QoS, number of subscriptions and hardware, so figures should be benchmarked in the target environment. [Unverified] Published benchmark numbers vary widely between vendors and test conditions.

#### Strengths and Weaknesses

- **Strengths**: loose coupling, easy addition of publishers and subscribers without reconfiguration, scalable many-to-many distribution, efficient for report-by-exception data, and a good fit for IT/OT and cloud integration.
- **Weaknesses**: the broker is a potential bottleneck and failure point, latency is variable (unless using brokerless/TSN-based transports), no built-in request/response semantics (MQTT 5.0 adds response topic and correlation data for it), topic design requires discipline, and security and access control need careful configuration.

### Comparative Analysis

| Aspect | Master/Slave | Client/Server | Producer/Consumer | Publish/Subscribe |
| --- | --- | --- | --- | --- |
| Data flow | Pull (master polls) | Pull (client requests) | Push (producer sends) | Push (publisher sends) |
| Who initiates | Master only | Client | Producer | Publisher |
| Addressing | Slave address | Server address and service | Data identifier or connection | Topic |
| Receivers per transmission | One | One | Many | Many (via broker or multicast) |
| Coupling | Tight | Moderate | Moderate | Loose |
| Determinism | High (bounded cycle) | Low unless real-time transport | High for scheduled cyclic data | Variable, depends on transport |
| Central dependency | Master | None (servers independent) | None (or scheduler such as LAS) | Broker (if broker-based) |
| Unsolicited data from device | No | Only with subscription feature | Yes | Yes |
| Best for | Simple serial fieldbus I/O | Configuration, diagnostics, SCADA reads | Cyclic control data, multi-receiver I/O | Telemetry, IIoT, event distribution |
| Typical examples | Modbus RTU, AS-i, PROFIBUS-DP | Modbus/TCP, OPC UA, HTTP | CAN PDO, EtherNet/IP I/O | MQTT, OPC UA PubSub, DDS |

#### Latency and Traffic Comparison

For reading one value every cycle by $N$ consumers:

| Model | Messages per cycle | Notes |
| --- | --- | --- |
| Client/server polling | $2N$ | Server handles $N$ requests per cycle |
| Master/slave | $2$ per slave | The master carries all polling load |
| Producer/consumer (multicast) | $1$ | Consumers need not send requests |
| Pub/sub via broker | $1 + N$ | Broker replicates to subscribers, publisher sends once |

**Example**

```python
def messages_per_cycle(n):
    return {
        "client/server polling": 2 * n,
        "producer/consumer (multicast)": 1,
        "pub/sub via broker": 1 + n,
    }

for n in (1, 5, 20):
    print(n, messages_per_cycle(n))
```

**Output**

```plaintext
1 {'client/server polling': 2, 'producer/consumer (multicast)': 1, 'pub/sub via broker': 2}
5 {'client/server polling': 10, 'producer/consumer (multicast)': 1, 'pub/sub via broker': 6}
20 {'client/server polling': 40, 'producer/consumer (multicast)': 1, 'pub/sub via broker': 21}
```

### Combining Models in Practice

Real industrial systems layer these models, because each solves a different problem.

| System | Model usage |
| --- | --- |
| EtherNet/IP | Producer/consumer for implicit cyclic I/O (UDP), client/server for explicit messaging (TCP) |
| CANopen | Producer/consumer for PDOs, client/server for SDOs (parameter access), master/slave for NMT |
| PROFINET | Provider/consumer cyclic RT data, client/server-style acyclic record access |
| OPC UA | Client/server for browsing, reading and method calls, PubSub for scalable data distribution |
| PROFIBUS | Token passing among masters, master/slave polling of slaves |
| Typical IIoT stack | Master/slave or producer/consumer at field level, OPC UA client/server at control level, MQTT pub/sub from edge gateway to cloud |

```mermaid
flowchart TB
    subgraph Field["Field level"]
        D1["Sensor"] -->|"Master/Slave polling"| PLC["PLC"]
        D2["Drive"] -->|"Producer/Consumer cyclic I/O"| PLC
    end
    subgraph Control["Control level"]
        PLC -->|"Client/Server - OPC UA"| SCADA["SCADA / HMI"]
    end
    subgraph Enterprise["Enterprise and cloud"]
        PLC -->|"Edge gateway publishes"| BRK["MQTT Broker"]
        BRK -->|"Subscribe"| CLOUD["Cloud analytics"]
        BRK -->|"Subscribe"| HIST["Historian"]
    end
```

### Selection Guidelines

| Requirement | Suitable model | Reasoning |
| --- | --- | --- |
| Low-cost multidrop serial I/O with simple devices | Master/slave | Minimal slave logic, predictable cycle |
| Reading parameters, configuring and diagnosing devices | Client/server | Request/response with error handling |
| Cyclic control data shared by several controllers | Producer/consumer | One transmission, many receivers, bounded latency |
| Telemetry from many devices to many applications | Publish/subscribe | Loose coupling, easy scaling |
| Cloud or enterprise integration over WAN | Publish/subscribe (MQTT) | Outbound-only connections, tolerant of unreliable links |
| Deterministic motion control | Producer/consumer or master/slave over TDMA transport | Bounded and synchronized cycles |
| Late-joining consumers needing the current state | Pub/sub with retained messages or client/server read | Current value available on demand |

### Security Considerations

- **Master/slave serial protocols** (Modbus RTU) have no authentication or encryption. Physical access to the bus equals full control.
- **Modbus/TCP** has no built-in security. Secure variants (Modbus/TCP Security with TLS) exist but are not widely deployed. Use network segmentation, firewalls and VPNs.
- **OPC UA** includes application authentication with certificates, user authentication, message signing and encryption through security policies.
- **EtherNet/IP** has CIP Security (TLS and DTLS-based) as an option. Standard deployments rely on network segmentation.
- **MQTT** supports TLS for transport security, username/password or client certificates for authentication, and broker-side topic access control lists. Weak broker configuration (anonymous access, no ACLs) is a common vulnerability.
- **Multicast producer/consumer** traffic is hard to authenticate, so isolate it in dedicated VLANs.

### Common Pitfalls

- Polling too many registers too fast from too many clients, exhausting the server's connection or processing capacity.
- Leaving timeouts and retries too long in master/slave systems, so one dead slave stalls the cycle.
- Enabling multicast without IGMP snooping and a querier, causing flooding or intermittent loss of consumer data.
- Setting an RPI shorter than the controller or device can sustain, causing connection timeouts.
- Assuming MQTT QoS 2 gives end-to-end exactly-once processing, whereas it only covers delivery between each client and the broker.
- Using wildcards such as `#` at the root level in production and overloading subscribers.
- Poor topic design (inconsistent naming, payload formats, no versioning) that makes systems hard to maintain.
- Running a single broker with no persistence or redundancy for critical data.
- Treating pub/sub latency as deterministic without a real-time transport underneath.
- Mixing byte order and data types between producers and consumers (for example 16-bit register order for 32-bit values in Modbus).

**Key Points**

- A communication model defines roles, initiation and cardinality, and is independent of the media access method.
- **Master/slave**: one master initiates all exchanges, slaves only respond. Simple, deterministic and collision-free, but the master is a single point of failure and latency scales with slave count.
- **Client/server**: clients request, servers respond, many clients can access many servers. Suitable for configuration, diagnostics and on-demand data, with traffic growing with client count.
- **Producer/consumer**: data is distributed by identifier to any number of consumers in one transmission. Efficient for cyclic control data, with connection timeouts providing supervision.
- **Publish/subscribe**: publishers and subscribers are decoupled by topics, usually through a broker. It scales well for telemetry and IIoT, but latency depends on the transport and the broker is a potential bottleneck.
- Real systems combine several models, for example EtherNet/IP uses producer/consumer for I/O and client/server for configuration.
- Always verify delivery guarantees, timing behavior and security options for the specific protocol and product in use, because implementations vary.

**Conclusion**

The four communication models answer different questions. Master/slave and client/server pull data on request, with master/slave favoring simple deterministic polling and client/server favoring flexible on-demand services. Producer/consumer and publish/subscribe push data to many receivers, with producer/consumer suited to scheduled control traffic and publish/subscribe suited to loosely coupled, scalable data distribution. Selecting a model means matching the required determinism, number of receivers, coupling, fault tolerance and integration scope to the model's strengths, and layering models where different parts of the system have different needs.

**Related Topics**

- Modbus RTU, ASCII and TCP framing and function codes
- CANopen PDO and SDO communication
- EtherNet/IP and CIP connection management
- PROFINET RT and IRT provider/consumer relationships
- OPC UA information model, services and security
- OPC UA PubSub, UADP encoding and TSN integration
- MQTT 5.0 features: shared subscriptions, response topics, session expiry
- Sparkplug B topic namespace and state management
- DDS QoS policies and RTPS discovery
- IGMP snooping, multicast routing and network design for implicit I/O
- Time-Sensitive Networking for deterministic data distribution
- Message brokers and clustering: high availability and bridging
- IT/OT convergence architectures and edge gateways
- Industrial network security: IEC 62443 zones and conduits
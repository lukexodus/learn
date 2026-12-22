## Publish Subscribe and Data-Centric Architectures


### Overview

Cyber-Physical Systems (CPS) and Industry 4.0 deployments consist of many distributed producers (sensors, PLCs, robots, edge gateways) and consumers (controllers, HMIs, analytics, historians). How these participants exchange information determines scalability, flexibility, and real-time behavior.

- **Publish-Subscribe (Pub/Sub)**: A messaging pattern in which **publishers** emit messages classified by topic (or content) without knowing who receives them, and **subscribers** declare interest without knowing who produces them. Communication is decoupled.
- **Data-Centric Architecture**: An architecture in which the **shared data model** (typed data, its lifecycle, and its quality-of-service) is the primary abstraction, rather than the applications, endpoints, or message formats. Applications read and write to a logical **global data space**; the middleware manages distribution, caching, and delivery.

Pub/Sub is the *mechanism*; data-centricity is a *design philosophy* that builds on it by making the data model, keys, instances, and QoS first-class citizens. The Object Management Group (OMG) Data Distribution Service (DDS) is the canonical data-centric pub/sub standard. MQTT and OPC UA Pub/Sub are widely used pub/sub technologies, with different degrees of data-centricity.

**Key Points**

- Pub/Sub decouples producers and consumers in **space** (no need to know each other's address), **time** (optional persistence/late joiners), and **synchronization** (asynchronous delivery).
- Data-centric middleware adds **typed data, keyed instances, content filtering, and QoS contracts**.
- Choice of technology (MQTT, DDS, OPC UA Pub/Sub, Kafka, AMQP) depends on determinism, topology (brokered vs. brokerless), and resource constraints.
- These architectures contrast with **client/server (request/response)** and **point-to-point** designs, which couple participants tightly.

---

### Core Concepts

#### Decoupling Dimensions

| Dimension | Meaning | Benefit in CPS |
| --- | --- | --- |
| **Space decoupling** | Parties do not hold references to each other | Add/remove machines without reconfiguring peers |
| **Time decoupling** | Parties need not be active simultaneously | Late-joining HMI receives last known state |
| **Synchronization decoupling** | Publishing and receiving do not block each other | Sensor loop is not stalled by slow consumers |

#### Subscription Models

| Model | Selection Criterion | Example |
| --- | --- | --- |
| **Topic-based** | Named channel (hierarchical strings) | `plant1/line3/motor7/temperature` |
| **Content-based** | Predicate on message payload/attributes | `temperature > 90 AND line = 3` |
| **Type-based** | Data type of the message | Subscribe to all `MotorStatus` samples |
| **Header/attribute-based** | Metadata fields | Priority, source ID |

#### Architectural Roles

- **Publisher**: Produces samples/messages.
- **Subscriber**: Consumes samples/messages.
- **Broker (optional)**: Intermediary that routes, stores, and filters messages (MQTT, AMQP, Kafka). Brokerless designs (DDS, ZeroMQ, OPC UA Pub/Sub over UDP multicast) use peer-to-peer discovery and delivery.
- **Global data space**: The logical shared store in a data-centric system, in which "topics" are typed and keyed data collections.

#### Message vs. State Semantics

- **Event/message semantics**: Each message is a discrete occurrence that must not be lost (e.g., "alarm raised").
- **State semantics**: Each sample updates the latest value of an entity; older samples become obsolete (e.g., "current pressure").

Data-centric systems explicitly model this through **keys and instances**: a topic `RobotPose` keyed by `robot_id` has one logical instance per robot, and history/QoS policies define how many past samples are retained.

---

### Publish-Subscribe Patterns

#### Brokered Topology

```mermaid
flowchart LR
    P1[Temperature Sensor] -->|publish plant1/line3/temp| B((Broker))
    P2[Vibration Sensor] -->|publish plant1/line3/vib| B
    B -->|deliver| S1[Controller]
    B -->|deliver| S2[Historian]
    B -->|deliver| S3[Dashboard]
```

**Characteristics**: Central routing point, simple client logic, easy firewall traversal, but the broker is a potential bottleneck and single point of failure unless clustered. Added latency from an extra hop.

#### Brokerless (Peer-to-Peer) Topology

```mermaid
flowchart LR
    P1[Publisher A] <-->|Discovery + Data| S1[Subscriber X]
    P1 <-->|Discovery + Data| S2[Subscriber Y]
    P2[Publisher B] <-->|Discovery + Data| S1
    P2 <-->|Discovery + Data| S2
```

**Characteristics**: Lower latency (direct delivery, often via UDP multicast or shared memory), no single point of failure, but requires a discovery protocol and more careful network configuration.

#### Common Enterprise Patterns

| Pattern | Description | CPS Use |
| --- | --- | --- |
| **Fan-out** | One publisher, many subscribers | Broadcasting setpoints or time |
| **Fan-in / Aggregation** | Many publishers, one subscriber | Edge gateway collecting machine telemetry |
| **Last Value Cache (LVC)** | Broker/middleware retains the latest sample per topic | New subscriber gets current state immediately |
| **Request/Reply over Pub/Sub** | Correlation IDs on paired topics | Remote configuration commands |
| **Event Sourcing** | Immutable log of events | Audit, replay, digital twin reconstruction |
| **Bridge / Router** | Connects domains or protocols | Shop-floor DDS domain to cloud MQTT |

---

### MQTT

MQTT is a lightweight, broker-based, topic-based pub/sub protocol running over TCP (commonly), widely used in IIoT.

#### Topic Structure and Wildcards

- Levels separated by `/`.
- `+` matches a single level; `#` matches all remaining levels (must be last).

```text
plant1/line3/motor7/temperature
plant1/+/motor7/temperature      # any line, motor 7 temperature
plant1/line3/#                   # everything under line 3
```

#### Quality of Service

| QoS | Guarantee | Typical Use |
| --- | --- | --- |
| 0 | At most once (fire and forget) | High-rate telemetry where loss is tolerable |
| 1 | At least once (duplicates possible) | Commands, alarms with idempotent handling |
| 2 | Exactly once (four-part handshake) | Billing/counting where duplication is unacceptable |

#### Other Key Features

- **Retained messages**: Broker stores the last message per topic and delivers it to new subscribers (a form of last value cache).
- **Last Will and Testament (LWT)**: Broker publishes a predefined message if a client disconnects ungracefully; used for presence/health.
- **Persistent sessions**: Broker queues messages for offline clients (QoS 1/2).
- **MQTT 5.0 additions**: User properties, shared subscriptions, message expiry, reason codes, topic aliases, request/response correlation fields.
- **Sparkplug B**: An Eclipse specification defining a topic namespace, payload encoding (Protobuf), and state management (birth/death certificates) for industrial MQTT.

#### Example: MQTT Publisher and Subscriber (Python, paho-mqtt)

```python
# pip install paho-mqtt
import json
import time
import paho.mqtt.client as mqtt

BROKER = "localhost"
TOPIC = "plant1/line3/motor7/temperature"

# ---------------- Subscriber ----------------
def on_connect(client, userdata, flags, reason_code, properties=None):
    print(f"Subscriber connected: {reason_code}")
    client.subscribe("plant1/line3/#", qos=1)

def on_message(client, userdata, msg):
    payload = json.loads(msg.payload.decode())
    print(f"[{msg.topic}] {payload}")

sub = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="historian")
sub.on_connect = on_connect
sub.on_message = on_message
sub.connect(BROKER, 1883)
sub.loop_start()

# ---------------- Publisher ----------------
pub = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="motor7-sensor")
pub.will_set("plant1/line3/motor7/status", payload="offline", qos=1, retain=True)
pub.connect(BROKER, 1883)
pub.loop_start()
pub.publish("plant1/line3/motor7/status", "online", qos=1, retain=True)

for i in range(3):
    sample = {"ts": time.time(), "value": 70.0 + i, "unit": "C"}
    pub.publish(TOPIC, json.dumps(sample), qos=1)
    time.sleep(1)

pub.loop_stop(); sub.loop_stop()
```

**Output**

```text
Subscriber connected: Success
[plant1/line3/motor7/status] online
[plant1/line3/motor7/temperature] {'ts': 1730000000.1, 'value': 70.0, 'unit': 'C'}
[plant1/line3/motor7/temperature] {'ts': 1730000001.1, 'value': 71.0, 'unit': 'C'}
[plant1/line3/motor7/temperature] {'ts': 1730000002.1, 'value': 72.0, 'unit': 'C'}
```

(Timestamps and ordering of the retained status message are illustrative; the client API version and behavior may vary with the paho-mqtt release.)

---

### Data Distribution Service (DDS)

DDS (OMG standard) is a **data-centric, brokerless pub/sub** middleware designed for real-time, mission-critical systems. Its wire protocol is **RTPS (Real-Time Publish-Subscribe)**, which provides interoperability between vendors.

#### DDS Entity Model

| Entity | Role |
| --- | --- |
| **DomainParticipant** | Entry point to a DDS **domain** (isolated logical network identified by a domain ID) |
| **Topic** | Named, typed data channel (name + type + QoS) |
| **Publisher / Subscriber** | Group DataWriters/DataReaders and share QoS such as partitions |
| **DataWriter** | Writes typed samples to a topic |
| **DataReader** | Receives typed samples from a topic |
| **ContentFilteredTopic** | Reader-side (or writer-side, implementation-dependent) filtering by expression |

```mermaid
flowchart TB
    subgraph Domain[DDS Domain ID 0 - Global Data Space]
        subgraph PA[Participant A]
            DW1[DataWriter RobotPose]
        end
        subgraph PB[Participant B]
            DR1[DataReader RobotPose]
            DR2[DataReader RobotPose - filtered]
        end
        subgraph PC[Participant C]
            DW2[DataWriter Alarm]
            DR3[DataReader Alarm]
        end
    end
    DW1 --> DR1
    DW1 --> DR2
    DW2 --> DR3
```

#### Data Model: Types, Keys, Instances

Types are defined using IDL (Interface Definition Language) or XTypes:

```idl
module Factory {
    struct MachineState {
        @key string machine_id;      // key => one instance per machine
        double  temperature;
        double  spindle_rpm;
        boolean fault;
        long long timestamp_ns;
    };
};
```

- The **key** partitions a topic into **instances**; each instance has its own lifecycle (alive, disposed, no-writers) and its own history.
- **DDS-XTypes** adds type extensibility and evolution (appendable/mutable types) so that publishers and subscribers using different type versions can still interoperate.

#### DDS QoS Policies

QoS policies follow a **Requested/Offered (RxO)** model: a reader's request must be compatible with a writer's offer for them to match.

| QoS Policy | Purpose | Typical Setting in CPS |
| --- | --- | --- |
| **RELIABILITY** | BEST_EFFORT or RELIABLE | RELIABLE for commands, BEST_EFFORT for high-rate sensor streams |
| **DURABILITY** | VOLATILE, TRANSIENT_LOCAL, TRANSIENT, PERSISTENT | TRANSIENT_LOCAL for last-known configuration to late joiners |
| **HISTORY** | KEEP_LAST(n) or KEEP_ALL | KEEP_LAST(1) for state topics |
| **DEADLINE** | Maximum period between samples | Detect stalled sensors |
| **LIFESPAN** | Sample validity duration | Discard stale commands |
| **LATENCY_BUDGET** | Hint of acceptable delivery delay | Allows batching optimizations |
| **LIVELINESS** | Detect failed writers (automatic/manual) | Safety monitors |
| **OWNERSHIP** | SHARED or EXCLUSIVE with strength | Redundant publishers with failover |
| **TRANSPORT_PRIORITY** | Hint to transport for prioritization | Alarms over telemetry |
| **PARTITION** | Logical grouping within a domain | Separate lines or cells |
| **RESOURCE_LIMITS** | Bound memory usage | Embedded targets |
| **TIME_BASED_FILTER** | Minimum separation between samples | Downsample for slow consumers |

**Compatibility rule (example)**: A `RELIABLE` reader can only match a `RELIABLE` writer, because a best-effort writer cannot fulfil a reliable request.

#### Discovery

- **Simple Discovery Protocol (SDP)**: Participants announce themselves via multicast (or configured unicast peers) and exchange endpoint information.
- **Discovery servers / static discovery**: Used in networks where multicast is unavailable or overhead must be reduced (vendor- and implementation-specific).

#### Security (DDS-Security)

The DDS Security specification defines pluggable services: authentication (PKI), access control (signed permissions XML per domain/topic), cryptography (encryption/signing at message/submessage level), and logging. Configuration is per-participant.

#### Example: Python with a DDS Implementation (Eclipse Cyclone DDS)

```python
# pip install cyclonedds
from dataclasses import dataclass
from cyclonedds.domain import DomainParticipant
from cyclonedds.topic import Topic
from cyclonedds.pub import DataWriter
from cyclonedds.sub import DataReader
from cyclonedds.core import Qos, Policy
from cyclonedds.idl import IdlStruct
from cyclonedds.idl.annotations import key
import time

@dataclass
@key("machine_id")
class MachineState(IdlStruct, typename="Factory.MachineState"):
    machine_id: str
    temperature: float
    spindle_rpm: float
    fault: bool

dp = DomainParticipant(0)
topic = Topic(dp, "MachineState", MachineState)

qos = Qos(
    Policy.Reliability.Reliable(max_blocking_time=0),
    Policy.Durability.TransientLocal,
    Policy.History.KeepLast(1),
)

writer = DataWriter(dp, topic, qos=qos)
reader = DataReader(dp, topic, qos=qos)

writer.write(MachineState("cnc-01", 68.5, 12000.0, False))
writer.write(MachineState("cnc-02", 71.2, 11800.0, False))
time.sleep(0.2)

for sample in reader.take(N=10):
    print(sample)
```

**Output**

```text
MachineState(machine_id='cnc-01', temperature=68.5, spindle_rpm=12000.0, fault=False)
MachineState(machine_id='cnc-02', temperature=71.2, spindle_rpm=11800.0, fault=False)
```

(API details, decorators, and module paths may differ across Cyclone DDS versions; treat this as a representative sketch.)

#### DDS Ecosystem Standards

- **DDS-RTPS**: Interoperable wire protocol.
- **DDS-XTypes**: Extensible and dynamic types.
- **DDS-Security**: Authentication, access control, encryption.
- **DDS-RPC**: Request/reply on top of DDS.
- **DDS-TSN**: Mapping of DDS traffic to Time-Sensitive Networking.
- **DDS-WEB / DDS-XRCE**: Web access and constrained-device access (e.g., micro-XRCE-DDS for microcontrollers).

---

### OPC UA Pub/Sub

OPC UA (IEC 62541) supports both client/server and pub/sub (Part 14). It is central to Industry 4.0 semantic interoperability.

#### Key Elements

| Element | Description |
| --- | --- |
| **PublishedDataSet** | Selected variables/events from the OPC UA address space |
| **DataSetWriter / DataSetReader** | Produce/consume datasets |
| **WriterGroup / ReaderGroup** | Configure message encoding, publishing interval, transport |
| **Message Mapping** | UADP (binary) or JSON |
| **Transport** | Brokerless: UDP multicast, or Ethernet layer-2 (with TSN). Brokered: MQTT, AMQP |

**Data-centric aspect**: The address space provides an information model (companion specifications such as PackML, Robotics, Machine Vision) that defines standardized semantics, while Pub/Sub distributes dataset samples.

**OPC UA over TSN**: UADP messages on layer-2 Ethernet, scheduled using IEEE 802.1Qbv, provide deterministic cyclic communication for controller-to-controller and controller-to-device traffic.

---

### Other Technologies

| Technology | Model | Notes |
| --- | --- | --- |
| **Apache Kafka** | Distributed commit log; topics partitioned and replicated | High-throughput streaming, replay, analytics pipelines; not designed for hard real-time control |
| **AMQP 1.0 / RabbitMQ** | Broker with exchanges and queues | Rich routing (direct, topic, fanout), enterprise integration |
| **ZeroMQ / nanomsg** | Library-based brokerless sockets (PUB/SUB, PUSH/PULL) | Lightweight, no discovery standard |
| **ROS 2** | Robot middleware with DDS (or alternative RMW layers) underneath | Topics, services, actions; QoS profiles map to DDS policies |
| **Zenoh** | Pub/sub + query + storage over a flexible routing overlay | Designed to span constrained devices, edge, and cloud [Inference: suitability depends on deployment; verify against project documentation] |
| **AUTOSAR Adaptive SOME/IP, DDS binding** | Service-oriented / pub-sub automotive middleware | Event notification and field access |

---

### Data-Centric Architecture Principles

1. **Data model first**: Define types, keys, and relationships before writing application logic.
2. **Global data space abstraction**: Applications read/write data; the middleware determines routing and delivery.
3. **Contracts through QoS**: Timing, reliability, durability, and resource rules are declarative and enforced by the infrastructure.
4. **Stateless applications where possible**: State lives in the data space (e.g., via TRANSIENT_LOCAL durability), simplifying failover and restart.
5. **Location transparency**: Producers/consumers can move between hosts (edge, cloud) without code changes.
6. **Loose coupling with strong typing**: Interface = the data type and QoS, not function signatures.

#### Data-Centric vs. Message-Centric vs. Service-Centric

| Aspect | Data-Centric (e.g., DDS) | Message-Centric (e.g., MQTT, AMQP) | Service-Centric (e.g., REST, gRPC) |
| --- | --- | --- | --- |
| Primary abstraction | Typed, keyed data + QoS | Opaque payload on a topic/queue | Operations/methods |
| Schema awareness | Middleware-level (IDL/XTypes) | Usually application-level | IDL/OpenAPI |
| State handling | Instances with lifecycle, history | Retained messages (limited) | Server-managed |
| Coupling | Low | Low | Higher (endpoint knowledge) |
| Real-time QoS | Rich, standardized | Limited (QoS delivery levels) | Not inherent |
| Typical topology | Brokerless | Brokered | Client/server |

---

### CPS Reference Architecture with Pub/Sub

```mermaid
flowchart TB
    subgraph Field[Field / Control Level - DDS or OPC UA over TSN]
        SEN[Sensors] --> CTRL[Real-Time Controllers]
        CTRL --> ACT[Actuators]
    end
    subgraph Edge[Edge Level]
        GW[Protocol Gateway / Edge Analytics]
    end
    subgraph Cloud[Enterprise / Cloud Level - MQTT / Kafka]
        BRK[(Broker / Stream Platform)]
        DT[Digital Twin]
        ML[ML / Analytics]
        MES[MES / ERP]
    end
    CTRL <-->|DDS / OPC UA Pub-Sub| GW
    GW -->|MQTT Sparkplug B| BRK
    BRK --> DT
    BRK --> ML
    BRK --> MES
    MES -.->|Commands / Setpoints| BRK
    BRK -.-> GW
```

**Design rationale**

- **Field level**: Brokerless, low-latency, QoS-rich middleware (DDS, OPC UA PubSub over TSN) supports control loops and deadline monitoring.
- **Edge level**: Gateway bridges domains, filters/aggregates data, and applies security boundaries.
- **Cloud level**: Brokered, scalable messaging (MQTT, Kafka) supports analytics, digital twins, and enterprise integration.

---

### Latency and Throughput Considerations

End-to-end delivery latency in pub/sub can be decomposed as:

$$L_{e2e} = L_{ser} + L_{queue,pub} + L_{net} + L_{broker} + L_{queue,sub} + L_{deser}$$

where $L_{broker} = 0$ for brokerless topologies. For fan-out with $N$ subscribers over unicast, publisher transmission cost scales roughly as $O(N)$, whereas multicast keeps it near $O(1)$ at the sender.

Message rate and bandwidth for $P$ publishers at rate $f$ with payload size $s$ (plus header overhead $h$):

$$B = P \cdot f \cdot (s + h)$$

For a reader with a `TIME_BASED_FILTER` of minimum separation $\tau$, the effective delivered rate is bounded:

$$f_{eff} \le \min\left(f, \frac{1}{\tau}\right)$$

**Reliability trade-off**: Under a reliable QoS with retransmission, worst-case latency increases with loss probability $p$ and the retransmission round-trip time. Real-time guarantees therefore depend on bounded loss and are typically validated by measurement on the target network (results vary by implementation and configuration).

---

### Design Guidelines

1. **Choose topology by requirements**: Brokerless for low-latency intra-cell control; brokered for cross-site, firewall-friendly telemetry.
2. **Use hierarchical, stable topic naming**, for example `{enterprise}/{site}/{area}/{line}/{cell}/{device}/{metric}`.
3. **Prefer state semantics for periodic signals** (KEEP_LAST(1), best-effort) and event semantics for alarms (reliable, keep-all or deep history).
4. **Define deadlines and liveliness** so that consumers detect silent producers.
5. **Version data models** (XTypes extensibility, schema registry, Sparkplug birth certificates).
6. **Bound resources**: Set RESOURCE_LIMITS, queue depths, and broker limits to avoid overload.
7. **Secure every boundary**: TLS for MQTT/AMQP, DDS-Security or OPC UA security policies, topic-level access control.
8. **Use bridges at domain boundaries** rather than exposing the control network directly to enterprise networks.
9. **Monitor**: Track message rates, latencies, dropped samples, and discovery churn.

---

### Common Pitfalls

- **Topic explosion**: Excessive fine-grained topics (or a topic per instance instead of a keyed topic) inflate discovery and broker overhead.
- **Multicast discovery storms** in large networks or across Wi-Fi/VPN links.
- **QoS mismatch**: Incompatible reader/writer QoS leads to silently unmatched endpoints.
- **Unbounded queues** causing memory exhaustion when subscribers are slower than publishers (slow consumer problem).
- **Treating MQTT as real-time**: TCP retransmission and broker queuing introduce variable latency, so it is unsuitable for hard real-time control loops.
- **Ignoring ordering guarantees**: Ordering is typically guaranteed only per topic/partition/writer, not globally.
- **Schema drift**: Uncoordinated changes to payload formats break subscribers.
- **Security omissions**: Open brokers or unauthenticated DDS domains expose actuation commands.
- **Retained-message staleness**: Retained values may hold obsolete states after a device fails silently unless LWT or deadlines are used.

---

**Conclusion**

Publish-subscribe architectures decouple producers and consumers, enabling scalable, evolvable CPS. Data-centric architectures extend this by making the typed data model, instance lifecycle, and QoS contracts the central design elements, which is why standards like DDS suit real-time control, while brokered protocols like MQTT and Kafka suit telemetry and enterprise integration. Industry 4.0 systems commonly layer these technologies: brokerless data-centric middleware at the control level, gateways at the edge, and brokered messaging toward the cloud.

**Related Topics**

- DDS QoS tuning and RTPS internals
- DDS-XTypes and data model evolution
- OPC UA information models and companion specifications
- OPC UA Pub/Sub over TSN
- MQTT Sparkplug B state management
- ROS 2 middleware layers (RMW) and QoS profiles
- Edge-to-cloud data pipelines (Kafka, stream processing)
- Digital twin data synchronization
- Security for messaging middleware (DDS-Security, TLS, ACLs)
- Time-Sensitive Networking integration with pub/sub
- Schema registries and semantic interoperability (Asset Administration Shell)
- Event-driven architecture and event sourcing in industrial systems
## Publish Subscribe and Event Driven Architecture


### Overview

**Publish-Subscribe (Pub/Sub)** is a messaging pattern in which **publishers** emit messages to named channels (topics) without knowing who receives them, and **subscribers** register interest in channels without knowing who produces the data. **Event-Driven Architecture (EDA)** is a broader architectural style in which system behavior is driven by the production, detection, and reaction to **events**: immutable records that something happened (for example, `obstacle_detected`, `gripper_closed`, `battery_low`).

Pub/Sub is a common *communication mechanism*; EDA is the *architectural style* built on asynchronous events, of which Pub/Sub is one connector type. In Robotics & Automation, both are pervasive: sensor streams, state broadcasts, fault notifications, and workflow triggers all flow this way (ROS 2 topics, DDS, MQTT, OPC UA PubSub, and industrial event buses).

**Key Points**

- Pub/Sub decouples producers and consumers in **space** (no addresses), **time** (optionally, via buffering or durability), and **synchronization** (non-blocking).
- EDA organizes the whole system around reactions to events rather than direct calls.
- Decoupling improves extensibility but reduces the visibility of control flow, making tracing, ordering, and delivery guarantees explicit design concerns.
- Not every message is an event: a *command* asks for something to happen, while an *event* states that something already happened.

---

### Foundational Concepts

#### Terminology

| Term | Definition | Robotics Example |
| --- | --- | --- |
| Publisher | Entity that emits messages | LiDAR driver emitting scans |
| Subscriber | Entity that receives messages of interest | Localization node |
| Topic / Channel | Named logical stream | `/scan`, `factory/line1/conveyor/state` |
| Broker | Intermediary that routes messages | MQTT broker, message queue server |
| Event | Immutable fact about a past occurrence | `PalletArrived` |
| Command | Request that a receiver act | `StartConveyor` |
| Message | Envelope carrying payload and metadata | Timestamped, typed data record |
| Subscription filter | Criteria for selecting messages | Topic wildcard, content predicate |
| Event handler | Code reacting to an event | Stop motors on `EStopPressed` |
| Event store / log | Durable, ordered record of events | Append-only log of machine events |

#### Message Categories

| Category | Semantics | Typical Rate | Example |
| --- | --- | --- | --- |
| Event | Discrete state change | Sporadic | `DoorOpened` |
| Stream / telemetry | Continuous sampled data | Periodic (Hz to kHz) | Joint states |
| Command | Directive to act | On demand | `MoveTo` |
| State snapshot | Latest value of a variable | Latched / retained | Current operating mode |
| Notification | Event carrying only identifiers, receiver fetches details | Sporadic | `MapUpdated(id)` |

#### Decoupling Dimensions

| Dimension | Meaning | Mechanism |
| --- | --- | --- |
| Space | Parties do not know each other's identity or location | Topic-based routing |
| Time | Parties need not be active simultaneously | Durable subscriptions, retained messages, event log |
| Synchronization | Publishing does not block on consumption | Asynchronous delivery |

---

### Publish-Subscribe Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Publish-Subscribe Topology (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Publish-Subscribe Topology (svg_diagram)</text>
<rect x="30" y="60" width="150" height="60" fill="#dbeafe" stroke="#1e40af" rx="6" />
<text x="105" y="95" text-anchor="middle" font-weight="bold">LiDAR Driver</text>
<rect x="30" y="150" width="150" height="60" fill="#dbeafe" stroke="#1e40af" rx="6" />
<text x="105" y="185" text-anchor="middle" font-weight="bold">Camera Driver</text>
<rect x="30" y="240" width="150" height="60" fill="#dbeafe" stroke="#1e40af" rx="6" />
<text x="105" y="275" text-anchor="middle" font-weight="bold">Battery Monitor</text>
<rect x="290" y="90" width="180" height="180" fill="#fef9c3" stroke="#854d0e" stroke-width="2" rx="10" />
<text x="380" y="120" text-anchor="middle" font-weight="bold">Event Bus / Broker</text>
<text x="380" y="150" text-anchor="middle">topic: /scan</text>
<text x="380" y="175" text-anchor="middle">topic: /image</text>
<text x="380" y="200" text-anchor="middle">topic: /battery</text>
<text x="380" y="235" text-anchor="middle" font-size="11">routing, filtering, buffering</text>
<rect x="580" y="60" width="150" height="60" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="655" y="95" text-anchor="middle" font-weight="bold">Localization</text>
<rect x="580" y="150" width="150" height="60" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="655" y="185" text-anchor="middle" font-weight="bold">Object Detector</text>
<rect x="580" y="240" width="150" height="60" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="655" y="275" text-anchor="middle" font-weight="bold">Fleet Dashboard</text>
<line x1="180" y1="90" x2="290" y2="150" stroke="#333" stroke-width="2" />
<line x1="180" y1="180" x2="290" y2="180" stroke="#333" stroke-width="2" />
<line x1="180" y1="270" x2="290" y2="210" stroke="#333" stroke-width="2" />
<line x1="470" y1="150" x2="580" y2="90" stroke="#333" stroke-width="2" />
<line x1="470" y1="180" x2="580" y2="180" stroke="#333" stroke-width="2" />
<line x1="470" y1="210" x2="580" y2="270" stroke="#333" stroke-width="2" />
<text x="380" y="335" text-anchor="middle" font-size="11">Publishers (blue) and subscribers (green) interact only through topics; the bus may be a broker or brokerless (e.g., DDS).</text>
</svg>

#### Interaction Sequence

```mermaid
sequenceDiagram
    participant Sub as Subscriber (Localization)
    participant Bus as Broker / Middleware
    participant Pub as Publisher (LiDAR Driver)
    Sub->>Bus: subscribe("/scan", QoS)
    Bus-->>Sub: subscription acknowledged
    loop every 100 ms
        Pub->>Bus: publish("/scan", data)
        Bus-->>Sub: deliver("/scan", data)
    end
    Sub->>Bus: unsubscribe("/scan")
```

---

### Subscription Models

| Model | Routing Basis | Example | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| Topic-based | Named topic string | `robot/7/pose` | Simple, fast, widely supported | Coarse; consumers filter payloads themselves |
| Hierarchical topic with wildcards | Topic tree and patterns | MQTT `factory/+/temperature`, `factory/#` | Flexible grouping | Topic naming discipline required |
| Content-based | Predicates on message fields | Subscribe where `battery < 20` | Precise selection | Costly broker evaluation; limited support |
| Type-based | Message type | Subscribe to `FaultEvent` | Strong typing | Requires shared type system |
| Channel with consumer groups | Competing consumers share load | Kafka consumer groups | Horizontal scaling of processing | Ordering only within partitions |

#### Delivery Topologies

| Topology | Description | Examples |
| --- | --- | --- |
| Brokered | Central (or clustered) broker routes messages | MQTT, AMQP, NATS, Kafka |
| Brokerless / decentralized | Endpoints discover each other and exchange directly | DDS/RTPS (ROS 2 default), ZeroMQ PUB/SUB |
| Hybrid | Discovery via a service, data direct | DDS discovery server |
| Bridged / federated | Multiple buses connected by bridges | Robot-local DDS bridged to cloud MQTT |

---

### Quality of Service (QoS) and Delivery Semantics

Delivery guarantees are the main technical decision in Pub/Sub design.

| Guarantee | Meaning | Cost | Suited For |
| --- | --- | --- | --- |
| At-most-once | Message delivered zero or one time; may be lost | Lowest | High-rate sensor streams where newest value matters |
| At-least-once | Delivered one or more times; duplicates possible | Moderate | Events that must not be lost, with idempotent handlers |
| Exactly-once | Delivered once and only once (effect-level) | Highest; often achieved via idempotency plus deduplication rather than transport alone | Billing-style or actuation-critical events [Inference: true end-to-end exactly-once is difficult; implementations typically combine deduplication with transactional processing] |

Common QoS knobs (names vary by middleware; behavior may vary by implementation and version):

| Policy | Purpose | Robotics Guidance |
| --- | --- | --- |
| Reliability (best-effort / reliable) | Retransmit lost samples or not | Best-effort for high-rate lidar and camera; reliable for commands and events |
| Durability (volatile / transient-local) | Whether late joiners receive past data | Transient-local for maps, configuration, and last-known mode |
| History (keep-last N / keep-all) | Buffer depth for slow consumers | Keep-last small N for streams |
| Deadline | Expected maximum interval between samples | Detect stalled publishers |
| Lifespan | Time after which a message is discarded | Drop stale commands |
| Liveliness | Detect that a publisher is alive | Trigger failover or safe stop |
| Retained message (MQTT) | Broker stores last message per topic | Publish current device status |

**Key Points**

- **QoS compatibility matters:** in DDS-based systems (including ROS 2), a subscriber requesting a stricter guarantee than the publisher offers may not connect. Verify offered versus requested policies.
- Safety-critical stop conditions should not depend solely on a best-effort, non-monitored Pub/Sub path [Inference: requirements depend on the applicable functional safety standard and risk assessment].

---

### Event-Driven Architecture

#### Core Idea

In EDA, components emit **events** when something noteworthy occurs and other components react. Control flow is inverted: instead of a coordinator calling components in sequence, components respond to facts published on a bus.

```mermaid
flowchart LR
    S[Sensors / PLC inputs] -->|raw signals| P[Event Producers]
    P -->|events| B[(Event Bus / Broker)]
    B --> C1[Consumer: Motion Interlock]
    B --> C2[Consumer: Task Orchestrator]
    B --> C3[Consumer: Alerting]
    B --> C4[Consumer: Event Store / Analytics]
    C2 -->|new events / commands| B
```

#### Event Topologies

| Topology | Description | Trade-offs |
| --- | --- | --- |
| Mediator (orchestrated) | A central orchestrator receives events and directs steps | Clear workflow visibility; central component can become a bottleneck |
| Broker (choreographed) | Components react to events and emit new ones, no central coordinator | Highly decoupled; overall flow is emergent and harder to trace |

#### Event Processing Styles

| Style | Description | Robotics Example |
| --- | --- | --- |
| Simple event processing | One event triggers one reaction | `EStopPressed` triggers motor disable |
| Event stream processing | Continuous operations over ordered streams (windows, joins, aggregation) | Moving-average vibration over a 5-second window |
| Complex event processing (CEP) | Detect patterns across multiple events | Three `GripFailed` events within 60 s raises a maintenance alert |
| Event notification | Event carries minimal data, receiver queries for detail | `MapUpdated(version=42)` |
| Event-carried state transfer | Event includes the full data needed | `PoseUpdate(x, y, theta, stamp)` |

#### Event Sourcing and CQRS

- **Event sourcing:** persist state as an append-only sequence of events; current state is derived by replaying them. This gives an audit trail, time-travel debugging, and replay for simulation.
- **CQRS (Command Query Responsibility Segregation):** separate the write model (commands producing events) from read models (projections optimized for queries).

State reconstruction from an event log of length $n$:

$$S_n = f(\ldots f(f(S_0, e_1), e_2), \ldots, e_n)$$

where $S_0$ is the initial state, $e_i$ are events, and $f$ is a deterministic transition function. Determinism of $f$ is what makes replay reliable.

**Trade-offs:** event logs grow without bound unless compacted or snapshotted, and event schema evolution requires careful versioning.

---

### Event Design

#### Event Envelope

A well-formed event carries metadata separate from payload:

```json
{
  "event_id": "b7e5c1a2-3f4d-4b8e-9a51-2c6d0e7f1a90",
  "type": "robot.gripper.grip_failed",
  "source": "robot-07/gripper-controller",
  "time": "2026-09-29T10:15:32.104Z",
  "schema_version": "1.2",
  "correlation_id": "task-88231",
  "data": {
    "object_id": "part-4471",
    "force_n": 12.4,
    "attempt": 2
  }
}
```

| Field | Purpose |
| --- | --- |
| `event_id` | Unique identifier for deduplication |
| `type` | Namespaced event type for routing |
| `source` | Originating component |
| `time` | Timestamp of occurrence (state the clock source) |
| `schema_version` | Enables compatible evolution |
| `correlation_id` | Ties related events across components for tracing |
| `data` | Payload |

#### Design Rules

1. **Name events in the past tense** (`PalletArrived`, not `ArrivePallet`); commands are imperative.
2. **Keep events immutable**; corrections are new events.
3. **Include units, frames, and timestamp semantics** explicitly (for example, meters, `map` frame, sensor acquisition time).
4. **Version schemas** and prefer additive changes (new optional fields).
5. **Make handlers idempotent** because at-least-once delivery produces duplicates.
6. **Avoid embedding commands in events**; publishers should not assume who reacts or how.
7. **Right-size payloads:** large blobs (images, point clouds) belong in shared memory or object storage with the event carrying a reference.

---

### Practical Example: In-Process Event Bus (Python)

A minimal typed event bus demonstrating topic subscription, wildcard matching, and handler isolation.

```python
import fnmatch
import threading
import time
from collections import defaultdict
from dataclasses import dataclass, field
from typing import Any, Callable

@dataclass(frozen=True)
class Event:
    topic: str
    data: Any
    stamp: float = field(default_factory=time.time)

Handler = Callable[[Event], None]

class EventBus:
    def __init__(self):
        self._subs: dict[str, list[Handler]] = defaultdict(list)
        self._lock = threading.Lock()

    def subscribe(self, pattern: str, handler: Handler) -> None:
        with self._lock:
            self._subs[pattern].append(handler)

    def publish(self, topic: str, data: Any) -> None:
        event = Event(topic, data)
        with self._lock:
            matches = [h for pat, hs in self._subs.items()
                       if fnmatch.fnmatch(topic, pat) for h in hs]
        for handler in matches:
            try:
                handler(event)          # one failing handler must not break others
            except Exception as exc:
                print(f"[bus] handler error on {topic}: {exc}")

# ---- Usage ----
bus = EventBus()

def interlock(e: Event):
    if e.data["state"] == "pressed":
        print(f"[interlock] E-STOP -> disabling actuators (t={e.stamp:.0f})")

def logger(e: Event):
    print(f"[log] {e.topic}: {e.data}")

bus.subscribe("safety/estop", interlock)
bus.subscribe("safety/*", logger)
bus.subscribe("line1/conveyor/*", logger)

bus.publish("line1/conveyor/speed", {"mps": 0.4})
bus.publish("safety/estop", {"state": "pressed"})
```

**Output** (representative; timestamps vary)

```plaintext
[log] line1/conveyor/speed: {'mps': 0.4}
[interlock] E-STOP -> disabling actuators (t=1790676932)
[log] safety/estop: {'state': 'pressed'}
```

**Key Points**

- This bus is **synchronous and in-process**: a slow handler blocks the publisher. Production systems use queues, thread pools, or async executors.
- Handler exceptions are isolated so one faulty subscriber does not prevent others from receiving the event.
- Handler ordering within a topic is not a guaranteed contract in this sketch.

---

### Practical Example: ROS 2 Publisher and Subscriber with QoS (Python)

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy
from sensor_msgs.msg import BatteryState
from std_msgs.msg import String

class BatteryMonitor(Node):
    def __init__(self):
        super().__init__("battery_monitor")
        stream_qos = QoSProfile(
            reliability=ReliabilityPolicy.BEST_EFFORT,
            history=HistoryPolicy.KEEP_LAST, depth=5)
        event_qos = QoSProfile(
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.TRANSIENT_LOCAL,
            history=HistoryPolicy.KEEP_LAST, depth=10)

        self.sub = self.create_subscription(
            BatteryState, "battery_state", self.on_battery, stream_qos)
        self.alert_pub = self.create_publisher(String, "alerts/battery", event_qos)
        self._low_reported = False

    def on_battery(self, msg: BatteryState):
        low = msg.percentage < 0.20
        if low and not self._low_reported:      # edge-triggered event, not level spam
            self.alert_pub.publish(String(data="battery_low"))
            self._low_reported = True
        elif not low:
            self._low_reported = False

def main():
    rclpy.init()
    rclpy.spin(BatteryMonitor())

if __name__ == "__main__":
    main()
```

**Key Points**

- The **stream** (`battery_state`) uses best-effort with shallow history, while the **event** (`alerts/battery`) uses reliable, transient-local delivery so late-joining subscribers still receive the last alert.
- The node converts a continuous signal into a **discrete event** using edge detection to avoid flooding subscribers.
- QoS class names and defaults are those of `rclpy` at the time of writing; verify against the installed ROS 2 distribution.

---

### Practical Example: MQTT Topic Design for a Factory Cell

```plaintext
factory/{site}/{line}/{device}/{signal}

factory/batac01/line1/conveyor3/state        (retained, QoS 1)
factory/batac01/line1/conveyor3/speed        (QoS 0, 10 Hz)
factory/batac01/line1/robot7/event/fault     (QoS 1)
factory/batac01/line1/robot7/cmd/pause       (QoS 1, not retained)
factory/batac01/+/+/event/fault              (subscription: all faults on the site)
factory/batac01/line1/#                      (subscription: everything on line1)
```

| Design Choice | Rationale |
| --- | --- |
| Hierarchy from general to specific | Enables wildcard subscriptions at any level |
| Separate `event/`, `cmd/`, and telemetry segments | Distinct QoS and access-control rules |
| Retained flag on `state` | New subscribers immediately learn current status |
| Commands not retained | Avoid replaying stale commands to reconnecting devices |
| Last Will and Testament message | Broker publishes an offline status if a device disconnects unexpectedly |

MQTT QoS levels: 0 (at most once), 1 (at least once), 2 (exactly once via a four-part handshake). Broker features (shared subscriptions, retained-message limits) vary by broker and protocol version (MQTT 3.1.1 vs 5.0).

---

### Ordering, Consistency, and Time

| Concern | Issue | Mitigation |
| --- | --- | --- |
| Ordering | Networks and partitions can reorder messages | Sequence numbers, per-key partitioning, timestamps with tolerance |
| Duplicates | At-least-once delivery repeats messages | Idempotent handlers, event-id deduplication |
| Lost messages | Best-effort or broker failure | Reliable QoS, acknowledgments, replay from log |
| Clock skew | Timestamps from different clocks disagree | NTP or PTP synchronization, logical or hybrid logical clocks |
| Late events | Events arrive after a window closes | Watermarks, allowed lateness in stream processing |
| Slow consumers | Queues grow, latency rises | Bounded queues, drop policies, backpressure |
| Eventual consistency | Consumers briefly see stale state | Design UIs and logic for staleness; use versions |

Sensor-fusion or logging pipelines must distinguish **event time** (when it happened) from **processing time** (when it was handled). Use acquisition timestamps from the sensor driver rather than receive time when correlating data.

#### Latency Model

End-to-end latency for an event traversing a broker:

$$L = t_{serialize} + t_{net,1} + t_{broker} + t_{net,2} + t_{deserialize} + t_{queue} + t_{handler}$$

Brokerless transports remove $t_{broker}$ and one network hop. Actual values depend on transport, payload size, and load and should be measured on the target system.

#### Backpressure and Flow Control

- **Drop oldest / keep latest:** appropriate for state streams where only the newest value matters.
- **Bounded buffering with alerts:** appropriate for events that must not be silently lost.
- **Rate limiting / throttling at the publisher:** reduces load at the source.
- **Conflation:** merge multiple pending updates for the same key into one.
- **Consumer scaling:** competing consumers or partitioned topics.

---

### Reliability Patterns

| Pattern | Purpose | Description |
| --- | --- | --- |
| Outbox | Atomic state change plus event publication | Write the event to a local table or file in the same transaction as the state change; a relay publishes it |
| Idempotent consumer | Safe duplicate handling | Track processed `event_id`s or make operations naturally idempotent |
| Dead-letter queue | Handle poison messages | Route repeatedly failing messages aside for inspection |
| Retry with backoff and jitter | Transient failure recovery | Delay grows exponentially with random jitter |
| Circuit breaker | Stop hammering a failing consumer or dependency | Open, half-open, closed states |
| Replay / rewind | Recover or reproduce | Reprocess events from a durable log offset |
| Heartbeat / liveliness | Detect silent publisher failure | Periodic message with deadline monitoring |
| Watchdog subscriber | Independent supervision | Separate component that triggers safe state on missing heartbeats |

```python
import time

class HeartbeatMonitor:
    """Trigger a safe-state callback if a publisher goes silent."""
    def __init__(self, timeout_s: float, on_timeout):
        self.timeout_s = timeout_s
        self.on_timeout = on_timeout
        self._last = time.monotonic()
        self._tripped = False

    def beat(self):
        self._last = time.monotonic()
        self._tripped = False

    def poll(self):
        if not self._tripped and time.monotonic() - self._last > self.timeout_s:
            self._tripped = True
            self.on_timeout()      # e.g., command zero velocity
```

Use `time.monotonic()` for timeouts because wall-clock time can jump when synchronized.

---

### Comparison with Related Styles

| Style | Relationship to Pub/Sub and EDA |
| --- | --- |
| Request/Response (client-server) | Synchronous, point-to-point; better when the caller needs an answer or a guarantee of completion |
| Message queue (point-to-point) | Each message consumed by one consumer; Pub/Sub delivers to all matching subscribers |
| Observer pattern | In-process, object-level ancestor of Pub/Sub without a bus |
| Blackboard | Shared data space that components read and write; pull-oriented instead of push |
| Pipe-and-filter | Linear streaming chain; Pub/Sub permits arbitrary graphs |
| Actor model | Message-passing entities with private state; can implement EDA |
| Microservices | Often use EDA for inter-service integration |
| Dataflow / reactive streams | Stream-processing formalism with backpressure semantics |

| Aspect | Pub/Sub / EDA | Request/Response |
| --- | --- | --- |
| Coupling | Loose | Tighter |
| Result of an action | Not directly returned | Returned to caller |
| Control-flow visibility | Implicit, harder to trace | Explicit |
| Fan-out | Natural | Requires multiple calls |
| Failure handling | Consumer-side, decoupled | Caller sees failure directly |
| Latency predictability | Depends on QoS and broker | Depends on round trip |

---

### Robotics and Automation Applications

| Scenario | Events / Topics | Pattern Notes |
| --- | --- | --- |
| Sensor data distribution | `/scan`, `/imu`, `/camera/image` | Best-effort streams, multiple subscribers |
| State broadcast | `/joint_states`, `/tf` | Frequent, latest-value semantics |
| Safety and fault signalling | `EStopPressed`, `DriveFault` | Reliable delivery, independent watchdog, redundant hardwired path |
| Workflow orchestration | `PartPresented`, `GraspCompleted` | Choreography or mediator over an event bus |
| Predictive maintenance | Vibration and temperature streams, CEP rules | Stream processing and alert events |
| Fleet telemetry to cloud | MQTT topics per robot | Brokered, retained status, Last Will |
| Digital twin synchronization | State-change events mirrored to twin | Event-carried state transfer, replay |
| Industrial interoperability | OPC UA PubSub over UDP or MQTT | Standardized information model with PubSub transport |
| Simulation and replay | Recorded event logs (rosbag) replayed | Deterministic replay for testing |

```mermaid
flowchart TB
    subgraph Robot [Robot - Brokerless DDS]
        D1[Drivers] --> T1((/scan, /imu))
        T1 --> N1[Localization]
        T1 --> N2[Obstacle Detector]
        N2 --> E1((event: obstacle_near))
        E1 --> N3[Safety Supervisor]
    end
    subgraph Edge [Site Edge]
        GW[Bridge: DDS to MQTT]
        BR[(MQTT Broker)]
    end
    subgraph Cloud
        AN[Analytics / Event Store]
        DB[Fleet Dashboard]
    end
    N3 -->|status, faults| GW
    GW --> BR
    BR --> AN
    BR --> DB
```

---

### Design Guidelines

1. **Decide command versus event explicitly.** Use request/response or actions when completion or a result matters; use events to announce facts.
2. **Choose QoS per topic, not globally.** Streams, events, and state each need different guarantees.
3. **Design topic taxonomy early** and document it; renaming topics later is costly.
4. **Keep hot control loops off the broker.** Co-locate or use deterministic transports for tight-deadline loops; use Pub/Sub for supervisory and telemetry paths.
5. **Make consumers idempotent and tolerant of reordering and duplicates.**
6. **Publish state changes, not only levels,** where downstream logic reacts to transitions (edge-triggered events), and provide latched or retained state for late joiners.
7. **Attach correlation identifiers** so a chain of events across components can be traced.
8. **Secure the bus:** authenticate publishers and subscribers, authorize per topic (publish and subscribe permissions), and encrypt in transit (for example, SROS2, MQTT over TLS).
9. **Bound everything:** queue depths, payload sizes, and publication rates.
10. **Monitor the bus:** track message rates, queue depth, latency, dropped messages, and subscriber lag.

---

### Common Pitfalls and Anti-Patterns

1. **Event/command confusion:** publishing "events" that are really disguised commands with hidden expectations of a specific consumer.
2. **Hidden coupling through payload schemas:** many subscribers depend on undocumented fields, so changes break them silently.
3. **Unbounded queues:** slow subscribers accumulate memory and latency until failure.
4. **Level-triggered event storms:** publishing an event every cycle while a condition holds instead of on transition.
5. **Assuming ordering or exactly-once delivery** without the transport guaranteeing it.
6. **QoS mismatch:** publisher and subscriber policies incompatible, resulting in silent non-delivery.
7. **Relying on Pub/Sub for hard real-time or safety-critical actions** with no independent watchdog or hardwired fallback.
8. **Untraceable flows:** choreographed systems with no correlation IDs, making debugging infeasible.
9. **Topic sprawl:** inconsistent naming, duplicate topics, and no ownership.
10. **Large payloads on the bus:** images or point clouds sent through a broker, saturating the network.
11. **Ignoring late joiners:** critical state published once and never available to components that start later.
12. **Broker as unacknowledged single point of failure:** no clustering or failover for a central broker.

---

### Testing and Validation

- **Contract tests:** verify that publishers emit schema-conformant events and subscribers tolerate additive fields.
- **Consumer-driven testing:** subscribers define the events they depend on, and publishers verify compatibility.
- **Fault injection:** drop, delay, duplicate, and reorder messages (for example, with Linux `tc netem` or a proxy) and verify idempotency and safe behavior.
- **Load and soak testing:** measure throughput, tail latency, and memory growth under sustained publication.
- **Late-joiner tests:** start subscribers after publication and verify durable or retained state delivery.
- **Record and replay:** capture live traffic and replay it deterministically against new versions.
- **Liveliness tests:** kill a publisher and confirm that the watchdog drives the system to a safe state within the required time.
- **Security tests:** verify unauthorized publish and subscribe attempts are rejected.

---

### Conclusion

Publish-Subscribe and Event-Driven Architecture give robotic and automation systems a flexible, extensible backbone: producers announce facts, and any number of consumers react without direct knowledge of one another. The style excels at sensor distribution, telemetry, fault signalling, and loosely coupled workflows, but it shifts complexity into delivery semantics, ordering, timing, schema evolution, and observability. Sound designs choose QoS per topic, distinguish streams from events and commands, make consumers idempotent, keep tight control loops off shared buses, and add independent supervision for safety-relevant paths.

**Related Topics**

- DDS, RTPS, and QoS Policy Negotiation
- MQTT, AMQP, NATS, and Kafka Comparison
- OPC UA PubSub and Industrial Interoperability
- Complex Event Processing and Stream Processing
- Event Sourcing and CQRS
- Choreography versus Orchestration for Workflows
- Message Schema Evolution (Protobuf, Avro, JSON Schema)
- Time Synchronization (NTP, PTP) and Logical Clocks
- Behavior Trees and Event-Based Task Coordination
- Secure Messaging (SROS2, TLS, Topic-Level Authorization)
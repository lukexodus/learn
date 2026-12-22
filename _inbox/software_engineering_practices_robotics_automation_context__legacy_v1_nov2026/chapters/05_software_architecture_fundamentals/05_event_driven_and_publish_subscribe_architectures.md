## Event Driven and Publish Subscribe Architectures


### Overview

**Event-Driven Architecture (EDA)** structures a system around the production, detection, propagation, and consumption of **events**: immutable records that something of significance has happened (for example, "obstacle detected", "gripper closed", "battery below threshold"). Components react to events rather than being called directly by their collaborators. **Publish-Subscribe (pub/sub)** is the most common interaction mechanism used to implement EDA: producers (**publishers**) send messages to named channels (**topics**) without knowing who receives them, and consumers (**subscribers**) declare interest in topics without knowing who produces them.

The defining property is **decoupling** along three dimensions:

| Decoupling Dimension | Meaning | Robotics Consequence |
| --- | --- | --- |
| **Space** | Publishers and subscribers do not know each other's identity or location | A new logging or visualization node can be added without modifying the sensor driver |
| **Time** | Producers and consumers need not be active simultaneously (when the middleware retains messages) | A late-starting node can receive the last map or configuration |
| **Synchronization** | Publishing does not block waiting for consumers | A camera driver keeps its frame rate even if a consumer is slow |

In robotics and automation, this style is foundational. Sensor streams fan out to many consumers, alarms and state changes must be propagated to unrelated subsystems, and heterogeneous components (perception, planning, HMI, fleet management, cloud analytics) must evolve independently. Middleware such as ROS 2 (built on DDS or alternative RMW implementations), MQTT, OPC UA PubSub, Zenoh, and Kafka-style event logs all embody variations of these ideas.

**Key Points**

- An **event** is a fact about the past; a **command** is a request for future action. Confusing the two is a common design error.
- Pub/sub decouples producers and consumers in space, time, and synchronization, at the cost of weaker end-to-end visibility and harder reasoning about ordering and timing.
- Topic design, message schemas, and Quality of Service (QoS) policies are the primary architectural levers.
- Event-driven systems require explicit strategies for ordering, duplication, loss, backpressure, and failure handling.
- Real-time and safety-critical paths usually need bounded, analyzable communication; not every interaction should be an asynchronous event.
- Event sourcing and event logs enable replay, debugging, and auditability, which are valuable for robot diagnostics and simulation.

---

### Part 1: Core Concepts

#### 1.1 Events, Commands, and Queries

| Kind | Semantics | Naming Convention | Example |
| --- | --- | --- | --- |
| **Event** | Something happened; the producer does not expect a specific reaction | Past tense | `ObstacleDetected`, `GraspCompleted` |
| **Command** | Instruction directed at a specific handler | Imperative | `StartMission`, `SetSpeedLimit` |
| **Query** | Request for information | Interrogative or getter | `GetRobotPose` |
| **State / data stream** | Continuously updated measurement | Noun | `JointStates`, `LidarScan` |

Robotics systems mix all four. Continuous data streams (sensor readings) are often carried over pub/sub channels even though they are not discrete "events" in the strict sense.

#### 1.2 Roles

| Role | Responsibility |
| --- | --- |
| **Publisher / producer** | Creates messages and sends them to a topic or channel |
| **Subscriber / consumer** | Registers interest and processes delivered messages |
| **Broker / bus / middleware** | Routes messages; may be a central server (MQTT broker) or a brokerless distributed layer (DDS, Zenoh) |
| **Topic / channel / subject** | Named logical pathway categorizing messages |
| **Event schema** | Defined structure and semantics of the message payload |
| **Event store / log** | Optional durable, ordered record of events |

#### 1.3 Basic Structure

```mermaid
flowchart LR
    P1["Publisher: LiDAR Driver"] -->|/scan| T1(("Topic: /scan"))
    P2["Publisher: Camera Driver"] -->|/image| T2(("Topic: /image"))
    T1 --> S1["Subscriber: Localizer"]
    T1 --> S2["Subscriber: Obstacle Detector"]
    T1 --> S3["Subscriber: Data Recorder"]
    T2 --> S2
    T2 --> S4["Subscriber: Visualization"]
```

#### 1.4 Delivery Semantics

| Guarantee | Meaning | Typical Use |
| --- | --- | --- |
| **At-most-once** | Message delivered zero or one time; loss possible | High-rate sensor streams where the newest value matters most |
| **At-least-once** | Delivered one or more times; duplicates possible | Commands and alarms where loss is unacceptable, paired with idempotent handlers |
| **Exactly-once** | Delivered once, effectively | Hard to guarantee end to end; usually approximated through idempotency and deduplication |

[Inference: true exactly-once delivery across a network is generally regarded as not achievable without cooperation from the consumer; practical systems combine at-least-once delivery with idempotent processing.]

---

### Part 2: Architectural Patterns in Event-Driven Systems

#### 2.1 Mediator and Broker Topologies

| Topology | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Broker (choreography)** | Components publish and react to events with no central coordinator | High decoupling, scalable, resilient | Emergent behavior is harder to trace; workflow logic is distributed |
| **Mediator (orchestration)** | A central orchestrator receives events and directs steps | Clear workflow, easier error handling | Orchestrator can become a bottleneck or god component |

In robotics, choreography suits reactive sensing and state propagation, while orchestration (behavior trees, task sequencers, state machines) suits mission logic where ordering and error handling matter.

```mermaid
flowchart TD
    subgraph Choreography
        A1["Battery Monitor"] -->|BatteryLow| B1["Mission Manager"]
        A1 -->|BatteryLow| C1["Power Manager"]
        A1 -->|BatteryLow| D1["Fleet Reporter"]
    end
    subgraph Orchestration
        O["Task Orchestrator"] -->|command| X["Navigate"]
        X -->|done event| O
        O -->|command| Y["Pick Object"]
        Y -->|done event| O
    end
```

#### 2.2 Event Notification

The event carries minimal information (an identifier and a type). Interested subscribers query the source for details if needed.

- **Advantages**: small messages, low coupling of data models.
- **Disadvantages**: extra round trips; the source must remain queryable.

#### 2.3 Event-Carried State Transfer

The event contains enough data for subscribers to act without calling back. This is the default pattern for sensor streams and state broadcasts.

- **Advantages**: consumers are autonomous; no callback load on the producer.
- **Disadvantages**: larger messages; consumers hold replicated data that may become stale.

#### 2.4 Event Sourcing

State is stored as an append-only sequence of events; current state is derived by replaying them. In robotics this parallels rosbag-style recording, where a full log of messages permits offline replay, debugging, and regression testing.

**Example: Rebuilding state from an event log**

```python
from dataclasses import dataclass
from typing import List


@dataclass(frozen=True)
class Event:
    kind: str
    payload: dict


def apply(state: dict, event: Event) -> dict:
    new = dict(state)
    if event.kind == "GripperClosed":
        new["gripper"] = "closed"
    elif event.kind == "GripperOpened":
        new["gripper"] = "open"
    elif event.kind == "ObjectPicked":
        new["holding"] = event.payload["object_id"]
    elif event.kind == "ObjectPlaced":
        new["holding"] = None
    return new


def replay(events: List[Event]) -> dict:
    state = {"gripper": "open", "holding": None}
    for e in events:
        state = apply(state, e)
    return state


log = [
    Event("GripperClosed", {}),
    Event("ObjectPicked", {"object_id": "part-42"}),
    Event("ObjectPlaced", {}),
    Event("GripperOpened", {}),
]
print(replay(log))
```

**Output**

```text
{'gripper': 'open', 'holding': None}
```

#### 2.5 CQRS (Command Query Responsibility Segregation)

Separates the model used to change state (commands) from the model used to read state (queries or projections). Combined with event sourcing, read models are projections built by subscribing to the event stream (for example, a dashboard projection of fleet status).

#### 2.6 Saga and Process Manager

A multi-step workflow spanning components is modeled as a sequence of events with compensating actions on failure. In robotics, a "pick, transport, place" sequence may define compensations such as "release object at safe location" if transport fails.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Picking : MissionStarted
    Picking --> Transporting : PickSucceeded
    Picking --> Aborted : PickFailed
    Transporting --> Placing : ArrivedAtDestination
    Transporting --> Recovering : TransportFailed
    Recovering --> Aborted : ObjectReleased
    Placing --> Done : PlaceSucceeded
    Placing --> Recovering : PlaceFailed
    Done --> [*]
    Aborted --> [*]
```

---

### Part 3: Publish-Subscribe Mechanisms

#### 3.1 Subscription Models

| Model | Filtering Basis | Example |
| --- | --- | --- |
| **Topic-based** | Named topics (optionally hierarchical) | `/robot1/arm/joint_states` |
| **Content-based** | Predicates over message fields | Subscribe to alarms with `severity >= HIGH` |
| **Type-based** | Message type | Subscribe to all `Alarm` messages |
| **Hierarchical wildcards** | Patterns over topic paths | MQTT `factory/+/cell1/#` |

#### 3.2 Topic Namespace Design

A consistent naming scheme is an architectural asset.

```text
{site}/{robot_id}/{subsystem}/{data_kind}

warehouse1/amr07/navigation/pose
warehouse1/amr07/safety/estop_state
warehouse1/amr07/battery/state
warehouse1/fleet/commands/assign_task
```

Guidelines:

- Use stable, hierarchical, lowercase names.
- Encode **who and what**, not implementation details (avoid naming a topic after a specific algorithm).
- Separate **telemetry** (data out), **commands** (requests in), and **events** (state changes) into distinct namespaces.
- Plan for multi-robot isolation using namespaces or domain identifiers.

#### 3.3 Brokered vs. Brokerless

| Aspect | Brokered (for example, MQTT, AMQP) | Brokerless (for example, DDS, Zenoh peer mode) |
| --- | --- | --- |
| Routing | Central server | Peer-to-peer discovery and routing |
| Single point of failure | Broker (mitigated with clustering) | None inherent |
| Latency | Extra hop | Typically lower on a local network |
| Cross-network reach | Straightforward (WAN, cloud) | Requires routers, bridges, or discovery configuration |
| Operations | Broker deployment and security | Discovery configuration and network tuning |

[Inference: latency and scalability differences depend heavily on implementation, configuration, and network; benchmark on the target system.]

#### 3.4 Quality of Service

QoS policies express the contract between publisher and subscriber. ROS 2 exposes a set of QoS profiles based on DDS concepts; the following are commonly relevant. Confirm exact defaults and semantics for the ROS 2 distribution and middleware in use.

| Policy | Options | Effect |
| --- | --- | --- |
| **Reliability** | Best effort / Reliable | Whether lost samples are retransmitted |
| **Durability** | Volatile / Transient local | Whether late-joining subscribers receive previously published samples |
| **History** | Keep last N / Keep all | How many samples are retained |
| **Depth** | Integer | Queue size for keep-last |
| **Deadline** | Duration | Expected maximum interval between samples |
| **Lifespan** | Duration | Age after which a sample is discarded |
| **Liveliness** | Automatic / Manual, lease duration | Detection of publisher failure |

Publisher and subscriber QoS must be compatible; an incompatible pairing can result in no communication, which is a frequent source of "the topic is silent" defects.

**Example: QoS selection by data class**

| Data Class | Reliability | Durability | History | Rationale |
| --- | --- | --- | --- | --- |
| High-rate camera or LiDAR | Best effort | Volatile | Keep last 1–5 | Newest data matters; retransmission adds latency |
| Joint commands | Reliable | Volatile | Keep last small N | Loss is harmful; stale data is not useful |
| Map or static configuration | Reliable | Transient local | Keep last 1 | Late joiners need the latest value |
| Alarms and safety-related notifications | Reliable | Transient local (where appropriate) | Keep last N | Must not be missed by late subscribers |

#### 3.5 ROS 2 Publisher and Subscriber Example

**Example**

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy
from std_msgs.msg import String


ALARM_QOS = QoSProfile(
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL,
    history=HistoryPolicy.KEEP_LAST,
    depth=10,
)


class AlarmPublisher(Node):
    def __init__(self):
        super().__init__("alarm_publisher")
        self._pub = self.create_publisher(String, "safety/alarms", ALARM_QOS)
        self.create_timer(1.0, self._tick)
        self._count = 0

    def _tick(self):
        msg = String()
        msg.data = f"OverTemperature #{self._count}"
        self._pub.publish(msg)
        self._count += 1


class AlarmSubscriber(Node):
    def __init__(self):
        super().__init__("alarm_subscriber")
        self.create_subscription(String, "safety/alarms", self._on_alarm, ALARM_QOS)

    def _on_alarm(self, msg: String):
        self.get_logger().warn(f"Alarm received: {msg.data}")


def main():
    rclpy.init()
    pub, sub = AlarmPublisher(), AlarmSubscriber()
    executor = rclpy.executors.SingleThreadedExecutor()
    executor.add_node(pub)
    executor.add_node(sub)
    try:
        executor.spin()
    finally:
        pub.destroy_node()
        sub.destroy_node()
        rclpy.shutdown()
```

APIs vary by ROS 2 distribution; treat this as an illustration of the pattern.

#### 3.6 MQTT Example for Fleet Telemetry

MQTT is a lightweight brokered pub/sub protocol commonly used between robots and cloud services. It defines three Quality of Service levels: 0 (at most once), 1 (at least once), and 2 (exactly once within the protocol's handshake scope).

**Example (using the `paho-mqtt` client, version 2.x style)**

```python
import json
import paho.mqtt.client as mqtt

BROKER = "broker.example.local"
TOPIC = "warehouse1/amr07/battery/state"


def on_connect(client, userdata, flags, reason_code, properties):
    client.subscribe("warehouse1/+/battery/state", qos=1)


def on_message(client, userdata, msg):
    data = json.loads(msg.payload)
    print(f"{msg.topic}: {data['percent']}%")


sub = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
sub.on_connect = on_connect
sub.on_message = on_message
sub.connect(BROKER, 1883)
sub.loop_start()

pub = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
pub.connect(BROKER, 1883)
pub.publish(TOPIC, json.dumps({"percent": 63}), qos=1, retain=True)
```

The `retain` flag asks the broker to keep the last message per topic and deliver it to new subscribers, which resembles transient-local durability. Client library APIs differ between versions.

---

### Part 4: Building an Event Bus

A simple in-process event bus illustrates the mechanics and is useful inside a single component for decoupling modules.

**Example**

```python
from collections import defaultdict
from dataclasses import dataclass
from typing import Callable, Dict, List
import queue
import threading


@dataclass(frozen=True)
class Event:
    topic: str
    data: dict


class EventBus:
    def __init__(self):
        self._subs: Dict[str, List[Callable[[Event], None]]] = defaultdict(list)
        self._q: "queue.Queue[Event | None]" = queue.Queue(maxsize=100)
        self._worker = threading.Thread(target=self._run, daemon=True)
        self._worker.start()

    def subscribe(self, topic: str, handler: Callable[[Event], None]) -> None:
        self._subs[topic].append(handler)

    def publish(self, event: Event) -> None:
        # Bounded queue: raises queue.Full if consumers fall behind
        self._q.put_nowait(event)

    def _run(self):
        while True:
            event = self._q.get()
            if event is None:
                break
            for handler in list(self._subs.get(event.topic, [])):
                try:
                    handler(event)
                except Exception as exc:
                    # A failing subscriber must not break others
                    print(f"handler error on {event.topic}: {exc}")
            self._q.task_done()

    def flush(self):
        self._q.join()


bus = EventBus()
bus.subscribe("gripper.closed", lambda e: print("Planner notified:", e.data))
bus.subscribe("gripper.closed", lambda e: print("Logger recorded:", e.data))
bus.publish(Event("gripper.closed", {"force_n": 12.5}))
bus.flush()
```

**Output**

```text
Planner notified: {'force_n': 12.5}
Logger recorded: {'force_n': 12.5}
```

Design points illustrated: asynchronous dispatch, a bounded queue for backpressure, and isolation of subscriber failures. Handler invocation order is an implementation detail and should not be relied upon.

---

### Part 5: Ordering, Consistency, and Time

#### 5.1 Ordering Guarantees

| Scope | Typical Guarantee |
| --- | --- |
| Per publisher, per topic | Often preserved (FIFO) under reliable transport |
| Across publishers | Generally not defined |
| Across topics | Generally not defined |
| Across network partitions or restarts | Not guaranteed |

Do not assume that a message on topic A published before a message on topic B will be received first. If cross-stream ordering matters, carry **timestamps** and **sequence numbers**, and use synchronization utilities.

#### 5.2 Time Semantics

- **Event time**: when the phenomenon occurred (sensor timestamp).
- **Processing time**: when a component handled the message.
- **Clock synchronization**: distributed nodes require synchronized clocks (for example, NTP or PTP) for meaningful cross-machine timing analysis.

**Example: Time-synchronizing two streams**

```python
def pair_by_time(stream_a, stream_b, tolerance_s=0.02):
    """Pair (timestamp, value) samples from two sorted streams."""
    pairs, j = [], 0
    for ta, va in stream_a:
        while j < len(stream_b) and stream_b[j][0] < ta - tolerance_s:
            j += 1
        if j < len(stream_b) and abs(stream_b[j][0] - ta) <= tolerance_s:
            pairs.append((ta, va, stream_b[j][1]))
    return pairs


images = [(0.00, "img0"), (0.10, "img1"), (0.20, "img2")]
scans  = [(0.005, "scan0"), (0.105, "scan1"), (0.30, "scan2")]
print(pair_by_time(images, scans))
```

**Output**

```text
[(0.0, 'img0', 'scan0'), (0.1, 'img1', 'scan1')]
```

ROS 2 provides message-filter utilities for this purpose; the sketch shows the underlying idea.

#### 5.3 Idempotency and Deduplication

Because at-least-once delivery can duplicate messages, handlers with side effects should be **idempotent**.

**Example**

```python
class IdempotentHandler:
    def __init__(self):
        self._seen = set()

    def handle(self, msg_id: str, action):
        if msg_id in self._seen:
            return False  # duplicate ignored
        action()
        self._seen.add(msg_id)
        return True


h = IdempotentHandler()
print(h.handle("cmd-1", lambda: print("executing")))
print(h.handle("cmd-1", lambda: print("executing")))
```

**Output**

```text
executing
True
False
```

A production implementation bounds the memory used by the seen-set (for example, a time window) and persists it if restarts must not repeat actions.

---

### Part 6: Flow Control, Backpressure, and Reliability

#### 6.1 Failure Modes

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| **Slow consumer** | Handler slower than production rate | Bounded queues, keep-last history, drop policies, parallel consumers |
| **Message loss** | Best-effort transport, network drops | Reliable QoS for important data, acknowledgments |
| **Duplication** | Retries, at-least-once delivery | Idempotent handlers, deduplication |
| **Reordering** | Multiple paths, retries | Sequence numbers, timestamps |
| **Poison message** | Message that always crashes a handler | Validation, error isolation, dead-letter channel |
| **Silent publisher failure** | Publisher crashed | Liveliness and deadline policies, heartbeats |
| **Event storm** | Feedback loops or cascading events | Rate limiting, debouncing, loop detection |
| **Schema mismatch** | Version drift | Schema registry, compatibility rules |

#### 6.2 Backpressure Strategies

| Strategy | Behavior | Suitable For |
| --- | --- | --- |
| **Drop oldest** | Discard the oldest queued message | Streams where freshness matters (images, poses) |
| **Drop newest** | Discard incoming messages when full | Preserving in-flight ordered work |
| **Block publisher** | Publisher waits for space | Non-real-time pipelines; dangerous on real-time paths |
| **Sample / decimate** | Reduce rate deliberately | Visualization, logging |
| **Scale out consumers** | Add parallel handlers | Stateless processing |

Blocking a real-time publisher on a slow consumer can violate deadlines; prefer bounded queues with drop policies in real-time contexts.

#### 6.3 Dead-Letter Handling

Messages that repeatedly fail processing are moved to a **dead-letter channel** for inspection rather than blocking the stream.

**Example**

```python
def process_with_dlq(messages, handler, max_retries=3):
    dead_letters = []
    for msg in messages:
        for attempt in range(1, max_retries + 1):
            try:
                handler(msg)
                break
            except Exception as exc:
                if attempt == max_retries:
                    dead_letters.append((msg, str(exc)))
    return dead_letters


def handler(m):
    if m == "corrupt":
        raise ValueError("cannot parse")
    print("processed", m)


print(process_with_dlq(["a", "corrupt", "b"], handler))
```

**Output**

```text
processed a
processed b
[('corrupt', 'cannot parse')]
```

---

### Part 7: Event Schema Design and Evolution

#### 7.1 Event Envelope

A common structure separates metadata from payload.

```json
{
  "id": "7c1f2a3e-9b0d-4a8e-8f2b-1a2b3c4d5e6f",
  "type": "robot.battery.low",
  "version": "1.2",
  "source": "warehouse1/amr07/battery",
  "time": "2026-09-29T08:15:30.120Z",
  "correlation_id": "mission-5531",
  "data": {
    "percent": 14,
    "threshold": 15,
    "estimated_minutes_remaining": 9
  }
}
```

The CloudEvents specification standardizes a similar envelope for interoperable event metadata; consult its current specification for required attributes.

#### 7.2 Schema Evolution Rules

| Change | Compatibility | Guidance |
| --- | --- | --- |
| Add optional field | Backward compatible | Provide defaults; consumers ignore unknown fields |
| Remove field | Breaking | Deprecate, then remove in a major version |
| Rename field | Breaking | Add new field, keep old during a transition |
| Change type or unit | Breaking and hazardous | Introduce a new event type or version |
| Change semantics silently | Breaking | Never do this; version explicitly |

Use an interface definition language (ROS 2 `.msg` files, Protocol Buffers, Avro, JSON Schema) and validate messages at boundaries.

#### 7.3 Payload Guidelines

- Include **units and frames** explicitly (for example, meters, radians, coordinate frame identifier).
- Include **timestamps** in the payload or header.
- Include **correlation identifiers** to trace an event chain across components.
- Keep events **small and focused**; avoid embedding large binary blobs when a reference will do (though high-bandwidth sensor topics legitimately carry large payloads).

---

### Part 8: Applying EDA in Robotics and Automation

#### 8.1 Typical Event Flows

```mermaid
sequenceDiagram
    participant S as Safety Monitor
    participant B as Message Bus
    participant N as Navigation
    participant M as Mission Manager
    participant F as Fleet Service
    S->>B: publish EStopTriggered
    B-->>N: EStopTriggered
    B-->>M: EStopTriggered
    B-->>F: EStopTriggered
    N->>B: publish NavigationHalted
    M->>B: publish MissionPaused
    B-->>F: NavigationHalted
    B-->>F: MissionPaused
```

The safety-critical stop itself should not depend solely on this asynchronous path (see 8.3); the events shown propagate the consequences for coordination and reporting.

#### 8.2 Where Pub/Sub Fits and Where It Does Not

| Interaction | Recommended Style | Reason |
| --- | --- | --- |
| Sensor data fan-out | Pub/sub | Many consumers, continuous data |
| State change notifications | Pub/sub events | Loose coupling |
| Long-running task with feedback and cancel | Action (goal/feedback/result) | Needs correlation and cancellation |
| One-shot query with a reply | Service (request/response) | Explicit reply expected |
| Hard real-time servo loop | Direct call, shared memory, or dedicated deterministic bus | Bounded, analyzable timing |
| Emergency stop path | Hardwired or certified safety channel | Must not rely on general-purpose messaging |
| Fleet-to-cloud telemetry | Brokered pub/sub (for example, MQTT) | WAN-friendly, intermittent connectivity |

#### 8.3 Safety and Determinism

- Safety functions should use independent, certified mechanisms; event-driven middleware on a general-purpose OS typically cannot provide the bounded timing or diagnostic coverage required for safety integrity claims.
- Real-time control callbacks should avoid dynamic allocation, unbounded locking, and blocking I/O.
- Separate **real-time** and **non-real-time** domains with bounded, lock-free queues at the boundary.
- Timing behavior of executors and middleware can vary by version and configuration; verify by measurement on the target platform.

#### 8.4 Event-Driven State Machine Example

**Example**

```python
from enum import Enum, auto


class Mode(Enum):
    IDLE = auto()
    RUNNING = auto()
    PAUSED = auto()
    FAULT = auto()


TRANSITIONS = {
    (Mode.IDLE, "Start"): Mode.RUNNING,
    (Mode.RUNNING, "Pause"): Mode.PAUSED,
    (Mode.PAUSED, "Resume"): Mode.RUNNING,
    (Mode.RUNNING, "FaultDetected"): Mode.FAULT,
    (Mode.PAUSED, "FaultDetected"): Mode.FAULT,
    (Mode.FAULT, "Reset"): Mode.IDLE,
}


class RobotModeMachine:
    def __init__(self):
        self.mode = Mode.IDLE

    def on_event(self, event: str):
        key = (self.mode, event)
        if key not in TRANSITIONS:
            print(f"ignored '{event}' in {self.mode.name}")
            return
        self.mode = TRANSITIONS[key]
        print(f"-> {self.mode.name}")


m = RobotModeMachine()
for ev in ["Start", "Pause", "Start", "Resume", "FaultDetected", "Reset"]:
    m.on_event(ev)
```

**Output**

```text
-> RUNNING
-> PAUSED
ignored 'Start' in PAUSED
-> RUNNING
-> FAULT
-> IDLE
```

#### 8.5 Recording and Replay

Because components communicate through named channels, recording all traffic enables deterministic offline analysis.

- **Record** field runs (for example, ROS 2 bag files) to capture real sensor and event streams.
- **Replay** them into perception or planning components for regression testing.
- **Simulate** by substituting a simulator's publishers for the real drivers; consumers cannot tell the difference if topics and schemas match.

---

### Part 9: Security and Observability

#### 9.1 Security Considerations

| Concern | Measure |
| --- | --- |
| Unauthorized publishing (spoofed commands) | Authentication and authorization per topic |
| Eavesdropping on telemetry | Transport encryption (TLS, DDS Security) |
| Tampering | Message integrity protection, signed messages where warranted |
| Denial of service by flooding | Rate limits, quotas, network segmentation |
| Broker compromise | Hardening, least privilege, monitoring |
| Sensitive data in events | Data minimization, redaction, access control |

Access control should be expressed at topic granularity (for example, only the fleet service may publish to `.../commands/#`).

#### 9.2 Observability

Event-driven systems obscure control flow, so instrumentation is essential.

- **Correlation IDs** propagated through every derived event.
- **Structured logs** including topic, event id, and timestamp.
- **Metrics**: publish rate, delivery latency, queue depth, drop count, subscriber lag.
- **Tracing**: distributed traces linking an initiating event to its downstream effects.
- **Graph introspection**: tools that list nodes, topics, and connections (such as ROS 2 command-line introspection tools).

**Example: Measuring end-to-end latency**

```python
import time
import statistics


def latency_report(samples_ms):
    s = sorted(samples_ms)
    p50 = statistics.median(s)
    p99 = s[max(0, int(len(s) * 0.99) - 1)]
    return {"p50_ms": round(p50, 2), "p99_ms": round(p99, 2), "max_ms": max(s)}


# publish time carried in the message header; latency = receive_time - header_time
samples = [3.1, 3.4, 2.9, 3.8, 4.2, 3.3, 15.7, 3.0, 3.5, 3.6]
print(latency_report(samples))
```

**Output**

```text
{'p50_ms': 3.45, 'p99_ms': 4.2, 'max_ms': 15.7}
```

Note that a small sample size makes the percentile estimate unreliable, and the example computes a coarse index; real analysis needs far more samples.

---

### Part 10: Testing Event-Driven Systems

| Test Level | Focus | Technique |
| --- | --- | --- |
| **Unit** | Handler logic | Call handlers directly with constructed events |
| **Contract** | Schema and semantics between publisher and subscriber | Shared schema validation, consumer-driven contract tests |
| **Integration** | Multiple components through a real or embedded bus | In-process bus, launch tests |
| **Timing** | Latency, jitter, deadline misses | Timestamps, tracing, load generators |
| **Fault injection** | Loss, delay, duplication, reordering, publisher crash | Network emulation, kill processes, message interceptors |
| **Replay** | Regression using recorded field data | Bag playback into components |
| **Property-based** | Invariants under arbitrary event orderings | Randomized event sequences |

**Example: Testing a handler for duplicate and out-of-order delivery**

```python
def test_idempotent_and_ordered():
    h = IdempotentHandler()
    executed = []
    for mid in ["m1", "m2", "m1", "m3"]:   # m1 is duplicated
        h.handle(mid, lambda mid=mid: executed.append(mid))
    assert executed == ["m1", "m2", "m3"]


test_idempotent_and_ordered()
print("passed")
```

**Output**

```text
passed
```

---

### Part 11: Comparing Related Styles

| Style | Interaction | Relationship to EDA/Pub-Sub |
| --- | --- | --- |
| **Request/response (RPC, services)** | Caller waits for a reply from a known callee | Complementary; use for queries and commands needing replies |
| **Message queue (point-to-point)** | Each message consumed by one worker | Competing-consumer variant; suited to work distribution |
| **Pub/sub** | Each message delivered to all subscribers | Core mechanism for EDA |
| **Streaming (log-based)** | Ordered, durable, replayable log | Enables event sourcing and reprocessing |
| **Blackboard** | Shared data store read and written by components | State sharing rather than event flow |
| **Component-based architecture** | Components with provided and required interfaces | Pub/sub is a common connector type between components |
| **Microservices** | Networked services | Often event-driven among services |

---

### Part 12: Common Pitfalls and Antipatterns

- **Events as disguised commands**: publishing an "event" that requires a specific consumer to act, creating hidden coupling.
- **Event spaghetti**: many components chaining reactions with no documented flow, making behavior untraceable.
- **Wrong QoS**: best-effort for critical commands, or reliable with large queues for high-rate video causing latency growth.
- **Incompatible QoS silently blocking communication**: mismatched publisher and subscriber policies.
- **Unbounded queues**: memory growth and stale data when consumers fall behind.
- **Assuming global ordering**: relying on cross-topic or cross-publisher order that the middleware does not guarantee.
- **Non-idempotent handlers** under at-least-once delivery.
- **Heavy work in callbacks**: blocking the executor and starving other subscriptions.
- **Feedback loops**: component A reacts to B's events and B to A's, producing event storms.
- **Chatty fine-grained events**: excessive message rate that overwhelms bandwidth and CPU.
- **Using pub/sub for hard real-time or safety-critical paths** without analyzable timing.
- **Unversioned schemas**: silent changes to fields, units, or frames.
- **Missing observability**: no correlation IDs or metrics, making incidents hard to diagnose.
- **God topic**: a single generic topic carrying many unrelated message kinds, forcing consumers to filter and parse everything.

---

### Part 13: Design Checklist

- [ ] Events, commands, queries, and data streams are distinguished and named consistently.
- [ ] Topic namespace is hierarchical, stable, and documented.
- [ ] Each topic has a defined schema, units, frame, and owner.
- [ ] QoS is chosen deliberately per data class and documented as part of the interface contract.
- [ ] Delivery guarantee (at-most-once, at-least-once) is decided; handlers are idempotent where needed.
- [ ] Queue sizes are bounded and drop policies defined.
- [ ] Ordering assumptions are explicit; timestamps and sequence numbers are carried where needed.
- [ ] Slow consumers and failing handlers cannot block or crash producers or other subscribers.
- [ ] Liveliness and deadline monitoring detect silent publisher failures.
- [ ] Real-time and safety-critical paths use bounded, analyzable, or independent mechanisms.
- [ ] Authentication, authorization, and encryption are applied to topics as risk warrants.
- [ ] Correlation IDs, metrics, and recording/replay are in place.
- [ ] Schema evolution and versioning rules are defined and tested with contract tests.
- [ ] Fault-injection tests cover loss, duplication, delay, and reordering.

---

### Conclusion

Event-driven and publish-subscribe architectures organize systems around the flow of facts and data rather than direct calls, yielding strong decoupling in space, time, and synchronization. For robotics and automation, this enables flexible fan-out of sensor data, reactive coordination among perception, planning, and mission logic, scalable fleet telemetry, and powerful capabilities such as recording, replay, and simulation substitution. These benefits come with responsibilities: designers must choose topic structures and QoS policies deliberately, handle ordering, duplication, loss, and backpressure explicitly, version schemas carefully, and instrument the system for observability. Finally, asynchronous messaging is not appropriate for every interaction. Hard real-time control loops and safety functions require bounded, analyzable, and often independent mechanisms, with event-driven communication serving the surrounding coordination, monitoring, and integration layers.

**Related Topics**

- ROS 2 communication model: topics, services, actions, QoS, and executors
- DDS, Zenoh, and other robotics middleware
- MQTT and AMQP for fleet and cloud integration
- OPC UA PubSub and industrial event messaging
- CloudEvents, AsyncAPI, and event schema registries
- Event sourcing, CQRS, and saga patterns
- Apache Kafka and log-based streaming architectures
- Behavior trees and hierarchical state machines for event-driven mission logic
- Lock-free queues and real-time inter-thread communication
- Distributed tracing and observability for robotic systems
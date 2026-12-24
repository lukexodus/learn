## Quality of Service Policies Explained


### Overview

Quality of Service (QoS) in ROS2 is the set of configurable policies, inherited from the underlying DDS middleware, that govern how reliably, how persistently, and how much history a publisher/subscriber pair exchange messages. Unlike ROS1's single fixed TCP-based delivery guarantee, ROS2 exposes this as tunable per-topic configuration — a deliberate design choice enabling the same middleware to serve both best-effort, high-frequency sensor streams and guaranteed-delivery command/control channels without one use case compromising the other. Critically, a publisher and subscriber only successfully connect when their QoS policies are **compatible**; a mismatch produces silent non-delivery rather than an error.

### The Core Policies

**Reliability**

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy

qos = QoSProfile(depth=10, reliability=ReliabilityPolicy.RELIABLE)
```

- `RELIABLE` — guarantees delivery via acknowledgment and retry; higher latency and bandwidth overhead, appropriate for commands, service-like topics, or any data where a dropped message is unacceptable
- `BEST_EFFORT` — no retry or acknowledgment; messages may be silently dropped under network congestion, appropriate for high-frequency data where a stale/dropped sample is preferable to added latency (e.g., camera frames, LIDAR scans)

**Durability**

```python
from rclpy.qos import DurabilityPolicy

qos = QoSProfile(depth=10, durability=DurabilityPolicy.TRANSIENT_LOCAL)
```

- `VOLATILE` — no persistence; a subscriber that connects after a message was published never receives it, only future messages
- `TRANSIENT_LOCAL` — the publisher retains the last N (per History depth) messages, and late-joining subscribers with compatible durability receive them upon connecting — the standard choice for static or rarely-changing data like a map or a robot description (`/robot_description`, `/map`), where a late subscriber still needs the current value without waiting for the next publish

**History**

```python
from rclpy.qos import HistoryPolicy

qos = QoSProfile(depth=10, history=HistoryPolicy.KEEP_LAST)
```

- `KEEP_LAST` (with `depth=N`) — buffers only the N most recent messages; older messages are discarded once the buffer is full
- `KEEP_ALL` — buffers every message not yet delivered, bounded only by resource limits (`resource_limits` policy) rather than a fixed count — used sparingly, since unbounded buffering under a slow subscriber can consume unconstrained memory

**Depth**

The `depth` parameter is the buffer size associated with `KEEP_LAST` history — how many samples the middleware retains for delivery/replay purposes. A depth of 1 with `BEST_EFFORT` reliability is a common choice for "only the latest sample matters" sensor topics; deeper buffers with `RELIABLE` reliability suit topics where transient consumer slowness shouldn't drop data.

### QoS Compatibility Matrix

```mermaid
flowchart TD
    A["Publisher: RELIABLE"] -->|compatible with| B["Subscriber: RELIABLE"]
    A -->|compatible with| C["Subscriber: BEST_EFFORT"]
    D["Publisher: BEST_EFFORT"] -->|compatible with| C
    D -->|INCOMPATIBLE with| B
    E["Publisher: TRANSIENT_LOCAL"] -->|compatible with| F["Subscriber: TRANSIENT_LOCAL"]
    E -->|compatible with| G["Subscriber: VOLATILE"]
    H["Publisher: VOLATILE"] -->|compatible with| G
    H -->|INCOMPATIBLE with| F
```

The general compatibility rule: a subscriber's requested QoS can be **equal to or more relaxed than** the publisher's offered QoS, but not stricter. A `BEST_EFFORT` publisher cannot satisfy a `RELIABLE` subscriber's requirement — the connection simply fails to form, silently, with no exception raised in application code on either side.

### Additional Policies

**Deadline** — the maximum expected period between successive messages; violation triggers a QoS event callback (if registered) rather than blocking or erroring, useful for detecting a stalled publisher.

**Lifespan** — how long a published message remains valid before being considered stale/expired if undelivered, after which it is dropped rather than delivered late.

**Liveliness** — mechanism for a subscriber to detect whether a publisher is still "alive" (actively asserting liveliness), distinct from simply whether messages are arriving — useful for detecting a hung-but-not-crashed publisher process.

These three are less commonly configured in introductory usage than Reliability/Durability/History/Depth, but become relevant in systems with strict real-time monitoring or failure-detection requirements.

### Built-In QoS Presets

Rather than constructing a `QoSProfile` from individual policy values every time, `rclpy`/`rclcpp` provide named presets for common patterns:

```python
from rclpy.qos import qos_profile_sensor_data, qos_profile_system_default

self.create_subscription(Image, 'camera/image', callback, qos_profile_sensor_data)
```

| Preset | Reliability | Durability | Depth | Typical Use |
| --- | --- | --- | --- | --- |
| `qos_profile_sensor_data` | BEST_EFFORT | VOLATILE | 5 | Camera, LIDAR, high-frequency sensor streams |
| `qos_profile_system_default` | RELIABLE | VOLATILE | 10 | General-purpose default |
| `qos_profile_services_default` | RELIABLE | VOLATILE | 10 | Service request/response |
| `qos_profile_parameters` | RELIABLE | VOLATILE | 1000 | Parameter-related topics |

Using a named preset both documents intent clearly in code and reduces the chance of an accidental incompatible mismatch versus hand-constructing profiles on both publisher and subscriber sides independently.

### Diagnosing QoS Incompatibility

```bash
ros2 topic info /topic_name --verbose
```

This reports every publisher's and subscriber's actual QoS profile currently attempting to match on a topic — the primary diagnostic step when a topic shows both a publisher and subscriber present, yet `ros2 topic echo` or the application shows zero messages received. There is no other standard error surface for this failure mode; it must be actively checked for rather than expected to raise an exception.

### QoS Policy Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">QoS Policy Overview (svg_diagram)</text>
<rect x="20" y="45" width="280" height="55" class="box" />
<text x="30" y="65" class="txt">Reliability</text>
<text x="30" y="80" class="txt">RELIABLE (guaranteed, retried)</text>
<text x="30" y="93" class="txt">BEST_EFFORT (no retry)</text>
<rect x="340" y="45" width="280" height="55" class="box" />
<text x="350" y="65" class="txt">Durability</text>
<text x="350" y="80" class="txt">TRANSIENT_LOCAL (late-join gets last)</text>
<text x="350" y="93" class="txt">VOLATILE (no persistence)</text>
<rect x="20" y="115" width="280" height="55" class="box" />
<text x="30" y="135" class="txt">History + Depth</text>
<text x="30" y="150" class="txt">KEEP_LAST(N) - buffer N most recent</text>
<text x="30" y="163" class="txt">KEEP_ALL - bounded by resources</text>
<rect x="340" y="115" width="280" height="55" class="box" />
<text x="350" y="135" class="txt">Deadline / Lifespan / Liveliness</text>
<text x="350" y="150" class="txt">Failure detection, staleness,</text>
<text x="350" y="163" class="txt">and publisher health signals</text>
<rect x="20" y="190" width="600" height="35" class="box" />
<text x="30" y="213" class="txt">Rule: Subscriber may be equal or more relaxed than Publisher, never stricter</text>
<rect x="20" y="235" width="600" height="35" class="box" />
<text x="30" y="258" class="txt">Mismatch -&gt; silent non-delivery, no exception; diagnose via ros2 topic info --verbose</text>
<rect x="20" y="280" width="600" height="30" class="box" />
<text x="30" y="300" class="txt">Presets: qos_profile_sensor_data, qos_profile_system_default, etc.</text>
</svg>

### Common Pitfalls

- Assuming a mismatched QoS configuration will raise an exception or log an obvious error — it produces silent non-delivery, diagnosable only via explicit inspection (`ros2 topic info --verbose`)
- Using `RELIABLE` by default for high-frequency, large-payload sensor data (images, point clouds), incurring unnecessary retry/acknowledgment overhead and potential latency spikes under any transient network congestion
- Forgetting `TRANSIENT_LOCAL` durability for static/rarely-updated topics like maps or robot descriptions, causing a late-joining subscriber (e.g., a visualization tool started after the publisher) to never receive the current value
- Hand-constructing QoS profiles independently on publisher and subscriber sides rather than sharing a named preset or constant, risking an accidental mismatch introduced by future edits to just one side
- Assuming `KEEP_ALL` is always "safer" than `KEEP_LAST` with a bounded depth — unbounded buffering under a persistently slow subscriber can lead to unconstrained memory growth rather than the intended "never lose a message" guarantee

[Inference] The exact default QoS values applied when no profile is explicitly specified, and the precise set of recognized compatibility rules for less commonly used policies (deadline, lifespan, liveliness), can vary subtly by RMW/DDS vendor implementation beneath the ROS2 abstraction, so QoS compatibility for advanced policies should be empirically verified on the specific RMW implementation in use rather than assumed uniform across vendors.

**Related Topics**

- DDS Concepts and RMW Implementations
- Sensor Data QoS Preset and Camera/LIDAR Pipeline Design
- Deadline, Lifespan, and Liveliness in Real-Time Monitoring
- Diagnosing Topic Connectivity with `ros2 topic info --verbose`
- Custom QoS Profiles for Mixed Reliability Systems
## Choosing QoS Profiles for Real Scenarios

### Overview

Selecting a QoS profile is a design decision driven by the actual data characteristics and failure tolerance of a given topic, not a default to apply uniformly. This reference builds directly on the core QoS policies (Reliability, Durability, History/Depth, Deadline, Lifespan, Liveliness) by walking through common ROS2 system topologies and the profile choice each one warrants, along with the reasoning behind that choice.

### Scenario 1: High-Frequency Camera/LIDAR Streams

```python
from rclpy.qos import qos_profile_sensor_data

self.create_publisher(Image, 'camera/image_raw', qos_profile_sensor_data)
```

**Reasoning:** Camera and LIDAR data arrives at high frequency (often 10-60+ Hz) with large payloads. A dropped frame is rarely catastrophic — the next frame arrives almost immediately — while `RELIABLE` delivery's retry/acknowledgment overhead can introduce latency spikes that are worse for downstream perception pipelines than an occasional dropped sample. `BEST_EFFORT` reliability paired with a shallow `KEEP_LAST` depth (the `qos_profile_sensor_data` preset uses depth 5) is the standard choice: prioritize freshness over completeness.

### Scenario 2: Robot Description and Static Maps

```python
from rclpy.qos import QoSProfile, DurabilityPolicy, ReliabilityPolicy, HistoryPolicy

static_qos = QoSProfile(
    depth=1,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL,
    history=HistoryPolicy.KEEP_LAST
)

self.create_publisher(String, 'robot_description', static_qos)
```

**Reasoning:** Data like `/robot_description` (URDF) or `/map` is published once (or rarely) but must be available to any subscriber that connects later — a visualization tool started after the publisher, or a newly launched planning node. `TRANSIENT_LOCAL` durability ensures the middleware retains the last published value and delivers it to late-joining subscribers immediately upon connection, rather than requiring the subscriber to wait indefinitely for the next (possibly nonexistent) publish. `RELIABLE` reliability is appropriate here since the data is low-frequency and correctness matters far more than latency.

### Scenario 3: Command/Control Topics (Velocity Commands, Actuator Setpoints)

```python
cmd_qos = QoSProfile(
    depth=10,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.VOLATILE,
    history=HistoryPolicy.KEEP_LAST
)

self.create_publisher(Twist, 'cmd_vel', cmd_qos)
```

**Reasoning:** A dropped velocity command can mean a robot fails to stop or fails to execute an intended motion — `RELIABLE` delivery is generally warranted. `VOLATILE` durability is typically appropriate here (unlike static description data) since a stale command delivered to a late-joining subscriber could be actively harmful — a robot should not suddenly execute an old, no-longer-relevant velocity command upon a controller node restarting and reconnecting.

### Scenario 4: Diagnostic and Logging Topics

```python
diag_qos = QoSProfile(
    depth=100,
    reliability=ReliabilityPolicy.BEST_EFFORT,
    durability=DurabilityPolicy.VOLATILE,
    history=HistoryPolicy.KEEP_LAST
)
```

**Reasoning:** Diagnostic/health-monitoring topics are typically non-critical to the robot's core control loop — losing an occasional diagnostic sample under load is preferable to that non-critical traffic competing for `RELIABLE` bandwidth with actually safety-relevant topics. A deeper history depth is often useful here specifically because monitoring/logging tools may want a longer look-back window than a real-time control consumer would need.

### Scenario 5: Multi-Robot Systems with Intermittent Connectivity

For topics that must survive transient network interruptions between robots or between a robot and a base station (rather than just a slow subscriber on a stable network), `Lifespan` and `Deadline` policies become relevant alongside the base Reliability/Durability choice:

```python
from rclpy.qos import QoSProfile
from rclpy.duration import Duration

resilient_qos = QoSProfile(
    depth=10,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.VOLATILE,
    lifespan=Duration(seconds=2)
)
```

**Reasoning:** Setting a `Lifespan` ensures that if a message can't be delivered promptly due to a network interruption, it is dropped as stale after the specified duration rather than delivered late once connectivity resumes and confusing downstream logic with an out-of-date value — appropriate when "an old command executed now" is worse than "no command delivered at all."

### Decision Flow for Choosing a Profile

```mermaid
flowchart TD
    A[New topic - what kind of data?] --> B{High-frequency sensor stream?}
    B -->|Yes| C[BEST_EFFORT, KEEP_LAST shallow depth, VOLATILE]
    B -->|No| D{Static/rarely-changing, late subscribers need current value?}
    D -->|Yes| E[RELIABLE, TRANSIENT_LOCAL, KEEP_LAST depth 1]
    D -->|No| F{Safety/command-critical, staleness is harmful?}
    F -->|Yes| G[RELIABLE, VOLATILE, consider Lifespan]
    F -->|No| H[RELIABLE or BEST_EFFORT by criticality, VOLATILE, deeper depth acceptable]
```

### Scenario Comparison Table

| Scenario | Reliability | Durability | Depth | Rationale |
| --- | --- | --- | --- | --- |
| Camera/LIDAR stream | BEST_EFFORT | VOLATILE | Shallow (1-5) | Freshness over completeness |
| Robot description/map | RELIABLE | TRANSIENT_LOCAL | 1 | Late subscribers need current value |
| Velocity/actuator commands | RELIABLE | VOLATILE | Moderate (10) | Delivery matters; staleness is harmful |
| Diagnostics/logging | BEST_EFFORT | VOLATILE | Deep (100+) | Non-critical; longer look-back useful |
| Intermittent multi-robot links | RELIABLE | VOLATILE | Moderate | Add Lifespan to avoid stale delivery |

### Matching Profiles Across Publisher and Subscriber

A profile choice on the publisher side only takes effect if subscribers are configured with a compatible (equal-or-more-relaxed) profile. In practice, a shared constant or named preset used by both sides of a topic avoids drift:

```python
# shared_qos.py, imported by both publisher and subscriber nodes
from rclpy.qos import QoSProfile, ReliabilityPolicy, DurabilityPolicy, HistoryPolicy

ROBOT_DESCRIPTION_QOS = QoSProfile(
    depth=1,
    reliability=ReliabilityPolicy.RELIABLE,
    durability=DurabilityPolicy.TRANSIENT_LOCAL,
    history=HistoryPolicy.KEEP_LAST
)
```

### QoS Decision Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:11px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">QoS Choice by Data Character (svg_diagram)</text>
<rect x="20" y="45" width="140" height="60" class="box" />
<text x="30" y="65" class="txt">Camera/LIDAR</text>
<text x="30" y="80" class="txt">BEST_EFFORT</text>
<text x="30" y="93" class="txt">VOLATILE, shallow</text>
<rect x="180" y="45" width="140" height="60" class="box" />
<text x="190" y="65" class="txt">Map/Description</text>
<text x="190" y="80" class="txt">RELIABLE</text>
<text x="190" y="93" class="txt">TRANSIENT_LOCAL</text>
<rect x="340" y="45" width="140" height="60" class="box" />
<text x="350" y="65" class="txt">Velocity Commands</text>
<text x="350" y="80" class="txt">RELIABLE</text>
<text x="350" y="93" class="txt">VOLATILE</text>
<rect x="500" y="45" width="120" height="60" class="box" />
<text x="510" y="65" class="txt">Diagnostics</text>
<text x="510" y="80" class="txt">BEST_EFFORT</text>
<text x="510" y="93" class="txt">Deep history</text>
<rect x="20" y="130" width="600" height="40" class="box" />
<text x="30" y="152" class="txt">Question: Is freshness more important than completeness? -&gt; BEST_EFFORT</text>
<rect x="20" y="180" width="600" height="40" class="box" />
<text x="30" y="202" class="txt">Question: Do late subscribers need the current value immediately? -&gt; TRANSIENT_LOCAL</text>
<rect x="20" y="230" width="600" height="40" class="box" />
<text x="30" y="252" class="txt">Question: Is a stale/delayed message actively harmful? -&gt; add Lifespan, keep VOLATILE</text>
</svg>

### Common Pitfalls

- Defaulting every topic to `RELIABLE` "to be safe," unintentionally adding retry/latency overhead to high-frequency sensor topics where `BEST_EFFORT` would perform better with no meaningful downside
- Using `VOLATILE` durability for map or configuration-like data, forcing every late-joining subscriber (a restarted visualization tool, a newly launched planning node) to wait for a republish that may never come
- Using `TRANSIENT_LOCAL` for command topics, risking a stale command being delivered to a subscriber that reconnects, which can be actively unsafe depending on the command's semantics
- Choosing a QoS profile per node independently rather than sharing a constant/preset, leading to a mismatch introduced when only one side of a topic is later edited
- Ignoring `Lifespan`/`Deadline` policies for systems with real intermittent connectivity (multi-robot, base-station links), where basic Reliability/Durability alone doesn't address the "delivered very late" failure mode

[Inference] The specific numeric depth values and exact policy combinations recommended for each scenario are general design guidance rather than fixed rules — actual optimal values depend on network characteristics, message size, and consumer processing rate, and should be validated empirically (e.g., via `ros2 topic hz`/`bw` and observed drop rates) for a given deployment rather than applied as universal constants.

**Related Topics**

- Quality of Service Policies Explained
- DDS Concepts and RMW Implementations
- `ros2 topic hz` / `bw` for Empirical QoS Tuning
- Deadline and Liveliness for Failure Detection in Multi-Robot Systems
- Designing Shared QoS Constants Across a Multi-Package System
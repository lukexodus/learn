## Publish-Subscribe and Message-Passing Architectures

### Overview

Publish-subscribe (pub-sub) and message-passing patterns are the dominant inter-process communication paradigm in modern robotics middleware, providing the decoupled, asynchronous communication substrate that layered/modular robotic architectures depend on. Rather than components calling each other directly (tight coupling), publishers emit messages to named channels (topics) without knowledge of who—if anyone—is listening, and subscribers receive messages relevant to their function without knowledge of who produced them. This topic covers the mechanics, design trade-offs, and robotics-specific configuration concerns of this pattern.

### Core Concepts

**Key Points**

- **Publisher**: a node/component that emits messages to a named topic, with no knowledge of subscriber count or identity.
- **Subscriber**: a node/component that registers interest in a topic and receives messages published to it, with no knowledge of publisher identity.
- **Topic**: a named, typed channel—messages published to a topic must conform to a defined message schema (e.g., a `sensor_msgs/LaserScan` message type in ROS).
- **Broker/discovery mechanism**: the underlying infrastructure that matches publishers to subscribers—in ROS 1 this was a centralized master node; in ROS 2 (built on DDS), this is typically decentralized peer discovery.

```mermaid
graph LR
    P1[Lidar Driver Node] -->|publishes /scan| T1((Topic: /scan))
    P2[Camera Driver Node] -->|publishes /image_raw| T2((Topic: /image_raw))
    T1 --> S1[Obstacle Detector Node]
    T1 --> S2[SLAM Node]
    T2 --> S2
    T2 --> S3[Object Classifier Node]
```

**Key Points**

- A single topic can have multiple subscribers (as shown: `/scan` feeds both obstacle detection and SLAM) without the publisher needing any awareness of this fan-out—this is the core decoupling benefit.
- Adding a new subscriber to an existing topic requires no change to the publisher or any existing subscriber, which is what enables incremental system extension (adding a new perception module that consumes existing sensor data) without touching working code.

### Alternative Message-Passing Patterns Alongside Pub-Sub

Pure pub-sub is well-suited to continuous data streams (sensor readings, state estimates) but is a poor fit for request-response or long-running task patterns. Robotics middleware typically supports complementary patterns:

- **Services (request-response)**: synchronous-style call-and-response for operations with a discrete request and reply (e.g., "compute inverse kinematics for this pose" → returns joint angles). Appropriate when the caller needs to block on a specific answer.
- **Actions (goal-oriented, long-running, with feedback)**: for tasks with a duration, intermediate feedback, and cancellation support (e.g., "navigate to this waypoint," which reports progress feedback and can be preempted). Combines aspects of pub-sub (feedback stream) with request-response (goal/result) and adds cancellation semantics that neither pure pattern provides alone.

| Pattern | Use Case | Example |
| --- | --- | --- |
| Topic (pub-sub) | Continuous data streams | Sensor readings, odometry, state estimates |
| Service | Discrete request-response | IK solve, "get current battery level" |
| Action | Long-running, cancelable, with feedback | Navigation goal, manipulation task |

**Key Points**

- Choosing the wrong pattern for a given interaction is a common architectural mistake: implementing a long-running navigation task as a topic-based pub-sub exchange (requiring hand-rolled state tracking for goal/cancel/feedback semantics) reinvents what the action pattern already provides natively.

### Quality of Service (QoS) Configuration

Because robotics systems mix hard-real-time control data with best-effort informational data on the same middleware substrate, per-topic QoS configuration is a first-class architectural concern, not an afterthought.

**Key QoS dimensions (DDS/ROS 2 concepts)**

- **Reliability**: `reliable` (guaranteed delivery, with retransmission) vs. `best_effort` (no retransmission, lower latency, acceptable message loss).
- **Durability**: `volatile` (late-joining subscribers miss prior messages) vs. `transient_local` (late-joining subscribers receive the last published message(s))—important for state/configuration topics where a newly-started node needs the current state immediately, not just future updates.
- **History**: `keep_last(N)` (buffer only the N most recent messages) vs. `keep_all` (buffer everything, subject to resource limits)—relevant for high-frequency sensor topics where only the latest reading matters.
- **Deadline**: maximum expected interval between messages, enabling automatic detection of a publisher that has stopped publishing (useful for detecting a stalled sensor driver).

**Example QoS mismatch failure mode**

```mermaid
sequenceDiagram
    participant Pub as High-rate IMU Publisher (best_effort)
    participant Sub as Control Loop Subscriber (reliable requested)
    Pub->>Sub: Attempt connection
    Note over Pub,Sub: QoS policies incompatible:<br/>reliable subscriber cannot<br/>connect to best_effort publisher
    Sub--xPub: Connection fails silently in DDS discovery
    Note over Sub: Control loop receives no data,<br/>no explicit error raised by default
```

**Key Points**

- QoS policies between a publisher and subscriber must be *compatible* (not necessarily identical, but satisfying compatibility rules)—a reliable-only subscriber cannot receive from a best-effort-only publisher, and this incompatibility can fail silently at the discovery layer if not actively monitored, producing a node that appears healthy but receives no data.
- Because of this failure mode, production robotics systems typically include explicit QoS compatibility validation or monitoring (e.g., checking that expected topic connections actually establish) rather than relying on developers to manually verify every topic's QoS pairing.

### Message Schema Design and Versioning

**Key Points**

- Message definitions (the schema for what fields a topic's messages contain) function as an API contract between decoupled publisher and subscriber—changing a message definition is equivalent to a breaking API change for every consumer of that topic, even though pub-sub's decoupling can make it easy to overlook this.
- Common practice is to version message packages explicitly and follow additive-change discipline where possible (adding new optional fields rather than removing or repurposing existing ones), to avoid silently breaking subscribers that haven't been updated to a new message version.
- For safety-relevant topics, message schema changes should go through the same change-impact and traceability discipline as any other requirement-linked interface change (see cross-domain hardware/software traceability practices), since a schema change can silently alter what a downstream safety-relevant subscriber interprets from the data.

### Timing and Determinism Considerations

Pub-sub's inherent asynchrony introduces timing behavior that must be explicitly reasoned about for real-time control paths:

- **Message queuing and buffering delay**: even with low-latency transport, queue depth and processing backlog can introduce variable latency—reactive control loops relying on pub-sub data need bounded, ideally deterministic, delivery timing.
- **Publisher/subscriber rate mismatch**: a control loop running at 1kHz consuming a sensor topic published at 100Hz needs an explicit strategy (interpolation, hold-last-value, or blocking until new data) rather than an implicit assumption that new data always arrives before it's needed.
- **Clock synchronization across distributed nodes**: timestamped messages from different publishers (e.g., a camera and a lidar) need a common time base for correct sensor fusion—robotics middleware typically provides time synchronization services (e.g., ROS 2's `use_sim_time` for simulation, or PTP/NTP-based synchronization for distributed real hardware) that must be architected in from the start, not retrofitted.

### Architectural Trade-offs of Pub-Sub

**Key Points**

- **Benefit**: strong decoupling enables independent module development, testing (publishing synthetic test data to a topic without needing the real producer), and runtime flexibility (adding/removing subscribers without redeploying publishers).
- **Cost**: implicit dependency structure—because publishers and subscribers don't reference each other directly, understanding a system's actual data-flow dependencies requires either tooling support (topic introspection, dependency graph visualization) or disciplined documentation, since the dependency isn't visible in a single publisher's or subscriber's source code alone.
- **Cost**: harder to reason about end-to-end latency across a chain of topic hops (sensor → perception → planning → control) compared to a direct function-call chain, since each hop introduces its own queuing/serialization/transport delay that must be measured, not just estimated from code inspection.

### Common Anti-Patterns

- **Using topics for request-response interactions**, hand-rolling correlation IDs and reply topics to simulate a service call rather than using the middleware's native service pattern.
- **Publishing high-frequency data with `reliable` + `keep_all` QoS by default**, causing unbounded memory growth or backpressure when a subscriber is slow, where `best_effort` + `keep_last(N)` is usually more appropriate for continuously-updating sensor streams.
- **No monitoring for silent QoS-incompatibility connection failures**, leaving a subscriber silently starved of data with no explicit error surfaced.
- **Treating message schema changes as internal refactors** rather than API-breaking changes requiring coordinated subscriber updates and versioning discipline.
- **Ignoring clock synchronization until sensor fusion bugs appear in the field**, rather than architecting time synchronization as a foundational concern from system design onward.

**Conclusion**

Publish-subscribe and message-passing architectures provide the decoupled communication substrate that layered, modular robotic systems rely on, but this decoupling introduces its own set of concerns that must be deliberately architected rather than assumed: QoS policies must be matched to each topic's actual timing/reliability needs and validated for compatibility, message schemas must be versioned with the same discipline as any API contract, request-response and long-running-task interactions should use the appropriate complementary pattern (services, actions) rather than being forced into pub-sub, and timing/clock-synchronization behavior across the pub-sub graph needs explicit design attention for any real-time control path. [Inference] The specific QoS defaults and topic design conventions in use often follow established patterns from the chosen middleware ecosystem (e.g., ROS 2 common practice) rather than being derived from first principles on each project.

**Related Topics**

- Layered and Modular Architectures for Robotic Systems
- DDS Quality of Service configuration and compatibility rules
- Actions and long-running task management in ROS 2
- Clock synchronization and sensor fusion timing (PTP, `use_sim_time`)
- Requirements Traceability Across Hardware and Software
- Message schema versioning and backward compatibility strategies
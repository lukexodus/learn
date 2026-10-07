## Quality of Service (QoS) Policies and Real-Time Behavior

### Overview

Quality of Service (QoS) policies in ROS 2 are a set of configurable parameters, inherited from the underlying DDS middleware, that govern precisely how data flows between a publisher and a subscriber (or between a service client and server): whether delivery is guaranteed, how much message history is retained, how strictly timing deadlines are enforced, and how liveliness is monitored. Where the general architectural role of DDS was introduced under ROS 2 architectural improvements and DDS middleware, this entry examines QoS specifically as the mechanism by which that DDS foundation is tuned—per individual topic, service, or node—to meet the differing requirements of real-time control loops, best-effort sensor streams, and everything in between within a single running system.

**Key Points**

- QoS is configured per-endpoint (per publisher, subscriber, service client/server), not globally for the whole system
- A publisher and subscriber must have "compatible" QoS settings to connect at all; incompatible settings silently prevent connection rather than raising an error by default
- ROS 2 provides predefined QoS profiles for common use cases, reducing the need to hand-tune every policy from scratch
- Real-time behavior in ROS 2 depends on QoS configuration together with executor design, callback scheduling, and underlying OS/DDS real-time support—QoS alone does not guarantee real-time behavior

### Core QoS Policies

**Reliability**

Governs whether message delivery is guaranteed:

- `RELIABLE`: the DDS layer ensures delivery via acknowledgment and retransmission, at the cost of additional latency and network overhead when packet loss occurs
- `BEST_EFFORT`: messages are sent without delivery guarantees; if a message is lost, it is simply gone, but this avoids the latency cost of retransmission

This is the same reliability trade-off introduced generally for publish-subscribe patterns, now exposed as a concrete, per-topic configurable parameter rather than an abstract design consideration.

**History and Depth**

Governs how many past messages are retained in the middleware's queue for delivery:

- `KEEP_LAST` with a specified `depth`: retains only the most recent $N$ messages, discarding older ones — appropriate for state data where only the latest value matters (a current pose estimate)
- `KEEP_ALL`: retains every message up to resource limits — appropriate where no data loss is acceptable and downstream consumers must process every message (e.g., a sequence of discrete events)

**Durability**

Governs whether messages persist for subscribers that join after publication:

- `VOLATILE`: only currently-active subscribers receive published messages; a late-joining subscriber receives nothing published before it connected
- `TRANSIENT_LOCAL`: the publisher retains recent messages (per its history/depth settings) and delivers them to any subscriber that joins afterward — useful for configuration or map data that a newly-started node needs immediately without waiting for the next publish cycle

**Deadline**

Specifies the maximum acceptable time interval between successive messages on a topic. If a publisher fails to publish within the deadline, or a subscriber fails to receive within the deadline, a deadline-missed event is raised, which application code can use to detect stale data—directly relevant to safety-critical control loops where an overdue sensor reading (a range sensor going silent) must be detected promptly rather than silently continuing to act on stale data.

**Liveliness**

Governs how a participant (publisher or node) asserts that it remains active:

- `AUTOMATIC`: liveliness is inferred from any communication activity on the participant
- `MANUAL_BY_TOPIC`: the publisher must explicitly assert liveliness on a specific topic within the configured `liveliness_lease_duration`

This provides a middleware-native realization of the heartbeat/liveness monitoring concept described generally for distributed fault tolerance, moving what would otherwise require bespoke application-level heartbeat logic into a standardized, configurable middleware feature.

**Lifespan**

Specifies how long a message remains valid after publication; once expired, it is automatically removed from queues and will not be delivered to subscribers, even under `KEEP_ALL` or `TRANSIENT_LOCAL` settings — useful for preventing genuinely stale data (an old sensor reading) from being delivered to a subscriber that connects after significant delay.

```mermaid
graph TD
    Pub["Publisher (svg_diagram)"] -->|QoS: RELIABLE, KEEP_LAST depth=10| Mid["DDS Middleware"]
    Mid -->|deadline monitoring| Check{"Deadline met?"}
    Check -->|yes| Sub["Subscriber receives"]
    Check -->|no| Event["Deadline-missed event raised"]
```

### QoS Compatibility Between Publisher and Subscriber

A publisher and subscriber (or service client and server) can only successfully connect if their QoS settings are compatible according to DDS's request-offered compatibility rules — broadly, a subscriber's *requested* QoS must be satisfiable by the publisher's *offered* QoS (for example, a subscriber requesting `RELIABLE` cannot connect to a publisher offering only `BEST_EFFORT`, since the publisher cannot satisfy the stronger guarantee the subscriber is asking for). This is the concrete mechanism underlying the QoS-mismatch pitfall introduced generally for publish-subscribe patterns: an incompatible pairing does not raise an explicit error in most default configurations — the connection simply never forms, which can present as a confusing "why isn't my subscriber receiving anything" debugging scenario if QoS is not explicitly checked.

| Publisher Offers | Subscriber Requests | Compatible? |
| --- | --- | --- |
| RELIABLE | RELIABLE | Yes |
| RELIABLE | BEST_EFFORT | Yes (stronger guarantee than requested) |
| BEST_EFFORT | RELIABLE | No (cannot satisfy stronger request) |
| BEST_EFFORT | BEST_EFFORT | Yes |

### Predefined QoS Profiles

To reduce the burden of manually tuning every policy for common cases, ROS 2 client libraries provide predefined QoS profiles bundling sensible default combinations:

- **Default profile**: `RELIABLE`, `KEEP_LAST` with a small depth, `VOLATILE` durability — suitable for typical topic communication where occasional latency for reliability is acceptable
- **Sensor data profile**: `BEST_EFFORT`, `KEEP_LAST` with a small depth — suitable for high-frequency sensor streams (camera frames, LiDAR scans) where an occasional dropped message is preferable to retransmission latency, and where the next message will arrive shortly regardless
- **Parameters profile**: tuned for the parameter-service communication pattern (see dependency injection and configuration management for the general role of parameters), typically favoring reliability since parameter values are configuration-critical
- **System default profile**: defers entirely to the underlying RMW/DDS implementation's own defaults rather than ROS 2 imposing its own

Using a predefined profile rather than hand-specifying every field is generally preferable unless a specific, deliberate deviation is needed, since it reduces the risk of an inadvertent incompatibility introduced by an overlooked field.

### Real-Time Behavior: What QoS Does and Does Not Guarantee

**What QoS Configuration Provides**

QoS policies give application developers explicit control over the delivery-guarantee-versus-latency trade-off (`RELIABLE` vs. `BEST_EFFORT`), staleness detection (`DEADLINE`), and liveliness monitoring — all of which are necessary supporting mechanisms for real-time-sensitive robotic control, and represent a significant architectural improvement over ROS 1, which had no equivalent standardized, per-topic QoS control.

**What QoS Alone Does Not Provide**

Configuring `RELIABLE` delivery with a tight `DEADLINE` does not, by itself, guarantee that a message will actually be delivered and processed within a bounded worst-case time. Genuine real-time determinism additionally depends on:

- **Executor and callback scheduling**: how ROS 2's executor schedules callback invocation across multiple subscriptions, services, and timers within a node — callback groups can be configured to control which callbacks may run concurrently versus must be mutually exclusive, directly affecting worst-case latency for any individual callback
- **Underlying OS real-time support**: a standard, non-real-time Linux kernel does not provide bounded worst-case scheduling latency regardless of ROS 2/DDS configuration; genuine hard real-time behavior typically requires a real-time-patched kernel (such as `PREEMPT_RT`) or a dedicated real-time operating system
- **DDS implementation real-time characteristics**: different RMW/DDS implementations (introduced under ROS 2 architectural improvements) have different internal scheduling and memory-allocation behavior, and not all are equally suited to hard real-time deployment — some commercial DDS implementations offer specific real-time-certified configurations that general-purpose open-source implementations may not
- **Memory allocation behavior**: dynamic memory allocation during message handling (a common source of non-deterministic latency) must be minimized or eliminated in the message-handling code path for genuinely deterministic timing, independent of QoS settings

[Inference: the specific combination of kernel configuration, RMW implementation, and application-level coding discipline required for a given real-time guarantee is deployment-specific, and general claims about "ROS 2 is real-time" should be understood as "ROS 2's architecture supports real-time configurations" rather than an unconditional guarantee out of the box.]

```mermaid
graph TD
    QoS["QoS Configuration (svg_diagram)"] --> Nec["Necessary for real-time: delivery guarantees, staleness detection"]
    Exec["Executor/Callback Scheduling"] --> Suf["Also required"]
    OS["Real-Time OS/Kernel Support"] --> Suf
    Mem["Deterministic Memory Handling"] --> Suf
    Nec --> RT["Genuine Real-Time Behavior"]
    Suf --> RT
```

### Worked Example: QoS Tuning Across a Modular Robot Control Stack

Extending the per-module ROS 2 node decomposition introduced for the ROS computation graph, appropriate QoS choices differ meaningfully by topic:



```
Topic: /module_N/neighbor_state
  QoS: RELIABLE, KEEP_LAST depth=1, VOLATILE
  Rationale: Only the latest neighbor state matters (KEEP_LAST depth=1);
  reliability matters because a lost neighbor-state update could cause
  LocalMoveDecision to act on stale connectivity data (see fault tolerance
  through distributed redundancy for the cost of undetected staleness).

Topic: /module_N/raw_connector_sensor
  QoS: BEST_EFFORT, KEEP_LAST depth=5, VOLATILE
  Rationale: High-frequency raw sensor stream; occasional drops are
  acceptable since a fresh reading arrives shortly after, and BEST_EFFORT
  avoids retransmission latency that could otherwise delay the control loop.

Topic: /module_N/gradient_field
  QoS: RELIABLE, KEEP_LAST depth=1, DEADLINE=200ms
  Rationale: A missed deadline here is a meaningful signal — it may
  indicate a neighbor has failed to propagate its field value, feeding
  directly into the heartbeat-style liveness detection described for
  distributed fault tolerance, using DDS's native deadline mechanism
  rather than a hand-rolled application-level timeout.

Service: /module_N/connectivity_check
  QoS: RELIABLE (default service QoS)
  Rationale: A connectivity-preservation decision (see graph-based
  representations of modular robot states) must not silently fail to
  return a result; reliability is non-negotiable for this safety-relevant
  check.
```

This illustrates that QoS tuning is not a one-size-fits-all system setting but a per-topic engineering decision balancing the general reliability/latency/staleness trade-offs against each data stream's specific role in the control architecture.

### Common Pitfalls

- **Assuming default QoS is always appropriate**: The default profile's `RELIABLE` reliability can introduce unacceptable latency for high-frequency sensor topics where `BEST_EFFORT` sensor-data profiles would be more appropriate, while conversely using `BEST_EFFORT` for safety-relevant data can silently drop critical messages
- **Silent connection failure from incompatible QoS**: As described above, mismatched reliability or durability settings between publisher and subscriber prevent connection without an obvious error, making QoS a common source of "why isn't this working" debugging time; the `ros2 topic info --verbose` and `ros2 doctor` command-line tools can help surface QoS mismatches during debugging
- **Conflating QoS configuration with real-time guarantees**: As detailed above, assuming that setting `RELIABLE` and a tight `DEADLINE` is sufficient for hard real-time behavior, without addressing executor scheduling, OS kernel configuration, and memory allocation discipline, is a common architectural misunderstanding
- **Over-retaining history unnecessarily**: Using `KEEP_ALL` or a large `KEEP_LAST` depth for high-frequency topics where only the latest value matters wastes memory and can increase processing latency for no benefit

### Related Topics

- ROS 2 architectural improvements and DDS middleware
- ROS computation graph: nodes, topics, services, and actions
- Real-time executor design and callback group scheduling
- Publish-subscribe and service-oriented patterns
- Fault tolerance through distributed redundancy
- Dependency injection and configuration management
- Composable nodes and intra-process communication
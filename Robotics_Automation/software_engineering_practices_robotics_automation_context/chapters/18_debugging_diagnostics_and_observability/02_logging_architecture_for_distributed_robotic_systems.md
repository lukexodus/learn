## Logging Architecture for Distributed Robotic Systems


### Conceptual Overview

Logging architecture for distributed robotic systems addresses how diagnostic and event data is generated, structured, transported, aggregated, and queried across a system composed of many independently-running processes (nodes) that may span multiple physical machines, onboard computers, and network segments — a structural default in ROS/ROS 2-based robotics, where a single robot commonly runs dozens of nodes for perception, planning, control, and hardware drivers, and a fleet deployment multiplies this across many robots reporting to a central backend.

This differs fundamentally from logging in a single-process application: there is no single log file to `tail`, clocks across nodes may drift or be intentionally simulated (as with ROS's `use_sim_time`), and network partitions between a robot and its base station are a normal operating condition rather than an exceptional failure — logging architecture must degrade gracefully rather than lose data when connectivity is intermittent.

**Key Points**

- A distributed logging architecture has three logically separate concerns: **generation** (what a node emits and in what format), **transport/aggregation** (how logs from many nodes reach a queryable store), and **correlation** (how a human or tool reconstructs a coherent narrative of "what happened" across nodes that only shared indirect causal relationships).
- Robotics-specific difficulty: correlating a log line in a planning node with the exact sensor frame and robot pose that caused it often requires correlating log timestamps against a separate high-frequency data stream (see rosbag below), not just against other logs.

### Structured Logging vs. Plain-Text Logging

Plain-text logs (`"Battery at 42%, entering low power mode"`) are human-readable but require fragile regex parsing for machine analysis. **Structured logging** emits logs as key-value data (commonly JSON), enabling reliable querying, filtering, and aggregation:

```json
{"timestamp": "2026-09-28T14:22:01.512Z", "node": "battery_monitor", "level": "WARN", "event": "low_power_mode_entered", "battery_pct": 42, "robot_id": "batac-unit-07"}
```

```python
import structlog

logger = structlog.get_logger()
logger.warning("low_power_mode_entered", battery_pct=42, robot_id="batac-unit-07")
```

**Key Points**

- Structured logs should include a small, consistent set of fields on every entry — a **correlation ID** (or trace ID), **node/component name**, **severity level**, and **timestamp** with explicit timezone/clock-source — so that downstream aggregation tooling can join logs from unrelated nodes without ad hoc parsing.
- Log message *text* should remain stable across versions when possible (avoid embedding variable data directly in the message string); variable data belongs in structured fields, since alerting rules and saved queries built against message text break silently when message wording changes.

### ROS/ROS 2 Native Logging (rosout / rclcpp logging)

ROS 2's logging framework (`rclcpp::Logger` in C++, `rclpy` logging in Python) publishes log messages both to the process's stdout/stderr and to the `/rosout` topic, making logs available as ROS data that any node can subscribe to:

```cpp
RCLCPP_WARN(this->get_logger(), "Low power mode entered: %d%%", battery_pct);
```

```python
self.get_logger().warn(f"Low power mode entered: {battery_pct}%")
```

Severity levels follow a standard hierarchy: `DEBUG < INFO < WARN < ERROR < FATAL`, independently configurable per-node at runtime via `ros2 param` without requiring a rebuild or restart — important operationally, since enabling `DEBUG` logging fleet-wide by default would overwhelm both bandwidth and storage.

`/rosout` aggregation means a single subscriber node (or `ros2 topic echo /rosout`) can observe log output from every node in the system without needing filesystem access to each process's individual log file — a foundational building block for the aggregation layer discussed below.

### Log Aggregation Architecture

```mermaid
flowchart TD
    subgraph Robot["Onboard (per robot)"]
        A[Perception node] --> D[Local log agent]
        B[Planning node] --> D
        C[Driver node] --> D
        D --> E[Local ring-buffer / disk cache]
    end
    E -->|Batched, when connectivity available| F[Log shipper]
    F -->|Network, possibly intermittent| G[Central ingestion endpoint]
    G --> H[Log storage / index]
    H --> I[Query and dashboard layer]
    H --> J[Alerting rules engine]
```

Common technology choices for the aggregation and storage layers:

- **Fluentd** or **Vector** — lightweight log shippers/agents running on each robot, tailing structured log output and forwarding it in batches, with built-in buffering for intermittent connectivity.
- **Elasticsearch/OpenSearch + Kibana/OpenSearch Dashboards** (the "ELK/EFK stack") — a widely used combination for indexing and querying structured logs at scale.
- **Loki** (Grafana ecosystem) — indexes only log metadata/labels rather than full text, trading some query flexibility for significantly lower storage cost, often favored when log volume from a robot fleet is very high.
- **MQTT** or **ROS 2's own DDS transport** — sometimes used directly as the log transport layer in bandwidth-constrained robotics deployments, rather than a general-purpose logging agent, since the robot may already maintain an MQTT or DDS connection to the backend for telemetry.

### Correlation IDs Across Node and Process Boundaries

**Key Points**

- A correlation ID (or trace ID) is generated once per logical unit of work — e.g., a single navigation goal request — and threaded through every log line emitted by every node involved in servicing that request, including across ROS 2 service/action boundaries where the request-response nature makes threading a ROS 2 `goal_id` (already present in the Action protocol) a natural fit for this purpose.
- Without a correlation ID, reconstructing "why did the robot stop moving at 14:22:01" requires manually cross-referencing timestamps across perception, planning, and control node logs and hoping clocks are sufficiently synchronized — correlation IDs make this a direct query instead of a timestamp-matching exercise.

```python
goal_id = str(uuid.uuid4())
self.get_logger().info(f"Navigation goal received", extra={"correlation_id": goal_id})
# goal_id passed downstream to planning, control nodes via the action request
```

### Distributed Tracing as an Extension of Logging

Where logging answers "what happened," **distributed tracing** (OpenTelemetry being the dominant current standard) answers "how long did each step take and in what causal order," representing a request's full lifecycle as a tree of nested **spans** across process boundaries:

```mermaid
flowchart LR
    A[Span: navigation_goal_total - 850ms] --> B[Span: path_planning - 200ms]
    A --> C[Span: obstacle_check - 50ms]
    A --> D[Span: trajectory_execution - 600ms]
```

[Inference] Full distributed tracing instrumentation is more commonly adopted in the backend/fleet-management portion of a robotics stack (HTTP/gRPC services) than within the onboard real-time control loop itself, since span-based tracing introduces per-call overhead and dependencies (exporters, collectors) that are harder to justify inside a tightly resource-constrained embedded process; onboard components more often rely on lighter-weight structured logging plus rosbag correlation for this reason.

### rosbag as a Complementary Diagnostic Data Source

`ros2 bag record` captures the actual message traffic on specified topics (sensor data, odometry, planned trajectories) to disk, distinct from but complementary to text logs — a rosbag lets a developer replay the exact sensor and state data that were present at the moment a log line was emitted, which text logs alone cannot reconstruct:

```bash
ros2 bag record -o incident_2026_09_28 /rosout /odom /scan /cmd_vel
```

```bash
ros2 bag play incident_2026_09_28
```

**Key Points**

- Recording `/rosout` into the same bag as sensor/state topics means log messages and the data that produced them share a single synchronized timeline during replay, directly solving the correlation problem that plain text-log timestamps alone struggle with.
- Continuous, always-on bagging of all topics is rarely practical due to disk/bandwidth cost; a common pattern is a rolling local buffer (last N minutes retained) combined with an explicit or triggered "save the last N minutes" action when an anomaly (a fault code, an operator report) occurs.

### Log Levels and Sampling for Bandwidth-Constrained Fleets

**Key Points**

- Onboard log verbosity (`DEBUG`) is useful during development and field-issue investigation but is typically reduced to `INFO`/`WARN` for routine fleet operation to conserve onboard storage and uplink bandwidth, with the ability to raise verbosity remotely for a specific robot when investigating a reported issue (rather than fleet-wide, to avoid a bandwidth spike).
- **Log sampling** (emitting only every Nth occurrence of a high-frequency repeated event, or rate-limiting identical log lines) prevents a single misbehaving node from flooding the aggregation pipeline — ROS 2 provides throttled logging macros for exactly this purpose:

```cpp
RCLCPP_WARN_THROTTLE(this->get_logger(), *this->get_clock(), 1000, "Sensor timeout, retrying");
```

This logs at most once per 1000ms regardless of how frequently the underlying condition triggers, distinct from simply lowering the log level, since the event may still be important enough to warrant `WARN` severity, just not at its native frequency.

### Common Pitfalls

- **Unsynchronized clocks across nodes/machines**: without NTP/PTP synchronization (or explicit use of ROS 2's simulated time abstraction in simulation contexts), log timestamps from different machines in the same robot or fleet can disagree by enough to invalidate naive timestamp-based correlation, making correlation IDs (not just timestamps) necessary for reliable cross-node reconstruction.
- **Logging sensitive or high-volume raw sensor data as text**: dumping raw point clouds, images, or full sensor arrays into text logs rather than referencing them (e.g., a rosbag frame ID/timestamp) both bloats log storage disproportionately and is a poor format for that kind of data regardless of volume.
- **No offline/buffered mode for connectivity loss**: a logging architecture that assumes constant connectivity to a central aggregator silently drops all diagnostic data during a network partition — precisely when a robot is most likely to be experiencing or causing a fault requiring investigation — unless local buffering with store-and-forward semantics is designed in from the start.
- **Treating log aggregation as free of PII/operational-security concern**: fleet logs can incidentally capture location data, camera frames, or operational patterns that carry privacy or security sensitivity; retention and access-control policy for the aggregation layer is a governance decision, not purely a technical one, and is often overlooked until an incident forces the question.
- **Alerting on message text rather than structured fields**: alert rules written as substring matches against free-text log messages break silently the next time a developer rewords a log statement for clarity, whereas rules built against a stable structured field (`event: "low_power_mode_entered"`) survive message wording changes.

**Related Topics**

- Distributed tracing implementation with OpenTelemetry across ROS 2 and backend services
- Time synchronization protocols (PTP, NTP) and their role in distributed system observability
- Alerting and on-call practices built on top of aggregated fleet logs
- rosbag storage optimization and selective topic recording strategies
- Log retention policy design balancing diagnostic value against storage cost and privacy exposure
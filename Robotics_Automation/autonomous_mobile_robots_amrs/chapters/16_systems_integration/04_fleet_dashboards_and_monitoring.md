## Fleet Dashboards and Monitoring


### Overview

A **fleet dashboard** is the operator-facing interface that aggregates real-time and historical data from a fleet of Autonomous Mobile Robots (AMRs). **Monitoring** is the underlying pipeline that collects, transports, stores, evaluates, and visualizes telemetry, events, and health signals. Together they let operators see fleet state, detect problems early, intervene safely, and improve performance over time.

Core objectives:

- **Situational awareness:** where every robot is, what it is doing, and whether it is healthy.
- **Operational control:** pause, reroute, reassign, or recover robots from a single interface.
- **Alerting:** notify the right person about faults before they cascade into throughput loss.
- **Analytics:** measure availability, throughput, and utilization to guide capacity and maintenance decisions.
- **Auditability:** retain event history for incident review and compliance.

### Monitoring Architecture

#### Layered Pipeline

```mermaid
flowchart LR
    R1[AMR 1: onboard agents] --> GW[Edge Gateway / Broker]
    R2[AMR 2: onboard agents] --> GW
    RN[AMR N: onboard agents] --> GW
    GW --> ING[Ingestion Service]
    ING --> TSDB[(Time-Series DB)]
    ING --> ES[(Event / Log Store)]
    ING --> RS[(Relational State Store)]
    TSDB --> ALR[Alert Engine]
    ES --> ALR
    RS --> API[Dashboard API]
    TSDB --> API
    ES --> API
    API --> UI[Web Dashboard]
    ALR --> NOTIF[Notification Channels]
    UI --> CMD[Command Service]
    CMD --> GW
```

#### Stage Responsibilities

| Stage | Responsibility | Common Technologies |
| --- | --- | --- |
| Onboard agents | Sample sensors, battery, motors, navigation state; publish structured messages | ROS 2 nodes, custom daemons |
| Transport | Reliable delivery over Wi-Fi/5G with buffering during dropouts | MQTT, WebSocket, gRPC, DDS, Kafka |
| Ingestion | Validate, normalize, timestamp, route to stores | Custom services, Telegraf, Vector, Kafka consumers |
| Storage | Metrics, events, logs, current state | Prometheus, InfluxDB, TimescaleDB, Elasticsearch/Loki, PostgreSQL, Redis |
| Alerting | Evaluate rules and thresholds, deduplicate, route | Prometheus Alertmanager, Grafana Alerting, custom rule engines |
| API | Serve queries and commands to the UI | REST, GraphQL, WebSocket push |
| Dashboard | Visualization and operator interaction | Grafana, React-based custom UIs, Foxglove, vendor consoles |

Technology choices vary by scale, latency needs, and existing infrastructure.

### Telemetry Taxonomy

Separating data types simplifies storage and retention decisions.

#### Data Categories

- **Metrics:** numeric time series sampled at intervals (battery voltage, CPU temperature, speed).
- **State:** the current value of a discrete property (mode, task ID, connection status).
- **Events:** discrete occurrences with a timestamp (task started, docking failed, e-stop pressed).
- **Logs:** free-form or semi-structured text for diagnostics.
- **Traces / spans:** timing of request flows across services (e.g., task allocation latency).
- **Maps and spatial data:** poses, paths, occupancy, and zones.
- **Rich diagnostic data:** rosbag or MCAP recordings, camera snapshots, triggered on anomalies.

#### Recommended Robot Telemetry Fields

| Group | Fields |
| --- | --- |
| Identity | `robot_id`, `fleet_id`, `model`, `software_version`, `map_version` |
| Pose | `x`, `y`, `theta`, `frame_id`, `localization_confidence`, `floor/level` |
| Motion | `linear_velocity`, `angular_velocity`, `odometry_drift_estimate` |
| Power | `soc`, `voltage`, `current`, `battery_temp`, `charging_state` |
| Task | `task_id`, `task_type`, `task_state`, `progress`, `eta` |
| Health | `cpu_load`, `mem_used`, `disk_free`, `motor_temp`, `sensor_status[]` |
| Safety | `e_stop_state`, `protective_field_state`, `safety_fault_code` |
| Network | `rssi`, `latency_ms`, `packet_loss`, `last_seen` |
| Diagnostics | `error_codes[]`, `warning_codes[]`, `uptime_s` |

#### Message Example (JSON)

```json
{
  "robot_id": "amr-017",
  "ts": "2025-01-15T09:32:11.482Z",
  "seq": 88213,
  "pose": { "x": 12.41, "y": 3.07, "theta": 1.571, "frame": "map", "conf": 0.97 },
  "power": { "soc": 0.62, "voltage": 50.8, "charging": false },
  "task": { "id": "t-55021", "state": "EXECUTING", "eta_s": 42 },
  "health": { "cpu": 0.41, "temp_c": 54.0, "faults": [] },
  "net": { "rssi": -58, "latency_ms": 12 }
}
```

### Transport and Data Rates

#### Protocol Selection

| Protocol | Strengths | Considerations |
| --- | --- | --- |
| MQTT | Lightweight, pub/sub, QoS levels, retained messages, last-will for presence | Broker is a central dependency |
| WebSocket | Direct browser push | Needs session management and scaling |
| gRPC (streaming) | Typed schemas, efficient binary encoding | Needs HTTP/2 infrastructure |
| DDS / ROS 2 | Native robot middleware, rich QoS | Discovery traffic over Wi-Fi requires tuning; often bridged to MQTT for cloud |
| Kafka | High-throughput ingestion, replay | Operationally heavier |

#### Rate Management

Bandwidth scales with fleet size $N$, message size $s$, and publish rate $f$:

$$B = N \cdot s \cdot f$$

For $N = 100$, $s = 400$ bytes, $f = 5$ Hz, $B = 200{,}000$ B/s (about 1.6 Mbit/s) before protocol overhead. Common reduction techniques:

- **Tiered rates:** pose at 1-10 Hz, battery at 0.1-1 Hz, diagnostics at 0.01-0.1 Hz.
- **Report-by-exception (deadband):** publish only when a value changes by more than a threshold.
- **Delta and compression:** send diffs; use binary formats (Protobuf, CBOR) or payload compression.
- **Edge aggregation:** compute summaries onboard.
- **Store-and-forward:** buffer locally during network loss and replay with original timestamps.

#### Time Synchronization

Correlating events across robots requires consistent clocks. Use NTP or PTP on robots and servers, and attach both the **source timestamp** (robot clock) and the **ingest timestamp** (server clock). Clock skew can be estimated as $\Delta t = t_{ingest} - t_{source} - \text{latency}$. [Inference] Persistent skew larger than a few hundred milliseconds usually indicates a time-sync fault rather than network delay.

### Dashboard Design

#### Primary Views

**1. Fleet Overview (Map View)**

- Live robot positions on the facility map with heading and state color coding.
- Zones, restricted areas, dock stations, and traffic bottlenecks overlaid.
- Paths and upcoming goals for selected robots.
- Filters by state, fleet group, floor, or task type.

**2. Robot List / Status Table**

- One row per robot with ID, state, SoC, task, last-seen, and active alerts.
- Sortable and filterable; highlights robots needing attention.

**3. Robot Detail View**

- Time-series charts (battery, speed, temperature), event timeline, live logs.
- Sensor health and camera or LiDAR visualization where bandwidth allows.
- Command panel (pause, resume, send to dock, reboot, clear fault).

**4. Task and Mission View**

- Queue depth, pending/active/completed tasks, cycle times, failures with reasons.

**5. Analytics View**

- KPIs over selectable periods with comparison and trend lines.

**6. Alerts and Incidents View**

- Active alerts, acknowledgment status, history, and links to related data.

**7. Infrastructure View**

- Wi-Fi coverage and access-point load, elevator/door integrations, charger status, server health.

#### State Color Convention (Example)

| State | Color | Meaning |
| --- | --- | --- |
| Executing task | Green | Normal operation |
| Idle | Blue | Available, no task |
| Charging | Yellow | Off-duty for charging |
| Warning | Orange | Degraded, attention advised |
| Fault / stopped | Red | Requires intervention |
| Offline | Gray | No recent telemetry |

Do not rely on color alone. Pair with icons or text for accessibility.

#### Design Principles

- **Glanceability:** the top of the dashboard shows fleet-level health in a few numbers.
- **Progressive disclosure:** summary first, drill down to detail on demand.
- **Alert prioritization:** limit simultaneous prominent alerts so real problems stand out.
- **Freshness indicators:** show data age; stale data must be visually distinct from live data.
- **Safe commands:** confirmations, role-based permissions, and audit logging for actions that move robots.
- **Latency awareness:** the operator must know whether displayed positions are live or delayed.

### Key Performance Indicators

#### Availability and Utilization

$$A = \frac{T_{operational}}{T_{total}}$$



$$U = \frac{T_{productive}}{T_{operational}}$$

where $T_{productive}$ is time spent executing tasks, as opposed to idling, charging, or waiting in queues.

#### Reliability Metrics

$$MTBF = \frac{T_{operating}}{N_{failures}} \qquad MTTR = \frac{T_{repair}}{N_{repairs}}$$



$$A_{inherent} = \frac{MTBF}{MTBF + MTTR}$$

#### Throughput and Quality

| KPI | Definition |
| --- | --- |
| Tasks per hour | Completed missions per unit time |
| Mean task cycle time | Assignment to completion |
| Task success rate | Completed divided by attempted |
| Intervention rate | Manual interventions per 1,000 tasks or per operating hour |
| Mean distance between interventions | Distance traveled divided by interventions |
| Idle ratio | Time idle with tasks pending in the queue |
| Blocked / wait time | Time stalled by traffic, doors, or elevators |
| Localization loss events | Count per operating hour |
| Docking success rate | Successful docks divided by attempts |
| Energy per task | kWh consumed per completed mission |

#### Fleet Health Score (Example Composite)

A weighted composite can summarize health for at-a-glance display:

$$H = \sum_{k} w_k \, s_k, \qquad \sum_k w_k = 1, \quad s_k \in [0,1]$$

where $s_k$ are normalized sub-scores (battery, connectivity, faults, localization). The weights are a design decision and should be tuned with operators, since composite scores can hide individual failures.

### Alerting

#### Alert Categories

| Severity | Example | Typical Action |
| --- | --- | --- |
| Critical | Robot in protective stop in a traffic lane, safety fault | Immediate operator response, page on-call |
| High | Battery critical and not heading to dock, localization lost | Prompt intervention |
| Medium | Repeated docking failures, high CPU temperature | Investigate within shift |
| Low / info | Software update available, minor sensor warning | Review during maintenance |

#### Rule Types

- **Threshold:** `battery_temp > 55 C for 2 min`.
- **Absence / heartbeat:** no telemetry for more than 30 s marks the robot offline.
- **Rate-of-change:** SoC dropping faster than expected for the task type.
- **Rate of event:** more than 3 localization losses in 10 minutes.
- **Stuck-state:** same task state for longer than the expected duration.
- **Fleet-level:** more than 20% of robots offline or queue depth above a limit.
- **Anomaly-based:** statistical or learned deviation from baseline. [Speculation] Effectiveness depends heavily on data quality and baseline stability; validate against historical incidents before relying on it.

#### Example Alert Rules (Prometheus Style)

```yaml
groups:
  - name: amr_fleet
    rules:
      - alert: RobotOffline
        expr: time() - amr_last_seen_timestamp_seconds > 30
        for: 10s
        labels: { severity: high }
        annotations:
          summary: "Robot {{ $labels.robot_id }} has not reported for 30s"

      - alert: BatteryCriticalNotDocking
        expr: amr_battery_soc < 0.12 and amr_charging == 0 and amr_task_state != 3
        for: 1m
        labels: { severity: critical }
        annotations:
          summary: "Robot {{ $labels.robot_id }} low battery and not heading to dock"

      - alert: HighMotorTemperature
        expr: amr_motor_temp_celsius > 85
        for: 2m
        labels: { severity: medium }
```

Metric names and semantics here are illustrative and must match the deployed exporter.

#### Alert Hygiene

- **Deduplication and grouping:** collapse repeated alerts from the same root cause.
- **Inhibition:** suppress downstream alerts when an upstream failure (e.g., Wi-Fi outage) already explains them.
- **Hysteresis and `for` durations:** avoid flapping.
- **Ownership and runbooks:** each alert links to a documented response.
- **Acknowledgment and escalation:** unacknowledged critical alerts escalate after a set time.
- **Periodic review:** retire noisy alerts, since alert fatigue reduces response quality.

### Storage and Retention

| Data | Suggested Store | Retention Pattern (Example) |
| --- | --- | --- |
| Current robot state | Redis or PostgreSQL | Latest value only |
| High-rate metrics | Prometheus / InfluxDB / TimescaleDB | Raw for days, downsampled for months |
| Events | PostgreSQL / Elasticsearch | Months to years (audit needs) |
| Logs | Loki / Elasticsearch | Weeks to months |
| Diagnostic bags | Object storage (S3-compatible) | Triggered snapshots, lifecycle rules |

**Downsampling** reduces cost: keep raw samples for a short window, then store 1-minute and 1-hour aggregates (min, max, mean, count). Retention periods depend on regulatory and business requirements.

**Cardinality caution:** labels such as `task_id` on high-frequency metrics can explode series count in time-series databases. Keep high-cardinality identifiers in events or logs instead.

### Implementation Example

#### Robot-Side Telemetry Publisher (ROS 2 to MQTT, Python)

```python
import json
import time
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import BatteryState
from nav_msgs.msg import Odometry
import paho.mqtt.client as mqtt


class TelemetryBridge(Node):
    def __init__(self):
        super().__init__("telemetry_bridge")
        self.declare_parameter("robot_id", "amr-001")
        self.declare_parameter("mqtt_host", "broker.local")
        self.robot_id = self.get_parameter("robot_id").value

        self.client = mqtt.Client(client_id=self.robot_id)
        self.client.will_set(
            f"fleet/{self.robot_id}/presence", json.dumps({"online": False}),
            qos=1, retain=True,
        )
        self.client.connect(self.get_parameter("mqtt_host").value, 1883, keepalive=15)
        self.client.loop_start()
        self.client.publish(
            f"fleet/{self.robot_id}/presence", json.dumps({"online": True}),
            qos=1, retain=True,
        )

        self.soc = None
        self.pose = None
        self.create_subscription(BatteryState, "battery_state", self.on_batt, 10)
        self.create_subscription(Odometry, "odom", self.on_odom, 10)
        self.create_timer(1.0, self.publish_status)  # 1 Hz aggregate

    def on_batt(self, msg):
        self.soc = msg.percentage

    def on_odom(self, msg):
        p = msg.pose.pose.position
        self.pose = {"x": p.x, "y": p.y}

    def publish_status(self):
        payload = {
            "robot_id": self.robot_id,
            "ts": time.time(),
            "soc": self.soc,
            "pose": self.pose,
        }
        self.client.publish(
            f"fleet/{self.robot_id}/status", json.dumps(payload), qos=0
        )


def main():
    rclpy.init()
    rclpy.spin(TelemetryBridge())


if __name__ == "__main__":
    main()
```

**Notes:**

- The MQTT **last-will** message marks the robot offline automatically if the connection drops unexpectedly.
- **Retained** presence messages let a newly connected dashboard learn robot state immediately.
- Production code adds TLS, authentication, reconnection logic, buffering, and schema validation. The `paho-mqtt` constructor signature differs between v1 and v2 of the library, so check the installed version.

#### Topic Namespace Design

```plaintext
fleet/{robot_id}/status        # periodic state, QoS 0
fleet/{robot_id}/events        # discrete events, QoS 1
fleet/{robot_id}/presence      # retained, last-will
fleet/{robot_id}/diagnostics   # low-rate health, QoS 1
fleet/{robot_id}/cmd           # commands to robot, QoS 1
fleet/{robot_id}/cmd/ack       # command acknowledgment
```

#### Grafana Dashboard Panels (Conceptual Queries)

| Panel | Type | Query Concept |
| --- | --- | --- |
| Robots by state | Stat / pie | count of robots grouped by `state` |
| SoC per robot | Bar gauge | latest `amr_battery_soc` |
| Fleet availability | Time series | ratio of operational robots over time |
| Task throughput | Time series | rate of completed tasks per hour |
| Docking failures | Table | events filtered by `type=dock_fail` |
| Offline robots | Table | robots with `last_seen` older than threshold |

For live map views with pose overlays, general-purpose tools need a plugin or a custom front end (for example, a web app using a canvas or WebGL map layer, or a visualization tool such as Foxglove for 3D data).

### Operator Commands and Control Integration

Dashboards are often bidirectional. Command handling requires design care:

- **Idempotency:** a repeated command must not cause a repeated action.
- **Acknowledgment:** track states such as `SENT`, `RECEIVED`, `EXECUTING`, `COMPLETED`, `REJECTED`.
- **Timeouts:** a command not acknowledged in time is flagged and retried or escalated.
- **Authorization:** role-based access control (viewer, operator, engineer, administrator).
- **Audit log:** who commanded what and when.
- **Safety boundary:** dashboards and cloud commands never substitute for the robot's onboard safety functions. Safety-rated stops remain local, and remote commands are treated as advisory inputs to the robot's control stack.

**Typical operator actions:** pause/resume a robot, cancel a task, reassign a task, send to a dock, place in maintenance mode, teleoperation assistance, relocalize with a pose hint, and update zone restrictions.

### Security and Access Control

- **Transport encryption:** TLS for MQTT, WebSocket, and HTTP.
- **Authentication:** per-robot certificates or tokens; user authentication via SSO/OIDC.
- **Authorization:** topic-level access control lists so a robot may publish only to its own namespace.
- **Network segmentation:** separate robot, corporate, and internet networks.
- **Input validation:** the ingestion layer validates schema and range before storing.
- **Secrets management:** keys are rotated and are not embedded in images.
- **Data privacy:** camera streams and location traces of people may fall under privacy regulations; verify requirements for the deployment site.

### Scalability and Reliability of the Monitoring System

- **Horizontal scaling:** partition ingestion by robot ID or fleet.
- **Broker clustering:** avoid a single point of failure for the message layer.
- **Backpressure handling:** drop or downsample low-priority telemetry under load, and never drop safety events.
- **Graceful degradation:** the fleet should continue operating if the dashboard or monitoring stack is unavailable. Monitoring is an observer, not a dependency of core navigation.
- **Self-monitoring:** monitor the monitoring stack itself (broker lag, ingestion errors, disk usage).
- **Multi-site aggregation:** local site servers with upstream aggregation reduce WAN dependence.

### Standards and Interoperability

- **VDA 5050:** an open interface specification between AGV/AMR fleets and a master control system that defines state and order messages over MQTT. Adopting it eases mixed-vendor dashboards. Verify the version supported by each vendor.
- **MassRobotics interoperability standard:** defines data formats for robot status reporting to shared visualization systems. [Unverified] Adoption level varies by vendor, so confirm current specification details before relying on it.
- **OpenTelemetry:** a vendor-neutral standard for traces, metrics, and logs that can be used for service-side observability.
- **ROS 2 diagnostics (`diagnostic_msgs`):** a standard structure for component health that dashboards can consume.

### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Stale positions shown as live | Network lag, dropped messages | Display data age, mark stale after a threshold |
| Alert storm | Cascading failure (e.g., Wi-Fi outage) | Grouping, inhibition, fleet-level root alert |
| Dashboard overload | Too many high-rate streams to the browser | Server-side aggregation, throttled push, viewport-based subscriptions |
| Clock skew misorders events | Unsynchronized clocks | NTP/PTP, dual timestamps |
| Silent robot failure | No heartbeat monitoring | Last-will messages, absence alerts |
| Data loss during outage | No onboard buffering | Store-and-forward queue |
| Unauthorized command | Weak access control | RBAC, audit, per-command confirmation |
| Metric cardinality explosion | High-cardinality labels | Move identifiers to events/logs |

### Validation and Testing

- **Synthetic fleet load tests:** simulate hundreds of robots publishing telemetry to verify ingestion capacity and dashboard responsiveness.
- **Fault injection:** disconnect robots, inject stale data, and delay messages to confirm alerts and stale indicators behave correctly.
- **Alert replay:** run historical data through rules to estimate false-positive and false-negative rates.
- **Usability review:** walk operators through incident scenarios and measure time to detect and time to respond.
- **Failover drills:** shut down the broker or database and verify recovery and data continuity.

Behavior and performance depend on infrastructure, network conditions, and software versions, so validate in an environment representative of production.

### Diagram: Dashboard Information Hierarchy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="sans-serif" font-size="12">
<title>Fleet dashboard information hierarchy (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="24" text-anchor="middle" font-weight="bold">Fleet Dashboard Information Hierarchy (svg_diagram)</text>
<rect x="40" y="46" width="560" height="56" fill="#e8f1fa" stroke="#1f77b4" />
<text x="320" y="70" text-anchor="middle" font-weight="bold">Level 1: Fleet Summary</text>
<text x="320" y="90" text-anchor="middle">Availability | Active alerts | Throughput | Queue depth</text>
<rect x="80" y="126" width="480" height="56" fill="#eaf6ea" stroke="#2ca02c" />
<text x="320" y="150" text-anchor="middle" font-weight="bold">Level 2: Map and Robot List</text>
<text x="320" y="170" text-anchor="middle">Positions | States | SoC | Filters</text>
<rect x="120" y="206" width="400" height="56" fill="#fff4e5" stroke="#ff7f0e" />
<text x="320" y="230" text-anchor="middle" font-weight="bold">Level 3: Robot Detail</text>
<text x="320" y="250" text-anchor="middle">Time series | Events | Logs | Commands</text>
<rect x="160" y="286" width="320" height="56" fill="#fdeaea" stroke="#d62728" />
<text x="320" y="310" text-anchor="middle" font-weight="bold">Level 4: Diagnostics</text>
<text x="320" y="330" text-anchor="middle">Bag files | Sensor views | Traces</text>
<line x1="320" y1="102" x2="320" y2="126" stroke="#333333" />
<line x1="320" y1="182" x2="320" y2="206" stroke="#333333" />
<line x1="320" y1="262" x2="320" y2="286" stroke="#333333" />
</svg>

### Conclusion

Effective fleet dashboards and monitoring rest on a disciplined pipeline: structured telemetry with clear taxonomy, resilient transport with buffering and time synchronization, appropriately chosen storage and retention, actionable alerting with strong hygiene, and interfaces that give operators fast situational awareness with safe, auditable control. The monitoring layer must remain an observer that degrades gracefully, never a dependency of the robots' safety-critical behavior. Outcomes should be measured through KPIs such as availability, intervention rate, and mean time to respond, and validated empirically under production-like load and fault conditions.

### Related Topics

- VDA 5050 message schema and state/order handling
- OpenTelemetry instrumentation for fleet services
- Grafana, Prometheus, and Loki deployment for robotics
- Foxglove and MCAP for diagnostic recording and replay
- Anomaly detection and predictive maintenance on telemetry
- Wi-Fi and 5G coverage monitoring for AMRs
- Digital twins and fleet simulation for what-if analysis
- Alert runbook design and incident response practices
- Role-based access control and audit logging design
- Multi-site fleet aggregation and edge computing
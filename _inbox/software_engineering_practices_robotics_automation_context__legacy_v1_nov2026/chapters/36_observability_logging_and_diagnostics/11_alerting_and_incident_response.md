## Alerting and Incident Response


### Purpose and Scope

Metrics, logs, and traces describe what a robotic system is doing. **Alerting** decides when that information needs a human's attention. **Incident response** is the structured process humans follow once they have it. Together they turn passive observability data into timely, coordinated action.

Robotics and automation add constraints that pure software services do not have:

- **Physical consequences**: A fault can mean a robot blocking an aisle, damaging goods, or endangering people, not just a failed request.
- **Intermittent connectivity**: Robots roam through Wi-Fi dead zones, elevators, and cold storage, so "no data" is ambiguous.
- **Mixed ownership**: Software, mechanical, electrical, and site-operations teams all take part in incidents.
- **On-site responders**: Some fixes require a person standing next to the robot.
- **Fleet scale**: One failing robot is a ticket. Fifty failing robots at one site is an incident.

**Safety boundary (important)**: Alerting and incident-response tooling is a monitoring and coordination layer. It is not a safety function. Protective stops, speed-and-separation monitoring, and emergency stops must be implemented in safety-rated hardware and controllers designed to the standards that apply to your machine and region (for example the ISO 13849 and IEC 61508 families and robot- or vehicle-specific standards). An alert can tell a human that a safety system tripped. It must never be the thing that makes the robot safe.

Behavior, defaults, and configuration keys of the tools below vary by version. Verify against the documentation of the versions you deploy.

---

### Core Concepts

| Term | Definition |
| --- | --- |
| **SLI** (Service Level Indicator) | A measured quantity describing service quality, such as the fraction of missions that complete successfully |
| **SLO** (Service Level Objective) | A target for an SLI over a period, such as 99% of missions succeed over 30 days |
| **Error budget** | The allowed failure amount, $1 - \text{SLO}$ |
| **Alert** | A condition that has been evaluated as true and has been sent to a notification system |
| **Page** | A notification that interrupts a person immediately (phone call, SMS, push) |
| **Ticket** | A non-urgent work item handled during working hours |
| **Severity** | How bad the situation is technically or operationally |
| **Priority** | How urgently work should be scheduled, which can differ from severity |
| **Runbook** | A written procedure linked from an alert that tells a responder how to diagnose and mitigate |
| **Silence** | A temporary, explicit suppression of matching notifications |
| **Inhibition** | Automatic suppression of a dependent alert while a more fundamental alert is firing |
| **Alert fatigue** | Degraded responder attention caused by too many low-value notifications |
| **MTTD / MTTA / MTTR** | Mean time to detect, acknowledge, and recover (or resolve) |

**Refreshers for tools used below**

- **Prometheus** is a time-series database and rule evaluator. It scrapes numeric metrics (counters that only increase, gauges that go up and down, and histograms of distributions) over HTTP.
- **Alertmanager** receives firing alerts from Prometheus, then deduplicates, groups, silences, inhibits, and routes them to receivers such as paging services or chat.
- **`diagnostic_updater` / `diagnostic_aggregator`** are ROS 2 packages. Nodes publish `diagnostic_msgs/DiagnosticArray` messages with status levels OK (0), WARN (1), ERROR (2), STALE (3). The aggregator groups them and publishes on `/diagnostics_agg`.
- **rosbag2** is the ROS 2 recording system, which stores topic data in files (SQLite3 or MCAP) for later analysis.

---

### Alerting Architecture

Prometheus alerting follows a two-component model: Prometheus evaluates rules to decide when an alert is firing, and Alertmanager decides who gets notified and how. [kodekloud](https://notes.kodekloud.com/docs/Prep-Course-Certified-Cloud-Native-Platform-Engineering-CNPE/Observability-and-Operations/Prometheus-Alerting-Rules-AlertManager-and-Notification-Routing/page.md)

```mermaid
flowchart LR
    subgraph Edge["Robot and Site Edge"]
        A["ROS 2 nodes and drivers"] --> B["Diagnostics and metrics exporter"]
        A --> L["Local watchdog and HMI alerts"]
        B --> C["Scrape or remote_write"]
    end
    C --> D["Prometheus or compatible TSDB"]
    D --> E["Rule evaluation"]
    E -->|"firing alerts"| F["Alertmanager"]
    F -->|"group, inhibit, silence, route"| G{"Severity"}
    G -->|critical| H["Pager and on-call"]
    G -->|warning| I["Team chat"]
    G -->|info| J["Ticket queue"]
    F -->|Watchdog| K["External heartbeat monitor"]
    H --> M["Incident response"]
    I --> M
```

#### Detection Latency Budget

The time between a fault and a human notification is the sum of several stages:

$$T_{notify} \lesssim T_{scrape} + T_{eval} + T_{for} + T_{gw} + T_{delivery}$$

where $T_{scrape}$ is the scrape interval, $T_{eval}$ the rule evaluation interval, $T_{for}$ the rule's `for` duration, $T_{gw}$ the Alertmanager `group_wait`, and $T_{delivery}$ the notification provider latency.

**Example**: with 15 s scrape, 15 s evaluation, `for: 2m`, and `group_wait: 30s`:

$$T_{notify} \approx 15 + 15 + 120 + 30 = 180 \ \text{s}$$

plus delivery time. This is a worst-case estimate for sustained faults. It shows that lowering `for` is the most effective lever for faster detection, and also that it raises false-positive risk.

#### Edge vs. Central Evaluation

| Approach | Strengths | Weaknesses |
| --- | --- | --- |
| **Central** (robots send metrics to a cloud or site server that evaluates rules) | One rule set, fleet-wide queries, easy history | Blind during connectivity loss, bandwidth cost |
| **Local** (rules or watchdogs run on the robot or site gateway) | Works offline, fast reaction | Harder to update and audit, limited view of the fleet |
| **Hybrid** (recommended) | Local watchdogs for immediate on-site cues, central rules for fleet analytics and paging | More moving parts to maintain |

---

### What to Alert On in Robotics

Alert on **symptoms** that matter to the mission or to people (the robot stopped, missions fail, localization is lost). Use **causes** (high CPU, one dropped frame) as diagnostic dashboard context unless they predict an imminent symptom.

| Category | Example signals | Typical severity | Typical response |
| --- | --- | --- | --- |
| **Safety-adjacent events** | Emergency stop latched, protective stop count rising, safety controller fault code | Warning to critical (by context) | Notify site lead, investigate cause. The safety system itself already acted |
| **Power** | State of charge low while not charging, predicted depletion, charger faults | Warning | Recall robot to charger, dispatch technician |
| **Perception** | Sensor message age, frame rate drop, lidar/camera dropout, calibration drift | Critical if active in mission | Safe-stop or reroute, inspect sensor |
| **Localization** | Covariance growth, relocalization events, map mismatch | Warning to critical | Assist relocalization, check map version |
| **Navigation** | Repeated recovery behaviors, no progress, goal-failure rate | Warning | Remote assist, clear obstruction |
| **Actuation** | Motor temperature, current spikes, encoder faults, joint tracking error | Warning to critical | Reduce load, schedule maintenance |
| **Compute** | CPU/GPU throttling, memory pressure, disk filling from recordings | Warning | Free space, rebalance workload |
| **Software health** | Node crash loops, lifecycle node not Active, diagnostics ERROR/STALE | Warning to critical | Restart, roll back, collect logs |
| **Connectivity** | Telemetry stale, latency/packet loss, DDS discovery anomalies | Warning | Check Wi-Fi, gateways, VPN |
| **Fleet/business** | Mission failure ratio, throughput drop, queue growth | Critical (SLO burn) | Declare incident, mitigate |
| **Observability pipeline** | Alertmanager unreachable, Prometheus scrape failures, missing heartbeat | Critical | Restore monitoring first |

---

### Instrumenting a ROS 2 System for Alerting

#### Metric Naming and Labeling

- Use base units and descriptive suffixes: `_seconds`, `_ratio`, `_bytes`, `_total` (for counters).
- Examples: `robot_battery_soc_ratio`, `robot_sensor_message_age_seconds`, `robot_navigation_recoveries_total`, `robot_mission_attempts_total`.
- Attach stable identifying labels: `robot_id`, `site`, `fleet`, and where useful `sensor` or `component`.
- Avoid **unbounded label values** (message IDs, timestamps, free-text errors). Each unique label combination creates a new time series, which stresses the database.

#### Example Exporter Node

This `rclpy` node converts aggregated diagnostics and a sensor's message age into Prometheus metrics.

```python
#!/usr/bin/env python3
import time

import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy
from diagnostic_msgs.msg import DiagnosticArray
from sensor_msgs.msg import LaserScan
from prometheus_client import start_http_server, Gauge, Counter

DIAG_LEVEL = Gauge(
    "robot_diagnostic_status_level",
    "Diagnostic level: 0=OK 1=WARN 2=ERROR 3=STALE",
    ["robot_id", "name", "hardware_id"],
)
SENSOR_AGE = Gauge(
    "robot_sensor_message_age_seconds",
    "Seconds since the last message was received from a sensor",
    ["robot_id", "sensor"],
)
SCAN_COUNT = Counter(
    "robot_sensor_messages_total",
    "Messages received per sensor",
    ["robot_id", "sensor"],
)


class RobotMetrics(Node):
    def __init__(self):
        super().__init__("robot_metrics")
        self.declare_parameter("robot_id", "amr-001")
        self.declare_parameter("metrics_port", 9101)
        self.robot_id = self.get_parameter("robot_id").value
        port = int(self.get_parameter("metrics_port").value)

        # Monotonic clock avoids confusion with simulated time or clock jumps.
        self.last_scan_rx = time.monotonic()
        SENSOR_AGE.labels(self.robot_id, "lidar_front").set_function(
            lambda: time.monotonic() - self.last_scan_rx
        )

        sensor_qos = QoSProfile(depth=5, reliability=ReliabilityPolicy.BEST_EFFORT)
        self.create_subscription(LaserScan, "/scan", self._on_scan, sensor_qos)
        self.create_subscription(DiagnosticArray, "/diagnostics_agg", self._on_diag, 10)

        start_http_server(port)  # exposes /metrics for Prometheus to scrape
        self.get_logger().info(f"metrics exporter listening on :{port}")

    def _on_scan(self, _msg):
        self.last_scan_rx = time.monotonic()
        SCAN_COUNT.labels(self.robot_id, "lidar_front").inc()

    def _on_diag(self, msg: DiagnosticArray):
        for status in msg.status:
            # rclpy exposes the `byte` field as a length-1 bytes object.
            level = status.level if isinstance(status.level, int) else status.level[0]
            DIAG_LEVEL.labels(self.robot_id, status.name, status.hardware_id).set(level)


def main():
    rclpy.init()
    node = RobotMetrics()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Design notes**

- Computing message age at scrape time (via `set_function`) means a silent sensor still produces a rising value. A gauge that is only updated in a callback would freeze instead.
- DDS QoS **deadline** and **liveliness** policies can raise events when messages stop arriving. A subscriber that requests a deadline only connects to publishers offering an equal or shorter deadline, so a mismatch silently prevents the connection. Check `ros2 topic info --verbose` after enabling them.
- Prometheus scrapes this node, so `up{job="robot"}` also becomes a basic liveness signal for the exporter itself.
- Other collectors commonly deployed alongside: `node_exporter` for host metrics, container metrics exporters, and GPU exporters. OpenTelemetry is an alternative instrumentation and transport layer.

---

### Alert Rule Design

#### Principles

- **Every page must be actionable, urgent, and real.** If no human action is needed now, it is a ticket or a dashboard item.
- **Alert on user-visible or mission-visible symptoms**, and keep cause-level signals for diagnosis.
- **Attach a runbook.** Every alert should carry a runbook URL. [openskillindex](https://openskillindex.com/skills/pjt222-agent-almanac-configure-alerting-rules)
- **Use `for` durations** so brief spikes do not page. Alerts move through the states Inactive, Pending, and Firing. [openskillindex](https://openskillindex.com/skills/pjt222-agent-almanac-configure-alerting-rules)
- **Add hysteresis** to avoid flapping. For example, fire at less than 15% battery and use `keep_firing_for` (Prometheus 2.42 or later [version-dependent]) so a recovering signal does not rapidly resolve and refire.
- **Condition on context.** A stationary, docked, or maintenance-mode robot should not fire navigation alerts.
- **Aggregate for fleets.** Alert on ratios and counts across robots instead of paging once per robot, and keep per-robot detail in annotations or dashboards.
- **Treat missing data explicitly.** A query like `x > threshold` yields nothing when `x` disappears. Use `absent()`, `absent_over_time()`, or `up == 0` to catch silence.
- **Test rules** like code, and review them regularly to retire stale or noisy ones.

#### Example Rule File

```yaml
# /etc/prometheus/rules/robot_alerts.yml
groups:
  - name: pipeline-health
    interval: 15s
    rules:
      # Always firing. Alertmanager forwards it to an external heartbeat monitor;
      # if the heartbeat stops, the monitoring pipeline itself is broken.
      - alert: Watchdog
        expr: vector(1)
        labels:
          severity: none
        annotations:
          summary: "Always-firing alert proving the alerting pipeline works"

  - name: robot-health
    interval: 15s
    rules:
      - alert: RobotOffline
        expr: |
          up{job="robot"} == 0
          unless on(robot_id) robot_maintenance_mode == 1
        for: 3m
        labels:
          severity: warning
          domain: connectivity
        annotations:
          summary: "Robot {{ $labels.robot_id }} is not reporting telemetry"
          description: "No successful scrape for 3 minutes at site {{ $labels.site }}."
          runbook_url: "https://runbooks.example.com/robot/offline"

      - alert: BatteryLow
        expr: |
          robot_battery_soc_ratio < 0.15
          and on(robot_id, site) robot_charging == 0
        for: 2m
        labels:
          severity: warning
          domain: power
        annotations:
          summary: "Battery low on {{ $labels.robot_id }}"
          runbook_url: "https://runbooks.example.com/robot/battery-low"

      - alert: BatteryDepletionPredicted
        expr: |
          predict_linear(robot_battery_soc_ratio[15m], 900) < 0.05
          and on(robot_id, site) robot_charging == 0
          and on(robot_id, site) robot_mission_active == 1
        for: 3m
        labels:
          severity: warning
          domain: power
        annotations:
          summary: "{{ $labels.robot_id }} predicted to reach <5% battery within 15 minutes"
          runbook_url: "https://runbooks.example.com/robot/battery-prediction"

      - alert: SensorStale
        expr: |
          robot_sensor_message_age_seconds > 0.5
          and on(robot_id) robot_mission_active == 1
        for: 10s
        labels:
          severity: critical
          domain: perception
        annotations:
          summary: "{{ $labels.sensor }} on {{ $labels.robot_id }} stopped publishing"
          description: "Message age is {{ $value | humanizeDuration }} during an active mission."
          runbook_url: "https://runbooks.example.com/robot/sensor-stale"

      - alert: LocalizationDegraded
        expr: robot_localization_covariance_trace > 0.5
        for: 30s
        keep_firing_for: 1m
        labels:
          severity: warning
          domain: localization
        annotations:
          summary: "Localization uncertainty high on {{ $labels.robot_id }}"
          runbook_url: "https://runbooks.example.com/robot/localization"

      - alert: NavigationStuck
        expr: increase(robot_navigation_recoveries_total[10m]) >= 5
        labels:
          severity: warning
          domain: navigation
        annotations:
          summary: "{{ $labels.robot_id }} triggered 5+ recovery behaviors in 10 minutes"
          runbook_url: "https://runbooks.example.com/robot/nav-stuck"

      - alert: DiagnosticsError
        expr: robot_diagnostic_status_level >= 2
        for: 1m
        labels:
          severity: warning
          domain: software
        annotations:
          summary: "Diagnostic '{{ $labels.name }}' is ERROR or STALE on {{ $labels.robot_id }}"
          runbook_url: "https://runbooks.example.com/robot/diagnostics"

      - alert: EmergencyStopLatched
        expr: robot_emergency_stop_active == 1
        for: 5m
        labels:
          severity: warning
          domain: safety-adjacent
        annotations:
          summary: "E-stop on {{ $labels.robot_id }} has been latched for 5 minutes"
          description: "Notification only. The safety system has already stopped the robot."
          runbook_url: "https://runbooks.example.com/robot/estop-latched"

      - alert: DataDiskFillingFast
        expr: predict_linear(node_filesystem_avail_bytes{mountpoint="/data"}[1h], 4 * 3600) < 0
        for: 15m
        labels:
          severity: warning
          domain: compute
        annotations:
          summary: "/data on {{ $labels.instance }} will fill within 4 hours"
          runbook_url: "https://runbooks.example.com/robot/disk-full"
```

**Notes**

- `robot_id` must exist as a label on `up{job="robot"}`. Attach it through static labels or relabeling on the scrape target.
- A robot that is docked or powered off intentionally should be marked via a maintenance or state metric, so `RobotOffline` does not fire.
- Division and ratio expressions produce no result (NaN) when the denominator is zero, so they do not fire during idle periods.

#### SLO Burn-Rate Alerts for Fleet Missions

Threshold alerts on error ratios either react slowly or fire on noise. Burn-rate alerts compare the current error rate to the rate that would exhaust the error budget by the end of the SLO period.

$$\text{burn rate} = \frac{\text{observed error ratio}}{1 - \text{SLO}}$$



$$\text{budget consumed} = \text{burn rate} \times \frac{\text{alert window}}{\text{SLO period}}$$

A widely used multi-window, multi-burn-rate pattern (from the Google SRE Workbook) for a 30-day (720 h) period:

| Burn rate | Long window | Short window | Budget consumed | Action |
| --- | --- | --- | --- | --- |
| 14.4 | 1 h | 5 min | $14.4 \times 1/720 = 2\%$ | Page |
| 6 | 6 h | 30 min | $6 \times 6/720 = 5\%$ | Page |
| 1 | 3 d | 6 h | $1 \times 72/720 = 10\%$ | Ticket |

The short window makes the alert stop firing quickly once the problem is fixed. The long window prevents paging on brief blips.

**Example**: a fleet mission-success SLO of 99% (budget 1%):

```yaml
groups:
  - name: fleet-slo
    rules:
      - record: fleet:mission_error_ratio:rate5m
        expr: sum(rate(robot_mission_failures_total[5m])) / sum(rate(robot_mission_attempts_total[5m]))
      - record: fleet:mission_error_ratio:rate30m
        expr: sum(rate(robot_mission_failures_total[30m])) / sum(rate(robot_mission_attempts_total[30m]))
      - record: fleet:mission_error_ratio:rate1h
        expr: sum(rate(robot_mission_failures_total[1h])) / sum(rate(robot_mission_attempts_total[1h]))
      - record: fleet:mission_error_ratio:rate6h
        expr: sum(rate(robot_mission_failures_total[6h])) / sum(rate(robot_mission_attempts_total[6h]))

      - alert: MissionSuccessFastBurn
        expr: |
          fleet:mission_error_ratio:rate1h > (14.4 * 0.01)
          and fleet:mission_error_ratio:rate5m > (14.4 * 0.01)
        labels:
          severity: critical
          domain: fleet
        annotations:
          summary: "Fleet mission failure rate is burning error budget 14x too fast"
          runbook_url: "https://runbooks.example.com/fleet/mission-slo"

      - alert: MissionSuccessSlowBurn
        expr: |
          fleet:mission_error_ratio:rate6h > (6 * 0.01)
          and fleet:mission_error_ratio:rate30m > (6 * 0.01)
        labels:
          severity: critical
          domain: fleet
        annotations:
          summary: "Fleet mission failure rate is burning error budget 6x too fast"
          runbook_url: "https://runbooks.example.com/fleet/mission-slo"
```

For low mission volumes, a handful of failures can dominate the ratio. Consider adding a minimum-volume condition (`and sum(rate(robot_mission_attempts_total[1h])) > some_floor`).

---

### Alertmanager Configuration

#### Timing Semantics

- `group_wait` is how long Alertmanager waits before sending the first notification for a new group, so related alerts can be batched. [oneuptime](https://oneuptime.com/blog/post/2026-02-20-prometheus-alertmanager-routing/view)
- `group_interval` is the wait before sending an update about new alerts in an existing group. [oneuptime](https://oneuptime.com/blog/post/2026-02-20-prometheus-alertmanager-routing/view)
- `repeat_interval` is the wait before resending a notification for alerts that are still firing. [oneuptime](https://oneuptime.com/blog/post/2026-02-20-prometheus-alertmanager-routing/view)
- Inhibition rules let one firing alert mute others, for example muting warnings when the same alert is already critical. [github](https://github.com/pdf/alertmanager)

#### Example Configuration

```yaml
# /etc/alertmanager/alertmanager.yml
global:
  resolve_timeout: 5m

templates:
  - /etc/alertmanager/templates/*.tmpl

route:
  receiver: fleet-ops-slack
  group_by: [alertname, site]      # one notification per alert type per site
  group_wait: 30s
  group_interval: 5m
  repeat_interval: 4h
  routes:
    # Heartbeat for the alerting pipeline itself. Matched first, never continues.
    - matchers: [alertname="Watchdog"]
      receiver: heartbeat
      group_wait: 0s
      group_interval: 1m
      repeat_interval: 1m

    # Critical: page the on-call engineer, and also post to chat.
    - matchers: [severity="critical"]
      receiver: oncall-pager
      group_wait: 10s
      repeat_interval: 30m
      continue: true

    - matchers: [severity=~"critical|warning"]
      receiver: fleet-ops-slack

    - matchers: [severity="info"]
      receiver: ticket-webhook
      repeat_interval: 24h

receivers:
  - name: oncall-pager
    pagerduty_configs:
      - routing_key_file: /etc/alertmanager/secrets/pagerduty_routing_key
        send_resolved: true
        severity: '{{ .CommonLabels.severity }}'
        description: '{{ template "robot.slack.title" . }}'

  - name: fleet-ops-slack
    slack_configs:
      - api_url_file: /etc/alertmanager/secrets/slack_webhook_url
        channel: '#fleet-ops-alerts'
        send_resolved: true
        title: '{{ template "robot.slack.title" . }}'
        text: '{{ template "robot.slack.text" . }}'

  - name: ticket-webhook
    webhook_configs:
      - url: https://tickets.example.com/hooks/alertmanager
        send_resolved: true

  - name: heartbeat
    webhook_configs:
      - url: https://heartbeat.example.com/ping/REPLACE_WITH_TOKEN
        send_resolved: false

inhibit_rules:
  # A site-wide network outage explains per-robot offline alerts at that site.
  - source_matchers: [alertname="SiteNetworkOutage"]
    target_matchers: [alertname=~"RobotOffline|RobotTelemetryStale"]
    equal: [site]

  # A latched e-stop explains why navigation and missions are not progressing.
  - source_matchers: [alertname="EmergencyStopLatched"]
    target_matchers: [alertname=~"NavigationStuck|MissionStalled"]
    equal: [robot_id]

  # If critical, suppress the warning version of the same alert for the same robot.
  - source_matchers: [severity="critical"]
    target_matchers: [severity="warning"]
    equal: [alertname, robot_id]

time_intervals:
  - name: planned-maintenance-window
    time_intervals:
      - weekdays: ['sunday']
        times:
          - start_time: '02:00'
            end_time: '04:00'
```



```
{{ define "robot.slack.title" -}}
[{{ .Status | toUpper }}{{ if eq .Status "firing" }}:{{ .Alerts.Firing | len }}{{ end }}] {{ .CommonLabels.alertname }} @ {{ .CommonLabels.site }}
{{- end }}

{{ define "robot.slack.text" -}}
{{ range .Alerts -}}
*{{ .Labels.robot_id }}*: {{ .Annotations.summary }}
<{{ .Annotations.runbook_url }}|Runbook>
{{ end }}
{{- end }}
```

**Notes**

- `matchers` is the current syntax. Older configurations use `match` / `match_re`, which are deprecated in recent versions [version-dependent].
- Keep secrets in files (`*_file` options) and out of version control.
- Grouping by `site` collapses a site-wide problem into a single notification instead of dozens.
- Keep the most critical routes first in the routing tree, and review routing configuration regularly to remove stale or noisy alerts. [kodekloud](https://notes.kodekloud.com/docs/Prep-Course-Certified-Cloud-Native-Platform-Engineering-CNPE/Observability-and-Operations/Prometheus-Alerting-Rules-AlertManager-and-Notification-Routing/page.md)
- If every label listed under `equal` is missing from both the source and target alerts, an inhibition rule can match unexpectedly. Make sure the labels exist on both sides.
- To apply the planned-maintenance window, reference it from a route using `mute_time_intervals: [planned-maintenance-window]`. For ad hoc maintenance, prefer explicit silences, which have an author, a reason, and an expiry.

#### Operating Alertmanager with `amtool`

```bash
amtool check-config alertmanager.yml
amtool config routes test --config.file=alertmanager.yml severity=critical site=warehouse-3
amtool alert query
amtool silence add site="warehouse-3" alertname=~"Robot.*" \
  --duration=2h --author="jdoe" --comment="Planned Wi-Fi AP replacement, change CHG-1042"
amtool silence query
amtool silence expire <SILENCE_ID>
```

---

### Testing Alerting

#### Static and Unit Tests

`promtool check rules` validates rule syntax and `amtool check-config` validates Alertmanager configuration. Unit tests exercise rules against synthetic time series: [openskillindex](https://openskillindex.com/skills/pjt222-agent-almanac-configure-alerting-rules)

```yaml
# tests/robot_alerts_test.yml
rule_files:
  - ../rules/robot_alerts.yml

evaluation_interval: 15s

tests:
  - interval: 15s
    input_series:
      - series: 'robot_battery_soc_ratio{robot_id="amr-001", site="warehouse-3"}'
        values: '0.40 0.30 0.14+0x40'
      - series: 'robot_charging{robot_id="amr-001", site="warehouse-3"}'
        values: '0+0x40'
    alert_rule_test:
      - eval_time: 5m
        alertname: BatteryLow
        exp_alerts:
          - exp_labels:
              severity: warning
              domain: power
              robot_id: amr-001
              site: warehouse-3
            exp_annotations:
              summary: "Battery low on amr-001"
              runbook_url: "https://runbooks.example.com/robot/battery-low"
```

```bash
promtool check rules rules/robot_alerts.yml
promtool test rules tests/robot_alerts_test.yml
```

Include a test where the condition does **not** hold (for example the robot is charging) and expect no alert.

#### Fault Injection and Game Days

Run these in simulation or a staging environment, and never near people on a production floor without the site's approval.

```bash
# Degrade the network path for a test robot
sudo tc qdisc add dev wlan0 root netem delay 200ms loss 5%
sudo tc qdisc del dev wlan0 root

# Stop a driver to trigger SensorStale and diagnostics alerts
ros2 lifecycle set /lidar_driver deactivate

# Simulate a crash loop
sudo systemctl kill -s SIGKILL nav_stack.service
```

Verify the whole path: the alert fires, it routes to the right receiver, the page arrives, the runbook link works, and the responder can act. Game days also train responders and expose gaps in runbooks and access.

---

### Edge and Connectivity Considerations

#### Telemetry Transport

- **Scrape (pull)** works for robots on a reachable network. Behind NAT or cellular links it is often impractical.
- **Remote write / agent mode** has the robot or site gateway scrape locally and forward samples to a central store. Buffering is bounded, so long outages can lose data. The flag or mode name depends on the Prometheus version.
- The Pushgateway targets short-lived batch jobs and is a poor fit for long-running robot state because stale series persist.
- Keep robot clocks synchronized (chrony or PTP). Skewed timestamps corrupt `rate()`, `increase()`, and incident timelines.

#### Distinguishing "Offline" from "Idle"

A missing series is ambiguous. Combine signals:

```promql
# Telemetry silent for 5 minutes, excluding robots in maintenance or docked-off states
absent_over_time(up{job="robot", robot_id="amr-001"}[5m])

# Last-known sample age per robot, for fleet-wide staleness
time() - timestamp(robot_battery_soc_ratio) > 300
```

Publish an explicit `robot_state` or `robot_maintenance_mode` metric so rules can exclude planned downtime.

#### On-Robot Watchdogs

A local supervisor restarts failed processes and raises a local signal even without network access:

```ini
# /etc/systemd/system/nav_stack.service
[Unit]
Description=Navigation stack
StartLimitIntervalSec=300
StartLimitBurst=5
OnFailure=robot-fault-notify@%n.service

[Service]
Type=notify
ExecStart=/opt/robot/bin/nav_stack
Restart=on-failure
RestartSec=2
WatchdogSec=10
NotifyAccess=main

[Install]
WantedBy=multi-user.target
```

The process must periodically call `sd_notify("WATCHDOG=1")`. If it stops, systemd restarts it. The `OnFailure=` unit can switch on a tower light, display a message on the HMI, or enqueue a store-and-forward event.

**Key Points**

- Crash loops (repeated restarts) deserve their own alert, because a successful restart can hide a persistent fault.
- Local indicators (lights, audible tones, HMI banners) are essential for on-site staff when cloud paths are down.

---

### Notification Channels and On-Call Tooling

| Severity | Channel | Expectation |
| --- | --- | --- |
| Critical | Phone call, SMS, or push via an on-call platform | Acknowledge within minutes, 24/7 |
| Warning | Team chat channel with robot/site context | Handled within working hours or shift |
| Info | Ticket queue or dashboard | Reviewed during planning |

On-call platforms provide schedules, escalation policies, and acknowledgement tracking. Alertmanager integrates with several of them directly or via webhooks. Examples include PagerDuty and Jira Service Management / Compass, along with various incident-management and ChatOps products.

**Vendor lifecycle note**: Atlassian stopped selling Opsgenie on June 4, 2025, and support ends on April 5, 2027, with Jira Service Management and Compass as the migration targets. After the end-of-support date, access is shut off and data that was not migrated is deleted. If your Alertmanager configuration or runbooks reference Opsgenie, plan the migration early. Also verify the maintenance status of any open-source on-call tool before adopting it. [adaptavist](https://www.adaptavist.com/blog/atlassian-opsgenie-availability-changes-effective-june-4-2025)[atlassian](https://www.atlassian.com/hu/licensing/opsgenie)

**Escalation policy design**

1. **Primary on-call** is notified immediately.
2. If unacknowledged after a short timeout (commonly 5 to 10 minutes), notify the **secondary**.
3. If still unacknowledged, notify the **engineering or operations manager**.
4. For robotics, add a parallel path to the **on-site responder** (field technician, site supervisor) when physical intervention is likely.

**Sustainable on-call**

- Track pages per shift. A commonly cited guideline is to keep actionable incidents per shift low enough that each can be investigated properly, such as a couple per 12-hour shift [Unverified as a universal target, tune to your context].
- Provide clear handoffs, compensation or time off, and a path to fix recurring noise.
- Do not make one engineer the only person who knows a subsystem.

---

### Incident Response

#### Lifecycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 300" role="img" aria-label="Incident lifecycle">
<rect x="0" y="0" width="880" height="300" fill="#f8f9fb" stroke="#c9ced6" />
<text x="440" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Incident Lifecycle (svg_diagram)</text>
<rect x="10" y="60" width="156" height="120" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="88" y="88" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">Detect</text>
<text x="88" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">Alert, operator report,</text>
<text x="88" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">customer call</text>
<rect x="186" y="60" width="156" height="120" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="264" y="88" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">Triage</text>
<text x="264" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">Secure the area,</text>
<text x="264" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">declare, set severity</text>
<rect x="362" y="60" width="156" height="120" rx="8" fill="#fee2e2" stroke="#dc2626" />
<text x="440" y="88" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">Mitigate</text>
<text x="440" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">Safe-stop, rollback,</text>
<text x="440" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">teleop fallback</text>
<rect x="538" y="60" width="156" height="120" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="616" y="88" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">Resolve</text>
<text x="616" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">Confirm recovery,</text>
<text x="616" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">restore autonomy</text>
<rect x="714" y="60" width="156" height="120" rx="8" fill="#f3e8ff" stroke="#9333ea" />
<text x="792" y="88" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">Review</text>
<text x="792" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">Blameless postmortem,</text>
<text x="792" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">action items</text>
<line x1="166" y1="120" x2="184" y2="120" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="342" y1="120" x2="360" y2="120" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="518" y1="120" x2="536" y2="120" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="694" y1="120" x2="712" y2="120" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<path d="M 792 180 L 792 240 L 88 240 L 88 182" fill="none" stroke="#374151" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<text x="440" y="264" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1f2937">Feedback: new or tuned alerts, updated runbooks, added safeguards</text>
</svg>

#### Triage Flow

```mermaid
flowchart TD
    A["Alert acknowledged"] --> B{"Anyone at physical risk or robot behaving unsafely?"}
    B -->|Yes| C["Secure area, stop affected robots, notify site safety lead"]
    B -->|No| D{"Scope: one robot, one site, or fleet?"}
    C --> D
    D -->|One robot| E["Check diagnostics, recent logs, telemetry"]
    D -->|Site or fleet| F["Declare incident, assign roles"]
    F --> G{"Recent change? release, map, config, firmware"}
    G -->|Yes| H["Halt rollout, roll back, verify"]
    G -->|No| I["Check shared dependencies: network, fleet manager, compute, time sync"]
    E --> J{"Mitigated?"}
    H --> J
    I --> J
    J -->|No| K["Escalate, add SMEs, consider degraded modes"]
    K --> D
    J -->|Yes| L["Monitor, resolve, schedule review"]
```

**Safety comes first**: In a physical system, the first question is whether people or equipment are at risk. Secure the environment before diagnosing the software.

#### Severity Levels

The thresholds below are illustrative. Define your own and write them down.

| Level | Definition | Examples | Response |
| --- | --- | --- | --- |
| **SEV1** | Injury, near miss, or uncontrolled robot behavior; or fleet-wide halt at a critical site | Robot moves unexpectedly, safety system tripped with unknown cause, all robots stopped during peak operations | Page immediately, appoint an Incident Commander, secure the area, notify leadership |
| **SEV2** | Major degradation; a large share of the fleet unavailable or an SLA at risk | Localization failures across a site, fleet manager degraded | Page, assemble responders, regular updates |
| **SEV3** | Limited impact with a workaround | Single robot or non-critical subsystem failing | Handle during the shift, chat notification |
| **SEV4** | Minor or cosmetic | Dashboard glitch, low-risk warning | Ticket |

Severity is set at declaration and can be raised or lowered as facts emerge. When uncertain, declare higher and downgrade later.

#### Roles

| Role | Responsibilities |
| --- | --- |
| **Incident Commander (IC)** | Owns the response, makes decisions, assigns work, does not debug hands-on |
| **Operations Lead** | Directs technical investigation and mitigation |
| **Communications Lead** | Sends stakeholder updates on a regular cadence (internal, customer sites) |
| **Scribe** | Keeps a timestamped log of actions, findings, and decisions |
| **Site / Safety Lead** | On-site authority for physical safety, access, and manual intervention |
| **Subject-Matter Experts** | Perception, navigation, controls, networking, hardware, as needed |

Small teams combine roles. The IC and Scribe should still be separate people during a SEV1 or SEV2.

**Communication cadence** (illustrative): SEV1 updates every 15 minutes, SEV2 every 30 minutes. Each update states current impact, what is known and unknown, actions underway, and the next update time.

#### Mitigation Toolbox

| Action | Use when | Risk or note |
| --- | --- | --- |
| Stop or park affected robots through the fleet manager | Cause unknown or physical concern | Throughput loss. Park in locations that do not block others |
| Pause dispatch (fleet-wide hold) | Systemic fault | Robots may be stranded in aisles |
| Roll back software, map, or configuration | Incident began after a change | Check compatibility of maps, databases, and firmware |
| Halt a staged rollout (OTA, canary) | Canary shows regression | Needs rollout tooling with pause and rollback |
| Degrade to safe mode (reduced speed, restricted zones) | Partial capability remains | Validate that the mode is actually safe for the situation |
| Switch to teleoperation or manual process | Autonomy unreliable | Latency, operator capacity, training |
| Restart a node or lifecycle transition | Transient fault | Capture evidence first, because restarts destroy state |
| Close or geofence an area | Localized hazard | Coordinate with site operations |
| Fail over compute or network | Hardware or path failure | Test failover regularly, because untested failover often fails |

#### Evidence Preservation

Capture data before restarting or rolling back, and note exactly what you changed.

```bash
# Snapshot recent data from a running snapshot-mode recorder (rosbag2; version-dependent)
ros2 service call /rosbag2_recorder/snapshot rosbag2_interfaces/srv/Snapshot "{}"

# System and process logs
journalctl -u nav_stack --since "-30min" > nav_stack.log
journalctl -k --since "-30min" > kernel.log

# ROS environment report and node state
ros2 doctor --report > ros2_doctor.txt
ros2 lifecycle get /lidar_driver
ros2 topic info /scan --verbose

# Version identity of what was running
git -C /opt/robot rev-parse HEAD
docker ps --format '{{.Image}} {{.Status}}'
```

Record software versions (commit hash, container digests), firmware versions, map version, calibration files, and environmental notes (lighting, floor condition, Wi-Fi coverage). Retention and privacy rules may apply to recordings that contain camera or audio data.

#### Runbook Template

```markdown
# Runbook: SensorStale (lidar_front)

## Summary
What the alert means and why it matters to the mission.

## Impact
Which robots, missions, or people are affected. Whether safety systems are involved.

## Immediate Actions (first 5 minutes)
1. Confirm the robot is stopped or in a safe state. If not, trigger a safe stop via the fleet manager.
2. Check the dashboard "Robot Health" for the robot_id in the alert.
3. Check whether other robots on the same site show the same alert (site-wide cause).

## Diagnosis
- Is the driver node Active? ros2 lifecycle get /lidar_driver
- Is the device present? ls /dev/ttyUSB* and dmesg | tail
- Is the network link up (for Ethernet lidars)? ping the sensor address.
- Did a deploy, config change, or reboot happen in the last hour?

## Mitigation
- Restart the driver lifecycle node (capture logs first).
- If persistent, swap to the secondary sensor profile or remove the robot from service.

## Escalation
- Perception on-call after 15 minutes without progress.
- Site technician for physical inspection (connectors, cable, mount).

## Verification
- robot_sensor_message_age_seconds below 0.1 for 5 minutes.
- Robot completes a test mission.

## Links
Dashboards, previous incidents, vendor support contacts.
```

#### Blameless Postmortem

A postmortem examines how the system and process allowed an incident, without assigning blame to individuals. People who fear blame hide information, which makes later incidents worse.

**Template sections**

1. **Summary**: What happened, in plain language.
2. **Impact**: Duration, number of robots/missions, customer effect, any safety implications.
3. **Timeline**: Timestamped sequence with timezone (detection, acknowledgement, key decisions, mitigation, resolution).
4. **Contributing factors**: Technical, process, and organizational. Avoid a single "root cause" framing when several factors combined.
5. **What went well / what went poorly / where we got lucky**.
6. **Detection and response assessment**: Did alerts fire? Were they timely? Was the runbook useful?
7. **Action items**: Each with an owner, priority, and due date, categorized as prevent, detect, mitigate, or process.
8. **Follow-up tracking**: A recurring review confirms completion.

**Feeding back into alerting**: Each postmortem should yield one or more of: a new alert for a gap, a tuned threshold or `for` duration, a deleted noisy alert, an updated runbook, or an automated mitigation. Some incidents may also require reporting to customers, insurers, or regulators, depending on jurisdiction and contracts. Check with the responsible safety and legal functions.

---

### Measuring and Improving the Process

**Response metrics**

$$\text{MTTD} = \frac{1}{n}\sum_{i=1}^{n}\left(t^{detect}_i - t^{start}_i\right)$$



$$\text{MTTA} = \frac{1}{n}\sum_{i=1}^{n}\left(t^{ack}_i - t^{page}_i\right)$$



$$\text{MTTR} = \frac{1}{n}\sum_{i=1}^{n}\left(t^{resolve}_i - t^{start}_i\right)$$

"MTTR" is ambiguous in practice (repair, recovery, respond, resolve), so define it explicitly. Means are sensitive to outliers, so also track medians and percentiles.

**Alert quality**

$$\text{Alert precision} = \frac{\text{actionable alerts}}{\text{total alerts}}$$

Also track pages per on-call shift, the fraction of alerts with runbooks, repeat offenders (alerts firing frequently without action), and incidents detected by customers or operators before monitoring (a sign of detection gaps).

**Review cadence**: A short weekly alert review (top noisy alerts, silences that never expire, unacknowledged pages) and a quarterly game day keep the system healthy.

---

### Common Pitfalls and Anti-Patterns

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Paging on causes (CPU > 80%) | Noise, no user impact | Alert on symptoms, graph causes |
| No `for` duration or hysteresis | Flapping alerts | Add `for`, `keep_firing_for`, or separate thresholds |
| Alert with no runbook or owner | Slow, inconsistent response | Require `runbook_url` and routing labels in CI |
| Per-robot pages during site-wide outage | Page storm | Group by `site`, add inhibition rules |
| Silencing without expiry or reason | Hidden failures | Always set duration, author, comment |
| Ignoring missing data | Silent failures go unnoticed | Use `up`, `absent()`, and heartbeats |
| Unbounded label values | High cardinality, slow queries | Keep labels low-cardinality and stable |
| Monitoring only the happy path | Blind to degraded modes | Instrument recovery behaviors and fallbacks |
| Treating alerts as safety functions | Unsafe dependence on a non-safety path | Keep safety in safety-rated systems |
| Restarting before capturing evidence | Lost diagnostic data | Snapshot logs and bags first |
| Untested escalation paths | Pages that reach nobody | Test pages and run game days |
| Postmortems without follow-through | Repeat incidents | Track action items to completion |
| Alerting pipeline has no monitor | Silent monitoring outage | Watchdog heartbeat to an external service |

---

### Best Practices Checklist

- Define SLIs and SLOs for missions, availability, and safety-adjacent behavior, and use burn-rate alerts for fleet-level objectives.
- Page only for urgent, actionable, mission- or safety-relevant conditions.
- Give every alert a severity, an owner (`team` label), a summary, and a runbook link.
- Use consistent labels (`robot_id`, `site`, `fleet`, `domain`) across metrics, logs, and alerts.
- Test rules with `promtool`, test routing with `amtool`, and rehearse with fault injection.
- Include local, offline-capable indicators for on-site staff.
- Monitor the monitoring pipeline with a heartbeat.
- Pre-authorize and rehearse mitigation actions (stop fleet, rollback, teleop).
- Preserve evidence before disruptive mitigation.
- Run blameless postmortems and convert findings into alert and runbook improvements.
- Keep on-call sustainable, with clear escalation and handoffs.

**Key Points**

- Prometheus decides when an alert fires, and Alertmanager decides who is notified and how, so tune detection and routing separately. [kodekloud](https://notes.kodekloud.com/docs/Prep-Course-Certified-Cloud-Native-Platform-Engineering-CNPE/Observability-and-Operations/Prometheus-Alerting-Rules-AlertManager-and-Notification-Routing/page.md)
- Worst-case notification delay is roughly $T_{scrape} + T_{eval} + T_{for} + T_{gw} + T_{delivery}$, so choose each term deliberately.
- Burn-rate alerts with paired long and short windows catch fast and slow SLO consumption with fewer false pages.
- Robotics incidents begin with physical safety, then diagnosis, then mitigation, and evidence should be preserved before restarts.
- Alerts support safety but never replace safety-rated protective functions.
- Every incident should improve the system through better alerts, runbooks, or automation.

**Conclusion**

Effective alerting and incident response is a closed loop. Instrumentation produces signals, well-designed rules convert them into rare, meaningful notifications, structured response processes mitigate impact quickly and safely, and postmortems feed improvements back into the instrumentation and the rules. In robotics, that loop must also account for physical risk, unreliable connectivity, and the need to coordinate remote engineers with on-site responders.

**Related Topics**

- Service Level Objectives and error budget policy for robot fleets
- Prometheus, Grafana Alerting, and Loki log-based alert rules
- OpenTelemetry metrics, logs, and traces for ROS 2
- ROS 2 diagnostics (`diagnostic_updater`, `diagnostic_aggregator`) and `rqt_robot_monitor`
- QoS deadline and liveliness events for detecting stalled publishers
- Fleet management, OTA update staging, canary releases, and automated rollback
- Safety standards and functional safety fundamentals (ISO 13849, IEC 61508) and how monitoring complements them
- Chaos engineering and fault injection for robotic systems
- ChatOps and incident-management platforms
- Post-incident data retention, privacy, and regulatory reporting
- Capacity planning and predictive maintenance from telemetry trends
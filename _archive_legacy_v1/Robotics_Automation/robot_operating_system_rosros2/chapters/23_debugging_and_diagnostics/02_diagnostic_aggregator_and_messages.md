## Diagnostic Aggregator and Messages

### Overview

The `diagnostic_aggregator` and `diagnostic_msgs` packages provide ROS 2's structured system health reporting framework, distinct from free-text logging. Rather than parsing log messages to determine system health, nodes publish structured `DiagnosticStatus` messages reporting per-component health state (OK/WARN/ERROR/STALE), which the aggregator collects, organizes into a hierarchical tree, and republishes as a consolidated system-wide health summary.

### Key Points

- The core message type, `diagnostic_msgs/DiagnosticStatus`, reports a named hardware/software component's health level plus arbitrary key-value diagnostic data, published on the shared `/diagnostics` topic.
- `diagnostic_updater` (a companion library) simplifies publishing well-formed, periodically-updated `DiagnosticStatus` messages from within a node, handling timer-based publishing and stale-data detection.
- `diagnostic_aggregator` subscribes to `/diagnostics`, organizes incoming statuses into a configurable hierarchical tree (by analyzer group), and republishes a summarized view on `/diagnostics_agg`.
- Diagnostics are designed for structured, machine-consumable health monitoring (dashboards, automated fault response) — a complementary concern to logging, which is oriented toward human-readable event narration.

### Diagnostic Message Structure

```mermaid
flowchart TD
    A[DiagnosticArray msg] --> B[DiagnosticStatus 1]
    A --> C[DiagnosticStatus 2]
    A --> D[DiagnosticStatus N]

    B --> B1[level: OK/WARN/ERROR/STALE]
    B --> B2[name: component identifier]
    B --> B3[message: human-readable summary]
    B --> B4[hardware_id: identifies physical device]
    B --> B5[values: KeyValue array - arbitrary diagnostic data]
```



```
# diagnostic_msgs/DiagnosticStatus
byte OK=0
byte WARN=1
byte ERROR=2
byte STALE=3

byte level
string name
string message
string hardware_id
diagnostic_msgs/KeyValue[] values
```

### Publishing Diagnostics Directly

```python
from diagnostic_msgs.msg import DiagnosticArray, DiagnosticStatus, KeyValue

def publish_battery_diagnostics(self):
    status = DiagnosticStatus()
    status.name = 'battery_monitor'
    status.hardware_id = 'battery_001'

    if self.battery_voltage < 10.5:
        status.level = DiagnosticStatus.ERROR
        status.message = 'Battery critically low'
    elif self.battery_voltage < 11.5:
        status.level = DiagnosticStatus.WARN
        status.message = 'Battery low'
    else:
        status.level = DiagnosticStatus.OK
        status.message = 'Battery nominal'

    status.values = [
        KeyValue(key='voltage', value=str(self.battery_voltage)),
        KeyValue(key='percentage', value=str(self.battery_percent)),
    ]

    array = DiagnosticArray()
    array.header.stamp = self.get_clock().now().to_msg()
    array.status = [status]
    self.diagnostics_pub.publish(array)
```

### Using diagnostic_updater

`diagnostic_updater` abstracts away manual message construction and timer management, structuring diagnostics around registered update functions invoked at a configured rate:

```cpp
#include "diagnostic_updater/diagnostic_updater.hpp"
#include "diagnostic_updater/publisher.hpp"

class BatteryMonitorNode : public rclcpp::Node
{
public:
  BatteryMonitorNode() : Node("battery_monitor"), updater_(this)
  {
    updater_.setHardwareID("battery_001");
    updater_.add("Battery Status", this, &BatteryMonitorNode::checkBattery);
  }

private:
  void checkBattery(diagnostic_updater::DiagnosticStatusWrapper & stat)
  {
    if (voltage_ < 10.5) {
      stat.summary(diagnostic_msgs::msg::DiagnosticStatus::ERROR, "Battery critically low");
    } else if (voltage_ < 11.5) {
      stat.summary(diagnostic_msgs::msg::DiagnosticStatus::WARN, "Battery low");
    } else {
      stat.summary(diagnostic_msgs::msg::DiagnosticStatus::OK, "Battery nominal");
    }
    stat.add("Voltage", voltage_);
    stat.add("Percentage", percentage_);
  }

  diagnostic_updater::Updater updater_;
  double voltage_;
  double percentage_;
};
```

`diagnostic_updater::Updater` automatically publishes at a configured rate (default 1Hz) and handles registering multiple independent diagnostic-producing functions within a single node, each contributing its own named `DiagnosticStatus` entry.

### FrequencyStatus and TimeStampStatus Helpers

`diagnostic_updater` provides built-in diagnostic tasks for common health checks — verifying a topic publishes at an expected rate, or that timestamps are reasonably current:

```cpp
diagnostic_updater::FrequencyStatusParam freq_param(&min_freq, &max_freq, 0.1, 10);
diagnostic_updater::HeaderlessTopicDiagnostic scan_freq_diagnostic(
    "scan_topic", updater_, freq_param);

// Call this each time a scan message is received
scan_freq_diagnostic.tick();
```

This automatically produces WARN/ERROR diagnostic entries if the topic's actual publish rate falls outside the configured acceptable range — a common pattern for detecting a stalled or misbehaving sensor driver without hand-writing rate-tracking logic.

### diagnostic_aggregator Architecture

```mermaid
flowchart TD
    A[Node 1: battery_monitor] -->|/diagnostics| D[diagnostic_aggregator]
    B[Node 2: lidar_driver] -->|/diagnostics| D
    C[Node 3: motor_controller] -->|/diagnostics| D
    D -->|organizes by configured analyzer tree| E[/diagnostics_agg]
    D -->|top-level summary| F[/diagnostics_toplevel_state]
    E --> G[rqt_robot_monitor]
```

The aggregator subscribes to the flat `/diagnostics` stream (where every node publishes independently, with no inherent hierarchy) and reorganizes it according to a configured **analyzer tree**, producing a structured, browsable hierarchy on `/diagnostics_agg`.

### Analyzer Configuration

```yaml
diagnostic_aggregator:
  ros__parameters:
    analyzers:
      power:
        type: diagnostic_aggregator/GenericAnalyzer
        path: Power
        contains: ['battery']

      sensors:
        type: diagnostic_aggregator/GenericAnalyzer
        path: Sensors
        contains: ['lidar', 'camera', 'imu']

      actuators:
        type: diagnostic_aggregator/GenericAnalyzer
        path: Actuators
        contains: ['motor_controller', 'gripper']
```

Each analyzer groups incoming `DiagnosticStatus` messages whose `name` field matches its `contains` filter into a named subtree, so the resulting `/diagnostics_agg` output presents a browsable hierarchy (`Power/battery_monitor`, `Sensors/lidar_driver`, etc.) rather than a flat, unorganized list.

```mermaid
flowchart TD
    A[Root] --> B[Power]
    A --> C[Sensors]
    A --> D[Actuators]
    B --> B1[battery_monitor: OK]
    C --> C1[lidar_driver: OK]
    C --> C2[camera_driver: WARN]
    D --> D1[motor_controller: OK]
```

### Level Propagation and Summarization

The aggregator computes each tree node's summary level as the **worst level among its children** — a single ERROR-level leaf status propagates upward, causing its parent group and ultimately the top-level system summary to also report ERROR, ensuring a critical issue anywhere in the tree is visible at the top level without requiring an operator to drill down.

```mermaid
flowchart BT
    A[camera_driver: WARN] --> B[Sensors: WARN]
    C[lidar_driver: OK] --> B
    D[battery_monitor: OK] --> E[Power: OK]
    B --> F[Top-Level: WARN]
    E --> F
```

### Stale Diagnostics

If a node stops publishing to `/diagnostics` for a component that was previously reporting, the aggregator marks that entry as `STALE` after a configurable timeout, distinguishing "this component reported a problem" from "this component has stopped reporting entirely" — the latter potentially indicating a crashed or hung node rather than a detected fault condition.

### Visualization with rqt_robot_monitor

```bash
ros2 run rqt_robot_monitor rqt_robot_monitor
```

Provides a GUI tree view of `/diagnostics_agg`, color-coded by severity, allowing an operator to quickly identify which subsystem is reporting a problem and drill into the specific `DiagnosticStatus` values contributing to that state.

### Diagnostics vs. Logging

| Aspect | Diagnostics | Logging |
| --- | --- | --- |
| Format | Structured (level, name, key-value pairs) | Free-text with severity tag |
| Consumption | Machine-parseable, aggregatable, dashboard-friendly | Human-readable narrative, sequential |
| Typical use | Ongoing component health state ("is X currently OK?") | Discrete events ("X happened at time T") |
| Aggregation | Native hierarchical aggregation via `diagnostic_aggregator` | No built-in aggregation; requires external log analysis |

[Inference] The two systems are generally complementary rather than substitutable — diagnostics answer "what is the current health state of each component," while logs answer "what sequence of events led to this state," and a well-instrumented system typically uses both together for effective fault diagnosis.

### Common Issues

- **Component missing entirely from `/diagnostics_agg`**: the analyzer configuration's `contains` filter doesn't match the actual `DiagnosticStatus.name` field being published; verify exact string matching (including any prefix conventions) between publisher and analyzer config.
- **Diagnostics show OK but the actual hardware has failed**: the diagnostic-publishing code may not actually be checking the failure condition it's expected to detect — verify the underlying check logic reflects genuine hardware/software state rather than a hardcoded or overly optimistic default.
- **STALE status not appearing for a crashed node**: verify the aggregator's staleness timeout configuration and that the crashed node was indeed previously publishing (a node that never published won't be tracked as newly stale, just absent).
- **Top-level status stuck at WARN/ERROR despite apparent recovery**: level propagation reflects the current tree state; if a child's status message continues reporting a non-OK level even after physical recovery, verify the publishing node's own condition-checking logic correctly detects the recovered state and updates accordingly.

**Related Topics**

- ROS2 Logging System as the complementary free-text event-reporting mechanism
- `diagnostic_updater` FrequencyStatus/TimeStampStatus for common health-check patterns
- rqt_robot_monitor for operator-facing diagnostic visualization
- Fleet Management Concepts and dashboard integration of aggregated health data
- Threat Modeling for Networked Robots as it relates to monitoring for anomalous diagnostic patterns
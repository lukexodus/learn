## ROS 2 Diagnostics


### Purpose and Scope

A robot has many things that can degrade without crashing a process: a lidar that drops to half its scan rate, a motor driver that runs hot, a clock that drifts, a battery that sags under load, or a managed node stuck in an inactive lifecycle state. Logs record events, but they do not give operators a continuously updated, structured, machine-readable answer to "is each component healthy right now?"

**ROS 2 diagnostics** is the standard mechanism for that answer. Components publish `diagnostic_msgs/msg/DiagnosticStatus` entries (a severity level, a short message, a hardware identifier, and key-value details) on the `/diagnostics` topic. An aggregator organizes them into a hierarchy and computes group-level health. Tools such as `rqt_robot_monitor`, Foxglove, supervisors, and metrics bridges consume the result.

This reference covers:

- The message model, level semantics, and reporting conventions
- Producing diagnostics in Python (`rclpy`) and C++ (`rclcpp`) with `diagnostic_updater`
- Check design: hysteresis, debouncing, thread safety, and lifecycle mapping
- Aggregation with `diagnostic_aggregator`: analyzers, grouping, staleness, and launch integration
- Consumption: CLI, GUIs, bag recording, and a Prometheus bridge
- Testing, scale, multi-robot patterns, safety boundaries, and troubleshooting

**Key Points**

- A diagnostic status has four levels: `OK` (0), `WARN` (1), `ERROR` (2), and `STALE` (3). `STALE` means "no recent update" and is normally assigned by the aggregator or a consumer, not by the reporting node.
- Reporters publish raw statuses on `/diagnostics`. The aggregator republishes an organized tree on `/diagnostics_agg` and a single worst-case summary on `/diagnostics_toplevel_state`.
- `diagnostic_updater` provides the standard producer API: a periodic updater, task callbacks, and ready-made frequency and timestamp checks.
- Good diagnostics are stable (no flapping), cheap (cached state, no blocking I/O in callbacks), and bounded (a fixed set of status names).
- Diagnostics are an operational health signal. They must never be the mechanism that implements a safety function such as a protective stop.
- Package APIs, parameter names, and defaults vary across ROS 2 distributions (for example Humble, Jazzy, and later). Verify against the documentation and headers for your distribution.

### Diagnostics in the Observability Landscape

| Signal | Question it answers | Typical consumer | Robotics example |
| --- | --- | --- | --- |
| Logs (`rosout`) | What happened at this moment? | Developers, post-mortem | "Motor driver 3 overcurrent trip" |
| Diagnostics | Is this component healthy now, and why not? | Operators, supervisors, dashboards | `lidar_driver: scan` is `WARN`, 6.1 Hz against 10 Hz expected |
| Metrics (for example Prometheus) | How is this quantity trending across time and fleet? | Dashboards, alerting | Battery charge ratio per robot |
| Traces (for example OpenTelemetry) | Where did time go along one causal path? | Performance engineers | Frame spent 32 ms in inference |
| Bag recordings | What were the exact sensor and actuator values? | Debugging, replay | MCAP of lidar and joint states |

Diagnostics sit between logs and metrics. They carry state with human-readable explanation and are published at a low, steady rate. A typical flow is: an aggregated status turns `ERROR`, the operator opens the status details to see the failing check and its values, then pivots to logs and bag recordings for the root cause.

### Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 450" width="940" height="450" role="img" aria-labelledby="diag-title">
<title id="diag-title">ROS 2 Diagnostics Data Flow (svg_diagram)</title>
<rect x="0" y="0" width="940" height="450" fill="#ffffff" />
<text x="470" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="17" font-weight="bold" fill="#111111">ROS 2 Diagnostics Data Flow (svg_diagram)</text>
<rect x="20" y="50" width="250" height="350" rx="10" fill="#e8f1fb" stroke="#1565c0" stroke-width="2" />
<text x="145" y="74" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0d47a1">Reporting nodes</text>
<rect x="40" y="90" width="210" height="70" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="145" y="114" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">motor_driver</text>
<text x="145" y="132" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">diagnostic_updater::Updater</text>
<text x="145" y="148" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Temperature, Command Link</text>
<rect x="40" y="180" width="210" height="70" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="145" y="204" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">lidar_driver</text>
<text x="145" y="222" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">HeaderlessTopicDiagnostic</text>
<text x="145" y="238" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">scan rate, connection</text>
<rect x="40" y="270" width="210" height="70" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="145" y="294" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">System monitors</text>
<text x="145" y="312" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">CPU, RAM, disk, NTP offset</text>
<text x="145" y="328" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">(community or custom)</text>
<text x="145" y="378" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0d47a1">Default publish period: 1 s</text>
<line x1="250" y1="125" x2="310" y2="125" stroke="#37474f" stroke-width="2" />
<line x1="250" y1="215" x2="310" y2="215" stroke="#37474f" stroke-width="2" />
<line x1="250" y1="305" x2="310" y2="305" stroke="#37474f" stroke-width="2" />
<line x1="310" y1="125" x2="310" y2="305" stroke="#37474f" stroke-width="2" />
<line x1="310" y1="215" x2="368" y2="215" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<text x="310" y="112" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">/diagnostics</text>
<rect x="370" y="120" width="210" height="200" rx="10" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="475" y="148" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#bf360c">diagnostic_aggregator</text>
<text x="475" y="180" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">GenericAnalyzer, AnalyzerGroup</text>
<text x="475" y="204" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">group statuses by name rules</text>
<text x="475" y="228" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">group level = worst of children</text>
<text x="475" y="252" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">mark STALE after timeout</text>
<text x="475" y="276" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">unmatched items go to Other</text>
<line x1="580" y1="220" x2="640" y2="220" stroke="#37474f" stroke-width="2" />
<line x1="640" y1="95" x2="640" y2="360" stroke="#37474f" stroke-width="2" />
<line x1="640" y1="95" x2="688" y2="95" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="640" y1="185" x2="688" y2="185" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="640" y1="275" x2="688" y2="275" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="640" y1="360" x2="688" y2="360" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<text x="610" y="208" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#111111">/diagnostics_agg</text>
<rect x="690" y="60" width="230" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="805" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">Operator GUIs</text>
<text x="805" y="108" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">rqt_robot_monitor, Foxglove</text>
<rect x="690" y="150" width="230" height="70" rx="8" fill="#ede7f6" stroke="#4527a0" stroke-width="2" />
<text x="805" y="178" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#311b92">Metrics bridge</text>
<text x="805" y="198" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">to Prometheus and Grafana</text>
<rect x="690" y="240" width="230" height="70" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="805" y="268" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#880e4f">Supervisor node</text>
<text x="805" y="288" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">reads /diagnostics_toplevel_state</text>
<rect x="690" y="330" width="230" height="60" rx="8" fill="#eceff1" stroke="#455a64" stroke-width="2" />
<text x="805" y="356" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#263238">rosbag2 recorder</text>
<text x="805" y="376" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">low-rate, always-on</text>
<text x="470" y="432" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#333333">Diagnostics are a monitoring aid. They are not a safety function.</text>
</svg>

#### Components

| Component | Package | Role |
| --- | --- | --- |
| Message types | `diagnostic_msgs` | `DiagnosticStatus`, `DiagnosticArray`, `KeyValue`, plus `SelfTest` and `AddDiagnostics` service definitions |
| Producer library | `diagnostic_updater` | Periodic publisher of task results, `DiagnosticStatusWrapper`, frequency and timestamp checks (C++ and Python) |
| Aggregator | `diagnostic_aggregator` | Subscribes to `/diagnostics`, groups and summarizes, publishes `/diagnostics_agg` and `/diagnostics_toplevel_state` |
| GUI | `rqt_robot_monitor` | Tree view of the aggregated statuses with levels and key-values |
| Common monitors | `diagnostic_common_diagnostics` | Ready-made monitors, such as CPU and NTP. The set of monitors varies by distribution |

#### Topics

| Topic | Type | Publisher | Purpose |
| --- | --- | --- | --- |
| `/diagnostics` | `DiagnosticArray` | Every reporting node | Raw statuses. The topic name is absolute, not node-private |
| `/diagnostics_agg` | `DiagnosticArray` | Aggregator | Grouped statuses with group levels and stale handling |
| `/diagnostics_toplevel_state` | `DiagnosticStatus` | Aggregator | One summary status holding the worst level across all groups |

Publisher QoS defaults vary by package version. Check compatibility with `ros2 topic info -v /diagnostics` when a subscriber receives nothing.

### Message Model



```
# diagnostic_msgs/msg/DiagnosticStatus.msg
byte OK=0
byte WARN=1
byte ERROR=2
byte STALE=3
byte level
string name
string message
string hardware_id
KeyValue[] values

# diagnostic_msgs/msg/KeyValue.msg
string key
string value

# diagnostic_msgs/msg/DiagnosticArray.msg
std_msgs/Header header
DiagnosticStatus[] status
```

#### Level Semantics

| Level | Value | Meaning | Typical robot example |
| --- | --- | --- | --- |
| `OK` | 0 | Operating within specification | Scan rate within tolerance |
| `WARN` | 1 | Degraded or approaching a limit, function still available | Motor temperature above the soft limit |
| `ERROR` | 2 | Fault, function impaired or unavailable | Lidar connection lost |
| `STALE` | 3 | No recent update, so the true state is unknown | Reporting node crashed |

`STALE` is a statement about the *report*, not the hardware. A reporting node should publish `OK`, `WARN`, or `ERROR`, and let the aggregator or consumer derive `STALE` from silence.

#### Field Conventions

| Field | Convention |
| --- | --- |
| `name` | `<component>: <check>`, such as `motor_driver: Temperature`. The updater prepends the node name automatically, so a task named `Temperature` becomes `motor_driver: Temperature` |
| `message` | One short human-readable line describing the current state, not a log entry |
| `hardware_id` | A stable unique identifier (serial number, bus address, or asset tag), not a hostname that changes |
| `values` | Strings that carry detail for diagnosis. Put units in the key (`Temperature (C)`). Keep key sets stable across updates |

The `values` array is string-typed by design. Consumers that need numbers must parse them, so use a consistent numeric format.

#### Raw Message Example

**Output** (`ros2 topic echo /diagnostics --once`, abbreviated)



```
header:
  stamp:
    sec: 1000
    nanosec: 120000000
  frame_id: ''
status:
- level: "\0"
  name: 'motor_driver: Temperature'
  message: Within limits
  hardware_id: mdrv-left-0042
  values:
  - key: Temperature (C)
    value: '54.2'
- level: "\x01"
  name: 'motor_driver: Command Link'
  message: Command age above warning threshold
  hardware_id: mdrv-left-0042
  values:
  - key: Command age (s)
    value: '1.35'
```

#### The `byte` Level in Python

In `rclpy`, `byte` fields are exposed as Python `bytes` objects of length 1, so `DiagnosticStatus.OK` is `b'\x00'` and `status.level` is `bytes` in many distributions. Comparison against the constants works, but arithmetic does not. Normalize before computing:

```python
def level_to_int(level) -> int:
    """Convert a DiagnosticStatus level (bytes or int, depending on distribution) to int."""
    return int.from_bytes(level, "little") if isinstance(level, (bytes, bytearray)) else int(level)
```

### Reporting Conventions and Check Inventory

#### What to Report

| Subsystem | Typical statuses | Example level logic (illustrative thresholds) |
| --- | --- | --- |
| Drivers | Connection, firmware version, fault flags | `ERROR` when the link is lost, `WARN` on recoverable faults |
| Sensors | Publish rate, timestamp lag, dropped frames, calibration age | `WARN` below 90 percent of nominal rate, `ERROR` when no data |
| Power | Battery charge, voltage, charging state | `WARN` below 20 percent, `ERROR` below 10 percent |
| Thermal | Motor, driver, and CPU temperature | Hysteresis-based `WARN` and `ERROR` bands |
| Compute | CPU load, memory, disk space, NTP offset | `WARN` and `ERROR` bands with debouncing |
| Communications | Link quality, expected peers present | `WARN` on degraded RSSI, `ERROR` when a required peer is absent |
| Localization | Covariance, scan-match score | `WARN` when uncertainty exceeds the navigation tolerance |
| Navigation | Planner failures, recovery behavior counts | `WARN` on repeated recoveries |
| Lifecycle | Managed node state | See the lifecycle mapping table |
| Software | Version, configuration hash | Always `OK`, details in `values` |

#### Rules of Thumb

- Keep the set of status names **fixed and bounded**. Do not put task IDs, timestamps, or dynamic IDs in names.
- Report **conditions that matter to an operator**. One status per hardware unit and failure mode is usually better than one per internal function.
- Pre-publish an explicit "waiting" state (`WARN`, "Waiting for first reading") instead of `ERROR` during start-up, so normal initialization does not look like a fault.
- Do not turn every log message into a status. Put discrete events in logs and persistent conditions in diagnostics.
- Treat `values` as the forensic detail the operator will need, such as the measured value, the limit, and the last-seen time.

### Producing Diagnostics With diagnostic_updater

#### Concepts

- **`Updater`**: Owns a timer. On each tick it runs every registered task and publishes one `DiagnosticArray` on `/diagnostics`. It prefixes each task name with the node name.
- **Task**: A callback `void(DiagnosticStatusWrapper&)` (C++) or `fn(stat) -> stat` (Python) that fills in a status. A task can also be a `DiagnosticTask` subclass.
- **`DiagnosticStatusWrapper`**: A `DiagnosticStatus` with helpers: `summary(level, message)`, `add(key, value)`, `mergeSummary(level, message)` (keeps the worst level), and formatted variants such as `summaryf` and `addf` in C++.
- **`setHardwareID`**: Sets the `hardware_id` stamped on all statuses from this updater.
- **`force_update()`**: Publishes immediately, useful on a state change.
- **`broadcast(level, message)`**: Publishes the same summary for every task, useful during shutdown or a fatal condition.

| Updater parameter | Meaning | Default | Notes |
| --- | --- | --- | --- |
| `diagnostic_updater.period` | Publish period in seconds | 1.0 | Declared on the owning node. Name and availability may vary by version |
| `diagnostic_updater.use_fqn` | Use the fully qualified node name in status names | false | Present in newer releases, check your version |

#### Python Example: Motor Driver With Hysteresis and Debouncing

This node reports a temperature status with separate set and clear thresholds (hysteresis) and requires several consecutive samples before changing level (debouncing). That prevents flapping when a reading hovers around a limit.

```python
#!/usr/bin/env python3
"""Motor driver node that reports ROS 2 diagnostics with debounced, hysteretic levels."""
import threading

import diagnostic_updater
import rclpy
from diagnostic_msgs.msg import DiagnosticStatus
from geometry_msgs.msg import Twist
from rclpy.node import Node

OK, WARN, ERROR = 0, 1, 2
LEVEL_BYTES = {OK: DiagnosticStatus.OK, WARN: DiagnosticStatus.WARN, ERROR: DiagnosticStatus.ERROR}
LEVEL_NAMES = {OK: "OK", WARN: "WARN", ERROR: "ERROR"}
TEMP_MESSAGES = {OK: "Within limits", WARN: "Running hot", ERROR: "Over-temperature"}


class ThresholdMonitor:
    """Map a scalar to OK/WARN/ERROR with separate set and clear thresholds and debouncing."""

    def __init__(self, warn_set, warn_clear, err_set, err_clear, debounce=3):
        self.warn_set, self.warn_clear = warn_set, warn_clear
        self.err_set, self.err_clear = err_set, err_clear
        self.debounce = debounce
        self.level = OK
        self._pending = OK
        self._count = 0

    def _target(self, value: float) -> int:
        cur = self.level
        if value >= self.err_set or (cur == ERROR and value >= self.err_clear):
            return ERROR
        if value >= self.warn_set or (cur >= WARN and value >= self.warn_clear):
            return WARN
        return OK

    def update(self, value: float) -> int:
        """Call once per diagnostic cycle. Returns the debounced level."""
        target = self._target(value)
        if target == self.level:
            self._pending, self._count = target, 0
            return self.level
        if target == self._pending:
            self._count += 1
        else:
            self._pending, self._count = target, 1
        if self._count >= self.debounce:
            self.level, self._count = target, 0
        return self.level


class MotorDriver(Node):
    def __init__(self):
        super().__init__("motor_driver")
        self.declare_parameter("temp_warn_c", 70.0)
        self.declare_parameter("temp_error_c", 85.0)
        self.declare_parameter("cmd_warn_s", 1.0)
        self.declare_parameter("cmd_error_s", 3.0)

        warn = self.get_parameter("temp_warn_c").value
        err = self.get_parameter("temp_error_c").value
        self._temp_mon = ThresholdMonitor(warn, warn - 5.0, err, err - 5.0, debounce=3)

        self._lock = threading.Lock()          # guards state shared with the updater timer
        self._temp_c = None
        self._last_cmd = None
        self._last_logged = {}

        self.create_subscription(Twist, "cmd_vel", self.on_cmd, 10)
        self.create_timer(0.1, self.poll_hardware)

        self.updater = diagnostic_updater.Updater(self)
        self.updater.setHardwareID("mdrv-left-0042")
        self.updater.add("Temperature", self.check_temperature)
        self.updater.add("Command Link", self.check_command_link)

    # ---- data path: fast, no diagnostics logic ----
    def on_cmd(self, _msg: Twist) -> None:
        with self._lock:
            self._last_cmd = self.get_clock().now()

    def poll_hardware(self) -> None:
        temp = self.read_temperature()         # driver call, placeholder
        with self._lock:
            self._temp_c = temp

    def read_temperature(self) -> float:
        return 54.2

    # ---- diagnostic tasks: read cached state only ----
    def check_temperature(self, stat):
        with self._lock:
            temp = self._temp_c
        if temp is None:
            stat.summary(DiagnosticStatus.WARN, "Waiting for first reading")
            return stat
        level = self._temp_mon.update(temp)
        stat.summary(LEVEL_BYTES[level], TEMP_MESSAGES[level])
        stat.add("Temperature (C)", f"{temp:.1f}")
        stat.add("Warn threshold (C)", f"{self._temp_mon.warn_set:.1f}")
        stat.add("Error threshold (C)", f"{self._temp_mon.err_set:.1f}")
        self._log_transition("Temperature", level, TEMP_MESSAGES[level])
        return stat

    def check_command_link(self, stat):
        with self._lock:
            last = self._last_cmd
        if last is None:
            stat.summary(DiagnosticStatus.WARN, "No command received yet")
            return stat
        age = (self.get_clock().now() - last).nanoseconds * 1e-9
        warn_s = self.get_parameter("cmd_warn_s").value
        err_s = self.get_parameter("cmd_error_s").value
        level = ERROR if age > err_s else WARN if age > warn_s else OK
        message = {OK: "Commands arriving", WARN: "Command age above warning threshold",
                   ERROR: "Command timeout"}[level]
        stat.summary(LEVEL_BYTES[level], message)
        stat.add("Command age (s)", f"{age:.2f}")
        self._log_transition("Command Link", level, message)
        return stat

    def _log_transition(self, name: str, level: int, message: str) -> None:
        """Log only when a status changes level, not on every cycle."""
        if self._last_logged.get(name) == level:
            return
        self._last_logged[name] = level
        text = f"{name}: {LEVEL_NAMES[level]} - {message}"
        if level == ERROR:
            self.get_logger().error(text)
        elif level == WARN:
            self.get_logger().warning(text)
        else:
            self.get_logger().info(text)


def main():
    rclpy.init()
    node = MotorDriver()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Design notes**

- The check functions read **cached state** under a lock. They do no I/O, so a slow device never stalls the executor.
- The debouncer runs once per diagnostic cycle. With debounce count $N$ and updater period $T$, a genuine level change takes at most about $N \cdot T$ to appear (3 s for $N=3$, $T=1$ s).
- Parameter values can be changed at runtime with `ros2 param set`. Thresholds in the monitor are captured at construction here. Use a parameter callback if they must be live-tunable.

#### C++ Example: Sensor Driver With Rate Monitoring and a Custom Task

```cpp
#include <atomic>
#include <chrono>
#include <memory>

#include "diagnostic_updater/diagnostic_updater.hpp"
#include "diagnostic_updater/publisher.hpp"
#include "rclcpp/rclcpp.hpp"
#include "sensor_msgs/msg/laser_scan.hpp"

using diagnostic_msgs::msg::DiagnosticStatus;
using namespace std::chrono_literals;

class LidarConnectionTask : public diagnostic_updater::DiagnosticTask {
 public:
  LidarConnectionTask() : DiagnosticTask("Connection") {}

  void set_state(bool connected, int reconnects) {
    connected_.store(connected);
    reconnects_.store(reconnects);
  }

  void run(diagnostic_updater::DiagnosticStatusWrapper & stat) override {
    if (connected_.load()) {
      stat.summary(DiagnosticStatus::OK, "Connected");
    } else {
      stat.summary(DiagnosticStatus::ERROR, "Link lost");
    }
    stat.add("Reconnect count", reconnects_.load());
  }

 private:
  std::atomic<bool> connected_{false};
  std::atomic<int> reconnects_{0};
};

class LidarDriver : public rclcpp::Node {
 public:
  LidarDriver()
  : Node("lidar_driver"),
    updater_(this),
    min_freq_(9.0),
    max_freq_(11.0),
    scan_diag_("scan", updater_,
               diagnostic_updater::FrequencyStatusParam(&min_freq_, &max_freq_, 0.1, 10))
  {
    updater_.setHardwareID("lidar-sn-A1234");
    updater_.add(connection_task_);   // the task object must outlive the updater

    pub_ = create_publisher<sensor_msgs::msg::LaserScan>("scan", rclcpp::SensorDataQoS());
    timer_ = create_wall_timer(100ms, [this]() {
      sensor_msgs::msg::LaserScan scan;
      scan.header.stamp = now();
      scan.header.frame_id = "lidar_link";
      pub_->publish(scan);
      scan_diag_.tick();              // one tick per published scan
      connection_task_.set_state(true, 0);
    });
  }

 private:
  // Declaration order matters: min_freq_ and max_freq_ must be constructed before scan_diag_.
  diagnostic_updater::Updater updater_;
  double min_freq_;
  double max_freq_;
  diagnostic_updater::HeaderlessTopicDiagnostic scan_diag_;
  LidarConnectionTask connection_task_;
  rclcpp::Publisher<sensor_msgs::msg::LaserScan>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};

int main(int argc, char ** argv) {
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<LidarDriver>());
  rclcpp::shutdown();
  return 0;
}
```

Package dependencies (`package.xml` and `CMakeLists.txt`):

```xml
<depend>rclcpp</depend>
<depend>diagnostic_updater</depend>
<depend>diagnostic_msgs</depend>
<depend>sensor_msgs</depend>
```

```cmake
find_package(diagnostic_updater REQUIRED)
ament_target_dependencies(lidar_driver rclcpp diagnostic_updater diagnostic_msgs sensor_msgs)
```

#### Built-in Checks

| Helper | Purpose | Notes |
| --- | --- | --- |
| `FrequencyStatus` / `FrequencyStatusParam` | Check event rate against a min and max with tolerance | Parameters are passed by pointer in C++, so limits can be changed at runtime |
| `TimeStampStatus` / `TimeStampStatusParam` | Check header timestamp lag against acceptable bounds | Defaults are about -1 s and 5 s |
| `HeaderlessTopicDiagnostic` | Frequency check for topics without a header | Call `tick()` per message |
| `TopicDiagnostic` | Frequency and timestamp checks | Call `tick(stamp)` per message |
| `DiagnosedPublisher` | Publisher wrapper that ticks automatically on `publish()` | Constructor signatures have varied across distributions |
| `CompositeDiagnosticTask` | Combine several tasks into one status | Merges summaries to the worst level |
| `FunctionDiagnosticTask` | Wrap a function as a task object | Useful when the same function serves several tasks |

The rate check computes the observed frequency over a sliding window of $n$ ticks and accepts it if:

$$f_{min}(1-\tau) \le f_{obs} \le f_{max}(1+\tau), \qquad f_{obs} = \frac{\Delta n}{\Delta t}$$

where $\tau$ is the tolerance. **Example**: with $f_{min} = 28$ Hz, $f_{max} = 32$ Hz, and $\tau = 0.1$, any observed rate between 25.2 Hz and 35.2 Hz is `OK`. The helper reports an error condition when it records no events at all, because $f_{obs}$ is undefined.

**Clock pitfall** [Inference]: Timestamp checks compare message stamps with the node's clock. In `rclcpp`, subtracting `rclcpp::Time` values that carry different clock types throws. Construct stamps with the same clock type as the node (typically `RCL_ROS_TIME`), and be careful when `use_sim_time` is enabled.

### Designing Reliable Checks

#### Debouncing and Hysteresis

Raw thresholds flap. A temperature of 69.9 to 70.1 degrees C oscillating around a 70 degree warning threshold would generate a stream of level changes. Two mechanisms fix that:

- **Hysteresis**: Use different thresholds to enter and leave a level (set at 70 C, clear below 65 C).
- **Debouncing**: Require $N$ consecutive samples beyond the threshold before changing state.

```mermaid
stateDiagram-v2
    [*] --> OK
    OK --> WARN: value at or above warn-set for N samples
    WARN --> OK: value below warn-clear for N samples
    WARN --> ERROR: value at or above error-set for N samples
    ERROR --> WARN: value below error-clear for N samples
```

Escalation latency is a trade-off. A larger $N$ suppresses noise but delays detection. Choose $N$ per check, and consider immediate escalation for conditions that are never transient (for example, a hard fault flag).

#### Keep Callbacks Cheap and Thread-Safe

- Updater callbacks run on the node's executor via a timer. A blocking call (serial read, network request, subprocess) delays every other callback in that callback group.
- Poll hardware in a dedicated timer or thread, store results in a small struct guarded by a mutex or in atomics, and let the diagnostic callback only read it.
- With a `MultiThreadedExecutor`, assume the diagnostic timer runs concurrently with subscription callbacks.
- Never block shutdown inside a check. On shutdown, optionally call `broadcast(ERROR, "Shutting down")` so consumers see a deliberate state rather than waiting for the stale timeout.

#### Report Absence Explicitly

A node that crashes cannot report that it crashed. Absence is detected by the aggregator through staleness. Declare required components in the aggregator's `expected` list so that a component that never starts also appears (as stale) instead of silently missing.

#### Lifecycle Mapping

For ROS 2 managed (lifecycle) nodes, publish the lifecycle state as a diagnostic:

| Lifecycle state | Suggested level | Message |
| --- | --- | --- |
| `unconfigured` | `WARN` | Not configured |
| `inactive` | `WARN` | Configured, not active |
| `active` | Result of the node's own checks | Active |
| `errorprocessing` | `ERROR` | Error during transition |
| `finalized` | `ERROR` | Shut down |

The mapping is a project decision. During a planned start-up sequence, an `inactive` node may be `OK` in the context of that phase.

#### Self-Test Pattern

`diagnostic_msgs/srv/SelfTest` defines a request with no fields and a response carrying an `id`, a `passed` flag, and an array of `DiagnosticStatus` results. A node can offer a service that runs expensive or intrusive checks on demand (calibration verification, actuator exercise) without running them continuously. The service implementation is application code. The standard packages do not provide one automatically.

### Aggregation With diagnostic_aggregator

#### Why Aggregate

Raw `/diagnostics` is a flat stream of statuses from many nodes. Operators need a tree (Robot, Drivers, Motors) with one level per group, and a missing component must be visible. The aggregator provides both.

#### Behavior

- Subscribes to `/diagnostics`, matches each status name against analyzer rules, and assigns it to a group path.
- Publishes the grouped tree on `/diagnostics_agg` at `pub_rate` (default 1 Hz), and a one-status summary on `/diagnostics_toplevel_state`.
- A group's level reflects the worst level among its items. Stale handling has version-specific details, so test the behavior on your distribution.
- Items not updated within `timeout` seconds (default 5 s) are reported as `STALE`.
- Statuses that match no analyzer are placed in an **Other** group. `other_as_errors: true` turns those into errors, which is useful for catching unclassified or misnamed statuses.

Stale detection condition:

$$t_{now} - t_{last} > T_{timeout}$$

Choose $T_{timeout}$ larger than the reporter's period (with margin for jitter and discovery), or healthy components flicker to `STALE`. With a 1 s updater period, the default 5 s timeout leaves headroom for a few missed cycles.

#### Analyzer Types

| Type | Purpose |
| --- | --- |
| `diagnostic_aggregator/GenericAnalyzer` | Match statuses by rules and place them in one group |
| `diagnostic_aggregator/AnalyzerGroup` | Contain other analyzers to build a hierarchy |
| `diagnostic_aggregator/DiscardAnalyzer` | Drop matching statuses from the aggregated output |
| `diagnostic_aggregator/IgnoreAnalyzer` | Filter matching statuses. Check the documentation for exact differences from the discard behavior |

| `GenericAnalyzer` parameter | Meaning |
| --- | --- |
| `path` | Group name in the output tree |
| `startswith` | List of name prefixes to match |
| `contains` | List of substrings to match |
| `name` | List of exact names to match |
| `regex` | List of regular expressions to match |
| `expected` | Names that must appear. Missing ones are reported as stale |
| `timeout` | Seconds before an item is considered stale |
| `num_items` | Expected number of items. A mismatch raises the group's level |
| `remove_prefix` | Prefix stripped from displayed names |
| `find_and_remove_prefix` | Strips a prefix wherever it appears |
| `discard_stale` | Drop stale items instead of reporting them |

#### Configuration Example

Parameter layout and nesting have differed across releases, and the aggregator's internal node is named `analyzers`, which is why the YAML root key is `analyzers`. Compare with the example YAML shipped in your installed `diagnostic_aggregator` package before adopting this layout.

```yaml
# config/diagnostic_aggregator.yaml
analyzers:
  ros__parameters:
    pub_rate: 1.0
    path: Robot
    other_as_errors: false
    drivers:
      type: diagnostic_aggregator/AnalyzerGroup
      path: Drivers
      analyzers:
        motors:
          type: diagnostic_aggregator/GenericAnalyzer
          path: Motors
          startswith: ['motor_driver']
          expected: ['motor_driver: Temperature', 'motor_driver: Command Link']
          timeout: 5.0
          remove_prefix: 'motor_driver: '
    sensors:
      type: diagnostic_aggregator/GenericAnalyzer
      path: Sensors
      startswith: ['lidar_driver', 'camera_driver']
      expected: ['lidar_driver: scan', 'lidar_driver: Connection']
      timeout: 5.0
    compute:
      type: diagnostic_aggregator/GenericAnalyzer
      path: Compute
      startswith: ['cpu_monitor', 'ntp_monitor']
      timeout: 10.0
```

```mermaid
flowchart TD
    ROOT["/Robot: level = worst of children"] --> DR["/Robot/Drivers"]
    ROOT --> SE["/Robot/Sensors"]
    ROOT --> CO["/Robot/Compute"]
    ROOT --> OT["/Robot/Other: unmatched items"]
    DR --> MO["/Robot/Drivers/Motors"]
    MO --> M1["Temperature"]
    MO --> M2["Command Link"]
    SE --> S1["lidar_driver: scan"]
    SE --> S2["lidar_driver: Connection"]
    CO --> C1["cpu_monitor: CPU Usage"]
    CO --> C2["ntp_monitor: NTP Offset"]
    ROOT -.-> TL["/diagnostics_toplevel_state: single summary"]
```

#### Launch Integration

```python
# launch/diagnostics.launch.py
import os

from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch_ros.actions import Node


def generate_launch_description():
    config = os.path.join(
        get_package_share_directory("robot_bringup"), "config", "diagnostic_aggregator.yaml")
    return LaunchDescription([
        Node(
            package="diagnostic_aggregator",
            executable="aggregator_node",
            output="screen",
            parameters=[config],
        ),
        Node(package="robot_drivers", executable="motor_driver", output="screen"),
        Node(package="robot_drivers", executable="lidar_driver", output="screen"),
    ])
```

**Output** (aggregated tree for one `OK` and one `WARN` item, illustrative)



```
/Robot                          WARN   Some items WARN
/Robot/Drivers                  WARN   Some items WARN
/Robot/Drivers/Motors           WARN   Some items WARN
/Robot/Drivers/Motors/Temperature     OK     Within limits
/Robot/Drivers/Motors/Command Link    WARN   Command age above warning threshold
/Robot/Sensors                  OK     All items OK
/Robot/Compute                  OK     All items OK
```

Exact group messages and path formatting depend on the aggregator version.

#### Matching Pitfalls

- Status names are `<node>: <task>`. Rules that match only the task name (`Temperature`) miss, because the node prefix is part of the name. Use `contains` or `startswith` with the node name.
- With `use_fqn` enabled in newer updater versions, names may begin with a namespace path, so prefix rules must account for it.
- Check actual names with `ros2 topic echo /diagnostics --field status` before writing rules.

### Consuming Diagnostics

#### Command Line

```bash
# Raw statuses
ros2 topic echo /diagnostics

# Aggregated tree and top-level state
ros2 topic echo /diagnostics_agg
ros2 topic echo /diagnostics_toplevel_state

# Publish rate, publishers, and QoS
ros2 topic hz /diagnostics
ros2 topic info -v /diagnostics

# Inject a synthetic status to exercise the aggregator and consumers
ros2 topic pub --once /diagnostics diagnostic_msgs/msg/DiagnosticArray \
  "{status: [{level: 1, name: 'test: Synthetic', message: 'Injected warning', hardware_id: 'test-0', values: []}]}"
```

#### Graphical Tools

```bash
ros2 run rqt_robot_monitor rqt_robot_monitor
```

`rqt_robot_monitor` displays the tree from `/diagnostics_agg` with levels, messages, hardware IDs, and the `values` table for the selected item. Foxglove provides diagnostic summary and detail panels for the same message types. Check panel availability for your version.

#### Recording

Diagnostics are low-rate and high-value. Record `/diagnostics_agg` (and optionally `/diagnostics`) in every bag so post-mortems can reconstruct component health over time.

```bash
ros2 bag record /diagnostics_agg /diagnostics_toplevel_state
```

#### Reacting in Software

A supervisor node can subscribe to `/diagnostics_toplevel_state` to log, notify, or trigger a non-safety response such as returning to a dock or pausing a mission queue.

```python
import rclpy
from diagnostic_msgs.msg import DiagnosticStatus
from rclpy.node import Node

class HealthSupervisor(Node):
    def __init__(self):
        super().__init__("health_supervisor")
        self._last = 0
        self.create_subscription(
            DiagnosticStatus, "/diagnostics_toplevel_state", self.on_state, 10)

    def on_state(self, msg: DiagnosticStatus) -> None:
        level = int.from_bytes(msg.level, "little") if isinstance(msg.level, bytes) else int(msg.level)
        if level == self._last:
            return
        self._last = level
        if level >= 2:
            self.get_logger().error(f"Robot health ERROR: {msg.message}")
            # Non-safety reaction only: pause mission dispatch, request operator attention.
        elif level == 1:
            self.get_logger().warning(f"Robot health WARN: {msg.message}")
        else:
            self.get_logger().info("Robot health OK")
```

### Integrating With Metrics, Logs, and Traces

#### Bridging to Prometheus

**Prometheus** is a pull-based time-series monitoring system. It scrapes numeric samples from HTTP `/metrics` endpoints and stores them for querying, dashboards (Grafana), and alerting. Diagnostics levels convert cleanly into a gauge, which gives fleet-wide dashboards and alerts on top of ROS 2 health state.

```python
#!/usr/bin/env python3
"""Expose aggregated ROS 2 diagnostic levels as Prometheus gauges."""
import time

import rclpy
from diagnostic_msgs.msg import DiagnosticArray
from prometheus_client import Gauge, start_http_server
from rclpy.node import Node

LEVEL = Gauge(
    "robot_diagnostic_level",
    "ROS diagnostic level: 0=OK, 1=WARN, 2=ERROR, 3=STALE.",
    ["component"],
)
LAST_UPDATE = Gauge(
    "robot_diagnostics_last_update_timestamp_seconds",
    "Unix time when the last aggregated diagnostics message arrived.",
)


def level_to_int(level) -> int:
    return int.from_bytes(level, "little") if isinstance(level, (bytes, bytearray)) else int(level)


class DiagnosticsBridge(Node):
    def __init__(self):
        super().__init__("diagnostics_prometheus_bridge")
        self.declare_parameter("metrics_port", 9103)
        start_http_server(self.get_parameter("metrics_port").value)
        self.create_subscription(DiagnosticArray, "/diagnostics_agg", self.on_agg, 10)

    def on_agg(self, msg: DiagnosticArray) -> None:
        for status in msg.status:
            # Names come from the aggregator's fixed tree, so cardinality stays bounded.
            LEVEL.labels(component=status.name).set(level_to_int(status.level))
        LAST_UPDATE.set(time.time())


def main():
    rclpy.init()
    node = DiagnosticsBridge()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == "__main__":
    main()
```

Useful alert expressions on the resulting metrics:



```
max by (component) (robot_diagnostic_level) >= 2
time() - robot_diagnostics_last_update_timestamp_seconds > 10
```

The second expression detects a dead aggregator or bridge. Components that disappear from the tree keep their last value in this simple bridge, so use the last-update gauge, or remove stale label sets, when component sets change dynamically. Never put `values` content into labels, because unbounded label values create high cardinality.

#### Logs

- Log on **level transitions**, not on every cycle, as the Python example does. Use `RCLCPP_WARN_THROTTLE` or equivalent for repeating conditions.
- Include the status name and hardware ID in the log line so that a diagnostic state change and its log entry can be joined later.

#### Traces

When a diagnostic transition coincides with a traced operation, add the diagnostic status name as a span event or attribute (for example, `robot.diagnostic.status`) so an investigation can move from a latency trace to the health state that was active at the time. Keep attribute values bounded.

#### Fleet Forwarding

Forward `/diagnostics_agg` (not raw `/diagnostics`) to central systems. The aggregated stream is smaller and already structured. Tag it with the robot ID at the transport layer (topic remap, message envelope, or the metrics label) because `DiagnosticStatus` has no robot identity field except what you place in `hardware_id` or `name`.

### Common Diagnostic Sources

| Source | Provides | Notes |
| --- | --- | --- |
| `diagnostic_common_diagnostics` | Ready-made monitors such as CPU and NTP | The exact set of monitors depends on the distribution |
| Hardware driver packages | Connection, fault, and firmware statuses | Many ROS 2 drivers already use `diagnostic_updater`. Inspect `/diagnostics` to see what is published |
| Navigation and control stacks | Lifecycle state, controller status | Coverage varies by package. Wrap missing signals with a small bridge node |
| System monitors | Disk, memory, temperature, network | Community packages exist. Evaluate maintenance status before adopting |
| Custom nodes | Anything application-specific | Use `diagnostic_updater` for consistency |
| `diagnostic_remote_logging` | Export of diagnostics to external stores | Newer package, verify availability and supported backends for your distribution [Unverified] |

### Testing and Validation

#### Unit-Testing Check Logic

Keep threshold and state logic in plain classes, then test them without ROS.

```python
from diagnostic_updater import DiagnosticStatusWrapper
from robot_drivers.motor_driver import ERROR, OK, WARN, ThresholdMonitor


def test_hysteresis_and_debounce():
    mon = ThresholdMonitor(warn_set=70.0, warn_clear=65.0, err_set=85.0, err_clear=80.0, debounce=3)
    # Two hot samples are not enough to change state.
    assert mon.update(71.0) == OK
    assert mon.update(71.0) == OK
    assert mon.update(71.0) == WARN          # third consecutive sample escalates
    # A reading between warn_clear and warn_set must not clear the warning.
    for _ in range(5):
        assert mon.update(67.0) == WARN
    # Three samples below warn_clear clear it.
    mon.update(60.0)
    mon.update(60.0)
    assert mon.update(60.0) == OK


def test_status_wrapper_summary():
    stat = DiagnosticStatusWrapper()
    stat.summary(1, "Running hot")
    stat.add("Temperature (C)", "72.0")
    assert stat.message == "Running hot"
    assert stat.values[0].key == "Temperature (C)"
```

#### Integration Test With a Probe Node

```python
import time

import pytest
import rclpy
from diagnostic_msgs.msg import DiagnosticArray
from rclpy.executors import SingleThreadedExecutor


@pytest.fixture(scope="module")
def ros_context():
    rclpy.init()
    yield
    rclpy.shutdown()


def test_motor_driver_reports_temperature_status(ros_context):
    from robot_drivers.motor_driver import MotorDriver

    driver = MotorDriver()
    probe = rclpy.create_node("diagnostics_probe")
    received = []
    probe.create_subscription(
        DiagnosticArray, "/diagnostics", lambda m: received.extend(m.status), 10)

    executor = SingleThreadedExecutor()
    executor.add_node(driver)
    executor.add_node(probe)
    try:
        deadline = time.monotonic() + 5.0       # updater period defaults to 1 s
        while time.monotonic() < deadline and not any("Temperature" in s.name for s in received):
            executor.spin_once(timeout_sec=0.1)
        assert any("motor_driver: Temperature" == s.name for s in received)
    finally:
        executor.shutdown()
        driver.destroy_node()
        probe.destroy_node()
```

#### System-Level Checks

- **Fault injection**: Kill a driver, unplug a sensor in simulation, or throttle a publisher, then confirm the status moves to `WARN` or `ERROR` and the aggregator group follows.
- **Absence test**: Start the system without a required node and confirm its `expected` entries appear as `STALE`.
- **Debounce test**: Feed oscillating values around a threshold and confirm the level does not flap.
- **Aggregator tree test**: Compare the set of names in `/diagnostics_agg` against an approved list so rule typos or renamed nodes fail CI.
- **Load test**: Run the full stack and confirm `/diagnostics` rate and message size stay within budget.

### Performance and Scale

#### Bandwidth Estimate

$$B \approx \frac{N_{status} \cdot s}{T}$$

where $N_{status}$ is the number of statuses published per cycle, $s$ is the average serialized size per status (including `values`), and $T$ is the publish period.

**Example**: 40 raw statuses at about 350 bytes each [Inference], published at 1 Hz, give $B \approx 40 \cdot 350 / 1 = 14{,}000$ B/s per robot on the local network. Forwarding only a 12-item aggregated tree at about 300 bytes per item gives about 3.6 kB/s. Measure real sizes with `ros2 topic bw`.

#### Guidelines

- Keep the updater period at 1 s or slower for most statuses. Diagnostics are state summaries, not telemetry.
- Limit `values` to what an operator needs. Avoid arrays of samples.
- Many statuses from many nodes arrive on one topic, so very large fleets of nodes on a single DDS domain can load discovery and the aggregator. Use per-robot domains or namespaces and a hierarchical aggregation.
- Use `ros2 topic hz /diagnostics` and `ros2 topic bw /diagnostics` as part of regular performance reviews.

### Multi-Robot and Namespacing

- `/diagnostics` is an absolute topic. Running several robots in one ROS graph without isolation mixes their statuses and can cause status name collisions.
- Prefer one DDS domain (or one isolated network segment) per robot, with an aggregator per robot. Forward each robot's `/diagnostics_agg` to a fleet service with the robot ID attached.
- Where robots share a graph, remap the topic per robot (for example, `--ros-args -r /diagnostics:=/robot1/diagnostics`) and run one aggregator per remap. Verify that your updater version honors remapping of the absolute name.
- Use unique node names. Two nodes with the same name produce indistinguishable status names.
- Optionally enable fully qualified names (`use_fqn`, where supported) so namespaces appear in status names.

### Safety and Limits

- Diagnostics have **non-deterministic latency**: update period, aggregator period, transport, and consumer processing all add delay, and messages can be lost under load.
- A `STALE` or `ERROR` status does not stop a robot. A protective stop must be implemented in an independently engineered safety system, such as a safety-rated controller or safety PLC, and not in a diagnostics consumer.
- Diagnostics are **sampled summaries**. They do not replace raw telemetry, logs, or bag recordings for forensics.
- Statuses report what a node believes about itself. A hung node reports nothing, which is why absence detection (staleness and `expected`) matters.
- The `values` field is stringly typed and unvalidated. Treat it as informational and parse defensively.
- Diagnostics can expose sensitive operational details such as locations, faults, and software versions. Apply network segmentation and access control when forwarding them off the robot.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Nothing on `/diagnostics` | No `Updater` constructed, no tasks added, wrong domain ID, QoS mismatch | `ros2 topic info -v /diagnostics`, confirm the node creates an updater and adds at least one task |
| `rqt_robot_monitor` is empty | The aggregator is not running, or no analyzer matches | Launch the aggregator and echo `/diagnostics_agg` |
| Everything is under **Other** | Analyzer rules do not match actual status names | Echo `/diagnostics`, remember the `<node>: <task>` naming, adjust `startswith` or `contains` |
| Healthy items flip to `STALE` | Aggregator `timeout` below the reporter period or jitter, node blocked | Raise `timeout`, check callback duration, check executor starvation |
| Expected component absent from the tree | It never started and has no `expected` entry | Add the status name to `expected` |
| Levels compare incorrectly in Python | `level` is `bytes` | Convert with `int.from_bytes` before arithmetic |
| Status flaps between `OK` and `WARN` | No hysteresis or debounce | Add separate set and clear thresholds and a debounce count |
| `ERROR` during start-up | Check treats "no data yet" as failure | Publish `WARN` "Waiting for first reading" until the first sample |
| Diagnostics delay other callbacks | Blocking I/O in a task callback | Read cached state, poll in a separate timer or thread |
| Exception comparing times in C++ checks | Mixed clock types (`RCL_SYSTEM_TIME` versus `RCL_ROS_TIME`) | Construct times with the node's clock type |
| Duplicate or overwritten statuses | Two tasks with the same name, or two nodes with the same name | Use unique task and node names |
| Config rejected or ignored | YAML nesting differs for your aggregator version | Start from the example YAML shipped with your installed package |
| Prometheus gauge shows old values for removed components | Bridge keeps last label values | Track last-seen times and remove stale label sets |

### Adoption Checklist

1. Define the component inventory and the status names, one status per hardware unit and failure mode.
2. Add `diagnostic_updater` to every driver and long-running node, with a stable `hardware_id`.
3. Implement checks over cached state, with hysteresis and debouncing where values hover near limits.
4. Add rate and timestamp checks to every critical sensor topic.
5. Map lifecycle states to diagnostic levels for managed nodes.
6. Write aggregator YAML with groups, `expected` entries, and a deliberate timeout, then verify the tree in `rqt_robot_monitor`.
7. Record `/diagnostics_agg` and `/diagnostics_toplevel_state` in every bag.
8. Bridge aggregated levels to the metrics and alerting stack, and alert on a stale aggregator.
9. Add unit, integration, and fault-injection tests, and a CI check on the expected status names.
10. Document, in writing, that diagnostics are not a safety mechanism, and keep protective functions in the safety system.

### Conclusion

ROS 2 diagnostics gives a robot a uniform, structured health model: components report a level, a message, a hardware ID, and key-value detail through `diagnostic_updater`, and `diagnostic_aggregator` turns the flat stream into a navigable tree with worst-of group levels and stale detection. The practical quality of the system depends on discipline in check design: bounded status names, cached and thread-safe state, hysteresis with debouncing, explicit start-up states, and `expected` entries so absence is visible. Connected to rosbag2 recording, a Prometheus bridge, and operator GUIs, diagnostics let teams move quickly from "something is wrong" to "which component, since when, and with what values", while safety-critical reactions stay in independent safety systems.

**Related Topics**

- Metrics collection and dashboards with Prometheus and Grafana
- Distributed tracing with OpenTelemetry
- Structured logging and log aggregation for ROS 2
- ROS 2 managed (lifecycle) nodes and system bring-up
- Watchdogs, heartbeats, and liveliness QoS policies
- Recording and replaying telemetry with rosbag2 and MCAP
- Foxglove and `rqt` tooling for runtime inspection
- Service Level Objectives and alert design for robot fleets
- Time synchronization (chrony, PTP) and clock monitoring
- Functional safety boundaries between monitoring and safety systems
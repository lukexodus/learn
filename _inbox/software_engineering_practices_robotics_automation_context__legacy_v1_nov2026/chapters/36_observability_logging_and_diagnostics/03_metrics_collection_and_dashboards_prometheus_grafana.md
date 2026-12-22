## Metrics Collection and Dashboards (Prometheus, Grafana)


### Purpose and Scope

Robotic and automation systems are distributed, resource-constrained, and safety-relevant. Operators need to know whether robots are alive, whether control loops meet their deadlines, how batteries and motors are trending, and whether missions are completing. **Metrics** are numeric measurements sampled over time. They are the cheapest and most aggregation-friendly observability signal for answering those fleet-level questions.

**Prometheus** is an open-source monitoring system built around a multi-dimensional time-series data model, a pull-based collection model, and a query language (PromQL). **Grafana** is a visualization and dashboarding platform that queries Prometheus (and many other data sources) to render panels, dashboards, and alerts. Together they form the most widely adopted open-source metrics stack.

This reference covers:

- Where metrics fit relative to logs and traces
- Prometheus architecture and data model
- Instrumenting ROS 2 and C++ robot software
- Exporters, configuration, PromQL, recording and alerting rules, and Alertmanager
- Grafana provisioning and dashboard design
- Deployment topologies, capacity planning, testing, security, and troubleshooting

**Key Points**

- Metrics describe aggregate behavior over time. They do not replace raw high-rate telemetry (for example, 1 kHz joint states) or event logs.
- Prometheus pulls from HTTP `/metrics` endpoints. Robots expose metrics, and the server decides when to scrape.
- Label design (cardinality) is the main scaling and cost lever.
- Monitoring and alerting are operational tools and must never be the mechanism that implements a safety function such as an emergency stop.
- Behavior and defaults described here may vary by Prometheus and Grafana version. Verify against the documentation for the release you deploy.

### Metrics in the Observability Landscape

| Signal | Question it answers | Cost profile | Robotics example |
| --- | --- | --- | --- |
| Metrics | How much, how often, how fast, trending which way? | Low and bounded per series | p99 control-loop duration, battery ratio |
| Logs | What exactly happened at this moment? | Grows with event volume | "Motor driver 3 overcurrent at 14:02:11" |
| Traces | Where did time go across components? | Grows with request volume | Planner request through perception to controller |
| Raw telemetry and bags | What was the full sensor and actuator state? | Very high | MCAP/rosbag recording of lidar, IMU, joint states |

A common workflow is to detect an anomaly through a metric alert, narrow the time range and robot on a dashboard, and then pivot to logs, traces, or recorded bags for root cause.

### Prometheus Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 480" width="920" height="480" role="img" aria-labelledby="pipeline-title">
<title id="pipeline-title">Metrics Pipeline for a Robot Fleet (svg_diagram)</title>
<rect x="0" y="0" width="920" height="480" fill="#ffffff" />
<text x="460" y="30" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="17" font-weight="bold" fill="#111111">Metrics Pipeline for a Robot Fleet (svg_diagram)</text>
<rect x="20" y="60" width="250" height="380" rx="10" fill="#e8f1fb" stroke="#1565c0" stroke-width="2" />
<text x="145" y="86" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#0d47a1">Robot (edge compute)</text>
<rect x="40" y="105" width="210" height="80" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="145" y="132" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">Control loop (C++)</text>
<text x="145" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">/metrics on :9102</text>
<text x="145" y="170" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">histograms, overrun counters</text>
<rect x="40" y="210" width="210" height="80" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="145" y="237" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">ROS 2 metrics bridge</text>
<text x="145" y="257" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">/metrics on :9101</text>
<text x="145" y="275" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">battery, diagnostics, tasks</text>
<rect x="40" y="315" width="210" height="80" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="145" y="342" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111111">node_exporter</text>
<text x="145" y="362" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">/metrics on :9100</text>
<text x="145" y="380" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">CPU, memory, disk, temperature</text>

<text x="145" y="426" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#0d47a1`">Link: Ethernet / Wi-Fi / LTE</text>

<rect x="390" y="100" width="210" height="300" rx="10" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="495" y="126" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#bf360c">Prometheus Server</text>
<rect x="410" y="145" width="170" height="44" rx="5" fill="#ffffff" stroke="#e65100" />
<text x="495" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Service discovery + scraper</text>
<rect x="410" y="205" width="170" height="44" rx="5" fill="#ffffff" stroke="#e65100" />
<text x="495" y="232" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">TSDB (local retention)</text>
<rect x="410" y="265" width="170" height="44" rx="5" fill="#ffffff" stroke="#e65100" />
<text x="495" y="292" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Rule evaluation</text>
<rect x="410" y="325" width="170" height="44" rx="5" fill="#ffffff" stroke="#e65100" />
<text x="495" y="352" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">HTTP API and UI :9090</text>
<rect x="690" y="60" width="210" height="100" rx="10" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="795" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#880e4f">Alertmanager :9093</text>
<text x="795" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">group, dedupe, route, silence</text>
<text x="795" y="130" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">to Slack, pager, webhook</text>
<rect x="690" y="195" width="210" height="100" rx="10" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="795" y="223" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">Grafana :3000</text>
<text x="795" y="245" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">dashboards, variables</text>
<text x="795" y="265" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">annotations, alert rules</text>
<rect x="690" y="330" width="210" height="110" rx="10" fill="#ede7f6" stroke="#4527a0" stroke-width="2" />
<text x="795" y="358" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#311b92">Long-term store (optional)</text>
<text x="795" y="382" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Mimir, Thanos,</text>
<text x="795" y="400" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">VictoriaMetrics, or similar</text>
<line x1="390" y1="150" x2="252" y2="150" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<line x1="390" y1="250" x2="252" y2="250" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<line x1="390" y1="355" x2="252" y2="355" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<text x="321" y="140" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">scrape (pull)</text>
<text x="321" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">every 5-15 s</text>
<line x1="600" y1="150" x2="688" y2="115" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<text x="640" y="116" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">alerts</text>
<line x1="688" y1="245" x2="602" y2="245" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<text x="645" y="232" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">PromQL</text>
<line x1="600" y1="355" x2="688" y2="380" stroke="#37474f" stroke-width="2" marker-end="url(#arrow)" />
<text x="642" y="352" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">remote_write</text>

<text x="460" y="468" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#333333`">Prometheus pulls from robots. Outbound-only setups use an agent-mode instance with remote_write.</text>

</svg>

#### Components

- **Prometheus server**: Scrapes targets, stores samples in a local time-series database (TSDB), evaluates recording and alerting rules, and serves the PromQL HTTP API.
- **Exporters and instrumented applications**: Processes that expose metrics in the Prometheus text exposition format (or OpenMetrics) over HTTP. Exporters translate third-party systems (OS, hardware, PLCs) into that format.
- **Service discovery**: Static configuration, file-based discovery (`file_sd`), DNS, Kubernetes, Consul, and others, used to find robots as the fleet changes.
- **Alertmanager**: Receives firing alerts from Prometheus and handles grouping, deduplication, routing, silencing, and inhibition.
- **Pushgateway** (niche): A cache for metrics from short-lived batch jobs. It is not intended for long-running robot processes, because it keeps stale values and hides target health.
- **Remote storage integration**: `remote_write` and `remote_read` allow shipping samples to a long-term or horizontally scalable backend.
- **Grafana**: Queries Prometheus through its HTTP API to render dashboards and, optionally, evaluate alert rules.

#### Why Pull Works Well for Robots

- **Target health is free.** Every scrape produces an `up` series (1 on success, 0 on failure), so "robot unreachable" is a first-class signal.
- **Central control.** Scrape intervals, relabeling, and sample limits are managed on the server rather than baked into robot firmware.
- **Simple robot-side code.** A robot only needs to serve `/metrics`.

Pull needs the server to reach the robot. For robots behind NAT or on cellular links, the usual pattern is a lightweight Prometheus **agent-mode** instance (or another scraper) on the robot or site gateway that scrapes locally and forwards with `remote_write`.

#### Alert State Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Inactive
    Inactive --> Pending: expression becomes true
    Pending --> Inactive: expression false before for duration elapses
    Pending --> Firing: expression true for the full for duration
    Firing --> Inactive: expression false and alert resolves
    Firing --> NotificationSent: sent to Alertmanager
```

### Data Model and Metric Types

A Prometheus time series is identified by a **metric name** and a set of **labels** (key-value pairs). Each sample is a 64-bit float value with a millisecond timestamp.



```
robot_battery_charge_ratio{robot_id="amr-001", fleet="warehouse-a"}  0.82
```

Internally, the name is stored as the special label `__name__`. Any change in any label value creates a distinct series.

#### Metric Types

| Type | Behavior | Typical robotics use | Common functions |
| --- | --- | --- | --- |
| Counter | Monotonically increasing, resets to 0 on process restart | Faults, completed tasks, dropped frames, overruns | `rate()`, `increase()` |
| Gauge | Arbitrary value that goes up and down | Battery ratio, temperature, queue depth, e-stop state | `avg_over_time()`, `deriv()`, `max_over_time()` |
| Histogram | Cumulative bucket counters plus `_sum` and `_count` | Control-loop duration, inference latency, task duration | `histogram_quantile()` over `rate()` |
| Summary | Client-side quantiles plus `_sum` and `_count` | Rare. Quantiles cannot be aggregated across robots | Read the quantile series directly |

Prefer **histograms** over summaries for fleet use, because bucket counters can be summed across robots before computing a quantile. Newer Prometheus releases also support **native histograms** (sparse, high-resolution), which may require a feature flag or specific client library versions. Check the documentation for your version.

#### Naming Conventions

- Use `snake_case` with a subsystem prefix, such as `robot_`, `nav_`, or `perception_`.
- Use **base units** in the name suffix: `_seconds`, `_bytes`, `_meters`, `_radians`, `_celsius`, `_volts`, `_amperes`.
- Counters end in `_total`.
- Ratios in the range 0 to 1 use `_ratio`. Timestamps use `_timestamp_seconds`. Metadata uses `_info`.
- Do not encode a label value in a metric name. Use `robot_motor_temperature_celsius{joint="elbow"}`, not `robot_elbow_temperature`.

#### Labels and Cardinality

The number of active series for a metric is roughly the product of the distinct values of each label:

$$N_{series} = \prod_{i=1}^{k} |L_i|$$

where $|L_i|$ is the number of distinct values of label $i$. Histograms multiply this further: each bucket, plus `_sum` and `_count`, is its own series.

**Good labels** are bounded and low-cardinality, such as `robot_id`, `fleet`, `joint`, `loop`, `task_type`, and `fault_code`.

**Bad labels** are unbounded or high-churn, such as `task_uuid`, `timestamp`, `pose_x`, `error_message`, and `ros_topic_with_dynamic_namespace`. Put these in logs or traces instead.

#### Enumerated State Pattern

For discrete robot states, use one series per state with value 0 or 1 (a "state set"):



```
robot_state{robot_id="amr-001", state="idle"}      0
robot_state{robot_id="amr-001", state="moving"}    1
robot_state{robot_id="amr-001", state="charging"}  0
robot_state{robot_id="amr-001", state="fault"}     0
```

This keeps the set of states bounded and makes `sum by (state) (robot_state)` a fleet-wide state count.

### Designing a Robotics Metric Inventory

Start from the questions operators must answer, then define metrics for each subsystem.

| Subsystem | Example metrics | Type |
| --- | --- | --- |
| Compute | `node_cpu_seconds_total`, `node_memory_MemAvailable_bytes`, `node_hwmon_temp_celsius` | Counter, Gauge |
| Power | `robot_battery_charge_ratio`, `robot_battery_voltage_volts`, `robot_charging` | Gauge |
| Motion and control | `robot_control_loop_duration_seconds`, `robot_control_loop_overruns_total`, `robot_motor_temperature_celsius{joint}` | Histogram, Counter, Gauge |
| Perception | `perception_frames_processed_total`, `perception_frames_dropped_total`, `perception_inference_duration_seconds` | Counter, Histogram |
| Navigation | `nav_replans_total`, `nav_localization_covariance_trace`, `nav_goal_failures_total` | Counter, Gauge |
| Mission | `robot_tasks_completed_total{task_type}`, `robot_task_duration_seconds{task_type}`, `fleet_task_queue_depth` | Counter, Histogram, Gauge |
| Communications | `robot_link_rssi_dbm`, `robot_ros_topic_rate_hertz{topic}` (bounded topic set), `robot_packet_loss_ratio` | Gauge |
| Safety and faults | `robot_estop_active`, `robot_faults_total{code}`, `robot_diagnostic_level{component}` | Gauge, Counter |
| Metadata | `robot_info{model, firmware}`, `robot_software_info{version, git_sha}` | Gauge (value 1) |

**Mapping classic frameworks to robots**

- **USE** (Utilization, Saturation, Errors) fits resources such as CPU, memory, battery, and network.
- **RED** (Rate, Errors, Duration) fits services and tasks such as perception inference, planning requests, and mission execution.
- The **Four Golden Signals** (latency, traffic, errors, saturation) map to control-loop latency, task throughput, fault rates, and queue depth or CPU saturation.

### Instrumenting Robot Software

#### Python and ROS 2: Metrics Bridge Node

This example exposes battery, diagnostics, odometry freshness, faults, and task durations from a ROS 2 node using `prometheus_client`.

```python
#!/usr/bin/env python3
"""ROS 2 node that exposes robot operational metrics for Prometheus."""
import time

import rclpy
from diagnostic_msgs.msg import DiagnosticArray
from nav_msgs.msg import Odometry
from prometheus_client import Counter, Gauge, Histogram, Info, start_http_server
from rclpy.node import Node
from sensor_msgs.msg import BatteryState

BATTERY_RATIO = Gauge("robot_battery_charge_ratio", "Battery state of charge (0.0 to 1.0).")
BATTERY_VOLTS = Gauge("robot_battery_voltage_volts", "Battery terminal voltage.")
CHARGING = Gauge("robot_charging", "1 if the robot is charging, else 0.")
DIAG_LEVEL = Gauge(
    "robot_diagnostic_level",
    "ROS diagnostic level: 0=OK, 1=WARN, 2=ERROR, 3=STALE.",
    ["component"],
)
LAST_ODOM = Gauge(
    "robot_last_odom_timestamp_seconds",
    "Unix time when the last odometry message was received.",
)
FAULTS = Counter("robot_faults", "Fault events by code.", ["code"])  # exposed as robot_faults_total
TASK_DURATION = Histogram(
    "robot_task_duration_seconds",
    "Mission task duration.",
    ["task_type"],
    buckets=(1, 5, 15, 30, 60, 120, 300, 600),
)
BUILD = Info("robot_software", "Software version information.")

KNOWN_FAULT_CODES = ("E_MOTOR_OVERCURRENT", "E_LIDAR_TIMEOUT", "E_COMMS_LOSS")


def report_fault(code: str) -> None:
    """Increment the fault counter. Only use codes from a bounded set."""
    FAULTS.labels(code=code).inc()


class MetricsBridge(Node):
    def __init__(self):
        super().__init__("metrics_bridge")
        self.declare_parameter("metrics_port", 9101)
        start_http_server(self.get_parameter("metrics_port").value)

        BUILD.info({"version": "2.4.1", "git_sha": "a1b2c3d"})
        # Pre-create known label sets so the series exist at value 0 from the first scrape.
        for code in KNOWN_FAULT_CODES:
            FAULTS.labels(code=code)

        self.create_subscription(BatteryState, "battery_state", self.on_battery, 10)
        self.create_subscription(DiagnosticArray, "/diagnostics", self.on_diagnostics, 10)
        self.create_subscription(Odometry, "odom", self.on_odom, 10)

    def on_battery(self, msg: BatteryState) -> None:
        BATTERY_RATIO.set(msg.percentage)  # sensor_msgs/BatteryState uses 0.0 to 1.0
        BATTERY_VOLTS.set(msg.voltage)
        charging = msg.power_supply_status == BatteryState.POWER_SUPPLY_STATUS_CHARGING
        CHARGING.set(1 if charging else 0)

    def on_diagnostics(self, msg: DiagnosticArray) -> None:
        for status in msg.status:
            # In rclpy, byte fields may arrive as bytes objects, depending on distribution.
            level = status.level
            level = int.from_bytes(level, "little") if isinstance(level, bytes) else int(level)
            DIAG_LEVEL.labels(component=status.name).set(level)

    def on_odom(self, _msg: Odometry) -> None:
        LAST_ODOM.set(time.time())


def main():
    rclpy.init()
    node = MetricsBridge()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

Timing a task with the histogram:

```python
with TASK_DURATION.labels(task_type="pick").time():
    run_pick_task()
```

**Design notes**

- Do not attach `robot_id` inside every metric. Attach identity as **target labels** from service discovery so the application stays unaware of fleet topology.
- Keep `component` values bounded. If diagnostic names include dynamic IDs, normalize or filter them first.
- Pre-initialize known label combinations of counters so `rate()` and `increase()` see a 0 baseline rather than a series that appears mid-window.

**Output**

A scrape of `http://robot:9101/metrics` (abbreviated) returns text like:



```
# HELP robot_battery_charge_ratio Battery state of charge (0.0 to 1.0).
# TYPE robot_battery_charge_ratio gauge
robot_battery_charge_ratio 0.82
# HELP robot_faults_total Fault events by code.
# TYPE robot_faults_total counter
robot_faults_total{code="E_MOTOR_OVERCURRENT"} 0.0
robot_faults_total{code="E_LIDAR_TIMEOUT"} 2.0
# HELP robot_diagnostic_level ROS diagnostic level: 0=OK, 1=WARN, 2=ERROR, 3=STALE.
# TYPE robot_diagnostic_level gauge
robot_diagnostic_level{component="drive_left"} 0.0
robot_software_info{git_sha="a1b2c3d",version="2.4.1"} 1.0
```

#### C++: Control Loop Metrics Without Disturbing Real-Time Behavior

A hard or soft real-time control thread should not take locks, allocate memory, or perform network I/O. A HTTP exposer must live in a separate non-real-time thread. The safe pattern is to push raw durations through a lock-free single-producer single-consumer (SPSC) queue, and let a background thread update the metric objects. Metric library internals (for example, whether a histogram observation takes a lock) vary by library and version, so isolate the control thread from them.

```cpp
#include <prometheus/counter.h>
#include <prometheus/exposer.h>
#include <prometheus/histogram.h>
#include <prometheus/registry.h>

#include <array>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <memory>
#include <thread>

template <typename T, std::size_t N>
class SpscQueue {
 public:
  bool push(const T& v) {  // producer: real-time thread
    const auto h = head_.load(std::memory_order_relaxed);
    const auto next = (h + 1) % N;
    if (next == tail_.load(std::memory_order_acquire)) return false;  // full: drop
    buf_[h] = v;
    head_.store(next, std::memory_order_release);
    return true;
  }
  bool pop(T& out) {  // consumer: metrics thread
    const auto t = tail_.load(std::memory_order_relaxed);
    if (t == head_.load(std::memory_order_acquire)) return false;  // empty
    out = buf_[t];
    tail_.store((t + 1) % N, std::memory_order_release);
    return true;
  }

 private:
  std::array<T, N> buf_{};
  std::atomic<std::size_t> head_{0};
  std::atomic<std::size_t> tail_{0};
};

int main() {
  using namespace std::chrono;

  prometheus::Exposer exposer{"0.0.0.0:9102"};
  auto registry = std::make_shared<prometheus::Registry>();

  auto& hist_family = prometheus::BuildHistogram()
                          .Name("robot_control_loop_duration_seconds")
                          .Help("Wall-clock duration of one control cycle.")
                          .Register(*registry);
  auto& loop_hist = hist_family.Add(
      {{"loop", "joint_ctrl"}},
      prometheus::Histogram::BucketBoundaries{0.0005, 0.001, 0.002, 0.005, 0.01, 0.02});

  auto& overrun_family = prometheus::BuildCounter()
                             .Name("robot_control_loop_overruns_total")
                             .Help("Control cycles that exceeded the 10 ms deadline.")
                             .Register(*registry);
  auto& overruns = overrun_family.Add({{"loop", "joint_ctrl"}});

  auto& drop_family = prometheus::BuildCounter()
                          .Name("robot_metrics_samples_dropped_total")
                          .Help("Samples dropped because the metrics queue was full.")
                          .Register(*registry);
  auto& dropped_counter = drop_family.Add({});

  exposer.RegisterCollectable(registry);

  SpscQueue<double, 4096> queue;
  std::atomic<std::uint64_t> dropped{0};
  std::atomic<bool> running{true};  // clear from a signal handler for clean shutdown

  std::thread drain([&] {
    double v = 0.0;
    while (running.load()) {
      while (queue.pop(v)) {
        loop_hist.Observe(v);
        if (v > 0.010) overruns.Increment();
      }
      const auto d = dropped.exchange(0);
      if (d > 0) dropped_counter.Increment(static_cast<double>(d));
      std::this_thread::sleep_for(milliseconds(50));
    }
  });

  constexpr auto period = milliseconds(10);  // 100 Hz loop
  auto next = steady_clock::now();
  while (running.load()) {
    const auto t0 = steady_clock::now();
    // control_step();  // real work here
    const double dt = duration<double>(steady_clock::now() - t0).count();
    if (!queue.push(dt)) dropped.fetch_add(1, std::memory_order_relaxed);
    next += period;
    std::this_thread::sleep_until(next);
  }
  drain.join();
}
```

CMake linkage (package and target names depend on how `prometheus-cpp` was installed):

```cmake
find_package(prometheus-cpp CONFIG REQUIRED)
target_link_libraries(ctrl PRIVATE prometheus-cpp::pull)
```

**Output**



```
# TYPE robot_control_loop_duration_seconds histogram
robot_control_loop_duration_seconds_bucket{le="0.0005",loop="joint_ctrl"} 9000
robot_control_loop_duration_seconds_bucket{le="0.001",loop="joint_ctrl"} 38000
robot_control_loop_duration_seconds_bucket{le="0.002",loop="joint_ctrl"} 50500
robot_control_loop_duration_seconds_bucket{le="0.005",loop="joint_ctrl"} 51100
robot_control_loop_duration_seconds_bucket{le="0.01",loop="joint_ctrl"} 51190
robot_control_loop_duration_seconds_bucket{le="0.02",loop="joint_ctrl"} 51198
robot_control_loop_duration_seconds_bucket{le="+Inf",loop="joint_ctrl"} 51200
robot_control_loop_duration_seconds_sum{loop="joint_ctrl"} 47.3
robot_control_loop_duration_seconds_count{loop="joint_ctrl"} 51200
```

#### Textfile Collector for Scripts and Legacy Components

`node_exporter`'s textfile collector reads `*.prom` files from a directory, which is useful for cron jobs and shell scripts. Always write atomically (write to a temp file, then rename) so a scrape never reads a partial file.

```bash
#!/usr/bin/env bash
# Run with: node_exporter --collector.textfile.directory=/var/lib/node_exporter/textfile
set -euo pipefail
dir=/var/lib/node_exporter/textfile
tmp=$(mktemp "$dir/.robot_calibration.prom.XXXXXX")
age=$(( $(date +%s) - $(stat -c %Y /etc/robot/calibration.yaml) ))
cat > "$tmp" <<EOF
# HELP robot_calibration_age_seconds Seconds since the calibration file was last modified.
# TYPE robot_calibration_age_seconds gauge
robot_calibration_age_seconds ${age}
EOF
chmod 644 "$tmp"
mv "$tmp" "$dir/robot_calibration.prom"
```

#### OpenTelemetry Interoperability

Applications instrumented with OpenTelemetry metrics can reach Prometheus through the OpenTelemetry Collector's Prometheus exporter or `prometheusremotewrite` exporter. Recent Prometheus releases can also receive OTLP directly when explicitly enabled. The flag and support level are version-dependent, so confirm in the release documentation.

### Exporters

| Exporter | Provides | Notes |
| --- | --- | --- |
| `node_exporter` | CPU, memory, disk, network, hwmon temperatures | Linux robots and edge computers. Port 9100 by default |
| `cAdvisor` | Per-container CPU, memory, I/O | Useful for containerized ROS 2 stacks |
| `process-exporter` | Per-process resource usage | Track specific robot processes by name |
| `blackbox_exporter` | Probe HTTP, TCP, ICMP, DNS from outside | Measures reachability and latency to robots, PLCs, and cloud endpoints |
| `snmp_exporter` | SNMP devices | Industrial switches and access points |
| Textfile collector | Script-produced metrics | Calibration age, firmware checksums, license expiry |
| GPU and Jetson exporters | GPU utilization, memory, thermals | Community exporters exist, and names and capabilities vary. Verify before adoption |
| Protocol bridges (Modbus, OPC UA, MQTT) | PLC and sensor values as metrics | Community-maintained. Evaluate maintenance status and polling impact on the device |

Bind exporters to the loopback or a management interface, and avoid exposing them on a robot's operational or public network.

### Configuring Prometheus

#### Core Configuration

```yaml
# prometheus.yml
global:
  scrape_interval: 15s
  scrape_timeout: 10s
  evaluation_interval: 15s
  external_labels:
    site: warehouse-a
    replica: prom-01

rule_files:
  - /etc/prometheus/rules/*.yml

alerting:
  alertmanagers:
    - static_configs:
        - targets: ["alertmanager:9093"]

scrape_configs:
  - job_name: prometheus
    static_configs:
      - targets: ["localhost:9090"]

  - job_name: robot-app
    file_sd_configs:
      - files: ["/etc/prometheus/targets/robots/*.yml"]
        refresh_interval: 1m
    sample_limit: 5000        # fail the scrape if a target exposes too many samples
    label_limit: 30
    metric_relabel_configs:
      - source_labels: [__name__]
        regex: "go_gc_.*"
        action: drop          # drop noisy runtime metrics you never use
      - regex: "task_uuid"
        action: labeldrop     # defensive removal of an unbounded label

  - job_name: robot-control
    scrape_interval: 5s       # faster for control-loop health
    file_sd_configs:
      - files: ["/etc/prometheus/targets/control/*.yml"]

  - job_name: robot-node
    file_sd_configs:
      - files: ["/etc/prometheus/targets/node/*.yml"]
```

File-based service discovery target file (typically generated by fleet management tooling):

```yaml
# /etc/prometheus/targets/robots/amr-001.yml
- targets: ["amr-001.fleet.local:9101"]
  labels:
    robot_id: amr-001
    fleet: warehouse-a
    model: amr-x2
```

#### Operational Guidance

- **Scrape interval**: 5 to 15 seconds is typical for robot operational metrics. Shorter intervals multiply storage and CPU cost.
- **Range windows**: Use a `rate()` window of at least four times the scrape interval, so the window always contains enough samples (for example, `[1m]` for a 15 s scrape).
- **Timestamps**: Prometheus assigns the scrape time to samples, so robot clock drift does not distort the series. Clock synchronization (NTP or chrony) still matters for any timestamps robots expose as values, such as `robot_last_odom_timestamp_seconds`.
- **Staleness**: When a target disappears or a series stops being exposed, Prometheus marks it stale. Instant queries otherwise look back up to a default lookback window (5 minutes in many versions).
- **Reload**: Send `SIGHUP` or enable `--web.enable-lifecycle` and `POST /-/reload` to apply changes without restart.
- **Version note**: Prometheus 3.x introduced behavior changes relative to 2.x (for example, range selector boundary handling and default UI). Review the migration guide when upgrading.

### PromQL Essentials

#### Selectors and Matchers



```
robot_battery_charge_ratio                          # all robots
robot_battery_charge_ratio{fleet="warehouse-a"}     # exact match
robot_faults_total{code=~"E_MOTOR.*"}               # regex match
robot_faults_total{code!="E_COMMS_LOSS"}            # negative match
robot_battery_charge_ratio[5m]                      # range vector (5 minutes of samples)
robot_battery_charge_ratio offset 1d                # value one day ago
```

#### Key Functions

- `rate(counter[w])`: Per-second average increase over the window, handling counter resets and extrapolating to window edges.
- `irate(counter[w])`: Instantaneous rate from the last two samples. It is useful for volatile, zoomed-in graphs but poor for alerting.
- `increase(counter[w])`: Total increase over the window (a scaled `rate`).
- `avg_over_time`, `max_over_time`, `min_over_time`: Aggregate gauge samples across a window.
- `deriv(gauge[w])` and `predict_linear(gauge[w], t)`: Slope and linear extrapolation of a gauge.
- `histogram_quantile(φ, buckets)`: Estimate a quantile from histogram buckets.
- `absent(v)`: Returns 1 if the selector matches nothing. It is useful for detecting a missing series.
- `label_replace`, `label_join`: Manipulate labels in queries.

Conceptually, the counter rate over a window of length $w$ is:

$$\text{rate}(c[w]) \approx \frac{c(t) - c(t-w)}{w}$$

with counter resets compensated and boundary extrapolation applied.

#### Histogram Quantile Estimation

`histogram_quantile` assumes observations are evenly distributed inside a bucket and interpolates linearly:

$$q \approx l + (u - l)\cdot\frac{r - n_l}{n_u - n_l}$$

where $l$ and $u$ are the lower and upper bounds of the bucket containing the target rank, $r = \varphi \cdot n_{total}$, and $n_l$, $n_u$ are the cumulative counts at those bounds.

**Example** (using the sample control-loop output): For $\varphi = 0.99$, $n_{total} = 51200$, so $r = 50688$. The target rank falls in the bucket $(0.002, 0.005]$, where $n_l = 50500$ and $n_u = 51100$:

$$q \approx 0.002 + 0.003\cdot\frac{50688 - 50500}{51100 - 50500} \approx 0.00294\ \text{s}$$

So the estimated p99 is about 2.94 ms. The accuracy is bounded by bucket resolution, so choose bucket boundaries around your real deadlines (for example, put a boundary at the 10 ms control period).

#### Aggregation and Vector Matching



```
sum by (fleet) (robot_battery_charge_ratio < 0.2)            # counts via filter, then sum
avg without (robot_id) (robot_battery_charge_ratio)           # keep all labels except robot_id
robot_battery_charge_ratio * on (robot_id) group_left (model) robot_info
```

The last query enriches a gauge with the `model` label from an info metric (`robot_info` with constant value 1). This keeps static metadata out of high-volume series.

#### Practical Robotics Queries

| Goal | Query |
| --- | --- |
| Robots currently reachable | `count(up{job="robot-app"} == 1)` |
| Robots below 20 percent battery | `count(robot_battery_charge_ratio < 0.2)` |
| Fault rate per robot | `sum by (robot_id) (rate(robot_faults_total[5m]))` |
| Control-loop p99 per robot | `histogram_quantile(0.99, sum by (robot_id, le) (rate(robot_control_loop_duration_seconds_bucket[5m])))` |
| Control-loop overrun ratio | `sum by (robot_id) (rate(robot_control_loop_overruns_total[5m])) / sum by (robot_id) (rate(robot_control_loop_duration_seconds_count[5m]))` |
| Tasks completed per hour by fleet | `sum by (fleet) (increase(robot_tasks_completed_total[1h]))` |
| CPU utilization per robot | `1 - avg by (robot_id) (rate(node_cpu_seconds_total{mode="idle"}[5m]))` |
| Memory pressure | `1 - node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes` |
| Odometry data age (seconds) | `time() - robot_last_odom_timestamp_seconds` |
| Estimated time to empty (seconds) | `(robot_battery_charge_ratio / -deriv(robot_battery_charge_ratio[15m])) and deriv(robot_battery_charge_ratio[15m]) < 0` |

The time-to-empty query is a linear estimate. Real discharge curves are nonlinear and depend on load, so treat the result as a rough indicator [Inference].

Subqueries evaluate an expression at a resolution over a range, such as the worst 5-minute error rate over the past hour:



```
max_over_time(sum by (robot_id) (rate(robot_faults_total[5m]))[1h:1m])
```

### Recording and Alerting Rules

#### Recording Rules

Recording rules precompute expensive expressions and store the result as a new series. Name them with the convention `level:metric:operations`.

```yaml
# /etc/prometheus/rules/robot_recording.yml
groups:
  - name: robot_recording
    interval: 15s
    rules:
      - record: robot:control_loop_duration_seconds:p99_5m
        expr: >
          histogram_quantile(0.99,
            sum by (robot_id, loop, le)
              (rate(robot_control_loop_duration_seconds_bucket[5m])))

      - record: robot:faults:rate5m
        expr: sum by (robot_id) (rate(robot_faults_total[5m]))

      - record: fleet:robot_battery_charge_ratio:avg
        expr: avg by (fleet) (robot_battery_charge_ratio)
```

#### Alerting Rules

```yaml
# /etc/prometheus/rules/robot_alerts.yml
groups:
  - name: robot_alerts
    rules:
      - alert: RobotMetricsDown
        expr: up{job="robot-app"} == 0
        for: 2m
        labels:
          severity: page
        annotations:
          summary: "Robot {{ $labels.robot_id }} metrics endpoint is down"

      - alert: RobotBatteryLow
        expr: robot_battery_charge_ratio < 0.15 unless on (robot_id) robot_charging == 1
        for: 1m
        labels:
          severity: warning
        annotations:
          summary: "Robot {{ $labels.robot_id }} battery at {{ $value | humanizePercentage }} and not charging"

      - alert: ControlLoopDeadlineMisses
        expr: robot:control_loop_duration_seconds:p99_5m > 0.010
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "Control loop {{ $labels.loop }} on {{ $labels.robot_id }} p99 exceeds the 10 ms period"

      - alert: RobotFaultBurst
        expr: sum by (robot_id) (increase(robot_faults_total[10m])) > 5
        labels:
          severity: warning
        annotations:
          summary: "More than 5 faults in 10 minutes on {{ $labels.robot_id }}"

      - alert: MotorOverTemperature
        expr: robot_motor_temperature_celsius > 80
        for: 3m
        labels:
          severity: page
        annotations:
          summary: "Motor {{ $labels.joint }} on {{ $labels.robot_id }} above 80 C"

      - alert: OdometryStale
        expr: time() - robot_last_odom_timestamp_seconds > 5
        for: 30s
        labels:
          severity: warning
        annotations:
          summary: "No odometry on {{ $labels.robot_id }} for more than 5 seconds"
```

The thresholds above are illustrative and should be tuned to the robot's hardware specifications and operating envelope.

**Alert design guidance**

- Alert on **symptoms** (missed deadlines, stale data, failing tasks) rather than every cause.
- Use `for:` to suppress transient spikes. Longer durations reduce noise but delay detection.
- Every alert needs an actionable annotation and, ideally, a runbook link.
- An alert condition that depends on a series that may vanish (the robot is offline) should be paired with an `up` or `absent()` alert.

#### Alertmanager Routing

```yaml
# alertmanager.yml
route:
  receiver: ops-slack
  group_by: [alertname, fleet]
  group_wait: 30s
  group_interval: 5m
  repeat_interval: 4h
  routes:
    - matchers:
        - severity="page"
      receiver: oncall-pager

receivers:
  - name: ops-slack
    slack_configs:
      - channel: "#robot-ops"
        api_url_file: /etc/alertmanager/secrets/slack_url
        send_resolved: true
  - name: oncall-pager
    webhook_configs:
      - url: "http://pager-bridge:8080/alert"

inhibit_rules:
  - source_matchers:
      - alertname="RobotMetricsDown"
    target_matchers:
      - severity="warning"
    equal: [robot_id]
```

The inhibition rule suppresses warning-level alerts for a robot that is already known to be unreachable, which avoids a flood of secondary alerts.

**Safety note**: Metric alerting has inherent latency (scrape interval, evaluation interval, `for:` duration, and notification delivery). It must not be relied on to trigger or implement protective stops. Those must remain in independently engineered safety systems.

### Grafana

#### Role and Core Concepts

Grafana connects to **data sources** (Prometheus, Loki, Tempo, SQL databases, cloud services) and renders **panels** arranged in **dashboards**. Key concepts:

- **Panels**: Time series, Stat, Gauge, Bar gauge, State timeline, Status history, Table, Heatmap, Logs, and others. Each panel holds one or more queries.
- **Variables**: Dropdowns that parameterize queries, referenced as `$robot_id` or `${robot_id}`. Query variables can populate from `label_values(metric, label)`.
- **Transformations**: Client-side reshaping of query results (join, filter, rename, calculate).
- **Value mappings and thresholds**: Convert numeric states into text and colors (for example, 0 = OK green, 2 = ERROR red).
- **Annotations**: Overlay events (deployments, e-stop activations, mission starts) on time series.
- **Links and data links**: Jump from a panel to another dashboard, a log view, or an external tool such as a bag viewer, preserving time range and variables.
- **Alerting**: Grafana-managed alert rules, contact points, and notification policies that can query multiple data sources.
- **Explore**: An ad hoc query workspace for investigating without editing a dashboard.

#### Special Query Variables

- `$__interval`: Grafana's computed step based on panel width and time range.
- `$__rate_interval`: A rate window that automatically adapts and is at least four times the scrape interval. Prefer it for `rate()` queries in dashboards:



```
rate(robot_faults_total{robot_id="$robot_id"}[$__rate_interval])
```

#### Provisioning Data Sources and Dashboards

Provisioning stores configuration in files so Grafana instances are reproducible and reviewable in version control.

```yaml
# /etc/grafana/provisioning/datasources/prometheus.yml
apiVersion: 1
datasources:
  - name: Prometheus
    uid: prom-main
    type: prometheus
    access: proxy
    url: http://prometheus:9090
    isDefault: true
    jsonData:
      timeInterval: 15s     # should match the scrape interval
      httpMethod: POST
```

```yaml
# /etc/grafana/provisioning/dashboards/robotics.yml
apiVersion: 1
providers:
  - name: robotics
    orgId: 1
    folder: Robotics
    type: file
    disableDeletion: true
    allowUiUpdates: false
    options:
      path: /var/lib/grafana/dashboards
      foldersFromFilesStructure: true
```

#### Dashboard JSON (Excerpt)

Dashboards are JSON documents. This excerpt defines a `robot_id` variable, a battery stat panel, and a control-loop latency panel. The JSON schema evolves with Grafana versions, so the `schemaVersion` and some field names may differ in your deployment.

```json
{
  "uid": "robot-detail",
  "title": "Robot Detail",
  "tags": ["robotics"],
  "schemaVersion": 39,
  "time": { "from": "now-6h", "to": "now" },
  "refresh": "10s",
  "templating": {
    "list": [
      {
        "name": "robot_id",
        "type": "query",
        "datasource": { "type": "prometheus", "uid": "prom-main" },
        "query": { "query": "label_values(robot_battery_charge_ratio, robot_id)", "refId": "robots" },
        "refresh": 2,
        "includeAll": false,
        "multi": false
      }
    ]
  },
  "panels": [
    {
      "id": 1,
      "type": "stat",
      "title": "Battery",
      "gridPos": { "x": 0, "y": 0, "w": 6, "h": 5 },
      "datasource": { "type": "prometheus", "uid": "prom-main" },
      "targets": [
        { "refId": "A", "expr": "robot_battery_charge_ratio{robot_id=\"$robot_id\"}" }
      ],
      "fieldConfig": {
        "defaults": {
          "unit": "percentunit",
          "min": 0,
          "max": 1,
          "thresholds": {
            "mode": "absolute",
            "steps": [
              { "color": "red", "value": null },
              { "color": "orange", "value": 0.15 },
              { "color": "green", "value": 0.3 }
            ]
          }
        },
        "overrides": []
      }
    },
    {
      "id": 2,
      "type": "timeseries",
      "title": "Control loop p99 duration",
      "gridPos": { "x": 6, "y": 0, "w": 18, "h": 8 },
      "datasource": { "type": "prometheus", "uid": "prom-main" },
      "targets": [
        {
          "refId": "A",
          "legendFormat": "{{loop}}",
          "expr": "histogram_quantile(0.99, sum by (loop, le) (rate(robot_control_loop_duration_seconds_bucket{robot_id=\"$robot_id\"}[$__rate_interval])))"
        }
      ],
      "fieldConfig": { "defaults": { "unit": "s" }, "overrides": [] }
    }
  ]
}
```

#### Dashboards as Code

For fleets of dashboards, avoid hand-edited JSON. Options include Jsonnet-based libraries (Grafonnet), the Grafana Foundation SDK (typed builders in several languages), the Grafana Terraform provider, and, on Kubernetes, ConfigMaps loaded by a sidecar or the Grafana Operator. Store the source in Git, review changes in pull requests, and deploy through CI.

#### Grafana Alerting vs Prometheus Alerting

- **Prometheus rules plus Alertmanager**: Rules live in Git next to the metrics, evaluate close to the data, and work even if Grafana is down. Prefer this for core operational alerts.
- **Grafana-managed alerts**: Useful when conditions span multiple data sources (metrics plus logs plus SQL) or when non-engineers manage alerts through the UI.

Avoid duplicating the same alert in both systems. Duplicates cause double notifications and drift.

### Dashboard Design

#### Hierarchy

Use a drill-down structure: broad health first, then narrowing by site, robot, and subsystem.

```mermaid
flowchart TD
    A["Fleet Overview: robots online, alerts firing, throughput"] --> B["Site or Zone View: per-site health"]
    B --> C["Robot Detail: variable robot_id"]
    C --> D["Drive and Motion: control loop, motor temperature"]
    C --> E["Power: battery, charging, time to empty"]
    C --> F["Compute and Network: CPU, memory, link quality"]
    C --> G["Mission and Tasks: throughput, duration, failures"]
    D --> H["Logs, traces, and bags linked by time range"]
    E --> H
    F --> H
    G --> H
```

#### Layout Principles

- **Top row**: Stat or status panels with thresholds that answer "is anything wrong right now?"
- **Middle rows**: Time series for rates, latencies, and utilization, grouped by subsystem.
- **Bottom rows**: Detail tables and diagnostics.
- Put the most important panels top-left and keep consistent units and colors across dashboards.
- Use **state timeline** or **status history** panels for discrete states (idle, moving, charging, fault) rather than line charts.
- Use `histogram_quantile` over multiple quantiles (p50, p95, p99) rather than only averages, because tail latency is what breaks control deadlines.
- Show alert thresholds as constant lines or threshold regions so operators see headroom.
- Keep the number of series per panel small (roughly under ten) or aggregate, because dense legends are unreadable.
- Use dashboard **variables** (`$robot_id`, `$fleet`) and **repeat panels or rows** by variable for per-robot views, but be careful that repeating across an entire large fleet multiplies query load.

#### Example Panel Set for the Robot Detail Dashboard

| Panel | Type | Query concept |
| --- | --- | --- |
| Robot state | State timeline | `robot_state{robot_id="$robot_id"} == 1` with the `state` label as the series name |
| Battery | Stat and time series | `robot_battery_charge_ratio` with thresholds |
| Control-loop latency | Time series | p50, p95, p99 from histogram buckets |
| Overrun ratio | Time series | overruns rate divided by cycle rate |
| Motor temperatures | Time series | `robot_motor_temperature_celsius` by `joint` |
| Fault rate | Bar or time series | `rate(robot_faults_total[$__rate_interval])` by `code` |
| CPU and memory | Time series | `node_exporter` expressions |
| Task durations | Heatmap | `robot_task_duration_seconds_bucket` increase by `le` |
| Odometry age | Stat | `time() - robot_last_odom_timestamp_seconds` |

### Deployment Topologies

#### Single-Site Docker Compose

```yaml
# docker-compose.yml (example image versions: pin to the stable releases you have validated)
services:
  prometheus:
    image: prom/prometheus:v3.0.0
    command:
      - --config.file=/etc/prometheus/prometheus.yml
      - --storage.tsdb.path=/prometheus
      - --storage.tsdb.retention.time=15d
      - --storage.tsdb.retention.size=20GB
      - --web.enable-lifecycle
    volumes:
      - ./prometheus/prometheus.yml:/etc/prometheus/prometheus.yml:ro
      - ./prometheus/rules:/etc/prometheus/rules:ro
      - ./prometheus/targets:/etc/prometheus/targets:ro
      - prom-data:/prometheus
    ports: ["9090:9090"]

  alertmanager:
    image: prom/alertmanager:v0.27.0
    volumes:
      - ./alertmanager/alertmanager.yml:/etc/alertmanager/alertmanager.yml:ro
      - ./alertmanager/secrets:/etc/alertmanager/secrets:ro
    ports: ["9093:9093"]

  grafana:
    image: grafana/grafana:11.3.0
    environment:
      GF_SECURITY_ADMIN_PASSWORD__FILE: /run/secrets/grafana_admin_password
      GF_USERS_ALLOW_SIGN_UP: "false"
    volumes:
      - ./grafana/provisioning:/etc/grafana/provisioning:ro
      - ./grafana/dashboards:/var/lib/grafana/dashboards:ro
      - grafana-data:/var/lib/grafana
    secrets: [grafana_admin_password]
    ports: ["3000:3000"]

  node-exporter:
    image: prom/node-exporter:v1.8.2
    pid: host
    network_mode: host
    volumes:
      - /:/host:ro,rslave
    command: ["--path.rootfs=/host"]

volumes:
  prom-data:
  grafana-data:

secrets:
  grafana_admin_password:
    file: ./secrets/grafana_admin_password.txt
```

#### Fleet With Edge Agents and Central Store

When robots roam over unreliable networks, or when central servers cannot reach them inbound, run an **agent-mode** Prometheus on the robot or site gateway. Agent mode scrapes and forwards but does not store long-term, query, or evaluate rules. The flag is `--agent` in Prometheus 3.x and was `--enable-feature=agent` in 2.x, so check the documentation for your version.

```yaml
# edge-agent.yml
global:
  scrape_interval: 15s
  external_labels:
    robot_id: amr-001
    fleet: warehouse-a

scrape_configs:
  - job_name: robot-app
    static_configs:
      - targets: ["localhost:9101", "localhost:9102"]
  - job_name: robot-node
    static_configs:
      - targets: ["localhost:9100"]

remote_write:
  - url: https://metrics.example.com/api/v1/push
    basic_auth:
      username: robot-amr-001
      password_file: /etc/prometheus/secrets/remote_write_password
    queue_config:
      capacity: 10000
      max_samples_per_send: 2000
```

During a network outage, `remote_write` buffers from the write-ahead log (WAL) and resumes afterward. The buffer is bounded by WAL retention, which is on the order of a couple of hours by default, so longer outages can lose data. Behavior varies by version and configuration.

Central backends such as Grafana Mimir, Thanos, Cortex, and VictoriaMetrics provide multi-tenant, horizontally scalable storage and query. Grafana then points at the central backend rather than at individual servers.

#### Kubernetes

For cloud-side fleet management services, the `kube-prometheus-stack` Helm chart bundles the Prometheus Operator, Alertmanager, Grafana, and standard exporters. The Operator uses `ServiceMonitor` and `PodMonitor` custom resources to configure scraping declaratively.

### Capacity, Retention, and Cardinality

#### Disk Estimate

$$\text{disk} \approx t_{ret} \times r_{ingest} \times b_{sample}$$

where $t_{ret}$ is retention in seconds, $r_{ingest}$ is the ingested samples per second, and $b_{sample}$ is the bytes per sample. Prometheus documentation cites roughly 1 to 2 bytes per sample on average after compression, but this varies with data shape.

**Example**: 50 robots, 400 series each, scraped every 5 seconds, retained for 15 days:

$$r_{ingest} = \frac{50 \times 400}{5} = 4000\ \text{samples/s}$$



$$t_{ret} = 15 \times 86400 = 1{,}296{,}000\ \text{s}$$



$$\text{disk} \approx 1{,}296{,}000 \times 4000 \times 2 \approx 1.04 \times 10^{10}\ \text{bytes} \approx 10.4\ \text{GB}$$

Add headroom for the WAL, compaction, and growth. Memory usage scales mainly with the number of active series, so cardinality control matters more than retention.

#### Controlling Cardinality

- Review label sets in code review. Reject any label whose values are unbounded.
- Enforce `sample_limit`, `label_limit`, and `target_limit` in scrape configs so one misbehaving robot cannot overwhelm the server.
- Drop unused metrics early using `metric_relabel_configs`.
- Inspect the head with the TSDB status page or `/api/v1/status/tsdb`, and watch `prometheus_tsdb_head_series`.
- Downsample long-term data in the long-term backend (when supported) instead of keeping full resolution forever.

### Testing and Validation

Treat monitoring configuration as code and verify it in CI.

```bash
promtool check config prometheus.yml
promtool check rules rules/*.yml
promtool test rules tests/robot_alerts_test.yml

# Lint a live exposition endpoint for naming and format problems
curl -s http://localhost:9101/metrics | promtool check metrics
```

Unit test for an alert rule:

```yaml
# tests/robot_alerts_test.yml
rule_files:
  - ../rules/robot_alerts.yml

evaluation_interval: 15s

tests:
  - interval: 15s
    input_series:
      - series: 'up{job="robot-app", robot_id="amr-001"}'
        values: '1 1 0x20'     # up, up, then down for 21 samples
    alert_rule_test:
      - eval_time: 5m
        alertname: RobotMetricsDown
        exp_alerts:
          - exp_labels:
              severity: page
              job: robot-app
              robot_id: amr-001
            exp_annotations:
              summary: "Robot amr-001 metrics endpoint is down"
```

Additional practices:

- Run Alertmanager's `amtool check-config` and `amtool config routes test` to validate routing.
- Lint dashboard JSON and, where possible, render-test dashboards against a staging Prometheus with synthetic data.
- Simulate failures (disconnect a robot, throttle CPU, inject faults) in a test environment and confirm alerts fire and resolve as designed.

### Security Hardening

- **Transport and authentication**: Prometheus and exporters support TLS and basic authentication through a `--web.config.file`. Scrape jobs can use `scheme: https`, `tls_config`, and `authorization`. Mutual TLS is a good fit for robot-to-server trust.

```yaml
# web-config.yml
tls_server_config:
  cert_file: /etc/prometheus/tls/server.crt
  key_file: /etc/prometheus/tls/server.key
basic_auth_users:
  admin: "<bcrypt-hash>"
```

- **Network exposure**: Do not expose exporter ports or the Prometheus UI to untrusted networks. Segment OT and robot networks, and prefer outbound-only agent patterns when inbound access is undesirable.
- **Prometheus admin APIs**: Leave the lifecycle and admin endpoints disabled or protected, because they can delete data and reload configuration.
- **Grafana**: Disable anonymous access and sign-up, integrate SSO (OIDC/SAML), use role-based access control and folder permissions, create service accounts with scoped tokens for automation, and store secrets outside dashboards.
- **Secrets**: Use files or a secrets manager for passwords, API tokens, and webhook URLs. Avoid placing them in committed configuration.
- **Information exposure**: Metric labels and values can reveal site layouts, schedules, or fault patterns. Treat metrics as operationally sensitive data.

### Troubleshooting and Pitfalls

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Target shows `DOWN` | Network, firewall, wrong port, endpoint not serving | Open the Prometheus Targets page, read the error, and test with `curl` from the Prometheus host |
| Gaps in graphs | Scrape timeouts, robot restarts, Wi-Fi drops | Check `up`, `scrape_duration_seconds`, and the robot's connectivity |
| `rate()` returns nothing | Window shorter than about two scrape intervals, or series absent | Use at least four times the scrape interval and verify the series exists |
| Counter shows spikes after restart | Process restart resets counters | `rate()` and `increase()` handle resets, so avoid graphing raw counters |
| Alert never fires | Series missing, label mismatch, or `for:` too long | Run the expression in the UI, inspect labels, and check rule evaluation state |
| Alert flaps | No hysteresis, noisy gauge | Increase `for:`, use `avg_over_time`, or separate thresholds for firing and clearing |
| Server memory climbs | Cardinality explosion | Inspect head series and top labels, then drop or fix offending labels |
| Dashboards are slow | Expensive queries across the fleet, repeated panels | Add recording rules, reduce series, and tighten time ranges |
| Quantiles look wrong | Buckets do not cover the value range | Redefine buckets around real deadlines and expected ranges |
| Timestamps behave oddly | Clock drift on robots, for values that carry timestamps | Run NTP or chrony, and use `time()` comparisons carefully |
| Metrics missing in Grafana | Wrong data source UID, variable regex, or time range | Run the query in Explore, then compare with the Prometheus UI |

Useful self-monitoring queries include `prometheus_tsdb_head_series`, `scrape_samples_scraped`, `scrape_duration_seconds`, and `rate(prometheus_rule_evaluation_failures_total[5m])`.

### Limits of Prometheus for Robotics Telemetry

Prometheus is designed for operational, aggregated metrics scraped every few seconds. It is a poor fit for:

- **High-rate signals**: A 1 kHz joint trajectory cannot be reproduced from a 5-second scrape. Aggregate inside the process (histogram, min, max, mean, count of threshold crossings) and expose the aggregates. Use bag recording tools (rosbag2, MCAP) and visualizers (Foxglove, PlotJuggler) for raw signals.
- **Event and text data**: Use structured logs (for example, Loki or an equivalent) for fault messages, state transitions, and stack traces.
- **Per-request causality**: Use distributed tracing (OpenTelemetry traces) for cross-component latency analysis.
- **Exactness and audit**: Metrics are sampled and lossy. For compliance records or incident forensics, use durable event logs and recordings.
- **Hard real-time or safety actions**: Monitoring has non-deterministic delays and must not drive safety-critical decisions.

### Conclusion

Prometheus and Grafana give robotics teams a scalable, standards-based path from raw operational signals to fleet-level insight. The workflow starts with a deliberate metric inventory, defines low-cardinality labels, and instruments software with non-intrusive exposition (a ROS 2 bridge in Python, and a lock-free queue plus background exporter for real-time C++ loops). Prometheus scrapes and stores the data, recording and alerting rules turn it into actionable signals, and Alertmanager routes notifications. Grafana, provisioned as code, presents hierarchical dashboards from fleet overview down to robot subsystems. Capacity planning, CI validation of rules, security hardening, and clear awareness of Prometheus's limits keep the system reliable and trustworthy.

**Related Topics**

- Structured logging and log aggregation (Loki, ELK) for robotics
- Distributed tracing with OpenTelemetry for robot software
- ROS 2 diagnostics (`diagnostic_updater`, `diagnostic_aggregator`) design
- Recording and visualizing raw telemetry (rosbag2, MCAP, Foxglove, PlotJuggler)
- Service Level Objectives (SLOs) and error budgets for robot fleets
- Native histograms, exemplars, and OTLP ingestion in Prometheus
- Long-term metric storage and scaling (Mimir, Thanos, VictoriaMetrics)
- Grafana Alerting, notification policies, and on-call integration
- Fleet management dashboards and asset-health analytics
- Observability for edge and intermittently connected devices
- Functional safety boundaries between monitoring and safety systems
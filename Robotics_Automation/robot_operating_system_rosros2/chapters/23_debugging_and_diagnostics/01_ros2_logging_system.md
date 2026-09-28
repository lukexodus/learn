## ROS2 Logging System


### Overview

The ROS 2 logging system (`rclcpp`/`rclpy` logging, backed by the `rcutils`/`rcl` logging infrastructure) provides structured, severity-leveled logging integrated with the ROS graph, supporting console output, file logging, and the `/rosout` topic for system-wide log aggregation. It is distinct from general-purpose language logging frameworks in that log calls are associated with a node's logger name, enabling per-node/per-logger severity filtering.

### Key Points

- Five standard severity levels — **DEBUG, INFO, WARN, ERROR, FATAL** — form a hierarchy where setting a logger's level suppresses all messages below that severity.
- Log calls are macros/functions (`RCLCPP_INFO`, `get_logger().info()` in C++; `self.get_logger().info()` in Python) rather than plain print statements, integrating with the severity/filtering system and the `/rosout` topic.
- **Logger names** follow a hierarchical dot-separated naming convention, typically matching the node's fully-qualified name, allowing severity levels to be configured per-node or per-logger-hierarchy rather than globally.
- Specialized logging macros exist for **throttled**, **once-only**, and **conditional** logging, addressing the common need to avoid flooding output from high-frequency code paths.

### Logging Architecture

```mermaid
flowchart TD
    A[Node Log Call: RCLCPP_INFO / get_logger.info] --> B[rcl/rcutils Logging Layer]
    B --> C[Console Output - stdout/stderr]
    B --> D[/rosout Topic]
    B --> E[Log File - if configured]
    D --> F[rqt_console / other log aggregation tools]
```

### Severity Levels

| Level | Typical Use |
| --- | --- |
| `DEBUG` | Verbose diagnostic detail, disabled by default, enabled during active debugging |
| `INFO` | Normal operational messages, expected during healthy operation |
| `WARN` | Unexpected but recoverable conditions worth operator attention |
| `ERROR` | A failure occurred; functionality is degraded or an operation failed |
| `FATAL` | Unrecoverable failure, typically preceding node shutdown |

Setting a logger's minimum severity suppresses all messages below it — e.g. setting `WARN` means `DEBUG` and `INFO` messages from that logger are not emitted at all.

### Basic Logging Usage (C++)

```cpp
#include "rclcpp/rclcpp.hpp"

class MyNode : public rclcpp::Node
{
public:
  MyNode() : Node("my_node")
  {
    RCLCPP_INFO(this->get_logger(), "Node initialized successfully");
    RCLCPP_DEBUG(this->get_logger(), "Internal state: %d", internal_value_);
    RCLCPP_WARN(this->get_logger(), "Sensor reading out of expected range: %.2f", value);
    RCLCPP_ERROR(this->get_logger(), "Failed to connect to hardware: %s", err_msg.c_str());
  }
};
```

### Basic Logging Usage (Python)

```python
import rclpy
from rclpy.node import Node

class MyNode(Node):
    def __init__(self):
        super().__init__('my_node')
        self.get_logger().info('Node initialized successfully')
        self.get_logger().debug(f'Internal state: {self.internal_value}')
        self.get_logger().warn(f'Sensor reading out of expected range: {value:.2f}')
        self.get_logger().error(f'Failed to connect to hardware: {err_msg}')
```

### Setting Logger Severity

At launch time, per-node:

```bash
ros2 run my_pkg my_node --ros-args --log-level my_node:=DEBUG
```

Or globally for all loggers in a process:

```bash
ros2 run my_pkg my_node --ros-args --log-level DEBUG
```

Within a launch file:

```python
Node(
    package='my_pkg',
    executable='my_node',
    arguments=['--ros-args', '--log-level', 'debug'],
)
```

At runtime, via service call (supported when the node exposes the standard logging service):

```bash
ros2 service call /my_node/set_logger_level rcl_interfaces/srv/SetLoggerLevel \
  "{name: 'my_node', level: {level: 10}}"  # 10 = DEBUG
```

### Logger Hierarchy

Logger names follow a dot-separated hierarchy, commonly mirroring node namespace/name structure, allowing severity to be set at different granularity:

```mermaid
flowchart TD
    A[rcl] --> B[my_robot]
    B --> C[my_robot.navigation]
    B --> D[my_robot.perception]
    C --> E[my_robot.navigation.planner]
    C --> F[my_robot.navigation.controller]
```

Setting severity on a parent logger (e.g. `my_robot.navigation`) affects all child loggers beneath it unless a child has its own explicit override, enabling coarse or fine-grained control depending on debugging needs.

### Throttled and Once-Only Logging

For high-frequency code paths (e.g. inside a sensor callback running at 100Hz), unthrottled logging quickly floods output and can itself introduce performance overhead. Specialized macros address this:

```cpp
// Logs at most once every 1000ms, regardless of call frequency
RCLCPP_INFO_THROTTLE(this->get_logger(), *this->get_clock(), 1000,
                     "Current velocity: %.2f", velocity);

// Logs only on the very first call, ignored on all subsequent calls
RCLCPP_INFO_ONCE(this->get_logger(), "First scan received");

// Logs only when the condition is true
RCLCPP_WARN_EXPRESSION(this->get_logger(), value > threshold,
                       "Value exceeded threshold: %.2f", value);
```

```python
self.get_logger().info('Current velocity: {:.2f}'.format(velocity),
                        throttle_duration_sec=1.0)

self.get_logger().info('First scan received', once=True)
```

| Macro/Pattern Suffix | Behavior |
| --- | --- |
| `_THROTTLE` | Limits log frequency to at most once per specified duration |
| `_ONCE` | Emits only on the first invocation, ever |
| `_EXPRESSION` | Only emits if an additional boolean condition is true |
| `_SKIPFIRST` | Suppresses only the very first occurrence (useful to avoid startup-transient noise) |

### The /rosout Topic

By default, log messages at or above a certain severity are also published to the system-wide `/rosout` topic (`rcl_interfaces/msg/Log`), enabling any tool or node to observe log output across the entire running system without parsing console text:

```bash
ros2 topic echo /rosout
```

```mermaid
flowchart LR
    A[Node A Logger] -->|publishes| B[/rosout]
    C[Node B Logger] -->|publishes| B
    D[Node C Logger] -->|publishes| B
    B --> E[rqt_console]
    B --> F[Custom Log Aggregation Node]
    B --> G[Log Recording to Bag File]
```

The `/rosout` message includes structured fields — severity level, logger name, timestamp, source file/line, function name — beyond the raw message text, enabling structured filtering/searching downstream rather than relying on text parsing.

### rqt_console

A GUI tool for interactively viewing, filtering, and searching `/rosout` messages by severity, node, and message content, useful for live system monitoring or reviewing recorded log output from a bag file:

```bash
ros2 run rqt_console rqt_console
```

### File-Based Logging

Independent of `/rosout`, ROS 2 also supports writing logs to disk, configured via environment variables:

```bash
export ROS_LOG_DIR=/var/log/my_robot
export RCUTILS_LOGGING_USE_STDOUT=1
export RCUTILS_LOGGING_BUFFERED_STREAM=1
```

| Environment Variable | Purpose |
| --- | --- |
| `ROS_LOG_DIR` | Directory where per-node log files are written |
| `RCUTILS_LOGGING_USE_STDOUT` | Controls whether console output goes to stdout vs. stderr |
| `RCUTILS_LOGGING_BUFFERED_STREAM` | Buffers output for performance; can delay visibility of recent log lines during live debugging |
| `RCUTILS_COLORIZED_OUTPUT` | Enables/disables ANSI color-coding of severity levels in console output |

### Custom Log Formatting

```bash
export RCUTILS_CONSOLE_OUTPUT_FORMAT="[{severity}] [{time}] [{name}]: {message}"
```

Available substitution tokens typically include `{severity}`, `{name}` (logger name), `{time}`, `{file_name}`, `{line_number}`, `{function_name}`, and `{message}`, allowing console output to be tailored for readability or downstream parsing needs.

### Common Issues

- **DEBUG messages not appearing despite code calling `RCLCPP_DEBUG`**: default logger severity is typically `INFO`, suppressing `DEBUG` unless explicitly raised via `--log-level` or `set_logger_level`.
- **Log flooding from a high-frequency callback**: unthrottled logging inside a fast callback (e.g. a sensor subscription) both floods console/`/rosout` output and can itself introduce measurable overhead; switch to `_THROTTLE` or `_ONCE` variants.
- **`/rosout` shows no messages from a specific node**: verify the node hasn't been configured to disable `/rosout` publishing (`--ros-args --disable-rosout-logs`), and that severity filtering isn't suppressing the expected messages before they'd be published.
- **Log output delayed or missing during live debugging**: buffered output streams (`RCUTILS_LOGGING_BUFFERED_STREAM`) can delay visibility; disable buffering during interactive debugging sessions if immediate output is needed.
- **Excessive log volume in production degrading performance**: audit for inappropriately verbose default severity levels or missing throttling on frequently-executed log statements, particularly within real-time-sensitive code paths.

**Related Topics**

- ros2 bag Recording and Playback for capturing log output alongside topic data
- rqt_console usage for live and post-hoc log analysis
- Diagnostics (diagnostic_updater/diagnostic_aggregator) as a structured alternative to free-text logging
- Real Time Control Considerations regarding logging overhead in real-time-critical code paths
- Debugging tools and workflows for correlating logs with runtime behavior
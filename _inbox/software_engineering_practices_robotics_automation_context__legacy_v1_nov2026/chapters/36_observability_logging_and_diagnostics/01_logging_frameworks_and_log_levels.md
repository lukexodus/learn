## Logging Frameworks and Log Levels


### Prerequisites

Each prerequisite below is a short refresher. Behavioral details in this reference (defaults, macro names, flags) may vary by framework version, so verify them against the documentation of the release you deploy.

| Prerequisite | One-line refresher |
| --- | --- |
| Standard streams | A process has `stdout` (normal output) and `stderr` (diagnostics). Both can be redirected to files or pipes. |
| Threads and blocking I/O | A thread that writes to disk or a terminal may block while waiting for the operating system. Blocking inside a time-critical loop causes missed deadlines. |
| Control loop | A robot's control software typically runs a fixed-rate loop (for example 100 Hz to 1 kHz) that must finish each iteration within its period. |
| Nodes and processes | A robotic system is usually split into several cooperating processes (drivers, perception, planning, control), each producing its own diagnostic output. |

**Concrete starting point: why `print` is not enough**

```python
# A naive diagnostic approach
print("gripper closed")
print("force:", force)
print("ERROR: grasp failed")
```

This approach has these problems:

- No timestamp, so events cannot be correlated with sensor data.
- No severity, so a critical failure looks identical to a routine message.
- No source, so you cannot tell which node produced the line.
- No way to silence chatty output without editing code.
- No routing to files, rotation, or remote collection.

A **logging framework** solves each of these. A **log level** is the severity label that lets you filter messages without editing code.

---

### Why Logging Matters in Robotics

Robotic and automation systems have constraints that make disciplined logging more important than in typical desktop software:

- **Headless operation:** Robots in warehouses, fields, or factory cells often have no attached display, so logs are the main window into behavior.
- **Post-mortem analysis:** Failures (a collision, a dropped part, an emergency stop) are often not reproducible, and the log may be the only record.
- **Distributed components:** A single behavior spans many processes, so logs from all of them must be correlated.
- **Real-time budgets:** Logging must not itself cause missed control deadlines.
- **Constrained storage and bandwidth:** Embedded computers have limited disks and intermittent network links.
- **Safety and compliance:** Some industrial contexts require auditable records of faults and operator actions.

---

### Anatomy of a Log Record

A **log record** is the data structure created each time code emits a message. Frameworks differ in naming, but most carry these fields:

| Field | Purpose | Robotics example |
| --- | --- | --- |
| Timestamp | When the event occurred | `2025-03-14 09:21:07.482` |
| Level | Severity | `WARNING` |
| Logger name | Which component emitted it | `robot.arm.gripper` |
| Message | Human-readable description | `Grip force below threshold` |
| Source location | File, function, line | `gripper.py:88 (close)` |
| Thread / process ID | Concurrency context | `thread 14023` |
| Structured fields | Machine-readable key/value pairs | `robot_id=amr-07, force_n=2.1` |
| Exception info | Traceback if applicable | Stack trace text |

---

### Log Levels

#### Definition

A **log level** (or **severity**) is an ordered label attached to each record. The framework compares it against a **threshold** and emits the record only if it is at least as severe as the threshold.

$$\text{emit}(r) =
\begin{cases}
1 & \text{if } \text{severity}(r) \ge \text{threshold} \\
0 & \text{otherwise}
\end{cases}$$

For example, with the threshold set to `INFO`, `INFO`, `WARNING`, `ERROR`, and `CRITICAL` records are emitted, while `DEBUG` records are discarded.

#### Severity Ladder

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img">
<title>Log Level Severity Ladder (svg_diagram)</title>
<rect x="0" y="0" width="700" height="340" fill="#ffffff" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Log Level Severity Ladder (svg_diagram)</text>
<rect x="20" y="45" width="150" height="36" fill="#f4a3a3" stroke="#333333" />
<text x="30" y="68" font-family="sans-serif" font-size="14" fill="#111111">FATAL / CRITICAL</text>
<text x="185" y="68" font-family="sans-serif" font-size="13" fill="#111111">Unrecoverable; trigger safe stop or shutdown</text>
<rect x="20" y="90" width="150" height="36" fill="#f7c2a0" stroke="#333333" />
<text x="30" y="113" font-family="sans-serif" font-size="14" fill="#111111">ERROR</text>
<text x="185" y="113" font-family="sans-serif" font-size="13" fill="#111111">Operation failed; system continues, possibly degraded</text>
<rect x="20" y="135" width="150" height="36" fill="#fbe7a1" stroke="#333333" />
<text x="30" y="158" font-family="sans-serif" font-size="14" fill="#111111">WARN / WARNING</text>
<text x="185" y="158" font-family="sans-serif" font-size="13" fill="#111111">Unexpected but recoverable (for example a sensor dropout)</text>
<rect x="20" y="180" width="150" height="36" fill="#bfe3b4" stroke="#333333" />
<text x="30" y="203" font-family="sans-serif" font-size="14" fill="#111111">INFO</text>
<text x="185" y="203" font-family="sans-serif" font-size="13" fill="#111111">Lifecycle and milestone events</text>
<line x1="10" y1="221" x2="690" y2="221" stroke="#c0392b" stroke-width="2" stroke-dasharray="8,5" />
<rect x="20" y="230" width="150" height="36" fill="#bcd7f0" stroke="#333333" />
<text x="30" y="253" font-family="sans-serif" font-size="14" fill="#111111">DEBUG</text>
<text x="185" y="253" font-family="sans-serif" font-size="13" fill="#111111">Diagnostic detail for developers</text>
<rect x="20" y="275" width="150" height="36" fill="#dcdcdc" stroke="#333333" />
<text x="30" y="298" font-family="sans-serif" font-size="14" fill="#111111">TRACE (varies)</text>
<text x="185" y="298" font-family="sans-serif" font-size="13" fill="#111111">Per-cycle firehose; usually compiled out in production</text>
<text x="20" y="331" font-family="sans-serif" font-size="12" fill="#c0392b">Dashed line: threshold = INFO. Rows above the line are emitted; rows below are discarded.</text>
</svg>

#### Level Semantics with Robotics Examples

| Level | Meaning | Who acts? | Robotics example |
| --- | --- | --- | --- |
| TRACE | Extremely fine-grained detail, often per control cycle | Developer only | `Joint 3 torque cmd=0.412 Nm` at 1 kHz |
| DEBUG | Internal state useful when diagnosing | Developer | `Planner: expanded 1842 nodes, cost=3.7` |
| INFO | Normal, noteworthy lifecycle events | Operator or nobody | `Calibration complete`, `Mission 42 started` |
| WARN | Something unexpected, but the system recovered or continues | Someone should look eventually | `LiDAR packet gap 120 ms`, `Control loop overran by 2 ms` |
| ERROR | An operation failed | Someone or something must respond | `Grasp failed after 3 retries`, `Motion plan not found` |
| FATAL / CRITICAL | The component cannot continue safely | Immediate response | `Encoder fault on joint 2: entering safe stop` |

**Key Points**

- **Choose levels by required response, not by drama.** If nobody needs to act, it is not an `ERROR`.
- **Expected conditions are not errors.** A "no object detected" result from a vision routine is normal data, so log it at `DEBUG` or `INFO`.
- **Pair `FATAL` with an action.** Logging `FATAL` and then continuing normally makes the severity meaningless. Log it, then stop the motion, release the brake, shut down the node, or take whatever safe action applies.
- **Keep semantics consistent across the team.** A project-wide level policy matters more than any single choice.

#### Numeric Values Differ Across Frameworks

Frameworks store levels as integers, but the **numbering and direction are not universal**. Always compare using the framework's API, never raw numbers copied between systems.

| Framework | Scale (least to most severe, unless noted) |
| --- | --- |
| Python `logging` | `NOTSET`=0, `DEBUG`=10, `INFO`=20, `WARNING`=30, `ERROR`=40, `CRITICAL`=50 |
| ROS 2 (`rcutils`, `rcl_interfaces/msg/Log`) | `DEBUG`=10, `INFO`=20, `WARN`=30, `ERROR`=40, `FATAL`=50 |
| spdlog (C++) | `trace`=0, `debug`=1, `info`=2, `warn`=3, `err`=4, `critical`=5, `off`=6 |
| glog (C++) | `INFO`=0, `WARNING`=1, `ERROR`=2, `FATAL`=3 (plus numeric verbosity via `VLOG(n)`) |
| syslog (RFC 5424) | **Inverted:** 0=Emergency, 1=Alert, 2=Critical, 3=Error, 4=Warning, 5=Notice, 6=Informational, 7=Debug |
| Apache Log4j 2 (Java) | **Inverted internal values:** `OFF`=0, `FATAL`=100, `ERROR`=200, `WARN`=300, `INFO`=400, `DEBUG`=500, `TRACE`=600, `ALL`=max |

---

### How Logging Frameworks Work

#### Core Components

Most frameworks share the same building blocks, under different names:

| Concept | Also called | Role |
| --- | --- | --- |
| **Logger** | Category, named logger | The object application code calls. Has a name and a level. |
| **Record** | Event, entry | The data created per call (see the anatomy above). |
| **Handler** | Sink, appender, transport | Sends records to a destination (console, file, socket, syslog). |
| **Formatter** | Layout, pattern | Converts a record into text or JSON. |
| **Filter** | Predicate | Optional extra rule to accept or reject records. |

#### Pipeline

```mermaid
flowchart LR
    A["log.warning call"] --> B{"Logger level check"}
    B -- "below threshold" --> X["Discarded (cheap exit)"]
    B -- "passes" --> C["Create LogRecord"]
    C --> D["Logger filters"]
    D --> E["Handler 1: console, INFO"]
    D --> F["Handler 2: file, DEBUG"]
    D --> G["Handler 3: network, WARNING"]
    E --> E1["Formatter"] --> E2["stderr"]
    F --> F1["Formatter"] --> F2["Rotating file"]
    G --> G1["Formatter"] --> G2["Remote collector"]
```

#### Two-Stage Filtering

Levels apply at two places:

1. **Logger level:** decides whether a record is created at all.
2. **Handler level:** decides whether a particular destination accepts the record.

This lets one logger send `DEBUG` detail to a file while sending only `INFO` and above to the console.

#### Logger Hierarchy

Loggers are usually named with dotted paths (`robot`, `robot.arm`, `robot.arm.gripper`). The dots form a tree. A child logger without its own level inherits the **effective level** of its nearest ancestor that has one set, and records typically **propagate** upward to the handlers of ancestor loggers.

**Key Points**

- Setting the level on `robot` affects `robot.arm` and `robot.arm.gripper` unless they override it.
- In Python, propagation passes records to ancestor *handlers* and does **not** re-check ancestor *logger* levels. Handler levels still apply.
- One logger per module or component, named after it, gives precise control (for example `robot.vision` at `DEBUG` while everything else stays at `INFO`).

#### Synchronous vs Asynchronous Logging

- **Synchronous:** the calling thread formats and writes the record. This is simple, but the caller waits on I/O.
- **Asynchronous:** the calling thread places the record on a **queue** (a buffer shared between threads) and returns. A **background thread** drains the queue and performs the I/O. This protects latency-sensitive threads, at the cost of possibly losing queued records on a crash and of needing a policy for a full queue (block or drop).

---

### Python `logging`

Python's standard library module `logging` provides loggers, handlers, formatters, and filters, and is commonly used for robotics tooling, orchestration, and ROS 2 Python (`rclpy`) projects alongside the ROS logging API.

#### Minimal Usage

**Example**

```python
import logging

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s.%(msecs)03d %(levelname)-8s [%(name)s] %(message)s",
    datefmt="%H:%M:%S",
)

log = logging.getLogger("robot.arm")

log.debug("joint targets computed")          # filtered out (below INFO)
log.info("homing sequence started")
log.warning("joint 2 temperature %.1f C", 71.5)
log.error("homing failed on joint %d", 4)
```

**Output**

```text
09:21:07.482 INFO     [robot.arm] homing sequence started
09:21:07.483 WARNING  [robot.arm] joint 2 temperature 71.5 C
09:21:07.483 ERROR    [robot.arm] homing failed on joint 4
```

**Key Points**

- The root logger's default level is `WARNING`, so `INFO` and `DEBUG` records are dropped unless you configure otherwise.
- `basicConfig` does nothing if the root logger already has handlers (unless `force=True` is passed, available in Python 3.8 and later).
- Use `logger.warning(...)`. The alias `logger.warn(...)` is deprecated.

#### Lazy Formatting

Pass arguments separately from the message template:

```python
log.debug("pose = %s", pose)            # formatted only if DEBUG is enabled
log.debug(f"pose = {pose}")             # always formatted, even when discarded
```

For genuinely expensive argument computation, guard explicitly:

```python
if log.isEnabledFor(logging.DEBUG):
    log.debug("occupancy grid summary: %s", summarize(grid))  # summarize() is costly
```

#### Logging Exceptions

```python
try:
    plan = planner.solve(goal)
except PlanningError:
    log.exception("planner failed for goal %s", goal)   # ERROR level + traceback
    raise
```

`log.exception()` is intended to be called from inside an `except` block. Avoid *both* logging and re-raising at every layer, because the same failure then appears many times. Log where the error is handled, not where it is merely propagated.

#### Full Configuration with `dictConfig`

**Example**

```python
import logging
import logging.config

LOGGING = {
    "version": 1,
    "disable_existing_loggers": False,
    "formatters": {
        "verbose": {
            "format": "%(asctime)s.%(msecs)03d %(levelname)-8s [%(name)s] (%(threadName)s) %(message)s",
            "datefmt": "%Y-%m-%d %H:%M:%S",
        },
        "brief": {"format": "%(levelname)s %(name)s: %(message)s"},
    },
    "handlers": {
        "console": {
            "class": "logging.StreamHandler",
            "level": "INFO",
            "formatter": "brief",
        },
        "file": {
            "class": "logging.handlers.RotatingFileHandler",
            "level": "DEBUG",
            "formatter": "verbose",
            "filename": "robot.log",
            "maxBytes": 5_000_000,
            "backupCount": 3,
        },
    },
    "loggers": {
        "robot": {"level": "DEBUG", "handlers": ["console", "file"], "propagate": False},
        "robot.vision": {"level": "INFO"},   # no handlers: propagates to "robot"
    },
}

logging.config.dictConfig(LOGGING)

logging.getLogger("robot.arm").debug("goal received")       # file only
logging.getLogger("robot.arm").info("motion started")       # console and file
logging.getLogger("robot.vision").debug("frame 812")        # dropped: logger level INFO
```

**Output (console)**

```text
INFO robot.arm: motion started
```

**Output (robot.log)**

```text
2025-03-14 09:21:07.482 DEBUG    [robot.arm] (MainThread) goal received
2025-03-14 09:21:07.483 INFO     [robot.arm] (MainThread) motion started
```

With `maxBytes=5_000_000` and `backupCount=3`, the file handler keeps at most four files (the active one plus three rotated), so disk use is bounded at roughly $5\ \text{MB} \times 4 = 20\ \text{MB}$.

#### Custom Levels

```python
TRACE = 5
logging.addLevelName(TRACE, "TRACE")

def trace(self, msg, *args, **kwargs):
    if self.isEnabledFor(TRACE):
        self._log(TRACE, msg, args, **kwargs)

logging.Logger.trace = trace
```

Adding custom levels is possible but should be done sparingly. Third-party tooling may not recognize them.

#### Non-Blocking Logging with `QueueHandler`

**Example**

```python
import logging
import logging.handlers
import queue

log_queue = queue.Queue(maxsize=10_000)

file_handler = logging.handlers.RotatingFileHandler("robot.log", maxBytes=5_000_000, backupCount=3)
file_handler.setFormatter(logging.Formatter("%(asctime)s %(levelname)s %(name)s %(message)s"))

listener = logging.handlers.QueueListener(log_queue, file_handler, respect_handler_level=True)

root = logging.getLogger()
root.setLevel(logging.DEBUG)
root.addHandler(logging.handlers.QueueHandler(log_queue))

listener.start()
try:
    logging.getLogger("robot.control").info("control loop running")
finally:
    listener.stop()   # drains remaining records before exit
```

**Key Points**

- Producers enqueue records; a listener thread performs the file I/O.
- With a bounded queue, a full queue causes enqueue failures that are routed to the logging error-handling path (typically a message on `stderr`). Test this behavior on your Python version and decide whether dropping or blocking is acceptable.
- Python's logging documentation recommends this pattern for sending records from multiple processes to one destination, using a `multiprocessing.Queue`. Several processes appending to one `RotatingFileHandler` file is unsafe.

#### Python Logging Pitfalls

- **Signal handlers:** The documentation warns that logging from asynchronous signal handlers may not be safe, because the underlying locks are not always re-entrant. Set a flag in the handler and log from normal code.
- **Library vs application:** Libraries should create loggers but not configure handlers. Only the application entry point configures logging.
- **Duplicate output:** Adding handlers to both a child and its parent while `propagate=True` prints records twice.

---

### ROS 2 Logging

**ROS 2** (Robot Operating System 2) is a widely used robotics middleware. Its logging layer is built on `rcutils`/`rcl`, exposed to C++ (`rclcpp`) and Python (`rclpy`). Each node has a logger named after the node, and log output can also be published on a topic.

#### Severity Levels

ROS 2 uses `DEBUG`, `INFO`, `WARN`, `ERROR`, and `FATAL`. The default logger level is `INFO`.

#### Emitting Logs in C++

**Example**

```cpp
#include <chrono>
#include "rclcpp/rclcpp.hpp"

using namespace std::chrono_literals;

class LidarDriver : public rclcpp::Node {
public:
  LidarDriver() : Node("lidar_driver") {
    RCLCPP_INFO(get_logger(), "Driver starting on port %s", port_.c_str());
    timer_ = create_wall_timer(100ms, [this]() { poll(); });
  }

private:
  void poll() {
    RCLCPP_DEBUG(get_logger(), "poll tick");
    if (gap_ms_ > 100) {
      // At most one message every 2000 ms, regardless of call rate
      RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 2000,
                           "No scan data for %d ms", gap_ms_);
    }
  }

  std::string port_{"/dev/ttyUSB0"};
  int gap_ms_{0};
  rclcpp::TimerBase::SharedPtr timer_;
};

int main(int argc, char ** argv) {
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<LidarDriver>());
  rclcpp::shutdown();
  return 0;
}
```

The macro family includes variants for common needs:

| Variant | Behavior |
| --- | --- |
| `RCLCPP_INFO(logger, fmt, ...)` | printf-style message |
| `RCLCPP_INFO_STREAM(logger, expr)` | stream-style (`<<`) message |
| `RCLCPP_INFO_ONCE(...)` | emits only the first time this call site runs |
| `RCLCPP_INFO_THROTTLE(logger, clock, ms, ...)` | rate-limits to one message per `ms` milliseconds |
| `RCLCPP_INFO_SKIPFIRST(...)` | skips the first occurrence |
| `RCLCPP_INFO_EXPRESSION(logger, cond, ...)` | emits only if `cond` is true |

Each exists for `DEBUG`, `INFO`, `WARN`, `ERROR`, and `FATAL`.

#### Emitting Logs in Python (`rclpy`)

```python
import rclpy
from rclpy.node import Node

class Gripper(Node):
    def __init__(self):
        super().__init__("gripper")
        self.get_logger().info("Gripper node ready", once=True)
        self.create_timer(0.1, self.tick)

    def tick(self):
        self.get_logger().debug("tick")
        self.get_logger().warn("Force below threshold", throttle_duration_sec=2.0)

def main():
    rclpy.init()
    rclpy.spin(Gripper())
    rclpy.shutdown()
```

`rclpy` logging methods accept keyword arguments such as `throttle_duration_sec`, `skip_first`, and `once`. Calls that use the same call site with different options are not supported.

#### Setting Levels at Launch

```bash
# Set the default level for all loggers in this process
ros2 run my_pkg lidar_driver --ros-args --log-level debug

# Set the level for one named logger only
ros2 run my_pkg lidar_driver --ros-args --log-level lidar_driver:=debug

# Global default WARN, one subsystem at DEBUG
ros2 run my_pkg lidar_driver --ros-args --log-level warn --log-level lidar_driver.parser:=debug
```

In a Python launch file:

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package="my_pkg",
            executable="lidar_driver",
            name="lidar_driver",
            arguments=["--ros-args", "--log-level", "lidar_driver:=debug"],
        ),
    ])
```

#### Child Loggers and Runtime Level Changes

```cpp
auto parser_logger = get_logger().get_child("parser");   // name: lidar_driver.parser
RCLCPP_DEBUG(parser_logger, "decoded %zu points", n);
```

```python
from rclpy.logging import LoggingSeverity
self.get_logger().set_level(LoggingSeverity.DEBUG)   # change at runtime, in-process
```

Some ROS 2 distributions also support changing a running node's logger levels over a service interface that is enabled through node options. Availability and naming are version-dependent, so consult the documentation for your release.

#### Environment Variables and Output Location

| Variable | Effect |
| --- | --- |
| `RCUTILS_CONSOLE_OUTPUT_FORMAT` | Customizes the console line format using tokens such as `{severity}`, `{name}`, `{message}`, `{time}`, `{file_name}`, `{line_number}`, `{function_name}` |
| `RCUTILS_COLORIZED_OUTPUT` | Forces colored output on (`1`) or off (`0`) |
| `RCUTILS_LOGGING_USE_STDOUT` | Sends logs to `stdout` instead of `stderr` |
| `RCUTILS_LOGGING_BUFFERED_STREAM` | Toggles line-buffering of output |
| `ROS_LOG_DIR` / `ROS_HOME` | Controls where log files are written (default is under `~/.ros/log`) |

```bash
export RCUTILS_CONSOLE_OUTPUT_FORMAT="[{severity}] [{time}] [{name}]: {message} ({file_name}:{line_number})"
```

#### The `/rosout` Topic

By default, each node publishes its log messages on the `/rosout` topic using the `rcl_interfaces/msg/Log` message type. The message carries a numeric level (`DEBUG`=10, `INFO`=20, `WARN`=30, `ERROR`=40, `FATAL`=50), a node name, message text, and source location. This enables remote monitoring and aggregation tools.

```bash
ros2 topic echo /rosout
```

#### Compile-Time Removal

For C++, `rclcpp` supports defining a minimum severity at build time so that lower-severity macros compile to nothing. The exact macro name and mechanism are version-dependent; check the `rclcpp` logging documentation for your distribution.

**Key Points**

- ROS 2 logger names follow the node name, with dots for child loggers.
- Use `_THROTTLE` variants for anything inside a high-rate callback.
- The `_THROTTLE` variants use the clock you pass in. When using a simulated clock, throttling follows simulation time, not wall time.
- [Inference] The default console timestamp is typically wall-clock time, which may differ from simulation time. This is based on observed behavior, so verify it for your distribution when correlating logs with bag recordings.

---

### C++ with spdlog

**spdlog** is a popular header-optional C++ logging library with `fmt`-style formatting, many sinks, and an asynchronous mode. It is common in robotics C++ services outside the ROS logging API.

**Example**

```cpp
#define SPDLOG_ACTIVE_LEVEL SPDLOG_LEVEL_DEBUG   // compile-time floor: must precede the include
#include <spdlog/spdlog.h>
#include <spdlog/async.h>
#include <spdlog/sinks/rotating_file_sink.h>
#include <spdlog/sinks/stdout_color_sinks.h>

int main() {
  // 8192-slot queue, 1 background worker thread
  spdlog::init_thread_pool(8192, 1);

  auto console = std::make_shared<spdlog::sinks::stdout_color_sink_mt>();
  console->set_level(spdlog::level::info);

  auto file = std::make_shared<spdlog::sinks::rotating_file_sink_mt>(
      "robot.log", 5 * 1024 * 1024, 3);
  file->set_level(spdlog::level::debug);

  auto logger = std::make_shared<spdlog::async_logger>(
      "arm_ctrl",
      spdlog::sinks_init_list{console, file},
      spdlog::thread_pool(),
      spdlog::async_overflow_policy::overrun_oldest);

  logger->set_level(spdlog::level::debug);        // runtime logger threshold
  logger->flush_on(spdlog::level::err);           // flush promptly on ERROR and above
  logger->set_pattern("[%Y-%m-%d %H:%M:%S.%e] [%n] [%^%l%$] [thread %t] %v");
  spdlog::set_default_logger(logger);

  SPDLOG_DEBUG("target pose x={:.3f} y={:.3f}", 0.412, -0.108);
  SPDLOG_INFO("controller started at {} Hz", 500);
  SPDLOG_WARN("joint {} temperature {:.1f} C", 2, 71.5);
  SPDLOG_ERROR("homing failed on joint {}", 4);

  spdlog::shutdown();   // flushes and stops the thread pool
  return 0;
}
```

**Output (console, INFO and above)**

```text
[2025-03-14 09:21:07.482] [arm_ctrl] [info] [thread 14023] controller started at 500 Hz
[2025-03-14 09:21:07.482] [arm_ctrl] [warning] [thread 14023] joint 2 temperature 71.5 C
[2025-03-14 09:21:07.483] [arm_ctrl] [error] [thread 14023] homing failed on joint 4
```

**Key Points**

- **Two filtering layers exist for the macros:** `SPDLOG_ACTIVE_LEVEL` removes lower-severity `SPDLOG_*` macro calls at compile time. The logger and sink levels filter at run time.
- **Overflow policy matters:** `overrun_oldest` never blocks the producer but can discard old records. `block` preserves records but can stall the caller when the queue is full. Choose based on whether timing or completeness is more important for that component.
- **Flush policy:** Buffered output is faster, but records still in the buffer can be lost on a crash or power cut. `flush_on(level)` guarantees prompt flushing for severe records. `flush_every(duration)` bounds the delay for the rest.
- Remember `spdlog::shutdown()` (or let loggers be destroyed in an orderly way) so the queue is drained.

#### Other C and C++ Options

- **glog:** Uses `LOG(INFO)`, `LOG(WARNING)`, `LOG(ERROR)`, `LOG(FATAL)` stream-style macros. `LOG(FATAL)` terminates the process. `VLOG(n)` provides numeric verbosity levels controlled by a flag.
- **Zephyr RTOS logging (microcontrollers):** Provides `LOG_DBG`, `LOG_INF`, `LOG_WRN`, `LOG_ERR`, with per-module compile-time level limits.

```c
#include <zephyr/logging/log.h>     /* older releases use <logging/log.h> */

LOG_MODULE_REGISTER(motor_ctrl, LOG_LEVEL_DBG);

void init_encoder(int cpr) {
    LOG_INF("Encoder ready, cpr=%d", cpr);
    LOG_DBG("Index pulse enabled");
}
```

Embedded logging typically defers formatting to a background context and relies on build-time filtering to bound CPU and flash cost.

---

### Framework Comparison

| Framework | Language | Levels | Notable traits |
| --- | --- | --- | --- |
| Python `logging` | Python | DEBUG, INFO, WARNING, ERROR, CRITICAL | Standard library, hierarchical, many handlers, `dictConfig` |
| `loguru` | Python | TRACE, DEBUG, INFO, SUCCESS, WARNING, ERROR, CRITICAL | Minimal setup, convenient sinks |
| `structlog` | Python | Wraps stdlib levels | Structured, processor pipeline, JSON output |
| ROS 2 logging | C++/Python | DEBUG, INFO, WARN, ERROR, FATAL | Per-node loggers, `/rosout`, throttle and once macros |
| spdlog | C++ | trace to critical, off | Fast, `fmt` formatting, async, many sinks |
| glog | C++ | INFO, WARNING, ERROR, FATAL | `VLOG` verbosity, fatal aborts |
| Boost.Log | C++ | User-defined severity enum | Highly configurable, heavier |
| Log4j 2 / SLF4J + Logback | Java | TRACE to FATAL | Mature, configurable appenders, async options |
| Serilog / `Microsoft.Extensions.Logging` | C# / .NET | Verbose/Trace to Fatal/Critical | Structured logging, common in .NET industrial software |
| Zephyr logging | C (embedded) | DBG, INF, WRN, ERR | Compile-time filtering, deferred processing |
| syslog / journald | OS-level | 8 levels (0 to 7) | System-wide collection, daemon integration |

**Key Points**

- When a middleware already provides logging (such as ROS 2), prefer it for node-level output so logs flow into the standard tooling, and use a general framework for non-ROS services.
- A **facade** (for example SLF4J in Java) lets library code log without binding to a specific backend.
- Selection criteria: language and platform, real-time impact, structured output support, sink availability, ecosystem fit, and operational tooling.

---

### Configuring Levels

#### Three Moments to Decide

| When | Mechanism | Example | Trade-off |
| --- | --- | --- | --- |
| **Compile time** | Build flags, macros | `SPDLOG_ACTIVE_LEVEL`, Zephyr module level | Zero cost when removed, but cannot be changed without rebuilding |
| **Startup** | CLI args, environment, config file | `--ros-args --log-level debug` | Flexible per deployment, requires restart |
| **Runtime** | API call, service, signal-triggered flag | `logger.setLevel(...)`, `set_level(...)` | Enables live diagnosis without restart, needs access control |

#### Environment Profiles

| Profile | Console | File | Notes |
| --- | --- | --- | --- |
| Simulation / development | DEBUG | DEBUG | Verbose is fine, no real hardware at risk |
| Continuous integration | INFO | DEBUG (captured as artifact) | Keep logs as test evidence |
| Bench / lab testing | INFO | DEBUG | Capture detail for tuning |
| Field production | WARN or off | INFO, rotated | Bound disk use; ship WARN and above remotely |
| Incident diagnosis | Temporarily DEBUG for one subsystem | DEBUG for that logger | Raise one logger, not everything |

Prefer raising the level of the **specific logger** under investigation instead of lowering the global threshold, which can flood storage and disturb timing.

---

### Performance and Real-Time Considerations

#### Cost Model

Each call has a cheap level check, and an extra cost only if the record passes:

$$T_{\text{call}} = T_{\text{check}} + p \cdot \left( T_{\text{format}} + T_{\text{emit}} \right)$$

where $p$ is the fraction of calls that pass the threshold. [Inference] The level check is generally much cheaper than formatting plus I/O, which is why disabled levels are inexpensive. Actual magnitudes depend on the framework, platform, and sink, so measure on your target hardware.

#### Log Volume Estimate

Log volume grows quickly with rate. For $N$ producers, each emitting at frequency $f_i$ (messages per second) with average size $s_i$ bytes:

$$V = \sum_{i=1}^{N} f_i \cdot s_i \quad \text{(bytes per second)}$$

**Example:** one logger at $f = 1000$ Hz with $s = 120$ bytes produces $120{,}000$ B/s, which is $120{,}000 \times 3600 = 432{,}000{,}000$ bytes, or about 432 MB per hour. Ten such producers generate about 4.3 GB per hour. Retention budget is $D = V \cdot t_{\text{retention}}$.

#### Guidelines

1. **Never log per-cycle at INFO or above** from a high-rate loop. Use `TRACE`/`DEBUG`, throttle, or aggregate (for example, log a summary every second).
2. **Keep blocking I/O off real-time threads.** Use an asynchronous logger so the control thread only enqueues. If you need hard guarantees, use a lock-free or pre-allocated ring buffer, and avoid dynamic allocation in the logging path.
3. **Defer formatting.** Pass arguments rather than pre-built strings.
4. **Throttle and deduplicate** repeated warnings (`_THROTTLE`, `once`, or custom rate limiters). A sensor that fails continuously should produce one message per interval, not thousands.
5. **Bound storage.** Always use rotation and retention limits.
6. **Choose a flush policy deliberately.** Flushing on every record is safest against data loss but slowest. Flushing on severity plus a timer is a common balance.
7. **Decide the full-queue policy** (drop oldest, drop newest, or block) per component, and consider counting dropped records so loss is visible.

**Example: Throttling Helper in Python**

```python
import logging
import time

class RateLimitFilter(logging.Filter):
    """Allow at most one record per message template per interval."""
    def __init__(self, interval_s=2.0):
        super().__init__()
        self.interval_s = interval_s
        self._last = {}

    def filter(self, record):
        key = (record.name, record.levelno, record.msg)
        now = time.monotonic()
        if now - self._last.get(key, float("-inf")) >= self.interval_s:
            self._last[key] = now
            return True
        return False

log = logging.getLogger("robot.lidar")
log.addFilter(RateLimitFilter(2.0))

for _ in range(1000):
    log.warning("No scan data")    # emits roughly once per 2 s of wall time
```

This uses `time.monotonic()`, which is unaffected by wall-clock adjustments.

---

### Structured and Contextual Logging

#### Why Structure

**Structured logging** emits machine-parseable fields (usually JSON) instead of only free text. This makes it practical to query "all `WARNING` records for `robot_id=amr-07` where `force_n < 3`" in a log aggregation system.

**Example: JSON Formatter with the Standard Library**

```python
import json
import logging

class JsonFormatter(logging.Formatter):
    EXTRA_KEYS = ("robot_id", "mission_id", "joint", "force_n")

    def format(self, record):
        payload = {
            "ts": record.created,                # epoch seconds (float)
            "level": record.levelname,
            "logger": record.name,
            "msg": record.getMessage(),
        }
        for key in self.EXTRA_KEYS:
            if hasattr(record, key):
                payload[key] = getattr(record, key)
        if record.exc_info:
            payload["exc"] = self.formatException(record.exc_info)
        return json.dumps(payload)

handler = logging.StreamHandler()
handler.setFormatter(JsonFormatter())
log = logging.getLogger("robot.gripper")
log.setLevel(logging.INFO)
log.addHandler(handler)

log.warning("Grip force low", extra={"robot_id": "amr-07", "joint": "finger_1", "force_n": 2.1})
```

**Output**

```text
{"ts": 1741944067.482, "level": "WARNING", "logger": "robot.gripper", "msg": "Grip force low", "robot_id": "amr-07", "joint": "finger_1", "force_n": 2.1}
```

#### Adding Context Automatically

**Context** such as the robot identity or mission ID should be attached once, not repeated at every call site.

```python
class RobotAdapter(logging.LoggerAdapter):
    def process(self, msg, kwargs):
        return f"[{self.extra['robot_id']}|{self.extra['mission_id']}] {msg}", kwargs

log = RobotAdapter(logging.getLogger("robot.nav"), {"robot_id": "amr-07", "mission_id": "m-42"})
log.info("waypoint reached")
```

**Output**

```text
[amr-07|m-42] waypoint reached
```

**Key Points**

- Use consistent field names across components (`robot_id`, `mission_id`, `node`), because inconsistent names break cross-system queries.
- Include a **correlation identifier** (such as a mission or request ID) so events from multiple processes can be joined.
- Keep human-readable messages even in JSON, because people still read them.

---

### Flight Recorder Pattern

A **flight recorder** keeps recent verbose records in memory and writes them to disk only when something goes wrong. It gives you `DEBUG`-level history leading up to an `ERROR` without paying the disk cost continuously.

Python's `MemoryHandler` flushes when its buffer fills, so it does not behave as a true ring buffer. A bounded `deque` provides overwrite-oldest behavior:

**Example**

```python
import logging
from collections import deque

class RingBufferHandler(logging.Handler):
    def __init__(self, capacity=1000, trigger=logging.ERROR, target=None):
        super().__init__(level=logging.DEBUG)
        self.buffer = deque(maxlen=capacity)   # oldest records are overwritten
        self.trigger = trigger
        self.target = target

    def emit(self, record):
        self.buffer.append(record)
        if record.levelno >= self.trigger and self.target is not None:
            for r in self.buffer:
                self.target.handle(r)
            self.buffer.clear()

incident = logging.FileHandler("incident.log")
incident.setFormatter(logging.Formatter("%(asctime)s %(levelname)s %(name)s %(message)s"))

root = logging.getLogger()
root.setLevel(logging.DEBUG)
root.addHandler(RingBufferHandler(capacity=500, trigger=logging.ERROR, target=incident))

log = logging.getLogger("robot.arm")
log.debug("target pose received")
log.debug("trajectory computed")
log.error("collision detected")       # triggers a dump of the preceding records
```

**Output (incident.log)**

```text
2025-03-14 09:21:07,482 DEBUG robot.arm target pose received
2025-03-14 09:21:07,483 DEBUG robot.arm trajectory computed
2025-03-14 09:21:07,483 ERROR robot.arm collision detected
```

**Key Points**

- The in-memory buffer is lost if the process crashes before a trigger. Pair it with a crash-safe mechanism if post-crash data is required.
- Choose the capacity from the record rate and how much history you need: $\text{capacity} \approx f \cdot t_{\text{history}}$.

---

### Testing Logging Behavior

Tests can assert that important conditions produce the right level and message.

**Example (pytest)**

```python
import logging

def check_temperature(temp_c, log=logging.getLogger("robot.arm")):
    if temp_c > 90:
        log.warning("overheat risk: %.1f C", temp_c)

def test_overheat_warns(caplog):
    with caplog.at_level(logging.WARNING, logger="robot.arm"):
        check_temperature(95.0)
    assert any(
        r.levelno == logging.WARNING and "overheat" in r.getMessage()
        for r in caplog.records
    )
```

Test the *level and key facts* rather than the exact wording, so message edits do not break tests.

---

### Security, Privacy, and Time

- **Do not log secrets:** passwords, tokens, API keys, and private keys. Mask or omit them.
- **Mind personal data:** images, audio, and location from robots operating around people can be sensitive. Log metadata (frame ID, timestamp) instead of raw content.
- **Prevent log injection:** untrusted input containing newlines can forge fake log lines in plain-text logs. Sanitize it or use structured JSON output, where values are escaped.
- **Protect log files and runtime controls:** restrict file permissions, and require authorization for any interface that changes log levels remotely. Python's `logging.config.listen()` accepts configuration over a socket and should be used only with care in trusted environments.
- **Timestamp source:** wall-clock time can jump (network time sync, manual changes), while monotonic clocks cannot be compared across machines. For multi-machine robots, use a synchronized clock and record which clock a timestamp uses (for example, ROS time vs system time).

---

### Anti-Patterns

| Anti-pattern | Why it hurts | Better approach |
| --- | --- | --- |
| `print()` for diagnostics | No level, timestamp, or routing | Use a logging framework |
| Everything at `INFO` | Signal buried in noise | Apply the level semantics table |
| `ERROR` for expected conditions | Alert fatigue | Use `INFO` or `DEBUG`; reserve `ERROR` for failures |
| Logging in a tight loop at high severity | Disk and CPU exhaustion | Throttle, aggregate, or lower the level |
| Eager f-string formatting in `DEBUG` calls | Cost paid even when disabled | Pass arguments lazily |
| Log-and-rethrow at every layer | Duplicate entries | Log once where handled |
| Swallowing exceptions silently | Failures invisible | Log with traceback or re-raise |
| `FATAL` with no action | Level loses meaning | Pair with a safe-stop or shutdown |
| No rotation or retention | Disk fills, robot stops | Size or time-based rotation with limits |
| Secrets or raw sensor data in logs | Security and privacy exposure | Redact; log identifiers |
| Inconsistent level meaning across teams | Unreliable filtering | Document a project-wide policy |
| Multi-process writes to one rotating file | Corruption and lost records | Queue to a single writer or use a log daemon |

---

### Checkpoints

Check your understanding before moving on.

1. **A control loop runs at 500 Hz and logs one 100-byte `INFO` line per iteration. How much data per hour?**

   $500 \times 100 \times 3600 = 180{,}000{,}000$ bytes, about 180 MB per hour from one logger, which is a strong reason to move it to `DEBUG`/`TRACE` or aggregate.
2. **The console handler is set to `INFO` and the file handler to `DEBUG`, but the logger itself is set to `WARNING`. Does a `DEBUG` record reach the file?**

   No. The logger-level check happens first and discards it before any handler sees it.
3. **A warning fires every 10 ms during a sensor outage. Name two techniques to keep it useful.**

   Throttling (for example `_THROTTLE` or a rate-limit filter) and logging once on state change instead of per occurrence.
4. **Why must you avoid comparing a raw syslog level number against a Python level number?**

   Syslog numbers are inverted (lower is more severe), while Python's increase with severity. Use each framework's API for comparisons.
5. **Why is an asynchronous logger preferred in a real-time thread, and what is its main risk?**

   It moves blocking I/O off the critical thread. The risk is lost or dropped records (queue overflow or crash before the queue drains).

---

**Conclusion**

Logging frameworks provide the machinery of loggers, handlers, formatters, and filters, and log levels provide the severity filter that makes that machinery usable at scale. In robotics, the practical goals are to attach levels by required response, route detailed logs to files and concise logs to consoles, throttle high-rate sources, keep blocking I/O away from real-time threads, bound disk use, and attach context so events from many nodes can be correlated. Mastering the ordering of levels, the two-stage filtering model, and the cost model lets you diagnose failures after the fact without compromising runtime behavior.

**Related Topics**

- Structured logging schemas and JSON field conventions
- Log aggregation and shipping (Fluent Bit, Loki, ELK stack)
- Log rotation, retention, and archival policies
- Distributed tracing and correlation IDs across robot nodes
- Metrics and telemetry (counters, gauges, histograms) versus logs
- Rosbag recording and replay for sensor-level diagnostics
- Diagnostics aggregation (`diagnostic_msgs`, health monitoring)
- Real-time safe and lock-free logging techniques
- Crash dumps, core files, and black-box recording
- Alerting rules driven by log severity
- Time synchronization and timestamping across machines
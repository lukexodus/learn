## ros2_tracing and Performance Analysis

### Overview

`ros2_tracing` is the tracing framework for ROS2 that instruments `rclcpp`, `rcl`, and `rmw` internals using LTTng (Linux Trace Toolkit Next Generation) to capture low-overhead, timestamped events for callback execution, message publication/reception, and executor scheduling. Unlike sampling profilers, it produces exact event traces rather than statistical approximations, enabling precise reconstruction of message flow and timing across a running system.

### Architecture

```mermaid
flowchart TD
    A[rclcpp API Calls] --> B[tracetools Instrumentation Points]
    B --> C[LTTng-UST Userspace Tracer]
    C --> D[CTF Trace Files on Disk]
    D --> E[tracetools_analysis / Trace Compass]
    E --> F[Callback Duration Stats]
    E --> G[Message Latency Graphs]
    E --> H[Executor Timeline Visualization]
```

The `tracetools` package embeds tracepoints at key points in `rclcpp`/`rcl` (node creation, callback entry/exit, publish/subscribe calls, executor `spin` events). These tracepoints compile to near-zero-cost no-ops when tracing is disabled, and emit CTF (Common Trace Format) events through LTTng-UST when enabled, giving significantly lower overhead than tools like Callgrind.

### Installation

```bash
sudo apt install ros-<distro>-ros2trace ros-<distro>-tracetools \
    ros-<distro>-tracetools-analysis lttng-tools liblttng-ust-dev
```

**Key Points**

- `ros-<distro>-tracetools` provides the instrumented tracepoints compiled into `rclcpp`/`rcl` binaries shipped by the distro; a custom-built `rclcpp` may need to be rebuilt with tracing enabled if tracepoints don't appear.
- Verify LTTng is functional:

```bash
lttng --version
```

### Recording a Trace

**Basic session**

```bash
ros2 trace start my_session
ros2 run my_package my_node
ros2 trace stop
```

By default, traces are written to `~/.ros/tracing/my_session`.

**Selecting specific events** (reduces trace size and overhead further)

```bash
ros2 trace start my_session \
    --kernel-events "" \
    --ust-events "ros2:*"
```

**Adding kernel events** (requires LTTng kernel modules; useful for correlating ROS2 callbacks with OS-level scheduling)

```bash
ros2 trace start my_session \
    --kernel-events "sched_switch,sched_wakeup"
```

### Analyzing Traces

**Loading with tracetools_analysis**

```python
from tracetools_analysis.loading import load_file
from tracetools_analysis.processor.ros2 import Ros2Handler

events = load_file('my_session/ust/uid/1000/64-bit')
handler = Ros2Handler.process(events)
```

**Extracting callback durations**

```python
callback_durations = handler.data.callback_instances
# DataFrame columns: callback_object, timestamp, duration, intra_process
print(callback_durations.describe())
```

**Output**

```text
       duration
count   4520.0
mean       0.82   # ms
std        0.31
min        0.41
max        3.97
```

This gives exact per-invocation execution time for every registered callback, rather than aggregate CPU percentages, allowing outlier invocations (e.g., a callback that occasionally spikes to 4ms due to a cache miss or lock contention) to be identified individually.

### Message Latency Tracking

`ros2_tracing` can associate a message's publish tracepoint with its corresponding subscription callback tracepoint, computing publish-to-callback latency across the DDS transport.

```python
from tracetools_analysis.processor.ros2 import Ros2Handler

pub_instances = handler.data.publish_instances
sub_instances = handler.data.callback_instances
```

Matching is done by correlating message pointer addresses and timestamps within the trace; intra-process communication (when publisher and subscriber share a process and intra-process comms are enabled) is flagged separately since it bypasses DDS serialization and shows near-zero latency compared to inter-process paths.

### Visualization with Trace Compass

Trace Compass (Eclipse-based GUI) can import the raw CTF trace directly for visual timeline inspection:

1. Open Trace Compass.
2. File → Open Trace... → select the `ust/uid/1000/64-bit` directory.
3. Use the "ROS 2" view group (if the ROS2 analysis plugin is installed) to see per-node callback timelines, executor spin intervals, and message flow arrows between publish and subscribe events.

**Key Points**

- The executor timeline view is particularly useful for diagnosing callback-group serialization issues, since overlapping callback bars on a `SingleThreadedExecutor` visually indicate blocking.
- Message flow arrows crossing process boundaries can reveal unexpected DDS discovery or transport delays not visible from `ros2 topic delay` alone, since `ros2 topic delay` measures header-stamp-to-arrival time while tracing measures actual publish-call-to-callback-entry time.

### Correlating with Kernel Scheduling

When kernel events are included, `sched_switch` events show which thread was running on which CPU core at any timestamp, enabling identification of whether a callback delay was caused by:

- The executor thread being descheduled by the OS (contention with other processes)
- The callback itself running long (application-level cost)
- A dependency (e.g., mutex) held by another thread

```python
kernel_events = handler.data.sched_switch_instances
```

Correlating `sched_switch` gaps with callback entry/exit timestamps distinguishes "the callback was slow" from "the callback was ready but not scheduled," which matters when tuning thread priorities or CPU affinity for real-time nodes. [Inference — this correlation requires kernel tracepoints, which need elevated privileges (`CAP_SYS_ADMIN` or membership in the `tracing` group) to enable; unavailable in some containerized or restricted environments.]

### Comparison with Other Profiling Approaches

| Aspect | ros2_tracing | perf (sampling) | Callgrind |
| --- | --- | --- | --- |
| Overhead | Very low (~µs/event) | Low | Very high (10–50x) |
| Granularity | Exact per-callback events | Statistical samples | Exact instruction counts |
| ROS2-awareness | Native (callback/topic names) | None (raw symbols only) | None |
| Message flow tracking | Yes (publish-to-subscribe) | No | No |
| Suitable for production | Yes | Yes | No |

### Common Pitfalls

- **Missing tracepoints**: If `handler.data.callback_instances` is empty, the installed `rclcpp` may not have been built with tracing enabled, or the `--ust-events` filter excluded relevant events.
- **Clock domain mismatch**: LTTng uses the monotonic system clock for trace timestamps; correlating trace timestamps with `ros2 bag`-recorded message headers (which may use `use_sim_time`) requires converting between the two clock domains, since simulated time does not advance the LTTng trace clock.
- **Trace file size growth**: Long recording sessions with unfiltered kernel events can produce very large CTF files quickly; scope sessions to the specific window of interest and filter events with `--kernel-events`/`--ust-events`.

### Related Topics

- Profiling ROS2 Nodes (general CPU/memory profiling techniques)
- ROS2 Executors and Callback Groups
- Real-Time Scheduling with PREEMPT_RT and ROS2
- Intra-Process Communication in ROS2
- Trace Compass ROS2 Analysis Plugin Configuration
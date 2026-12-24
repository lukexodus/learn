## Profiling ROS2 Nodes


### Overview

Profiling ROS2 nodes means measuring CPU usage, memory allocation, callback latency, and scheduling behavior to identify performance bottlenecks. Because ROS2 nodes run as ordinary OS processes/threads coordinated by an executor, profiling combines general Linux/C++ profiling tools with ROS2-specific instrumentation for callbacks, message passing, and executor scheduling.

### Profiling Layers

```mermaid
flowchart TD
    A[Application Logic] --> B[Callback Execution]
    B --> C[Executor Scheduling]
    C --> D[rclcpp/rclpy Layer]
    D --> E[rcl / rmw Layer]
    E --> F[DDS Middleware]
    F --> G[OS Kernel Networking/Sockets]
    H[Profiling Tools] -.-> A
    H -.-> B
    H -.-> C
    H -.-> E
    H -.-> G
```

Each layer requires different tooling: application-level profilers for callback logic, executor tracing for scheduling delays, and system-level tools for kernel/DDS overhead.

### CPU Profiling

**perf (Linux performance counters)**

```bash
perf record -F 999 -g -- ros2 run my_package my_node
perf report
```

**Key Points**

- `-F 999` sets sampling frequency to avoid aliasing with common periodic timers.
- `-g` captures call graphs, enabling flame graph generation.
- Requires the node binary to have symbols (avoid stripping in release builds, or build with `-DCMAKE_BUILD_TYPE=RelWithDebInfo`).

**Generating a flame graph**

```bash
perf script | stackcollapse-perf.pl | flamegraph.pl > profile.svg
```

**Valgrind/Callgrind**

```bash
valgrind --tool=callgrind ros2 run my_package my_node
callgrind_annotate callgrind.out.<pid>
```

Callgrind provides exact instruction-level call counts but introduces substantial runtime overhead (often 10–50x slowdown), making it unsuitable for real-time-sensitive nodes; it's best used offline on a representative workload rather than during live operation.

### Memory Profiling

**Heaptrack / Massif**

```bash
heaptrack ros2 run my_package my_node
heaptrack_gui heaptrack.my_node.<pid>.zst
```

**Key Points**

- Identifies unexpected heap allocations inside callback hot paths, which is critical in real-time contexts since dynamic allocation introduces non-deterministic latency.
- Common ROS2-specific culprits include `std::vector` growth inside subscription callbacks, message copies from unoptimized `TransformListener` usage, and unbounded QoS history buffers.

### ROS2-Specific Tracing: ros2_tracing

The `ros2_tracing` project (built on LTTng) instruments `rclcpp`/`rcl` internals to trace callback execution, publish/subscribe timing, and executor scheduling with low overhead.

**Setup**

```bash
sudo apt install ros-<distro>-ros2trace ros-<distro>-tracetools
```

**Recording a trace**

```bash
ros2 trace start my_session
ros2 run my_package my_node
ros2 trace stop
```

**Analysis with Trace Compass or the `tracetools_analysis` Python package**

```python
from tracetools_analysis.loading import load_file
from tracetools_analysis.processor.ros2 import Ros2Handler

events = load_file('my_session/ust/uid/1000/64-bit')
handler = Ros2Handler.process(events)
```

This yields per-callback duration statistics, publish-to-subscribe latency, and executor dwell time, which is generally more actionable than generic CPU profiling for identifying ROS2-specific stalls (e.g., a callback blocked waiting on a mutex held by another callback in the same executor).

### Executor-Level Bottlenecks

A common ROS2 performance issue is unintended serialization of callbacks under a `SingleThreadedExecutor`, where a single long-running callback blocks all other callbacks in that executor, including timers.

**Diagnostic pattern**

- Symptom: A high-frequency timer callback's actual invocation period drifts significantly from its configured period.
- Diagnosis: Log entry/exit timestamps for all callbacks on the same executor, or use `ros2_tracing` callback duration traces, to check for overlapping long callbacks.
- Fix: Use `MultiThreadedExecutor` for independent callbacks, or a `CallbackGroup` with `ReentrantCallbackGroup` for callbacks that can safely run concurrently.

```cpp
rclcpp::CallbackGroup::SharedPtr cb_group =
    this->create_callback_group(rclcpp::CallbackGroupType::Reentrant);
```

### Message Passing Latency

**ros2 topic hz / delay**

```bash
ros2 topic hz /scan
ros2 topic delay /scan
```

`ros2 topic delay` compares message header timestamps against arrival time, useful for detecting end-to-end pipeline latency assuming clocks are synchronized and headers are populated correctly. It cannot detect latency for messages without a `Header` field. [Inference — accuracy depends on consistent timestamp population by upstream publishers; nodes that leave `header.stamp` at zero will produce meaningless delay values.]

### DDS-Level Profiling

Since message serialization/transport happens through the RMW layer, DDS vendor-specific tools can reveal transport-level bottlenecks invisible to application profiling:

- **Fast DDS**: `fastdds_statistics_backend` for network and discovery statistics.
- **Cyclone DDS**: `ddsperf` tool for throughput/latency benchmarking of the underlying transport independent of ROS2 overhead.

Isolating whether latency originates in application code versus DDS transport typically involves running a `ddsperf` benchmark alongside the equivalent `ros2 topic hz`/`delay` measurement on similarly sized messages, then comparing the two.

### Real-Time Considerations

For real-time-sensitive nodes, standard profilers that add significant overhead (e.g., Callgrind) can mask or distort scheduling-related bottlenecks. Preferred approaches:

- `ros2_tracing`/LTTng: low overhead (~microseconds per event), suitable for production-like runs.
- `perf` with sampling (not full instrumentation): lower overhead than instruction-level tracing.
- Cyclictest (`rt-tests` package) to characterize baseline OS scheduling jitter independent of ROS2, establishing a floor for achievable latency on the target hardware.

```bash
cyclictest -p 80 -t 1 -n -i 1000 -l 10000
```

### Summary Table

| Tool | Layer | Overhead | Best For |
| --- | --- | --- | --- |
| perf | CPU/system | Low (sampling) | Hotspot identification, flame graphs |
| Callgrind | CPU (instruction-level) | Very high | Exact call counts, offline analysis |
| Heaptrack/Massif | Memory | Moderate | Allocation hotspots, real-time allocation audits |
| ros2_tracing (LTTng) | ROS2/rclcpp | Very low | Callback timing, executor scheduling |
| ros2 topic hz/delay | Message passing | Negligible | End-to-end latency, publish rate verification |
| ddsperf | DDS transport | Negligible | Isolating middleware vs. application latency |
| cyclictest | OS scheduling | Negligible | Real-time jitter baseline |

### Related Topics

- ROS2 Executors and Callback Groups
- Real-Time Scheduling with PREEMPT_RT and ROS2
- DDS QoS Tuning for Latency-Sensitive Systems
- ros2_tracing and LTTng Instrumentation Deep Dive
- Memory Allocation Strategies for Real-Time Callbacks (real_time_tools, lock-free allocators)
## Tracing and Performance Analysis


### Overview

**Tracing** records timestamped events from a running system with very low overhead, so you can reconstruct what happened, in what order, and how long each step took. **Performance analysis** turns those events (and complementary measurements such as CPU samples and memory profiles) into answers: where latency comes from, why jitter appears, which callback starves which, and whether a change improved or regressed the system.

In ROS 2, the reference tracing framework is **ros2_tracing**. It instruments the client libraries (`rclcpp`, `rclcpp_lifecycle`, `rcl`, and the `rmw` layer) with **LTTng** tracepoints. It records into per-CPU ring buffers using the Common Trace Format (CTF), and offers launch and CLI tooling plus analysis utilities. It is Linux-specific because it builds on LTTng. Tool names, options, and tracepoint sets change between ROS 2 distributions, so verify against the distribution you deploy (`ros2 trace --help`, release notes, and package documentation).

This item covers:

- Core performance metrics and their definitions
- The ROS 2 execution and message path
- How to capture traces (CLI, launch, kernel events, custom tracepoints)
- How to analyze them (Python, Trace Compass, Jupyter)
- Diagnostic case studies and tuning
- Overhead management, production patterns (snapshot tracing, CI regression gates), and complementary tools

### Why Tracing Matters in Production Robotics

| Symptom in the Field | Why Logs and Averages Fall Short | What a Trace Reveals |
| --- | --- | --- |
| Occasional control-loop overruns | Averages hide rare tail events | Exact callback that ran long and what preceded it |
| Perception output arrives late only under load | Topic rate looks fine | Queueing delay vs. compute vs. transport per hop |
| Timer fires irregularly | Log timestamps are coarse and perturb timing | Timer period error per tick, executor state at that moment |
| High CPU but low throughput | Profiler shows hot functions, not waiting | Off-CPU time, preemption, lock or I/O waits (with kernel events) |
| "It got slower after the update" | No baseline | Before/after percentile comparison on identical workloads |
| Fleet vehicle misses a deadline once per day | Cannot reproduce on the bench | Snapshot ring buffer dumped at the moment of the miss |

### Core Concepts

#### Observability Signals

| Signal | Typical Content | Strength | Limitation |
| --- | --- | --- | --- |
| **Logs** | Human-readable messages | Context and intent | Slow, perturbs timing, coarse |
| **Metrics** | Aggregated counters, gauges, histograms | Cheap, good for trends and alerts | Loses individual event causality |
| **Traces** | Timestamped events with identifiers | Precise ordering and durations | Volume, requires analysis tooling |
| **Profiles** | CPU or memory samples | Hot-spot attribution | Statistical, little ordering information |

Production systems usually combine all four. Tracing is the tool for *causality and timing*.

#### Instrumentation vs. Sampling

- **Instrumentation (tracing):** every event of interest is recorded. This gives exact timings and ordering, but cost scales with event rate.
- **Sampling (for example `perf record`):** the stack is captured periodically. This gives low, bounded overhead and good hot-spot attribution, but short events can be missed and ordering is lost.

#### Latency, Jitter, and Throughput

- **Latency:** time from a cause to its effect, for example publish to callback start.
- **Response time:** time from release (readiness) of a task to completion.
- **Jitter:** variation in timing around its nominal value. For a periodic activity with period $T$ and consecutive start times $s_k$, the period error is:

$$J_k = (s_{k+1} - s_k) - T$$

- **Throughput:** events or bytes processed per unit time.
- **Tail percentiles:** control and safety behavior is governed by the tail ($p_{99}$, $p_{99.9}$, max), not the mean. The $p$-th percentile $x_p$ satisfies $P(X \le x_p) = p/100$.

**Tail amplification in chains.** If each of $n$ independent stages exceeds its own $p_{99}$ latency with probability $0.01$, the probability that at least one stage in a chain is slow is:

$$1 - 0.99^{n}$$

For $n = 10$ this is about $0.096$, so roughly one end-to-end sample in ten contains at least one tail event [Inference: assumes independence, which real systems often violate].

#### Cause-Effect Chains and End-to-End Latency

A robot behavior is a **chain**, for example sensor driver → filter → perception → planner → controller → actuator interface. Two timing notions matter:

- **Data age:** how old the data is that the final stage uses.
- **Reaction time:** how long from a stimulus until the first output that reflects it.

For a chain of $n$ periodically *sampled* stages with periods $T_i$ and worst-case response times $R_i$, a commonly used worst-case reaction-time bound is:

$$L_{reaction}^{max} \le \sum_{i=1}^{n} (T_i + R_i)$$

For *event-triggered* stages (each stage runs when its input arrives), the sampling term vanishes and the bound is dominated by $\sum R_i$ plus communication delays [Inference: applying these classic results to ROS 2 executors assumes the response-time terms capture executor scheduling behavior].

#### Callback Utilization and Executor Delay

Callbacks run on executor threads. For a single-threaded executor with periodic callbacks (computation time $C_i$, period $T_i$), a *necessary* schedulability condition is:

$$U = \sum_i \frac{C_i}{T_i} < 1$$

Because callbacks are non-preemptive within the executor, a high-rate callback can be delayed by the longest other callback that is already running. A rough worst-case response bound for callback $i$ is:

$$R_i \lesssim C_i + \max_{j \ne i} C_j + \text{(interference from other ready callbacks)}$$

This is a simplified model, and actual ordering depends on the executor implementation and version [Inference].

#### Queueing

For a subscription queue with arrival rate $\lambda$ and mean time in queue $W$, Little's Law gives the mean queue occupancy:

$$L = \lambda W$$

If $\lambda$ exceeds the consumer's service rate for long, the queue grows until QoS history depth drops messages. Traces show this as growing gaps between publish and callback start, followed by missing messages.

#### Observer Effect

Instrumentation changes what it measures. Quantify it with:

$$\eta = \frac{T_{traced} - T_{baseline}}{T_{baseline}}$$

measured on a key metric (for example $p_{99}$ callback duration or CPU use) with and without tracing, under identical load.

### The ROS 2 Execution and Message Path

A message crosses several layers, and each can add delay. ros2_tracing places tracepoints at layer boundaries so you can attribute delay to a layer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 450" width="100%" role="img" aria-labelledby="tr1">
<title id="tr1">ROS 2 Message Path and Tracepoint Layers (svg_diagram)</title>
<rect x="0" y="0" width="960" height="450" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">ROS 2 Message Path and Tracepoint Layers (svg_diagram)</text>

<text x="210" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Publisher process</text>

<text x="750" y="52" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Subscriber process</text>

<rect x="60" y="60" width="300" height="44" rx="6" fill="#e8f1fb" stroke="#4a7fb5" />
<text x="210" y="79" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">Application: publish(msg)</text>
<text x="210" y="95" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">user code (custom tracepoints)</text>
<rect x="60" y="116" width="300" height="44" rx="6" fill="#fdf1e0" stroke="#c98a2b" />
<text x="210" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">rclcpp</text>
<text x="210" y="151" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">rclcpp_publish</text>
<rect x="60" y="172" width="300" height="44" rx="6" fill="#fdf1e0" stroke="#c98a2b" />
<text x="210" y="191" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">rcl</text>
<text x="210" y="207" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">rcl_publish</text>
<rect x="60" y="228" width="300" height="44" rx="6" fill="#fdf1e0" stroke="#c98a2b" />
<text x="210" y="247" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">rmw</text>
<text x="210" y="263" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">rmw_publish</text>
<rect x="60" y="284" width="300" height="44" rx="6" fill="#f2f2f2" stroke="#777777" />
<text x="210" y="303" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">DDS writer / serialization</text>
<text x="210" y="319" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">vendor internals, not traced by default</text>
<rect x="380" y="284" width="200" height="44" rx="6" fill="#f5eefa" stroke="#8a5cb0" />
<text x="480" y="303" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">Transport</text>
<text x="480" y="319" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">UDP / shared memory</text>
<rect x="600" y="284" width="300" height="44" rx="6" fill="#f2f2f2" stroke="#777777" />
<text x="750" y="303" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">DDS reader / wait set</text>
<text x="750" y="319" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">data available, wakeup</text>
<rect x="600" y="228" width="300" height="44" rx="6" fill="#fdf1e0" stroke="#c98a2b" />
<text x="750" y="247" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">rmw</text>
<text x="750" y="263" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">rmw_take</text>
<rect x="600" y="172" width="300" height="44" rx="6" fill="#fdf1e0" stroke="#c98a2b" />
<text x="750" y="191" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">rcl</text>
<text x="750" y="207" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">rcl_take</text>
<rect x="600" y="116" width="300" height="44" rx="6" fill="#fdf1e0" stroke="#c98a2b" />
<text x="750" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">rclcpp / executor</text>
<text x="750" y="151" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">rclcpp_take, executor_* events</text>
<rect x="600" y="60" width="300" height="44" rx="6" fill="#eaf6ea" stroke="#4f9a4f" />
<text x="750" y="79" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">Callback</text>
<text x="750" y="95" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">callback_start / callback_end</text>
<line x1="210" y1="104" x2="210" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#ta)" />
<line x1="210" y1="160" x2="210" y2="171" stroke="#555555" stroke-width="2" marker-end="url(#ta)" />
<line x1="210" y1="216" x2="210" y2="227" stroke="#555555" stroke-width="2" marker-end="url(#ta)" />
<line x1="210" y1="272" x2="210" y2="283" stroke="#555555" stroke-width="2" marker-end="url(#ta)" />
<line x1="360" y1="306" x2="378" y2="306" stroke="#555555" stroke-width="2" marker-end="url(#ta)" />
<line x1="580" y1="306" x2="598" y2="306" stroke="#555555" stroke-width="2" marker-end="url(#ta)" />
<line x1="750" y1="283" x2="750" y2="273" stroke="#555555" stroke-width="2" marker-end="url(#ta)" />
<line x1="750" y1="227" x2="750" y2="217" stroke="#555555" stroke-width="2" marker-end="url(#ta)" />
<line x1="750" y1="171" x2="750" y2="161" stroke="#555555" stroke-width="2" marker-end="url(#ta)" />
<line x1="750" y1="115" x2="750" y2="105" stroke="#555555" stroke-width="2" marker-end="url(#ta)" />
<line x1="210" y1="328" x2="210" y2="358" stroke="#555555" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#ta)" />
<line x1="750" y1="328" x2="750" y2="358" stroke="#555555" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#ta)" />
<rect x="60" y="360" width="840" height="40" rx="6" fill="#fafafa" stroke="#bbbbbb" />
<text x="480" y="378" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#222222">LTTng-UST per-CPU ring buffers → consumer daemon → CTF trace on disk</text>
<text x="480" y="393" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Optional: LTTng kernel tracing (sched_switch, sched_waking, irq) into the same session</text>

<text x="480" y="428" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#333333`">End-to-end latency = publish path + transport + take path + executor queueing + callback start</text>

</svg>

**Key Points (message path)**

- Publish-side latency is the time between `rclcpp_publish` and `rmw_publish`. Serialization and copies can dominate for large messages.
- Transport latency is the time between `rmw_publish` and `rmw_take`. Matching events across processes uses message identity data, and the available fields depend on the release [Inference].
- Executor queueing is the time between data becoming available and `callback_start`. This is often the least visible and most important term.
- DDS internals are vendor-specific and not traced by ros2_tracing by default. Use vendor tooling or kernel tracing when you must look inside.

### Tooling Landscape

| Tool | Type | Best For | Notes |
| --- | --- | --- | --- |
| **ros2_tracing + LTTng-UST** | Event tracing | ROS 2 semantics: callbacks, executor, publish and take, timers | Linux only, low overhead, CTF output |
| **LTTng kernel tracing** | Event tracing | Scheduling latency, preemption, IRQs, syscalls | Needs `lttng-modules` and privileges |
| **Trace Compass** | GUI analysis | Timelines, resource and control-flow views, event tables | Open the CTF directory; ROS 2 views may come from incubator plug-ins [Unverified] |
| **tracetools_analysis** | Python analysis | Callback durations, publish and take correlation, pandas DataFrames | Reads CTF via Babeltrace |
| **Babeltrace 2 (`bt2`)** | Library and CLI | Custom scripted analysis | Python bindings available |
| **perf / flame graphs** | Sampling profiler | CPU hot spots | Build with frame pointers or DWARF for good stacks |
| **ftrace / trace-cmd** | Kernel tracing | Kernel-centric latency | Alternative to LTTng kernel tracing |
| **eBPF (bpftrace, bcc)** | Dynamic tracing | Ad hoc probes without rebuilds | Kernel and capability requirements vary |
| **Tracy / Nsight Systems** | Frame and GPU profilers | GPU kernels, CUDA, frame timelines | Complements, not replaces, ROS-level tracing |
| **Valgrind / heaptrack / massif** | Memory profilers | Leaks, allocation hot spots | Large slowdown, offline use |
| **`ros2 topic hz/delay/bw`** | Quick checks | Rates, header-stamp delay, bandwidth | Perturbs little but shallow |
| **Topic statistics (`rclcpp`)** | Built-in metrics | Message age and period per subscription | Published to a statistics topic |
| **performance_test, ros2-performance** | Benchmarks | Middleware latency and throughput comparisons | Synthetic workloads |
| **CARET (TIER IV)** | Chain analysis | End-to-end latency across node paths | Built on ros2_tracing concepts [Unverified: check current compatibility] |

### ros2_tracing Architecture

#### Packages

| Package | Role |
| --- | --- |
| `tracetools` | C library with tracepoint definitions called from `rclcpp`, `rcl`, and `rmw` layers; compiled out when tracing is disabled |
| `tracetools_trace` | Python tools to set up and control LTTng sessions |
| `ros2trace` | Provides the `ros2 trace` command |
| `tracetools_launch` | Provides a `Trace` launch action for launch files |
| `tracetools_read` | Helpers to read traces |
| `tracetools_test` | Test helpers for tracing-based tests |
| `tracetools_analysis` | Separate repository with analysis utilities and example notebooks |

#### Workflow

```mermaid
flowchart TD
    A["Define question and metric"] --> B["Build with tracing enabled"]
    B --> C["Start session before nodes"]
    C --> D["Run representative workload"]
    D --> E["Stop session and check for lost events"]
    E --> F["Convert CTF and analyze"]
    F --> G{"Root cause found?"}
    G -- No --> H["Add kernel events or custom tracepoints"]
    H --> C
    G -- Yes --> I["Apply fix"]
    I --> J["Re-measure and compare percentiles"]
    J --> K["Add regression gate in CI"]
```

### Setup

#### Installation (Ubuntu / apt example)

```bash
# Replace <distro> with your ROS 2 distribution (for example humble, jazzy)
sudo apt install ros-<distro>-ros2trace ros-<distro>-tracetools-analysis \
                 lttng-tools liblttng-ust-dev python3-babeltrace

# Optional: kernel tracing
sudo apt install lttng-modules-dkms
sudo usermod -aG tracing "$USER"     # log out and back in for group changes
```

Package names differ across releases (for example `python3-babeltrace` vs. Babeltrace 2 bindings). Verify what your distribution provides.

#### Verify That Tracing Is Compiled In

```bash
ros2 run tracetools status
```

The tool reports whether tracing is enabled in the installed `tracetools`. Binary ROS 2 distributions on Linux typically ship with tracing enabled, while source builds can disable it (for example with a `TRACETOOLS_DISABLED` CMake option, or implicitly when LTTng-UST development files are absent) [Unverified: option names vary by version].

**Build guidance for production binaries:**

- Build with optimization (`-O2` or `-O3`, `-DNDEBUG`) and keep symbols (`-g`) so profilers can resolve functions.
- Add `-fno-omit-frame-pointer` when you plan to use `perf` with frame-pointer unwinding.
- Keep tracepoints compiled in. Dormant (disabled) LTTng tracepoints are designed to be very cheap, so you can enable them on demand in the field [Inference: measure on your target].

### Capturing Traces

#### Command Line

```bash
# Interactive: start tracing, press Enter to begin, Enter again to stop
ros2 trace -s perception-baseline

# List the ROS UST events that can be enabled
ros2 trace --list

# Choose events explicitly (user space and kernel)
ros2 trace -s perception-kernel \
  -u 'ros2:*' \
  -k sched_switch sched_waking irq_handler_entry irq_handler_exit
```

Default output is written under `~/.ros/tracing/<session-name>` unless a path option is given. Some distributions also provide non-interactive subcommands such as `start`, `stop`, `pause`, and `resume` [Unverified: availability varies by distribution]. Run `ros2 trace --help` for the exact interface.

**Order matters:** start tracing *before* launching the nodes. Initialization events (`rcl_node_init`, `rcl_timer_init`, `rclcpp_callback_register`, and so on) map opaque pointers to names, periods, and symbols. If they are missing, the trace contains unnamed handles and cannot be interpreted [Inference: some releases may mitigate late starts].

#### Launch File Integration

```python
from launch import LaunchDescription
from launch_ros.actions import Node
from tracetools_launch.action import Trace


def generate_launch_description():
    return LaunchDescription([
        # The Trace action starts the LTTng session before the nodes below.
        Trace(
            session_name='perception-pipeline',
            events_ust=['ros2:*', 'my_app:*'],       # ROS events plus custom provider
            events_kernel=['sched_switch', 'sched_waking',
                           'irq_handler_entry', 'irq_handler_exit'],
        ),
        Node(package='my_pkg', executable='lidar_node', name='lidar'),
        Node(package='my_pkg', executable='control_node', name='control'),
    ])
```

Some versions expose additional parameters (for example `base_path`, `append_timestamp`, context-field and subbuffer-size options). Check the `Trace` action documentation for your release.

#### Context Fields

LTTng can attach context to every event. The ROS tools commonly enable `procname`, `vpid`, and `vtid` by default. These fields are needed to separate processes and threads, because callback pointers are only unique within one process.

#### Buffer Sizing and Lost Events

LTTng uses per-CPU ring buffers. In the default *discard* mode, if the consumer cannot drain fast enough the tracer drops events and records a counter. Lost events silently corrupt analysis (for example a missing `callback_end`).

Estimate the data rate:

$$R = \lambda_{ev} \times S_{ev}$$

where $\lambda_{ev}$ is events per second and $S_{ev}$ is mean event size (including headers and context). With an assumed 20,000 events/s and 64 B/event [Inference: event size depends on payload and context]:

$$R = 20{,}000 \times 64\ \text{B/s} = 1.28\ \text{MB/s} \approx 4.6\ \text{GB/h}$$

For a snapshot window of 30 s, total buffer capacity across CPUs should hold at least $30 \times 1.28 \approx 38$ MB, plus headroom for bursts. Always check for discarded-event reports after a capture (see the analysis script below).

### Instrumentation Points

| Layer | Representative Tracepoints (`ros2:` provider) | Use |
| --- | --- | --- |
| **Initialization** | `rcl_init`, `rcl_node_init`, `rcl_publisher_init`, `rcl_subscription_init`, `rcl_timer_init`, `rcl_service_init`, `rcl_client_init`, `rmw_publisher_init`, `rmw_subscription_init` | Map handles to node, topic, and period |
| **rclcpp wiring** | `rclcpp_subscription_init`, `rclcpp_subscription_callback_added`, `rclcpp_timer_callback_added`, `rclcpp_timer_link_node`, `rclcpp_callback_register` | Link callbacks to subscriptions, timers, nodes, and symbols |
| **Publish path** | `rclcpp_publish`, `rcl_publish`, `rmw_publish` | Publish-side latency, message identity |
| **Take path** | `rmw_take`, `rcl_take`, `rclcpp_take` | Receive-side latency |
| **Callbacks** | `callback_start`, `callback_end` | Callback duration and start times |
| **Executor** | `rclcpp_executor_wait_for_work`, `rclcpp_executor_get_next_ready`, `rclcpp_executor_execute` | Executor wait, selection, dispatch (release-dependent) |
| **Intra-process** | `rclcpp_ipb_to_subscription`, `rclcpp_buffer_to_ipb`, `rclcpp_construct_ring_buffer` | Intra-process buffer behavior |
| **Lifecycle** | `rcl_lifecycle_state_machine_init`, `rcl_lifecycle_transition` | State-transition timing |

The exact set and fields change by release. Use `ros2 trace --list` and the `tracetools` documentation as the source of truth. Tracepoints at the `rmw` layer are emitted by RMW implementations, so coverage may differ between RMWs [Unverified].

### Custom Application Tracepoints

Application-level phases (for example "planner search" or "map update") are invisible to ROS instrumentation. Define your own LTTng-UST provider and enable it in the same session.

`my_tp.h`:

```c
#undef TRACEPOINT_PROVIDER
#define TRACEPOINT_PROVIDER my_app

#undef TRACEPOINT_INCLUDE
#define TRACEPOINT_INCLUDE "./my_tp.h"

#if !defined(MY_TP_H) || defined(TRACEPOINT_HEADER_MULTI_READ)
#define MY_TP_H

#include <lttng/tracepoint.h>
#include <stdint.h>

TRACEPOINT_EVENT(
  my_app, planner_begin,
  TP_ARGS(uint64_t, seq),
  TP_FIELDS(ctf_integer(uint64_t, seq, seq))
)

TRACEPOINT_EVENT(
  my_app, planner_end,
  TP_ARGS(uint64_t, seq, int32_t, nodes_expanded),
  TP_FIELDS(
    ctf_integer(uint64_t, seq, seq)
    ctf_integer(int32_t, nodes_expanded, nodes_expanded)
  )
)

#endif /* MY_TP_H */

#include <lttng/tracepoint-event.h>
```

`my_tp.c`:

```c
#define TRACEPOINT_CREATE_PROBES
#define TRACEPOINT_DEFINE
#include "my_tp.h"
```

Usage in C++ (include the header with `extern "C"` linkage handled by LTTng headers; link `-llttng-ust -ldl`):

```cpp
#include "my_tp.h"

void Planner::plan(const Goal & goal) {
  const uint64_t seq = ++seq_;
  tracepoint(my_app, planner_begin, seq);
  const int32_t expanded = search(goal);
  tracepoint(my_app, planner_end, seq, expanded);
}
```

Enable with `-u 'ros2:*' 'my_app:*'` (or the `events_ust` list in a launch file). Keep payloads small and fixed-size, and avoid string formatting on hot paths.

### Analysis

#### Quick Inspection with Babeltrace 2

```bash
babeltrace2 ~/.ros/tracing/perception-baseline | head -n 40
babeltrace2 ~/.ros/tracing/perception-baseline | grep -c callback_start
```

#### Using tracetools_analysis

```python
from tracetools_analysis.loading import load_file
from tracetools_analysis.processor.ros2 import Ros2Handler
from tracetools_analysis.utils.ros2 import Ros2DataModelUtil

events = load_file('~/.ros/tracing/perception-baseline')
handler = Ros2Handler.process(events)
util = Ros2DataModelUtil(handler.data)

# callback pointer -> symbol
for obj, symbol in util.get_callback_symbols().items():
    durations = util.get_callback_durations(obj)     # pandas DataFrame
    print(symbol, durations['duration'].describe())
```

Module paths and method names evolve between releases, so verify against the example notebooks in your installed version. The package also provides conversion helpers (for example `ros2 run tracetools_analysis convert <trace>`) that cache a processed model for faster repeated analysis [Unverified: confirm the CLI in your release].

#### Custom Analysis: Callback Duration, Timer Jitter, and Lost Events

This script reads a trace with the Babeltrace 2 Python bindings and computes tail statistics per callback, timer period error, and a lost-event count. Binding class names (for example `bt2._EventMessageConst`) can differ across Babeltrace versions.

```python
#!/usr/bin/env python3
"""Callback duration and timer jitter from a ros2_tracing (LTTng/CTF) trace."""
import sys
from collections import defaultdict

import bt2
import numpy as np

NS_PER_MS = 1_000_000


def ctx_int(ev, name, default=0):
    """Read an integer from the event's common context (vpid, vtid, ...)."""
    ctx = ev.common_context_field
    if ctx is None or name not in ctx:
        return default
    return int(ctx[name])


def load(trace_path):
    symbols = {}                      # (vpid, callback) -> symbol
    timer_period = {}                 # (vpid, timer_handle) -> period [ns]
    timer_of_cb = {}                  # (vpid, callback) -> (vpid, timer_handle)
    open_cb = {}                      # (vpid, vtid, callback) -> start [ns]
    durations = defaultdict(list)     # (vpid, callback) -> [duration ns]
    starts = defaultdict(list)        # (vpid, callback) -> [start ns]
    lost = 0

    for msg in bt2.TraceCollectionMessageIterator(trace_path):
        if type(msg) is bt2._DiscardedEventsMessageConst:
            lost += msg.count or 0
            continue
        if type(msg) is not bt2._EventMessageConst:
            continue

        ev = msg.event
        ts = msg.default_clock_snapshot.ns_from_origin
        p = ev.payload_field
        vpid = ctx_int(ev, "vpid")
        name = ev.name

        if name == "ros2:rclcpp_callback_register":
            symbols[(vpid, int(p["callback"]))] = str(p["symbol"])
        elif name == "ros2:rcl_timer_init":
            timer_period[(vpid, int(p["timer_handle"]))] = int(p["period"])
        elif name == "ros2:rclcpp_timer_callback_added":
            timer_of_cb[(vpid, int(p["callback"]))] = (vpid, int(p["timer_handle"]))
        elif name == "ros2:callback_start":
            cb = int(p["callback"])
            open_cb[(vpid, ctx_int(ev, "vtid"), cb)] = ts
            starts[(vpid, cb)].append(ts)
        elif name == "ros2:callback_end":
            cb = int(p["callback"])
            t0 = open_cb.pop((vpid, ctx_int(ev, "vtid"), cb), None)
            if t0 is not None:
                durations[(vpid, cb)].append(ts - t0)

    return symbols, timer_period, timer_of_cb, durations, starts, lost


def main(trace_path):
    symbols, timer_period, timer_of_cb, durations, starts, lost = load(trace_path)

    if lost:
        print(f"WARNING: {lost} events were discarded; results may be unreliable\n")

    print(f"{'callback':<40}{'n':>8}{'p50_ms':>9}{'p95_ms':>9}{'p99_ms':>9}{'max_ms':>9}")
    ranked = sorted(durations.items(), key=lambda kv: -np.percentile(kv[1], 99))
    for key, d in ranked:
        arr = np.asarray(d, dtype=np.int64) / NS_PER_MS
        label = symbols.get(key, f"0x{key[1]:x}")[:39]
        print(f"{label:<40}{len(arr):>8}"
              f"{np.percentile(arr, 50):>9.2f}{np.percentile(arr, 95):>9.2f}"
              f"{np.percentile(arr, 99):>9.2f}{arr.max():>9.2f}")

    print()
    for key, timer in timer_of_cb.items():
        period = timer_period.get(timer)
        t = np.asarray(starts.get(key, []), dtype=np.int64)
        if period is None or len(t) < 3:
            continue
        err = np.abs(np.diff(t) - period) / NS_PER_MS       # |J_k| in ms
        label = symbols.get(key, f"0x{key[1]:x}")
        print(f"timer period error |J| for {label} (T = {period / NS_PER_MS:.2f} ms): "
              f"p50 = {np.percentile(err, 50):.2f} ms, "
              f"p99 = {np.percentile(err, 99):.2f} ms, max = {err.max():.2f} ms")


if __name__ == "__main__":
    main(sys.argv[1])
```

**Output** (illustrative values for a 300 s capture; real numbers depend on your system):

```text
callback                                       n   p50_ms   p95_ms   p99_ms   max_ms
lidar_cb                                    3000     3.92     6.80     9.75    18.40
control_timer_cb                           30000     0.21     0.34     0.52     1.10

timer period error |J| for control_timer_cb (T = 10.00 ms): p50 = 0.02 ms, p99 = 7.90 ms, max = 17.90 ms
```

**Interpretation:** the control timer's own callback is short (max 1.1 ms), yet its start times deviate by up to about 17.9 ms. That is close to the longest `lidar_cb` (18.4 ms), which suggests the control timer waits behind `lidar_cb` in the same executor. The next section confirms this pattern.

#### Reading an Executor Timeline

```text
time ──────────────────────────────────────────────────────────►
Thread 1 (single-threaded executor)

|== lidar_cb (18 ms) ===============|c|    |== lidar_cb ====
  ^                                   ^
  control_timer due at t0             control_timer actually starts at t0 + ~17 ms
                                      (period error J ≈ +17 ms)
```

#### Kernel-Level Scheduling Latency

User-space events show *that* a callback started late, and kernel events show *why* (the thread was runnable but not on a CPU, was preempted, or was blocked). Scheduling latency is:

$$L_{sched} = t_{sched\_switch \to task} - t_{sched\_waking}$$

Extending the loop above with kernel events:

```python
# before the loop
wake_ts = {}                              # tid -> last sched_waking timestamp
sched_latency = defaultdict(list)         # tid -> [latency ns]
preempted = defaultdict(int)              # tid -> preemption count

# inside the loop
elif name == "sched_waking":
    wake_ts[int(p["tid"])] = ts
elif name == "sched_switch":
    nxt = int(p["next_tid"])
    t_wake = wake_ts.pop(nxt, None)
    if t_wake is not None:
        sched_latency[nxt].append(ts - t_wake)
    if int(p["prev_state"]) == 0:         # still runnable when switched out => preempted
        preempted[int(p["prev_tid"])] += 1
```

**Container caveat:** `vtid` in user-space context is the thread ID *inside* the PID namespace, whereas kernel events report global thread IDs. Correlating them inside a container needs care (for example running with the host PID namespace during measurement) [Inference].

**Wall time vs. CPU time.** A callback's wall-clock duration decomposes as:

$$D_{wall} = D_{cpu} + D_{preempted} + D_{blocked}$$

If $D_{wall}$ is bimodal while $D_{cpu}$ is constant, the cause is scheduling or blocking, not the algorithm.

#### Trace Compass

Open the CTF directory in Trace Compass to get:

- A **Control Flow** view (which thread ran or waited) and **Resources** view (per-CPU activity) from kernel events.
- An **Events** table with filtering.
- Histograms and statistics.
- ROS 2-aware analyses (callback durations, message flow) through incubator plug-ins, where installed [Unverified].

It is especially effective for visually correlating a late callback with the preempting thread.

### Metrics Catalog

| Metric | Definition | Primary Events | Typical Alert |
| --- | --- | --- | --- |
| **Callback duration** | `callback_end` − `callback_start` | `callback_start/end` | $p_{99}$ exceeds period budget |
| **Timer period error** | $(s_{k+1}-s_k)-T$ | `callback_start`, `rcl_timer_init` | $\lvert J \rvert$ exceeds tolerance |
| **Publish-to-take latency** | `rmw_take` − `rmw_publish` for the same message | `rmw_publish`, `rmw_take` | $p_{99}$ above transport budget |
| **Publish-to-callback latency** | `callback_start` − `rclcpp_publish` | publish and take events | Exceeds stage budget |
| **Executor queueing delay** | `callback_start` − time data became available | `rmw_take` (or wait-set wakeup), `callback_start` | Growing trend |
| **Callback overrun count** | Callbacks with duration > period | derived | Any in a hard-deadline path |
| **Scheduling latency** | `sched_switch` in − `sched_waking` | kernel events | Exceeds RT budget |
| **CPU utilization per thread** | On-CPU time / window | `sched_switch` | Sustained high utilization |
| **Message loss** | Published but never taken | publish and take | Nonzero where QoS demands reliability |
| **Lifecycle transition time** | Duration between lifecycle transition events | `rcl_lifecycle_transition` | Slow startup or recovery |

### Diagnostic Case Studies

#### Case 1: Timer Starvation in a Shared Executor

**Symptom:** a 100 Hz control timer shows $p_{99}$ period error of about 8 ms, although its callback takes under 1 ms.

**Trace signature:** `callback_end` of a long perception callback immediately precedes each late `callback_start` of the timer, in the same thread.

**Cause:** both callbacks are served by one single-threaded executor, and callbacks are non-preemptive.

**Fix options:**

1. Split into separate callback groups and use a multi-threaded executor.
2. Better for determinism: run the control path in its own executor on its own thread (or process) with elevated real-time priority and CPU affinity.
3. Reduce the long callback's duration (chunk work, move to a worker thread).

```cpp
// Separate callback groups so control is not serialized behind perception.
auto ctl_group  = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);
auto perc_group = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);

rclcpp::SubscriptionOptions sub_opts;
sub_opts.callback_group = perc_group;
lidar_sub_ = create_subscription<sensor_msgs::msg::PointCloud2>(
    "lidar", rclcpp::SensorDataQoS(),
    std::bind(&Node::on_lidar, this, std::placeholders::_1), sub_opts);

control_timer_ = create_wall_timer(
    std::chrono::milliseconds(10),
    std::bind(&Node::on_control, this), ctl_group);

// In main(): at least two threads so both groups can run concurrently.
rclcpp::executors::MultiThreadedExecutor exec(rclcpp::ExecutorOptions(), 2);
```

Multi-threaded executors reduce blocking but add locking and nondeterministic ordering. Re-trace after the change to confirm.

When a timer misses its deadline, rcl timers typically coalesce missed periods rather than queue them, so the loop shows irregular intervals instead of a burst of catch-up calls. Confirm behavior for your version [Inference].

#### Case 2: Large Message Copies

**Symptom:** a camera pipeline has high latency between a driver and a consumer on the same host, and CPU use is high.

**Trace signature:** long intervals between `rclcpp_publish` and `rmw_publish` (serialization and copies), and long gaps between `rmw_publish` and `rmw_take`.

**Fix options:**

- Compose the nodes into one process and use **intra-process communication** (compare the pointer lifetimes and look at `rclcpp_ipb_*` events).
- Use **loaned messages** or shared-memory transports where the RMW supports them (support and configuration are RMW- and version-dependent).
- Reduce message size (compressed transport, region of interest, downsampling).

#### Case 3: Preemption by an Unrelated Process

**Symptom:** a callback with constant CPU cost shows bimodal wall-clock duration (1 ms vs. 6 ms).

**Trace signature (kernel events enabled):** `sched_switch` shows the callback thread switched out in runnable state, and another process (for example a logger or driver) running on that CPU.

**Fix options:**

- Pin real-time threads to isolated cores and move noisy processes away.
- Assign real-time scheduling policy and priority to the control thread.
- Check priority inversion on shared locks and consider priority-inheritance mutexes.

```bash
# Establish OS-level baseline latency first
sudo cyclictest -m -p 90 -t 4 -a 2-3 -D 5m -q

# Run a control process pinned to isolated cores with SCHED_FIFO
sudo chrt -f 80 taskset -c 2,3 ros2 run my_pkg control_node
```

Kernel boot parameters such as `isolcpus`, `nohz_full`, and `rcu_nocbs`, a fixed `performance` CPU governor, and a PREEMPT_RT kernel are common ingredients of low-jitter systems. Their effect depends on hardware and workload, so verify with `cyclictest` and traces [Inference].

#### Case 4: Queue Growth and Message Drops

**Symptom:** downstream data becomes progressively staler during bursts, then jumps.

**Trace signature:** the interval from `rmw_take` (or publish) to `callback_start` grows steadily (queueing delay), followed by missing takes once history depth is exceeded.

**Fix options:** speed up the consumer or add parallelism, reduce publish rate, or choose QoS deliberately (for example a small depth with "keep last" for sensor streams, so freshness wins over completeness).

### Runtime Detection with QoS Deadlines and Snapshots

QoS **deadline** events detect rate violations at runtime, which makes them a good trigger for a snapshot dump:

```cpp
rclcpp::SubscriptionOptions opts;
opts.event_callbacks.deadline_callback =
  [this](rclcpp::QOSDeadlineRequestedInfo & info) {
    RCLCPP_WARN(get_logger(), "Deadline missed (total=%d)", info.total_count);
    request_snapshot();   // hand off to a non-real-time worker thread
  };

auto qos = rclcpp::QoS(10).deadline(rclcpp::Duration(0, 20'000'000));   // 20 ms
scan_sub_ = create_subscription<sensor_msgs::msg::LaserScan>(
    "scan", qos, std::bind(&Node::on_scan, this, std::placeholders::_1), opts);
```

Do not spawn processes or perform I/O from a real-time thread. Signal a separate thread that runs the snapshot command.

**LTTng snapshot mode** keeps events in memory ring buffers and writes to disk only when asked, giving continuous coverage with near-zero disk cost:

```bash
lttng create prod-snapshot --snapshot --output=/var/log/traces
lttng enable-event --userspace 'ros2:*'
lttng add-context --userspace --type=vpid --type=vtid --type=procname
lttng start

# When the trigger fires (deadline miss, watchdog, operator request):
lttng snapshot record
```

Rotating continuous traces is also possible, trading disk space for coverage:

```bash
lttng enable-channel --userspace ros-chan \
    --tracefile-size=500000000 --tracefile-count=8
lttng enable-event --userspace --channel=ros-chan 'ros2:*'
```

Whether `ros2 trace` itself exposes snapshot or rotation options depends on the release, so use native LTTng commands when it does not [Unverified].

### Overhead and the Observer Effect

| Source | Behavior | Mitigation |
| --- | --- | --- |
| **Per-event cost** | Small per event (LTTng-UST uses lock-free per-CPU buffers), but scales with event rate | Enable only needed events, avoid `ros2:*` on extremely hot paths if measured cost matters |
| **Context fields** | Each added field increases per-event work and size | Keep to `vpid`, `vtid`, `procname` unless needed |
| **Kernel events** | `sched_switch` and IRQ events can reach very high rates | Limit window, use snapshot mode, filter by process name |
| **Consumer I/O** | The consumer daemon uses CPU and disk bandwidth | Pin it to non-real-time cores, write to tmpfs or fast SSD |
| **Buffer pressure** | Discarded events when buffers fill | Increase subbuffer size and count, monitor discard counters |
| **Instrumented vs. dormant** | Disabled tracepoints still execute a cheap check | Verify with an A/B test |

**A/B method:**

1. Run the workload several times with tracing off and record $p_{50}$, $p_{99}$ of the key metric and CPU use.
2. Repeat with the exact event set you plan to use.
3. Compute $\eta$ for each metric and compare run-to-run variance. If the difference is within noise, overhead is not measurable on that metric.

Published evaluations of ros2_tracing report low overhead [Unverified: confirm for your hardware, message rates, and event set].

### Time and Clock Considerations

- LTTng timestamps come from a monotonic clock, so they are comparable within a host but not across hosts.
- Cross-machine analysis requires synchronized clocks (PTP or well-tuned chrony), and you should record the synchronization quality alongside the trace.
- Header-stamp-based latency (`now() - msg.header.stamp`) mixes sensor-driver clock domains and is only as accurate as the clocks involved. Use it for sanity checks, not as ground truth.
- Do not mix `use_sim_time` and wall-time analyses without accounting for the difference.

### Production Patterns

#### Fleet and CI Integration

| Pattern | Description |
| --- | --- |
| **Performance budgets** | Assign each pipeline stage a latency budget so end-to-end budgets decompose into per-callback assertions |
| **Regression gates** | Run a fixed scenario in CI on dedicated hardware, trace it, and fail when $p_{99}$ exceeds budget by a tolerance |
| **Metadata capture** | Store Git SHA, ROS distribution, RMW, kernel version, CPU model and governor, and scenario ID with every trace |
| **Data pipeline** | Convert CTF to columnar files (for example Parquet) for dashboards and long-term comparison |
| **Field diagnostics** | Ship snapshot traces on demand, with access control, since traces contain node, topic, and function names |
| **Containers** | LTTng-UST communicates with a session daemon through sockets and shared memory, so containers need those resources reachable. Verify the namespace and mount setup for your runtime [Unverified] |

#### Example Regression Test

```python
import numpy as np
import pytest

from trace_metrics import load      # the load() function from the analysis script above

NS_PER_MS = 1_000_000
BUDGET_MS = {"control_timer_cb": 1.0, "lidar_cb": 12.0}   # p99 budgets
TOLERANCE = 1.10                                           # allow 10% noise


@pytest.mark.parametrize("callback_name", sorted(BUDGET_MS))
def test_callback_p99_within_budget(callback_name, trace_path):
    symbols, _, _, durations, _, lost = load(trace_path)
    assert lost == 0, "trace lost events; rerun with larger buffers"

    matches = [k for k, sym in symbols.items() if callback_name in sym]
    assert matches, f"{callback_name} not found in trace"

    samples = np.concatenate([np.asarray(durations[k]) for k in matches if k in durations])
    p99_ms = np.percentile(samples, 99) / NS_PER_MS
    assert p99_ms <= BUDGET_MS[callback_name] * TOLERANCE
```

Performance gates are noisy on shared CI runners. Use dedicated machines, fixed CPU frequency, warm-up periods, repeated runs, and compare distributions (for example $p_{99}$ across several runs) rather than single values.

### Complementary Tools and When to Use Them

| Question | Start With |
| --- | --- |
| Which callback is slow and why is it late? | ros2_tracing, then kernel events if wall time ≠ CPU time |
| Which function inside a slow callback is hot? | `perf record` and flame graph |
| Is the OS itself jittery? | `cyclictest`, kernel tracing |
| Is memory growing or allocating on the hot path? | heaptrack, Valgrind massif, allocator statistics |
| Is the GPU the bottleneck? | Nsight Systems, framework profilers |
| Is topic rate or bandwidth healthy? | `ros2 topic hz`, `ros2 topic bw`, topic statistics |
| Is it the middleware or my code? | Compare RMWs and QoS in `performance_test`-style benchmarks, then confirm with traces |
| Did the last change regress performance? | Scripted trace analysis in CI |

### Design Guidance

1. **Start from a question and a budget,** not from "trace everything".
2. **Trace a representative workload** (real sensor rates, real message sizes, realistic CPU load), because idle systems hide contention.
3. **Always verify the trace itself:** discarded events, presence of init events, consistent clocks.
4. **Report percentiles and maxima,** keep raw samples, and visualize distributions (histograms, ECDFs).
5. **Separate cause from symptom:** use kernel events when wall time and CPU time disagree.
6. **Change one thing at a time** and re-measure on identical scenarios.
7. **Automate** the winning analysis so it becomes a regression gate.
8. **Keep tracing available in production** (compiled in, dormant) and enable it on demand or via snapshots.
9. **Protect trace data:** it reveals system structure, so apply access control and retention limits.

### Common Pitfalls

1. Starting the trace after the nodes, so handles cannot be resolved to names, periods, or symbols.
2. Ignoring discarded events, which produce unmatched `callback_start` and `callback_end` pairs.
3. Judging by averages and missing tail latency that actually breaks deadlines.
4. Keying callbacks by pointer alone across multiple processes, which can collide. Include process and thread identity.
5. Tracing under idle conditions and concluding the system is fine.
6. Enabling very high-rate kernel events for long periods and perturbing the system under test.
7. Comparing timestamps across machines without clock synchronization.
8. Using header stamps as ground truth for latency without accounting for clock domains.
9. Fixing executor starvation with more threads without checking that locks, ordering, and data races are handled.
10. Assuming the middleware or DDS is at fault without evidence, when a long callback in the same executor is the actual cause.
11. Running CI performance gates on noisy shared hardware with no warm-up or repeat runs.
12. Leaving traces containing proprietary names or topology unprotected when shipping them from the field.

**Key Points**

- Tracing records timestamped events at layer boundaries (`rclcpp`, `rcl`, `rmw`, executor, callbacks) with low overhead, which makes causality and timing analyzable in ways that logs and averages cannot.
- Judge real-time behavior by tail percentiles, period error, and end-to-end chain latency, not by means.
- Start tracing before the nodes, size buffers for the event rate, and always check for discarded events.
- Combine user-space ROS events with kernel scheduling events to separate algorithmic cost from preemption and blocking.
- Common root causes are executor starvation, large message copies, preemption by other processes, and consumer queue growth. Each has a distinct trace signature.
- Custom tracepoints extend visibility into application phases, and snapshot mode enables always-on, low-cost field diagnostics.
- Measure overhead with an A/B comparison, and turn analyses into automated performance budgets and regression gates.

**Conclusion**

Production ROS 2 systems fail on timing far more often than on logic, and timing problems are only diagnosable with timestamped, causally ordered evidence. ros2_tracing and LTTng provide that evidence at low cost: callback and executor behavior from the ROS layers, scheduling behavior from the kernel, and application phases from custom tracepoints. A disciplined workflow of defining a budget, capturing a representative trace, verifying its integrity, locating the dominant delay, fixing one cause at a time, and locking the result in with automated checks turns performance work from guesswork into engineering. Tool options, event names, and defaults evolve between ROS 2 distributions, so validate commands and APIs on the exact release and hardware you ship.

**Related Topics**

- ROS 2 executors, callback groups, and the events executor
- Real-time Linux: PREEMPT_RT, CPU isolation, memory locking, and scheduling policies
- QoS profiles, deadlines, lifespans, and liveliness for runtime timing supervision
- Intra-process communication, loaned messages, and shared-memory transports
- DDS and RMW tuning (Fast DDS, Cyclone DDS, Zenoh) and vendor statistics tooling
- LTTng administration: channels, sessions, snapshot and live modes, trace rotation
- Trace Compass analyses and custom views
- Cause-effect chain analysis and end-to-end latency tools (for example CARET)
- eBPF-based tracing and `perf` profiling for ROS 2 nodes
- GPU and accelerator profiling for perception pipelines
- Topic statistics, diagnostics, and metrics export to monitoring systems
- Performance regression testing and benchmark design in CI
- Time synchronization (PTP, chrony) for multi-host tracing
- Memory profiling and real-time-safe allocation strategies
## Performance Tracing with ros2_tracing


### Overview

**ros2_tracing** is the tracing framework for ROS 2. It instruments the core client libraries (`rclcpp`, `rcl`, `rmw`) with **LTTng** tracepoints, and ships tools to capture, read, test, and analyze the resulting traces. It is described in the paper *"ros2_tracing: Multipurpose Low-Overhead Framework for Real-Time Tracing of ROS 2"* (Bédard, Lütkebohle, Dagenais, IEEE RA-L, 2022).

Refresher on the underlying technology:

- **LTTng (Linux Trace Toolkit next generation)** is a low-overhead tracer for Linux. It has a **kernel tracer** (scheduler, interrupts, syscalls) and a **userspace tracer (LTTng-UST)** for application-defined events.
- A **tracepoint** is a static instrumentation site that records an event (name, timestamp, payload) into per-CPU ring buffers when enabled. The write path is designed to be lock-free, and disabled tracepoints cost very little.
- Traces are stored in **CTF (Common Trace Format)** and read with **Babeltrace 2** or tools such as Trace Compass.
- An **executor** is the ROS 2 component that waits for ready work (timers, subscriptions, services) and runs the corresponding callbacks. Most latency questions in ROS 2 are ultimately questions about executor and callback behavior.

> Event names, field lists, CLI flags, and Python APIs differ between ROS 2 distributions and tool versions. Run `ros2 trace -h`, inspect `ros2 trace --list`, and consult the documentation for your distribution before relying on a specific signature. LTTng is Linux-only. On other platforms the instrumentation compiles to no-ops.

#### Logging vs. Profiling vs. Tracing

| Technique | Records | Granularity | Overhead | Best for |
| --- | --- | --- | --- | --- |
| Logging (`RCLCPP_INFO`) | Human-readable text | Developer-chosen | Moderate to high (formatting, I/O) | Behavior and errors |
| Sampling profiler (`perf`, `gprof`) | Periodic stack samples | Statistical | Low | CPU hot spots |
| Tracing (ros2_tracing) | Every instrumented event with a nanosecond timestamp | Exact event sequence | Low, tunable by event selection | Latency, jitter, scheduling, causality |

**Key Points**

- Tracing answers "when exactly did X happen relative to Y?" Sampling profilers answer "where does CPU time go?" The two are complementary.
- ROS-level tracepoints and kernel tracepoints can be recorded in one session, which lets you correlate a slow callback with a preemption by another thread.
- Runtime events record compact handles (pointers). Names are recorded once at initialization, and the offline analysis rebuilds the graph. This keeps the runtime cost small.

---

### Architecture

#### Packages

| Package | Role |
| --- | --- |
| `tracetools` | Tracepoint definitions and the instrumentation shim used by `rclcpp`, `rcl`, and `rmw`. Includes a `status` tool |
| `ros2trace` | The `ros2 trace` command-line verb |
| `tracetools_trace` | Python API to configure and control LTTng sessions |
| `tracetools_launch` | The `Trace` launch action to trace a launch file |
| `tracetools_read` | Python helpers to read traces |
| `tracetools_test` / `test_tracetools` | Test helpers for asserting on traces inside launch tests, and the framework's own tests |
| `tracetools_analysis` (separate repository) | Converts traces to a ROS-aware data model (pandas DataFrames), plus example Jupyter notebooks |

#### Instrumentation Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-label="ros2_tracing instrumentation stack (svg_diagram)">
<title>ros2_tracing Instrumentation Stack (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">ros2_tracing Instrumentation Stack (svg_diagram)</text>
<g font-family="sans-serif" font-size="13" text-anchor="middle">
<rect x="30" y="50" width="330" height="40" rx="6" fill="#e5e7eb" stroke="#6b7280" stroke-width="1.5" />
<text x="195" y="75">User application (nodes, callbacks)</text>



```
<rect x="30" y="105" width="330" height="40" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="195" y="130">rclcpp / rclpy (executor, timers, intra-process)</text>

<rect x="30" y="160" width="330" height="40" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="195" y="185">rcl (C client library)</text>

<rect x="30" y="215" width="330" height="40" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="195" y="240">rmw + DDS / transport implementation</text>

<rect x="420" y="105" width="200" height="150" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="520" y="150" font-weight="bold">tracetools</text>
<text x="520" y="172">ros2:* tracepoints</text>
<text x="520" y="192">(init, publish, take,</text>
<text x="520" y="210">callback, executor ...)</text>

<rect x="420" y="285" width="200" height="40" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="520" y="310">LTTng-UST ring buffers</text>

<rect x="420" y="345" width="200" height="40" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="520" y="370">lttng-sessiond + consumerd</text>

<rect x="650" y="345" width="95" height="40" rx="6" fill="#ede9fe" stroke="#6d28d9" stroke-width="1.5" />
<text x="697" y="362" font-size="12">CTF trace</text>
<text x="697" y="377" font-size="11">~/.ros/tracing</text>

<rect x="30" y="285" width="330" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="195" y="310">Linux kernel (sched_switch, irq, syscalls)</text>

<rect x="30" y="345" width="330" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="195" y="370">lttng-modules (optional kernel tracer)</text>
```

</g>
<g stroke="#555555" stroke-width="1.5" fill="none" marker-end="url(#arr)">
<line x1="360" y1="125" x2="420" y2="150" />
<line x1="360" y1="180" x2="420" y2="180" />
<line x1="360" y1="235" x2="420" y2="210" />
<line x1="520" y1="255" x2="520" y2="285" />
<line x1="520" y1="325" x2="520" y2="345" />
<line x1="620" y1="365" x2="650" y2="365" />
<line x1="195" y1="325" x2="195" y2="345" />
<line x1="360" y1="365" x2="420" y2="365" />
</g>
</svg>

#### Data Path

```mermaid
flowchart LR
    subgraph App[Instrumented ROS 2 processes]
        A1[rclcpp / rcl / rmw tracepoints via tracetools]
        A2[Custom user tracepoints]
    end
    K[Kernel tracepoints<br/>sched_switch, irq, syscalls]
    A1 --> U[LTTng-UST<br/>per-CPU ring buffers]
    A2 --> U
    K --> KM[lttng-modules]
    U --> C[lttng-consumerd]
    KM --> C
    S[lttng-sessiond<br/>controlled by ros2 trace or Trace action] -. configures .-> U
    S -. configures .-> KM
    C --> T[(CTF trace on disk<br/>~/.ros/tracing/session)]
    T --> B[babeltrace2 / bt2 scripts]
    T --> TA[tracetools_analysis + pandas]
    T --> TC[Trace Compass]
    T --> CA[CARET and other analysis tools]
```

#### The Publish-to-Callback Event Path

```mermaid
sequenceDiagram
    participant PA as Publisher app
    participant PX as rclcpp / rcl / rmw (publisher process)
    participant NET as DDS transport
    participant SX as rmw / rcl / rclcpp (subscriber process)
    participant SC as Subscriber callback
    PA->>PX: publish(msg)
    Note over PX: ros2:rclcpp_publish (message ptr)
    Note over PX: ros2:rcl_publish
    Note over PX: ros2:rmw_publish
    PX->>NET: serialized sample
    NET->>SX: sample delivered, wait set wakes
    Note over SX: ros2:rclcpp_executor_wait_for_work
    Note over SX: ros2:rclcpp_executor_get_next_ready
    Note over SX: ros2:rclcpp_executor_execute
    Note over SX: ros2:rmw_take, rcl_take, rclcpp_take
    SX->>SC: invoke callback
    Note over SC: ros2:callback_start
    Note over SC: ros2:callback_end
```

**Key Points**

- Instrumentation is compiled into the client libraries and is enabled in typical Linux binary installations, but this should be verified (see Installation).
- Events are only recorded for tracepoints that are **enabled** in an active LTTng session.
- Because names and handles are recorded at initialization, a session must be started **before** the nodes under analysis are created. Otherwise the analysis cannot map callback pointers to node, topic, and symbol names.

---

### Installation and Prerequisites

```bash
# LTTng userspace tracer and tools
sudo apt install lttng-tools liblttng-ust-dev

# Optional: kernel tracing
sudo apt install lttng-modules-dkms

# ROS 2 tracing tools (replace <distro>; some may already be in ros-base)
sudo apt install ros-<distro>-ros2trace ros-<distro>-tracetools \
                 ros-<distro>-tracetools-launch ros-<distro>-tracetools-trace

# Reading traces (package names differ per Ubuntu release)
sudo apt install babeltrace2 python3-bt2
```

Verify that the installed ROS libraries were built with tracing support:

```bash
ros2 run tracetools status
```

**Output** (illustrative):

```text
Tracing enabled
```

If tracing is reported as disabled, the `tracetools` package was built without LTTng. Install `liblttng-ust-dev` and rebuild it from source, or use a binary distribution that enables it.

**Kernel tracing permissions**

```bash
sudo usermod -aG tracing $USER      # allows controlling the root session daemon (re-login required)
```

Kernel tracing requires a root-owned `lttng-sessiond` and the `lttng-modules` kernel modules. User-space-only tracing works without root, and details vary by distribution and LTTng version.

**Build-time controls** (when building `tracetools` from source) [option names are version dependent]:

```bash
colcon build --packages-select tracetools --cmake-args -DTRACETOOLS_DISABLED=ON
```

This produces a build with tracing explicitly disabled, which is useful for certified or size-constrained images where tracing is unwanted.

---

### Capturing Traces

#### Option 1: `ros2 trace` CLI

```bash
# Terminal 1: create and start a session (interactive: Enter to start, Enter to stop)
ros2 trace -s perf-baseline

# Terminal 2: start the system AFTER tracing has started
ros2 launch my_robot_pkg bringup.launch.py
```

Useful variants (flag names vary by distribution, so check `ros2 trace -h`):

```bash
ros2 trace -l                                                # list available ROS 2 userspace events
ros2 trace -s perf-k -k sched_switch sched_waking sched_wakeup   # add kernel events (needs kernel tracer)
ros2 trace -s perf-ust -u 'ros2:*'                           # select userspace events explicitly
ros2 trace start perf-baseline                               # non-interactive verbs: start / stop
ros2 trace stop perf-baseline                                #   (pause and resume may also exist)
```

#### Option 2: `Trace` Launch Action

This is the preferred approach for reproducible runs. The session starts before the nodes in the launch description and stops when the launch shuts down.

```python
from launch import LaunchDescription
from launch_ros.actions import Node
from tracetools_launch.action import Trace


def generate_launch_description():
    return LaunchDescription([
        Trace(
            session_name='perf-baseline',
            events_ust=['ros2:*'],
            # Kernel events need a root session daemon and lttng-modules;
            # remove this line if unavailable.
            events_kernel=['sched_switch', 'sched_waking'],
            # base_path='/tmp/ros-traces',
        ),
        Node(package='my_robot_pkg', executable='controller', name='controller'),
        Node(package='my_robot_pkg', executable='planner', name='planner'),
    ])
```

#### Option 3: Python API for Custom Harnesses

```python
from tracetools_trace.tools import lttng

session = 'perf-api'
lttng.lttng_init(
    session_name=session,
    base_path='/tmp/ros-traces',
    ros_events=['ros2:*'],
    kernel_events=[],
)
# ... start the workload, wait for it to finish ...
lttng.lttng_fini(session_name=session)
```

[Unverified] Parameter names of `lttng_init` (for example `ros_events` versus `events_ust`, and `context_names` versus `context_fields`) have changed across distributions. Read the installed module's signature.

#### Option 4: Raw LTTng Commands

The same session expressed directly in LTTng, which is useful for understanding what the ROS wrappers do and for **snapshot (flight-recorder)** mode:

```bash
lttng create perf-raw --output=/tmp/ros-traces/perf-raw
lttng enable-event --userspace 'ros2:*'
lttng enable-event --kernel sched_switch,sched_waking
lttng add-context --userspace --type=vpid --type=vtid --type=procname
lttng start
# ... run the workload ...
lttng stop
lttng destroy

# Flight recorder: keep a rolling buffer, persist only when an anomaly occurs
lttng create flight --snapshot --output=/tmp/flight
lttng enable-event -u 'ros2:*'
lttng start
# on anomaly detection:
lttng snapshot record
```

The context fields `vpid`, `vtid`, and `procname` attach process and thread identity to each event. They are required later to pair callback start and end events per thread.

#### Trace Location and Layout

By default traces are written under `~/.ros/tracing/<session_name>/`. The base directory can be overridden with the `ROS_TRACE_DIR` environment variable (or `ROS_HOME`, which relocates the whole ROS data directory).

```text
~/.ros/tracing/perf-baseline/
├── ust/uid/1000/64-bit/     # userspace streams (per-UID buffers) and metadata
└── kernel/                  # present only if kernel tracing was enabled
```

#### Quick Inspection

```bash
babeltrace2 ~/.ros/tracing/perf-baseline | head -n 20
babeltrace2 ~/.ros/tracing/perf-baseline | grep -E 'ros2:callback_(start|end)' | head
```

**Output** (illustrative):

```text
[12:00:01.123456789] (+0.000012345) host ros2:callback_start: { cpu_id = 2 }, { procname = "controller", vpid = 4242, vtid = 4247 }, { callback = 0x55D0C8A3F1B0, is_intra_process = 0 }
[12:00:01.123981004] (+0.000524215) host ros2:callback_end: { cpu_id = 2 }, { procname = "controller", vpid = 4242, vtid = 4247 }, { callback = 0x55D0C8A3F1B0 }
```

---

### Tracepoint Reference

Names below are those commonly present in recent distributions. Use `ros2 trace -l` for the authoritative list on your installation.

| Category | Events | Purpose |
| --- | --- | --- |
| Context init | `rcl_init` | Records the rcl context |
| Node init | `rcl_node_init` | Maps node handle to name and namespace |
| Publisher | `rmw_publisher_init`, `rcl_publisher_init` | Maps publisher handles to topic and queue depth |
| Publish path | `rclcpp_publish`, `rcl_publish`, `rmw_publish` | Marks a message leaving each layer |
| Subscription | `rmw_subscription_init`, `rcl_subscription_init`, `rclcpp_subscription_init`, `rclcpp_subscription_callback_added` | Links subscription objects to callbacks |
| Take path | `rmw_take`, `rcl_take`, `rclcpp_take` | Marks a message being taken from the middleware |
| Services and clients | `rcl_service_init`, `rcl_client_init` and related events | Maps service endpoints |
| Timers | `rcl_timer_init`, `rclcpp_timer_callback_added`, `rclcpp_timer_link_node` | Records timer period and owning node |
| Callbacks | `rclcpp_callback_register`, `callback_start`, `callback_end` | Maps a callback pointer to a symbol, then records each execution |
| Executor | `rclcpp_executor_wait_for_work`, `rclcpp_executor_get_next_ready`, `rclcpp_executor_execute` | Reveals executor idle time and dispatch order |
| Lifecycle | `rcl_lifecycle_state_machine_init`, `rcl_lifecycle_transition` | State machine timeline |
| Intra-process | `rclcpp_intra_publish`, `rclcpp_ipb_to_subscription`, `rclcpp_buffer_to_ipb`, ring-buffer events | Intra-process communication buffers |

**Key Points**

- `callback_start` / `callback_end` carry a callback **pointer**. The human-readable symbol comes from `rclcpp_callback_register`, recorded at initialization.
- Lambdas appear with compiler-generated symbol names, which `c++filt` can demangle. Binaries built without debug information still work, but symbols are less informative.
- Some events (for example the source timestamp in `rmw_take`, or a timestamp on `rmw_publish`) exist only in newer versions. Message matching across processes depends on this [version dependent].

---

### Analysis

#### Which Events Answer Which Question

| Question | Events needed | Analysis |
| --- | --- | --- |
| Which callback is slowest? | `callback_start/end`, `rclcpp_callback_register` | Duration statistics per callback |
| Is a timer jittering? | `callback_start` (timer callbacks) | Deviation from nominal period |
| Is the executor saturated? | `executor_wait_for_work`, `get_next_ready`, `execute` | Busy versus idle time |
| Was a callback preempted? | Callback events + `sched_switch` | Wall time versus on-CPU time |
| How long does transport take? | `rmw_publish`, `rmw_take` | Message flow latency |
| How long does startup take? | `rcl_node_init`, lifecycle events | Initialization timeline |

#### Core Metrics

Let a callback instance $i$ have start time $t^{s}_i$ and end time $t^{e}_i$.

Callback duration:

$$d_i = t^{e}_i - t^{s}_i$$

For a timer with nominal period $T$ and start times $t^{s}_i$, the period jitter is

$$J_i = \left(t^{s}_{i} - t^{s}_{i-1}\right) - T$$

and the release latency relative to the ideal schedule $r_i = r_0 + iT$ is

$$\ell_i = t^{s}_i - r_i$$

Single-thread CPU utilization of a callback over an observation window $W$:

$$U = \frac{1}{W}\sum_{i \in W} d_i$$

**Example**: A 50 Hz timer ($T = 20\,\text{ms}$) with a mean callback duration of $4\,\text{ms}$ has $U = 4/20 = 0.2$, so 20% of the executor thread. If the same executor thread also runs a 100 Hz callback at 3 ms per run, the combined utilization is $0.2 + 3/10 = 0.5$. Tail durations, not means, determine whether deadlines are met.

End-to-end latency across a chain with source publication time $t^{pub}$ and sink completion time $t^{e}_{sink}$:

$$L = t^{e}_{sink} - t^{pub}$$

Wall-clock callback time decomposed using kernel events:

$$d_{wall} = d_{cpu} + d_{preempt} + d_{blocked}$$

where $d_{preempt}$ is the time the thread was runnable but descheduled, and $d_{blocked}$ is time spent sleeping (for example on a mutex). Scheduling latency from kernel events:

$$\ell_{sched} = t_{\text{sched\_switch (in)}} - t_{\text{sched\_waking}}$$

#### Option A: `tracetools_analysis`

```bash
ros2 run tracetools_analysis process ~/.ros/tracing/perf-baseline   # convert the trace to an analysis file
```

The Python API loads the trace and builds a ROS-aware data model with pandas DataFrames:

```python
import os

import pandas as pd

from tracetools_analysis.loading import load_file
from tracetools_analysis.processor.ros2 import Ros2Handler
from tracetools_analysis.utils.ros2 import Ros2DataModelUtil

trace_path = os.path.expanduser('~/.ros/tracing/perf-baseline')
events = load_file(trace_path)
handler = Ros2Handler.process(events)
util = Ros2DataModelUtil(handler.data)

rows = []
for callback_obj, symbol in util.get_callback_symbols().items():
    df = util.get_callback_durations(callback_obj)
    if df is None or df.empty:
        continue
    ms = pd.to_timedelta(df['duration']).dt.total_seconds() * 1e3
    rows.append({
        'symbol': symbol,
        'count': len(ms),
        'mean_ms': ms.mean(),
        'p99_ms': ms.quantile(0.99),
        'max_ms': ms.max(),
    })

summary = pd.DataFrame(rows).sort_values('p99_ms', ascending=False)
print(summary.to_string(index=False))
```

Method names, return types, and duration units in `tracetools_analysis` can differ between versions, so the `pd.to_timedelta` conversion above tolerates both timedelta and integer-nanosecond columns. The package's example notebooks (callback durations, callback and executor timelines, publish/subscribe instances) are a good starting point.

#### Option B: Dependency-Light Script with `bt2`

This script uses only Babeltrace 2 and the standard library. It extracts callback durations per thread and callback, and resolves symbols from the registration event.

```python
#!/usr/bin/env python3
"""Compute per-callback duration statistics from a ros2_tracing trace."""
import sys
from collections import defaultdict

import bt2


def ctx(event, name):
    """Read a context field such as vtid, tolerating naming differences."""
    common = event.common_context_field
    if common is None:
        return None
    for key in (name, '_' + name):
        if key in common:
            return int(common[key])
    return None


def percentile(sorted_vals, q):
    return sorted_vals[min(len(sorted_vals) - 1, int(q * len(sorted_vals)))]


def main(trace_path):
    open_cb = {}                       # (vtid, callback) -> start timestamp (ns)
    durations = defaultdict(list)      # callback -> [duration ns]
    symbols = {}                       # callback -> symbol

    for msg in bt2.TraceCollectionMessageIterator(trace_path):
        if type(msg) is not bt2._EventMessageConst:   # private type, common in bt2 examples
            continue
        event = msg.event
        ts = msg.default_clock_snapshot.ns_from_origin
        name = event.name

        if name == 'ros2:rclcpp_callback_register':
            symbols[int(event.payload_field['callback'])] = str(event.payload_field['symbol'])
        elif name == 'ros2:callback_start':
            cb = int(event.payload_field['callback'])
            open_cb[(ctx(event, 'vtid'), cb)] = ts
        elif name == 'ros2:callback_end':
            cb = int(event.payload_field['callback'])
            start = open_cb.pop((ctx(event, 'vtid'), cb), None)
            if start is not None:
                durations[cb].append(ts - start)

    print(f'{"callback":<60} {"n":>7} {"mean_us":>10} {"p99_us":>10} {"max_us":>10}')
    for cb, vals in sorted(durations.items(), key=lambda kv: -max(kv[1])):
        vals.sort()
        label = symbols.get(cb, hex(cb))[:60]
        mean_us = sum(vals) / len(vals) / 1e3
        print(f'{label:<60} {len(vals):>7} {mean_us:>10.1f} '
              f'{percentile(vals, 0.99) / 1e3:>10.1f} {vals[-1] / 1e3:>10.1f}')


if __name__ == '__main__':
    main(sys.argv[1])
```

**Key Points**

- Pair start and end events by **(thread, callback)**. Pairing by callback pointer alone breaks under multi-threaded executors and reentrant callback groups, where the same callback can run on several threads concurrently.
- Context field naming in CTF (`vtid` versus `_vtid`) varies by LTTng and Babeltrace version, hence the fallback in `ctx`.
- Passing the trace root directory (not only `ust/`) lets Babeltrace merge userspace and kernel streams in timestamp order.

#### Executor and Scheduling Analysis

An executor loop alternates between waiting for work and executing callbacks. With the executor events:

- **Busy time** is the sum of `rclcpp_executor_execute` to next `rclcpp_executor_wait_for_work` intervals. **Idle time** is the sum of intervals blocked in `wait_for_work`.
- A high busy fraction with growing queue delays signals that a single-threaded executor is saturated, which suggests splitting callbacks across callback groups or a multi-threaded executor, or reducing callback work.
- Combine with `sched_switch`: if $d_{wall} \gg d_{cpu}$ for a callback, the thread is being preempted or blocked rather than computing. Investigate real-time priorities, CPU affinity, and lock contention instead of optimizing code.

#### Message Flow and End-to-End Latency

Linking a publication to the callback it triggers requires correlating events across processes. Practical considerations:

- The `message` pointer in `rclcpp_publish` differs from the pointer observed on the take side, because messages are serialized and copied. Matching normally relies on the **source timestamp** and publisher/subscription handle mapping [version dependent].
- Intra-process communication bypasses the middleware, so `rmw_*` events do not appear and the `rclcpp_intra_publish` / buffer events are used instead.
- Chain latency through several nodes is the sum of transport, queueing, and callback durations. A tool that reconstructs these chains (see below) is better than hand-rolled matching.
- Traces from several machines need clock synchronization (for example PTP) before they can be merged. Otherwise timestamps are not comparable.

#### Visualization and Analysis Tools

| Tool | Use |
| --- | --- |
| `tracetools_analysis` + Jupyter | Callback durations, publish/subscribe instances, plots in notebooks |
| Eclipse Trace Compass | Interactive timeline views and ROS 2 analyses (via its incubator plugins), plus kernel scheduling views |
| `ros2_message_flow` | Message flow reconstruction across nodes |
| CARET (Tier IV) | Chain-aware latency analysis built on ros2_tracing |
| Custom `bt2` scripts | CI gates, bespoke metrics |

---

### Custom Tracepoints

Application-level phases (for example "planning begin/end") can be added using a user-defined LTTng-UST provider. The `ros2:*` provider itself is internal to the framework, so application code uses its own provider name.

**planner_tp.h**

```c
#undef TRACEPOINT_PROVIDER
#define TRACEPOINT_PROVIDER my_robot

#undef TRACEPOINT_INCLUDE
#define TRACEPOINT_INCLUDE "planner_tp.h"

#if !defined(PLANNER_TP_H) || defined(TRACEPOINT_HEADER_MULTI_READ)
#define PLANNER_TP_H

#include <lttng/tracepoint.h>

TRACEPOINT_EVENT(
  my_robot,
  plan_begin,
  TP_ARGS(uint64_t, plan_id),
  TP_FIELDS(
    ctf_integer(uint64_t, plan_id, plan_id)
  )
)

TRACEPOINT_EVENT(
  my_robot,
  plan_end,
  TP_ARGS(uint64_t, plan_id, int, num_waypoints),
  TP_FIELDS(
    ctf_integer(uint64_t, plan_id, plan_id)
    ctf_integer(int, num_waypoints, num_waypoints)
  )
)

#endif  /* PLANNER_TP_H */

#include <lttng/tracepoint-event.h>
```

**planner_tp.c** (defines the probes exactly once)

```c
#define TRACEPOINT_CREATE_PROBES
#define TRACEPOINT_DEFINE
#include "planner_tp.h"
```

**CMakeLists.txt**

```cmake
find_package(PkgConfig REQUIRED)
pkg_check_modules(LTTNG_UST REQUIRED lttng-ust)

add_library(planner_tp SHARED src/planner_tp.c)
target_include_directories(planner_tp PUBLIC
  ${CMAKE_CURRENT_SOURCE_DIR}/src
  ${LTTNG_UST_INCLUDE_DIRS})
target_link_libraries(planner_tp PUBLIC ${LTTNG_UST_LIBRARIES} ${CMAKE_DL_LIBS})

target_link_libraries(planner_node planner_tp)
```

**Usage in a node**

```cpp
#include "planner_tp.h"

// lttng-ust >= 2.13 renamed the macro; keep older versions working
#ifndef lttng_ust_tracepoint
#define lttng_ust_tracepoint(...) tracepoint(__VA_ARGS__)
#endif

void PlannerNode::plan(uint64_t id) {
  lttng_ust_tracepoint(my_robot, plan_begin, id);
  const auto path = solver_.solve();
  lttng_ust_tracepoint(my_robot, plan_end, id, static_cast<int>(path.size()));
}
```

**Enable alongside the ROS events**

```bash
ros2 trace -s perf-custom -u 'ros2:*' 'my_robot:*'
```

In a launch file this corresponds to `events_ust=['ros2:*', 'my_robot:*']`.

**Key Points**

- Keep tracepoint payloads small and numeric. Strings and large arrays increase buffer pressure.
- Guard custom tracepoints with a build option or `#ifdef` so the package still builds on systems without LTTng.
- Place custom events at algorithm phase boundaries, then compute phase durations in the same way as callback durations.

---

### Automated Performance Regression Checks

A repeatable benchmark launch file plus a trace-reading script can gate CI on latency budgets.

**Launch** (benchmark run with tracing, started before the nodes):

```bash
export ROS_TRACE_DIR=$PWD/traces
ros2 launch my_robot_pkg trace_bench.launch.py duration_s:=60
```

**Test** (pytest reading the produced trace; `callback_durations_ms` wraps the `bt2` logic from the analysis section):

```python
import os

import pytest

from trace_tools import callback_durations_ms   # your helper module around bt2

TRACE_DIR = os.environ.get('TRACE_DIR', 'traces/perf-baseline')
BUDGET_MS = {
    'controller_timer_callback': 5.0,
    'planner_scan_callback': 20.0,
}


@pytest.mark.parametrize('symbol_fragment, budget_ms', BUDGET_MS.items())
def test_callback_p99_within_budget(symbol_fragment, budget_ms):
    stats = callback_durations_ms(TRACE_DIR, symbol_fragment)
    assert stats.count > 100, 'too few samples; was tracing started before the nodes?'
    assert stats.p99 <= budget_ms, f'{symbol_fragment}: p99 {stats.p99:.2f} ms > {budget_ms} ms'
```

The `tracetools_test` package provides a `TraceTestCase` base class for launch tests that assert on event presence and ordering within a trace. Its constructor arguments and helper names are version dependent, so check the installed package.

**Key Points**

- Assert on percentiles (p99, max), not means, and require a minimum sample count.
- Run benchmarks on dedicated or pinned hardware, because shared CI machines add scheduling noise that looks like regressions.
- Record the trace as a CI artifact so that failures can be inspected in Trace Compass or notebooks afterwards.

---

### Overhead, Buffers, and Data Quality

#### Overhead Model

If the system emits $\lambda$ events per second and each enabled event costs $c$ seconds on average to record, the fraction of one core consumed is approximately

$$f \approx \lambda\, c$$

**Example** [Inference; the per-event cost is an assumed order of magnitude and must be measured on your hardware]: Assuming $c \approx 0.5\,\mu\text{s}$, a graph emitting $\lambda = 50{,}000$ events/s costs about $f = 0.025$, or 2.5% of a core. Kernel events such as `sched_switch` can dominate $\lambda$ on busy systems, so enable them only when scheduling is the question.

#### Reducing and Controlling Cost

- Enable only the events needed for the question (see the question-to-events table).
- Prefer the userspace-only profile for production, and add kernel events for targeted investigations.
- Use snapshot mode as a flight recorder so that disk I/O occurs only when something goes wrong.
- Write traces to fast local storage (not NFS, and not the same disk as a heavy data logger).

#### Buffer Sizing and Event Loss

LTTng channels use per-CPU ring buffers. In the default **discard** mode, events are dropped when buffers fill faster than the consumer can drain them, and the trace records that events were discarded. Increase sub-buffer size (for example via the `--subbuffer-size-ust` / `--subbuffer-size-kernel` options of `ros2 trace`, if present in your version) when losses occur. Losses can corrupt analyses: an unmatched `callback_start` produces a wrong duration, so check for discarded-event notices in the Babeltrace output before trusting results.

#### Clock and Timestamp Notes

- LTTng timestamps use a monotonic clock, so differences within a host are reliable.
- Merging traces from several hosts requires synchronized clocks.
- Trace timestamps are not wall-clock times, so relate them to external logs through a shared marker event if needed.

---

### Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Status tool reports tracing disabled | `tracetools` built without LTTng | Install `liblttng-ust-dev` and rebuild, or use a tracing-enabled binary |
| Trace is empty or has no ROS events | Session not started, or processes run under another session daemon or namespace | Verify `lttng list`, run tracing and nodes as the same user, share the LTTng socket and runtime directories across containers [behavior depends on container setup] |
| Callbacks show only hex addresses | Session started after nodes initialized, so `rclcpp_callback_register` was missed | Start the session before launching nodes, or use the `Trace` launch action |
| Kernel events fail to enable | No root session daemon or no `lttng-modules` | Install `lttng-modules-dkms`, run a root `lttng-sessiond`, join the `tracing` group |
| Negative or enormous durations | Start/end paired without thread identity, or lost events | Add `vtid` context and pair per thread, then check discarded-event counts |
| Message latency cannot be computed | Version lacks matching timestamps, or communication is intra-process | Use a newer distribution, or derive latency from callback chains and intra-process events |
| Tracing perturbs timing | Too many events or kernel events enabled | Reduce event set, increase sub-buffers, or switch to snapshot mode |
| Traces from two robots do not align | Unsynchronized clocks | Use PTP or chrony and verify offset before merging |
| Analysis tool errors on a trace | Trace/tool version mismatch | Use the `tracetools_analysis` release matching the distribution |

**Best-Practice Checklist**

- Start tracing **before** the system under test and stop it **after**.
- Always record `vpid`, `vtid`, and `procname` context.
- Start with `ros2:*` only. Add kernel events only to explain scheduling effects.
- Pin the benchmark scenario (inputs, duration, CPU affinity, real-time priorities) so that traces are comparable between runs.
- Version-control the launch file and analysis scripts together with the budgets they enforce.
- Re-verify event and API names after upgrading the ROS 2 distribution or LTTng.

---

**Conclusion**

ros2_tracing provides low-overhead, nanosecond-resolution visibility into the ROS 2 execution model: initialization, publication, message taking, executor scheduling, and callback execution, optionally correlated with kernel scheduling. A reliable workflow starts the session before the system, captures only the events needed for the question, and analyzes callback durations, jitter, executor utilization, and message flow offline with `tracetools_analysis`, `bt2` scripts, or Trace Compass. Custom tracepoints extend the same pipeline to application phases, and percentile-based trace checks in CI turn performance budgets into regression tests. Because event sets, flags, and Python APIs evolve across distributions, confirm the details against the version you deploy.

**Related Topics**

- Executor design, callback groups, and multi-threaded executor tuning
- Real-time scheduling for ROS 2 (`SCHED_FIFO`, CPU isolation, memory locking, `PREEMPT_RT`)
- Discovery and DDS network configuration tuning for latency
- Trace Compass setup and custom analyses for ROS 2
- CARET and chain-level end-to-end latency analysis
- Flight-recorder tracing and anomaly-triggered snapshots in production
- Benchmarking frameworks (`performance_test`, `ros2_benchmark`) combined with traces
- Intra-process communication and zero-copy transports, and their tracepoints
- Clock synchronization (PTP, chrony) for multi-machine trace correlation
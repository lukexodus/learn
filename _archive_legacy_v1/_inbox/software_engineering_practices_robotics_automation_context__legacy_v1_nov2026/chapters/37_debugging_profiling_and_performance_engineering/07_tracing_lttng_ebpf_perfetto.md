## Tracing (LTTng, eBPF, Perfetto)


### Overview

**Tracing** records timestamped events (a function entered, a scheduler switch, a message published, a callback finished) so that the *sequence and timing* of a system's behavior can be reconstructed afterward. This differs from the following related techniques:

| Technique | What it records | Best at | Weakness |
| --- | --- | --- | --- |
| **Logging** | Human-oriented text messages | Narrative of what the program decided | Expensive when frequent, unstructured, hard to correlate across components |
| **Metrics** | Aggregated counters and gauges over time | Dashboards and alerting | No per-event causality |
| **Sampling profiling** | Periodic snapshots of the call stack | Where average CPU time goes | Misses rare events and exact ordering |
| **Tracing** | Every selected event with a timestamp | Ordering, latency, causality, outliers | Data volume and overhead must be managed |

This topic covers three complementary tracing systems:

| System | Primary role | Collection location | Output |
| --- | --- | --- | --- |
| **LTTng** | High-throughput, low-overhead kernel *and* user-space event tracing | Per-CPU lock-free ring buffers (kernel tracer modules and user-space library) | CTF (Common Trace Format) trace directories |
| **eBPF** | Programmable in-kernel instrumentation: filter, aggregate, and compute while tracing | Verified programs attached to kernel and user-space hook points, with BPF maps and ring buffers | Whatever the tool emits: histograms, event streams, custom formats |
| **Perfetto** | Multi-source system tracing with a timeline UI and SQL-based analysis | Service-based producer/consumer architecture with shared buffers | Protobuf-based `.perfetto-trace` files |

In robotics and automation, tracing is the right tool when the question is about **time and causality**:

- Which callback ran late in a 1 kHz control loop, and what was the CPU doing instead?
- How long does a sensor sample take from driver interrupt to actuator command?
- Why does a planner thread occasionally wait 20 ms for a lock?
- Did a DDS message get lost, delayed in the network, or delayed in the executor queue?

### Tracing Fundamentals

#### Core Vocabulary

- **Event**: A timestamped record with a name and typed payload fields.
- **Tracepoint**: A named instrumentation site compiled into code. *Static* tracepoints are placed by developers (stable names, minimal cost when disabled). *Dynamic* probes are attached to arbitrary locations at runtime without recompiling.
- **Probe**: Code that runs when an instrumentation site fires.
- **Tracer**: The component that stores events (LTTng, ftrace, Perfetto's service, an eBPF program).
- **Session**: A configured tracing run with selected events, buffer sizes, and an output destination.
- **Ring buffer**: A fixed-size circular buffer that holds events until a consumer drains it. Writers either **discard** new events when full or **overwrite** the oldest ones.
- **Flight recorder (snapshot) mode**: An overwrite ring buffer that continuously records and is written to disk only when a trigger fires.

#### Kinds of Instrumentation Sites

| Site type | Example | Stability | Use |
| --- | --- | --- | --- |
| Kernel static tracepoint | `sched:sched_switch` | Treated as a stable interface across kernel versions | Production monitoring |
| Kernel dynamic probe (kprobe) | Any kernel function entry or return | Can break when internal functions change | Investigation |
| User-space static tracepoint | LTTng-UST or Perfetto SDK event in your code | Under your control | Application-level semantics |
| User-space dynamic probe (uprobe) | Function entry in a shipped binary | Changes with binary and symbols | Tracing code you cannot modify |
| Hardware or software perf event | Cycle counter overflow, page fault | CPU-dependent | Sampling-based attribution |

Static tracepoints are generally more stable than kprobes because they provide a fixed interface, which is why they are preferred for ongoing monitoring while kprobes are used for debugging and investigation.

#### Overhead and Data-Volume Model

Tracing consumes CPU and memory bandwidth in proportion to the number of events. With event rates $f_i$ (events/s) and per-event cost $c_i$ (s) for each enabled event type $i$, the fraction of one core consumed is

$$\eta = \sum_i f_i \, c_i$$

Example (illustrative per-event cost): 100,000 events/s at 150 ns each gives $\eta = 100000 \times 150\times10^{-9} = 0.015$, i.e. 1.5% of one core. Actual per-event cost depends on tracer, payload size, CPU, and cache behavior, so measure it on your hardware.

The data rate with event sizes $s_i$ (bytes) is

$$R = \sum_i f_i \, s_i$$

and a buffer of size $B$ bytes holds roughly

$$T_{buf} = \frac{B}{R}$$

For example, 100,000 events/s at 32 bytes per event gives $R = 3.2$ MB/s, and a 16 MiB buffer holds about $16\times1048576 / 3.2\times10^{6} \approx 5.2$ s. In flight-recorder mode this is the window of history available when a fault is detected.

#### End-to-End Latency Decomposition

For a pipeline of stages $k = 1..m$ (sensor driver, filter, planner, controller), end-to-end latency decomposes as

$$L_{e2e} = \sum_{k=1}^{m} \left( d_k + w_k + s_k \right)$$

where $d_k$ is transport delay into stage $k$, $w_k$ is queueing and scheduling wait, and $s_k$ is service (execution) time. A profiler estimates $s_k$ in aggregate. Tracing is what lets you measure $d_k$ and $w_k$ per message, and those terms often dominate tail latency.

#### Clocks

All events need timestamps from a clock that is monotonic, cheap to read, and comparable across components. Tracers typically use a monotonic nanosecond clock. For multi-machine robots, traces must be aligned using synchronized clocks (PTP or NTP) or by correlating shared message events [Inference: residual offset after synchronization limits cross-host precision].

### Linux Tracing Infrastructure

Modern Linux exposes several cooperating mechanisms. All three tools in this topic build on them.

| Mechanism | Role |
| --- | --- |
| **Tracepoints** | Static hooks in kernel code (scheduler, IRQ, syscalls, networking, block I/O) |
| **ftrace and tracefs** | Built-in kernel tracer exposed via `/sys/kernel/tracing`; function tracing, event tracing, latency tracers |
| **kprobes / uprobes** | Dynamic breakpoints on kernel and user-space code |
| **perf_events** | Hardware and software counters, sampling, and probe attachment |
| **BPF** | In-kernel virtual machine that runs verified programs at the hooks above |

Tracepoint names and arguments are discoverable in the tracefs events directory, and tools such as `bpftrace` can list them.

```bash
sudo ls /sys/kernel/tracing/events/sched | head
sudo cat /sys/kernel/tracing/events/sched/sched_switch/format
sudo bpftrace -l 'tracepoint:sched:*'
```

Permissions: mounting tracefs and attaching probes requires elevated privileges or specific capabilities. Details vary by kernel version and distribution settings (`kernel.perf_event_paranoid`, `kernel.unprivileged_bpf_disabled`).

### Architecture Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" role="img" aria-labelledby="trc-title">
<title id="trc-title">Tracing Pipelines: LTTng, eBPF, Perfetto (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Tracing Pipelines: LTTng, eBPF, Perfetto (svg_diagram)</text>
<text x="20" y="52" font-size="12" font-weight="bold" fill="currentColor">LTTng</text>
<rect x="20" y="60" width="160" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="100" y="82" text-anchor="middle" font-size="11" fill="currentColor">Kernel tracepoints +</text>
<text x="100" y="98" text-anchor="middle" font-size="11" fill="currentColor">UST tracepoints</text>
<rect x="210" y="60" width="160" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="290" y="82" text-anchor="middle" font-size="11" fill="currentColor">Per-CPU lock-free</text>
<text x="290" y="98" text-anchor="middle" font-size="11" fill="currentColor">ring buffers</text>
<rect x="400" y="60" width="160" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="480" y="82" text-anchor="middle" font-size="11" fill="currentColor">consumer daemon</text>
<text x="480" y="98" text-anchor="middle" font-size="11" fill="currentColor">writes CTF files</text>
<rect x="590" y="60" width="170" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="675" y="82" text-anchor="middle" font-size="11" fill="currentColor">Babeltrace 2, Trace</text>
<text x="675" y="98" text-anchor="middle" font-size="11" fill="currentColor">Compass, Python</text>
<path d="M 180 88 H 210" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#trc-arrow)" />
<path d="M 370 88 H 400" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#trc-arrow)" />
<path d="M 560 88 H 590" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#trc-arrow)" />
<text x="20" y="144" font-size="12" font-weight="bold" fill="currentColor">eBPF</text>
<rect x="20" y="152" width="160" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="100" y="174" text-anchor="middle" font-size="11" fill="currentColor">tracepoints, kprobes,</text>
<text x="100" y="190" text-anchor="middle" font-size="11" fill="currentColor">uprobes, perf events</text>
<rect x="210" y="152" width="160" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="290" y="174" text-anchor="middle" font-size="11" fill="currentColor">eBPF program</text>
<text x="290" y="190" text-anchor="middle" font-size="11" fill="currentColor">(verified, JIT-compiled)</text>
<rect x="400" y="152" width="160" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="480" y="174" text-anchor="middle" font-size="11" fill="currentColor">BPF maps (histograms,</text>
<text x="480" y="190" text-anchor="middle" font-size="11" fill="currentColor">counters) + ring buffer</text>
<rect x="590" y="152" width="170" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="675" y="174" text-anchor="middle" font-size="11" fill="currentColor">bpftrace, BCC, libbpf</text>
<text x="675" y="190" text-anchor="middle" font-size="11" fill="currentColor">user-space agent</text>
<path d="M 180 180 H 210" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#trc-arrow)" />
<path d="M 370 180 H 400" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#trc-arrow)" />
<path d="M 560 180 H 590" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#trc-arrow)" />
<text x="20" y="236" font-size="12" font-weight="bold" fill="currentColor">Perfetto</text>
<rect x="20" y="244" width="160" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="100" y="266" text-anchor="middle" font-size="11" fill="currentColor">ftrace, /proc polling,</text>
<text x="100" y="282" text-anchor="middle" font-size="11" fill="currentColor">SDK track events</text>
<rect x="210" y="244" width="160" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="290" y="266" text-anchor="middle" font-size="11" fill="currentColor">producers (data</text>
<text x="290" y="282" text-anchor="middle" font-size="11" fill="currentColor">sources) over IPC</text>
<rect x="400" y="244" width="160" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="480" y="266" text-anchor="middle" font-size="11" fill="currentColor">tracing service:</text>
<text x="480" y="282" text-anchor="middle" font-size="11" fill="currentColor">buffers, protobuf trace</text>
<rect x="590" y="244" width="170" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="675" y="266" text-anchor="middle" font-size="11" fill="currentColor">Trace Processor (SQL)</text>
<text x="675" y="282" text-anchor="middle" font-size="11" fill="currentColor">+ Perfetto UI</text>
<path d="M 180 272 H 210" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#trc-arrow)" />
<path d="M 370 272 H 400" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#trc-arrow)" />
<path d="M 560 272 H 590" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#trc-arrow)" />
</svg>

### LTTng

#### Concept and Architecture

**LTTng** (Linux Trace Toolkit: next generation) is an open-source tracing framework for correlating kernel and user-space activity. Its design goals are low overhead, scalability across many cores, and production use.

Components:

| Component | Role |
| --- | --- |
| `lttng-modules` | Kernel tracer: loadable modules that attach to kernel tracepoints, kprobes, and syscalls |
| `liblttng-ust` (LTTng-UST) | User-space tracer library linked into applications |
| `lttng-sessiond` | Session daemon that manages sessions, channels, and event rules |
| `lttng-consumerd` | Consumer daemons that drain ring buffers and write trace data |
| `lttng-relayd` | Optional relay daemon for streaming traces to another host |
| `lttng` CLI | Control client |
| Babeltrace 2 | Trace reading and conversion library and CLI |

The LTTng-UST data path uses per-CPU buffers designed to avoid locks on the tracing fast path. The ROS 2 tracing project cites its suitability for real-time production applications.

**Trace format**: CTF, a compact binary format with a self-describing metadata stream.

**Domains**: kernel, user space (UST), and logging-framework domains (such as Java, Python, and log4j) exist for integrating existing logging into traces.

**Buffers**: A *channel* is a set of ring buffers with configurable sub-buffer size and count. Channel modes choose whether a full buffer discards new events (preserves history from the start) or overwrites old ones (preserves recent history).

#### Installing

```bash
sudo apt-get install -y lttng-tools lttng-modules-dkms liblttng-ust-dev babeltrace2
# Python bindings used by ROS 2 tooling
sudo apt-get install -y python3-lttng python3-babeltrace
lttng --version
```

Package names and availability vary by distribution and version. On a ROS 2 installation, the LTTng user-space tracer is included for tracing ROS 2 itself, and tracing the Linux kernel requires installing the kernel tracer modules separately.

#### Kernel Tracing Session

```bash
# Create a session writing to a chosen directory (requires root or membership in the tracing group)
sudo lttng create robot-kernel --output=/tmp/traces/robot-kernel

# Scheduling and IRQ events: the core of latency analysis
sudo lttng enable-event --kernel sched_switch,sched_wakeup,sched_waking,sched_migrate_task
sudo lttng enable-event --kernel irq_handler_entry,irq_handler_exit,softirq_entry,softirq_exit

# Add context fields to every event
sudo lttng add-context --kernel --type=pid --type=tid --type=procname

sudo lttng start
sleep 10
sudo lttng stop
sudo lttng destroy

babeltrace2 /tmp/traces/robot-kernel | head -n 20
```

Enabling all syscalls or all events generates large data volumes. Select only what the question needs.

#### Instrumenting an Application with LTTng-UST

A **tracepoint provider** declares events and their typed fields. The macro names below use the `LTTNG_UST_` prefix of recent LTTng-UST releases. Older releases use unprefixed names (`TRACEPOINT_EVENT`, `TP_ARGS`, `TP_FIELDS`, `ctf_integer`), so check your installed version.

**Example:**

```c
/* robot_tp.h : tracepoint provider header */
#undef LTTNG_UST_TRACEPOINT_PROVIDER
#define LTTNG_UST_TRACEPOINT_PROVIDER robot

#undef LTTNG_UST_TRACEPOINT_INCLUDE
#define LTTNG_UST_TRACEPOINT_INCLUDE "./robot_tp.h"

#if !defined(_ROBOT_TP_H) || defined(LTTNG_UST_TRACEPOINT_HEADER_MULTI_READ)
#define _ROBOT_TP_H

#include <lttng/tracepoint.h>
#include <stdint.h>

LTTNG_UST_TRACEPOINT_EVENT(
    robot, control_cycle_begin,
    LTTNG_UST_TP_ARGS(uint64_t, cycle_id),
    LTTNG_UST_TP_FIELDS(
        lttng_ust_field_integer(uint64_t, cycle_id, cycle_id)
    )
)

LTTNG_UST_TRACEPOINT_EVENT(
    robot, control_cycle_end,
    LTTNG_UST_TP_ARGS(uint64_t, cycle_id, int64_t, busy_ns),
    LTTNG_UST_TP_FIELDS(
        lttng_ust_field_integer(uint64_t, cycle_id, cycle_id)
        lttng_ust_field_integer(int64_t, busy_ns, busy_ns)
    )
)

#endif /* _ROBOT_TP_H */

#include <lttng/tracepoint-event.h>
```

```c
/* robot_tp.c : generates the probe code (compile once) */
#define LTTNG_UST_TRACEPOINT_CREATE_PROBES
#define LTTNG_UST_TRACEPOINT_DEFINE
#include "robot_tp.h"
```

```c
/* robot_app.c : a toy 1 kHz control loop */
#include <stdint.h>
#include <time.h>
#include "robot_tp.h"

static int64_t now_ns(void) {
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return (int64_t)t.tv_sec * 1000000000LL + t.tv_nsec;
}

int main(void) {
    struct timespec period = {0, 1000000};   /* 1 ms */
    for (uint64_t i = 0; i < 5000; ++i) {
        int64_t t0 = now_ns();
        lttng_ust_tracepoint(robot, control_cycle_begin, i);
        /* ... read sensors, compute, write actuators ... */
        lttng_ust_tracepoint(robot, control_cycle_end, i, now_ns() - t0);
        nanosleep(&period, NULL);
    }
    return 0;
}
```

```bash
gcc -c -I. robot_tp.c -o robot_tp.o
gcc -c -I. robot_app.c -o robot_app.o
gcc -o robot_app robot_app.o robot_tp.o -llttng-ust -ldl
```

Trace user space and kernel together so scheduling can be correlated with application events:

```bash
lttng create robot-combined --output=/tmp/traces/robot-combined
lttng enable-event --userspace 'robot:*'
lttng add-context --userspace --type=vtid --type=vpid --type=procname
sudo lttng enable-event --kernel sched_switch,sched_wakeup    # kernel domain needs privileges
lttng start
./robot_app
lttng stop
lttng destroy
babeltrace2 /tmp/traces/robot-combined | head -n 6
```

**Output:** (illustrative; hostnames, timestamps, and field layout vary by version and setup)

```text
[12:00:01.000123456] (+?.?????????) robotpc robot:control_cycle_begin: { cpu_id = 2 }, { vpid = 4242, vtid = 4242, procname = "robot_app" }, { cycle_id = 0 }
[12:00:01.000141020] (+0.000017564) robotpc robot:control_cycle_end: { cpu_id = 2 }, { vpid = 4242, vtid = 4242, procname = "robot_app" }, { cycle_id = 0, busy_ns = 17104 }
```

#### Channels and Flight-Recorder Mode

```bash
# Explicit channel with larger buffers, overwrite mode (keeps the most recent data)
lttng create robot-blackbox --snapshot
lttng enable-channel --userspace --overwrite --subbuf-size=1M --num-subbuf=8 ctrl
lttng enable-event --userspace --channel=ctrl 'robot:*'
lttng start

# ... robot runs for hours; the buffers keep only the latest window ...

# When a fault is detected (from a watchdog script or health node):
lttng snapshot record --name=fault-$(date +%s)
```

The fill-versus-overwrite choice trades *completeness from the beginning* against *the most recent history*. Flight-recorder mode is the practical choice for rare field failures, because you cannot predict when to start recording.

#### Analyzing CTF with Babeltrace 2 and Python

Babeltrace 2 provides a Python API (`bt2`) for iterating over events. API details vary by version, so verify against the installed documentation.

**Example:**

```python
# trace_analysis.py
import json
from collections import defaultdict


def read_ctf(path):
    """Yield (timestamp_ns, event_name, key) from a CTF trace via Babeltrace 2."""
    import bt2
    for msg in bt2.TraceCollectionMessageIterator(path):
        if type(msg) is not bt2._EventMessageConst:
            continue
        ev = msg.event
        ts = msg.default_clock_snapshot.ns_from_origin
        fields = ev.payload_field
        key = int(fields["cycle_id"]) if "cycle_id" in fields else None
        yield ts, ev.name, key


def pair_spans(events, begin_name, end_name):
    """Pair begin/end events by key; return list of (key, start_ns, dur_ns)."""
    open_ = {}
    spans = []
    for ts, name, key in sorted(events):
        if name == begin_name:
            open_[key] = ts
        elif name == end_name and key in open_:
            start = open_.pop(key)
            spans.append((key, start, ts - start))
    return spans


def summarize(spans, deadline_ns):
    by_key = defaultdict(list)
    for key, _, dur in spans:
        by_key[key].append(dur)
    print(f"{'callback':<10}{'count':>6}{'mean_us':>10}{'max_us':>10}{'misses':>8}")
    for key in sorted(by_key):
        d = by_key[key]
        misses = sum(1 for x in d if x > deadline_ns)
        print(f"{key:<10}{len(d):>6}{sum(d) / len(d) / 1e3:>10.1f}{max(d) / 1e3:>10.1f}{misses:>8}")


def to_chrome_json(spans, name, path):
    """Write spans as Chrome trace events (complete events, microsecond units)."""
    events = [{"name": name, "ph": "X", "pid": 1, "tid": 1,
               "ts": start / 1e3, "dur": dur / 1e3, "args": {"id": str(key)}}
              for key, start, dur in spans]
    with open(path, "w") as f:
        json.dump({"traceEvents": events}, f)


if __name__ == "__main__":
    # Synthetic events (ns) so the analysis logic is demonstrable without a trace:
    synthetic = [
        (1_000_000, "start", "A"), (1_200_000, "end", "A"),
        (2_000_000, "start", "A"), (2_250_000, "end", "A"),
        (3_000_000, "start", "A"), (4_800_000, "end", "A"),
        (1_500_000, "start", "B"), (1_600_000, "end", "B"),
    ]
    spans = pair_spans(synthetic, "start", "end")
    summarize(spans, deadline_ns=1_000_000)         # 1 ms deadline
    to_chrome_json(spans, "callback", "callbacks.json")
```

**Output:**

```text
callback   count   mean_us    max_us  misses
A              3     750.0    1800.0       1
B              1     100.0     100.0       0
```

For a real trace, replace the synthetic list with `read_ctf("/tmp/traces/robot-combined")` and the begin and end names with `robot:control_cycle_begin` and `robot:control_cycle_end`. The generated `callbacks.json` can be opened in the Perfetto UI, which accepts the Chrome JSON trace event format, linking this workflow to the Perfetto section below.

**Trace Compass** is a graphical analyzer with built-in views for CTF, such as control flow, resources, and critical path analysis. **LTTng-analyses** provides command-line statistical reports for kernel traces [Unverified: maintenance status varies by release].

#### ros2_tracing: LTTng for ROS 2

`ros2_tracing` instruments the ROS 2 core and provides tools for setting up LTTng sessions and analyzing results. Its instrumentation records events such as message arrival, timer firing, and callback execution. It currently supports only the LTTng tracer. As of the Iron release, LTTng is a ROS 2 dependency, and the ROS 2 installation includes the user-space tracer, which is all that is needed to trace ROS 2 itself.

```bash
# Verify that tracing instrumentation is enabled in your ROS 2 build
ros2 run tracetools status

# Show the events that would be enabled, then trace a session
ros2 trace --session-name nav-session --list
ros2 trace --session-name nav-session      # writes under ~/.ros/tracing/nav-session

# In another terminal: run the application, then stop the trace with Enter

# Validate the result
babeltrace2 ~/.ros/tracing/nav-session | less
```

`ros2 trace` writes to a session directory under `~/.ros/tracing`. Check `ros2 trace --help` for options to select events and context fields.

Launch-file integration traces together with the nodes:

```python
from launch import LaunchDescription
from launch_ros.actions import Node
from tracetools_launch.action import Trace


def generate_launch_description():
    return LaunchDescription([
        Trace(
            session_name="nav-session",
            events_ust=["ros2:*"],
            events_kernel=["sched_switch", "sched_wakeup"],  # needs kernel tracer + privileges
        ),
        Node(package="my_pkg", executable="planner_node"),
        Node(package="my_pkg", executable="controller_node"),
    ])
```

Parameter names depend on the `tracetools_launch` version.

The `tracetools_analysis` package provides a Python API and sample Jupyter notebooks, such as one that plots callback durations, for analyzing these traces. To disable the instrumentation at build time for a production image, `tracetools` can be built with its tracepoints excluded through a CMake option.

### eBPF

#### Concept

**eBPF** (extended Berkeley Packet Filter) lets you load small, sandboxed programs into the Linux kernel and run them when events fire. Unlike an ordinary tracer that stores every event for later, an eBPF program can **filter, aggregate, and compute inside the kernel** and export only the result, such as a latency histogram or just the outliers.

Lifecycle:

1. A program is written (C compiled to eBPF bytecode, or a `bpftrace` script).
2. The kernel **verifier** checks it for safety: bounded execution, valid memory accesses, allowed helper calls.
3. A JIT compiler translates verified bytecode into native instructions.
4. The program is attached to a hook (tracepoint, kprobe, uprobe, perf event, and others).
5. Programs share state with user space through **maps** (hash tables, arrays, per-CPU maps, stack-trace maps) and emit events through a ring buffer or perf buffer.

Program and attach types commonly used for tracing:

| Type | Hook | Notes |
| --- | --- | --- |
| `tracepoint` / `raw_tracepoint` / `tp_btf` | Kernel static tracepoints | Stable names; `tp_btf` gives typed arguments through BTF |
| `kprobe` / `kretprobe` | Kernel function entry/return | Flexible but tied to kernel internals |
| `fentry` / `fexit` | BPF trampoline on kernel functions | Lower overhead than kprobes on kernels that support it |
| `uprobe` / `uretprobe` | User-space function entry/return | Works on binaries without recompilation; trap-based cost |
| `perf_event` | Sampling events | Basis for CPU profilers |
| USDT | User-space static tracepoints | Statically defined probes in applications and runtimes |

#### BTF and CO-RE

Kernel structure layouts differ between versions. **BTF** (BPF Type Format) describes kernel types, and **CO-RE** (Compile Once, Run Everywhere) lets libbpf adjust field offsets at load time, so one compiled object can work across kernel versions. This relies on the kernel having BTF information (`CONFIG_DEBUG_INFO_BTF=y`). Loading tracing programs generally requires `CAP_BPF` plus `CAP_PERFMON` (or root) on modern kernels, and the system's unprivileged-BPF policy can restrict loading further.

#### Tool Ecosystem

| Tool | Level | Strengths | Trade-offs |
| --- | --- | --- | --- |
| **bpftrace** | High-level awk-like scripting language | Fast ad-hoc investigation, one-liners | Less suited for shipping long-running agents |
| **BCC** | Python (and other) front ends compiling C at run time; large collection of ready-made tools | Many production-safe tools (`runqlat`, `offcputime`, `funclatency`) | Needs a compiler and kernel headers on the target for the Python-compiled path |
| **libbpf + CO-RE** | C library and skeleton generator | Small portable binaries, no run-time compiler | More code to write |
| **bpftool** | Inspect and manage programs, maps, BTF | Debugging and skeleton generation | Command-line only |
| Language bindings (Go `cilium/ebpf`, Rust `aya`, `libbpf-rs`) | Production agents in other languages | Integrates with application languages | Ecosystem-specific maturity |

BCC predates libbpf-based CO-RE tooling. The libbpf approach produces binaries compiled ahead of time, whereas BCC depends on kernel headers present on the machine.

#### bpftrace Examples for Robotics

**Discover available hooks:**

```bash
sudo bpftrace -l 'tracepoint:sched:*'
sudo bpftrace -lv 'tracepoint:sched:sched_switch'    # show argument fields
```

**Count system calls per process:**

```bash
sudo bpftrace -e 'tracepoint:raw_syscalls:sys_enter { @[comm] = count(); }'
```

**Scheduler run-queue latency of a robot process.** This measures the time between a task becoming runnable and actually getting a CPU, one of the most common causes of control jitter:

```bash
sudo bpftrace -e '
tracepoint:sched:sched_wakeup,
tracepoint:sched:sched_wakeup_new
/args->comm == "control_node"/
{ @qtime[args->pid] = nsecs; }

tracepoint:sched:sched_switch
/@qtime[args->next_pid]/
{
  @runq_us = hist((nsecs - @qtime[args->next_pid]) / 1000);
  delete(@qtime[args->next_pid]);
}

END { clear(@qtime); }'
```

**Output:** (illustrative; printed when you press Ctrl-C)

```text
@runq_us:
[0]                 1840 |@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@|
[1]                  912 |@@@@@@@@@@@@@@@@@@@@                    |
[2, 4)               301 |@@@@@@                                  |
[4, 8)                57 |@                                       |
[8, 16)                9 |                                        |
[128, 256)             2 |                                        |
```

Reading the histogram: most wake-ups are scheduled within a few microseconds, but two reached 128 to 256 µs. For a 1 ms control period, that tail could consume a significant part of the budget. Correlate such outliers with CPU placement, competing tasks, IRQ activity, and priority settings.

**Function latency through uprobes:**

```bash
# C++ functions need their mangled symbol names (find with: nm -C --defined-only ./control_node)
sudo bpftrace -e '
uprobe:/opt/robot/bin/control_node:_Z12control_stepv { @start[tid] = nsecs; }
uretprobe:/opt/robot/bin/control_node:_Z12control_stepv /@start[tid]/ {
  $us = (nsecs - @start[tid]) / 1000;
  @lat_us = hist($us);
  if ($us > 1000) { printf("deadline overrun: %d us\n", $us); }
  delete(@start[tid]);
}'
```

Uprobes trap into the kernel at each hit, so their per-hit cost is much higher than a static tracepoint. They are appropriate for diagnosis, but they distort the timing of very short functions.

**Ready-made BCC tools** (names carry a `-bpfcc` suffix on some distributions):

```bash
sudo runqlat-bpfcc -p "$(pgrep -f control_node)" 10 1    # run-queue latency histogram, 10 s
sudo runqslower-bpfcc 200                                  # print waits longer than 200 us
sudo offcputime-bpfcc -p "$(pgrep -f planner_node)" 10     # where threads blocked
sudo hardirqs-bpfcc 10 1                                   # IRQ handler time
sudo funclatency-bpfcc -u 'c:malloc' -p "$(pgrep -f planner_node)"
```

#### A libbpf CO-RE Program: Scheduling Delay Events

The following sketch emits an event only when a thread of a chosen process waited longer than a threshold between wake-up and running. This demonstrates in-kernel filtering: the system generates data only for outliers. Error handling is omitted for brevity.

**Example:**

```c
/* sched_lat.h : shared between BPF and user-space code */
#ifndef SCHED_LAT_H
#define SCHED_LAT_H
#define TASK_COMM_LEN 16
struct event {
    __u32 pid;
    __u32 cpu;
    __u64 delay_ns;
    char  comm[TASK_COMM_LEN];
};
#endif
```

```c
/* sched_lat.bpf.c */
#include "vmlinux.h"
#include <bpf/bpf_helpers.h>
#include <bpf/bpf_core_read.h>
#include <bpf/bpf_tracing.h>
#include "sched_lat.h"

char LICENSE[] SEC("license") = "GPL";

const volatile __u32 target_tgid   = 0;        /* 0 = all processes; set from user space */
const volatile __u64 threshold_ns  = 200000;   /* report waits above 200 us */

struct {
    __uint(type, BPF_MAP_TYPE_HASH);
    __uint(max_entries, 10240);
    __type(key, __u32);
    __type(value, __u64);
} wake_ts SEC(".maps");

struct {
    __uint(type, BPF_MAP_TYPE_RINGBUF);
    __uint(max_entries, 1 << 20);
} events SEC(".maps");

SEC("tp_btf/sched_wakeup")
int BPF_PROG(on_wakeup, struct task_struct *p)
{
    __u32 tgid = BPF_CORE_READ(p, tgid);
    __u32 pid  = BPF_CORE_READ(p, pid);
    if (target_tgid && tgid != target_tgid)
        return 0;
    __u64 ts = bpf_ktime_get_ns();
    bpf_map_update_elem(&wake_ts, &pid, &ts, BPF_ANY);
    return 0;
}

SEC("tp_btf/sched_switch")
int BPF_PROG(on_switch, bool preempt, struct task_struct *prev, struct task_struct *next)
{
    __u32 pid = BPF_CORE_READ(next, pid);
    __u64 *tsp = bpf_map_lookup_elem(&wake_ts, &pid);
    if (!tsp)
        return 0;

    __u64 delay = bpf_ktime_get_ns() - *tsp;
    bpf_map_delete_elem(&wake_ts, &pid);
    if (delay < threshold_ns)
        return 0;

    struct event *e = bpf_ringbuf_reserve(&events, sizeof(*e), 0);
    if (!e)
        return 0;
    e->pid = pid;
    e->cpu = bpf_get_smp_processor_id();
    e->delay_ns = delay;
    BPF_CORE_READ_STR_INTO(&e->comm, next, comm);
    bpf_ringbuf_submit(e, 0);
    return 0;
}
```

```c
/* sched_lat.c : user-space loader (error handling omitted) */
#include <stdio.h>
#include <stdlib.h>
#include <linux/types.h>
#include <bpf/libbpf.h>
#include "sched_lat.h"
#include "sched_lat.skel.h"

static int on_event(void *ctx, void *data, size_t len)
{
    const struct event *e = data;
    printf("%-16s pid=%u cpu=%u wake-to-run=%llu us\n",
           e->comm, e->pid, e->cpu, (unsigned long long)(e->delay_ns / 1000));
    return 0;
}

int main(int argc, char **argv)
{
    struct sched_lat_bpf *skel = sched_lat_bpf__open();
    skel->rodata->target_tgid = argc > 1 ? (__u32)atoi(argv[1]) : 0;
    sched_lat_bpf__load(skel);
    sched_lat_bpf__attach(skel);

    struct ring_buffer *rb =
        ring_buffer__new(bpf_map__fd(skel->maps.events), on_event, NULL, NULL);
    while (ring_buffer__poll(rb, 100 /* ms */) >= 0) { }

    ring_buffer__free(rb);
    sched_lat_bpf__destroy(skel);
    return 0;
}
```

Build steps (paths and architecture macro vary by system):

```bash
bpftool btf dump file /sys/kernel/btf/vmlinux format c > vmlinux.h
ARCH=$(uname -m | sed 's/x86_64/x86/; s/aarch64/arm64/')
clang -O2 -g -target bpf -D__TARGET_ARCH_${ARCH} -I. -c sched_lat.bpf.c -o sched_lat.bpf.o
bpftool gen skeleton sched_lat.bpf.o > sched_lat.skel.h
clang -O2 -g sched_lat.c -o sched_lat -lbpf -lelf -lz
sudo ./sched_lat "$(pgrep -f control_node | head -n 1)"
```

Notes: tracepoint argument lists can differ between kernel releases (the `sched_switch` tracepoint gained an argument in newer kernels). Declaring only the leading arguments you use is a common approach, but verify on the target kernel.

#### eBPF Limits and Cautions

- **Verifier constraints**: loops must be provably bounded, stack space is small (512 bytes), and complex string handling is awkward. Complexity moves into user space or into map-based designs.
- **Lost events**: Ring buffers and perf buffers can overflow under bursts, so check drop counters.
- **Overhead is not zero**: Hot hooks (every syscall, every packet, every scheduler switch) at high rates add measurable cost. Filter early, inside the program.
- **Kernel dependence**: Availability of BTF, `fentry`, ring buffers, and helper functions depends on the kernel version and configuration. Embedded robot images with older or stripped kernels may lack some of these.
- **Privilege**: Loading programs is a privileged operation and needs proper policy on production robots.
- **Not a trace format**: eBPF itself does not define a persistent, standardized trace file. Tools choose their own output.

### Perfetto

#### Concept

**Perfetto** is an open-source stack for performance instrumentation and trace analysis, developed with the Android and Chromium projects. It includes a tracing service, data sources, an SDK for application instrumentation, a SQL-based trace processor, and a web UI. Its documentation covers recording on Android and on Linux.

It uses a **service-based architecture**:

| Component | Role |
| --- | --- |
| **Producers** | Processes that supply data through *data sources* (for example, `traced_probes` for ftrace and `/proc` polling, or your application using the SDK) |
| **Service (`traced`)** | Arbitrates configuration, owns the central trace buffers, and multiplexes data |
| **Consumer (`perfetto` CLI, UI, or API)** | Provides a trace configuration, starts and stops recording, and reads out the trace |
| **Trace Processor** | Parses traces into queryable tables (SQL) |
| **UI** | Timeline visualization and SQL query interface running in the browser |

Typical data sources:

| Data source | Content |
| --- | --- |
| `linux.ftrace` | Kernel ftrace events (scheduler, IRQ, frequency, idle states, syscalls, custom events) |
| `linux.process_stats` | Process and thread names and lifecycles, periodic stats |
| `linux.sys_stats` | System-wide memory, CPU, and other counters |
| `linux.perf` | Perf-based CPU sampling with call stacks |
| `track_event` | Application events from the Perfetto SDK (slices, counters, instants, flows) |
| Android-specific sources | Frame timeline, binder, heap profiling, and others |

The Perfetto UI runs entirely in the browser, so trace files opened there are processed locally rather than uploaded. Trace data in other formats, such as Chrome's JSON trace events, can also be loaded.

#### Recording on Linux

Trace configuration is a protobuf message, usually written in text form (`.pbtx`):

```text
# robot_trace.pbtx
buffers {
  size_kb: 131072
  fill_policy: RING_BUFFER
}
data_sources {
  config {
    name: "linux.ftrace"
    ftrace_config {
      ftrace_events: "sched/sched_switch"
      ftrace_events: "sched/sched_wakeup"
      ftrace_events: "sched/sched_waking"
      ftrace_events: "power/cpu_frequency"
      ftrace_events: "power/cpu_idle"
      ftrace_events: "irq/irq_handler_entry"
      ftrace_events: "irq/irq_handler_exit"
    }
  }
}
data_sources {
  config {
    name: "linux.process_stats"
    process_stats_config {
      scan_all_processes_on_start: true
      proc_stats_poll_ms: 1000
    }
  }
}
data_sources {
  config {
    name: "track_event"
    track_event_config {
      enabled_categories: "control"
      enabled_categories: "planning"
    }
  }
}
duration_ms: 10000
```

```bash
# Download the self-contained tracing binary (bundles the service and probes; privileged recording)
curl -LO https://get.perfetto.dev/tracebox
chmod +x tracebox
sudo ./tracebox -o robot.perfetto-trace --txt -c robot_trace.pbtx
```

Alternatives: run the `traced` and `traced_probes` daemons and use the `perfetto` client, or record from the UI or the `record_android_trace` script on Android devices. For Arm robot computers, Perfetto documents cross-compiling the binaries for arm64. Exact quickstart steps and binary names vary between Perfetto releases, so check the current documentation.

#### Instrumenting C++ with the Track Event SDK

**Example:**

```cpp
// robot_trace.cpp
#include <perfetto.h>
#include <chrono>
#include <thread>

PERFETTO_DEFINE_CATEGORIES(
    perfetto::Category("control").SetDescription("Control loop"),
    perfetto::Category("planning").SetDescription("Motion planning"));
PERFETTO_TRACK_EVENT_STATIC_STORAGE();

static void read_sensors()    { TRACE_EVENT("control", "read_sensors");    /* ... */ }
static void plan_motion()     { TRACE_EVENT("planning", "plan_motion");    /* ... */ }
static void write_actuators() { TRACE_EVENT("control", "write_actuators"); /* ... */ }

int main() {
  perfetto::TracingInitArgs args;
  args.backends = perfetto::kSystemBackend;     // connect to the system tracing service
  perfetto::Tracing::Initialize(args);
  perfetto::TrackEvent::Register();

  using clock = std::chrono::steady_clock;
  auto next = clock::now();
  for (uint64_t i = 0; i < 5000; ++i) {
    {
      TRACE_EVENT("control", "cycle", "cycle_id", i);   // slice with an argument
      read_sensors();
      plan_motion();
      write_actuators();
    }
    TRACE_COUNTER("control", perfetto::CounterTrack("queue_depth"), i % 8);
    next += std::chrono::milliseconds(1);
    if (clock::now() > next) {
      TRACE_EVENT_INSTANT("control", "deadline_miss");  // marker on the timeline
    }
    std::this_thread::sleep_until(next);
  }
  perfetto::Tracing::Shutdown();
  return 0;
}
```

SDK linking details (amalgamated `perfetto.h`/`perfetto.cc` source files or a CMake integration) are described in the Perfetto documentation, and macro signatures evolve between releases. An in-process backend, where the application hosts its own tracing session, is also available.

Compared with LTTng-UST tracepoints, Track Event is slice-oriented. Nested scopes become a visual hierarchy in the UI automatically, and categories can be enabled at run time through the trace config.

#### Analyzing with SQL

The Trace Processor loads a trace into tables. Perfetto provides a SQL interface in addition to visualization. In the UI, the Query (SQL) page lets you run queries directly.

```sql
-- Ten slowest control cycles (durations in nanoseconds in the trace)
SELECT ts, dur / 1e3 AS dur_us
FROM slice
WHERE name = 'cycle'
ORDER BY dur DESC
LIMIT 10;

-- Deadline misses against a 1 ms budget
SELECT COUNT(*) AS misses
FROM slice
WHERE name = 'cycle' AND dur > 1000000;

-- How long did the control thread sit runnable before getting a CPU?
-- (needs scheduler events in the trace; state names vary by version)
SELECT t.name, COUNT(*) AS n, MAX(ts.dur) / 1e3 AS max_runnable_us
FROM thread_state AS ts
JOIN thread AS t USING (utid)
WHERE ts.state = 'R' AND t.name = 'control'
GROUP BY t.name;
```

Python access for scripting and CI:

```python
from perfetto.trace_processor import TraceProcessor

tp = TraceProcessor(trace="robot.perfetto-trace")
rows = tp.query("SELECT dur FROM slice WHERE name = 'cycle'").as_pandas_dataframe()
print("p99 cycle (us):", rows["dur"].quantile(0.99) / 1e3)
print("misses:", int((rows["dur"] > 1_000_000).sum()))
```

Table and column names and Python module layout are version-dependent. Check the Trace Processor reference for your release.

#### Importing Other Data into Perfetto

Because Perfetto can load the Chrome JSON trace event format, custom tools can produce traces from any source (ROS 2 bag timestamps, CAN logs, converted LTTng/CTF callbacks) and get the same timeline and SQL analysis:

```json
{"traceEvents": [
  {"name": "control_cycle", "ph": "X", "ts": 1000.0, "dur": 200.0, "pid": 1, "tid": 1},
  {"name": "control_cycle", "ph": "X", "ts": 2000.0, "dur": 250.0, "pid": 1, "tid": 1}
]}
```

Here `ph: "X"` marks a complete event, and `ts` and `dur` are in microseconds. Supported formats and importer behavior change between releases.

### Choosing and Combining the Tools

| Criterion | LTTng | eBPF (bpftrace, BCC, libbpf) | Perfetto |
| --- | --- | --- | --- |
| Main strength | Complete, ordered event streams from kernel and user space with low overhead | In-kernel filtering and aggregation, dynamic probes, programmable logic | Rich timeline UI, SQL analysis, multiple data sources in one trace |
| Typical data volume | High (everything you enable is stored) | Low (compute summaries or only outliers) | Moderate to high (configurable buffers) |
| Instrumenting your own code | Static tracepoints (`liblttng-ust`) | Uprobes or USDT, no code changes needed | Track Event SDK macros |
| Kernel visibility | Kernel tracer modules, tracepoints, kprobes | Tracepoints, kprobes, fentry, perf events | ftrace events via `traced_probes`, perf sampling |
| Persistent trace format | CTF | Tool-defined | Protobuf `.perfetto-trace` |
| Offline tooling | Babeltrace 2, Trace Compass, Python | Tool-defined scripts | UI, Trace Processor SQL, Python API |
| ROS 2 integration | `ros2_tracing` (native) | Ad hoc, probes on middleware functions | Via conversion or SDK in application code |
| Setup friction | Kernel modules for kernel tracing; session daemons | Kernel features, privileges, BTF | Service binaries or `tracebox`; protobuf config |
| Weak spots | No in-kernel aggregation; large traces need post-processing | Verifier limits, kernel-version dependence, dropped events under bursts | Linux ecosystem less extensive than Android's [Inference]; configuration complexity |

A workable layered strategy:

1. **Always-on, low-cost tracing**: LTTng-UST tracepoints (or `ros2_tracing`) in a flight-recorder session, plus a handful of kernel scheduler events.
2. **Targeted investigation**: eBPF scripts to answer a specific question (who delays the control thread, which syscall blocks) without recording everything.
3. **Visual and relational analysis**: Convert or record into Perfetto when the timeline across threads, CPUs, and processes needs interactive exploration, or when SQL queries over many traces are needed.

```mermaid
flowchart TD
    A["Symptom: occasional control deadline miss"] --> B{"Reproducible on demand?"}
    B -- "No" --> C["Flight-recorder session: LTTng-UST app events + sched events, overwrite buffers"]
    C --> D["Watchdog detects overrun: snapshot record"]
    B -- "Yes" --> E["Targeted eBPF: run-queue latency histogram, off-CPU time, uprobe latency"]
    D --> F["Pair begin/end events, find outlier cycle"]
    E --> F
    F --> G{"What explains the outlier?"}
    G -- "Waited to be scheduled" --> H["Check priorities, CPU isolation, IRQs, competing tasks"]
    G -- "Blocked on lock or I/O" --> I["Off-CPU analysis, lock tracing, syscall latency"]
    G -- "Ran longer than usual" --> J["Sampling profile of that code path, input-dependent cost"]
    H --> K["Fix, re-trace, add regression check on tail latency"]
    I --> K
    J --> K
```

### Robotics-Specific Practice

#### Where to Place Application Tracepoints

| Location | Event pair or payload | Why |
| --- | --- | --- |
| Control cycle boundaries | begin/end with cycle ID and measured busy time | Deadline analysis |
| Sensor driver read | timestamp of hardware sample, sequence number | Sensing-to-processing latency |
| Message publish and receive | message ID or sequence, topic, size | Transport and queueing delay |
| Callback entry and exit | callback identity, thread | Executor behavior and callback duration |
| Mode and state transitions | old and new state | Align behavior changes with timing anomalies |
| Fault and watchdog events | error code | Snapshot triggers and correlation |

Include a stable identifier (sequence number, cycle ID, message ID) in the payload so events from different components can be joined into per-message or per-cycle chains.

#### Real-Time Considerations

- Prefer **static, pre-compiled tracepoints** in real-time threads. Their cost when disabled is very small, and their cost when enabled is bounded and lock-free in LTTng-UST's design.
- Avoid dynamic string formatting or allocation on the tracing path. Record fixed-size integers and pointers.
- Keep **consumer daemons** (LTTng consumerd, Perfetto service, eBPF user-space agents) on non-isolated cores so they do not preempt control threads.
- Size buffers so the consumer can drain faster than events arrive ($R$ below consumer throughput), and monitor lost-event counters.
- Treat **trace-induced jitter** as a measurement hazard. Enable only the necessary events during timing-critical experiments, and compare latency with tracing on and off.
- On PREEMPT_RT kernels, check the documentation for tracer and eBPF behavior on your kernel version, because some hooks and helper functions interact with real-time constraints [Unverified: details vary by kernel version].

#### Multi-Machine and Multi-Process Systems

- Use one session per host, and align time through PTP/NTP-synchronized clocks. Quantify residual offset before drawing conclusions about cross-host ordering.
- Use message IDs to correlate publisher-side and subscriber-side events, since ROS 2 tracing records pointers and identifiers that allow tracking a message through the stack.
- Stream traces to a collection host with `lttng-relayd` rather than writing to the robot's storage during experiments that are sensitive to disk I/O.

#### CI and Regression Use

- Run a scripted scenario, collect a trace, compute tail-latency percentiles and miss counts, and fail the build when a threshold is crossed.
- Store reduced traces of past incidents as regression fixtures, and use the same analysis script on each.
- Report tail percentiles and miss counts, not only means, because deadline behavior is governed by the tail.

### Common Pitfalls

- **Enabling everything**: Tracing all syscalls and scheduler events on a busy multi-core robot produces enormous volume and can perturb the system.
- **Lost events unnoticed**: Check discard and overwrite counters. A trace with silent drops can lead to wrong causal conclusions.
- **Clock confusion**: Mixing traces from different clock sources or hosts without a correction yields false orderings.
- **Observer effect**: Tracing changes timing. Validate by comparing results across different tracing configurations.
- **Pointer-identity assumptions**: Callback and message identifiers based on addresses can be reused after objects are freed. Use unique IDs where correctness depends on it.
- **kprobe fragility**: A probe on an internal kernel function may stop working after a kernel update. Prefer tracepoints for lasting monitoring.
- **Binary and symbol mismatch**: uprobes and symbolization need the exact binary and symbols matching what ran.
- **Privilege sprawl**: Granting broad tracing capabilities to production services widens the attack surface. Limit and audit them.
- **Data sensitivity**: Traces can contain process names, arguments, and payload fields. Review before sharing outside the team.
- **Version drift**: Tracepoint formats, LTTng macro prefixes, Perfetto config fields, and BPF helper availability change over time. Pin tool versions per robot image and verify after upgrades.

### Best Practices Checklist

- Define the question first (latency, ordering, blocking, throughput) and choose the lightest tool that answers it.
- Use static tracepoints for application-level semantics, and kernel tracepoints for scheduling and IRQ context.
- Give every event stream a correlation ID (cycle, message, or request).
- Run a flight-recorder session on field robots, and trigger a snapshot from the health monitor.
- Use eBPF for in-kernel aggregation (histograms, outlier filters) when raw event streams would be too large.
- Convert or record into Perfetto for interactive timeline exploration and SQL queries across traces.
- Record tool versions, kernel version, CPU model, isolation settings, and scheduler policy alongside each trace.
- Track dropped-event counters and verify buffer sizing with $T_{buf} = B/R$.
- Compile tracing out or disable it by default in shipping builds where policy requires, and enable it by configuration.
- Automate analysis scripts so each trace produces the same reproducible summary.

**Key Points**

- Tracing records ordered, timestamped events, which makes it the tool for latency, causality, and rare-outlier analysis that sampling profilers and metrics cannot explain.
- LTTng offers low-overhead kernel and user-space tracing with per-CPU ring buffers, CTF output, and flight-recorder snapshots. `ros2_tracing` builds on it to trace ROS 2 callbacks and messages.
- eBPF runs verified programs inside the kernel, enabling filtering and aggregation at the source (histograms, outlier-only events) and dynamic instrumentation through kprobes, uprobes, and tracepoints. It depends on kernel features, BTF for CO-RE portability, and privileges.
- Perfetto combines multiple data sources and an application SDK into protobuf traces, with a browser-based UI and SQL analysis through the Trace Processor.
- Overhead scales as $\eta = \sum_i f_i c_i$ and data volume as $R = \sum_i f_i s_i$, so enable events selectively and size buffers for $T_{buf} = B/R$.
- Real-time suitability depends on static tracepoints, fixed-size payloads, buffer sizing, and keeping consumers off isolated control cores.
- A layered approach works best: always-on low-cost recording, targeted eBPF investigation, and Perfetto for visual and relational analysis.

**Conclusion**

LTTng, eBPF, and Perfetto occupy different points in the tracing design space. LTTng provides dependable, ordered capture of kernel and application events and integrates directly with ROS 2 through `ros2_tracing`. eBPF moves computation into the kernel, so you can ask precise questions about scheduling, blocking, and function latency while emitting only the answer. Perfetto turns heterogeneous traces into a single explorable timeline with SQL analysis. In robotics, the combination answers the question that matters for real-time behavior: not just where time goes on average, but exactly what happened in the one cycle that missed its deadline. Tracer options, tracepoint definitions, macro names, and configuration formats vary by version and platform, so validate every command against the documentation for the versions deployed on your robot.

**Related Topics**

- ftrace, `trace-cmd`, and tracefs for built-in kernel tracing
- `perf` sampling, `perf sched`, and `perf trace` for scheduler and syscall analysis
- ROS 2 executor internals and callback-group scheduling analysis
- Real-time Linux tuning: PREEMPT_RT, CPU isolation, IRQ affinity, `cyclictest`
- Critical-path and message-flow analysis in distributed ROS 2 systems
- USDT probes and static instrumentation of middleware (DDS implementations)
- Trace Compass views for control flow, resources, and critical path
- OpenTelemetry and distributed tracing for fleet and cloud back ends
- CPU profiling and flamegraphs for aggregate cost attribution
- Hardware trace (ARM CoreSight, Intel Processor Trace) for instruction-level traces
- Time synchronization (PTP, `chrony`) for multi-host trace correlation
- Continuous performance regression testing using trace-derived metrics
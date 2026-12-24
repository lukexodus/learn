## CPU Profiling and Flamegraphs (perf, VTune, Tracy)


### Overview

**CPU profiling** measures where a program spends processor time, so optimization effort goes to measured bottlenecks and not to guesses. A **flamegraph** is a compact visualization of many sampled call stacks. It shows which code paths consume the most CPU time.

This topic covers three complementary tools:

| Tool | Type | Primary strength | Typical platform |
| --- | --- | --- | --- |
| **perf** (`perf_events`) | Statistical sampling profiler and counter reader built into Linux | Low-overhead, whole-system, kernel and user visibility, runs on x86 and ARM | Linux (x86-64, AArch64, RISC-V, others) |
| **Intel VTune Profiler** | Sampling and hardware-event profiler with a GUI and CLI | Microarchitecture analysis (top-down, cache and memory behavior), threading analysis | Intel x86 systems (Linux, Windows) |
| **Tracy** | Hybrid instrumentation, sampling, and frame profiler with a real-time GUI | Per-frame and per-zone timing, spikes, locks, GPU zones, live inspection | Cross-platform C/C++ (also bindings for other languages) |

In robotics and automation, performance problems are usually *timing* problems: a 1 kHz control loop that sometimes takes 1.4 ms, a perception pipeline that cannot sustain 30 fps on an embedded board, or a planner that stalls the executor. The tools above answer different parts of that question: aggregate cost (perf and flamegraphs), per-instruction efficiency (VTune and counters), and per-cycle timeline behavior (Tracy).

### Profiling Fundamentals

#### Measurement Strategies

| Strategy | How it works | Overhead | Blind spots |
| --- | --- | --- | --- |
| **Sampling** | Interrupts the program periodically (timer or hardware counter overflow) and records the instruction pointer and call stack | Low, tunable via sample rate | Short events between samples; rare spikes; exact call counts |
| **Instrumentation** | Code (manual markers or compiler-inserted hooks) records entry and exit events | Per-event cost, can perturb tiny functions | Only what you instrument (unless compiler-inserted) |
| **Tracing** | Records a timeline of events (scheduler, syscalls, function boundaries) | Moderate to high depending on event volume | Needs a way to analyze large traces |
| **Counting** | Hardware counters accumulate totals (instructions, cycles, cache misses) | Very low | No attribution to code unless combined with sampling |

#### Self Time and Inclusive Time

- **Self (exclusive) time**: samples where the function itself was the top stack frame.
- **Inclusive (total, children) time**: samples where the function appears anywhere on the stack, counted once per sample even if recursive.

A function with large inclusive time but near-zero self time is a *caller* of the real hotspot. A function with high self time is a place where the CPU executes its own instructions (or stalls on its own memory accesses).

#### Statistical Reliability of Sampling

With $n$ samples and a true time fraction $p$ for a function, the standard error of the estimated fraction is approximately

$$\sigma_p = \sqrt{\frac{p(1-p)}{n}}$$

and an approximate 95% confidence half-width is $1.96\,\sigma_p$. For example, with $n = 10{,}000$ samples and $p = 0.05$:

$$\sigma_p = \sqrt{\frac{0.05 \times 0.95}{10000}} \approx 0.0022, \qquad 1.96\,\sigma_p \approx 0.0043$$

So a measured 5% share is about 5% ± 0.43 percentage points. This assumes independent samples. Periodic behavior locked to the sampling period can bias results, which is why sampling rates such as 997 Hz or 99 Hz (not 1000 Hz or 100 Hz) are commonly chosen.

The expected number of samples for a fully busy single thread is

$$n \approx f \cdot T$$

where $f$ is the sampling frequency and $T$ is the duration. At $f = 997$ Hz and $T = 10$ s, $n \approx 9970$.

#### Amdahl's Law for Prioritizing Work

If a function accounts for fraction $p$ of runtime and you speed it up by factor $s$, the overall speedup is

$$S = \frac{1}{(1-p) + \dfrac{p}{s}}$$

Example: $p = 0.6$ and $s = 4$ gives $S = \dfrac{1}{0.4 + 0.15} \approx 1.82$. Even an infinite speedup of that function caps out at $1/(1-p) = 2.5$. Profiling tells you $p$.

#### Real-Time Budgets

For a periodic task with period $T$ and worst-case execution time $C$, utilization is

$$U = \frac{C}{T}$$

A 1 kHz loop has $T = 1$ ms. Average cost matters for CPU load, but **worst-case** and **tail** latency decide deadline misses. Aggregate sampling profilers describe averages well and rare outliers poorly. Use timeline tools (Tracy, scheduler tracing) when the question is "why did cycle N take too long".

### Preparing Software for Profiling

#### Build Configuration

| Setting | Recommendation | Reason |
| --- | --- | --- |
| Optimization | Profile the optimized build (`-O2` or `-O3`, or CMake `RelWithDebInfo`) | Debug builds have different hotspots |
| Debug symbols | `-g` (or `-g1` for line tables only) | Function names, source lines, inlined frames |
| Frame pointers | `-fno-omit-frame-pointer` | Cheap, reliable stack unwinding for `perf --call-graph fp` |
| Stripping | Keep unstripped binaries or separate debug files matched by build ID | Symbolization |
| Link-time optimization and inlining | Be aware that inlining merges frames | Hotspot appears in the caller |

Colcon example for a ROS 2 workspace:

```bash
colcon build --cmake-args \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_CXX_FLAGS="-fno-omit-frame-pointer"
```

Some Linux distributions build system libraries with frame pointers by default in recent releases, while others do not. Behavior is distribution- and version-dependent, so check that system library frames unwind correctly in your environment.

#### Call Graph Collection Methods

| Method | `perf record` option | Pros | Cons |
| --- | --- | --- | --- |
| Frame pointer | `--call-graph fp` (or `-g`) | Lowest overhead, small data | Requires frame pointers in all code on the path |
| DWARF unwinding | `--call-graph dwarf[,size]` | Works without frame pointers | Copies stack bytes per sample, large files, higher overhead, depth limited by size |
| Last Branch Record | `--call-graph lbr` | Low overhead, no frame pointers needed | Intel CPUs only, limited depth, approximates the stack |

#### System Settings

```bash
# Allow non-root user-space profiling (value semantics depend on kernel; lower is more permissive)
sudo sysctl kernel.perf_event_paranoid=1
# Allow resolving kernel symbols for non-root users
sudo sysctl kernel.kptr_restrict=0
# Reduce noise during measurement (example: pin governor to performance)
sudo cpupower frequency-set -g performance
```

Containers need extra permissions because the default seccomp profile blocks the `perf_event_open` syscall. Options include `--cap-add=SYS_ADMIN` or `--cap-add=PERFMON` (kernel 5.8+, runtime support varies) with a relaxed seccomp profile. Treat these as privileged operations on development machines, not as production defaults.

### Linux perf

#### How perf Works

`perf` is the user-space front end to the kernel `perf_events` subsystem. It programs the CPU's performance monitoring unit (PMU) to count hardware events (cycles, instructions, branch misses, cache misses) or to raise an interrupt every $N$ events. At each interrupt, the kernel records the instruction pointer, process and thread IDs, and optionally the call chain. It also supports software events (`cpu-clock`, `context-switches`, `page-faults`) and tracepoints. Where hardware counters are unavailable (many virtual machines), `perf` falls back to `cpu-clock` sampling.

Available events, supported counters, and metrics vary by CPU model, kernel version, and `perf` version. Use `perf list` on the target machine.

#### Essential Commands

```bash
# 1) Count: quick health check of a run
perf stat -e cycles,instructions,branches,branch-misses,cache-references,cache-misses ./app

# 2) Sample with call stacks (frame pointers), 997 Hz, until the program exits
perf record -F 997 -g -o perf.data -- ./app

# 3) Attach to a running process for 30 seconds
perf record -F 997 -g -p "$(pgrep -f my_node)" -o perf.data -- sleep 30

# 4) System-wide on specific CPUs
sudo perf record -F 997 -a -g -C 2,3 -o perf.data -- sleep 20

# 5) Choose a call graph mode explicitly
perf record -F 997 --call-graph dwarf,16384 -- ./app

# 6) Text report (self time, no children aggregation)
perf report --stdio --no-children -i perf.data | head -60

# 7) Inclusive view and sorting
perf report --stdio --children --sort comm,dso,symbol

# 8) Live view
sudo perf top -g

# 9) Source/assembly attribution for one symbol
perf annotate --stdio -i perf.data -s matmul

# 10) Compare two recordings
perf diff perf.data.old perf.data

# 11) Package symbols for analysis on another machine
perf archive perf.data
```

#### Worked Example: A Control Step with a Hidden Cost

The demo mimics a control step: a dense matrix product (stand-in for a Jacobian computation) plus per-cycle string formatting (a common logging anti-pattern in hot loops). `noinline` keeps the frames visible for the demonstration.

**Example:**

```cpp
// profile_demo.cpp
#include <chrono>
#include <cmath>
#include <cstdio>
#include <sstream>
#include <string>
#include <vector>

constexpr int N = 96;

[[gnu::noinline]] static void matmul(const std::vector<double>& a,
                                     const std::vector<double>& b,
                                     std::vector<double>& c) {
  for (int i = 0; i < N; ++i)
    for (int j = 0; j < N; ++j) {
      double s = 0.0;
      for (int k = 0; k < N; ++k)
        s += a[i * N + k] * b[k * N + j];   // strided access on b: cache-unfriendly
      c[i * N + j] = s;
    }
}

[[gnu::noinline]] static std::string format_state(const std::vector<double>& c) {
  std::ostringstream os;
  for (int i = 0; i < 64; ++i) os << c[i] << ',';
  return os.str();
}

[[gnu::noinline]] static void control_step(const std::vector<double>& a,
                                           const std::vector<double>& b,
                                           std::vector<double>& c,
                                           double& sink) {
  matmul(a, b, c);
  std::string s = format_state(c);          // formatting inside the hot loop
  sink += static_cast<double>(s.size());
}

int main() {
  std::vector<double> a(N * N), b(N * N), c(N * N);
  for (int i = 0; i < N * N; ++i) { a[i] = std::sin(i); b[i] = std::cos(i); }
  double sink = 0.0;

  auto t0 = std::chrono::steady_clock::now();
  for (int iter = 0; iter < 2000; ++iter) control_step(a, b, c, sink);
  auto t1 = std::chrono::steady_clock::now();

  double ms = std::chrono::duration<double, std::milli>(t1 - t0).count();
  std::printf("total %.1f ms, mean %.3f ms/step (sink=%.0f)\n", ms, ms / 2000, sink);
  return 0;
}
```

Build, record, and report:

```bash
g++ -O2 -g -fno-omit-frame-pointer profile_demo.cpp -o profile_demo
perf record -F 997 -g -o perf.data -- ./profile_demo
perf report --stdio --no-children -i perf.data | head -30
```

**Output:** (illustrative; percentages, names, and layout will differ by machine, compiler, and `perf` version)

```text
total 1750.2 ms, mean 0.875 ms/step (sink=...)

# Overhead  Command       Shared Object      Symbol
# ........  ............  .................  ..........................
    78.4%   profile_demo  profile_demo       [.] matmul
    11.9%   profile_demo  libstdc++.so.6     [.] std::ostream::_M_insert<double>
     3.8%   profile_demo  libc.so.6          [.] __printf_fp_l
     ...
```

Reading the result: `matmul` dominates self time, so loop restructuring (transposing `b`, blocking, or using a BLAS or Eigen routine) is the first target. The formatting calls are a smaller but real cost. In a 1 kHz loop, logging at every cycle is also a latency risk, because I/O or allocation behavior can add spikes that averages hide. Moving formatting off the control thread removes that risk regardless of its average cost.

#### Counting Events with perf stat

```bash
perf stat -e cycles,instructions,cache-misses,branch-misses ./profile_demo
```

Instructions per cycle summarizes how efficiently the core was fed:

$$\text{IPC} = \frac{\text{instructions}}{\text{cycles}}$$

Low IPC (well below what the core can sustain) usually indicates stalls from memory access, branch mispredictions, or dependency chains. High IPC with high instruction counts means the algorithm itself does too much work. Absolute IPC thresholds are CPU-specific.

Where supported, top-down metrics split pipeline slots into four categories that sum to 1:

$$\text{Frontend Bound} + \text{Bad Speculation} + \text{Backend Bound} + \text{Retiring} = 1$$

```bash
perf stat -M TopdownL1 ./profile_demo     # availability depends on CPU, kernel, and perf version
```

#### Other Useful perf Subsystems

| Command | Use |
| --- | --- |
| `perf sched record` / `perf sched latency` | Scheduler wake-up latency per task, helpful for real-time jitter |
| `perf trace` | `strace`-like syscall tracing with lower overhead |
| `perf c2c record` / `perf c2c report` | Detect false sharing and cache-line contention between cores |
| `perf mem record` | Sample memory load and store addresses and latencies (hardware-dependent) |
| `perf record -e sched:sched_switch` | Tracepoint-based scheduler analysis |

#### Profiling ROS 2 Nodes

```bash
# Attach to a running node
perf record -F 997 -g -p "$(pgrep -f planner_node)" -o planner.data -- sleep 30

# Or start under perf using the ros2 launch prefix mechanism
ros2 run --prefix 'perf record -F 997 -g -o planner.data' my_pkg planner_node
```

In a launch file:

```python
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package="my_pkg",
            executable="planner_node",
            prefix="perf record -F 997 -g -o /tmp/planner.data",
        ),
    ])
```

Practical points for robot software:

- Middleware threads (DDS receive threads, executor worker threads) appear as separate threads. Use `perf report --sort comm,tid` or sort by thread name to see them.
- Serialization, copying of large messages, and logging often appear above the user's own code. Flamegraphs make this visible.
- For Python nodes, Python 3.12 and later can expose Python frames to `perf` through the `-X perf` interpreter option; older interpreters show only interpreter C frames. Python-specific samplers such as `py-spy` are an alternative.
- On embedded Arm boards, build `perf` matching the target kernel and copy `perf.data` plus symbols (`perf archive`) to a workstation for analysis.

### Flamegraphs

#### What a Flamegraph Shows

A flamegraph aggregates many sampled stacks into a single picture:

- **Y axis**: stack depth. The root (entry point) is at the bottom, and the function executing at sample time is on top.
- **X axis**: *not time*. Identical stack prefixes are merged, and sibling frames are typically sorted alphabetically.
- **Width**: proportion of samples containing that frame (inclusive time). A wide box means a large share of samples.
- **Plateaus**: wide boxes with no wide children on top indicate high **self time**, usually the best optimization targets.
- **Color**: usually arbitrary (often by hashing the name) unless a palette encodes a meaning such as language or kernel versus user.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-labelledby="fg-title">
<title id="fg-title">Flamegraph Anatomy (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Flamegraph Anatomy (svg_diagram)</text>
<rect x="80" y="250" width="600" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="380" y="273" text-anchor="middle" font-size="13" fill="currentColor">main (100%)</text>
<rect x="80" y="210" width="570" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="365" y="233" text-anchor="middle" font-size="13" fill="currentColor">control_loop (95%)</text>
<rect x="650" y="210" width="30" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="665" y="233" text-anchor="middle" font-size="9" fill="currentColor">idle</text>
<rect x="80" y="170" width="510" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="335" y="193" text-anchor="middle" font-size="13" fill="currentColor">compute_jacobian (85%)</text>
<rect x="590" y="170" width="60" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="620" y="193" text-anchor="middle" font-size="11" fill="currentColor">publish</text>
<rect x="80" y="130" width="360" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="260" y="153" text-anchor="middle" font-size="13" fill="currentColor">matmul (60% self)</text>
<rect x="440" y="130" width="150" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="515" y="153" text-anchor="middle" font-size="13" fill="currentColor">invert (25%)</text>
<text x="380" y="316" text-anchor="middle" font-size="12" fill="currentColor">X axis: share of samples (not chronological). Y axis: call depth.</text>
<text x="70" y="148" text-anchor="end" font-size="11" fill="currentColor">leaf</text>
<text x="70" y="268" text-anchor="end" font-size="11" fill="currentColor">root</text>
<path d="M 30 262 V 140" fill="none" stroke="currentColor" stroke-width="1.2" />
<path d="M 24 150 L 30 138 L 36 150" fill="none" stroke="currentColor" stroke-width="1.2" />
</svg>

#### Generating Flamegraphs

Pipeline using Brendan Gregg's FlameGraph scripts:

```bash
git clone https://github.com/brendangregg/FlameGraph
perf record -F 997 -g -o perf.data -- ./app
perf script -i perf.data \
| ./FlameGraph/stackcollapse-perf.pl \
| ./FlameGraph/flamegraph.pl --title "control loop" > flame.svg
```

Alternatives:

| Tool | Notes |
| --- | --- |
| `inferno` (Rust: `inferno-collapse-perf`, `inferno-flamegraph`) | Faster reimplementation of the scripts |
| `perf script report flamegraph` | Built into newer `perf` versions, produces an HTML report (availability depends on version and installed assets) |
| Hotspot (KDAB) | GUI that reads `perf.data` directly and provides flamegraphs and timelines |
| Firefox Profiler, speedscope | Web viewers that can import `perf script` output or folded stacks |
| `py-spy`, `cargo flamegraph` | Language-specific samplers that emit flamegraphs |

Intermediate formats matter. The **folded stack format** has one line per unique stack, with frames separated by semicolons and a trailing sample count:

```text
main;control_loop;compute_jacobian;matmul 60
main;control_loop;compute_jacobian;invert 25
main;control_loop;publish 10
main;idle 5
```

#### Analyzing Folded Stacks Programmatically

Because the folded format is plain text, it is easy to compute metrics for CI checks or custom reports.

**Example:**

```python
# folded_stats.py : self and inclusive percentages from folded stacks (stdin)
import sys
from collections import defaultdict


def analyze(lines):
    inclusive = defaultdict(int)
    self_time = defaultdict(int)
    total = 0
    for line in lines:
        line = line.strip()
        if not line:
            continue
        stack, _, count = line.rpartition(" ")
        n = int(count)
        frames = stack.split(";")
        total += n
        self_time[frames[-1]] += n
        for fn in set(frames):          # count once per stack, even with recursion
            inclusive[fn] += n
    return total, inclusive, self_time


if __name__ == "__main__":
    total, inclusive, self_time = analyze(sys.stdin)
    print(f"{'function':<20}{'incl%':>8}{'self%':>8}")
    for fn, n in sorted(inclusive.items(), key=lambda kv: (-kv[1], kv[0])):
        print(f"{fn:<20}{100 * n / total:>8.1f}{100 * self_time.get(fn, 0) / total:>8.1f}")
```

```bash
cat > sample.folded << 'EOF'
main;control_loop;compute_jacobian;matmul 60
main;control_loop;compute_jacobian;invert 25
main;control_loop;publish 10
main;idle 5
EOF
python3 folded_stats.py < sample.folded
```

**Output:**

```text
function               incl%   self%
main                   100.0     0.0
control_loop            95.0     0.0
compute_jacobian        85.0     0.0
matmul                  60.0    60.0
invert                  25.0    25.0
publish                 10.0    10.0
idle                     5.0     5.0
```

#### Flamegraph Variants

| Variant | Purpose | How |
| --- | --- | --- |
| **Differential** | Show what changed between two versions (regressions and improvements) | `difffolded.pl before.folded after.folded | flamegraph.pl` colors increases and decreases |
| **Icicle (inverted)** | Root at top, useful for wide shallow stacks | `flamegraph.pl --inverted` |
| **Reversed (merge by leaf)** | Aggregate by the function at the top of the stack, to see total self time of a hot leaf across all callers | `flamegraph.pl --reverse` |
| **Off-CPU** | Time threads spend blocked (locks, I/O, sleeps) rather than running | Needs scheduler-based tracing (`perf sched`, eBPF tools such as `offcputime`) |
| **Memory/allocation** | Attribute allocations to stacks | Allocation profilers (heap profilers, `perf probe` on `malloc`) |

For a CPU-sampling flamegraph, a thread that is blocked does not appear, so a slow system with a mostly empty CPU flamegraph is a sign to look at off-CPU time and scheduling.

#### Flamegraph Pitfalls

- **Missing or broken stacks**: Without frame pointers, stacks may be truncated at the first frame lacking one, producing flat "mystery" graphs. Use DWARF or LBR, or rebuild with frame pointers.
- **Inlining**: Inlined functions vanish unless debug info supports inline frame resolution. Hotspots may seem to belong to the caller.
- **Unresolved symbols**: Hex addresses or `[unknown]` frames indicate missing symbols or mismatched binaries.
- **Misreading X as time**: Left-to-right does not mean earlier-to-later. Use a timeline tool for chronology.
- **Over-trusting small boxes**: With few samples, narrow frames are statistically unreliable (see the confidence interval above).
- **Recursion**: Recursion produces tall stacks. Inclusive time must be counted once per sample.
- **Sampling bias**: Profilers using skid-prone events can attribute samples to instructions slightly after the real cause [Inference: severity depends on event and microarchitecture].

### Intel VTune Profiler

#### Capabilities

VTune combines sampling, hardware event-based analysis, and a GUI (with a `vtune` command-line interface) to analyze CPU, threading, memory, and GPU behavior. Its distinctive value is **microarchitecture analysis** that translates raw counters into diagnosable categories.

Key analysis types (names as used by the `vtune` CLI; availability depends on version, OS, and CPU):

| Analysis | CLI name | Question answered |
| --- | --- | --- |
| Hotspots | `hotspots` | Which functions consume CPU time? (user-mode sampling by default; hardware-based sampling mode available) |
| Microarchitecture Exploration | `uarch-exploration` | Why are those functions slow per instruction? Top-down breakdown, cache and branch behavior |
| Threading | `threading` | Where do threads wait, how well is parallelism used, which locks contend? |
| Memory Access | `memory-access` | Bandwidth, latency, NUMA, and cache-line behavior |
| Performance Snapshot | `performance-snapshot` | Quick high-level health check across several areas |
| GPU Hotspots | `gpu-hotspots` | Which GPU kernels dominate and why |

The VTune documentation describes hotspots as the analysis for finding functions that take the most time. It describes `uarch-exploration` as the successor name of the former general-exploration analysis and recommends it as a starting point for microarchitecture analysis. Hardware event-based hotspots sampling is selected via the `sampling-mode=hw` knob.

#### Command-Line Usage

A hardware event-based hotspots run for an application is started with `vtune -collect hotspots -knob sampling-mode=hw -- <app>`, and an existing process can be targeted with `-target-pid`. System-wide collection alongside a target application is enabled with `-analyze-system`, and a microarchitecture exploration run can include user tasks from the Task API through the `enable-user-tasks` knob. Detailed information on an analysis type and its knobs is available with `vtune -help <action>`. The GUI's "Command Line..." option can generate the equivalent command for a configured analysis. [Intel® VTune™ Profiler +3](https://www.intel.com/content/www/us/en/docs/vtune-profiler/user-guide/2026-1/collect.html)

```bash
# Hotspots with hardware event-based sampling
vtune -collect hotspots -knob sampling-mode=hw -result-dir r_hot -- ./app

# Microarchitecture exploration
vtune -collect uarch-exploration -result-dir r_uarch -- ./app

# Attach to a running process
vtune -collect hotspots -target-pid 1234 -result-dir r_attach

# Reports from the CLI (report names and options vary by version; see `vtune -help report`)
vtune -report summary  -result-dir r_hot
vtune -report hotspots -result-dir r_hot -format csv > hotspots.csv
vtune -report top-down -result-dir r_hot

# Open the result in the GUI
vtune-gui r_hot
```

Hardware event-based collection on Linux typically needs a sampling driver or permissive `perf_event_paranoid` settings. Exact requirements vary by VTune version and kernel.

#### Interpreting Microarchitecture Results

Top-down analysis sorts pipeline slots into the four categories shown earlier. Typical interpretation:

| Dominant category | Meaning | Typical fixes |
| --- | --- | --- |
| **Retiring** | Useful work is being done | Reduce instruction count, vectorize (SIMD), better algorithm |
| **Frontend Bound** | Instruction fetch or decode cannot keep the core busy | Reduce code size and branches, improve code layout, profile-guided optimization |
| **Bad Speculation** | Work discarded after branch mispredicts | Make branches predictable, use branchless forms where profitable |
| **Backend Bound** (memory or core) | Execution waits for data or for functional units | Improve locality (blocking, struct-of-arrays), prefetch, reduce dependencies |

In the earlier `matmul` example, the strided access to `b[k * N + j]` would be expected to show up as Backend Bound/memory-related stalls on typical caches. Transposing `b` or blocking the loops is the usual remedy. Confirm with measurement on your hardware.

#### Marking Regions with the ITT API

VTune's Instrumentation and Tracing Technology (ITT) API lets you annotate tasks and frames so results can be filtered by logical phases:

```cpp
#include <ittnotify.h>

static __itt_domain* domain = __itt_domain_create("robot.control");
static __itt_string_handle* h_plan = __itt_string_handle_create("plan");

void plan_step() {
  __itt_task_begin(domain, __itt_null, __itt_null, h_plan);
  // ... planning work ...
  __itt_task_end(domain);
}
```

#### Platform Notes

- VTune's hardware-event features target Intel CPUs. Embedded Arm boards (common in mobile robots) are generally outside its scope, so use `perf` there [Inference: check current VTune platform support for your target].
- VTune is useful on x86 industrial PCs and development workstations, where its counter-based diagnosis often explains *why* a hotspot is slow.

### Tracy Profiler

#### Concept

Tracy is a real-time, nanosecond-resolution hybrid frame and sampling profiler that targets remote or embedded telemetry for games and other applications. It is an open-source C++ tool combining sampling and code instrumentation. While it can analyze sampled call stacks like statistical profilers such as VTune and perf, its main emphasis is manual markup of source code. It uses a **client-server** architecture: the profiled application (client) streams events over the network to the Tracy profiler UI (server), so the timeline can be viewed live and the capture saved as a `.tracy` file. [gitea.hak8or.com +2](https://gitea.hak8or.com/mirrors/tracy/commit/c168ff6c3c89a26fb237d1ba6ac1059f8a6fda64)

That model suits robotics for these reasons:

- The profiled process can run on a robot or embedded computer while the GUI runs on a workstation.
- Per-cycle visualization shows exactly which cycle was slow and which zone made it slow.
- Frame markers map naturally onto control cycles or perception frames.
- Lock contention and thread timelines make priority inversion and blocking visible.

#### Integration

Add Tracy to a CMake project, pinning the version to match the profiler GUI:

```cmake
include(FetchContent)
FetchContent_Declare(
  tracy
  GIT_REPOSITORY https://github.com/wolfpld/tracy.git
  GIT_TAG        <release-tag>      # pin to the tagged release you also use for the GUI
  GIT_SHALLOW    TRUE
)
FetchContent_MakeAvailable(tracy)

target_link_libraries(control_node PRIVATE Tracy::TracyClient)
```

Tracy is disabled unless profiling is enabled at compile time, and the client and server must use the same Tracy version, with no warning shown if they differ. Build the client with `TRACY_ENABLE` defined (the CMake target exposes an option for this). Ship production builds with it disabled so zones compile to nothing. [hak8or](https://gitea.hak8or.com/mirrors/tracy/commit/2d395d3e72ecef3024eabc684a2534a63d56e1f3)

#### Instrumenting Code

The user-facing interface lives in the `tracy/Tracy.hpp` header. Adding the `ZoneScoped` macro at the start of a scope records that scope's execution time, since a zone represents the lifetime of a special on-stack profiler variable. [hak8or](https://gitea.hak8or.com/mirrors/tracy/commit/2d395d3e72ecef3024eabc684a2534a63d56e1f3)

**Example:**

```cpp
#include <tracy/Tracy.hpp>
#include <chrono>
#include <mutex>
#include <thread>

TracyLockableN(std::mutex, g_state_mutex, "robot state");

void read_sensors()    { ZoneScopedN("read_sensors");    /* ... */ }
void estimate_state()  { ZoneScopedN("estimate_state");
  std::lock_guard<LockableBase(std::mutex)> lock(g_state_mutex);  // lock wait/hold is visible
  /* ... */ }
void plan_motion()     { ZoneScopedN("plan_motion");     /* ... */ }
void write_actuators() { ZoneScopedN("write_actuators"); /* ... */ }

void control_loop(std::atomic<bool>& running) {
  tracy::SetThreadName("control");                  // readable thread name in the GUI
  using clock = std::chrono::steady_clock;
  constexpr auto period = std::chrono::milliseconds(1);
  auto next = clock::now();

  while (running.load()) {
    auto start = clock::now();
    {
      ZoneScopedN("control_cycle");
      read_sensors();
      estimate_state();
      plan_motion();
      write_actuators();
    }
    double cycle_us = std::chrono::duration<double, std::micro>(clock::now() - start).count();
    TracyPlot("cycle_us", cycle_us);                // numeric time series
    FrameMark;                                      // marks the end of one control cycle

    next += period;
    std::this_thread::sleep_until(next);
  }
}
```

Frequently used macros (names as in `Tracy.hpp`; confirm in the manual for your release):

| Macro | Purpose |
| --- | --- |
| `ZoneScoped`, `ZoneScopedN("name")` | Time the enclosing scope, optionally named |
| `ZoneText(txt, len)`, `ZoneValue(v)` | Attach text or a numeric value to the active zone, such as an item count |
| `FrameMark`, `FrameMarkNamed("name")` | Mark frame boundaries (main frame set or named sets) |
| `TracyPlot("name", value)` | Record a numeric series, such as queue depth or cycle time |
| `TracyMessage(txt, len)` | Timeline annotations such as mode changes or faults |
| `TracyLockableN(type, var, "desc")` / `LockableBase(type)` | Instrument mutex wait and hold times |
| `TracyAlloc(ptr, size)` / `TracyFree(ptr)` | Track memory allocations |
| `tracy::SetThreadName("name")` | Name threads |
| `TracyCZone`, `TracyCZoneEnd` | C-language zone macros |

GPU timing is supported for several graphics and compute APIs (for example OpenGL, Vulkan, Direct3D, OpenCL, with Metal in newer versions), which helps correlate CPU zones with GPU work in perception pipelines.

#### Capturing and Viewing

```bash
# Run the GUI (built from the Tracy repository, or from a package matching your client version)
./Tracy-release

# Headless capture on a workstation or CI node, for later viewing
# (<address> is the robot's IP; binary names and flags vary by build and packaging, see --help)
./capture-release -a <address> -o run01.tracy
```

A command-line capture tool, `capture-release`, can save a trace to an output file as an alternative to the GUI. [tenstorrent](https://docs.tenstorrent.com/tt-metal/latest/tt-metalium/tools/tracy_profiler.html)

Capture data can be reopened later, so the GUI does not need to be connected during the run.

#### Sampling and "Ghost Zones"

When automated sampling data is available, the GUI can switch zone display between instrumented zones and "ghost" zones, the latter derived from sampled call stacks rather than manual markers. This combination lets you instrument the major phases by hand and then rely on sampling to explain what happens *inside* an instrumented zone without adding more macros. On Linux, system-level sampling and context-switch data generally need adequate privileges (`perf_event` access or root). Some features depend on configuration defines such as options that disable sampling or enable on-demand profiling [verify against the manual for your release]. [hak8or](https://gitea.hak8or.com/mirrors/tracy/commit/c168ff6c3c89a26fb237d1ba6ac1059f8a6fda64)

#### What Tracy Reveals That Aggregates Hide

- A **single slow cycle** among thousands, with the zone that caused it.
- **Jitter patterns**: periodic spikes that line up with garbage collection, logging flushes, or another thread's work.
- **Lock convoys**: one thread holding a mutex across work that other threads need.
- **Thread migration and preemption**: a control thread losing its core to other tasks (with context-switch data).
- **Allocation patterns**: unexpected `malloc` in a real-time path.

#### Overhead

Instrumentation overhead is per zone, and the per-zone cost is small, but non-zero. Measure it on your hardware with and without `TRACY_ENABLE`, and avoid zones around functions that execute in tens of nanoseconds in the tightest loops. Network streaming of events consumes bandwidth and some CPU in a client thread [Inference: heavy zone rates on a constrained embedded link can drop or delay data].

### Choosing and Combining Tools

| Question | Best first tool | Follow-up |
| --- | --- | --- |
| Where is CPU time going overall? | `perf record` plus flamegraph | VTune hotspots for GUI drill-down |
| Why is this function slow per instruction? | `perf stat` and VTune `uarch-exploration` | `perf annotate`, source changes |
| Which cycle missed its deadline, and why? | Tracy with `FrameMark` per cycle | `perf sched`, ftrace, scheduler tracing |
| Are threads blocking each other? | Tracy lockable zones, VTune `threading` | `perf c2c` for false sharing |
| What changed after my commit? | Differential flamegraph | CI check on folded-stack percentages and `perf stat` counters |
| Profiling on an Arm robot computer | `perf` and Tracy | Offline analysis on a workstation |

```mermaid
flowchart TD
    A["Performance question"] --> B["perf record plus flamegraph for a first look"]
    B --> C{"Clear hot function?"}
    C -- "Yes, but why slow per instruction?" --> D["perf stat and VTune uarch-exploration: IPC, top-down, cache misses"]
    C -- "No, time is spread out or spiky" --> E{"Deadline misses or jitter?"}
    E -- "Yes" --> F["Tracy zones with FrameMark per cycle; perf sched; ftrace"]
    E -- "No" --> G["Inspect threading and locks: VTune threading, Tracy lock zones"]
    D --> H["Optimize, re-measure, add regression check"]
    F --> H
    G --> H
```

### Robotics-Specific Practice

#### Measure on Target Hardware Under Realistic Load

- Profile on the same CPU architecture, kernel, governor settings, and middleware configuration as deployment. Cache sizes, clock frequency, and core topology change hotspots.
- Run with real sensor streams or recorded data replayed at real rate, because idle systems hide contention.
- Warm up before measuring. First iterations include page faults, cache warm-up, and lazy initialization.
- Repeat runs and compare distributions, not a single run.

#### Keep the Profiler from Disturbing the Robot

- Choose moderate sampling frequencies (about 99 to 997 Hz for general analysis) and increase only when needed.
- Avoid DWARF unwinding on the real-time thread during safety-relevant operation, since it copies stack bytes at each sample.
- Write profile data to fast storage or memory-backed storage, not the disk the robot logs to.
- Consider running the profiler's own threads on non-isolated cores when the control thread is pinned to isolated cores.
- Never profile a robot in a way that could cause unsafe motion if the control loop slows down. Use stands, simulation, or safe modes.

#### Tail Latency Matters

For periodic control tasks, record a histogram or percentiles of cycle time. If cycle times are $x_1,\dots,x_m$ and the deadline is $D$, the deadline miss rate is

$$r_{miss} = \frac{|\{i : x_i > D\}|}{m}$$

Instrument loops to log the cycle time series (for example with `TracyPlot` or a lock-free ring buffer), then use timeline traces to explain outliers.

#### Typical Robotics Hotspots

| Area | Common findings | Typical remedies |
| --- | --- | --- |
| Message passing | Serialization, copies, large-message transport | Zero-copy or loaned messages, compression, topic design |
| Perception | Image conversion, point-cloud filtering, memory bandwidth | SIMD, GPU offload, avoid color-format round trips |
| Kinematics and dynamics | Dense linear algebra, dynamic allocation in Eigen expressions | Fixed-size matrices, preallocated workspaces, BLAS |
| Planning | Collision checking, nearest-neighbor queries | Spatial indexing, caching, early termination |
| Logging | Formatting and I/O inside loops | Asynchronous loggers, throttled logs |
| Synchronization | Mutex hold time across callbacks | Lock-free structures, double buffering, narrower critical sections |

#### Regression Control in CI

Use stable, low-noise metrics:

```bash
# Instruction count is much less sensitive to machine noise than wall-clock time
perf stat -x, -e instructions:u -- ./benchmark_planner 2> stat.csv

# Collect folded stacks from a benchmark and compare against a stored baseline
perf record -F 997 -g -o ci.data -- ./benchmark_planner
perf script -i ci.data | stackcollapse-perf.pl > current.folded
python3 compare_folded.py baseline.folded current.folded --max-regression 10
```

Wall-clock thresholds on shared CI machines are noisy, so prefer repeated runs with robust statistics (median, or a bootstrap confidence interval) and counters such as instruction counts. Counter availability on virtualized CI runners varies.

### Common Pitfalls

- **Profiling the wrong build**: Debug builds shift hotspots, and heavily stripped builds lose symbols.
- **Optimizing the leaf without checking callers**: A cheap function called millions of times may need an algorithmic change in the caller.
- **Ignoring idle and blocked time**: CPU profiles show only running time. Latency problems may be off-CPU.
- **Version mismatch in Tracy**: Different client and server versions can produce errors or corrupted views without clear warnings.
- **Treating one run as truth**: Thermal throttling, frequency scaling, and background processes change results.
- **Mismatched binaries and symbols**: Collecting on a robot and analyzing on a workstation requires identical binaries or archived symbols.
- **Profiling in a VM or container without counter access**: Results may silently fall back to coarse software clocks.
- **Over-instrumentation**: Too many tiny Tracy zones distort the thing being measured.
- **Premature micro-optimization**: Check the share of total time (Amdahl) before investing effort.

### Best Practices Checklist

- Build with optimization, symbols, and frame pointers, and archive debug files per build ID.
- Start with `perf stat` and a flamegraph before choosing an optimization target.
- Use a sampling frequency off round numbers (for example 997 Hz) and collect enough samples for stable estimates.
- Pair a hotspot with a hypothesis (memory-bound, branch-bound, lock-bound) and verify with counters before changing code.
- Mark periodic work with Tracy frames, and plot cycle time and queue depths.
- Keep profiling hooks (ITT, Tracy) compiled out of production builds unless explicitly enabled.
- Record the environment alongside results (CPU model, kernel, governor, commit hash, compiler flags).
- Re-measure after each change, and keep a before/after flamegraph pair in the change record.
- Automate regression detection with counters and folded-stack comparisons.

**Key Points**

- Sampling profilers (`perf`, VTune hotspots) estimate where time goes with low overhead, and their accuracy follows $\sigma_p = \sqrt{p(1-p)/n}$ for $n$ samples.
- Flamegraphs aggregate sampled stacks, with width showing the proportion of samples and the X axis not representing time; wide plateaus with little above them indicate high self time.
- Reliable stacks depend on build and runtime choices: frame pointers, DWARF, or LBR, plus matched debug symbols.
- `perf` is the portable baseline (including Arm robot computers), and VTune adds top-down microarchitecture diagnosis on Intel CPUs.
- Tracy adds a live, per-frame timeline with manual zones, lock and thread visibility, and optional sampling, which makes it the right tool for deadline misses and jitter.
- CPU profiles hide off-CPU time, so latency problems need scheduler or timeline tools in addition.
- In robotics, profile on target hardware under realistic load, examine tail latency, and automate regression checks with stable metrics such as instruction counts.

**Conclusion**

CPU profiling turns performance work from intuition into measurement. A practical robotics workflow starts with `perf stat` and a flamegraph to locate the dominant costs, uses VTune or hardware counters to explain why a hotspot is slow at the instruction level, and uses Tracy's per-cycle timeline to explain latency spikes and contention that averages conceal. Each tool answers a different question, and using them in sequence avoids both wasted optimization and false conclusions. Tool options, event names, counter availability, and defaults vary by CPU, kernel, operating system, and tool version, so validate commands against your environment's documentation.

**Related Topics**

- Scheduler and latency tracing with `ftrace`, `trace-cmd`, and `cyclictest`
- `ros2_tracing` and LTTng for ROS 2 callback and executor analysis
- eBPF-based profiling and off-CPU analysis
- Memory profiling: heap profilers, `valgrind --tool=massif`, AddressSanitizer allocation tracking
- Cache-aware data layout and SIMD vectorization
- Profile-guided optimization (PGO) and link-time optimization
- GPU profiling (Nsight Systems, Nsight Compute) for perception workloads
- Real-time Linux tuning: PREEMPT_RT, CPU isolation, thread affinity
- Benchmarking methodology and statistical analysis of performance data
- Continuous performance regression testing in CI
- Hardware performance counters and the top-down methodology
- Record and replay debugging for reproducing performance anomalies
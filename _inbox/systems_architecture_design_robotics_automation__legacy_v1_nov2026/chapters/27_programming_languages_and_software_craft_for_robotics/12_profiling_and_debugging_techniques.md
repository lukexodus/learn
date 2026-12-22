## Profiling and Debugging Techniques


### Introduction

**Debugging** is the process of locating and correcting the cause of incorrect behavior, and **profiling** is the measurement of where a program spends time, memory, energy, or other resources. In robotics the two disciplines are tightly linked, because many failures are not logical errors but *timing* errors: a control loop that occasionally overruns its deadline, a perception callback that starves a planner, or a message queue that grows until latency becomes unacceptable.

Robotics software is harder to debug than most application code for structural reasons:

- **Physical coupling.** Behavior depends on sensors, actuators, friction, lighting, and network conditions that cannot be fully reproduced on a desk.
- **Concurrency and distribution.** Many processes, threads, and machines exchange messages asynchronously, so failures are often race conditions or ordering problems.
- **Real-time constraints.** Instrumentation itself perturbs timing (the *probe effect*), and a debugger that halts a process can leave an actuator in a dangerous state.
- **Non-determinism.** Sensor noise, scheduling jitter, and wall-clock dependence make bugs intermittent.
- **Heterogeneous stack.** Firmware, C++ control, Python orchestration, GPU kernels, and middleware each need different tools.
- **Limited access.** Deployed robots may have no display, limited storage, and restricted network access.

**Key Points**

- Measure before optimizing. Intuition about hot spots is frequently wrong, and optimizing a non-bottleneck wastes effort.
- Choose the technique to match the symptom: logic bug, crash, hang, slow average throughput, occasional deadline miss, memory growth, or wrong numerical result.
- Prefer tools that minimize perturbation in real-time paths (sampling, tracing with lock-free buffers, hardware counters) over tools that stop execution.
- Reproducibility is the most valuable debugging asset: recorded data, deterministic simulation, and fixed seeds convert intermittent field failures into repeatable tests.
- Tool behavior, flags, and overhead vary by version, kernel, compiler, and hardware, so verify on the target platform. [Unverified] Quoted overhead percentages for any tool are indicative and must be measured.

---

### A Systematic Debugging Process

```mermaid
flowchart TD
    A[Observe symptom] --> B[Reproduce reliably]
    B -->|cannot reproduce| B1[Record more data: logs, bags, traces]
    B1 --> B
    B --> C[Isolate: minimize inputs, components, and scope]
    C --> D[Form hypothesis]
    D --> E[Design experiment: log, probe, breakpoint, test]
    E --> F{Hypothesis confirmed?}
    F -->|no| D
    F -->|yes| G[Fix root cause]
    G --> H[Add regression test]
    H --> I[Verify in simulation, then on hardware]
```

| Step | Practice |
| --- | --- |
| **Observe** | Capture exact symptoms, timestamps, versions, configuration, and environment. "The arm jerks" becomes "joint 3 velocity command spikes to 4x nominal at t=12.3 s after a planner replan." |
| **Reproduce** | Find the smallest recipe that triggers the failure. Replay recorded data when the live trigger is rare. |
| **Isolate** | Bisect over components (disable perception, feed synthetic input), over time (find the first bad sample), and over history (`git bisect`). |
| **Hypothesize** | State a falsifiable claim ("the callback blocks on a mutex held by the logger"), not a vague suspicion. |
| **Experiment** | Change one variable at a time and predict the outcome beforehand. |
| **Fix the cause** | Distinguish the root cause from the point where the symptom becomes visible. |
| **Regression test** | Encode the failing scenario so it cannot silently return. |

**Failure taxonomy and first tools**

| Symptom | Likely class | First tools |
| --- | --- | --- |
| Crash with signal (SIGSEGV, SIGABRT) | Memory error, assertion | Core dump + debugger, AddressSanitizer |
| Hang or freeze | Deadlock, blocked I/O, infinite loop | Thread stack dump, `gdb` attach, lock tracing |
| Wrong numerical output | Logic, units, frame, numerics | Unit tests, visualization, finite-difference checks |
| Slow on average | Algorithmic or I/O cost | Sampling profiler, flame graph |
| Occasional deadline miss | Jitter, priority inversion, page faults | Latency tracing, `cyclictest`, scheduler tracing |
| Growing memory or handles | Leak, unbounded queue | Heap profiler, LeakSanitizer, descriptor counts |
| Behavior differs sim versus real | Timing, calibration, noise, model mismatch | Bag comparison, time-sync audit, sensor validation |
| Works alone, fails integrated | Interface mismatch, resource contention | Message tracing, QoS inspection, CPU/IO monitoring |

---

### Logging and Observability

Logging is usually the first and most universal technique, yet it is easy to do poorly.

| Practice | Rationale |
| --- | --- |
| Use **severity levels** (DEBUG, INFO, WARN, ERROR, FATAL) consistently | Allows filtering without code changes |
| Include **timestamps from a defined clock**, node or component name, and a correlation or sequence ID | Enables cross-process reconstruction of events |
| Log **state transitions and decisions**, not every sample | Controls volume and keeps the narrative readable |
| **Throttle** repeated messages (log once per N seconds) | Prevents a fault at 1 kHz from flooding storage and distorting timing |
| Never perform formatting, allocation, or blocking I/O in a hard real-time loop | Logging cost can exceed the work being logged |
| Use **structured logging** (key-value or JSON) for machine analysis | Supports queries and dashboards |
| Make log levels **runtime-configurable** | Allows diagnosis of field systems without rebuilding |

#### Real-Time-Safe Logging Pattern

The real-time thread pushes small fixed-size records into a lock-free queue, and a lower-priority thread formats and writes them.

```cpp
#include <array>
#include <atomic>
#include <cstdint>
#include <cstdio>

struct LogRecord {
    std::uint64_t t_ns;       // timestamp, monotonic clock
    std::uint16_t event_id;   // index into a static message table
    float         a, b;       // two numeric payload values
};

template <std::size_t N>      // N must be a power of two
class SpscLog {
public:
    bool push(const LogRecord& r) {                       // real-time thread (single producer)
        auto h = head_.load(std::memory_order_relaxed);
        auto n = (h + 1) & (N - 1);
        if (n == tail_.load(std::memory_order_acquire)) { dropped_.fetch_add(1, std::memory_order_relaxed); return false; }
        buf_[h] = r;
        head_.store(n, std::memory_order_release);
        return true;
    }
    bool pop(LogRecord& r) {                              // background thread (single consumer)
        auto t = tail_.load(std::memory_order_relaxed);
        if (t == head_.load(std::memory_order_acquire)) return false;
        r = buf_[t];
        tail_.store((t + 1) & (N - 1), std::memory_order_release);
        return true;
    }
    std::uint64_t dropped() const { return dropped_.load(); }
private:
    std::array<LogRecord, N> buf_{};
    std::atomic<std::size_t> head_{0}, tail_{0};
    std::atomic<std::uint64_t> dropped_{0};
};
```

The queue is correct for exactly one producer and one consumer and holds at most $N - 1$ records. Counting dropped records is important, because a silent loss would make the log misleading.

#### ROS 2 Logging Notes

```cpp
RCLCPP_INFO(get_logger(), "state -> %s", to_string(state_).c_str());
RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 2000,   // at most once per 2000 ms
                     "scan stale: age %.3f s", age);
```

Logger levels can be changed at runtime through node parameters and command-line arguments. Exact mechanisms and defaults depend on the ROS 2 distribution.

---

### Interactive Debuggers

#### GDB / LLDB Essentials

| Command (GDB) | Purpose |
| --- | --- |
| `break file.cpp:120` / `break Class::method` | Set a breakpoint |
| `break ... if err > 0.5` | Conditional breakpoint |
| `tbreak`, `until`, `advance` | Temporary breakpoint, run to a location |
| `watch var` / `watch -l *ptr` | Hardware or software watchpoint on a value change |
| `rwatch`, `awatch` | Break on read, or on read or write |
| `bt`, `bt full` | Backtrace, with local variables |
| `thread apply all bt` | Backtraces of every thread (essential for hangs) |
| `info threads`, `thread N` | List and select threads |
| `frame N`, `up`, `down` | Navigate the stack |
| `print expr`, `print *vec@10`, `x/16xw addr` | Inspect values and raw memory |
| `commands N` | Attach automatic actions to a breakpoint |
| `catch throw`, `catch signal` | Break on C++ exceptions or signals |
| `set scheduler-locking on` | Run only the current thread while stepping |
| `record` / `reverse-continue` | Reverse debugging (support and speed depend on platform) |

**Example session: hang diagnosis**

```bash
# Attach to a running node without restarting it
sudo gdb -p $(pgrep -f planner_node)

(gdb) thread apply all bt 8        # top 8 frames of every thread
# Look for threads waiting on pthread_mutex_lock or futex, and identify who holds the lock
(gdb) thread 4
(gdb) frame 3
(gdb) print mutex_
(gdb) detach
```

A deadlock typically appears as two or more threads blocked in lock acquisition, each holding a lock the other needs. The lock owner field in a glibc mutex (visible in `print mutex_`) identifies the owning thread ID, though the layout depends on the C library version.

#### Post-Mortem Debugging with Core Dumps

A **core dump** is a snapshot of process memory at the moment of a crash, enabling analysis without reproducing the failure.

```bash
ulimit -c unlimited                              # allow core files in this shell
cat /proc/sys/kernel/core_pattern                # where and how cores are written
gdb ./build/controller core.12345
(gdb) bt full
(gdb) info registers
(gdb) frame 2
(gdb) print *this
```

Practical requirements:

- Build with debug symbols (`-g`), ideally using `-O2 -g` or `RelWithDebInfo` so the analyzed binary matches the deployed performance profile. Separate symbol files (`objcopy --only-keep-debug`) keep deployed binaries small.
- Store the **exact binary and library versions** alongside the core. A mismatched binary yields meaningless stack traces.
- On systems using `systemd-coredump`, use `coredumpctl` to list and open dumps.
- Optimized code can show variables as `<optimized out>` and reorder execution, so use lower optimization for deep investigation when the bug reproduces there.

#### Debugging Safely on Real Hardware

| Hazard | Mitigation |
| --- | --- |
| Breakpoint halts a control loop while the actuator is energized | Debug with the drive disabled, with the robot in a safe configuration, or with a hardware watchdog that safely stops motion when the controller stalls |
| Stopped process misses heartbeats and triggers cascading faults | Disable or extend watchdog timeouts in a controlled test mode only |
| Attaching changes timing and masks race conditions | Prefer tracing and logging for timing bugs |
| Operator exposure | Use reduced speed, force limits, and an accessible emergency stop during all hardware debugging |

Debugging with the physical machine in motion requires the same safety precautions as normal operation, and safety-rated stop channels must stay active and independent of the debugger.

#### Embedded Targets

Microcontroller debugging uses hardware interfaces: **JTAG** or **SWD** probes (via OpenOCD, J-Link, ST-Link, or Black Magic Probe) connected to GDB, **semihosting** or **ITM/SWO** trace output for lightweight printing, **hardware breakpoints and watchpoints** (a limited number per core), and **fault-handler dumps** (saving registers such as the program counter and fault status registers on a hard fault). Real-Time Transfer (RTT) style channels and ring-buffer logs reduce timing disturbance compared with UART printing.

---

### Sanitizers and Dynamic Analysis

| Tool | Detects | Notes |
| --- | --- | --- |
| **AddressSanitizer (ASan)** | Out-of-bounds, use-after-free, double free, stack and global overflow | Compile-time instrumentation, substantial overhead |
| **LeakSanitizer (LSan)** | Memory leaks | Often bundled with ASan |
| **UndefinedBehaviorSanitizer (UBSan)** | Signed overflow, invalid shifts, misaligned access, null dereference | Lower overhead |
| **ThreadSanitizer (TSan)** | Data races, some lock-order inversions | Cannot be combined with ASan in the same build |
| **MemorySanitizer (MSan)** | Uninitialized reads | Clang only, needs an instrumented standard library |
| **Valgrind (Memcheck, Helgrind, DRD)** | Memory errors and races without recompilation | Slow; useful when instrumentation is impractical |

```bash
# Build with sanitizers (GCC or Clang)
cmake -S . -B build-asan -DCMAKE_BUILD_TYPE=RelWithDebInfo \
      -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -fno-omit-frame-pointer"
cmake --build build-asan
ASAN_OPTIONS=detect_leaks=1:abort_on_error=0 ./build-asan/unit_tests

# Separate build for the race detector
cmake -S . -B build-tsan -DCMAKE_BUILD_TYPE=RelWithDebInfo \
      -DCMAKE_CXX_FLAGS="-fsanitize=thread"
```

Sanitized builds distort timing, so use them for correctness testing in simulation or on recorded data and never for latency measurement.

---

### Profiling Fundamentals

#### What to Measure

| Resource | Metrics |
| --- | --- |
| **CPU time** | Per-function self and inclusive time, call counts |
| **Wall-clock time** | End-to-end latency, including waiting |
| **Latency distribution** | Mean, median, 99th percentile, maximum, jitter |
| **Memory** | Resident set size, allocation rate, live bytes, fragmentation |
| **I/O** | Disk throughput, network bandwidth, syscall counts |
| **Cache and CPU behavior** | Cache misses, branch mispredictions, instructions per cycle |
| **Scheduling** | Context switches, run-queue delay, preemptions |
| **GPU** | Kernel time, occupancy, host-device transfer time |
| **Power** | Energy per task, thermal throttling (critical on battery-powered robots) |

#### Distinguish Averages From Tails

For a control loop, the **worst case** matters more than the mean. A loop averaging 0.2 ms with a period of 1 ms and an occasional 3 ms outlier still violates its deadline. Always report percentiles and the maximum, not just averages.

For a measured set of execution times, the empirical $p$-th percentile is the smallest value $t_p$ such that at least a fraction $p/100$ of samples are $\le t_p$. A high observed maximum is a lower bound on the **worst-case execution time (WCET)** and not a proof of it, because rare paths may not occur during measurement. [Unverified] Safety-critical timing claims require static WCET analysis or sufficiently rigorous measurement-based methods.

#### Amdahl's Law

If a fraction $f$ of the runtime is improved by a factor $s$, the overall speedup is

$$S = \frac{1}{(1 - f) + \dfrac{f}{s}}$$

**Example:** a function that accounts for 40% of the runtime is made 5 times faster:

$$S = \frac{1}{0.6 + 0.4/5} = \frac{1}{0.68} \approx 1.47$$

Even an infinite speedup of that function would cap the gain at $1/0.6 \approx 1.67$. This is why profiling must come first: it identifies where $f$ is large.

The same law bounds parallel speedup with $p$ processors and parallel fraction $f$:

$$S(p) = \frac{1}{(1 - f) + f/p}$$

#### Profiler Types

| Type | Mechanism | Overhead | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| **Sampling** | Periodically interrupts and records the call stack | Low | Good first look, near-production use | Statistical, can miss short events |
| **Instrumenting** | Inserts probes at function entry and exit | Moderate to high | Exact call counts and timings | Perturbs timing, especially for small functions |
| **Tracing** | Records timestamped events into a buffer | Low to moderate | Reveals ordering, latency chains, and concurrency | Large data volume, needs analysis tooling |
| **Hardware-counter** | Reads CPU performance counters | Low | Explains *why* code is slow (cache misses, branch misses) | Counter availability and semantics vary by CPU |
| **Allocation / heap** | Intercepts allocator calls | Moderate | Finds leaks, churn, and large allocators | Changes allocation behavior |

---

### CPU Profiling Tools

#### Linux `perf`

```bash
# Build with frame pointers or DWARF info for usable call stacks
#   -O2 -g -fno-omit-frame-pointer

# Quick overview of a command
perf stat -e cycles,instructions,cache-misses,branch-misses,context-switches \
          ./build/planner_bench

# Sample call stacks at ~99 Hz for 30 s from a running process
sudo perf record -F 99 -g -p $(pgrep -f planner_node) -- sleep 30
sudo perf report --stdio

# Hot functions by self time
perf report --no-children --sort symbol
```

Instructions per cycle is derived from the counters:

$$\text{IPC} = \frac{\text{instructions}}{\text{cycles}}$$

A low IPC (well below what the CPU can sustain) suggests stalls from memory latency, branch mispredictions, or dependencies, while a high IPC points toward compute-bound code. Interpretation depends on the microarchitecture.

Using a sampling rate such as 99 Hz instead of 100 Hz avoids sampling in lockstep with periodic activity at round-number frequencies.

#### Flame Graphs

A **flame graph** visualizes sampled stacks: the horizontal width of a box is proportional to the share of samples containing that function, and the vertical axis shows call depth.

```bash
sudo perf record -F 99 -g -p <pid> -- sleep 30
sudo perf script | stackcollapse-perf.pl | flamegraph.pl > flame.svg
```

Reading tips:

- Look for **wide plateaus** (functions consuming large shares), not tall towers.
- Compare two flame graphs (before and after a change) using a differential view.
- An unexpectedly wide box for `malloc`, `memcpy`, `pthread_mutex_lock`, or serialization code is a typical finding in robotics pipelines.
- Separate **on-CPU** flame graphs (where the CPU is busy) from **off-CPU** analysis (where threads *wait*), because a latency problem may consume no CPU at all.

#### Other CPU Profilers

| Tool | Platform and use |
| --- | --- |
| **gprof** | Classic instrumenting profiler (`-pg`), coarse |
| **Valgrind Callgrind + KCachegrind** | Deterministic instruction-level profile and cache simulation, very slow |
| **Intel VTune** | Detailed microarchitecture analysis on Intel CPUs |
| **AMD uProf** | Equivalent for AMD CPUs |
| **Tracy, Optick, Remotery** | Real-time frame profilers with manual zones, popular for real-time applications |
| **Google Benchmark / Catch2 benchmarks** | Microbenchmarks of individual functions |
| **py-spy, cProfile, Scalene, pyinstrument** | Python profilers (`py-spy` samples without modifying the program) |
| **Heaptrack, Massif, jemalloc/tcmalloc profiling** | Allocation analysis |
| **NVIDIA Nsight Systems / Compute** | GPU timeline and kernel analysis |

**Python example**

```python
import cProfile, pstats

def run():
    ...  # workload under test

cProfile.run("run()", "prof.out")
stats = pstats.Stats("prof.out")
stats.sort_stats("cumulative").print_stats(15)    # top 15 by cumulative time
```

```bash
# Attach to a running Python process, produce a flame graph, no code changes
py-spy record -o profile.svg --pid 4321 --duration 30
py-spy top --pid 4321
```

Python-level profiling does not show time spent inside native extensions in detail, so combine it with native profilers (`perf`) when NumPy, OpenCV, or other compiled libraries dominate.

---

### Microbenchmarking

Microbenchmarks measure a small unit in isolation. They are easy to get wrong.

| Pitfall | Remedy |
| --- | --- |
| Compiler removes the code because the result is unused | Use `benchmark::DoNotOptimize` and `ClobberMemory` |
| Cold caches and first-call effects | Warm up, then measure many iterations |
| Frequency scaling and thermal throttling | Pin CPU frequency governor to `performance` where possible; record temperature |
| Other processes interfering | Pin to an isolated core, quiet the system |
| Unrepresentative inputs | Use realistic data sizes and distributions |
| Reporting only the mean | Report variance and percentiles |
| Benchmark and production differ in build flags | Use the release configuration with the same `-march` settings |

```cpp
#include <benchmark/benchmark.h>
#include <Eigen/Dense>

static void BM_Pose_Compose(benchmark::State& state) {
    Eigen::Isometry3d A = Eigen::Isometry3d::Identity();
    Eigen::Isometry3d B = Eigen::Isometry3d::Identity();
    B.translate(Eigen::Vector3d(0.1, 0.2, 0.3));
    for (auto _ : state) {
        Eigen::Isometry3d C = A * B;
        benchmark::DoNotOptimize(C);      // prevent dead-code elimination
    }
}
BENCHMARK(BM_Pose_Compose);
BENCHMARK_MAIN();
```

A reliable microbenchmark reports confidence in terms of repeated runs. If $n$ independent runs have sample mean $\bar{t}$ and sample standard deviation $s$, the standard error of the mean is

$$\mathrm{SE} = \frac{s}{\sqrt{n}}$$

Differences smaller than a few standard errors are not trustworthy.

---

### Real-Time Latency and Jitter Analysis

#### Measuring Loop Timing

```cpp
#include <time.h>
#include <vector>
#include <algorithm>
#include <cstdio>

static inline long long ns_since(const timespec& a, const timespec& b) {
    return (b.tv_sec - a.tv_sec) * 1'000'000'000LL + (b.tv_nsec - a.tv_nsec);
}

void measure_loop(long period_ns, int cycles) {
    std::vector<long long> jitter;
    jitter.reserve(cycles);                 // preallocate: no allocation in the loop

    timespec next; clock_gettime(CLOCK_MONOTONIC, &next);
    for (int i = 0; i < cycles; ++i) {
        next.tv_nsec += period_ns;
        while (next.tv_nsec >= 1'000'000'000L) { next.tv_nsec -= 1'000'000'000L; next.tv_sec++; }
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr);

        timespec now; clock_gettime(CLOCK_MONOTONIC, &now);
        jitter.push_back(ns_since(next, now));   // wake-up latency relative to the intended time

        /* control work here */
    }
    std::sort(jitter.begin(), jitter.end());
    std::printf("p50 %lld ns, p99 %lld ns, max %lld ns\n",
                jitter[cycles / 2], jitter[cycles * 99 / 100], jitter.back());
}
```

The measurement records wake-up lateness against an *absolute* target time, so a late wake-up does not shift later deadlines, and statistics are computed after the run to keep the loop free of allocation and sorting.

#### Linux Real-Time Tooling

| Tool | Purpose |
| --- | --- |
| **`cyclictest`** (rt-tests) | Measures scheduling latency of timer wake-ups under load |
| **`hackbench`, `stress-ng`** | Generate system load while measuring latency |
| **ftrace / `trace-cmd` / KernelShark** | Kernel function and scheduler event tracing |
| **`perf sched`** | Scheduler latency and run-queue analysis |
| **LTTng, `bpftrace`, eBPF tools** | Low-overhead dynamic tracing of kernel and user events |
| **`/proc/<pid>/status`, `pidstat -w`** | Voluntary and involuntary context switches |

```bash
# 1 kHz timer threads at SCHED_FIFO priority 80, mlocked memory, under CPU load
sudo cyclictest --mlockall --priority=80 --interval=1000 --distance=0 \
                --threads=1 --affinity=2 --duration=10m --histogram=400
# Run stress-ng in another terminal to provoke worst-case behavior
```

Look at the **maximum latency**, since occasional large outliers define real-time capability. Compare results with and without load, and with the production kernel configuration.

#### Common Causes of Deadline Misses

| Cause | Diagnosis | Remedy |
| --- | --- | --- |
| Page faults | Check minor and major fault counts; `perf trace -F all` | `mlockall`, pre-fault memory |
| Dynamic allocation | Heap profiler, `EIGEN_NO_MALLOC`-style checks, `ltrace` of malloc | Pre-allocate, pools |
| Priority inversion | Scheduler trace shows a high-priority task blocked on a lock held by a preempted lower-priority task | Priority-inheritance mutexes, lock-free handoff |
| Interrupt or kernel noise | `irqbalance`, `/proc/interrupts`, ftrace irq events | CPU isolation (`isolcpus`, `nohz_full`), IRQ affinity |
| CPU frequency or C-state transitions | `cpupower`, `turbostat` | Performance governor, limit deep C-states |
| Blocking I/O or logging | Syscall tracing (`strace -T`, `perf trace`) | Move to non-real-time thread |
| Cache or memory-bandwidth contention | Hardware counters | Core and memory partitioning, reduced working set |
| Garbage-collected runtime | GC logs | Keep out of the real-time domain |
| Competing real-time threads | Scheduler trace | Adjust priorities, assign cores |

#### Latency Budget Analysis

For a pipeline of stages, the end-to-end latency is the sum of stage latencies plus transport and queueing delays:

$$L_{\text{e2e}} = \sum_{i=1}^{n} \left( L_{\text{proc},i} + L_{\text{queue},i} + L_{\text{xport},i} \right)$$

**Example** (camera to motor command): exposure and readout 15 ms, driver and transport 3 ms, detection 25 ms, tracking 4 ms, planning 10 ms, controller handoff 1 ms, actuator command latency 2 ms:

$$L_{\text{e2e}} = 15 + 3 + 25 + 4 + 10 + 1 + 2 = 60 \text{ ms}$$

Track the **timestamp of the original sensor sample** through the pipeline so that end-to-end latency can be computed from message headers and so the controller can account for data age (compensating, extrapolating, or rejecting stale data).

**Queueing intuition.** For a stage with arrival rate $\lambda$ and service rate $\mu$, the system is stable only if $\rho = \lambda/\mu < 1$. A simple M/M/1 queue model gives a mean time in system of $1/(\mu - \lambda)$, which grows rapidly as $\rho \to 1$, and real pipelines are not M/M/1, so treat this as intuition rather than a prediction. If $\lambda > \mu$ persistently, any unbounded queue grows without limit and latency increases until the process fails.

---

### Distributed and Middleware-Level Debugging (ROS 2 Focus)

| Technique | Command or tool | Use |
| --- | --- | --- |
| **Introspection** | `ros2 node list`, `ros2 topic list -t`, `ros2 topic info -v`, `ros2 service list` | Verify the graph, types, and QoS of each endpoint |
| **Rate and latency** | `ros2 topic hz /scan`, `ros2 topic delay /scan`, `ros2 topic bw /image` | Check publication rate, header-stamp age, bandwidth |
| **Message inspection** | `ros2 topic echo --once /cmd_vel` | Verify content |
| **Parameters** | `ros2 param list`, `ros2 param get` | Confirm configuration actually applied |
| **TF debugging** | `ros2 run tf2_tools view_frames`, `ros2 run tf2_ros tf2_echo a b`, `tf2_monitor` | Diagnose missing, stale, or inconsistent transforms |
| **Record and replay** | `ros2 bag record -a`, `ros2 bag play --clock` | Reproduce field problems offline |
| **Visualization** | RViz 2, Foxglove Studio, PlotJuggler, `rqt_graph` | Inspect data, graphs, and time series |
| **Tracing** | `ros2_tracing` with LTTng, analyzed with Trace Compass or `tracetools_analysis` | Callback durations, executor behavior, message latency |
| **Executor diagnostics** | Callback-duration traces and executor logs | Find callbacks that block the executor |

**Frequent ROS 2 problem classes**

| Symptom | Typical cause | Check |
| --- | --- | --- |
| Subscriber receives nothing | **QoS incompatibility** (for example reliable subscriber to best-effort publisher), different domain ID, namespace mismatch | `ros2 topic info -v` shows each endpoint's QoS |
| Messages dropped under load | Queue depth too small, slow callback, best-effort transport | Increase depth, profile the callback, check CPU |
| Late or "extrapolation into the future" TF errors | Time source mismatch, missing `use_sim_time`, stale transforms | Compare clocks, check `/clock`, inspect `tf2_monitor` |
| Callback never fires | Single-threaded executor blocked by another callback, wrong callback group | Executor and callback-group trace |
| Service call hangs | Calling a blocking client inside a callback on the same executor | Use asynchronous clients or a separate callback group |
| Behavior differs between live and replay | Wall-clock use in logic, nondeterministic threads | Use the node clock consistently, enable simulated time |
| Discovery problems across machines | Multicast blocked, firewall, DDS configuration | Check network settings and DDS discovery configuration |

**Time handling.** Use the node's clock (`this->now()` or `get_clock()->now()`) rather than the system clock, so that simulated time (`use_sim_time`) and bag replay (`--clock`) behave correctly. Mixing time sources is a common cause of replay-only bugs.

#### Record-and-Replay Debugging Workflow

```mermaid
flowchart LR
    FIELD[Robot in the field] -->|continuous ring-buffer recording| BAG[(Bag / MCAP file)]
    EVENT[Fault trigger] -->|snapshot last N seconds| BAG
    BAG --> REPLAY[Replay with simulated clock]
    REPLAY --> NODE[Node under test, with debugger and profiler]
    NODE --> OUT[Outputs and logs]
    OUT --> CMP[Compare with expected or previous run]
    CMP --> FIX[Fix and add as regression case]
    FIX --> CI[CI replays the bag on every commit]
```

Recording only the necessary topics and using a **snapshot or ring-buffer mode** (keep the last N seconds, save upon a fault trigger) controls storage while preserving the data around rare events. Replay is deterministic only if the node's behavior depends solely on recorded inputs and the simulated clock, so threads, random seeds, and wall-clock calls must be controlled.

```bash
ros2 bag record -o fault_case /scan /odom /tf /tf_static /cmd_vel
ros2 bag play fault_case --clock --rate 0.5          # slow replay for inspection
ros2 run planner planner_node --ros-args -p use_sim_time:=true
```

---

### Memory Debugging and Profiling

| Task | Tool |
| --- | --- |
| Find invalid accesses and leaks | ASan, LSan, Valgrind Memcheck |
| Profile heap usage over time | Heaptrack, Valgrind Massif, jemalloc `prof`, tcmalloc heap profiler |
| Track resident set size in production | `ps`, `/proc/<pid>/status`, `smem`, container metrics |
| Detect file descriptor leaks | `ls /proc/<pid>/fd |
| Python memory | `tracemalloc`, `memray`, `objgraph` |
| GPU memory | `nvidia-smi`, Nsight, framework-specific allocators' statistics |

```python
import tracemalloc
tracemalloc.start(25)                        # keep 25 frames of stack for each allocation
snap_a = tracemalloc.take_snapshot()
# ... run the workload for a while ...
snap_b = tracemalloc.take_snapshot()
for stat in snap_b.compare_to(snap_a, "lineno")[:10]:
    print(stat)                              # top growth by source line
```

**Triage for growth.** Plot resident set size over time. Steady growth suggests a leak or unbounded cache, a plateau after warm-up is normal, and growth with flat live bytes points to allocator fragmentation. Distinguish *unreachable* memory (a classic leak, found by leak checkers) from *reachable but unbounded* memory (a container that is never trimmed, found by heap profilers).

The time to exhaustion at a roughly constant growth rate $\dot{M}$ is

$$t_{\text{exhaust}} \approx \frac{M_{\text{limit}} - M_{\text{now}}}{\dot{M}}$$

Real growth is seldom linear, so use this as a prompt to investigate and not as a forecast.

---

### Numerical and Algorithmic Debugging

Many robotics bugs produce plausible-looking but wrong numbers: wrong frame, wrong unit, flipped sign, quaternion convention mismatch, or an ill-conditioned solve.

| Technique | Description |
| --- | --- |
| **Invariant assertions** | Check rotation matrices are orthonormal ($R^\top R \approx I$, $\det R \approx 1$), quaternions are unit length, covariances are symmetric and positive semi-definite |
| **Finite-difference gradient checks** | Compare analytic Jacobians with numerical ones |
| **Unit and frame discipline** | Strongly typed units, explicit frame names in variable names (`world_T_tool`) |
| **Known-answer tests** | Construct problems with known solutions and verify the solver recovers them |
| **Residual inspection** | After a solve, check $\lVert Ax - b \rVert$ and the condition number |
| **NaN and Inf guards** | Check finiteness at module boundaries, and enable floating-point exceptions in test builds |
| **Visualization** | Plot trajectories, errors, and covariance ellipses, because a picture exposes sign and frame errors immediately |
| **Differential testing** | Compare two implementations (Eigen versus NumPy, optimized versus reference) on the same inputs |
| **Simplify to a trivial case** | Zero velocity, identity transform, single joint, straight line |

```cpp
#include <cfenv>
// Test builds only: trap invalid operations, division by zero, and overflow
feenableexcept(FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW);
```

This function is a GNU extension. It turns silent NaN generation into an immediate signal that a debugger or core dump can localize. It should not be enabled in production control code without a deliberate fault-handling plan.

**Rotation sanity check**

```cpp
bool is_valid_rotation(const Eigen::Matrix3d& R, double tol = 1e-9) {
    return (R.transpose() * R - Eigen::Matrix3d::Identity()).norm() < tol
        && std::abs(R.determinant() - 1.0) < tol;
}
```

---

### Concurrency Debugging

| Bug | Signature | Approach |
| --- | --- | --- |
| **Data race** | Rare, irreproducible corruption | ThreadSanitizer, redesign to message passing or immutable data |
| **Deadlock** | Process alive but idle | `thread apply all bt`, lock-order analysis, timeouts on lock acquisition |
| **Lost wakeup** | Thread waits forever for a condition already satisfied | Always wait on a predicate in a loop, review notify placement |
| **Priority inversion** | Deadline misses correlated with lock contention | Scheduler tracing, priority-inheritance mutexes |
| **Starvation** | One task never runs | Scheduler tracing, review priorities and fairness |
| **Ordering assumptions** | Works in one run, fails in another | Stress with randomized delays, deterministic scheduling tools |

Useful techniques include **stress testing** (many iterations, artificially injected sleeps and yields to widen race windows), **lock-order checking**, **thread naming** (`pthread_setname_np`) so traces are readable, **timeouts instead of indefinite waits** (a stall then becomes a logged, diagnosable fault), and **watchdog and heartbeat counters** that make a stalled thread visible.

Remember that a race condition may persist even when no data race is detected, for example a logic ordering error between two correctly synchronized actions.

---

### Simulation, Test Infrastructure, and Reproducibility

| Practice | Benefit |
| --- | --- |
| **Deterministic simulation** (fixed seeds, fixed time step, controlled scheduling) | Turns intermittent bugs into reproducible ones |
| **Software-in-the-loop and hardware-in-the-loop testing** | Exercises real code against simulated or real plants safely |
| **Fault injection** (drop messages, delay sensors, inject noise, kill nodes) | Verifies behavior under failure |
| **Scenario libraries** | Convert every field failure into a named, replayable regression case |
| **Property-based and fuzz testing** | Finds unexpected inputs that break parsers and planners |
| **Continuous integration with replay** | Prevents regressions in perception and planning on recorded data |
| **Performance regression tests** | Track latency percentiles and memory against budgets per commit |
| **Time abstraction** | Inject a clock interface, so tests control time instead of sleeping |

```python
import random
import numpy as np

def seed_everything(seed: int = 1234):
    random.seed(seed)
    np.random.seed(seed)
    # also seed simulators, planners with random sampling, and any ML framework in use
```

Simulation never reproduces reality exactly (contact dynamics, sensor noise, latency, calibration), so a bug that appears only on hardware is a signal to compare **recorded real data** against simulated data and to look for model mismatch.

---

### Observability in Deployed Systems

| Mechanism | Purpose |
| --- | --- |
| **Health and diagnostics topics** | Per-component status, error counters, loop-timing statistics |
| **Heartbeats and watchdogs** | Detect a stalled component |
| **Metrics export** (Prometheus-style counters, gauges, histograms) | Trend analysis across a fleet |
| **Black-box recorder** (ring buffer of recent state, saved on fault) | Post-incident analysis |
| **Structured event logs with correlation IDs** | Reconstruct incidents across machines |
| **Remote debugging access with strict authorization** | Diagnose field robots, with safety interlocks |
| **Versioned builds with embedded build ID and configuration hash** | Know exactly what code and settings ran during an incident |

Instrumentation for production should have bounded overhead, bounded storage, and no ability to block the control path. Remote access to a robot must be authenticated and must not bypass safety systems.

---

### Tool Selection Guide

| Question | Tool or technique |
| --- | --- |
| Why did it crash? | Core dump with `gdb`, ASan/UBSan reproduction |
| Why is it frozen? | `gdb -p` with `thread apply all bt`, lock analysis |
| What is slow on average? | `perf record` with flame graph, VTune, language-level profiler |
| Why is it slow only sometimes? | Tracing (LTTng, ftrace, `ros2_tracing`), latency histograms, `cyclictest` |
| Where does the memory go? | Heaptrack, Massif, `tracemalloc`, RSS time series |
| Is there a data race? | ThreadSanitizer, Helgrind |
| Why is a number wrong? | Invariant assertions, finite-difference checks, plots, differential tests |
| Why does the subscriber receive nothing? | `ros2 topic info -v` (QoS), domain ID and namespace checks |
| Why does it fail only on the robot? | Record real data, replay in simulation, compare clocks and timing |
| Is the optimization worth it? | Microbenchmark plus end-to-end measurement, Amdahl's law estimate |
| Is the GPU the bottleneck? | Nsight Systems timeline, check host-device copies |

---

### Best Practices and Pitfalls

| Practice | Rationale |
| --- | --- |
| Keep debug symbols for every release build | Post-mortem analysis requires them |
| Build with `-fno-omit-frame-pointer` for profiled builds | Reliable stack unwinding in sampling profilers |
| Profile the **release** configuration on the **target** hardware | Debug builds and desktop CPUs mislead |
| Record and store the environment (commit, configuration, kernel, compiler flags) with each measurement | Makes comparisons meaningful |
| Change one thing at a time | Isolates cause and effect |
| Report percentiles and maxima for timing | Tail behavior determines real-time correctness |
| Write the regression test before or with the fix | Prevents recurrence |
| Treat intermittent failures as real, and increase observability instead of dismissing them | They usually reveal races or resource issues |
| Keep tracing always-on with bounded overhead where feasible | Rare events cannot be reproduced on demand |
| Keep safety systems independent of the debug workflow | Debugging must never defeat protective functions |

**Common pitfalls**

- Optimizing before measuring, or measuring the wrong build.
- Trusting a single run, which may be dominated by warm-up, thermal state, or noise.
- Profiling with a sanitizer or debug build enabled and drawing conclusions about production speed.
- Adding `printf` or heavy logging to a real-time loop and thereby changing (or hiding) the bug.
- Interpreting the **point of failure** as the **cause**, when corruption occurred earlier.
- Ignoring off-CPU time: a thread blocked on I/O, a lock, or a socket consumes wall-clock time with no CPU samples.
- Using wall-clock time in logic that must also run in simulation or replay.
- Leaving test-only hooks (floating-point traps, relaxed watchdogs, verbose logging) enabled in production.
- Concluding that a bug is fixed after one successful run of an intermittent failure. Run the scenario many times and compare failure rates.

---

**Conclusion**

Effective debugging and profiling in robotics combine disciplined method with tools matched to the failure class. Interactive debuggers and core dumps handle crashes and hangs, sanitizers expose memory and concurrency errors, sampling profilers and flame graphs locate CPU hot spots, tracing and latency histograms explain deadline misses and jitter, and record-and-replay with deterministic simulation turns rare field failures into repeatable tests. Because instrumentation can disturb timing and because a stopped process can endanger hardware, tool choice must respect real-time and safety constraints. Reproducibility, bounded-overhead observability, tail-latency measurement, and regression tests are the practices that keep fixes durable as robot software grows.

**Related Topics**

- Tracing frameworks: LTTng, ftrace, eBPF, and `ros2_tracing`
- Real-time Linux tuning (`PREEMPT_RT`, CPU isolation, interrupt affinity)
- Static analysis and coding-standard enforcement
- Fuzzing and property-based testing for robot software
- Deterministic simulation and hardware-in-the-loop test architectures
- Fleet observability: metrics, black-box recorders, and remote diagnostics
- GPU profiling and optimization of perception pipelines
- Worst-case execution time analysis and schedulability verification
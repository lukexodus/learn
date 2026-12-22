## Performance, Load, Stress, and Soak Testing


Performance, load, stress, and soak testing are non-functional test disciplines that measure how fast, how much, how badly, and how long a system can operate. In robotics and automation they check timing guarantees (control loop deadlines, sensor-to-actuation latency), scalability (fleet size, sensor count, message rates), degradation behavior (what happens past capacity), and endurance (leaks, drift, wear over days of operation). A robot that passes every functional test can still miss a deadline once in a million cycles, saturate a Wi-Fi link when the fleet doubles, or exhaust memory on day nine. These tests exist to find such failures before deployment.

---

### 1. Foundations and Definitions

#### 1.1 The Four Test Types

| Aspect | Performance Testing | Load Testing | Stress Testing | Soak (Endurance) Testing |
| --- | --- | --- | --- | --- |
| **Core question** | How fast and how efficient is the system at nominal conditions? | Does the system meet its targets at expected and peak production load? | Where and how does the system break, and does it fail safely and recover? | Does the system stay healthy over a long duration? |
| **Load level** | Nominal (often a single instance or scenario) | Expected to peak (up to 100–120% of design) | Beyond design capacity, resource starvation, faults | Moderate to high sustained (often 60–90% of capacity) |
| **Duration** | Minutes | Minutes to hours | Minutes to hours, plus recovery observation | Hours to weeks |
| **Primary outputs** | Latency distribution, jitter, throughput, resource cost per unit of work | Capacity curve, saturation point, SLO compliance | Breaking point, failure mode, recovery time, safety behavior | Resource trend slopes, leak detection, drift, error accumulation |
| **Typical defects found** | Slow algorithms, missed deadlines, inefficient serialization | Contention, queue growth, bottlenecks, scaling limits | Crashes, deadlocks, unsafe states, data corruption, no backpressure | Memory/fd/thread leaks, disk exhaustion, clock drift, counter rollover |

#### 1.2 Key Terminology

- **System Under Test (SUT):** the software, hardware, and network configuration being measured, such as a ROS 2 navigation stack on a specific compute module.
- **Workload:** the stimulus applied to the SUT, such as sensor message streams, mission requests, or API calls.
- **Service Level Objective (SLO):** a measurable target, such as "p99 end-to-end perception latency ≤ 80 ms".
- **Hard real-time:** missing a deadline is a system failure (for example, a motor current loop). **Soft real-time:** missing a deadline degrades quality but is tolerated within bounds (for example, a visualization stream).
- **Deadline:** the latest time by which a computation must complete after its release.
- **Jitter:** variation of the actual period or latency from its ideal value.
- **Worst-Case Execution Time (WCET):** the maximum time a code path can take on a given platform. It is measured empirically or bounded by static analysis.
- **Saturation (knee):** the load level at which latency rises sharply while throughput stops increasing.
- **Breakpoint:** the load level at which the system fails to meet minimum correctness or availability requirements.

#### 1.3 Load Profiles

The following diagram shows the characteristic load-versus-time shape of each test type. The dashed horizontal line marks design capacity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" font-family="sans-serif" font-size="12" fill="currentColor">
<title>Load Profiles of Performance, Load, Stress, and Soak Tests (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="15" font-weight="bold">Load Profiles by Test Type (svg_diagram)</text>

<g transform="translate(20,40)">
<rect x="0" y="0" width="350" height="175" fill="none" stroke="currentColor" stroke-opacity="0.4" />
<text x="10" y="16" font-weight="bold">Performance (svg_diagram)</text>
<line x1="30" y1="140" x2="335" y2="140" stroke="currentColor" />
<line x1="30" y1="140" x2="30" y2="28" stroke="currentColor" />
<line x1="30" y1="45" x2="335" y2="45" stroke="currentColor" stroke-dasharray="5,4" stroke-opacity="0.6" />
<text x="300" y="41" font-size="10">capacity</text>
<polyline points="30,140 50,105 310,105 330,140" fill="none" stroke="currentColor" stroke-width="2.5" />
<text x="95" y="95" font-size="10">nominal load, repeated runs</text>
<text x="300" y="155" font-size="10">time</text>
<text x="4" y="36" font-size="10">load</text>
</g>

<g transform="translate(390,40)">
<rect x="0" y="0" width="350" height="175" fill="none" stroke="currentColor" stroke-opacity="0.4" />
<text x="10" y="16" font-weight="bold">Load (svg_diagram)</text>
<line x1="30" y1="140" x2="335" y2="140" stroke="currentColor" />
<line x1="30" y1="140" x2="30" y2="28" stroke="currentColor" />
<line x1="30" y1="45" x2="335" y2="45" stroke="currentColor" stroke-dasharray="5,4" stroke-opacity="0.6" />
<text x="300" y="41" font-size="10">capacity</text>
<polyline points="30,140 100,68 250,68 330,140" fill="none" stroke="currentColor" stroke-width="2.5" />
<text x="55" y="100" font-size="10">ramp-up</text>
<text x="125" y="60" font-size="10">hold at expected peak</text>
<text x="270" y="100" font-size="10">ramp-down</text>
<text x="300" y="155" font-size="10">time</text>
</g>

<g transform="translate(20,225)">
<rect x="0" y="0" width="350" height="175" fill="none" stroke="currentColor" stroke-opacity="0.4" />
<text x="10" y="16" font-weight="bold">Stress (svg_diagram)</text>
<line x1="30" y1="140" x2="335" y2="140" stroke="currentColor" />
<line x1="30" y1="140" x2="30" y2="28" stroke="currentColor" />
<line x1="30" y1="75" x2="335" y2="75" stroke="currentColor" stroke-dasharray="5,4" stroke-opacity="0.6" />
<text x="300" y="71" font-size="10">capacity</text>
<polyline points="30,140 30,120 80,120 80,95 130,95 130,60 180,60 180,38 240,38 240,115 330,115" fill="none" stroke="currentColor" stroke-width="2.5" />
<text x="150" y="32" font-size="10">beyond capacity</text>
<text x="250" y="108" font-size="10">recovery</text>
<text x="300" y="155" font-size="10">time</text>
</g>

<g transform="translate(390,225)">
<rect x="0" y="0" width="350" height="175" fill="none" stroke="currentColor" stroke-opacity="0.4" />
<text x="10" y="16" font-weight="bold">Soak (svg_diagram)</text>
<line x1="30" y1="140" x2="335" y2="140" stroke="currentColor" />
<line x1="30" y1="140" x2="30" y2="28" stroke="currentColor" />
<line x1="30" y1="50" x2="335" y2="50" stroke="currentColor" stroke-dasharray="5,4" stroke-opacity="0.6" />
<text x="300" y="46" font-size="10">capacity</text>
<polyline points="30,140 45,95 330,95" fill="none" stroke="currentColor" stroke-width="2.5" />
<polyline points="45,130 330,62" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="2,3" />
<text x="60" y="88" font-size="10">sustained load, hours to days</text>
<text x="170" y="118" font-size="10">resource trend (leak)</text>
<text x="300" y="155" font-size="10">time</text>
</g>
</svg>

**Key Points**

- Performance testing characterizes; load testing validates; stress testing explores limits; soak testing validates endurance.
- The four types share tooling and instrumentation but differ in workload shape and in what counts as a pass.
- In robotics, timing correctness (deadlines and jitter) is a first-class property alongside throughput.

---

### 2. Why Robotics Differs from Web-Style Performance Testing

Generic performance engineering guidance focuses on request/response servers. Robotic and automation systems add constraints that change how tests are designed.

| Characteristic | Consequence for Testing |
| --- | --- |
| **Closed physical loop** | Latency and jitter affect stability and safety, not just user experience. A delayed velocity command can cause oscillation or collision. |
| **Hard and soft deadlines** | Averages are meaningless. Tail latency (p99, p99.9, max) and deadline-miss counts matter. |
| **Periodic workloads** | Load is dominated by fixed-rate streams (1 kHz control, 30 Hz camera, 10 Hz lidar), not random arrivals. Load scales with sensor count and rates. |
| **Heterogeneous compute** | CPU, GPU, NPU, microcontrollers, and PLCs each need their own measurement approach. |
| **Resource-constrained edge hardware** | Thermal throttling, power modes, and memory limits matter, and results on a developer laptop do not transfer. |
| **Non-determinism sources** | DDS discovery, Wi-Fi roaming, garbage collection, page faults, CPU frequency scaling, and scheduler preemption all inject variability. |
| **Sim-to-real gap** | Simulation scales cheaply but may not reproduce real-time behavior, so results need calibration against hardware. |
| **Safety implications** | Stress on real robots needs physical safeguards (e-stop, tethering, speed limits). Safety-rated functions must fail to a safe state. |
| **Long-lived deployment** | Robots run for weeks without reboot, so slow leaks and rollovers are practical failures. |

**Key Points**

- Treat timing distributions as the primary data, and report percentiles and maxima.
- Always record the hardware, kernel, scheduler, power mode, and network configuration with every result, because they are part of the experiment.

---

### 3. Metrics, Budgets, and Mathematical Foundations

#### 3.1 Metric Catalog

| Category | Metric | Notes |
| --- | --- | --- |
| **Latency** | End-to-end (sensor timestamp → actuator command), per-stage (driver, filter, planner, controller), service call RTT | Measure with synchronized or single-host clocks. |
| **Jitter** | Period deviation, wake-up latency, inter-arrival variance | Histograms are more informative than standard deviation. |
| **Throughput** | Messages/s, frames/s, missions/h, picks/min, API requests/s | Report sustained throughput, not bursts. |
| **Timeliness** | Deadline miss ratio, overrun count, QoS deadline events | Count every miss, even if rare. |
| **Resource** | CPU per core, memory (RSS, PSS), GPU utilization/memory, disk I/O, network bandwidth, file descriptors, threads | Per-process and system-wide. |
| **Loss/integrity** | Message loss, out-of-order delivery, duplicate count, queue overflows | Compare sent and received counters. |
| **Recovery** | Time to resume nominal after fault, reconnection time, restart time | Key stress metric. |
| **Startup** | Time from power-on to operational readiness | Often a hidden regression. |
| **Energy/thermal** | Power draw, battery drain rate, SoC temperature, throttle events | Critical for mobile robots and embedded GPUs. |
| **Sim-specific** | Real-time factor (RTF), simulation step overrun | RTF below 1.0 means simulated time runs slower than wall-clock time. |

#### 3.2 Illustrative Performance Budgets

These are example targets for discussion, not standards. Real budgets derive from control stability analysis, safety analysis, and product requirements.

| Path | Example Budget |
| --- | --- |
| Servo/torque control loop period | 1 ms with max jitter ≤ 100 µs |
| Joint trajectory controller update | 1–10 ms period, zero overruns in test window |
| Lidar → obstacle costmap update | p99 ≤ 50 ms |
| Camera → object detection result | p99 ≤ 100 ms at 30 FPS without frame drop beyond 0.1% |
| Fleet task assignment API | p95 ≤ 300 ms, error rate ≤ 0.5% at 50 robots |
| Emergency stop → actuator inhibit | Fixed by safety analysis; verified on safety hardware, not general-purpose load tests |

#### 3.3 Essential Equations

**Why percentiles, not means.** Latency distributions are typically skewed with long tails. The mean hides rare large values that cause deadline misses.

**Throughput:**

$$X = \frac{N_{completed}}{T_{window}}$$

**Little's Law** relates average number of items in a system $L$, arrival rate $\lambda$, and average time in system $W$. It holds for stable systems regardless of distribution, and is useful for sizing queues and checking measurements for consistency:

$$L = \lambda W$$

Example: a perception queue receiving 30 frames/s with an average residence time of 50 ms holds on average $L = 30 \times 0.05 = 1.5$ frames.

**Why latency explodes near saturation.** For an M/M/1 queue (a simplified model with random arrivals and a single server), the mean time in system is

$$W = \frac{1}{\mu - \lambda} = \frac{1}{\mu(1-\rho)}, \quad \rho = \frac{\lambda}{\mu}$$

As utilization $\rho$ approaches 1, $W$ grows without bound. Real systems deviate from this model, but the knee shape is widely observed [Inference: the exact utilization at which the knee appears depends on workload variability and system design].

**Period jitter** for the $k$-th sample, with ideal period $T$ and actual timestamps $t_k$:

$$J_k = \left| (t_{k+1} - t_k) - T \right|$$

**Deadline miss ratio:**

$$\rho_{miss} = \frac{N_{miss}}{N_{total}}$$

**Processor utilization and the rate-monotonic bound.** For $n$ independent periodic tasks with worst-case execution time $C_i$ and period $T_i$:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

Under rate-monotonic fixed-priority preemptive scheduling with deadlines equal to periods, the Liu and Layland sufficient (not necessary) schedulability bound is

$$U \le n\left(2^{1/n} - 1\right)$$

which approaches $\ln 2 \approx 0.693$ as $n$ grows. The bound assumes independent tasks, no blocking, and negligible context-switch cost. Real robot software violates these assumptions through shared resources and priority inversion, so measured timing remains necessary.

**Response-time analysis** gives an exact check for fixed-priority tasks. The response time $R_i$ of task $i$ is the smallest fixed point of

$$R_i = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks. Iterate from $R_i = C_i$ until convergence; the task meets its deadline if $R_i \le D_i$.

**Universal Scalability Law (USL)** models throughput $C(N)$ as concurrency or fleet size $N$ grows, with contention $\alpha$ and coherency (crosstalk) penalty $\beta$:

$$C(N) = \frac{N}{1 + \alpha (N-1) + \beta N (N-1)}$$

Fit $\alpha$ and $\beta$ to load test data to estimate where adding robots or workers stops helping.

**Sample size for rare events.** To observe at least one event of probability $p$ per sample with confidence 95% requires

$$n \ge \frac{\ln 0.05}{\ln(1-p)} \approx \frac{3}{p}$$

To have a 95% chance of seeing a 1-in-1000 deadline miss, collect roughly 3,000 samples. A 1 kHz control loop produces that in 3 seconds, but a 10 Hz planner needs about 5 minutes. A p99.9 claim from 200 samples is statistically unsupported.

**Confidence interval for a mean** over $n$ repeated runs with sample mean $\bar{x}$ and standard deviation $s$:

$$\bar{x} \pm t_{\alpha/2,\,n-1}\,\frac{s}{\sqrt{n}}$$

**Time to resource exhaustion** from a fitted growth slope $m$ (for example MB/hour), current usage $M_0$, and limit $M_{limit}$:

$$T_{exhaust} = \frac{M_{limit} - M_0}{m}$$

**Key Points**

- Always report p50, p95, p99, p99.9, and max, plus the sample count.
- Distinguish latency (time per item) from throughput (items per time). Systems can trade one for the other.
- Use analytical models (Little's Law, USL, response-time analysis) to sanity-check measurements and to predict scaling.

---

### 4. Test Architecture and Environments

#### 4.1 Test Harness Pipeline

```mermaid
flowchart LR
    WG["Workload Generator<br/>rosbag replay, simulated robots, Locust"] --> SUT["System Under Test<br/>nodes, controllers, brokers, PLC"]
    FI["Fault and Resource Injector<br/>stress-ng, tc netem, cgroups"] --> SUT
    SUT --> OBS["Observability<br/>ros2_tracing, Prometheus, perf, logs"]
    OBS --> AN["Analysis<br/>percentiles, regression, leak detection"]
    AN --> GATE{"Budget Gate"}
    GATE -->|pass| REP["Report and Baseline Update"]
    GATE -->|fail| ISS["Fail Build and Open Defect"]
```

#### 4.2 Test Environment Tiers

| Tier | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Microbenchmark** | Single function or node benchmarked in isolation (Google Benchmark, `pytest-benchmark`, ROS 2 `performance_test`) | Fast, repeatable, per-commit | Misses system interaction |
| **Software-in-the-Loop (SIL)** | Full software stack against simulated sensors/actuators (Gazebo, Isaac Sim, Webots) | Cheap to scale to many robots, safe stress | Sim fidelity and RTF affect results |
| **Processor-in-the-Loop (PIL)** | Production compute module runs the stack against simulated I/O | Real CPU/GPU, real thermal behavior | Needs hardware rigs |
| **Hardware-in-the-Loop (HIL)** | Real controllers/PLCs with simulated plant or load emulators | Real timing on target hardware | Costly, limited scale |
| **On-robot / on-line** | Full physical system | Highest fidelity | Slow, risky, hard to repeat |
| **Fleet/backend** | Cloud or edge services, brokers, databases with simulated robots | Scales to thousands of clients | Network realism required |

A reasonable strategy runs microbenchmarks and light performance gates on every commit, load tests nightly in SIL or on a perf rig, stress tests before releases, and soak tests on hardware weekly or per release candidate [Inference: cadence depends on rig availability and risk].

#### 4.3 Reproducible Measurement Environment

Variability in the test environment can dominate the result. Control it explicitly:

```bash
# CPU frequency: avoid dynamic scaling during measurements
sudo cpupower frequency-set -g performance

# Check for thermal throttling (Intel) or use platform tools (tegrastats on Jetson)
grep MHz /proc/cpuinfo | head

# Disable swap during measurements to avoid hidden latency
sudo swapoff -a

# Isolate cores for the real-time loop (kernel command line, requires reboot):
#   isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3

# Run a process with SCHED_FIFO priority 80 pinned to core 2
sudo chrt -f 80 taskset -c 2 ./control_loop

# Allow memory locking for real-time processes
ulimit -l unlimited
```

Also record the kernel version and whether it is PREEMPT_RT, DDS/RMW implementation and version, container limits, GPU power mode (`nvpmodel` on Jetson), and the network topology. Behavior varies by platform, so validate each setting on the target.

**Key Points**

- Separate the load generator from the SUT onto different cores or hosts, and verify the generator is not the bottleneck.
- Pin or record every configuration variable so that two runs can be compared.
- Warm up the system (JIT, caches, DDS discovery, GPU kernels) and exclude the warm-up window from statistics.

---

### 5. Performance Testing

#### 5.1 Methodology

1. **Define SLOs** per path (see the budget table above).
2. **Establish a baseline** on a known-good build and hardware configuration.
3. **Isolate stages**: measure per-stage latency so regressions can be localized.
4. **Warm up, then measure** a fixed window large enough for tail statistics.
5. **Repeat** runs (at least 5–10) to estimate run-to-run variance.
6. **Compare** to baseline with a statistical test (see Section 12).
7. **Archive** raw samples, not only summaries.

#### 5.2 Measuring ROS 2 Topic Latency and Jitter

The following node publishes a monotonic timestamp at a fixed rate, receives it through the middleware, and computes latency and period jitter. On Linux, `CLOCK_MONOTONIC` (exposed by `time.monotonic_ns()`) is shared across processes on one host, so this works for publisher and subscriber in separate processes. For cross-host measurements, clocks must be synchronized (PTP or chrony), and the measurement error is bounded by the synchronization accuracy.

**Example**

```python
#!/usr/bin/env python3
"""ROS 2 topic latency/jitter probe (single host, monotonic clock)."""
import sys
import time

import numpy as np
import rclpy
from rclpy.node import Node
from rclpy.qos import HistoryPolicy, QoSProfile, ReliabilityPolicy
from std_msgs.msg import Int64


class LatencyProbe(Node):
    def __init__(self, rate_hz=100.0, duration_s=60.0, warmup_s=5.0):
        super().__init__("latency_probe")
        qos = QoSProfile(
            reliability=ReliabilityPolicy.RELIABLE,
            history=HistoryPolicy.KEEP_LAST,
            depth=10,
        )
        self.pub = self.create_publisher(Int64, "probe", qos)
        self.sub = self.create_subscription(Int64, "probe", self.on_msg, qos)
        self.timer = self.create_timer(1.0 / rate_hz, self.on_timer)

        self.period_ns = int(1e9 / rate_hz)
        self.warmup_s = warmup_s
        self.duration_s = duration_s
        self.t0 = time.monotonic()

        self.sent_measured = 0
        self.lat_us = []
        self.arrivals_ns = []
        self.done = False

    def _measuring(self):
        return time.monotonic() - self.t0 >= self.warmup_s

    def on_timer(self):
        elapsed = time.monotonic() - self.t0
        if elapsed > self.warmup_s + self.duration_s:
            self.done = True
            return
        if self._measuring():
            self.sent_measured += 1
        msg = Int64()
        msg.data = time.monotonic_ns()
        self.pub.publish(msg)

    def on_msg(self, msg):
        now = time.monotonic_ns()
        if not self._measuring():
            return
        self.lat_us.append((now - msg.data) / 1e3)
        self.arrivals_ns.append(now)

    def report(self):
        lat = np.array(self.lat_us)
        if lat.size == 0:
            print("No samples collected")
            return 1
        gaps = np.diff(np.array(self.arrivals_ns))
        jitter_us = np.abs(gaps - self.period_ns) / 1e3 if gaps.size else np.array([0.0])
        loss = 1.0 - lat.size / max(self.sent_measured, 1)
        pct = lambda a, q: float(np.percentile(a, q))
        print(f"samples={lat.size} sent={self.sent_measured} loss={loss:.4%}")
        print("latency_us  p50={:.0f} p90={:.0f} p99={:.0f} p99.9={:.0f} max={:.0f}".format(
            pct(lat, 50), pct(lat, 90), pct(lat, 99), pct(lat, 99.9), lat.max()))
        print("jitter_us   p50={:.0f} p99={:.0f} max={:.0f}".format(
            pct(jitter_us, 50), pct(jitter_us, 99), jitter_us.max()))
        return 0


def main():
    rclpy.init()
    node = LatencyProbe(rate_hz=100.0, duration_s=60.0, warmup_s=5.0)
    try:
        while rclpy.ok() and not node.done:
            rclpy.spin_once(node, timeout_sec=0.1)
    finally:
        rc = node.report()
        node.destroy_node()
        rclpy.shutdown()
    sys.exit(rc)


if __name__ == "__main__":
    main()
```

**Output**

The values below are illustrative, not measured results.

```text
samples=5999 sent=6000 loss=0.0167%
latency_us  p50=210 p90=280 p99=640 p99.9=2150 max=4870
jitter_us   p50=45 p99=380 max=4600
```

**Notes on the example**

- A Python probe has its own scheduling noise, so it suits soft real-time paths. For tight loops, use a C++ probe or `ros2_tracing`.
- Running publisher and subscriber in one process may pass through the RMW layer or may use intra-process shortcuts depending on configuration. Use separate processes and the same QoS as production for realistic numbers.
- Use `ros2 topic hz`, `ros2 topic bw`, and `ros2 topic delay` (for messages with a header stamp) for quick checks.

#### 5.3 Measuring Scheduler and Control-Loop Jitter

`cyclictest` from the `rt-tests` package measures wake-up latency, which is a lower bound on achievable timing for a periodic real-time thread.

```bash
# 10-minute run, one measurement thread per CPU, SCHED_FIFO priority 80,
# 1000 us interval, memory locked, histogram up to 400 us
sudo cyclictest --mlockall --smp --priority=80 --interval=1000 \
                --duration=10m --histogram=400 --quiet
```

Run it while the system is loaded (for example, with `stress-ng`, see Section 7) to see worst-case scheduling latency under contention. Option names can vary slightly by version, so check `cyclictest --help` on the target.

#### 5.4 Tracing a Pipeline End to End

`ros2_tracing` (LTTng-based) records callback start/end, message publish/take, and executor events with low overhead, so per-callback durations and message-to-callback delays can be computed offline.

```bash
# Start tracing a session, run the workload, stop
ros2 trace --session-name perf_run --path ./traces
# ... run the system and workload in other terminals ...
# Stop tracing with Ctrl+C, then analyze with tracetools_analysis (Python/Jupyter)
```

For CPU-bound hot spots, use `perf record -g` with flame graphs. For GPU pipelines, use NVIDIA Nsight Systems or `tegrastats` on Jetson platforms.

#### 5.5 Microbenchmarks

Benchmark deterministic algorithm kernels (point-cloud filters, kinematics solvers, state estimators) under pinned inputs, preferably per commit. For C++, Google Benchmark produces repeated-run statistics. For Python, `pytest-benchmark` provides comparable functionality. Fix input data, disable frequency scaling, and compare against stored baselines.

**Key Points**

- Measure each stage separately and also the whole path.
- Use the same message sizes, QoS profiles, and rates as production.
- Keep raw samples for later re-analysis.

---

### 6. Load Testing

#### 6.1 What "Load" Means in Robotics

| Load Dimension | Example Parameters |
| --- | --- |
| **Sensor data volume** | Number of cameras, point cloud density, lidar rate, image resolution |
| **Fleet size** | Number of robots connected to a fleet manager, broker, or map server |
| **Mission/task rate** | Orders per hour, task assignments per second |
| **Concurrent operators/clients** | Dashboards, teleoperation sessions, APIs |
| **Graph size** | Number of ROS 2 nodes, topics, and participants (affects discovery traffic) |
| **Control channels** | Number of EtherCAT slaves, OPC UA subscriptions, Modbus polls, PLC I/O points |
| **Simulation scale** | Number of simulated robots or agents in a single world |

#### 6.2 Workload Models

- **Closed workload:** a fixed number of clients, each waiting for a response before issuing the next request. Latency inflation reduces the offered load, which can mask problems.
- **Open workload:** requests arrive on a schedule independent of response time (like real periodic sensors or independent robots). Open models expose queue growth honestly.
- **Coordinated omission:** a closed-loop generator that pauses while waiting for a slow response under-samples exactly the slow period, so measured percentiles look better than reality. Prefer open or rate-scheduled generation, or correct for omission with tools that support it (for example, wrk2-style scheduling, k6 arrival-rate executors).

Robot telemetry is naturally an open, periodic workload, so generate it on a fixed schedule.

#### 6.3 Load Test Procedure

1. Derive expected and peak load from the deployment plan (fleet size, rates).
2. Script realistic workloads (mission mixes, sensor rates, message sizes).
3. Ramp up in steps, holding each step long enough to reach steady state.
4. Record latency percentiles, error rate, and resource utilization at each step.
5. Identify the **knee** (where p99 diverges) and the **capacity** (highest load meeting SLOs).
6. Compute headroom: $\text{headroom} = \frac{\text{capacity} - \text{peak load}}{\text{peak load}}$.

#### 6.4 Example: Fleet Management REST API with Locust

**Example**

```python
# locustfile.py
import random
from locust import HttpUser, between, events, task


class FleetOperator(HttpUser):
    wait_time = between(1, 3)

    def on_start(self):
        r = self.client.post(
            "/api/v1/auth/token",
            json={"client_id": "load-test", "client_secret": "change-me"},
            name="auth",
        )
        token = r.json().get("access_token", "")
        self.headers = {"Authorization": f"Bearer {token}"}

    @task(5)
    def list_robots(self):
        self.client.get("/api/v1/robots", headers=self.headers, name="robots:list")

    @task(3)
    def dispatch_mission(self):
        payload = {
            "robot_group": "amr",
            "pickup": f"S{random.randint(1, 200)}",
            "dropoff": f"D{random.randint(1, 50)}",
            "priority": random.choice([1, 2, 3]),
        }
        self.client.post("/api/v1/missions", json=payload,
                         headers=self.headers, name="missions:create")

    @task(1)
    def fetch_map(self):
        self.client.get("/api/v1/maps/current", headers=self.headers, name="maps:get")


@events.quitting.add_listener
def enforce_slo(environment, **kwargs):
    stats = environment.stats.total
    if stats.fail_ratio > 0.01:
        print("SLO violation: failure ratio > 1%")
        environment.process_exit_code = 1
    elif stats.get_response_time_percentile(0.95) > 300:
        print("SLO violation: p95 > 300 ms")
        environment.process_exit_code = 1
    else:
        environment.process_exit_code = 0
```

```bash
locust -f locustfile.py --headless -u 500 -r 25 -t 15m \
       --host https://fleet.example.test --csv results
```

The listener turns the SLO into an exit code, so a CI job fails automatically when budgets are violated.

#### 6.5 Example: Simulating Robot Telemetry over MQTT

Fleet interfaces commonly use MQTT (for example, VDA 5050-style AGV communication or custom telemetry). The sketch below generates open-loop telemetry from N simulated robots using the `paho-mqtt` 2.x API.

```python
import json
import random
import threading
import time

import paho.mqtt.client as mqtt


def robot(robot_id, host, rate_hz, stop):
    client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=f"sim-{robot_id}")
    client.connect(host, 1883, keepalive=30)
    client.loop_start()
    period = 1.0 / rate_hz
    next_t = time.monotonic()
    seq = 0
    while not stop.is_set():
        payload = json.dumps({
            "id": robot_id, "seq": seq, "ts_ns": time.time_ns(),
            "x": random.uniform(0, 100), "y": random.uniform(0, 100),
            "battery": random.uniform(20, 100),
        })
        client.publish(f"fleet/{robot_id}/telemetry", payload, qos=1)
        seq += 1
        next_t += period                       # fixed schedule, not "sleep(period)"
        time.sleep(max(0.0, next_t - time.monotonic()))
    client.loop_stop()
    client.disconnect()


def run(n_robots=200, host="broker.example.test", rate_hz=5.0, duration_s=600):
    stop = threading.Event()
    threads = [threading.Thread(target=robot, args=(f"r{i:04d}", host, rate_hz, stop))
               for i in range(n_robots)]
    for t in threads:
        t.start()
    time.sleep(duration_s)
    stop.set()
    for t in threads:
        t.join()


if __name__ == "__main__":
    run()
```

Python threads are limited by the interpreter's global lock, so for thousands of clients use asyncio-based clients, multiple processes, or a purpose-built MQTT load tool. Always check that the generator host's CPU is not saturated, because a saturated generator caps the measured throughput and invalidates the result. Measure end-to-end latency with a separate subscriber that compares the embedded timestamp to its receive time (clock synchronization required across hosts).

#### 6.6 Scaling Behavior of ROS 2 Graphs

With default distributed discovery, the amount of discovery traffic and per-participant state can grow superlinearly with the number of participants. The effect varies by RMW implementation, QoS, and network configuration. Mitigations include:

- DDS discovery servers (Fast DDS Discovery Server) or equivalent mechanisms.
- Namespaces plus separate `ROS_DOMAIN_ID` values or network segments per robot.
- Limiting discovery to localhost or specific peers (`ROS_AUTOMATIC_DISCOVERY_RANGE`, `ROS_STATIC_PEERS`, depending on distribution).
- Bridges (for example, Zenoh-based) for fleet-wide communication.

Load tests should therefore sweep the number of nodes or robots and plot discovery time, CPU, and network bandwidth versus participant count, then fit the USL to estimate limits.

#### 6.7 Replaying Recorded Sensor Data as Workload

```bash
# Replay a recorded bag at 2x speed in a loop to raise load on perception
ros2 bag play ./warehouse_run_01 --rate 2.0 --loop

# Replay with simulated clock to keep timestamps consistent
ros2 bag play ./warehouse_run_01 --clock
```

Use recorded data to preserve realistic message sizes and content (point clouds with real density, images with real compression). Scale load by replaying multiple copies under different namespaces or increasing the rate. Replay is not a faithful reproduction of closed-loop behavior, because the robot's actions do not influence the replayed sensors.

**Key Points**

- Use open, rate-scheduled workloads for periodic robot data.
- Step the load and plot latency percentiles versus load to find the knee, not just a pass/fail at one level.
- Validate the load generator before trusting any result from it.

---

### 7. Stress Testing

#### 7.1 Objectives

Stress testing deliberately exceeds design limits to determine:

1. The **breakpoint** and the dominant bottleneck.
2. The **failure mode**: graceful degradation, silent corruption, hang, crash, or unsafe behavior.
3. **Safety behavior**: does the system reach a safe state when the performance contract is violated?
4. **Recovery**: does it return to nominal automatically, and how long does it take?
5. **Observability**: do alarms and diagnostics report the condition?

#### 7.2 Stress Categories

| Category | Technique | Example in Robotics |
| --- | --- | --- |
| **Load ramp to failure** | Increase workload past capacity | Add robots until the fleet manager drops tasks |
| **Spike** | Sudden multiple of normal load | 10x mission requests in 5 seconds |
| **CPU starvation** | Competing busy loops, restricted CPU quota | Perception and planning share a CPU with a runaway process |
| **Memory pressure** | Allocate memory, cgroup limits | Memory limit forces allocation failures or OOM kill |
| **I/O saturation** | Disk writes, rosbag recording at max rate | Logging blocks the real-time thread |
| **Network degradation** | Latency, jitter, loss, bandwidth cap, partition | Wi-Fi roaming gaps, congested factory network |
| **Sensor flood/corruption** | Burst or malformed messages | Lidar driver emits 5x rate; NaN-filled point clouds |
| **Component failure** | Kill or hang nodes, drop drivers | Localization node crashes mid-mission |
| **Clock disturbance** | Step or skew system time | NTP/PTP jump during operation |
| **Thermal/power** | Heat soak, reduced power mode, brown-out | GPU throttling under sustained inference |

#### 7.3 Expected Degradation Behavior

A robust system sheds load deliberately rather than failing arbitrarily. The following state machine shows a typical target behavior:

```mermaid
stateDiagram-v2
    [*] --> Nominal
    Nominal --> Degraded: load exceeds capacity
    Degraded --> Nominal: load recedes
    Degraded --> SafeStop: deadline misses exceed threshold
    SafeStop --> Recovering: operator reset or automatic recovery
    Recovering --> Nominal: health checks pass
    SafeStop --> [*]
```

Mechanisms to verify under stress:

- **Backpressure and bounded queues:** `KEEP_LAST` history with limited depth drops old data instead of growing unbounded.
- **Load shedding:** skip low-priority work (reduce camera frame rate, lower planner frequency).
- **Watchdogs and heartbeats:** detect stalled nodes and trigger safe states.
- **QoS Deadline and Lifespan:** the middleware reports missed update deadlines through events.
- **Timeouts and retries with backoff:** avoid retry storms during recovery.

Example of subscribing to deadline-miss events in `rclpy`. The module path for event callbacks differs between ROS 2 distributions, so verify on the target version:

```python
from rclpy.duration import Duration
from rclpy.qos import QoSProfile
from sensor_msgs.msg import Imu

try:
    from rclpy.event_handler import SubscriptionEventCallbacks      # newer distributions
except ImportError:
    from rclpy.qos_event import SubscriptionEventCallbacks          # older distributions

qos = QoSProfile(depth=10, deadline=Duration(seconds=0, nanoseconds=20_000_000))  # 20 ms
callbacks = SubscriptionEventCallbacks(
    deadline=lambda info: node.get_logger().warn(
        f"IMU deadline missed, total_count={info.total_count}")
)
node.create_subscription(Imu, "imu", on_imu, qos, event_callbacks=callbacks)
```

#### 7.4 Resource Starvation and Fault Injection Script

**Example**

```bash
#!/usr/bin/env bash
# stress_run.sh: apply controlled resource and network stress while a workload runs.
set -euo pipefail
IFACE="${1:-eth0}"

cleanup() {
  sudo tc qdisc del dev "$IFACE" root 2>/dev/null || true
  pkill stress-ng 2>/dev/null || true
}
trap cleanup EXIT

echo "[1/3] CPU contention: 4 workers at 90% load for 5 minutes"
stress-ng --cpu 4 --cpu-load 90 --timeout 5m --metrics-brief &
sleep 330; wait || true

echo "[2/3] Memory pressure: 2 workers using 60% of RAM for 5 minutes"
stress-ng --vm 2 --vm-bytes 60% --timeout 5m --metrics-brief &
sleep 330; wait || true

echo "[3/3] Network degradation: 50 ms delay (+/-20 ms), 2% loss for 5 minutes"
sudo tc qdisc add dev "$IFACE" root netem delay 50ms 20ms loss 2%
sleep 300
sudo tc qdisc del dev "$IFACE" root

echo "Stress phases complete. Check recovery metrics."
```

Limit the resources of the SUT process group itself with systemd (requires appropriate privileges):

```bash
# Run the navigation stack with 2 GB memory cap and 200% CPU quota (2 cores)
sudo systemd-run --scope -p MemoryMax=2G -p CPUQuota=200% \
    ros2 launch my_robot_bringup navigation.launch.py
```

Run the workload and the probe from Section 5 concurrently while each stress phase is active, and record how latency percentiles, loss, and node health change. Always run the stress tooling on the target host in an isolated test network. `tc netem` on a shared interface affects all traffic on it.

#### 7.5 Safety Precautions on Physical Systems

- Keep a hardware emergency stop within reach, and verify it before every session.
- Limit speed, force, and workspace during stress runs (tethered or caged where possible).
- Do not stress certified safety functions beyond their specification on production hardware. Verify them with their own certified procedure instead.
- Run destructive scenarios first in simulation or on a HIL rig, then selectively on hardware.
- Define abort criteria up front (for example, temperature limit, unexpected motion, current limit).

#### 7.6 Pass Criteria for Stress Tests

Stress tests do not require meeting normal SLOs at overload. Typical criteria are:

- No crash, hang, or data corruption of persistent state.
- The system transitions to a defined degraded or safe state, with correct alarms.
- No unsafe actuator command is emitted.
- Full recovery to nominal SLOs within a stated time after the stress ends.
- No residual damage (for example, queues drained, no zombie processes, no stuck locks).

**Key Points**

- The most valuable output of a stress test is the failure mode, not the breakpoint number.
- Always test recovery, not only failure.
- Make stress reproducible by scripting injectors and recording seeds and timings.

---

### 8. Soak (Endurance) Testing

#### 8.1 Purpose and Duration

Soak testing runs the system at realistic sustained load for long periods to expose time-dependent defects. Typical durations range from 8 hours (overnight) to several weeks. Choose the duration so it covers the longest relevant cycle: a full battery charge cycle, a daily log rotation, or the longest time between deployments or reboots.

#### 8.2 Failure Modes Targeted

| Failure Mode | Symptom | Detection Method |
| --- | --- | --- |
| **Memory leak** | RSS grows steadily | Slope fit on RSS/PSS time series |
| **File descriptor / socket leak** | `Too many open files`, connection failures | Track `num_fds`, `lsof` counts |
| **Thread or process leak** | Thread count grows, zombie processes | `num_threads`, process table |
| **Shared-memory/IPC leak** | `/dev/shm` fills, DDS participant failures | Monitor `/dev/shm` and IPC resources |
| **Disk exhaustion** | Logs, rosbags, databases fill the disk | Disk usage trend, inode usage |
| **Queue/cache growth** | Latency rises over hours | Latency percentiles per hour |
| **Clock drift** | Timestamp skew between hosts or against PLC | Compare offsets (PTP/chrony stats) |
| **Counter/timestamp rollover** | Failure at specific elapsed time, such as a 32-bit millisecond counter wrapping after about 49.7 days | Code review plus long-run or accelerated-time test |
| **Certificate/token expiry** | Auth failure after fixed time | Test with short-lived credentials |
| **Performance degradation** | Throughput or latency worsens slowly | Hourly performance probes |
| **Thermal/battery effects** | Throttling, capacity fade | Temperature and power logs |
| **Mechanical wear** | Increasing motor current, backlash, encoder errors | Duty-cycle test on HIL or physical rig |
| **Error accumulation** | Drifting localization, map growth, SLAM memory | Domain-specific consistency checks |

#### 8.3 Soak Test Design

- Use a **realistic, repeating workload** (mission cycles, pick-and-place sequences, periodic sensor streams), not idle time.
- Include **periodic events** that exercise lifecycle code: reconnects, mode switches, map reloads, log rotation, parameter updates.
- Run an **in-band probe** (like the latency probe) on a fixed schedule to detect gradual latency growth.
- Collect **resource metrics** at a modest interval (for example every 10–60 seconds) with small overhead.
- Track **cycle counts** (for example, 10,000 pick cycles) as the soak unit when wear matters more than wall-clock time.
- Consider **accelerated soak:** raise the cycle rate or compress idle periods, accepting reduced realism, to reach long-run behavior faster [Inference: acceleration can hide time-based bugs such as clock drift or timeouts].

#### 8.4 Resource Monitor with Leak Detection

**Example**

```python
#!/usr/bin/env python3
"""Soak monitor: samples process metrics to CSV and flags suspected leaks."""
import csv
import sys
import time

import numpy as np
import psutil


def sample(proc):
    with proc.oneshot():
        mem = proc.memory_info()
        return {
            "rss_mb": mem.rss / 1e6,
            "fds": proc.num_fds(),
            "threads": proc.num_threads(),
            "cpu_pct": proc.cpu_percent(interval=None),
        }


def fit_slope(t_s, y, warmup_frac=0.1):
    """Linear fit of y vs hours after discarding warm-up. Returns slope per hour and R^2."""
    t_h = np.asarray(t_s, dtype=float) / 3600.0
    y = np.asarray(y, dtype=float)
    k = int(len(t_h) * warmup_frac)
    t_h, y = t_h[k:], y[k:]
    if len(t_h) < 10:
        return 0.0, 0.0
    slope, intercept = np.polyfit(t_h, y, 1)
    pred = slope * t_h + intercept
    ss_res = float(np.sum((y - pred) ** 2))
    ss_tot = float(np.sum((y - y.mean()) ** 2))
    r2 = 1.0 - ss_res / ss_tot if ss_tot > 0 else 0.0
    return float(slope), float(r2)


def main(pid, out_csv, interval_s=30, duration_h=24.0):
    proc = psutil.Process(pid)
    proc.cpu_percent(interval=None)  # prime the CPU counter
    t0 = time.monotonic()
    rows = []
    with open(out_csv, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["t_s", "rss_mb", "fds", "threads", "cpu_pct"])
        while time.monotonic() - t0 < duration_h * 3600:
            s = sample(proc)
            t = time.monotonic() - t0
            rows.append((t, s))
            w.writerow([f"{t:.1f}", f"{s['rss_mb']:.2f}", s["fds"], s["threads"], f"{s['cpu_pct']:.1f}"])
            f.flush()
            time.sleep(interval_s)

    t = [r[0] for r in rows]
    # Thresholds are illustrative; tune them to the application's tolerance.
    limits = {"rss_mb": 1.0, "fds": 0.5, "threads": 0.1}   # allowed growth per hour
    failed = False
    for key, limit in limits.items():
        slope, r2 = fit_slope(t, [r[1][key] for r in rows])
        suspect = slope > limit and r2 > 0.8
        print(f"{key}: slope={slope:.3f}/h R2={r2:.2f} -> {'SUSPECT LEAK' if suspect else 'ok'}")
        failed |= suspect
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main(pid=int(sys.argv[1]), out_csv=sys.argv[2])
```

**Output**

The values below are illustrative, not measured results.

```text
rss_mb: slope=3.412/h R2=0.97 -> SUSPECT LEAK
fds: slope=0.000/h R2=0.00 -> ok
threads: slope=0.000/h R2=0.00 -> ok
```

A steady slope with high $R^2$ suggests a leak. Bounded patterns indicate different causes:

- **Plateau after warm-up:** caches or pools reaching steady state, which is normal.
- **Sawtooth:** periodic allocation and release (garbage collection, batch processing), also usually normal. Compare the peaks of successive cycles.
- **Step increases at specific events:** a leak tied to a particular operation (reconnect, map reload). Correlate with event logs.

Estimate the time to failure with $T_{exhaust} = \frac{M_{limit} - M_0}{m}$ to judge severity. A 3.4 MB/h leak on a 2 GB budget with 1.5 GB free fails in roughly 18 days, which matters for a robot expected to run for months.

#### 8.5 Memory and Resource Diagnostic Tools

| Tool | Use | Caveats |
| --- | --- | --- |
| AddressSanitizer / LeakSanitizer | Detect leaks and memory errors in C/C++ builds | Slows execution and raises memory, so it suits CI soak runs but not real-time targets |
| Valgrind (memcheck, massif) | Leak and heap profiling | Very slow, so not suitable for real-time behavior |
| heaptrack, tcmalloc heap profiler | Allocation profiling with lower overhead | Needs build or runtime integration |
| Python `tracemalloc` | Python allocation tracking | Adds overhead |
| `/proc/<pid>/status`, `/proc/<pid>/fd` | Light-weight monitoring | Manual analysis |
| `lsof`, `ss -s` | Socket and file descriptor inspection | Snapshot only |
| `df -h`, `df -i` | Disk and inode usage | Run periodically |
| `chronyc tracking` / PTP stats | Clock offset and drift | Needs a configured time source |

#### 8.6 Soak Test Operations

- Disable screen savers, automatic updates, and unrelated cron jobs on the test host.
- Keep a continuous rolling log with rotation configured, since a soak test can itself fill the disk.
- Define automatic abort conditions (disk above 90%, temperature above limit) to protect hardware.
- Capture a core dump or heap snapshot automatically on failure for post-mortem.
- Store environment details and the build hash with the data.

**Key Points**

- Resource trends with slopes and confidence matter more than single readings.
- Include lifecycle events in the workload, because many leaks happen on reconnect or reconfiguration paths, not steady-state paths.
- Soak failures are often caused by counters, timers, and files, so audit these in code review as well.

---

### 9. Real-Time and Embedded Considerations

#### 9.1 Real-Time Scheduling Concerns

- **Priority inversion:** a high-priority task blocks on a lock held by a lower-priority task preempted by a medium-priority one. Use priority-inheritance mutexes (`PTHREAD_PRIO_INHERIT`) in real-time paths.
- **Dynamic allocation and page faults** in the control loop cause unbounded delays. Pre-allocate memory and call `mlockall`.
- **Logging and I/O** in the real-time thread add latency. Use lock-free queues to a non-real-time thread.
- **Cache and memory-bandwidth contention:** other cores running heavy workloads can inflate WCET even with core isolation. Test with all cores loaded.
- **Interrupt affinity:** steer network and storage interrupts away from isolated cores.
- **Linux PREEMPT_RT** reduces worst-case scheduling latency, but must be validated with `cyclictest` under load on the specific hardware.
- **Executors and callback groups** in ROS 2 affect how callbacks are scheduled. Measure callback latency under multi-threaded executors with contention.

For `ros2_control`, the controller manager's update loop runs at a configured rate. Test with the full controller set, hardware interface, and background load, and check logs for overrun warnings. The wording and behavior of overrun diagnostics differ by version.

#### 9.2 Measurement-Based Timing Analysis

Static WCET analysis is difficult for complex processors, so projects commonly use measurement-based high-water marks under adversarial load, then add a safety margin. Treat any measured maximum as a lower bound on the true WCET [Inference: unobserved worse paths may exist], and combine it with code-level control of loops and allocation.

Use hardware timers or cycle counters (for example `rdtsc` on x86 or the ARM cycle counter, with care for frequency scaling and migration) for fine-grained measurements, and keep instrumentation overhead small.

#### 9.3 PLCs and Industrial Controllers

- Measure the **scan cycle time** (average and maximum) under maximum I/O and logic load. Most PLC runtimes expose cycle time diagnostics.
- Verify that the **watchdog timeout** exceeds the worst-case scan time with margin and that watchdog expiry puts outputs in a defined safe state.
- Test **fieldbus cycle integrity** (for example EtherCAT cycle times, working counter errors, lost frames) under network and CPU stress.
- Test **communication loads** (OPC UA subscription counts and publishing intervals, Modbus poll rates) with simulated clients at expected and peak counts.

#### 9.4 GPU and Edge AI Pipelines

- Measure **inference latency distribution** (not only throughput) with realistic batch sizes and input resolutions.
- Run under **sustained load until thermal equilibrium**, because short benchmarks overstate performance on throttling hardware.
- Monitor **GPU memory** over time and watch for fragmentation or leaks in long runs.
- Track **power mode** and clock settings (`nvpmodel`, `jetson_clocks`, `tegrastats` on Jetson devices; `nvidia-smi` on discrete GPUs).
- Check **pipeline stalls** between CPU preprocessing, host-device copies, and GPU kernels using profiler timelines.

#### 9.5 Network Considerations

- Use `iperf3` for link capacity and `ping`/`mtr` for latency baselines.
- Emulate wireless conditions with `tc netem` (delay, jitter, loss, reordering) and validate reconnection logic.
- Evaluate DDS behavior with large messages (fragmentation), multicast availability, and Wi-Fi power-saving modes.
- Verify QoS profile choice under loss (reliable versus best-effort) and its latency impact.

**Key Points**

- Real-time guarantees come from design (priorities, memory, isolation) and are confirmed by measurement under adversarial load.
- Test on target hardware with production kernel and configuration whenever timing matters.

---

### 10. Workload Generation and Simulation

#### 10.1 Sources of Workload

| Source | Advantages | Drawbacks |
| --- | --- | --- |
| **Recorded data replay** (rosbag2) | Realistic payloads | Not closed loop, finite length |
| **Synthetic generators** (publishers at fixed rates with random payloads) | Fully controllable, scalable | May miss data-dependent cost (for example, dense point clouds) |
| **Physics simulation** (Gazebo, Isaac Sim, Webots) | Closed loop, scenario scripting | Fidelity and RTF limits |
| **Fleet simulators** (lightweight kinematic agents) | Large scale at low cost | Not representative of per-robot compute |
| **Production traffic capture and replay** | Representative mission mixes | Privacy, replay logistics |

#### 10.2 Simulation-Specific Concerns

- Track **real-time factor (RTF)**. When RTF drops below 1.0 under load, the simulator is the bottleneck. Results about the SUT's timing are then invalid unless the system uses simulated time consistently.
- Use **headless** mode for scale and disable rendering where sensors do not need it.
- Decide between **wall-clock time** and **simulated time** (`use_sim_time`) deliberately. Mixed use causes confusing timestamp errors.
- Calibrate: compare a small hardware run against the simulated run to estimate the sim-to-real offset in CPU load and latency.

#### 10.3 Multi-Robot Launch Pattern

Scale test configurations by parameterizing namespaces:

```python
# launch/fleet_sim.launch.py (sketch)
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, OpaqueFunction
from launch_ros.actions import Node


def spawn(context, *args, **kwargs):
    n = int(context.launch_configurations["n_robots"])
    nodes = []
    for i in range(n):
        ns = f"robot_{i:03d}"
        nodes.append(Node(package="my_robot_nav", executable="nav_stack",
                          namespace=ns, parameters=[{"robot_id": ns}]))
    return nodes


def generate_launch_description():
    return LaunchDescription([
        DeclareLaunchArgument("n_robots", default_value="10"),
        OpaqueFunction(function=spawn),
    ])
```

Sweep `n_robots` (10, 20, 50, 100, ...) and capture CPU, memory, discovery time, and latency percentiles at each size.

---

### 11. Observability and Instrumentation

#### 11.1 Layers of Measurement

| Layer | Tools |
| --- | --- |
| **Application metrics** | Custom counters/histograms, ROS 2 `diagnostic_updater`, Prometheus client libraries |
| **Middleware tracing** | `ros2_tracing`/LTTng, DDS vendor monitoring tools |
| **Process and OS** | `psutil`, `/proc`, `pidstat`, `perf`, `bpftrace`/eBPF, `top`/`htop` |
| **Network** | `iperf3`, `tcpdump`/Wireshark, `ss`, `nethogs` |
| **Hardware** | `tegrastats`, `nvidia-smi`, `sensors`, power meters |
| **Visualization** | Grafana, Jupyter notebooks, flame graphs |

#### 11.2 Exporting Metrics to Prometheus

```python
from prometheus_client import Gauge, Histogram, start_http_server

LAT = Histogram("perception_latency_seconds", "Camera to detection latency",
                buckets=[0.01, 0.02, 0.05, 0.08, 0.1, 0.15, 0.2, 0.5])
RSS = Gauge("nav_rss_megabytes", "Navigation process resident memory")

start_http_server(9100)           # Prometheus scrapes http://host:9100/metrics

# In the pipeline callback:
#   LAT.observe(latency_seconds)
# In a periodic task:
#   RSS.set(process.memory_info().rss / 1e6)
```

Choose histogram buckets around the SLO boundaries (for example 80 ms) so the SLO violation rate is directly computable from the data.

#### 11.3 Observer Effect and Clock Synchronization

- Instrumentation consumes CPU and memory, and tracing can perturb timing. Measure the overhead by comparing runs with and without instrumentation, and keep always-on probes lightweight.
- High-volume logging in the hot path distorts the measurement. Log asynchronously and sample.
- For cross-host latency, synchronize clocks with PTP (hardware timestamping if available) or chrony, and record the offset estimate. Latency error cannot be smaller than the clock synchronization error.

**Key Points**

- Instrument first, then test: if a metric is not observable, it cannot be gated.
- Export histograms, not just averages.

---

### 12. Statistical Rigor

#### 12.1 Steady State and Warm-Up

Discard the initial window where caches, DDS discovery, GPU kernels, or JIT compilers are warming up. Detect steady state by checking that a rolling window's median and p99 stop trending. Report the warm-up duration separately because startup performance is itself a metric.

#### 12.2 Percentiles and Histograms

- Store full distributions using a histogram structure with fixed relative error (for example, HdrHistogram) when sample counts are very large.
- Do not average percentiles across runs or hosts. Merge the underlying histograms or raw samples and compute the percentile of the merged data.
- Do not discard "outliers" in real-time systems. The outlier is often the deadline miss that matters.

#### 12.3 Comparing Builds

Run each build several times and compare the distributions of a chosen metric (for example, per-run p99).

```python
import numpy as np
from scipy.stats import mannwhitneyu

baseline_p99 = np.array([5.1, 5.3, 5.0, 5.4, 5.2, 5.1, 5.3])   # ms, per run
candidate_p99 = np.array([5.9, 6.1, 5.8, 6.3, 6.0, 5.9, 6.2])

stat, p = mannwhitneyu(baseline_p99, candidate_p99, alternative="less")
delta = (candidate_p99.mean() - baseline_p99.mean()) / baseline_p99.mean()
print(f"p-value={p:.4f}, relative change={delta:+.1%}")
```

The Mann-Whitney U test does not assume a normal distribution. Combine statistical significance with a minimum effect size (for example, fail the build only for regressions above 10% [Inference: choose per metric based on noise level]), because with many samples tiny differences become "significant".

#### 12.4 Common Statistical Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Reporting the mean only | Hides tail | Report percentiles and max |
| Too few samples for p99.9 | Unsupported claims | Use $n \ge 3/p$ as a minimum guideline |
| Averaging percentiles | Incorrect aggregate | Merge samples or histograms |
| Coordinated omission | Understated latency | Open-loop or rate-scheduled generation |
| Single run | No variance estimate | Repeat and report intervals |
| Ignoring correlated samples | Overconfident intervals | Use blocks or independent runs |
| Mixing warm-up with steady state | Skewed results | Exclude warm-up explicitly |

---

### 13. CI/CD Integration and Gating

#### 13.1 Tiered Strategy

| Tier | Trigger | Content | Typical Duration |
| --- | --- | --- | --- |
| **Commit gate** | Every pull request | Microbenchmarks, short latency probe in SIL | Minutes |
| **Nightly** | Scheduled | Load test on perf rig, resource profile | 1–3 hours |
| **Weekly / release candidate** | Scheduled or tagged | Stress suite with fault injection, soak test on hardware | 12 hours to several days |
| **Pre-deployment** | Before field rollout | Target-hardware validation, long soak | Days |

#### 13.2 Budgets as Code

```json
{
  "latency_p99_ms": 5.0,
  "latency_max_ms": 20.0,
  "loss_ratio": 0.001,
  "cpu_pct_max": 80.0,
  "rss_slope_mb_per_h": 1.0
}
```

```python
#!/usr/bin/env python3
"""Gate: compare measured results against budgets and fail the pipeline on violation."""
import json
import sys

budgets = json.load(open("budgets.json"))
results = json.load(open("results.json"))

failures = []
for metric, limit in budgets.items():
    value = results.get(metric)
    if value is None:
        failures.append(f"{metric}: missing from results")
    elif value > limit:
        failures.append(f"{metric}: {value} exceeds budget {limit}")

for line in failures:
    print("FAIL", line)
print("PASS" if not failures else f"{len(failures)} budget violation(s)")
sys.exit(1 if failures else 0)
```

#### 13.3 Nightly Pipeline Example

```yaml
name: perf-nightly
on:
  schedule:
    - cron: "0 2 * * *"
  workflow_dispatch:

jobs:
  load:
    runs-on: [self-hosted, linux, perf-rig]   # dedicated hardware avoids noisy neighbors
    timeout-minutes: 180
    steps:
      - uses: actions/checkout@v4
      - name: Build
        run: |
          source /opt/ros/humble/setup.bash
          colcon build --packages-up-to my_robot_bringup --cmake-args -DCMAKE_BUILD_TYPE=Release
      - name: Prepare rig
        run: sudo cpupower frequency-set -g performance
      - name: Run load scenario
        run: |
          source install/setup.bash
          ./scripts/run_load_scenario.sh --robots 50 --duration 30m --out results.json
      - name: Enforce budgets
        run: python3 scripts/gate.py
      - name: Archive raw data
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: perf-results
          path: |
            results.json
            traces/
```

Run performance jobs on dedicated, quiet hardware. Shared CI runners create noise that makes regression detection unreliable. Track results over time (for example, in a time-series database) and alert on trend breaks rather than relying only on fixed thresholds.

---

### 14. Pass/Fail Criteria and Reporting

#### 14.1 Example Criteria by Test Type

| Test Type | Example Pass Criteria |
| --- | --- |
| **Performance** | p99 end-to-end latency ≤ budget; zero control-loop overruns in the measurement window; CPU ≤ 70% average on target |
| **Load** | At peak planned load: p95 API latency ≤ 300 ms, error rate ≤ 0.5%, no queue growth over the hold period, at least 20% capacity headroom |
| **Stress** | No crash or unsafe output; defined degradation state entered with alarms; recovery to nominal within 30 s after stress removal; no persistent state corruption |
| **Soak** | RSS, fd, and thread slopes under limits; disk usage under 70% at end; no latency drift beyond 10% between first and last hour; zero unexpected restarts |

#### 14.2 Report Contents

A useful test report includes:

1. Test objective, scope, and SUT version (commit hash, build flags).
2. Environment: hardware, OS and kernel, scheduler settings, RMW and QoS, network topology, clock sync method.
3. Workload description and load profile, with generator validation.
4. Metrics: percentile tables, histograms, time-series plots, resource trends.
5. Comparison to baseline and budgets, with statistical treatment.
6. Anomalies and events with timestamps (alarms, restarts, throttle events).
7. Root-cause analysis for failures, with trace or profile evidence.
8. Conclusions, risks, and recommended actions.
9. Raw data location for reproducibility.

---

### 15. Worked Scenario: Autonomous Mobile Robot Fleet

**Context:** A warehouse deploys up to 50 autonomous mobile robots (AMRs), each running a ROS 2 navigation stack on an embedded GPU module, coordinated by a fleet manager that exposes a REST API and an MQTT telemetry channel.

| Test | Scenario | Load / Condition | Duration | Pass Criteria (illustrative) |
| --- | --- | --- | --- | --- |
| **Performance** | One AMR on target hardware executing a standard route in a replayed environment | Nominal sensor rates (lidar 10 Hz, camera 30 Hz) | 30 min per run, 7 runs | Lidar→costmap p99 ≤ 50 ms; control loop max jitter ≤ 200 µs; zero deadline misses |
| **Load** | 50 simulated AMRs on MQTT plus 40 dashboard users on the REST API | 200 missions/hour, 5 Hz telemetry per robot | 2 hours with step ramp | Task assignment p95 ≤ 300 ms; broker CPU ≤ 70%; no unbounded queue growth; error rate ≤ 0.5% |
| **Stress** | Ramp to 150 simulated AMRs; 10x mission spike; 5% packet loss with 300 ms latency; kill the localization node of 10% of robots | Beyond capacity and faulted | 1 hour plus 30 min recovery | No fleet manager crash; robots without valid localization enter safe stop; nominal SLOs restored within 60 s of stress removal |
| **Soak** | 1 physical AMR plus simulated fleet at 80% of rated load, repeating mission cycles with periodic reconnects | Sustained | 72 hours | RSS slope under 1 MB/h per process; fd and thread counts flat; disk usage under 70%; no latency drift beyond 10%; no restarts |

**Execution flow**

1. Run the performance baseline and store per-run histograms.
2. Build the load profile from the capacity plan and verify the generator's own CPU stays below 60%.
3. Sweep fleet size, fit the USL to throughput versus robots, and locate the knee.
4. Run stress phases with scripted injectors, recording both degradation and recovery.
5. Run the 72-hour soak on the release candidate and analyze slopes with the leak detector.
6. Feed all numbers into budgets-as-code and gate the release.

**Conclusion**

The combination exposes different defects. Performance testing finds a slow costmap update, load testing finds the broker connection limit, stress testing finds missing backpressure on the mission queue, and soak testing finds a leak in the map reload path.

---

### 16. Common Pitfalls and Anti-Patterns

- Testing only on a developer laptop and extrapolating to embedded targets.
- Reporting averages, or p99 from too few samples.
- Letting the load generator saturate or become the bottleneck.
- Closed-loop load generation that hides tail latency (coordinated omission).
- Running on shared or noisy CI hosts and treating the noise as regression.
- Forgetting warm-up, thermal equilibrium, and frequency scaling.
- Skipping recovery verification after stress.
- Soak tests with idle workloads, no lifecycle events, or too short duration.
- Instrumentation that changes the behavior being measured.
- Ignoring simulation RTF and mixing wall-clock and simulated time.
- Stress-testing physical robots without safeguards or abort criteria.
- Discarding outliers instead of investigating them.
- Not archiving raw data, which prevents re-analysis.
- Hard-coding thresholds with no rationale, and never revisiting them as the system evolves.

---

### 17. Practical Checklist

**Before testing**

- Requirements and SLOs defined per path, with budgets in version control.
- Environment pinned and documented (kernel, governor, RMW, QoS, network).
- Load generator validated and isolated from the SUT.
- Observability and clock synchronization in place.
- Safety measures and abort criteria defined for physical tests.

**During testing**

- Warm-up excluded; steady state verified.
- Repeated runs, enough samples for target percentiles.
- Monitor for thermal throttling, disk usage, and generator saturation.
- Record events (alarms, restarts, injections) with timestamps.

**After testing**

- Merge raw samples and compute percentiles correctly.
- Compare to baseline with statistics and effect size thresholds.
- Archive data, traces, and configuration.
- Open defects with trace evidence; update baselines and budgets deliberately.

---

**Related Topics**

- Real-time Linux (PREEMPT_RT) tuning and latency analysis
- ROS 2 QoS policies and their performance impact
- `ros2_tracing` and LTTng analysis workflows
- Hardware-in-the-Loop (HIL) test rig design
- Chaos engineering and fault injection for robotic fleets
- Worst-Case Execution Time analysis and schedulability analysis
- Simulation fidelity, real-time factor, and sim-to-real validation
- Observability stacks (Prometheus, Grafana, OpenTelemetry) for robotics
- Capacity planning and the Universal Scalability Law
- Reliability engineering, MTBF, and long-duration validation
- Energy and thermal testing for mobile and edge robots
- Performance regression detection in CI/CD pipelines
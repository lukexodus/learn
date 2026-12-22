## End to End Latency Chains

An end-to-end latency chain is the ordered sequence of sensing, communication, computation, and actuation steps that turns a physical event into a physical response. In a mobile robot this might run from an obstacle entering a LiDAR field of view to the brake engaging. In an industrial cell it might run from a conveyor photo-eye trigger to the gripper closing. Each step adds delay, and the sum, not any single stage, determines whether the system meets its real-time requirements.

### Core Concepts

#### Cause-Effect Chains

A **cause-effect chain** (also called a processing chain or event chain) is a sequence of tasks, callbacks, or communication hops $\Gamma = (\tau_1 \to \tau_2 \to \dots \to \tau_n)$ in which the output of $\tau_i$ is the input of $\tau_{i+1}$. The first element is usually a sensor-sampling task and the last is an actuator-command task.

Each stage $\tau_i$ is characterized by:

| Symbol | Meaning |
| --- | --- |
| $T_i$ | Activation period (or minimum inter-arrival time) |
| $C_i$ | Worst-case execution time (WCET) |
| $R_i$ | Worst-case response time (release to completion, including preemption and blocking) |
| $R_i^{best}$ | Best-case response time |
| $\phi_i$ | Release offset |
| $r(j)$, $f(j)$ | Release time and finish time of job $j$ |

#### Related Timing Terms

| Term | Definition | Why it differs from end-to-end latency |
| --- | --- | --- |
| Response time | Release to completion of one task | Covers one stage only |
| Jitter | Variation of latency between instances | A chain can have low average latency and high jitter |
| Period / rate | Interval between outputs | A 1 kHz output stream can still be 200 ms stale |
| Throughput | Items processed per second | Pipelining raises throughput without lowering latency |
| Staleness / age | Time since the data was sampled | The freshness measure that matters for control |

#### Timing Semantics: Reaction Time, Data Age, Time Disparity

"End-to-end latency" is ambiguous until the semantics are fixed. Three metrics are widely used, and the automotive timing literature and the AUTOSAR timing extensions formalize the first two.

| Metric | Question answered | Anchor events | Typical use |
| --- | --- | --- | --- |
| **Reaction time** (first-to-first) | How long until a change in the environment first influences an output? | Stimulus → first output that reflects it | Emergency stop, obstacle avoidance |
| **Data age** (last-to-last) | How old is the sensor data behind the current output? | Sample → output computed from it | Feedback control, state estimation |
| **Time disparity** | How far apart in time are the samples fused into one output? | Oldest vs. newest source timestamp | Multi-sensor fusion |

**Reaction time.** For a stimulus at time $t_s$, job $j_1$ is the first job of $\tau_1$ released at or after $t_s$. Each $j_{i+1}$ is the first job of $\tau_{i+1}$ released at or after $f(j_i)$.

$$RT(t_s) = f(j_n) - t_s$$

**Data age.** For an output job $j_n$, trace backward. Each $j_i$ is the latest job of $\tau_i$ that finished at or before $r(j_{i+1})$.

$$DA(j_n) = f(j_n) - r(j_1)$$

**Time disparity.** For a fusion output built from source samples with timestamps $s_1,\dots,s_m$:

$$\Delta_{disp} = \max_k s_k - \min_k s_k$$

**Key Points**

- Reaction time answers "how fast do we respond?" and data age answers "how fresh is what we act on?". Both must be specified before a latency requirement can be verified.
- Tie-breaking matters. If a consumer is released at the same instant a producer finishes, the model must state whether the consumer sees the new value.
- Published research studies how the maximum reaction time and maximum data age relate for a given chain, and some analysis techniques transfer between the two. The exact relationship depends on the communication semantics assumed.

### Anatomy of a Robotic Latency Chain

```mermaid
flowchart LR
    subgraph SENSE["Sensing"]
        A["Physical event"] --> B["Sampling / exposure / scan"]
        B --> C["Sensor firmware + ISP"]
        C --> D["Interface: USB / GigE / CAN / SPI"]
    end
    subgraph COMPUTE["Compute"]
        E["Driver + interrupt + kernel"] --> F["Middleware: serialize + transport + executor"]
        F --> G["Perception"]
        G --> H["Planning"]
        H --> I["Control"]
    end
    subgraph ACT["Actuation"]
        J["Fieldbus: CAN / EtherCAT"] --> K["Drive electronics: current loop"]
        K --> L["Mechanical / brake response"]
    end
    D --> E
    I --> J
```

#### Where Time Goes

The following magnitudes are typical orders of magnitude. [Inference: they are platform-dependent and were not benchmarked here.]

| Latency source | Typical magnitude | Nature |
| --- | --- | --- |
| Spinning LiDAR scan assembly | Up to one rotation (about 100 ms at 10 Hz) | Sampling delay |
| Camera exposure + readout + ISP | About 5–50 ms | Sensor-internal |
| IMU sampling and filtering | About 1–5 ms | Sensor-internal |
| USB / GigE / PCIe transfer | About 1–10 ms | Transport |
| Kernel scheduling latency (PREEMPT_RT, tuned) | Tens to hundreds of µs | OS |
| Kernel scheduling latency (stock, loaded) | Up to several ms or more | OS |
| Middleware (local, small message) | About 0.05–1 ms | Serialization, copy, dispatch |
| Middleware (large point cloud, no zero-copy) | Several ms to tens of ms | Serialization, copy |
| Executor queueing and callback blocking | Bounded by other callbacks' run times | Scheduling |
| Algorithm execution (perception, planning) | Ms to hundreds of ms | Computation |
| CAN frame (8 bytes, 1 Mbit/s) | About 0.11 ms plus arbitration and queueing | Network |
| EtherCAT cycle | About 0.1–1 ms | Network |
| Servo current loop | About 50–100 µs | Actuator electronics |
| Brake or mechanical response | Tens of ms | Physical plant |

#### Chain Timeline Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" font-family="Arial, Helvetica, sans-serif">
<title>End-to-End Latency Chain: LiDAR to Motor (svg_diagram)</title>
<rect width="900" height="330" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">End-to-End Latency Chain: LiDAR to Motor (svg_diagram)</text>
<rect x="20" y="46" width="140" height="58" rx="6" fill="#bfdbfe" stroke="#334155" />
<text x="90" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">LiDAR Driver</text>
<text x="90" y="90" text-anchor="middle" font-size="12" fill="#111111">T=100 R=15</text>
<rect x="200" y="46" width="140" height="58" rx="6" fill="#bbf7d0" stroke="#334155" />
<text x="270" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Obstacle Detect</text>
<text x="270" y="90" text-anchor="middle" font-size="12" fill="#111111">T=100 R=30</text>
<rect x="380" y="46" width="140" height="58" rx="6" fill="#fde68a" stroke="#334155" />
<text x="450" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Local Planner</text>
<text x="450" y="90" text-anchor="middle" font-size="12" fill="#111111">T=50 R=20</text>
<rect x="560" y="46" width="140" height="58" rx="6" fill="#fecaca" stroke="#334155" />
<text x="630" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Velocity Ctrl</text>
<text x="630" y="90" text-anchor="middle" font-size="12" fill="#111111">T=10 R=2</text>
<rect x="740" y="46" width="140" height="58" rx="6" fill="#ddd6fe" stroke="#334155" />
<text x="810" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Motor CAN</text>
<text x="810" y="90" text-anchor="middle" font-size="12" fill="#111111">T=5 R=1</text>
<line x1="160" y1="75" x2="198" y2="75" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<line x1="340" y1="75" x2="378" y2="75" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<line x1="520" y1="75" x2="558" y2="75" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<line x1="700" y1="75" x2="738" y2="75" stroke="#334155" stroke-width="2" marker-end="url(#arrow)" />
<text x="20" y="128" font-size="12" fill="#111111">Times in ms. Each stage contributes up to T (wait for next activation) + R (response time).</text>
<text x="20" y="162" font-size="13" font-weight="bold" fill="#111111">Worst-case contribution per stage, T + R, scaled to the 333 ms total</text>
<rect x="20" y="172" width="297" height="44" fill="#bfdbfe" stroke="#334155" />
<rect x="317" y="172" width="336" height="44" fill="#bbf7d0" stroke="#334155" />
<rect x="653" y="172" width="181" height="44" fill="#fde68a" stroke="#334155" />
<rect x="834" y="172" width="31" height="44" fill="#fecaca" stroke="#334155" />
<rect x="865" y="172" width="15" height="44" fill="#ddd6fe" stroke="#334155" />
<text x="168" y="199" text-anchor="middle" font-size="13" fill="#111111">115</text>
<text x="485" y="199" text-anchor="middle" font-size="13" fill="#111111">130</text>
<text x="743" y="199" text-anchor="middle" font-size="13" fill="#111111">70</text>
<text x="849" y="199" text-anchor="middle" font-size="11" fill="#111111">12</text>
<text x="872" y="199" text-anchor="middle" font-size="10" fill="#111111">6</text>
<line x1="20" y1="232" x2="880" y2="232" stroke="#334155" stroke-width="2" />
<line x1="20" y1="226" x2="20" y2="238" stroke="#334155" stroke-width="2" />
<line x1="880" y1="226" x2="880" y2="238" stroke="#334155" stroke-width="2" />
<text x="450" y="256" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Sum of (T + R) = 333 ms worst-case bound</text>
<text x="450" y="290" text-anchor="middle" font-size="12" fill="#111111">Example simulation run: max reaction time 313 ms, max data age 309 ms (below the bound)</text>
</svg>

### Formal Model

#### Per-Stage Delay and the Additive Bound

For periodic stages that are activated independently (asynchronous activation), each stage can add two kinds of delay:

1. **Sampling delay**: input data arrives just after an activation and waits up to one period $T_i$ for the next one.
2. **Response time** $R_i$: the time from activation to completion of the stage's output.

A conservative bound is therefore:

$$L_{max} \le \sum_{i=1}^{n} \left( T_i + R_i \right)$$

This bound holds for both worst-case reaction time and worst-case data age under these assumptions:

- Communication is implicit, with register (overwrite) semantics.
- Each task reads its inputs at release.
- $R_i \le T_i$, so jobs of the same task do not overlap.

For different semantics (for example, inputs read mid-execution, or queued communication), the bound must be re-derived.

#### Time-Triggered Chains with Offsets

If releases are coordinated so that stage $i+1$ is released just after stage $i$ completes, the sampling wait shrinks to a small slack $\delta_i \ge 0$:

$$L = \sum_{i=1}^{n} R_i + \sum_{i=1}^{n-1} \delta_i$$

Harmonic periods (each period an integer multiple of the next faster one) make this alignment practical. Offsets can be chosen by hand or synthesized by a scheduler.

**Example: offset alignment**

Take a two-stage chain with $T_1 = T_2 = 10$ ms and $R_1 = R_2 = 2$ ms. The bound is $(10+2)+(10+2) = 24$ ms. Let a stimulus arrive just after a release of $\tau_1$ at $t = 0$. Then $\tau_1$ runs at $t = 10$ and finishes at $12$.

| Offset $\phi_2$ | $\tau_2$ releases | First release at or after 12 | Finish | Reaction time |
| --- | --- | --- | --- | --- |
| 1.9 ms | 1.9, 11.9, 21.9 | 21.9 | 23.9 | about 23.9 ms (near the bound) |
| 2.1 ms | 2.1, 12.1, 22.1 | 12.1 | 14.1 | about 14.1 ms |

The same task set differs by almost 10 ms in worst-case latency purely from release alignment.

#### Logical Execution Time (LET)

Under **Logical Execution Time**, a task reads its inputs at its release and publishes its outputs exactly at its logical deadline, typically the end of its period, regardless of when the code finished physically. With deadline equal to period, the per-stage delay is deterministic:

$$L_{LET} \le \sum_{i=1}^{n} 2T_i$$

This is the general bound with $R_i$ replaced by $T_i$. The benefit is that latency no longer depends on execution-time variation, which makes composition and testing easier. The cost is a higher average latency than a physically timed implementation would achieve.

#### Event-Triggered Chains

In event-triggered chains such as ROS 2 subscription callbacks, a stage runs when the previous stage's message arrives. Only the source stage and any timer-driven stages add a sampling wait:

$$L \approx \underbrace{T_{src}}_{\text{source sampling}} + \sum_{i=1}^{n} \left( R_i + Q_i + N_i \right)$$

Here $Q_i$ is queueing and executor wait time and $N_i$ is transport delay. Event-triggering usually lowers latency, but it shifts the risk to load-dependent queueing and to starvation of lower-priority callbacks.

#### Queueing and Little's Law

For a buffer with average arrival rate $\lambda$ and average occupancy $N$, the average wait is:

$$W = \frac{N}{\lambda}$$

**Example.** A camera topic at 30 Hz with a QoS depth of 10 and a consumer slower than the producer can hold 10 queued frames, so $W = 10/30 \approx 0.333$ s. The consumer then processes frames that are about 333 ms old. For streams where freshness matters more than completeness, use a depth of 1.

For a single-server queue under a Poisson-arrival, exponential-service model (M/M/1), the mean sojourn time is $W = \frac{1}{\mu - \lambda}$. It grows sharply as utilization $\rho = \lambda/\mu$ approaches 1. [Inference: real robotics workloads are rarely Poisson, so use this only for qualitative intuition.]

#### Stage Response Time under Fixed-Priority Preemptive Scheduling

For task $\tau_i$ with blocking time $B_i$ and the set $hp(i)$ of higher-priority tasks, the worst-case response time is the smallest fixed point of:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

The iteration starts at $R_i^{(0)} = C_i + B_i$ and stops when $R_i^{(k+1)} = R_i^{(k)}$. It reports a deadline miss if the value exceeds the deadline.

**Example.** A rate-monotonic task set with $(C,T)$ = A(1,5), B(2,10), C(5,20) gives $R_A = 1$, $R_B = 3$, $R_C = 9$ ms. For task C, the iteration is $5 \to 8 \to 9 \to 9$.

```python
import math

def wcrt_fixed_priority(tasks):
    """tasks: list of (name, C, T), sorted from highest to lowest priority. Blocking B=0, D=T."""
    results = {}
    for i, (name, C, T) in enumerate(tasks):
        R = C
        while True:
            R_next = C + sum(math.ceil(R / Tj) * Cj for _, Cj, Tj in tasks[:i])
            if R_next == R:
                results[name] = R
                break
            if R_next > T:
                results[name] = None  # deadline miss
                break
            R = R_next
    return results

print(wcrt_fixed_priority([("A", 1, 5), ("B", 2, 10), ("C", 5, 20)]))
```

**Output**

```plaintext
{'A': 1, 'B': 3, 'C': 9}
```

Network hops need their own response-time analysis. Classic CAN analysis accounts for arbitration, blocking by a lower-priority frame already on the bus, and higher-priority interference. Time-sensitive Ethernet (TSN) scheduled traffic gives deterministic per-hop delays when gate control lists are configured correctly.

### Control-Theoretic Impact of Delay

A pure delay $\tau$ in a feedback loop has transfer function $e^{-s\tau}$. Its magnitude is 1 at all frequencies, but it adds phase lag $-\omega\tau$. At the gain crossover frequency $\omega_c$, the phase margin drops by:

$$\Delta PM = \omega_c \tau \ \text{(radians)}$$

**Example.** A loop with crossover at 5 Hz ($\omega_c = 2\pi \cdot 5 \approx 31.4$ rad/s) and a 20 ms added delay loses $31.4 \times 0.020 \approx 0.63$ rad, about 36°, of phase margin. If the design margin was 60°, only 24° remains. To keep at least 45° from a 60° starting margin, the added delay must stay below $0.262 / 31.4 \approx 8.3$ ms.

Latency also translates into distance traveled blindly. At $v$ m/s with end-to-end latency $L$, the robot moves $v \cdot L$ before the response begins. For $v = 1.5$ m/s and $L = 0.333$ s, that is about 0.50 m.

### Latency Budgeting

Budgeting works top-down: derive the allowable end-to-end latency from a physical or safety requirement, then allocate it to stages.

#### Stopping-Distance Budget

For a robot moving at speed $v$ with braking deceleration $a$, a protective obstacle detection range $d_{det}$, and a safety margin $d_{margin}$:

$$L_{max} = \frac{d_{det} - d_{margin} - \frac{v^2}{2a}}{v}$$

**Example.** Take $d_{det} = 2.0$ m, $d_{margin} = 0.3$ m, $v = 1.5$ m/s, and $a = 1.0$ m/s². The braking distance is $v^2/(2a) = 1.125$ m, so:

$$L_{max} = \frac{2.0 - 0.3 - 1.125}{1.5} = \frac{0.575}{1.5} \approx 0.383 \text{ s}$$

The chain bound of 333 ms plus an assumed 40 ms for brake engagement gives 373 ms, leaving only about 10 ms of margin. That is too tight for a safety function. Treat the numbers as illustrative; actual safety distances must follow the applicable standard (for example, the ISO 13855 formulation $S = K \cdot T + C$ for approach speeds, whose constants vary by edition and application, so verify against the current edition).

#### Re-Budgeting by Removing a Sampling Wait

Converting the obstacle-detection stage from a 100 ms timer to an event-triggered callback that runs when the scan arrives removes its sampling wait:

| Stage | Original $T+R$ (ms) | Revised $T+R$ (ms) |
| --- | --- | --- |
| LiDAR driver | 115 | 115 |
| Obstacle detection | 130 | 30 (R only) |
| Local planner | 70 | 70 |
| Velocity controller | 12 | 12 |
| Motor CAN | 6 | 6 |
| **Chain bound** | **333** | **233** |
| Plus brake engagement | 373 | 273 |
| Margin vs. 383 ms budget | 10 | 110 |

The trade-off is that event-triggered stages are exposed to load-dependent queueing. Their worst-case $R_i$ must be re-validated under peak CPU load.

### Measurement and Instrumentation

**Behavior of the following tools and settings varies with hardware, kernel version, and middleware version. Re-measure on the target system.**

#### Timestamp Semantics

- Stamp data at **acquisition** (ideally in hardware or at the driver's earliest point), not at publication.
- Propagate the original acquisition timestamp through derived messages. At the sink, compute data age as `now - stamp`.
- For fusion nodes, define whether the output carries the oldest, newest, or a representative input timestamp. The choice changes the reported age.
- Synchronize clocks across hosts and devices with PTP (IEEE 1588) or gPTP (IEEE 802.1AS), or with chrony for looser needs. Residual clock offset becomes measurement error.

#### Software Tracing

- **LTTng with ros2_tracing** records ROS 2 events (publish, take, callback start and end) with low overhead, and the tracetools_analysis package post-processes the traces.
- **ftrace, trace-cmd, and the osnoise/timerlat tracers** expose kernel-level scheduling and interrupt noise.
- **cyclictest** measures timer-wakeup latency of the OS and hardware platform.

```bash
# Start a ROS 2 tracing session (default ROS 2 events)
ros2 trace -s e2e_session

# Measure scheduling latency on isolated core 2 for 10 minutes, histogram up to 400 us
sudo cyclictest -m -p 90 -t1 -a 2 -i 1000 -D 10m -q -h 400
```

#### Physical Loopback

Software timestamps cannot see sensor-internal or actuator-side delay. Close the loop physically:

- Strobe an LED or laser in front of the sensor, and capture the actuator drive signal or motor current with an oscilloscope or logic analyzer.
- The time between the two events is the true stimulus-to-response latency, including parts the software cannot observe.

#### Statistical Reporting

- Report p50, p99, p99.9, and the maximum, along with the histogram, not just the mean. Hard real-time claims concern the tail.
- Run long enough and under representative load (GPU busy, logging on, network loaded) to expose rare events.
- Avoid coordinated omission: a measurement loop that waits for the previous result before issuing the next stimulus hides stalls.

#### Runtime Data-Age Monitor (ROS 2 C++)

```cpp
#include <algorithm>
#include <rclcpp/rclcpp.hpp>
#include <geometry_msgs/msg/twist_stamped.hpp>

class AgeMonitor : public rclcpp::Node {
public:
  AgeMonitor() : Node("age_monitor") {
    budget_ms_ = declare_parameter<double>("budget_ms", 250.0);
    sub_ = create_subscription<geometry_msgs::msg::TwistStamped>(
        "cmd_vel_stamped", rclcpp::SensorDataQoS().keep_last(1),
        [this](geometry_msgs::msg::TwistStamped::ConstSharedPtr msg) {
          // header.stamp must carry the ORIGINAL sensor acquisition time
          const double age_ms =
              (get_clock()->now() - rclcpp::Time(msg->header.stamp)).seconds() * 1e3;
          max_age_ms_ = std::max(max_age_ms_, age_ms);
          if (age_ms > budget_ms_) {
            RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 1000,
                                 "Data age %.1f ms exceeds budget %.1f ms (max %.1f ms)",
                                 age_ms, budget_ms_, max_age_ms_);
          }
        });
  }

private:
  double budget_ms_{250.0};
  double max_age_ms_{0.0};
  rclcpp::Subscription<geometry_msgs::msg::TwistStamped>::SharedPtr sub_;
};

int main(int argc, char** argv) {
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<AgeMonitor>());
  rclcpp::shutdown();
  return 0;
}
```

This monitor is meaningful only if the stamp is propagated from the original sensor and the clocks are consistent.

### Simulation of Reaction Time and Data Age

The script below simulates a sampled chain with random offsets and random response times in $[R^{best}, R^{worst}]$. It estimates reaction time by forward tracing from random stimuli and data age by backward tracing from each output job, then compares both with the analytic bound.

```python
#!/usr/bin/env python3
"""Analytic bound vs. simulated reaction time / data age for a sampled cause-effect chain."""
import bisect
import math
import random
from dataclasses import dataclass


@dataclass(frozen=True)
class Stage:
    name: str
    period: float  # ms, activation period
    bcrt: float    # ms, best-case response time
    wcrt: float    # ms, worst-case response time (assumed <= period)


CHAIN = [
    Stage("lidar_driver", 100.0, 8.0, 15.0),
    Stage("obstacle_detect", 100.0, 12.0, 30.0),
    Stage("local_planner", 50.0, 8.0, 20.0),
    Stage("velocity_ctrl", 10.0, 0.5, 2.0),
    Stage("motor_can", 5.0, 0.2, 1.0),
]


def analytic_bound(chain):
    """Conservative bound for asynchronous periodic stages: sum(T_i + R_i)."""
    return sum(s.period + s.wcrt for s in chain)


def build_jobs(stage, offset, horizon, rng):
    """Return a list of (release, finish) tuples for one stage."""
    jobs, k = [], 0
    while True:
        release = offset + k * stage.period
        if release > horizon:
            return jobs
        finish = release + rng.uniform(stage.bcrt, stage.wcrt)
        jobs.append((release, finish))
        k += 1


def reaction_times(jobs, n_samples, t_lo, t_hi, rng):
    """Forward trace: stimulus -> first job reading it -> first job reading that output ..."""
    releases = [[j[0] for j in stage_jobs] for stage_jobs in jobs]
    out = []
    for _ in range(n_samples):
        t_stim = rng.uniform(t_lo, t_hi)
        k = bisect.bisect_left(releases[0], t_stim)
        if k >= len(releases[0]):
            continue
        finish = jobs[0][k][1]
        ok = True
        for i in range(1, len(jobs)):
            k = bisect.bisect_left(releases[i], finish)
            if k >= len(releases[i]):
                ok = False
                break
            finish = jobs[i][k][1]
        if ok:
            out.append(finish - t_stim)
    return out


def data_ages(jobs, t_lo, t_hi):
    """Backward trace: for each last-stage job, find the sample it ultimately derives from."""
    finishes = [[j[1] for j in stage_jobs] for stage_jobs in jobs]
    ages = []
    for r_n, f_n in jobs[-1]:
        if not (t_lo <= r_n <= t_hi):
            continue
        r, valid = r_n, True
        for i in range(len(jobs) - 2, -1, -1):
            k = bisect.bisect_right(finishes[i], r) - 1
            if k < 0:
                valid = False
                break
            r = jobs[i][k][0]
        if valid:
            ages.append(f_n - r)  # r is now the sampling instant of the source job
    return ages


def percentile(sorted_vals, p):
    idx = int(math.ceil(p / 100.0 * len(sorted_vals))) - 1
    return sorted_vals[max(0, min(idx, len(sorted_vals) - 1))]


def main():
    rng = random.Random(7)
    horizon, t_lo = 60_000.0, 1_000.0
    t_hi = horizon - 1_000.0
    all_rt, all_age = [], []
    for _ in range(20):  # 20 random offset assignments
        jobs = [build_jobs(s, rng.uniform(0, s.period), horizon, rng) for s in CHAIN]
        all_rt += reaction_times(jobs, 20_000, t_lo, t_hi, rng)
        all_age += data_ages(jobs, t_lo, t_hi)
    all_rt.sort()
    all_age.sort()
    print(f"Analytic bound sum(T+R)   : {analytic_bound(CHAIN):7.1f} ms")
    print(f"Reaction time  p50/p99/max: {percentile(all_rt,50):7.1f} / {percentile(all_rt,99):7.1f} / {all_rt[-1]:7.1f} ms")
    print(f"Data age       p50/p99/max: {percentile(all_age,50):7.1f} / {percentile(all_age,99):7.1f} / {all_age[-1]:7.1f} ms")


if __name__ == "__main__":
    main()
```

**Output**

```plaintext
Analytic bound sum(T+R)   :   333.0 ms
Reaction time  p50/p99/max:   202.5 /   275.4 /   313.1 ms
Data age       p50/p99/max:   200.4 /   272.4 /   308.7 ms
```

The exact figures depend on the random seed and the number of trials. The key observations are:

- The observed maximum stays below the analytic bound of 333 ms, as expected for a safe bound.
- The gap between median (about 200 ms) and maximum (about 313 ms) is a large share of the total. Average-based reasoning would underestimate the worst case by more than 100 ms.
- Random sampling approaches but rarely reaches the true worst case, so simulation cannot replace analysis for hard guarantees.

### Design Strategies for Reducing and Bounding Latency

```mermaid
flowchart TD
    A["Define requirement: reaction time or data age target"] --> B["Model the chain: stages, T, C, R, communication semantics"]
    B --> C["Instrument: hardware stamps, tracing, loopback rig"]
    C --> D["Measure under load: p50 / p99 / p99.9 / max"]
    D --> E{"Within budget with margin?"}
    E -- "No" --> F["Locate dominant stage via trace breakdown"]
    F --> G["Optimize: architecture, OS, middleware, algorithm"]
    G --> B
    E -- "Yes" --> H["Deploy runtime monitors + regression tests"]
    H --> I["Re-validate on every software or hardware change"]
```

#### Architecture-Level

- **Remove stages.** Every node boundary adds serialization, queueing, and a scheduling hop. Merge tightly coupled processing into one process or into composable components.
- **Prefer event-triggered over timer-triggered hand-offs** between stages when the downstream work is cheap relative to the period, so that sampling waits disappear.
- **Align or synthesize offsets** for time-triggered stages, and prefer harmonic periods.
- **Choose rates by need.** Raising the LiDAR rate or planner rate reduces per-stage sampling wait but raises CPU load and queueing risk.
- **Use LET** when determinism and composability matter more than minimum average latency.

#### OS-Level

- Use a real-time kernel configuration (for example PREEMPT_RT) where hard bounds are needed.
- Isolate CPU cores for critical threads, and keep interrupts and housekeeping off them.
- Use fixed-priority (SCHED_FIFO) or deadline (SCHED_DEADLINE) scheduling for critical threads, and lock memory to avoid page faults.
- Avoid dynamic allocation, blocking I/O, and logging in the critical path.
- Disable or control CPU frequency scaling and watch for thermal throttling.

```bash
# Example kernel command line fragment (isolates cores 2-3 for the real-time workload)
# isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3

# Run a control loop on core 2 with SCHED_FIFO priority 80
sudo chrt -f 80 taskset -c 2 ./control_loop
```

The exact parameters, their effects, and their availability depend on kernel version and hardware.

#### Middleware-Level

- **Shared memory and zero-copy transport** (for example, the data-sharing or shared-memory features offered by common DDS implementations, or loaned messages) avoid copies of large messages. Availability and constraints vary by implementation and version.
- **Intra-process communication** removes serialization between co-located nodes.
- **QoS settings.** For sensor streams, use best-effort reliability and a history depth of 1 so that stale samples are dropped. Use deadline and lifespan QoS to detect and discard late data. Reliable delivery with retransmission can add delay on lossy links.
- **Executor design.** The worst-case response time of a ROS 2 processing chain depends on the executor's callback ordering policy, callback groups, and the number of threads. Published response-time analyses (for example, Casini et al. on single-threaded executors) model this. Behavior differs between distributions and executor implementations, so verify against the version in use.
- **Message synchronization** (for example, approximate-time policies) can hold data until a match arrives, adding latency bounded by the slop and queue size.

#### Algorithm-Level Compensation

- **Delay compensation in estimators.** Handle delayed or out-of-sequence measurements in a Kalman filter, and extrapolate state to the actuation time.
- **Predictive control.** A Smith predictor or model-based prediction offsets known, constant loop delay.
- **Age gating.** Reject or down-weight inputs whose age exceeds a threshold instead of acting on them.
- **Anytime algorithms.** Let perception or planning return the best result available by a deadline, trading accuracy for bounded time.

#### Safety Monitoring

- Attach a latency budget to each safety function, and monitor data age at the sink.
- On a violation, transition to a safe state (reduce speed, stop) according to the safety concept.
- Keep the monitor independent of the monitored path where the safety requirements demand it.

### Common Pitfalls

- **Confusing reaction time with data age.** They are different quantities, and a requirement phrased ambiguously leads to verifying the wrong one.
- **Reporting averages.** Tail latency drives safety, and averages hide it.
- **Ignoring sensor-internal delay.** Camera readout, ISP processing, and LiDAR scan assembly can dominate, and software timestamps often miss them.
- **Wrong timestamp semantics.** Stamping at publication instead of acquisition makes the chain look shorter than it is.
- **Unsynchronized clocks.** Cross-host latency numbers are only as good as the clock offset.
- **Deep queues on streaming topics.** Backlog converts overload into stale data instead of dropped data (see Little's Law above).
- **Priority inversion and executor starvation.** A low-priority callback holding a shared resource, or a long callback in a single-threaded executor, inflates $R_i$ for other stages.
- **Hidden shared resources.** GPU contention, memory bandwidth, logging I/O, and DDS discovery traffic add variable delay.
- **Large-message fragmentation and head-of-line blocking** on lossy or shared networks, including wireless links.
- **Assuming a bound still holds after changes.** Changing a period, adding a node, or upgrading the middleware invalidates the previous analysis. Re-measure and re-analyze.
- **Using the additive bound outside its assumptions.** The $\sum(T_i + R_i)$ bound assumes $R_i \le T_i$ and register semantics. Queued communication or overlapping jobs need different analysis.

### Verification in Practice

- **Hardware-in-the-loop (HIL) tests** inject stimuli and measure the actuator response with external instruments.
- **Continuous integration regression gates** compare p99 and maximum latency from traces against stored baselines, and fail the build on regression.
- **Stress and fault injection** (CPU load, memory pressure, network loss, GPU contention) checks that the measured maximum stays within budget under adverse conditions.
- **Analysis plus measurement.** Use analysis for guaranteed bounds, and use measurement to validate model assumptions such as the WCET and $R_i$ inputs.
- **Documentation.** Record the chain definition, semantics (reaction time or data age), budget, assumptions, and measurement method together, so the claim can be re-verified after changes.

**Key Points**

- An end-to-end latency chain spans sensing, transport, computation, and actuation, and its timing must be specified by explicit semantics (reaction time, data age, time disparity).
- For independently activated periodic stages, $\sum(T_i + R_i)$ is a conservative bound; synchronized offsets, LET, and event-triggering each change the bound.
- Sampling waits, queueing, and sensor-internal delay often dominate over raw compute time.
- Latency directly erodes control phase margin and increases the distance traveled before a response begins.
- Budget top-down from a physical or safety requirement, then verify by both analysis and instrumented measurement, including tail percentiles.

**Related Topics**

- Worst-Case Execution Time (WCET) Analysis
- Response-Time Analysis for Fixed-Priority and EDF Scheduling
- Logical Execution Time (LET) Programming Model
- Time-Triggered Architectures and Schedule Synthesis
- ROS 2 Executor Scheduling and Callback Group Analysis
- Time-Sensitive Networking (TSN) and Deterministic Ethernet
- Clock Synchronization with PTP and gPTP
- Sensor Fusion with Delayed and Out-of-Sequence Measurements
- Delay-Compensated Control (Smith Predictor)
- Safety-Rated Reaction Time and Stopping Distance Calculations
- Tracing and Profiling with LTTng, ros2_tracing, and ftrace
## Systematic Debugging Methodology


Systematic debugging is a disciplined, evidence-driven process for finding the cause of a defect and verifying that a fix removes it. The process is a loop of observing, hypothesizing, testing, and recording. It replaces intuition-driven trial and error. In robotics and automation, the loop has to cope with physical hardware, real-time constraints, sensor noise, distributed processes, and safety risks that purely software systems do not have.

### Why Robotic Systems Are Harder to Debug

- **Physical side effects.** A bad command can damage hardware or injure people. A failed web request can simply be retried.
- **Non-determinism.** Sensor noise, scheduling jitter, network latency, and environmental variation mean two runs rarely match exactly.
- **Distributed state.** Many processes (drivers, perception, planning, control) on several machines each hold part of the system state.
- **Cross-domain faults.** A symptom in one layer, such as a robot veering left, can originate in another: a wheel encoder, a time-synchronization offset, a calibration file, or a planner parameter.
- **Expensive iteration.** Reproducing a failure may need a robot, a site, a battery charge, and a person to reset the scene.
- **Heisenbugs.** Adding logging, a debugger, or a breakpoint can change timing enough to hide a race condition or a deadline miss.
- **Data dependence.** Failures may occur only with certain lighting, floor surfaces, payloads, or map regions.
- **Limited observability.** Robots in the field may have partial logs, intermittent connectivity, and no attached console.

### Guiding Principles

1. **Observe before changing.** Capture evidence first. Every change made before capturing it destroys information.
2. **One change at a time.** Changing two variables per experiment makes the result uninterpretable.
3. **Hypotheses must be falsifiable.** "Something is wrong with the network" cannot be tested. "Messages on `/scan` are dropped because the subscriber's QoS reliability is `RELIABLE` while the publisher offers `BEST_EFFORT`" can.
4. **Suspect your own recent changes first, but verify.** Recent commits are the highest prior probability, not certainty.
5. **Treat the debugging session as an experiment log.** Written notes prevent re-testing the same idea and support handoff.
6. **Reduce the problem.** The smaller the failing case, the fewer places the cause can hide.
7. **Prove the fix.** A fix is validated only if the failure reproduces before the change and does not reproduce after it.
8. **Safety first.** Debugging must never weaken safety functions (see the Safety During Debugging section).

### The Debugging Loop

```mermaid
flowchart TD
    A["1. Define the symptom: expected vs actual"] --> B["2. Preserve evidence: logs, bags, configs, versions"]
    B --> C["3. Reproduce: manual, replay, or simulation"]
    C -->|"cannot reproduce"| C1["Increase observability, collect more field data"]
    C1 --> B
    C -->|"reproduced"| D["4. Isolate and minimize: bisect code, data, config, layers"]
    D --> E["5. Form falsifiable hypotheses and rank them"]
    E --> F["6. Run the cheapest discriminating experiment"]
    F -->|"hypothesis refuted"| E
    F -->|"hypothesis supported"| G["7. Fix the root cause"]
    G --> H["8. Verify: failing case now passes, no regressions"]
    H -->|"still failing"| E
    H -->|"verified"| I["9. Prevent: regression test, alert, documentation, postmortem"]
```

### Step 1: Define the Symptom Precisely

Write the symptom as a contrast between expected and observed behavior, with measurable quantities.

| Vague report | Precise statement |
| --- | --- |
| "The robot is jerky." | "During straight-line navigation the commanded velocity on `/cmd_vel` is smooth, but measured wheel velocity oscillates by ±0.15 m/s at about 4 Hz." |
| "Localization is broken." | "After the robot passes through the elevator, `map→odom` jumps by 1.2 m and does not recover for 30 s." |
| "The arm sometimes stops." | "Trajectory execution aborts with a tolerance violation on joint 3 in about 1 of 20 runs, always after the tool changer cycle." |

Also record the following:

- **Frequency.** Always, intermittent (with an estimated rate), or once.
- **Scope.** One robot, one hardware revision, one site, one firmware version, or all.
- **Onset.** When it started and what changed near that time (software, configuration, hardware, environment, operators).
- **Impact and severity.** Safety relevance, mission impact, and urgency.

### Step 2: Preserve Evidence

Before restarting anything, capture the state.

| Evidence | Examples |
| --- | --- |
| Message traffic | `ros2 bag record` of relevant topics, including `/tf`, `/tf_static`, and `/clock` |
| Logs | Node logs with timestamps, kernel log (`dmesg`), `journalctl`, driver logs |
| Versions | Git commit hashes, container image digests, firmware versions, ROS distribution |
| Configuration | Parameter files, launch arguments, calibration files, maps |
| Environment | Environment variables such as `ROS_DOMAIN_ID` and `RMW_IMPLEMENTATION`, DDS configuration, network settings |
| System state | CPU, memory, temperature, battery voltage, disk space, process list |
| Crash artifacts | Core dumps, stack traces, sanitizer reports |
| Physical context | Photos, floor conditions, payload, nearby obstacles, operator notes |

**Example**

```bash
# Record all topics for a failing run (large; prefer a targeted topic list in production)
ros2 bag record -a -o failing_run_$(date +%Y%m%d_%H%M%S)

# Targeted recording with a size limit per file (bytes)
ros2 bag record -o nav_fault /tf /tf_static /scan /odom /cmd_vel /clock --max-bag-size 500000000

# Capture environment and a ROS health report
env | grep -E '^(ROS|RMW|CYCLONEDDS|FASTRTPS)' > env_snapshot.txt
ros2 doctor --report > ros2_doctor_report.txt
git rev-parse HEAD > git_commit.txt
```

**Key Points**

- Flight-recorder-style rolling recording on the robot (keep the last N minutes, persist on fault) captures failures that occur once and are never seen again. Design this before it is needed.
- Always record timestamps from a synchronized clock and keep the clock-source configuration with the bag. Unsynchronized clocks make cross-machine analysis unreliable.

### Step 3: Reproduce the Failure

Reproduction converts an anecdote into an experiment. Prefer the cheapest environment that still exhibits the failure:

| Environment | Cost | Fidelity | Best for |
| --- | --- | --- | --- |
| Unit test with synthetic input | Lowest | Low | Logic, math, state-machine bugs |
| Bag replay | Low | Medium (real sensor data) | Perception, estimation, planning with recorded inputs |
| Simulation | Low–medium | Medium (modeled physics) | Behavior, integration, timing under controlled conditions |
| Hardware-in-the-loop (HIL) | Medium | High for controllers and drivers | Real-time control, firmware interaction |
| Real robot, controlled area | High | Highest | Mechanical, electrical, environmental faults |
| Field | Highest | Highest | Last resort; use only with strong safety measures |

#### Replaying Recorded Data

```bash
# Replay with simulated time so nodes follow the bag's clock
ros2 bag play failing_run --clock

# Launch the nodes under test with simulated time enabled
ros2 launch my_nav_pkg navigation.launch.py use_sim_time:=true
```

Replay is not perfectly deterministic. Scheduling, DDS delivery order across topics, and processing speed can differ between replays [Inference: exact behavior varies with RMW implementation, hardware, and load]. For strict determinism, use a deterministic test harness that feeds messages and advances a manual clock in controlled steps.

#### Reproducing Intermittent Failures

When a failure occurs with unknown probability $p$ per run, a single passing run proves little. If runs are independent, the number of runs $n$ needed to observe at least one failure with confidence $c$ satisfies:

$$1 - (1-p)^n \ge c \quad\Rightarrow\quad n \ge \frac{\ln(1-c)}{\ln(1-p)}$$

The same reasoning applies to verifying a fix: after a fix, $n$ consecutive passes at the original failure rate provide confidence that the rate has dropped, not certainty that the bug is gone.

**Example**

```python
import math


def runs_needed(p: float, confidence: float) -> int:
    """Runs required to see at least one failure with the given confidence."""
    return math.ceil(math.log(1 - confidence) / math.log(1 - p))


def wilson_interval(failures: int, n: int, z: float = 1.96):
    """95% Wilson score interval for a failure rate estimated from n runs."""
    phat = failures / n
    denom = 1 + z * z / n
    center = (phat + z * z / (2 * n)) / denom
    half = z * math.sqrt(phat * (1 - phat) / n + z * z / (4 * n * n)) / denom
    return center - half, center + half


for p, c in [(0.2, 0.95), (0.05, 0.95), (0.01, 0.99)]:
    print(f"p={p:<5} confidence={c:<5} runs needed: {runs_needed(p, c)}")

lo, hi = wilson_interval(7, 50)
print(f"7/50 failures -> rate 14.0%, 95% Wilson CI [{lo:.3f}, {hi:.3f}]")
```

**Output**

```text
p=0.2   confidence=0.95  runs needed: 14
p=0.05  confidence=0.95  runs needed: 59
p=0.01  confidence=0.99  runs needed: 459
7/50 failures -> rate 14.0%, 95% Wilson CI [0.070, 0.262]
```

The wide interval shows why a handful of runs cannot distinguish a 7% failure rate from a 26% one. Automate repeated runs rather than relying on manual repetition.

**Techniques to raise failure frequency**

- Add CPU load (for example `stress-ng`) or restrict CPU affinity to expose timing sensitivity.
- Inject network latency, jitter, or packet loss (`tc netem`) to expose communication assumptions.
- Reduce the replay speed or increase it to stress timing.
- Randomize or sweep inputs, such as start poses, sensor noise seeds, and payload parameters, in simulation.
- Run many parallel simulation instances with different seeds, and record the seed for every run.

### Step 4: Isolate and Minimize

Minimization shrinks the failing case until every remaining element is necessary. Isolation locates the layer, component, change, or input responsible.

#### Binary Search (Bisection)

Bisection halves the search space each step. For $N$ candidates, the worst-case number of tests is:

$$\lceil \log_2 N \rceil$$

For example, 1,000 commits need at most 10 tests, and 100 configuration parameters need at most 7. Bisection applies along several axes:

| Axis | What is bisected | Tool or method |
| --- | --- | --- |
| Code history | Commits between a known-good and known-bad version | `git bisect` |
| Configuration | Parameters differing between a working and a failing setup | Apply half of the differences, test, repeat |
| Data | Time range inside a bag or log | Replay sub-ranges (`ros2 bag play --start-offset`) |
| Pipeline | Stages of the processing chain | Inject known-good data at a midpoint |
| Dependencies | Library or driver versions | Pin and swap versions |
| Hardware | Components, cables, boards, units | Swap with a known-good unit |

**Example: Automated `git bisect`**

```bash
#!/usr/bin/env bash
# bisect_test.sh
# Exit 0 = good, 1 = bad, 125 = skip (commit cannot be built or tested).
# Exit codes of 128 or more abort the bisect, so normalize every failure to 1.
set -u

colcon build --packages-up-to my_nav_pkg \
  --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo >/dev/null 2>&1 || exit 125

# shellcheck disable=SC1091
source install/setup.bash

# Replay a recorded failing scenario; the launch file exits nonzero if the
# regression assertion (for example, pose error above threshold) fails.
timeout 180 ros2 launch my_nav_pkg replay_regression.launch.py >replay.log 2>&1
rc=$?

if [ "$rc" -eq 0 ]; then
  exit 0
fi
exit 1
```

```bash
git bisect start
git bisect bad HEAD
git bisect good v1.4.0
git bisect run ./bisect_test.sh
git bisect reset
```

For an intermittent failure, make the test script run the scenario enough times that a "good" verdict is statistically trustworthy (use the run-count formula above) and declare "bad" on the first failure. Otherwise bisect will converge on a wrong commit.

#### Layered Fault Isolation

Robotic stacks are pipelines. Test the interface between layers to determine which side of an interface holds the fault.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 430" width="640" height="430" role="img" aria-labelledby="layer-title layer-desc">
<title id="layer-title">Layered Fault Isolation (svg_diagram)</title>
<desc id="layer-desc">A vertical stack of robot software and hardware layers with probe points between layers showing where to inspect data to decide which layer contains a fault.</desc>
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Layered Fault Isolation (svg_diagram)</text>
<rect x="120" y="44" width="260" height="42" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="250" y="70" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Mission and behavior logic</text>
<rect x="120" y="108" width="260" height="42" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="250" y="134" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Planning and navigation</text>
<rect x="120" y="172" width="260" height="42" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="250" y="198" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Perception and state estimation</text>
<rect x="120" y="236" width="260" height="42" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="250" y="262" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Middleware: transport, QoS, clocks</text>
<rect x="120" y="300" width="260" height="42" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="250" y="326" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Drivers and low-level control</text>
<rect x="120" y="364" width="260" height="42" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="250" y="390" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Hardware: sensors, actuators, power</text>
<line x1="250" y1="86" x2="250" y2="108" stroke="currentColor" stroke-width="1.5" />
<line x1="250" y1="150" x2="250" y2="172" stroke="currentColor" stroke-width="1.5" />
<line x1="250" y1="214" x2="250" y2="236" stroke="currentColor" stroke-width="1.5" />
<line x1="250" y1="278" x2="250" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="250" y1="342" x2="250" y2="364" stroke="currentColor" stroke-width="1.5" />
<text x="400" y="101" font-family="sans-serif" font-size="12" fill="#2b7de9">Probe: goals and state transitions</text>
<text x="400" y="165" font-family="sans-serif" font-size="12" fill="#2b7de9">Probe: paths, costmaps, poses</text>
<text x="400" y="229" font-family="sans-serif" font-size="12" fill="#2b7de9">Probe: header stamps, rates, TF</text>
<text x="400" y="293" font-family="sans-serif" font-size="12" fill="#2b7de9">Probe: raw driver output, cmd_vel</text>
<text x="400" y="357" font-family="sans-serif" font-size="12" fill="#2b7de9">Probe: scope, multimeter, encoder</text>
</svg>

Procedure: pick a probe point near the middle of the stack. If the data at that interface is already wrong, the fault lies at or below it. If the data is correct, the fault lies above it. Repeat to narrow the layer, then inspect the component. Feeding recorded or synthetic known-good data into a layer's input and checking its output separates "bad input" from "bad processing".

#### Differential Debugging

Compare a working case with a failing one and enumerate every difference: robot unit, firmware, map, parameter file, kernel, network, time of day, operator, payload. Then bisect the differences. This is often the fastest route when the same software works on one robot and fails on another.

### Step 5: Form and Rank Hypotheses

For each hypothesis, record the prediction it makes, the experiment that could refute it, and the cost of that experiment. Rank by (likelihood × diagnostic value) ÷ cost and run the cheapest discriminating test first.

| Hypothesis | Predicts | Discriminating experiment | Cost |
| --- | --- | --- | --- |
| Clock offset between robot computer and sensor driver host | Header stamps differ from receive time by a roughly constant offset | Compare `header.stamp` with receive time; check time-sync status | Low |
| QoS mismatch drops messages | `ros2 topic info -v` shows incompatible reliability or durability | Inspect QoS of both endpoints | Very low |
| Wheel radius calibration error | Straight-line drift proportional to distance traveled | Drive a measured distance and compare with odometry | Medium |
| CPU starvation of the control loop | Loop period jitter correlates with CPU load spikes | Log loop period; replay under artificial load | Low |
| Race condition in a callback | Failure depends on message arrival order; changes with timing perturbation | Run under ThreadSanitizer; add delays | Medium |

Common cognitive traps:

- **Confirmation bias.** Design tests that could disprove your favorite hypothesis, not just support it.
- **Anchoring.** The first explanation is not necessarily the right one.
- **Fixing the symptom.** Adding a filter or clamp that hides a bad value is a workaround, not a root-cause fix. Label workarounds as such.
- **Correlation as cause.** Two events coinciding does not establish causation. Intervene (change one variable) to test it.
- **Blaming the environment prematurely.** "It's the Wi-Fi" or "it's a sensor glitch" should be backed by evidence.

### Step 6: Run Experiments and Record Results

Use a hypothesis log so the reasoning is auditable.

**Example**

```markdown
## Debug Log: map→odom jump after elevator

**Symptom:** pose jumps 1.2 m after elevator, recovers after ~30 s.
**Versions:** nav stack commit a1b2c3d, firmware 2.8.1, robot R-14.
**Evidence:** bag elevator_fault_01 (all topics, 4 min).

| # | Hypothesis | Experiment | Result | Verdict |
|---|------------|------------|--------|---------|
| 1 | Lidar blocked by elevator wall causes bad scan matching | Replay bag, mask scans during door-closed interval | Jump still occurs | Refuted |
| 2 | Wheel odometry slips on threshold | Plot odom vs IMU yaw rate across the threshold | Odom and IMU agree within noise | Refuted |
| 3 | Stale map→odom published during localization reset | Inspect /tf stamps for map→odom around the event | Duplicate stamp, 2.1 s gap | Supported |
| 4 | (next) Why did the publisher stall? | Check localization node CPU and log for the gap | pending | |
```

### Step 7: Fix the Root Cause, Then Verify

- Ask "why" repeatedly (the "five whys" technique) until you reach a cause you can change: a missing check, a wrong assumption, an unhandled state, a process gap.
- Write a failing test that captures the bug before the fix. Confirm it fails, apply the fix, confirm it passes.
- Check for the same defect pattern elsewhere in the codebase.
- Verify on the original reproduction environment, then on a higher-fidelity one (simulation, then hardware) when the fault involved physical behavior.
- For intermittent bugs, run the repeated-trial test long enough to reach the confidence level computed earlier.

### Step 8: Prevent Recurrence

| Preventive measure | Example |
| --- | --- |
| Regression test | Bag-replay or simulation scenario that fails on the bug, runs in continuous integration (CI) |
| Runtime assertion or invariant monitor | Alert if a transform is older than a threshold |
| Observability gap closed | Add a metric or log that would have exposed the issue sooner |
| Documentation | Troubleshooting runbook entry; record of the symptom and cause |
| Process change | Review checklist item, calibration validation step in commissioning |
| Blameless postmortem | For significant incidents, document timeline, contributing factors, and actions |

### Instrumentation for Debuggability

Systems that are easy to debug are designed that way. The node below monitors the age and rate of a sensor stream and reports violations. Such runtime invariant monitors turn silent degradation into visible, timestamped evidence.

**Example**

```python
#!/usr/bin/env python3
"""Monitor LaserScan freshness and rate; log violations of declared invariants."""
from collections import deque

import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from rclpy.time import Time
from sensor_msgs.msg import LaserScan


class ScanHealthMonitor(Node):
    def __init__(self) -> None:
        super().__init__("scan_health_monitor")
        self.declare_parameter("max_age_s", 0.2)
        self.declare_parameter("min_rate_hz", 8.0)
        self._max_age = float(self.get_parameter("max_age_s").value)
        self._min_rate = float(self.get_parameter("min_rate_hz").value)

        self._arrivals_ns = deque()   # receive times (ns) within the last second
        self._worst_age_s = 0.0
        self._future_stamps = 0

        self.create_subscription(
            LaserScan, "scan", self._on_scan, qos_profile_sensor_data
        )
        self.create_timer(1.0, self._report)

    def _on_scan(self, msg: LaserScan) -> None:
        now = self.get_clock().now()
        stamp = Time.from_msg(msg.header.stamp, clock_type=now.clock_type)
        age_s = (now - stamp).nanoseconds * 1e-9

        if age_s < 0.0:
            self._future_stamps += 1      # stamp ahead of local clock: suspect clock skew
        self._worst_age_s = max(self._worst_age_s, age_s)
        self._arrivals_ns.append(now.nanoseconds)

    def _report(self) -> None:
        now_ns = self.get_clock().now().nanoseconds
        while self._arrivals_ns and now_ns - self._arrivals_ns[0] > 1_000_000_000:
            self._arrivals_ns.popleft()
        rate_hz = float(len(self._arrivals_ns))

        if rate_hz < self._min_rate:
            self.get_logger().warning(
                f"scan rate {rate_hz:.1f} Hz below minimum {self._min_rate:.1f} Hz"
            )
        if self._worst_age_s > self._max_age:
            self.get_logger().warning(
                f"scan age peaked at {self._worst_age_s:.3f} s (limit {self._max_age:.3f} s)"
            )
        if self._future_stamps:
            self.get_logger().warning(
                f"{self._future_stamps} scans stamped in the future: check clock sync"
            )
        self._worst_age_s = 0.0
        self._future_stamps = 0


def main() -> None:
    rclpy.init()
    node = ScanHealthMonitor()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Output**

Illustrative log lines; actual values depend on the system:

```text
[WARN] [scan_health_monitor]: scan rate 3.0 Hz below minimum 8.0 Hz
[WARN] [scan_health_monitor]: scan age peaked at 0.412 s (limit 0.200 s)
[WARN] [scan_health_monitor]: 14 scans stamped in the future: check clock sync
```

**Key Points**

- Keep monitors lightweight so they do not become the cause of timing disturbance.
- Log with structured, timestamped messages and include identifiers (robot ID, mission ID, software version) so entries can be correlated across machines.
- Prefer throttled logging or counters over per-message logs in high-rate paths to avoid I/O-induced jitter [behavior varies with logging backend and hardware].

### Tool Reference

#### ROS 2 Command-Line Introspection

| Question | Command |
| --- | --- |
| What is running? | `ros2 node list`, `ros2 node info /node_name` |
| Is data flowing, and at what rate? | `ros2 topic hz /topic`, `ros2 topic bw /topic` |
| How old is the data? | `ros2 topic delay /topic` (requires header stamps) |
| What does a message contain? | `ros2 topic echo /topic --once` |
| Are QoS settings compatible? | `ros2 topic info /topic -v` |
| What parameters are set? | `ros2 param list /node`, `ros2 param get /node name` |
| Is the transform tree consistent? | `ros2 run tf2_tools view_frames`, `ros2 run tf2_ros tf2_echo source target` |
| Is the environment healthy? | `ros2 doctor`, `ros2 doctor --report` |

#### Native Debuggers and Analyzers (C++)

```bash
# Build with symbols and light optimization
colcon build --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo

# Run a node under gdb
ros2 run --prefix 'gdb -ex run --args' my_pkg my_node

# Enable and inspect a core dump after a crash
ulimit -c unlimited
gdb ./install/my_pkg/lib/my_pkg/my_node core

# AddressSanitizer: memory errors (use-after-free, overflow)
colcon build --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_CXX_FLAGS="-fsanitize=address -fno-omit-frame-pointer"

# ThreadSanitizer: data races (build and test in a separate workspace)
colcon build --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_CXX_FLAGS="-fsanitize=thread -fno-omit-frame-pointer"
```

Useful `gdb` commands: `bt` (backtrace), `thread apply all bt` (all threads), `frame N`, `info locals`, `watch var`, `break file.cpp:LINE if cond`, and `set scheduler-locking on` to pause other threads while stepping.

Sanitizers add runtime and memory overhead, and different sanitizers cannot generally be combined (for example, AddressSanitizer and ThreadSanitizer). Overhead changes timing, which can mask or reveal timing bugs.

#### Record-and-Replay Debugging

Tools such as `rr` record a program execution so it can be replayed deterministically and stepped backwards (reverse-continue). `rr` depends on hardware performance counters and may not work in some virtual machines or on some CPU architectures [Unverified for your specific platform; check the tool's documentation]. When it works, it is very effective for rare crashes and races because a single captured failure can be examined repeatedly.

#### Python Components

```bash
python3 -X faulthandler my_node.py   # dump traceback on fatal signals
python3 -m pdb my_script.py          # interactive debugger
py-spy dump --pid <PID>              # inspect a running Python process (third-party tool)
```

#### Tracing and Profiling for Timing Bugs

Timing faults need timing evidence. Use tracing tools designed for the middleware and kernel (for example, `ros2_tracing` with LTTng, `perf`, or `strace -T` for system calls). Tracing instruments the system with overhead that varies by configuration, so verify that it does not change the behavior being studied.

### Common Robotics Failure Categories

| Category | Typical symptoms | First probes |
| --- | --- | --- |
| Time and clocks | "Extrapolation into the future" transform errors, messages dropped by filters, jitter | Compare `header.stamp` to receive time; check `use_sim_time` consistency; verify time-sync service status |
| Frames, units, conventions | Mirrored or scaled motion, rotated map, degrees/radians confusion | Print poses in known configurations; check axis conventions and unit documentation |
| QoS and discovery | Topic exists but subscriber receives nothing; nodes cannot see each other | `ros2 topic info -v`; check domain ID, network interface, multicast, firewall |
| Resource exhaustion | Latency growth, missed deadlines, crashes after hours | CPU, memory, thermal throttling, disk usage; leak detection |
| Concurrency | Rare crashes, stale reads, deadlocks, order-dependent behavior | ThreadSanitizer; review callback groups and executor configuration; add ordering assertions |
| Calibration and configuration drift | Works on one robot or site, fails on another | Diff parameter and calibration files; validate against reference measurements |
| Hardware and power | Intermittent dropouts, resets, noisy readings | Check connectors, cabling, supply voltage under load, grounding; swap suspected parts |
| Data-dependent perception faults | Fails under certain lighting, surfaces, or objects | Collect failing samples; slice metrics by condition; replay offline |
| State-machine and logic errors | Unexpected transitions, stuck states | Log state transitions with causes; check unhandled events and timeouts |
| Real-time scheduling | Control loop overruns, actuator jitter | Measure loop period distribution; inspect priorities, CPU isolation, and blocking calls |

### Software vs Hardware Discrimination

When the cause could be either, apply cheap discriminating tests:

- **Swap test.** Exchange the suspect component (sensor, cable, board, entire robot) with a known-good unit. If the fault moves with the part, it is hardware. If it stays with the software or position, it is not.
- **Software-only replay.** If a recorded bag reproduces the failure offline, the fault is in software processing. If it does not, the recorded inputs may have been fine and the fault lies in live acquisition, timing, or actuation.
- **Bench isolation.** Run the component off-robot with a stimulus generator or a loopback.
- **Measurement.** Use an oscilloscope, logic analyzer, multimeter, or CAN bus analyzer to verify signals directly rather than inferring them from software.
- **Environmental correlation.** Check whether failures correlate with temperature, vibration, battery level, motor load, or wireless activity.

### Worked Example: Intermittent Pose Jump

This is an illustrative scenario, not a recorded incident.

**Symptom.** A warehouse robot's pose jumps about 1.2 m after riding an elevator in roughly 1 of 15 trips and then recovers after about 30 seconds.

1. **Preserve evidence.** Bags from three failing trips were retrieved, along with software versions and parameter files.
2. **Reproduce.** Replaying the bag with `use_sim_time:=true` reproduced the jump in 4 of 5 replays, which is good enough to experiment on.
3. **Isolate by layer.** Probing the interface between perception and planning showed that the `map→odom` transform itself jumps, so the fault is in or below state estimation, not in the planner.
4. **Hypotheses.** Candidates: lidar occlusion corrupting scan matching, wheel slip at the elevator threshold, a stale transform published during a localization reset.
5. **Experiments.** Masking lidar scans during the door-closed interval did not remove the jump (refuted). Odometry and IMU yaw rate agreed across the threshold (refuted). The transform stream showed a 2.1-second gap with a repeated stamp around the event (supported).
6. **Root cause.** Tracing the gap led to the localization node blocking on a map-lookup call during a reset path, which stalled the transform publisher. On resume it published a pose based on stale state.
7. **Fix.** Move the blocking operation off the publishing path and publish a "localization uncertain" status during reset so consumers can slow or stop the robot.
8. **Verify.** Added a replay-based regression test that asserts a maximum gap between `map→odom` publications. It failed before the fix and passed after. Ran 60 additional replay iterations without failure (about 98% confidence that a 5% per-run failure rate no longer exists, using the formula above).
9. **Prevent.** Added a transform-staleness monitor and an alert, and added a runbook entry.

### Safety During Debugging

- Debug on a stand, with wheels lifted or actuators disabled, or in simulation, whenever the investigation does not require motion on the ground.
- Keep the emergency stop within reach and tested. Use reduced speed and force limits and an exclusion zone when motion is required.
- Never disable, bypass, or weaken safety-rated functions (emergency stop, protective stop, safety controller limits, speed-and-separation monitoring) to make a bug easier to reproduce or to "get past" a fault. Safety-function changes follow your organization's functional-safety process and the standards applicable to your product.
- A debugger breakpoint on a controller node can leave actuators holding a stale command. Understand the watchdog and hold behavior before pausing a live control process, and prefer logging, tracing, or recording on running hardware.
- Treat any failure involving unexpected motion, a failed protective stop, or a near-miss as a safety event: stop, secure the system, and follow the incident procedure before continuing investigation.
- Lock out energy sources (power, pneumatics, hydraulics) before physical inspection of mechanisms.

### Anti-Patterns

| Anti-pattern | Why it fails | Better practice |
| --- | --- | --- |
| Changing several things at once | Cannot attribute the effect | One variable per experiment |
| Restarting before capturing state | Destroys evidence | Capture, then restart |
| "Shotgun debugging" (random edits) | Wastes time and adds new defects | Form and test hypotheses |
| Fixing the symptom with a clamp or filter | Hides the root cause; often resurfaces | Find and fix the cause; label unavoidable workarounds |
| Declaring a flaky bug fixed after one pass | Insufficient statistical evidence | Repeat trials to a calculated confidence |
| Debugging only on the real robot | Slow, risky, expensive | Reproduce in replay or simulation first |
| No notes | Repeated work, lost knowledge | Maintain a hypothesis log |
| Blaming hardware or "the network" by default | Skips verification | Require evidence from a discriminating test |
| Leaving debug code and relaxed limits in place | Introduces risk and technical debt | Revert temporary changes; track them in a checklist |

### Debugging Checklist

- Is the symptom stated as expected versus observed with numbers?
- Has evidence (bags, logs, versions, configs) been preserved?
- Is there a reproduction at the cheapest viable fidelity, with a measured failure rate?
- Has the problem been minimized or bisected along code, data, configuration, layer, or hardware axes?
- Are hypotheses written down, falsifiable, and ranked by cost and diagnostic value?
- Was one variable changed per experiment?
- Does a regression test fail before and pass after the fix?
- Was the fix verified at a higher fidelity and, for intermittent faults, over enough trials?
- Were safety functions left intact throughout?
- Were monitors, alerts, and documentation added to prevent recurrence?

**Key Points**

- Debugging is the scientific method: observe, hypothesize, experiment, record, and repeat.
- Preserve evidence before changing anything, and reproduce the failure in the cheapest environment that still exhibits it.
- Use bisection along every axis (commits, configuration, data, pipeline stages, hardware), since it needs only $\lceil \log_2 N \rceil$ tests.
- Quantify intermittent failures. Use $n \ge \ln(1-c)/\ln(1-p)$ to size trial counts for reproduction and for verifying fixes.
- Isolate by layer with probes at interfaces, and compare working versus failing cases differentially.
- Robotics adds specific hazards: clock and frame issues, QoS and discovery, resource starvation, concurrency, calibration drift, and hardware faults. Check these early because they are common.
- Fix root causes, add regression tests and monitors, and keep a written record.
- Never trade safety functions for debugging convenience.

**Conclusion**

A systematic methodology converts debugging from an unpredictable activity into a repeatable engineering process. In robotics and automation, its value is greatest where failures are intermittent, expensive to reproduce, and potentially unsafe. Preserving evidence, shrinking the problem through bisection and layered isolation, testing ranked hypotheses with one change at a time, and closing the loop with regression tests and runtime monitors reduces time to resolution and prevents recurrence. Combined with safe working practices, the method scales from a single developer's bench to an entire fleet.

**Related Topics**

- Logging strategy and structured logging for distributed robot software
- Rosbag recording, replay, and deterministic test harnesses
- Tracing and latency analysis for ROS 2 with `ros2_tracing` and LTTng
- CPU, memory, and real-time profiling of control loops
- Sanitizers, static analysis, and fuzzing for robot software
- Simulation-based regression testing and scenario generation
- Clock synchronization (NTP, PTP) and timestamp debugging
- Fault injection and chaos testing for robotic systems
- Hardware debugging: oscilloscopes, logic analyzers, and CAN bus tools
- Blameless postmortems and incident documentation
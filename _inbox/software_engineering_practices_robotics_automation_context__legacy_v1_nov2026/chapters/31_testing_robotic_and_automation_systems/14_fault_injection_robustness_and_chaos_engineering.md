## Fault Injection, Robustness, and Chaos Engineering


### Overview and Motivation

Robotic and automation systems couple software to the physical world. Sensors drift, links drop packets, actuators saturate, processes crash, and operators issue malformed commands. A system that passes every nominal test can still behave hazardously the first time one of these events occurs. Three related disciplines address this gap:

- **Fault injection (FI)**: deliberately introducing faults (corrupted data, delays, crashes, hardware failures) into a system to observe how it detects, tolerates, or fails because of them.
- **Robustness testing**: evaluating the degree to which a system continues to operate correctly when given invalid inputs or when operating under stressful environmental conditions (a definition derived from IEEE Std 610.12).
- **Chaos engineering**: the discipline of experimenting on a system to build confidence in its ability to withstand turbulent conditions, using hypothesis-driven experiments against a measurable steady state, with a deliberately limited blast radius.

**Key Points**

- Fault injection is the *mechanism*, robustness testing is the *property being evaluated*, and chaos engineering is the *experimental methodology* that applies injection continuously and systematically.
- In robotics, "production" is physical. Experiments must be staged through simulation, hardware-in-the-loop (HIL), and constrained physical environments, with explicit safety interlocks.
- A fault injection campaign is only as valuable as its **oracle**: the definition of what "correct", "degraded but safe", and "hazardous" behavior look like.
- Reproducibility (seeded randomness, recorded fault schedules, recorded data) is essential, since robot failures are often timing-dependent.

---

### Foundational Concepts

#### Fault, Error, Failure

The dependability taxonomy (Avizienis, Laprie, Randell, Landwehr) defines a causal chain:

- **Fault**: the adjudged or hypothesized cause of an error (e.g., a stuck-at bit, a loose connector, a software bug).
- **Error**: the part of the system state that deviates from correct state (e.g., a corrupted range value in memory).
- **Failure**: a deviation of the delivered service from correct service (e.g., the robot drives into an obstacle).

A fault may be *dormant* until activated, an error may be *latent* until it propagates to the service interface, and error propagation may be stopped by fault-tolerance mechanisms.

#### Fault Persistence Models

| Class | Description | Robotics example |
| --- | --- | --- |
| Transient | Occurs once, disappears | Single-event upset flips a bit in a pose estimate; one dropped UDP packet |
| Intermittent | Repeatedly appears and disappears | Loose encoder connector; Wi-Fi roaming glitches |
| Permanent | Persists until repaired | Dead motor driver; failed LiDAR; stuck valve |

#### Fault Manifestation Models

| Model | Description | Example |
| --- | --- | --- |
| Crash / fail-stop | Component halts and produces no output | Node process killed |
| Omission | Messages or outputs are lost | LiDAR scan dropout |
| Timing | Output is early, late, or jittery | Control loop deadline miss, network delay |
| Value / data | Output is incorrect but delivered | Biased IMU, NaN in a trajectory |
| Byzantine / arbitrary | Inconsistent or malicious behavior | Spoofed GNSS, compromised fieldbus device |

#### Key Metrics

Availability relates mean time to failure (MTTF) and mean time to repair (MTTR):

$$A = \frac{MTTF}{MTTF + MTTR}$$

Fault coverage is the conditional probability that a fault is handled correctly given that it occurs:

$$C = P(\text{fault detected and handled safely} \mid \text{fault occurs})$$

It is estimated empirically from an injection campaign as $\hat{C} = k/n$, where $k$ is the number of injections handled safely and $n$ is the number of injections performed. The number of injections needed to estimate a proportion $p$ within margin $e$ at confidence level with normal quantile $z$ is approximately:

$$n \ge \frac{z^2 \, p(1-p)}{e^2}$$

Using the worst case $p = 0.5$, $z = 1.96$ (95% confidence), and $e = 0.05$ gives $n \approx 385$. When zero unsafe outcomes are observed in $n$ independent injections, the "rule of three" gives an approximate 95% upper bound of $3/n$ on the true unsafe-outcome probability. For small $n$ or extreme proportions, the Wilson score interval is preferred over the plain normal approximation.

---

### Taxonomy of Fault Injection Techniques

| Technique | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Hardware-implemented (HWIFI) | Pin-level forcing, power-supply glitching, electromagnetic interference, radiation, relay-based fault insertion units on HIL benches | Realistic physical fault behavior | Expensive, risk of damage, hard to repeat |
| Software-implemented (SWIFI) | Runtime or compile-time modification of code, memory, registers, or messages | Cheap, flexible, automatable | May not represent true hardware fault distributions |
| Simulation-based | Faults injected into models (physics, sensor, plant, network simulators) | Safe, fast, massively parallel, repeatable | Fidelity of the simulator bounds validity |
| Model-based | Faults injected into formal or executable models (e.g., Simulink, SysML, hybrid automata) early in design | Early detection; supports exhaustive analysis | Gap between model and implementation |
| Protocol-level / network | Delay, loss, reorder, duplicate, corrupt, partition | Realistic for distributed robot fleets | Needs awareness of transport (UDP, shared memory) |
| Mutation-based | Systematic code mutations (e.g., operator replacement) to evaluate test-suite strength | Measures test adequacy | Does not model environmental faults |

Software-implemented techniques are commonly divided by *when* the fault enters:

- **Compile-time injection**: modify source or binaries before execution (e.g., mutation testing).
- **Runtime injection**: modify state during execution via triggers (time-based, event-based, or access-based), debuggers, ptrace-based tools, LD_PRELOAD interposition, or eBPF.

---

### Fault Injection Targets in a Robotic System

| Layer | Example faults | Typical injection point |
| --- | --- | --- |
| Sensors | LiDAR dropout, camera blur or blackout, IMU bias/drift, stuck-at value, GNSS loss or spoofing, encoder skipped ticks | Sensor driver, proxy node, simulator plugin |
| Actuators | Motor stuck, saturation, backlash, delayed response, reduced torque, brake failure | Actuator interface, simulator joint model |
| Communication | Loss, delay, jitter, reorder, duplication, corruption, partition, bandwidth cap | OS traffic control, middleware proxy, simulated network |
| Compute | CPU starvation, memory pressure, process kill, thread priority inversion, clock skew, disk full | cgroups, `stress-ng`, signals, container limits |
| Software | NaN/Inf values, out-of-range parameters, malformed messages, race conditions, bit flips | Message proxies, fuzzers, debuggers |
| Power | Brownout, battery sag, reboot | HIL programmable power supply |
| Environment | Slippery floor, occlusion, dynamic obstacles, lighting change | Simulator scenario parameters |
| Human / operator | Wrong command, out-of-order commands, bad configuration | Test harness, fuzzed command interface |

---

### Architecture of a Fault Injection Framework

A well-structured framework separates *what* to inject, *how* to inject, *what to observe*, and *what is acceptable*.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" role="img" aria-label="Fault injection experiment architecture">
<title>Fault Injection Experiment Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="300" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Fault Injection Experiment Architecture (svg_diagram)</text>
<rect x="20" y="80" width="130" height="70" rx="8" fill="#eef2f7" stroke="#333333" />
<text x="85" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Fault Spec</text>
<text x="85" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">type, target, timing, seed</text>
<rect x="190" y="80" width="130" height="70" rx="8" fill="#fdf1e3" stroke="#333333" />
<text x="255" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Injector</text>
<text x="255" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">proxy / netem / plugin</text>
<rect x="360" y="80" width="150" height="70" rx="8" fill="#e8f5e9" stroke="#333333" />
<text x="435" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">System Under Test</text>
<text x="435" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">sim, HIL, or hardware</text>
<rect x="550" y="80" width="130" height="70" rx="8" fill="#f3e5f5" stroke="#333333" />
<text x="615" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Monitors</text>
<text x="615" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">logs, bags, metrics</text>
<rect x="550" y="200" width="130" height="70" rx="8" fill="#fff9c4" stroke="#333333" />
<text x="615" y="228" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Oracle / Analyzer</text>
<text x="615" y="248" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">classify outcome</text>
<rect x="190" y="200" width="130" height="70" rx="8" fill="#ffebee" stroke="#333333" />
<text x="255" y="228" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Abort / Safety</text>
<text x="255" y="248" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">e-stop, rollback</text>
<line x1="150" y1="115" x2="188" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="320" y1="115" x2="358" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="510" y1="115" x2="548" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="615" y1="150" x2="615" y2="198" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="550" y1="235" x2="322" y2="235" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="255" y1="200" x2="255" y2="152" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
</svg>

**Components**

- **Fault specification**: declarative description (fault type, target, start time, duration, parameters, random seed).
- **Injector**: the mechanism that applies the fault (proxy node, traffic-control rule, simulator plugin, debugger script).
- **System under test (SUT)**: simulation, HIL rig, or physical robot in a constrained cell.
- **Monitors**: collect telemetry, logs, bag files, and timing data.
- **Oracle**: evaluates monitor data against invariants, temporal-logic properties, or golden-run comparisons.
- **Abort / safety layer**: independent of the SUT software under test (hardware e-stop, geofence, safety PLC) to bound the blast radius.

---

### Outcome Classification

Each injection run should be classified into exactly one outcome category. A common scheme:

| Outcome | Meaning | Acceptable? |
| --- | --- | --- |
| Masked | Fault had no observable effect (not activated or overwritten) | Yes |
| Detected and recovered | Mechanism detected the fault and restored full service | Yes |
| Detected, degraded mode | Reduced capability but within the safety envelope | Yes, if specified |
| Detected, safe stop | System entered a safe state (stopped, braked, held position) | Yes, if specified |
| Detected, unrecovered | Fault flagged but system could not act; behavior undefined | No |
| Silent data corruption | Wrong output delivered without detection | No |
| Hang / livelock | System stops responding or progressing without a safe state | No |
| Hazardous | Safety invariant violated (collision, over-speed, over-force) | No |

---

### Robustness Testing

#### Concepts

| Property | Question it answers |
| --- | --- |
| Reliability | How long does the system run without failure under expected conditions? |
| Robustness | Does it behave acceptably under unexpected inputs or conditions? |
| Resilience | How well does it recover after disruption? |
| Safety | Does it avoid unacceptable harm even when it fails? |

#### Approaches

1. **Interface fuzzing**: automatically generate malformed or boundary inputs for message interfaces, parameters, and command channels. Academic robotic-vehicle fuzzers such as RVFuzzer, PGFuzz, and RoboFuzz target control-parameter and message-level inputs for flight controllers and ROS-based systems [Inference: capabilities and maintenance status vary by project and version; check each repository].
2. **Ballista-style dictionary testing**: pair each function parameter type with a dictionary of exceptional values (NaN, Inf, zero, negative, max-int, null pointers, empty arrays) and observe crashes, hangs, and silent failures. The approach originated in Carnegie Mellon research on operating-system robustness.
3. **Property-based testing**: state invariants and let a framework generate many inputs and shrink counterexamples (e.g., Hypothesis for Python, QuickCheck-family tools).
4. **Boundary-value and equivalence-class analysis** applied to physical quantities (joint limits, velocity limits, payload mass, sensor range extremes).
5. **Noise and perturbation testing**: add Gaussian noise, bias, quantization, or adversarial perturbations to perception inputs and measure degradation of downstream estimates.
6. **Scenario-based and domain-randomized simulation**: vary friction, lighting, latency, and obstacle behavior across wide ranges.
7. **Falsification of temporal-logic specifications**: search the fault and scenario parameter space for runs that violate a formal requirement.

#### Quantitative Robustness with Signal Temporal Logic

Signal Temporal Logic (STL) is a formal language for specifying properties of real-valued, time-varying signals. Its *quantitative semantics* assigns each signal a real number, the robustness degree $\rho$, whose sign tells whether the property holds and whose magnitude indicates how strongly. For a predicate $\mu(x) > 0$:

$$\rho(\mu, x, t) = \mu(x(t))$$



$$\rho(\neg\varphi, x, t) = -\rho(\varphi, x, t)$$



$$\rho(\varphi \wedge \psi, x, t) = \min\big(\rho(\varphi, x, t), \rho(\psi, x, t)\big)$$



$$\rho(\mathbf{G}_{[a,b]}\varphi, x, t) = \min_{t' \in [t+a,\,t+b]} \rho(\varphi, x, t')$$



$$\rho(\mathbf{F}_{[a,b]}\varphi, x, t) = \max_{t' \in [t+a,\,t+b]} \rho(\varphi, x, t')$$

Example safety requirement: "for the whole mission, the distance $d(t)$ to the nearest obstacle stays above $d_{min}$":

$$\varphi = \mathbf{G}_{[0,T]}\big(d(t) - d_{min} > 0\big)$$

Falsification then becomes an optimization problem over fault parameters $\theta$ (fault type, onset time, duration, magnitude):

$$\theta^* = \arg\min_{\theta \in \Theta} \; \rho(\varphi, x_\theta)$$

If $\rho(\varphi, x_{\theta^*}) < 0$, then $\theta^*$ is a concrete counterexample, i.e., a fault scenario that causes a safety violation. Tools such as S-TaLiRo and Breach implement this idea for cyber-physical systems.

---

### Chaos Engineering

#### Principles

The published Principles of Chaos Engineering (originating from Netflix) describe an experimental loop:

1. **Define steady state** as measurable output of the system (not internal state).
2. **Hypothesize** that steady state continues in both the control and experimental groups.
3. **Introduce variables** that reflect real-world events (crashes, latency, partitions, resource exhaustion).
4. **Try to disprove** the hypothesis by looking for differences in steady state.
5. **Minimize blast radius** and provide the ability to abort immediately.
6. **Automate** experiments to run continuously where feasible.

#### Adapting Chaos Engineering to Robotics

| Cloud-service chaos | Robotics adaptation |
| --- | --- |
| Run in production | Run in simulation, HIL, shadow mode, or a fenced physical test cell first; physical production only with hardware safety layers |
| Steady state = request success rate, latency | Steady state = task success rate, control-loop jitter, localization error, mission completion time, safety-envelope margin |
| Kill a VM or container | Kill a node, driver, or fleet-management service; power-cycle a controller in HIL |
| Inject latency | Inject delay on DDS traffic, field-bus cycle jitter, or Wi-Fi roaming gaps |
| Blast radius = fraction of users | Blast radius = one robot, one cell, one speed-limited zone, one simulated fleet |
| Abort via rollback | Abort via e-stop, safe stop, geofence, speed limiter, hardware watchdog |

#### Experiment Lifecycle

```mermaid
flowchart TD
    A["Define steady state metrics"] --> B["Form hypothesis"]
    B --> C["Scope blast radius and abort conditions"]
    C --> D["Verify baseline is steady"]
    D -->|"not steady"| X["Skip and fix baseline"]
    D -->|"steady"| E["Inject fault"]
    E --> F["Observe monitors"]
    F --> G{"Abort condition met?"}
    G -->|"yes"| H["Rollback and safe stop"]
    G -->|"no"| I["Duration elapsed?"]
    I -->|"no"| F
    I -->|"yes"| H
    H --> J["Measure time to recover"]
    J --> K["Analyze: hypothesis held or disproved"]
    K --> L["Fix weakness and add regression test"]
    L --> M["Automate and schedule"]
```

#### Tooling Landscape

| Tool | Scope | Notes |
| --- | --- | --- |
| Chaos Toolkit | Python-based, declarative experiments (JSON/YAML) with probes, actions, rollbacks | Extensible with custom Python providers, well suited to wrapping robot-specific actions |
| Chaos Mesh, LitmusChaos | Kubernetes-native fault injection | Relevant for cloud/edge back ends of robot fleets |
| Gremlin | Commercial chaos platform | Host and container level |
| Toxiproxy | TCP proxy for network conditions | TCP only; not applicable to UDP-based DDS discovery and data |
| `tc netem`, `iptables` | Linux traffic control and packet filtering | Direct control of delay, loss, reorder, duplication, partitions |
| `stress-ng`, cgroups | CPU, memory, I/O pressure | Reproduces compute starvation |
| libfaketime | Clock manipulation via interposition | Clock skew and time jumps |
| ROS 2 `launch_testing` | Process-level integration tests in launch files | Kill, restart, and assert on node behavior |
| PX4 / ArduPilot SITL | Built-in failure and simulated-fault parameters | Names and options vary by firmware version |
| Simulator plugins (Gazebo, Isaac Sim, etc.) | Physics and sensor fault models | Fidelity depends on plugin |

*Tool capabilities and command syntax change between versions; verify against current documentation.*

---

### Practical Examples

#### Example 1: Sensor Fault Proxy Node (ROS 2, Python)

A proxy node sits between the real (or simulated) sensor and the consumer. The consumer subscribes to `scan_faulty` instead of `scan`. The fault mode is switched at runtime with a parameter.

```python
import copy
import math
import random
from collections import deque

import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import LaserScan


class LidarFaultProxy(Node):
    """Republishes /scan as /scan_faulty with a configurable fault applied."""

    def __init__(self):
        super().__init__("lidar_fault_proxy")
        self.declare_parameter("mode", "passthrough")
        # modes: passthrough | dropout | noise | stuck | delay | nan_burst
        self.declare_parameter("dropout_prob", 0.2)
        self.declare_parameter("noise_std", 0.05)
        self.declare_parameter("delay_msgs", 5)
        self.declare_parameter("nan_fraction", 0.3)
        self.declare_parameter("seed", 42)

        self._rng = random.Random(self.get_parameter("seed").value)
        self._frozen = None
        self._buffer = deque()

        self._pub = self.create_publisher(
            LaserScan, "scan_faulty", qos_profile_sensor_data)
        self._sub = self.create_subscription(
            LaserScan, "scan", self._on_scan, qos_profile_sensor_data)

    def _on_scan(self, msg: LaserScan):
        mode = self.get_parameter("mode").value
        out = msg

        if mode == "dropout":
            if self._rng.random() < self.get_parameter("dropout_prob").value:
                return  # omission fault: message is lost

        elif mode == "noise":
            std = self.get_parameter("noise_std").value
            out = copy.deepcopy(msg)
            out.ranges = [
                r + self._rng.gauss(0.0, std) if math.isfinite(r) else r
                for r in msg.ranges
            ]

        elif mode == "stuck":
            # Stuck-at fault: ranges freeze but the timestamp stays fresh,
            # so naive staleness checks do not catch it.
            if self._frozen is None:
                self._frozen = copy.deepcopy(msg)
            out = copy.deepcopy(self._frozen)
            out.header.stamp = msg.header.stamp

        elif mode == "delay":
            n = self.get_parameter("delay_msgs").value
            self._buffer.append(msg)
            if len(self._buffer) <= n:
                return
            out = self._buffer.popleft()  # timing fault: stale data delivered

        elif mode == "nan_burst":
            frac = self.get_parameter("nan_fraction").value
            out = copy.deepcopy(msg)
            count = int(len(out.ranges) * frac)
            start = self._rng.randrange(0, max(1, len(out.ranges) - count))
            for i in range(start, start + count):
                out.ranges[i] = float("nan")

        else:
            self._frozen = None  # reset stuck state when leaving the mode

        self._pub.publish(out)


def main():
    rclpy.init()
    node = LidarFaultProxy()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Usage**

```bash
ros2 run my_chaos_pkg lidar_fault_proxy
ros2 param set /lidar_fault_proxy mode dropout
ros2 param set /lidar_fault_proxy dropout_prob 0.5
ros2 param set /lidar_fault_proxy mode passthrough   # rollback
```

**Design notes**

- Seeding the random generator makes a run reproducible, provided that message arrival order is also deterministic (e.g., replaying a recorded bag).
- The *stuck* mode deliberately refreshes the timestamp. A consumer that only checks message age will not detect it; detection requires plausibility checks such as variance monitoring or cross-sensor consistency.
- Parameter changes take effect on the next message, giving time-triggered injection from an external scheduler.

#### Example 2: Network Faults with `tc netem` and `iptables`

```bash
# Add 100 ms delay, 20 ms jitter, 5% loss on interface eth0
sudo tc qdisc add dev eth0 root netem delay 100ms 20ms loss 5%

# Other netem effects (can be combined or replaced via 'change')
sudo tc qdisc change dev eth0 root netem delay 50ms 10ms duplicate 1%
sudo tc qdisc change dev eth0 root netem delay 50ms reorder 25% 50%
sudo tc qdisc change dev eth0 root netem corrupt 0.1%
sudo tc qdisc change dev eth0 root netem rate 1mbit

# Inspect and remove
tc qdisc show dev eth0
sudo tc qdisc del dev eth0 root

# Network partition from one peer (robot loses contact with a fleet server)
sudo iptables -A INPUT  -s 192.168.1.20 -j DROP
sudo iptables -A OUTPUT -d 192.168.1.20 -j DROP
# Rollback
sudo iptables -D INPUT  -s 192.168.1.20 -j DROP
sudo iptables -D OUTPUT -d 192.168.1.20 -j DROP
```

**Caveats**

- Applying `netem` to the loopback device (`lo`) affects *all* local traffic and can disturb unrelated services.
- Middleware that uses shared-memory transport between processes on one host may bypass the network stack entirely, making `netem` ineffective for same-host nodes. Behavior depends on the DDS vendor and configuration [Inference: verify with your specific middleware settings].
- Always schedule the rollback command (e.g., via `trap` in a script or a timed job) so a crashed test harness does not leave the network degraded.

#### Example 3: Framework-Agnostic Chaos Experiment Harness (Python)

This harness encodes the chaos lifecycle: verify baseline, inject, watch for abort conditions, always roll back, measure time to recovery.

```python
import time
from dataclasses import dataclass
from typing import Callable, Dict, Any


@dataclass
class ChaosExperiment:
    name: str
    steady_state: Callable[[], bool]      # True if system is healthy
    inject: Callable[[], None]            # apply the fault
    rollback: Callable[[], None]          # undo the fault (must be idempotent)
    abort_condition: Callable[[], bool]   # True if safety limits are breached
    duration_s: float = 30.0
    recovery_timeout_s: float = 20.0
    poll_s: float = 0.5

    def run(self) -> Dict[str, Any]:
        result: Dict[str, Any] = {"name": self.name}

        if not self.steady_state():
            result["status"] = "skipped_baseline_unsteady"
            return result

        injected = False
        try:
            self.inject()
            injected = True
            t0 = time.monotonic()
            result["status"] = "completed"
            while time.monotonic() - t0 < self.duration_s:
                if self.abort_condition():
                    result["status"] = "aborted"
                    break
                time.sleep(self.poll_s)
        except Exception as exc:  # injection or monitoring itself failed
            result["status"] = "error"
            result["error"] = repr(exc)
        finally:
            if injected:
                self.rollback()

        # Measure time to recover (TTR) after rollback
        t_rb = time.monotonic()
        recovered = False
        while time.monotonic() - t_rb < self.recovery_timeout_s:
            if self.steady_state():
                recovered = True
                break
            time.sleep(self.poll_s)

        result["recovered"] = recovered
        result["ttr_s"] = round(time.monotonic() - t_rb, 2) if recovered else None
        result["hypothesis_held"] = (
            result["status"] == "completed" and recovered
        )
        return result
```

**Example usage** (probe functions such as `scan_rate_hz`, `localization_error_m`, `min_obstacle_distance_m`, `set_param`, and `emergency_stop` are user-defined for the specific robot):

```python
exp = ChaosExperiment(
    name="lidar_dropout_50pct",
    steady_state=lambda: scan_rate_hz("/scan_faulty") > 8.0
                         and localization_error_m() < 0.15,
    inject=lambda: (set_param("/lidar_fault_proxy", "mode", "dropout"),
                    set_param("/lidar_fault_proxy", "dropout_prob", 0.5)),
    rollback=lambda: set_param("/lidar_fault_proxy", "mode", "passthrough"),
    abort_condition=lambda: min_obstacle_distance_m() < 0.30,
    duration_s=60,
)
print(exp.run())
```

**Output** (illustrative)

```text
{'name': 'lidar_dropout_50pct', 'status': 'completed', 'recovered': True, 'ttr_s': 1.0, 'hypothesis_held': True}
```

#### Example 4: Declarative Experiment with Chaos Toolkit

```json
{
  "version": "1.0.0",
  "title": "Navigation tolerates LiDAR dropout",
  "description": "Robot keeps localization error under 0.15 m while 50% of scans are lost.",
  "steady-state-hypothesis": {
    "title": "Navigation is healthy",
    "probes": [
      {
        "type": "probe",
        "name": "localization-error-ok",
        "tolerance": true,
        "provider": {
          "type": "python",
          "module": "robot_probes",
          "func": "localization_within_tolerance",
          "arguments": {"max_error_m": 0.15}
        }
      }
    ]
  },
  "method": [
    {
      "type": "action",
      "name": "enable-lidar-dropout",
      "provider": {
        "type": "python",
        "module": "robot_chaos",
        "func": "set_lidar_mode",
        "arguments": {"mode": "dropout", "prob": 0.5}
      },
      "pauses": {"after": 60}
    }
  ],
  "rollbacks": [
    {
      "type": "action",
      "name": "restore-lidar",
      "provider": {
        "type": "python",
        "module": "robot_chaos",
        "func": "set_lidar_mode",
        "arguments": {"mode": "passthrough", "prob": 0.0}
      }
    }
  ]
}
```

Run with `chaos run experiment.json`. The tool checks the steady-state hypothesis before and after the method, and executes rollbacks afterwards (details depend on the Chaos Toolkit version and configuration).

#### Example 5: Software Bit-Flip Injection

Single-event upsets in memory or registers can be emulated by flipping a single bit of a floating-point value in a message or state variable.

```python
import struct


def flip_bit_float32(value: float, bit: int) -> float:
    """Flip one bit (0 = LSB, 31 = sign) of an IEEE 754 float32."""
    (as_int,) = struct.unpack("<I", struct.pack("<f", value))
    as_int ^= (1 << bit)
    (flipped,) = struct.unpack("<f", struct.pack("<I", as_int))
    return flipped


for b in (0, 22, 23, 30, 31):
    print(b, flip_bit_float32(1.0, b))
```

**Output**

```text
0 1.0000001192092896
22 1.5
23 0.5
30 inf
31 -1.0
```

The effect depends strongly on bit position: low mantissa bits cause negligible error, high exponent bits can produce `inf` or enormous values, and the sign bit inverts direction. This motivates **range and plausibility checks** (e.g., reject velocity commands outside the physical envelope) as a low-cost mitigation.

#### Example 6: Property-Based Robustness Test (Hypothesis)

A velocity limiter must never emit a non-finite command, exceed the speed limit, or exceed the acceleration limit, regardless of what the upstream planner sends.

```python
import math
from hypothesis import given, strategies as st


def limit_velocity(v_cmd, v_prev, v_max, a_max, dt):
    if not math.isfinite(v_cmd):
        v_cmd = 0.0                         # fail-safe on NaN / Inf
    v_cmd = max(-v_max, min(v_max, v_cmd))  # speed limit
    dv = a_max * dt
    return max(v_prev - dv, min(v_prev + dv, v_cmd))  # acceleration limit


@given(
    v_cmd=st.floats(allow_nan=True, allow_infinity=True),
    v_prev=st.floats(min_value=-2.0, max_value=2.0),
    dt=st.floats(min_value=1e-3, max_value=0.1),
)
def test_limiter_invariants(v_cmd, v_prev, dt):
    v_max, a_max = 2.0, 1.5
    out = limit_velocity(v_cmd, v_prev, v_max, a_max, dt)
    assert math.isfinite(out)
    assert abs(out) <= v_max + 1e-9
    assert abs(out - v_prev) <= a_max * dt + 1e-9
```

Hypothesis generates edge values (NaN, infinities, zeros, extremes) automatically and shrinks any failing input to a minimal counterexample.

#### Example 7: Process Crash and Resource Starvation

```bash
# Crash fault: kill a node abruptly (no graceful shutdown)
pkill -SIGKILL -f controller_server

# Graceful shutdown for comparison (lifecycle-managed node)
ros2 lifecycle set /controller_server shutdown

# CPU starvation: 4 workers at full load for 60 s
stress-ng --cpu 4 --timeout 60s

# Memory pressure: 2 workers allocating 1 GiB each for 60 s
stress-ng --vm 2 --vm-bytes 1G --timeout 60s
```

**Expected observations to assert**

- A supervisor (launch system respawn, systemd, container orchestrator, or lifecycle manager) restarts the process within the allowed recovery time.
- During the outage, downstream nodes either hold a safe command (e.g., zero velocity) or the hardware watchdog triggers a safe stop; the robot must not continue on the last non-zero command indefinitely.
- After restart, state is recovered or re-initialized consistently (no duplicate goals, no stale transforms).

#### Example 8: Firmware-Level Failure Injection (PX4 SITL)

PX4 provides a `failure` shell command for simulated sensor and actuator failures. It must be enabled with a parameter. Component names and failure types vary by firmware version, so consult the current PX4 documentation.

```text
pxh> param set SYS_FAILURE_EN 1
pxh> failure gps off
pxh> failure gps ok
pxh> failure motor off -i 1
pxh> failure rc_signal off
```

Typical failure types include `ok`, `off`, `stuck`, `garbage`, `wrong`, `slow`, `delayed`, and `intermittent`, with applicability depending on the component. ArduPilot SITL offers analogous `SIM_*` parameters whose names differ across versions.

---

### Fault-Tolerance Mechanisms Under Test

Fault injection validates that the mechanisms intended to contain faults actually work. Each mechanism should have at least one injection test that exercises it.

| Fault | Mechanism | Test oracle |
| --- | --- | --- |
| Node crash | Supervisor restart, lifecycle management | Service restored within $T_{recover}$; no stale commands |
| Lost heartbeat | Watchdog timer, heartbeat monitor | Safe stop within $T_{watchdog}$ |
| Sensor dropout | Timeout detection, fallback sensor, dead reckoning | Localization error bounded; degraded-mode flag raised |
| Stuck or drifting sensor | Plausibility checks, redundancy voting, cross-sensor consistency | Fault flagged; faulty source excluded |
| Message delay or loss | Middleware QoS (deadline, liveliness, lifespan), retry with backoff | Deadline-miss callback fires; controller does not use stale data |
| Planner failure | Behavior-tree fallback, recovery behaviors | Recovery executed; mission continues or aborts cleanly |
| Actuator fault | Saturation handling, reconfiguration, safe state | Robot stops or follows reduced-capability plan |
| Overload | Load shedding, priority scheduling, circuit breakers | Safety-critical loop meets its deadline |
| Redundant channel disagreement | Triple modular redundancy (TMR), 2-out-of-3 voting | Majority value selected; dissenting channel flagged |

**QoS refresher**: ROS 2 uses DDS Quality-of-Service policies. *Deadline* defines the maximum expected interval between samples, *Liveliness* defines how a publisher proves it is alive, and *Lifespan* defines how long a sample remains valid. Injecting delay and dropout then verifies that these policies and their callbacks are configured and handled correctly.

**Safe-state concepts**: *fail-safe* means the system moves to a state with no unacceptable hazard (e.g., stop); *fail-operational* means the system continues to provide the essential service after a fault (required when stopping itself is hazardous, e.g., a robot carrying a load over people).

---

### Experiment Design

#### Defining Steady State for Robots

Choose externally observable, quantitative metrics:

- Control-loop period and jitter (e.g., 99th percentile deadline misses).
- Localization error against ground truth (simulation) or a reference system.
- Task success rate and mean mission time over repeated trials.
- Minimum distance to obstacles and humans (safety envelope margin).
- Command-to-actuation latency.
- Count of safety-system activations (e-stops, protective stops).

#### Fault Space Sampling

The fault space is parameterized by type, target, onset time, duration, and magnitude. Strategies:

- **Exhaustive** over small discrete sets (e.g., every sensor × every failure mode).
- **Random** sampling with fixed seeds.
- **Stratified / Latin hypercube** sampling for continuous parameters (magnitude, onset).
- **Coverage-guided or optimization-based** search that favors parameters near the safety boundary (e.g., minimizing STL robustness).
- **Operational-profile-weighted** sampling that matches field failure statistics.

**Onset timing matters**: the same fault injected during straight cruising and during a tight turn near an obstacle can produce different outcomes. Inject at distinct mission phases (idle, accelerating, grasping, handover, docking).

#### Golden Run Comparison

Execute a fault-free *golden run* with identical seed and scenario. Compare the trajectory, outputs, and timing of fault runs against it. Deviations beyond a defined tolerance classify the run as non-masked and trigger deeper analysis.

#### Reproducibility Checklist

- Record the fault specification, random seed, software versions, and configuration.
- Record all inputs (e.g., rosbag2) so a failing run can be replayed deterministically where possible.
- Use simulated time (`use_sim_time`) where determinism matters, and keep wall-clock tests separate for real-time behavior.
- Log injection and rollback timestamps in the same time base as the system under test.

---

### Safety Standards Context

Functional-safety standards generally require evidence that safety mechanisms work, and fault injection (sometimes called fault insertion testing) is a recognized verification technique:

- **IEC 61508** (general functional safety of electrical/electronic/programmable systems) lists fault insertion and related techniques among its verification measures.
- **ISO 26262** (road vehicles) includes fault injection testing among methods for verifying safety mechanisms and diagnostic coverage.
- **ISO 13849** and **IEC 62061** (machinery safety) and **ISO 10218** (industrial robots) address safety-related control functions and fault handling for robotic machinery.

The recommended rigor depends on the integrity level (SIL, ASIL, Performance Level) and the exact clause; consult the current text of the applicable standard rather than relying on this summary.

---

### Integrating Into Development Workflow

```mermaid
flowchart LR
    A["Commit"] --> B["Unit tests with property-based and fuzz inputs"]
    B --> C["Simulation fault suite on pull request"]
    C --> D["Nightly randomized fault campaign in simulation"]
    D --> E["HIL fault insertion campaign"]
    E --> F["Fenced physical test cell"]
    F --> G["Game day with operators"]
    G --> H["Findings become regression tests"]
    H --> A
```

| Stage | Scope | Example checks |
| --- | --- | --- |
| Unit | Functions and components | NaN/Inf handling, boundary values, invariants |
| Integration (simulation) | Multi-node behavior | Node kill and restart, sensor dropout, delay, QoS violations |
| Nightly campaign | Randomized fault space | Thousands of seeded runs, outcome classification, STL falsification |
| HIL | Real controllers, simulated plant | Electrical fault insertion, power brownouts, field-bus faults |
| Physical test cell | Real robot with hardware safety | Speed-limited, fenced, e-stop covered experiments |
| Game day | Teams rehearse incident response | Operators and engineers respond to staged failures, validating runbooks and alarms |

---

### Common Pitfalls and Best Practices

**Pitfalls**

- **Unsafe experiments**: injecting faults on a physical robot without independent hardware safety layers or speed/force limits.
- **Weak oracles**: only checking that the process did not crash, while ignoring silent data corruption or unsafe behavior.
- **Unrealistic fault models**: injecting only fail-stop faults when real failures are mostly value and timing faults.
- **Injector bugs mistaken for system bugs**: the proxy, not the SUT, introduces unintended behavior (e.g., altering timestamps).
- **Non-reproducibility**: unseeded randomness and unrecorded schedules make failures impossible to analyze.
- **Leftover faults**: a harness crash leaves `netem` rules, `iptables` rules, or modified parameters in place.
- **Testing only the single-fault case**: real incidents are often combinations (sensor fault during network degradation).
- **Simulator over-trust**: faults behave differently in simulation than on hardware; a pass in simulation is evidence, not proof.

**Best Practices**

- Start with a hypothesis and a single fault; increase complexity gradually (single → compound → cascading).
- Keep an independent, simple, hardware-level safety layer that does not depend on the software under test.
- Make every injection reversible with a timed automatic rollback.
- Treat each discovered weakness as a regression test with its fault specification stored in version control.
- Track metrics over time: fault coverage, time to detect, time to recover, and count of hazardous outcomes per campaign.
- Use fault trees, FMEA, and hazard analysis (e.g., HAZOP, STPA) to *derive* the fault list, so injection targets reflect actual hazards.
- Combine techniques: fuzzing for input robustness, injection for mechanism validation, chaos experiments for system-level confidence.

---

**Conclusion**

Fault injection, robustness testing, and chaos engineering form a layered strategy for building confidence that robotic and automation software behaves safely when conditions are not nominal. Fault injection supplies the controlled disturbances, robustness testing characterizes behavior across invalid and extreme inputs, and chaos engineering embeds both in a hypothesis-driven, continuously automated, blast-radius-limited practice. Their value depends on realistic fault models, rigorous oracles, reproducible experiments, and independent safety layers that make aggressive experimentation survivable.

**Related Topics**

- Hazard analysis and fault modeling: FMEA, fault tree analysis, STPA
- Signal Temporal Logic falsification and runtime verification
- Fuzzing for robotic interfaces and message formats
- Hardware-in-the-loop and fault insertion units
- Simulation-based testing and scenario generation
- Watchdogs, heartbeats, and safe-state design
- Middleware QoS configuration and fault handling
- Observability: tracing, metrics, and bag-based replay
- Redundancy architectures: TMR, voting, fail-operational design
- Safety standards compliance: IEC 61508, ISO 26262, ISO 13849
- Game days and incident-response rehearsal
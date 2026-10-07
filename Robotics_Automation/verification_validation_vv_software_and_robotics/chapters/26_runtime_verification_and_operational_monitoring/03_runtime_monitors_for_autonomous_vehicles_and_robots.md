## Runtime Monitors for Autonomous Vehicles and Robots


### Overview

A **runtime monitor** for an autonomous vehicle or robot is a component that observes the system during operation (in simulation, hardware-in-the-loop testing, or the field), evaluates what it observes against a formal or engineered specification, and emits a verdict that downstream logic can act on. Unlike design-time verification, which reasons about models, a runtime monitor checks the **actual** behavior of the deployed software, sensors, actuators, and environment.

Two refreshers on foundational concepts used throughout this item:

- **Runtime Verification (RV):** a lightweight formal technique in which a monitor synthesized from a formal property judges a single observed execution trace, emitting verdicts such as conclusively satisfied ($\top$), conclusively violated ($\bot$), or inconclusive ($?$).
- **Runtime assurance (RTA):** an architecture in which an unverified or complex "performance" component is supervised by a monitor and a verified fallback ("safety") component, so that overall safety rests on the small verified part.

Autonomous vehicles (AVs) and robots are a demanding target for monitoring because they combine:

- **Learning-enabled perception and planning** that resists exhaustive verification.
- **Open, uncertain environments** whose full behavior cannot be enumerated at design time.
- **Hard real-time and physical constraints**, where late or wrong reactions cause physical harm.
- **Noisy, partial observation** through imperfect sensors and state estimators.
- **Regulatory and safety-standard pressure** (functional safety, safety of the intended functionality, safety cases) that requires evidence of ongoing safe operation.

**Key Points**

- Monitors in this domain are typically **layered**: hardware/health monitors, signal-plausibility monitors, specification (temporal-logic) monitors, and learned-component monitors (out-of-distribution and uncertainty detectors).
- The dominant architectural pattern is **monitor + safe fallback** (Simplex/runtime assurance), where a violation or predicted violation triggers a transition to a minimal-risk behavior.
- A monitor's value is bounded by its **observability, specification quality, latency, and false-alarm rate**; a monitor that cries wolf gets disabled, and one that misses violations gives false assurance.
- Monitors must themselves be **validated, resource-bounded, and (ideally) independent** of the components they supervise.
- Monitoring supports several V&V goals at once: **test oracles**, **safety mechanisms in operation**, **assumption checking for offline proofs**, and **field data collection for continuous assurance**.

---

### What Is Monitored: A Taxonomy

```mermaid
flowchart TD
    A[Monitored aspects of an autonomous system] --> B[Platform health]
    A --> C[Signal and data plausibility]
    A --> D[Behavioral specification]
    A --> E[Learning-enabled components]
    A --> F[Environment and assumptions]
    B --> B1[Heartbeats, watchdogs, timing, resource usage]
    C --> C1[Sensor range, rate, cross-sensor consistency, estimator residuals]
    D --> D1[Traffic rules, safety envelopes, mission logic, protocols]
    E --> E1[Out-of-distribution inputs, uncertainty, temporal consistency]
    F --> F1[Operational design domain, noise bounds, model validity]
```

| Category | What is checked | Typical failure detected |
| --- | --- | --- |
| **Platform / health** | Node liveness, message rates and latency, CPU/memory load, watchdog timers, clock sync | Crashed or stalled process, missed deadline, overloaded compute |
| **Signal plausibility** | Value ranges, rate-of-change limits, staleness, cross-sensor agreement, estimator innovation | Stuck or drifting sensor, dropped frames, calibration loss |
| **Behavioral / specification** | Safety envelopes, separation distances, rule compliance, mission ordering | Unsafe maneuver, rule violation, incorrect mode transition |
| **Actuation consistency** | Commanded vs. achieved motion, saturation, tracking error | Actuator fault, degraded traction, control instability |
| **Learning-enabled components** | Input novelty, predictive uncertainty, output consistency over time | Perception failure on unfamiliar scenes, unstable detections |
| **Environment and assumptions** | Whether operating conditions match those assumed in offline verification | Weather or terrain beyond the operational design domain |

---

### Monitor Architectures

#### 1. Passive Monitor (Observe and Report)

The monitor consumes a stream of events or signals and logs or alerts, with no ability to alter behavior. Used for testing, data collection, and post-hoc analysis. Lowest risk of interfering with the system.

#### 2. Runtime Assurance (Simplex) Architecture

```mermaid
flowchart LR
    S[Sensors and state estimate] --> PC[Performance controller: complex, possibly learned]
    S --> SC[Safety controller: simple, verified]
    S --> DM[Decision module / monitor]
    PC --> SW{Switch}
    SC --> SW
    DM -->|select| SW
    SW --> ACT[Actuators]
    ACT --> ENV[Plant and environment]
    ENV --> S
```

- The **performance controller** (PC) is optimized for capability and may be learned or otherwise unverified.
- The **safety controller** (SC) is simple enough to be formally verified and guarantees safety within a recoverable region.
- The **decision module** monitors state and the PC's proposed commands. If the system is near the boundary of the region from which the SC can still recover, it switches control to the SC.
- Safety argument: the verified SC plus the correctness of the decision logic, rather than the correctness of the PC.

The key design condition is that the switching region is conservative enough that the SC can always recover after a switch. Deriving that region typically uses reachability analysis or barrier certificates.

#### 3. Safety Filter / Shield

A monitor-enforcer sits between the planner (or policy) and the actuators and **modifies** an unsafe command minimally, rather than switching wholesale to another controller. Common realizations include Control Barrier Function (CBF) quadratic-program filters and discrete shields synthesized from a safety automaton for reinforcement-learning policies.

#### 4. Multi-Layer (Defense-in-Depth) Monitoring

```mermaid
flowchart TD
    L1[Layer 1: Hardware and platform health monitors] --> L2[Layer 2: Sensor and estimator plausibility monitors]
    L2 --> L3[Layer 3: Learned-component monitors: OOD, uncertainty]
    L3 --> L4[Layer 4: Specification monitors: temporal-logic safety and rules]
    L4 --> L5[Layer 5: Supervisor: fallback selection and minimal-risk maneuver]
    L5 --> L6[Layer 6: Logging and field-data pipeline for continuous assurance]
```

Each layer catches a different failure class; a supervisor arbitrates among verdicts and selects a degraded mode or minimal-risk condition (for example, controlled stop or pull-over).

#### 5. Placement and Independence

| Placement | Advantage | Risk |
| --- | --- | --- |
| **In-process (same node)** | Lowest latency, direct data access | Shares crashes, memory faults, and timing with the monitored code |
| **Separate process on the same computer** | Fault isolation at OS level | Shared hardware, scheduling contention |
| **Separate computer or safety MCU** | Strong independence, independent power/clock possible | Extra cost, communication latency, limited compute |
| **Hardware monitor (FPGA/ASIC/trace port)** | Minimal perturbation, deterministic timing | Limited flexibility, higher development cost |
| **Remote / cloud** | Rich analysis, fleet-level learning | Not suitable for hard real-time reactions; connectivity dependence |

Independence matters: a monitor that shares the same fault (clock, memory, power, bug) as the monitored component can fail simultaneously with it. For safety-critical use, monitors are commonly hosted on a separate, simpler, and more rigorously developed platform.

---

### Specification-Based Monitoring

#### What to Specify

| Domain | Example requirement | Suitable formalism |
| --- | --- | --- |
| **Longitudinal safety** | Maintain a safe following distance as a function of speed | STL with predicates, or an analytic safety-distance model |
| **Lateral safety** | Stay within lane bounds unless a lane-change is in progress | STL / past-time LTL |
| **Rules of the road** | Stop at a stop sign, yield to pedestrians in crosswalks | Temporal logic with map-derived predicates |
| **Mission logic** | Visit waypoints in order, return to base on low battery | LTL / LTLf, behavior-tree-derived properties |
| **Timing** | Control output within $T$ ms of a sensor update | MTL bounded response |
| **Human-robot interaction** | Reduce speed when a human enters a protective zone | STL with distance predicates |
| **Protocol / mode logic** | Mode transitions follow the allowed state machine | Automata / regular expressions |

**Example (STL, longitudinal safety)**

"Whenever the gap to the lead vehicle is less than the required safe distance, the ego vehicle must brake (deceleration at least $a_{\min}$) within 0.3 s, and the gap must recover within 5 s."

$$\mathbf{G}\Big( (\text{gap} < d_{\text{safe}}(v)) \rightarrow \mathbf{F}_{[0,0.3]}\,(a \le -a_{\min}) \;\wedge\; \mathbf{F}_{[0,5]}\,(\text{gap} \ge d_{\text{safe}}(v)) \Big)$$

where $d_{\text{safe}}(v)$ is a speed-dependent safe distance. A common closed-form choice is a responsibility-style formula of the form

$$d_{\text{safe}}(v_r, v_f) = \max\Big(0,\; v_r \rho + \tfrac{1}{2} a_{\max} \rho^2 + \tfrac{(v_r + \rho a_{\max})^2}{2 b_{\min}} - \tfrac{v_f^2}{2 b_{\max}}\Big)$$

with rear-vehicle speed $v_r$, front-vehicle speed $v_f$, reaction time $\rho$, and acceleration/braking bounds. [Inference] The exact parameterization and its legal or normative status differ across published models and jurisdictions; the parameters must be chosen and justified for the specific deployment.

#### Quantitative Robustness as a Margin Signal

STL robustness converts a Boolean verdict into a continuous safety margin that can serve as an early warning. Given the predicate $\mu = \text{gap} - d_{\text{safe}}$, positive robustness indicates margin, and a downward trend toward zero signals an approaching violation before it occurs. A supervisor can use thresholds on robustness to trigger graded responses (warn, degrade, stop).

#### Worked Monitor Example

```python
from collections import deque
from dataclasses import dataclass

@dataclass
class Sample:
    t: float          # timestamp (s)
    gap: float        # distance to lead vehicle (m)
    v_ego: float      # ego speed (m/s)
    v_lead: float     # lead speed (m/s)
    accel: float      # ego longitudinal acceleration (m/s^2)

def d_safe(v_r, v_f, rho=0.5, a_max=2.0, b_min=4.0, b_max=8.0):
    """Illustrative responsibility-style safe distance. Parameters are placeholders."""
    v_after = v_r + rho * a_max
    d = v_r * rho + 0.5 * a_max * rho**2 + v_after**2 / (2 * b_min) - v_f**2 / (2 * b_max)
    return max(0.0, d)

class FollowingDistanceMonitor:
    """
    Online monitor for:
        G( gap < d_safe  ->  F_[0,T_brake] accel <= -a_min )
    A pending obligation is opened whenever the antecedent becomes true and
    is discharged if braking occurs within T_brake; otherwise BOTTOM.
    Also reports instantaneous robustness  rho = gap - d_safe.
    """
    def __init__(self, t_brake=0.3, a_min=2.0):
        self.t_brake, self.a_min = t_brake, a_min
        self.pending = deque()          # deadlines for open obligations
        self.violated = False

    def step(self, s: Sample) -> dict:
        margin = s.gap - d_safe(s.v_ego, s.v_lead)
        if margin < 0 and not self.pending:
            self.pending.append(s.t + self.t_brake)     # open obligation
        if s.accel <= -self.a_min:
            self.pending.clear()                        # obligation discharged
        if self.pending and s.t > self.pending[0]:
            self.violated = True                        # deadline missed
        verdict = "BOTTOM" if self.violated else "?"
        return {"t": s.t, "robustness": round(margin, 2), "verdict": verdict}

mon = FollowingDistanceMonitor()
trace = [
    Sample(0.0, 30.0, 15.0, 15.0,  0.0),
    Sample(0.1, 12.0, 15.0, 10.0,  0.0),   # gap collapses, obligation opens
    Sample(0.2, 10.5, 15.0,  9.0,  0.0),
    Sample(0.3, 9.0,  15.0,  8.0,  0.0),
    Sample(0.5, 7.5,  15.0,  7.0,  0.0),   # deadline missed -> violation
]
for s in trace:
    print(mon.step(s))
```

**Output**

The robustness value drops from positive to negative when the gap collapses, an obligation opens, and because no braking occurs before the 0.3 s deadline, the verdict becomes `BOTTOM` at the last sample. [Inference] The printed values depend on the placeholder safe-distance parameters.

---

### Signal Plausibility and Health Monitors

These are the most common monitors in deployed systems, often implemented as simple, cheap, and independently verifiable checks.

| Check | Rule | Example trigger |
| --- | --- | --- |
| **Range** | $x_{\min} \le x \le x_{\max}$ | Wheel speed of 900 m/s |
| **Rate of change** | $|x_k - x_{k-1}|/\Delta t \le r_{\max}$ | Position jump inconsistent with vehicle dynamics |
| **Staleness / timeout** | $t_{\text{now}} - t_{\text{last}} \le T_{\text{timeout}}$ | Lidar frames stop arriving |
| **Frame/message rate** | Observed rate within tolerance of nominal | Camera dropped to 5 Hz from 30 Hz |
| **Stuck-at / flatline** | Variance over window above a minimum | Frozen sensor output |
| **Cross-sensor agreement** | $|y_1 - y_2| \le \tau$ for redundant sensors | GNSS vs. odometry divergence |
| **Estimator consistency** | Innovation (residual) statistics match filter covariance | Filter divergence, model mismatch |
| **Command-versus-response** | Achieved motion tracks commanded motion | Actuator fault or slip |
| **Watchdog / heartbeat** | Periodic alive message from each critical node | Crashed planner process |

**Estimator consistency (innovation-based test).** For a Kalman filter with innovation $\nu_k$ and innovation covariance $S_k$, the normalized innovation squared

$$\epsilon_k = \nu_k^\top S_k^{-1} \nu_k$$

follows a chi-squared distribution with $\dim(\nu)$ degrees of freedom when the filter is consistent (under its modeling assumptions). A monitor can flag persistent excursions of $\epsilon_k$ above a chosen confidence threshold. [Inference] The statistical guarantee holds only if the filter's noise and linearization assumptions are approximately valid.

**Example**

```python
import time
from collections import deque
import numpy as np

class PlausibilityMonitor:
    """Bundles staleness, range, rate-of-change, and flatline checks for one signal."""
    def __init__(self, name, lo, hi, max_rate, timeout, flat_window=20, flat_eps=1e-9):
        self.name, self.lo, self.hi = name, lo, hi
        self.max_rate, self.timeout = max_rate, timeout
        self.hist = deque(maxlen=flat_window)
        self.flat_eps = flat_eps
        self.last_t, self.last_x = None, None

    def check(self, x, t):
        faults = []
        if not (self.lo <= x <= self.hi):
            faults.append("range")
        if self.last_t is not None:
            dt = t - self.last_t
            if dt > self.timeout:
                faults.append("stale")
            if dt > 0 and abs(x - self.last_x) / dt > self.max_rate:
                faults.append("rate")
        self.hist.append(x)
        if len(self.hist) == self.hist.maxlen and np.var(self.hist) < self.flat_eps:
            faults.append("flatline")
        self.last_t, self.last_x = t, x
        return faults

def watchdog_expired(last_heartbeat_t, now, period, misses_allowed=2):
    return (now - last_heartbeat_t) > period * (misses_allowed + 1)

speed_mon = PlausibilityMonitor("wheel_speed", lo=0.0, hi=40.0, max_rate=15.0, timeout=0.2)
print(speed_mon.check(10.0, 0.00))   # []
print(speed_mon.check(10.5, 0.05))   # []
print(speed_mon.check(35.0, 0.10))   # ['rate']   (implausible acceleration)
```

**Output**

The third call reports a `rate` fault because a change from 10.5 to 35.0 m/s in 0.05 s implies an acceleration far beyond the configured limit.

#### Threshold Design and Debouncing

Raw thresholds cause false alarms under noise. Common techniques:

- **Debouncing / persistence:** require the fault condition for $N$ consecutive samples or $T$ seconds before declaring a fault.
- **Hysteresis:** use different thresholds for raising and clearing a fault to avoid chatter.
- **Adaptive thresholds:** scale thresholds with operating conditions (speed, temperature).
- **Fault-level grading:** map severity to responses (log, warn, degrade, stop).

---

### Monitoring Learning-Enabled Components

Learned perception, prediction, and planning components typically cannot be exhaustively verified, so runtime monitors compensate.

#### Categories of Learned-Component Monitors

| Monitor type | Idea | Limitations |
| --- | --- | --- |
| **Out-of-distribution (OOD) / novelty detection** | Flag inputs unlike training data (feature-space distance, density models, reconstruction error, ensemble disagreement) | Detector reliability is an empirical claim; may miss shifts that harm the network yet appear in-distribution |
| **Uncertainty estimation** | Predictive variance from ensembles, Monte Carlo dropout, or calibrated confidence | Uncertainty estimates can be miscalibrated under shift |
| **Conformal prediction** | Wrap predictions with sets/intervals with finite-sample coverage guarantees under exchangeability | Guarantee assumes exchangeable data; distribution shift weakens it |
| **Temporal consistency** | Detections and tracks should be stable across frames (an object should not vanish for one frame) | Genuine occlusions and fast dynamics can look inconsistent |
| **Cross-modal consistency** | Camera, lidar, and radar detections should agree | Sensor-specific blind spots and calibration errors |
| **Physical plausibility** | Predicted trajectories obey dynamics and map constraints | Model errors in the plausibility model |
| **Specification-based output monitoring** | Check network outputs and downstream behavior with temporal-logic properties | Limited to what the specification captures |
| **Assumption monitoring** | Check that runtime conditions match the region in which offline verification or validation was performed | Requires an explicit, checkable operational design domain |

#### Perception Monitoring Example

A **temporal-consistency** monitor for object tracks: an object detected with high confidence for $k$ consecutive frames should not disappear in one frame unless it is leaving the field of view or plausibly occluded.

$$\mathbf{G}\Big( \big(\text{tracked}(id) \,\wedge\, \mathbf{Y}\,\text{tracked}(id) \,\wedge\, \text{in\_fov}(id)\big) \rightarrow \text{detected}(id) \Big)$$

Violations do not necessarily mean the perception is wrong (occlusion, for example), so this monitor produces a **suspicion score** that feeds a supervisor rather than a hard failure.

```python
from collections import defaultdict

class TrackConsistencyMonitor:
    """Counts unexplained disappearances of established tracks."""
    def __init__(self, min_age=5, max_miss=1):
        self.age = defaultdict(int)
        self.miss = defaultdict(int)
        self.min_age, self.max_miss = min_age, max_miss

    def update(self, detected_ids: set, in_fov: set, occluded: set):
        alerts = []
        for tid in list(self.age):
            if tid in detected_ids:
                self.age[tid] += 1
                self.miss[tid] = 0
            elif tid in in_fov and tid not in occluded and self.age[tid] >= self.min_age:
                self.miss[tid] += 1
                if self.miss[tid] > self.max_miss:
                    alerts.append(("unexplained_dropout", tid))
        for tid in detected_ids:
            self.age.setdefault(tid, 1)
        return alerts

mon = TrackConsistencyMonitor(min_age=3, max_miss=1)
frames = [({1}, {1}, set())] * 4 + [(set(), {1}, set()), (set(), {1}, set())]
for det, fov, occ in frames:
    print(mon.update(det, fov, occ))
```

**Output**

The first four frames produce no alerts; on the second consecutive missed frame while object 1 is still in the field of view and not occluded, an `unexplained_dropout` alert is raised.

#### Out-of-Distribution Monitoring Sketch

```python
import numpy as np

class MahalanobisOODMonitor:
    """
    Fits a Gaussian to training-set features; at runtime flags inputs whose
    squared Mahalanobis distance exceeds a threshold calibrated on held-out
    in-distribution data (e.g., a chosen percentile).
    """
    def fit(self, feats: np.ndarray, percentile=99.0):
        self.mu = feats.mean(axis=0)
        cov = np.cov(feats, rowvar=False) + 1e-6 * np.eye(feats.shape[1])
        self.prec = np.linalg.inv(cov)
        d2 = np.array([self._d2(f) for f in feats])
        self.threshold = np.percentile(d2, percentile)
        return self

    def _d2(self, f):
        diff = f - self.mu
        return float(diff @ self.prec @ diff)

    def is_ood(self, f: np.ndarray) -> bool:
        return self._d2(f) > self.threshold

rng = np.random.default_rng(0)
train = rng.normal(0, 1, size=(2000, 8))
mon = MahalanobisOODMonitor().fit(train)
print(mon.is_ood(rng.normal(0, 1, 8)))      # typically False (in-distribution)
print(mon.is_ood(rng.normal(6, 1, 8)))      # typically True  (shifted input)
```

**Output**

An in-distribution sample is usually accepted, and a strongly shifted sample is usually flagged. [Inference] Feature-space Gaussian assumptions are approximate; threshold choice trades false alarms against missed detections and should be validated on realistic shifted data.

**Conclusion (of this subsection)**

Learned-component monitors provide *evidence*, not proof. Their outputs should feed a supervisor that combines multiple weak signals, and their false-positive/false-negative rates belong in the safety case as measured quantities.

---

### Reaction Strategies and Minimal-Risk Behavior

A verdict only improves safety if a defined reaction follows it.

| Severity | Typical reaction |
| --- | --- |
| **Informational** | Log with timestamp and context; increment counters |
| **Warning** | Alert operator/remote supervisor; increase conservatism (lower speed limit, larger margins) |
| **Degraded operation** | Switch to a simpler controller or reduced capability mode; disable non-essential features |
| **Safe stop / minimal-risk maneuver** | Controlled deceleration to standstill, pull-over, or return to a safe location |
| **Emergency stop** | Immediate braking or motor-power cut (with awareness of secondary hazards such as rear-end collisions or loss of steering assist) |
| **Handover** | Request human takeover with adequate time budget (relevant only where the operational concept includes a human fallback) |

**Design considerations:**

- The fallback must itself be **available** when the fault occurs (for example, a braking fallback that depends on the same failed computer is no fallback).
- **Minimal-risk condition** depends on context: stopping in a live traffic lane may be more hazardous than continuing to a shoulder; the fallback must be chosen with the environment in mind.
- **Transition safety:** switching controllers can cause discontinuities (jerk, actuator saturation); the switching logic should be designed and verified as part of the safety case.
- **Latching vs. recovering:** some faults should latch until a human or maintenance action clears them; others can auto-recover after a debounced period.

```mermaid
stateDiagram-v2
    [*] --> Nominal
    Nominal --> Warning: soft threshold crossed
    Warning --> Nominal: recovered after debounce
    Warning --> Degraded: persistent or worsening
    Nominal --> Degraded: subsystem fault
    Degraded --> MinimalRisk: hard violation or loss of capability
    Nominal --> MinimalRisk: critical violation
    MinimalRisk --> Stopped: reached safe state
    Stopped --> Nominal: verified restart
```

---

### Timing, Resources, and Real-Time Constraints

- **Detection latency budget:** the time from a hazardous condition arising to the completed reaction must fit within the physical time budget (for example, stopping distance at the current speed). The monitor's sampling period, processing time, verdict delay (future-time operators), and actuation latency all count.
- **Bounded worst-case execution time (WCET):** monitors in the control path should have analyzable WCET, constant per-event cost where possible, and bounded memory (fixed-size windows, no unbounded dynamic allocation).
- **Scheduling:** run monitors at appropriate priorities or on dedicated cores, and avoid priority inversion with the monitored tasks.
- **Probe effect:** instrumentation changes timing; measure and budget for it.
- **Bounded future horizon:** prefer past-time and bounded-future specifications so verdicts are timely; a property that needs an unbounded lookahead cannot be conclusively judged online.

**Latency budget example**

$$T_{\text{budget}} \;\ge\; T_{\text{sample}} + T_{\text{monitor}} + T_{\text{verdict-delay}} + T_{\text{decision}} + T_{\text{actuation}}$$

For a vehicle traveling at speed $v$, the distance covered during the total reaction time is $v \cdot T_{\text{reaction}}$; the safety margin must exceed this plus braking distance.

---

### Monitoring in Robotics Middleware

Many robotic systems use publish–subscribe middleware (for example, ROS/ROS 2). Monitors integrate naturally as subscribers:

- **Topic-level monitors:** subscribe to relevant topics, evaluate properties, and publish verdicts or diagnostics on a dedicated topic.
- **Diagnostics frameworks:** aggregate health status from many components (for example, ROS diagnostics-style aggregators).
- **Quality-of-service (QoS) awareness:** message loss, reordering, and latency affect monitor validity; QoS settings and timestamping (using message header stamps versus arrival time) must be chosen deliberately.
- **Time semantics:** monitors should use **event timestamps** from the source where possible, since arrival time includes network and scheduling jitter; support simulation time for testing.
- **Launch and lifecycle integration:** monitors should start before, and outlive, the components they supervise, and detect the absence of monitored components.

**Example**

```python
# Framework-agnostic skeleton of a middleware-attached monitor.
# In a real system, `on_message` would be wired to a subscriber callback and
# `publish_verdict` to a publisher on a dedicated diagnostics/verdict topic.

class MiddlewareMonitorNode:
    def __init__(self, monitors, publish_verdict):
        self.monitors = monitors              # dict: topic -> monitor object
        self.publish_verdict = publish_verdict
        self.last_stamp = {}

    def on_message(self, topic, stamp, payload):
        # Use the source timestamp, not the arrival time, to avoid jitter effects.
        prev = self.last_stamp.get(topic)
        if prev is not None and stamp < prev:
            self.publish_verdict(topic, "OUT_OF_ORDER", stamp)   # ordering assumption broken
            return
        self.last_stamp[topic] = stamp
        result = self.monitors[topic].step(stamp, payload)
        if result.get("verdict") in ("BOTTOM",) or result.get("fault"):
            self.publish_verdict(topic, result, stamp)
```

**Output**

Verdicts and faults are emitted on a dedicated channel, and out-of-order timestamps are themselves reported as a monitorable fault rather than silently processed.

---

### Simulation, Testing, and Continuous Assurance

Runtime monitors span the whole V&V lifecycle:

| Stage | Monitor role |
| --- | --- |
| **Requirements / design** | Formalize requirements into monitorable properties; check monitorability early |
| **Software-in-the-loop / simulation** | Automated pass/fail **oracles** over large scenario suites; measure robustness margins |
| **Falsification / search-based testing** | Use STL robustness as an objective to search for scenarios that violate a property |
| **Hardware-in-the-loop** | Validate monitor timing and resource use on target hardware |
| **Track / field testing** | Check safety envelopes and collect near-miss data |
| **Deployment** | Operate as safety mechanisms; feed fleet logs to analysis pipelines |
| **Post-deployment** | Detect operational-design-domain exits and specification gaps; drive scenario libraries and regression tests from field violations |

Practical consequences:

- **Reuse specifications** across simulation and the field for traceability.
- **Scenario coverage:** track which scenario classes exercised each monitored property (vacuity/coverage), so "no violations" is meaningful.
- **Near-miss analysis:** low-but-positive robustness events are valuable leading indicators.
- **Data pipeline:** log verdicts with sufficient context (pre-trigger buffer of raw signals) to reproduce and triage.
- **Regression:** violations found in the field become permanent test scenarios.

---

### Evaluating Monitors

| Metric | Meaning | Why it matters |
| --- | --- | --- |
| **Detection latency** | Time from the earliest determinable violation to the verdict | Must fit within the reaction budget |
| **False-positive rate** | Spurious alarms per unit time/distance | Drives nuisance stops and operator distrust |
| **False-negative rate** | Missed violations | Direct safety impact |
| **Coverage** | Fraction of hazards/requirements with an associated monitor | Completeness of the safety mechanism |
| **Overhead** | CPU, memory, bandwidth, timing perturbation | Feasibility on embedded hardware |
| **Availability impact** | Fraction of operation lost to fallbacks | Trade-off between safety and utility |
| **Robustness of the monitor** | Behavior under sensor faults, message loss, clock issues | The monitor must not become a single point of failure |

Evaluation approaches: replay of recorded and synthetic fault-injected logs, mutation of traces, scenario-based simulation with seeded faults, and statistical analysis of alarm rates on long fault-free operating data. [Inference] Rare-event false-negative rates are difficult to bound empirically and often require combining testing with analytical or formal arguments.

---

### Standards and Assurance Context

Monitors are commonly positioned as **safety mechanisms** in assurance arguments:

- **Functional safety (for example, ISO 26262 for road vehicles, IEC 61508 for general electrical/electronic systems):** monitors can provide diagnostic coverage for random hardware faults and detect certain systematic failures, subject to the development rigor of the monitor itself.
- **Safety of the intended functionality (for example, ISO 21448/SOTIF):** monitors help address performance limitations and unknown-unsafe scenarios in learning-enabled functions, for instance through triggering-condition and operational-design-domain monitoring.
- **Autonomy-specific safety cases (for example, UL 4600-style approaches):** runtime monitoring evidence supports claims about operation within the operational design domain and about detecting and responding to violations.
- **Robotics safety standards (for example, ISO 10218 for industrial robots, ISO/TS 15066 for collaborative operation, ISO 13482 for personal-care robots):** speed-and-separation and power-and-force limits are natural monitor targets.

[Unverified] How much credit a given assessor grants a monitor, and the required integrity level of the monitor itself, depend on the standard, the item's classification, and the certification authority; confirm against the applicable current standard editions.

---

### Common Pitfalls

1. **Monitor shares failure modes with the monitored system** (same process, clock, or power), so both fail together.
2. **Specification errors or vacuity:** a monitor for an incorrect or trivially satisfied property provides false assurance.
3. **Ignoring the observation gap:** unobserved state, sensor limits, and estimator error mean the monitor sees the *estimate*, not the truth.
4. **Timing mismatch:** monitor latency exceeding the physical reaction budget; unbounded lookahead specifications.
5. **Alarm fatigue:** overly sensitive thresholds lead to nuisance interventions or disabled monitors.
6. **Unsafe fallback:** the fallback depends on the failed component, or the transition itself causes a hazard.
7. **Learned monitors treated as proofs:** OOD and uncertainty detectors provide statistical evidence with unmeasured failure modes on novel shifts.
8. **Time-base errors:** using arrival time instead of event timestamps, unsynchronized clocks, or simulation/real-time confusion.
9. **Unvalidated monitors:** monitors are software; they need their own testing, review, and, where critical, formal verification.
10. **Operational design domain (ODD) left implicit:** without a checkable ODD, assumption monitoring cannot be performed.
11. **No update/maintenance plan:** thresholds and specifications drift as software, maps, and environments change.

---

### Design Checklist

1. **Derive monitorable requirements** from hazard analysis (HARA/STPA-style) and the operational design domain.
2. **Select layered monitors:** health, plausibility, specification, and learned-component monitors as appropriate.
3. **Choose formalisms** matching data and timing (discrete events, signals, parametric data), and confirm monitorability.
4. **Define observability:** signals, rates, timestamps, and how estimator uncertainty is treated.
5. **Allocate the timing budget** end to end; verify WCET and memory bounds.
6. **Decide placement and independence** (separate process, MCU, or hardware) based on the safety-integrity target.
7. **Define reactions and minimal-risk behavior**, including debouncing, hysteresis, latching, and transition safety.
8. **Validate specifications and monitors** with positive/negative traces, fault injection, coverage/vacuity checks, and cross-tool comparison.
9. **Integrate with the V&V lifecycle:** shared specifications for simulation, HIL, field operation, and regression.
10. **Instrument logging** with adequate context for reproduction and triage.
11. **Plan maintenance:** version specifications and thresholds, re-validate on software or environment changes, and monitor the monitors (self-checks and heartbeats).
12. **Document the assurance argument:** what each monitor covers, its measured error rates, and its assumptions.

---

**Related Topics**

- Runtime assurance and Simplex architectures for learning-enabled controllers
- Control barrier function safety filters and shielding for RL policies
- Signal Temporal Logic falsification and scenario-based testing of autonomous vehicles
- Operational design domain (ODD) specification and monitoring
- Out-of-distribution detection and conformal prediction for perception
- Kalman-filter consistency monitoring and fault detection and isolation (FDI)
- Safety-distance models and responsibility-sensitive safety formalizations
- ROS 2 diagnostics, lifecycle nodes, and QoS-aware monitoring
- Minimal-risk maneuver planning and safe-stop design
- Safety cases and standards (ISO 26262, ISO 21448, UL 4600, ISO 10218/TS 15066)
- Fleet-scale field-data pipelines and continuous assurance
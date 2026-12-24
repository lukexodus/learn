## Fault Detection and Handling in Control Loops


### Overview

A **fault** is an abnormal condition in a component (sensor, actuator, plant, controller hardware, software, or communication link) that can cause a **failure**, meaning a loss of the ability to perform a required function. An **error** is the deviation of a computed or measured value from its correct value, which is the observable symptom of a fault. Control loops are especially exposed to faults because they are closed: a corrupted measurement becomes a corrupted command, which changes the plant, which changes the next measurement.

**Fault detection and isolation (FDI)** determines that something is wrong and which element is responsible. **Fault handling** (also called fault accommodation or fault management) decides what the system does about it: ignore, mask, degrade, switch to redundancy, stop safely, or request help. Together they form a layered defense that runs inside and around the control loop.

```mermaid
flowchart LR
    R[Reference] --> C[Controller]
    C --> A[Actuator + Drive]
    A --> P[Plant]
    P --> S[Sensor]
    S --> V[Input validation + sensor diagnostics]
    V --> C
    C --> O[Output sanitization + command monitor]
    O --> A
    subgraph Supervision
        D[Residual generation + fault detection]
        I[Fault isolation]
        M[Mode manager / fault response]
        W[Watchdogs + timing monitors]
    end
    V --> D
    C --> D
    A --> D
    D --> I --> M
    W --> M
    M --> C
    M --> O
    M --> SS[Safe state: STO / brake / stop]
```

**Key Points**

- Faults cannot be eliminated, so the design goal is bounded consequences: detect quickly, respond proportionally, and reach a defined safe state.
- Detection quality is a trade-off between **missed detections** (dangerous) and **false alarms** (costly, and they erode trust in the system). Thresholds, persistence times, and filtering control that trade-off.
- Every fault class needs a detection mechanism, a response, a latch/reset policy, and a test that proves both work.
- Fault handling logic must itself be simple, deterministic, and independent enough that the fault it handles cannot disable it.
- Safety functions (STO, brake control, emergency stop) belong in independently verified hardware or certified firmware, not only in the same software that runs the control law.

---

### Terminology and Fault Taxonomy

| Term | Meaning |
| --- | --- |
| Fault | Abnormal condition of a component or function |
| Error | Deviation of a value or state from its correct value |
| Failure | Termination of the ability to perform a required function |
| Residual | Quantity that is near zero in normal operation and departs from zero when a fault is present |
| Detection time | Interval between fault onset and flagged detection |
| Fault tolerance time | Longest interval a fault can persist before an unacceptable hazard occurs |
| Safe state | Condition of the system in which no unacceptable risk exists (for example, torque off with brake engaged) |
| Diagnostic coverage | Fraction of dangerous failures that a diagnostic mechanism detects |

#### By Location

| Location | Examples |
| --- | --- |
| Sensor | Stuck-at value, drift, bias, noise increase, dropout, spikes, saturation, encoder miscounts, cable break |
| Actuator / drive | Loss of effectiveness, stuck, saturation, over-temperature, phase loss, brake failure, demagnetization |
| Plant / process | Mechanical jam, collision, broken coupling, belt slip, payload change, leak |
| Controller hardware | Memory corruption, clock failure, power brownout, ADC failure |
| Controller software | Deadline overrun, infinite loop, NaN propagation, stack overflow, wrong parameter set |
| Communication | Lost frames, delay, jitter, corruption, bus-off, master crash |
| Environment / operator | Wrong mode, out-of-range command, e-stop pressed, supply failure |

#### By Time Behavior

| Type | Behavior | Typical difficulty |
| --- | --- | --- |
| Abrupt (hard) | Step change at onset | Easy to detect, may need fast reaction |
| Incipient (drift) | Slow growth | Needs trend or long-window analysis |
| Intermittent | Appears and disappears | Needs counters and persistence logic, hard to reproduce |
| Permanent | Persists until repair | Straightforward to latch |
| Transient | Single-event disturbance (noise burst, bit flip) | Risk of both false alarm and missed effect |

#### By Effect Model

- **Additive fault:** adds an offset or signal, such as sensor bias: $y_{meas}=y+f_s$.
- **Multiplicative fault:** scales an effect, such as loss of actuator effectiveness: $u_{eff}=(1-\eta)u$ with $0\le\eta\le1$.
- **Stuck fault:** output frozen regardless of input.
- **Dropout:** no data, or default/zero data, delivered.

---

### Detection Methods

```mermaid
flowchart TD
    A[Detection methods] --> B[Signal-based]
    A --> C[Model-based]
    A --> D[Redundancy-based]
    A --> E[Timing and execution monitors]
    A --> F[Data-driven / learning-based]
    B --> B1[Limit and range checks]
    B --> B2[Rate-of-change checks]
    B --> B3[Stuck-at and variance checks]
    B --> B4[Spectral / signature analysis]
    C --> C1[Observer residuals]
    C --> C2[Parity equations]
    C --> C3[Parameter estimation]
    D --> D1[Dual sensors + comparison]
    D --> D2[Triple modular voting]
    D --> D3[Analytical redundancy]
    E --> E1[Watchdogs]
    E --> E2[Deadline and jitter monitors]
    E --> E3[Heartbeat / sequence counters]
```

#### Signal-Based Checks (Cheap and Essential)

These checks need no plant model and should run on every sensor and command.

| Check | Test | Detects |
| --- | --- | --- |
| Finite check | `isfinite(x)` | NaN, Inf from computation or bad parsing |
| Range check | $x_{min}\le x\le x_{max}$ | Open or shorted sensor lines, wrong scaling, out-of-range values |
| Rate check | $|x_k-x_{k-1}|/T_s\le \dot{x}_{max}$ | Spikes, glitches, bit errors |
| Stuck-at check | Variance or max-min over a window below a floor while excitation is present | Frozen sensor, dead channel |
| Noise-level check | Variance above a ceiling | Degraded sensor, interference |
| Staleness check | Timestamp age or sequence counter unchanged | Dropped or repeated data |
| Plausibility vs. physics | Velocity bounded by motor limits, position by travel | Gross wiring and scaling errors |
| Checksum/CRC | CRC over a frame | Bus corruption, encoder protocol errors |

A stuck-at check must consider operating conditions. A stationary axis legitimately produces a constant encoder reading, so the check should apply only when the system is commanded to move, or compare against another signal such as motor current or a second sensor.

#### Model-Based Detection: Residuals

A **residual** compares a measured quantity with a prediction from a model:

$$r(t) = y(t) - \hat{y}(t)$$

In a healthy system $r$ is small and zero-mean (apart from noise and modeling error). A fault drives $r$ outside a threshold. Common residual generators:

| Generator | Principle |
| --- | --- |
| State observer / Kalman filter | Innovation $r_k = y_k - C\hat{x}_{k|k-1}$ |
| Parity relation | Algebraic consistency over a window of inputs and outputs |
| Parameter estimation | Estimate physical parameters online; a change flags a fault |
| Energy / power balance | Compare electrical input power with mechanical output plus losses |
| Cross-sensor kinematics | Compare the integral of velocity with position change, or motor current with measured acceleration |

**Observer-based residual.** For the discrete system $x_{k+1}=Ax_k+Bu_k$, $y_k=Cx_k$, a Luenberger observer with gain $L$ is:

$$\hat{x}_{k+1}=A\hat{x}_k+Bu_k+L(y_k-C\hat{x}_k), \qquad r_k=y_k-C\hat{x}_k$$

For a Kalman filter, the **normalized innovation squared (NIS)** with innovation covariance $S_k$ is:

$$\epsilon_k = r_k^{T}S_k^{-1}r_k \sim \chi^2_m \quad \text{(healthy, Gaussian assumption)}$$

where $m$ is the measurement dimension. A threshold is chosen from the $\chi^2$ distribution for a target false-alarm probability, for example the 99.9th percentile. [Inference] Real systems violate the Gaussian and model-accuracy assumptions, so empirical thresholds from recorded healthy data are usually needed as well.

#### Threshold Design

A fixed threshold on a noisy residual either misses small faults or false-alarms. Techniques to improve the trade-off:

| Technique | Description |
| --- | --- |
| Persistence (debounce) | Require the condition for $N$ consecutive samples or a time window before declaring a fault |
| Hysteresis | Use a lower threshold to clear than to set |
| Adaptive threshold | Scale with operating condition, for example velocity or load |
| Filtering | Low-pass or moving-average the residual |
| Statistical tests | CUSUM, GLR, sequential probability ratio test (SPRT) |

**CUSUM** accumulates small persistent deviations that a single threshold would ignore:

$$g_k = \max\!\big(0,\; g_{k-1} + |r_k| - \nu\big), \qquad \text{alarm if } g_k > h$$

where $\nu$ is the allowance (a drift margin tuned to the normal residual level) and $h$ is the decision threshold.

**Example**

```python
import math
from dataclasses import dataclass

@dataclass
class SensorLimits:
    lo: float
    hi: float
    max_rate: float          # units/s
    max_age_s: float         # maximum tolerated data age

class SensorMonitor:
    """Range, rate, finite, staleness and stuck-at checks with debounce."""

    def __init__(self, lim: SensorLimits, ts: float, debounce: int = 3,
                 stuck_window: int = 200, stuck_eps: float = 1e-9):
        self.lim, self.ts, self.debounce = lim, ts, debounce
        self.prev = None
        self.bad_count = 0
        self.window = []
        self.stuck_window, self.stuck_eps = stuck_window, stuck_eps

    def check(self, x: float, age_s: float, expect_motion: bool) -> str | None:
        """Return a fault code string once debounced, else None."""
        code = None
        if not math.isfinite(x):
            code = "NOT_FINITE"
        elif not (self.lim.lo <= x <= self.lim.hi):
            code = "OUT_OF_RANGE"
        elif age_s > self.lim.max_age_s:
            code = "STALE"
        elif self.prev is not None and abs(x - self.prev) / self.ts > self.lim.max_rate:
            code = "RATE_EXCEEDED"

        if math.isfinite(x):
            self.prev = x
            self.window.append(x)
            if len(self.window) > self.stuck_window:
                self.window.pop(0)
            if (code is None and expect_motion and len(self.window) == self.stuck_window
                    and max(self.window) - min(self.window) < self.stuck_eps):
                code = "STUCK"

        self.bad_count = self.bad_count + 1 if code else 0
        return code if self.bad_count >= self.debounce else None
```

Design notes: the debounce count trades detection latency (`debounce * Ts`) against immunity to single-sample glitches. The stuck-at test is conditioned on `expect_motion` to avoid false alarms on a stationary axis. A production implementation uses a fixed-size ring buffer rather than a growing list in the real-time path.

#### Redundancy-Based Detection

| Scheme | Description | Capability |
| --- | --- | --- |
| Dual redundancy (2 sensors) | Compare the two readings | Detects disagreement, cannot say which is wrong without extra information |
| Dual + analytical reference | Use a model or third signal to arbitrate | Detects and isolates |
| Triple modular redundancy (TMR) | Majority vote among three | Detects and masks a single fault |
| Dual-channel with cross-check (1oo2D) | Two channels with diagnostics | Common in safety encoders and drives |
| Analytical redundancy | Estimate a signal from other measurements and a model | No extra hardware, depends on model accuracy |

**Median voting** among three measurements is a simple masking mechanism:

```python
def vote3(a: float, b: float, c: float, tol: float):
    """Return (value, faulty_index or None). Median selects a healthy value."""
    vals = [a, b, c]
    med = sorted(vals)[1]
    bad = [i for i, v in enumerate(vals) if abs(v - med) > tol]
    return med, (bad[0] if len(bad) == 1 else None)
```

If two of three disagree with the median by more than the tolerance, a single-fault assumption no longer holds, and the supervisor should escalate to a safe state.

**Common-cause failures** (shared power supply, same firmware, same environment) can defeat redundancy, so redundant channels should differ in as many failure-relevant ways as practical (diverse hardware, separate supply, independent software).

#### Control-Loop-Specific Indicators

| Indicator | Typical fault revealed |
| --- | --- |
| Following error (reference minus measurement) exceeds limit | Jam, collision, loss of torque, sensor fault, bad tuning, saturation |
| Command saturated for longer than a time limit | Actuator weakness, plant blocked, windup, wrong polarity |
| Current high with no motion | Blocked axis, brake still engaged, broken coupling |
| Motion with no current | Sensor fault, back-driving, external force |
| Velocity from position differs from velocity feedback | Encoder or scaling fault |
| Oscillation detection (limit-cycle or high-frequency energy in error) | Instability from changed plant, delay increase, or resonance |
| Integrator state beyond bound | Persistent offset, actuator limit, bias |
| Loop period or compute time out of bounds | Scheduling problem, CPU overload |
| DC-bus voltage, temperature, I²t out of bounds | Power and thermal faults |

**Following-error monitor with limit dependent on motion:**

$$|e_k| \le e_{static} + K_v\,|\dot{r}_k| + K_a\,|\ddot{r}_k|$$

Allowing more error during fast or accelerating moves prevents false alarms on legitimate tracking lag while still catching a stall at rest.

---

### Execution, Timing, and Software Fault Monitoring

A controller that computes the right answer late has still failed.

| Mechanism | Purpose | Notes |
| --- | --- | --- |
| Hardware watchdog timer | Resets the processor or forces safe outputs if not serviced in time | Service only from a healthy end-of-cycle point, not from an independent timer interrupt that keeps running when the control task is dead |
| Window watchdog | Faults if serviced too early or too late | Catches runaway loops that service the watchdog too fast |
| Deadline monitor | Measures execution time and period against budget | Count consecutive misses, not only single events |
| Jitter monitor | Tracks variation of cycle start | Excess jitter degrades derivative terms and phase margin |
| Sequence counter / heartbeat | Increments each cycle in outgoing messages | Receiver detects stalls, repeats, and losses |
| Stack and heap guards | Detect overflow | Static allocation reduces risk |
| Memory integrity (CRC of parameters, ECC, periodic RAM tests) | Detect corruption | Protect gains, limits, and calibration |
| Program flow monitoring | Checkpoints verify expected execution order | Catches skipped or repeated code |
| Control-flow and data plausibility assertions | Invariants checked at run time | Disable or replace with fault paths for production, rather than `abort()` |

#### Communication Fault Handling

For fieldbus or network links between controller and drive:

- **Drive-side communication watchdog:** if setpoints stop arriving, the drive goes to a defined stop rather than holding the last command indefinitely. This protects against master crash, cable loss, and cycle overrun.
- **Working counter / frame validity** checks (for example, on EtherCAT) detect incomplete frames; **heartbeat** or node-guarding detects node loss on CANopen.
- **Latency budget:** transport delay consumes phase margin, so a delay beyond a threshold should be treated as a degraded condition even if data still arrives.
- **Message validation:** reject out-of-range, stale, or replayed commands, and use sequence numbers or timestamps.

```mermaid
sequenceDiagram
    participant M as Master controller
    participant D as Drive
    loop Every cycle Tc
        M->>D: Setpoint + sequence N + validity
        D->>D: Check sequence, freshness, range
        D-->>M: Status + actual values + sequence echo
        M->>M: Check echo, working counter, latency
    end
    Note over M,D: If setpoints stop for more than T_watchdog
    D->>D: Drive-side watchdog triggers defined stop
    D-->>M: Fault status when link returns
```

---

### Fault Isolation

Detection says "something is wrong." Isolation says "this component." Common approaches:

| Approach | Description |
| --- | --- |
| Fault signature table | Each fault produces a characteristic pattern of residual flags; match the observed pattern |
| Structured residuals | Each residual is insensitive to one subset of faults, so the pattern of triggered residuals identifies the culprit |
| Voting | Outlier in a redundant set is the suspect |
| Hypothesis testing | Bank of observers, each assuming a different fault; the one with the smallest residual identifies the fault |
| Rule-based reasoning | Combine indicators such as "following error high AND current saturated AND velocity near zero" |

**Example signature logic for a servo axis:**

| Following error | Current | Velocity feedback | Likely cause |
| --- | --- | --- | --- |
| High | Saturated | Near zero | Axis blocked, collision, or brake engaged |
| High | Normal/low | Near zero | Loss of torque (drive fault, motor phase loss) |
| High | Normal | Large, noisy | Encoder fault or noise |
| High | Low | Large | Runaway: reversed polarity or sensor sign error |
| Normal | High and rising | Normal | Increased friction or load, thermal rise |

Rule-based tables like this are heuristics. [Inference] Real machines have overlapping symptoms, so treat the result as a ranked list of suspects and confirm with additional checks where the response depends on the exact cause.

---

### Fault Response Strategies

The response should be proportional to severity and to the time available before harm occurs.

| Response | Description | Typical use |
| --- | --- | --- |
| Ignore / log | Record only | Benign, self-clearing events |
| Mask (hold-last-value) | Substitute the last good value for a bounded time | Short transient sensor dropout |
| Substitute estimate | Use an observer or alternate sensor | Single sensor failure with analytical redundancy |
| Reconfigure controller | Switch gains or control structure (for example, sensorless mode) | Degraded operation |
| Limit performance | Reduce speed, torque, or workspace | Overheating, partial actuator loss |
| Controlled stop | Decelerate along a defined profile, then hold or brake | Most faults when control is still authoritative |
| Hold position | Maintain current position at reduced torque | Faults where stopping in place is safer than moving |
| Retreat / safe pose | Move to a predefined safe configuration | Process-specific hazards |
| Immediate torque removal (STO) | Remove energy to the motor without delay | Loss of control authority, drive fault, safety trip |
| Mechanical brake engagement | Hold against gravity or inertia | Vertical axes, power loss |
| Escalate to supervisor/operator | Alarm, request intervention | Anything not auto-recoverable |

**Choosing between controlled stop and immediate torque removal is hazard-specific.** Cutting torque on a vertical axis drops the load unless a brake engages. Continuing a controlled deceleration while the position sensor is unreliable may drive the axis into a hard stop. Make this decision per axis and per fault class during hazard analysis, and encode it in a table rather than ad-hoc code.

#### Stop Categories (IEC 60204-1 style terminology)

| Category | Behavior |
| --- | --- |
| Stop 0 | Immediate removal of power to the actuators (uncontrolled stop) |
| Stop 1 | Controlled stop with power available to actuators, then power removed when stopped |
| Stop 2 | Controlled stop with power maintained in the stopped state |

These correspond closely to the safety functions STO (Stop 0), SS1 (Stop 1), and SS2 (Stop 2) defined for drives. The required category follows from the risk assessment.

#### Fault-Tolerant Control and Reconfiguration

| Approach | Idea |
| --- | --- |
| Passive fault-tolerant control | A fixed robust controller tolerates a defined set of faults without detection |
| Active fault-tolerant control | Detection and isolation trigger reconfiguration or controller switching |
| Control allocation | Redistribute demand among redundant actuators when one degrades |
| Sensor-fault accommodation | Replace the failed measurement with an estimate from the remaining sensors |
| Sliding or gain-scheduled switching | Switch to a pre-tuned controller for a known degraded mode |

Reconfiguration must be **bumpless**: the new controller's state should be initialized to the current command and state to avoid a jump. After accommodation, the operating envelope should be reduced to what the degraded configuration can safely support.

---

### Mode Management and Fault State Machine

Fault responses are best implemented in an explicit state machine, rather than scattered `if` statements.

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Standby: Self-test passed
    Init --> Faulted: Self-test failed
    Standby --> Enabling: Enable request and no active faults
    Enabling --> Running: Drive enabled, setpoints initialized to actual
    Running --> Degraded: Recoverable fault
    Degraded --> Running: Fault cleared + persistence satisfied
    Running --> Stopping: Severe fault or stop request
    Degraded --> Stopping: Fault worsens
    Stopping --> Faulted: Stopped or timeout, power removed or held per policy
    Faulted --> Standby: Operator reset, faults cleared, conditions safe
    Running --> EmergencyStop: Safety input / loss of authority
    Degraded --> EmergencyStop: Safety input / loss of authority
    EmergencyStop --> Faulted: Torque off, brake engaged
```

Design rules:

- **Latch** severe faults. A fault that clears itself should not automatically re-enable motion unless the policy says so explicitly, because intermittent faults produce repeated surprise motion.
- **Require explicit reset** from a safe state, with all conditions verified (no active fault, safety inputs healthy, command at zero).
- **Prioritize**: safety inputs and loss of control authority override performance-level faults.
- **Time-out transitions**: if a controlled stop does not complete within a bound, escalate to torque removal plus brake.
- **Re-enable carefully**: initialize setpoints to the actual position, and reset integrators and filters, so recovery does not produce a jump.

**Example**

```cpp
#include <cstdint>
#include <cmath>

enum class Mode : uint8_t { Init, Standby, Running, Degraded, Stopping, Faulted, EStop };

enum FaultBits : uint32_t {
    F_NONE          = 0,
    F_SENSOR        = 1u << 0,
    F_FOLLOW_ERR    = 1u << 1,
    F_SATURATION    = 1u << 2,
    F_OVERTEMP      = 1u << 3,
    F_COMM_LOSS     = 1u << 4,
    F_DEADLINE      = 1u << 5,
    F_NONFINITE_CMD = 1u << 6,
};

// Faults that force immediate torque removal vs. a controlled stop
constexpr uint32_t kImmediateMask = F_NONFINITE_CMD | F_COMM_LOSS | F_OVERTEMP;
constexpr uint32_t kControlledMask = F_SENSOR | F_FOLLOW_ERR | F_SATURATION | F_DEADLINE;

struct Supervisor {
    Mode     mode      = Mode::Init;
    uint32_t active    = F_NONE;   // currently true conditions
    uint32_t latched   = F_NONE;   // set until operator reset
    int      stop_ctr  = 0;
    int      stop_limit = 500;     // cycles allowed for controlled stop
    bool     reset_request = false;

    // Called once per control cycle. Returns the allowed command scale in [0, 1].
    double step(uint32_t new_faults, bool estop_input, bool axis_stopped) {
        active  = new_faults;
        latched |= (new_faults & (kImmediateMask | F_SENSOR | F_FOLLOW_ERR));

        if (estop_input) mode = Mode::EStop;

        switch (mode) {
        case Mode::Init:     mode = (active & kImmediateMask) ? Mode::Faulted : Mode::Standby; return 0.0;
        case Mode::Standby:  return 0.0;
        case Mode::Running:
            if (active & kImmediateMask)       { mode = Mode::EStop;    return 0.0; }
            if (active & kControlledMask)      { mode = Mode::Stopping; stop_ctr = 0; return 1.0; }
            return 1.0;
        case Mode::Degraded: return 0.5;       // reduced authority
        case Mode::Stopping:
            if (active & kImmediateMask)       { mode = Mode::EStop;    return 0.0; }
            if (axis_stopped || ++stop_ctr > stop_limit) { mode = Mode::Faulted; return 0.0; }
            return 1.0;                        // controller continues, command source is a stop profile
        case Mode::EStop:    mode = Mode::Faulted; return 0.0;   // outputs: torque off, brake engaged
        case Mode::Faulted:
            if (reset_request && active == F_NONE && !estop_input) {
                latched = F_NONE; mode = Mode::Standby; reset_request = false;
            }
            return 0.0;
        }
        return 0.0;
    }
};
```

This sketch demonstrates structure only: a production supervisor adds debouncing, per-fault severity tables, event logging, independent safety hardware, and formal review.

---

### Anti-Windup, Saturation, and Loop-Internal Protection

Several faults appear first as saturation or integrator growth, so protective logic inside the controller is part of fault handling:

| Protection | Purpose |
| --- | --- |
| Output clamp | Bound the command to actuator capability and safety limits |
| Rate limit on command | Prevent abrupt changes that stress hardware |
| Anti-windup (back-calculation or clamping) | Prevent integrator growth during saturation |
| Integrator bound | Hard limit on integral state, tripping a fault if it sits at the bound |
| Derivative filtering on the measurement | Avoid amplifying sensor glitches |
| Reference rate limit and filtering | Prevent step references from causing saturation |
| Output finiteness check | Prevent NaN/Inf from reaching the drive |
| Current/torque limit dynamic with temperature | Reduce authority as thermal margin shrinks |

**Thermal protection (I²t) model.** A common estimate integrates the squared current above the continuous rating $I_{cont}$:

$$\dot{\Theta} = \frac{I^2 - I_{cont}^2}{\tau_{th}\,I_{cont}^2}\ \ (\text{clamped at } \Theta \ge 0), \qquad \text{trip if } \Theta \ge \Theta_{max}$$

This models heating without a temperature sensor. [Inference] It is an approximation with parameters that depend on the motor and ambient conditions; use measured winding or housing temperature where available.

---

### Probabilities, Metrics, and Reliability Concepts

| Metric | Meaning |
| --- | --- |
| False alarm rate | Frequency of fault flags in healthy operation |
| Missed detection probability | Chance that a real fault is not flagged |
| Detection latency | Time from fault onset to detection |
| Diagnostic coverage (DC) | Detected dangerous failures / total dangerous failures |
| MTTF, MTBF | Mean time to failure / between failures |
| PFH, PFD | Probability of dangerous failure per hour / on demand (functional safety) |
| Safe failure fraction | Share of failures that are safe or detected |
| Receiver operating characteristic (ROC) | Detection probability versus false-alarm probability as a function of threshold |

Trade-off analysis: lowering a threshold raises detection probability and shortens latency but raises false alarms. The acceptable balance depends on the cost of nuisance stops versus the consequences of an undetected fault.

**Detection latency budget:**

$$t_{detect} + t_{react} + t_{stop} \le t_{fault\_tolerance}$$

Each term should be measured: the debounce window and filter delay contribute to $t_{detect}$; the supervisor cycle and fieldbus latency contribute to $t_{react}$; the decel profile or brake engagement contributes to $t_{stop}$.

---

### Testing and Validation

Fault handling code is rarely exercised in normal operation, so it decays unless it is tested deliberately.

| Technique | Purpose |
| --- | --- |
| Unit tests per monitor | Check thresholds, debounce, and edge cases with synthetic signals |
| Fault injection in simulation | Insert stuck, bias, drift, spike, dropout, delay, and saturation faults at chosen times |
| Hardware fault injection | Disconnect an encoder, cut communication, overload an axis (with safe limits in place) |
| Software fault injection | Force NaN, delay a cycle, corrupt a parameter, stall a task |
| Hardware-in-the-loop | Inject faults into a simulated plant with the real controller and timing |
| Coverage of the fault state machine | Every transition and every fault bit exercised at least once |
| Long-duration soak with healthy data | Measure false alarm rate over hours or days |
| Timing tests | Prove watchdog and drive-side timeout durations meet the budget |
| Regression suite | Rerun injected-fault scenarios on every software change |

**Example**

```python
import numpy as np
import pytest

def make_monitor():
    lim = SensorLimits(lo=-10.0, hi=10.0, max_rate=500.0, max_age_s=0.01)
    return SensorMonitor(lim, ts=0.001, debounce=3, stuck_window=50)

def run(signal, expect_motion=True):
    mon, codes = make_monitor(), []
    for x in signal:
        codes.append(mon.check(float(x), age_s=0.0, expect_motion=expect_motion))
    return codes

def first_fault(codes):
    return next((i for i, c in enumerate(codes) if c), None)

def test_healthy_signal_no_alarm():
    t = np.arange(0, 1, 0.001)
    assert first_fault(run(2.0 * np.sin(2 * np.pi * 2 * t))) is None

def test_spike_detected_after_debounce_only_if_persistent():
    t = np.arange(0, 1, 0.001)
    x = 2.0 * np.sin(2 * np.pi * 2 * t)
    x[300] = 9.5                            # single-sample spike (rate violation)
    assert first_fault(run(x)) is None      # one bad sample is below the debounce count

def test_nan_detected():
    x = np.ones(100)
    x[40:45] = np.nan
    idx = first_fault(run(x, expect_motion=False))
    assert idx is not None and 40 <= idx <= 44

def test_stuck_detected_only_when_motion_expected():
    x = np.full(200, 1.0)
    assert first_fault(run(x, expect_motion=True)) is not None
    assert first_fault(run(x, expect_motion=False)) is None
```

**Fault injection matrix (example plan):**

| Fault | Injection point | Expected detection | Expected response | Pass criterion |
| --- | --- | --- | --- | --- |
| Encoder cable break | Hardware or simulated dropout | Stale/stuck + following error | Controlled stop or STO per policy | Stops within required distance |
| Fieldbus loss | Disconnect cable | Drive watchdog | Drive-side defined stop | Stop begins within $T_{watchdog}$ |
| Control task stall | Software delay | Deadline monitor / hardware watchdog | Safe outputs | Outputs safe within budget |
| NaN in command | Corrupt state in test build | Output finite check | Hold/fault, no NaN to the drive | Zero NaN on bus |
| Blocked axis | Mechanical stop | Following error + saturation | Stop, torque limit | No damage; fault latched |
| Wrong parameter set | Load mismatched file | Schema/CRC check | Refuse to enable | Axis does not enable |
| Over-temperature | Simulated sensor value | Thermal limit | Derate then stop | Orderly sequence |

---

### Logging and Diagnostics

Good diagnostics shorten commissioning and incident analysis.

- **Event log** with timestamp, fault code, severity, affected component, and the values that triggered it.
- **Pre-trigger ("black box") buffer**: a ring buffer of the last few seconds of key signals (reference, measurement, command, current, mode, fault flags) that is frozen and saved when a fault latches.
- **Fault counters and history** per code, to reveal intermittent problems that clear before anyone sees them.
- **Distinguish first-fault from consequential faults**: record the earliest fault in a cascade, since later alarms are often consequences.
- **Never perform blocking I/O in the real-time path.** Push events to a lock-free queue drained by a non-real-time thread.
- **Expose health state** (mode, active faults, latched faults, margins such as thermal headroom) to supervisory software and operators.
- **Standardized codes**: use stable numeric fault codes that map to documentation and recovery steps. In CiA 402 drives, the error code object (0x603F) and the controlword/statusword fault bits carry drive-level faults.

---

### Framework Integration

#### ROS 2

| Facility | Use |
| --- | --- |
| `diagnostic_updater` and `/diagnostics` topic | Publish component health with levels OK, WARN, ERROR, STALE |
| Lifecycle nodes | Managed transitions (inactive, active, error-processing) for orderly startup, shutdown, and fault recovery |
| `ros2_control` hardware interface lifecycle | Hardware errors can transition the interface to an error state and deactivate controllers |
| Controller update-period and timing checks | Detect missed update cycles |
| Message timestamps and QoS deadline/liveliness policies | Detect stale or missing topics |
| Watchdog nodes | Monitor heartbeats of critical nodes and trigger a stop |
| Command timeouts in controllers | Controllers can hold or stop if commands go stale |

[Inference] Names, defaults, and available behaviors of controller timeout parameters and lifecycle error handling differ between ROS 2 distributions and controller packages. Confirm in the documentation of the installed release.

ROS-level diagnostics are not a replacement for safety functions. A ROS node crash, DDS discovery issue, or non-real-time scheduler delay can interrupt the very path that would deliver a stop command, so the final defense must live in the drive, a safety PLC, or safety-rated hardware.

#### PLC and Drive Environments

- Fault codes and reset behavior defined by the drive profile (for example, CiA 402 fault reaction and fault reset transitions).
- Safety PLCs or safety relays handle e-stop, light curtains, and safety-rated monitoring, with fault reaction classes configured in the drive (STO, SS1, SS2).
- Safety communication profiles (for example, Fail Safe over EtherCAT) carry safety signals on the same network with additional integrity checks.

---

### Safety Standards Context

| Standard | Relevance |
| --- | --- |
| IEC 61508 | Functional safety of electrical/electronic/programmable systems; SIL concept, diagnostic coverage, systematic capability |
| ISO 13849-1 | Machinery safety control systems; Performance Levels (PL a to e), categories (B, 1, 2, 3, 4), DC |
| IEC 62061 | Machinery functional safety; SIL-based |
| IEC 61800-5-2 | Safety functions for adjustable-speed drives (STO, SS1, SS2, SLS, SBC, etc.) |
| ISO 10218 / ISO/TS 15066 | Industrial robot safety and collaborative operation |
| ISO 26262 | Automotive functional safety |
| IEC 60204-1 | Electrical equipment of machines; stop categories |
| DO-178C / DO-254 | Airborne software and hardware assurance |

Required fault detection coverage, redundancy architecture, and response times derive from a **risk assessment** of the specific application. Achieved PL or SIL is a property of the whole safety function (sensors, logic, actuators, and their diagnostics), not of any single component or piece of software. Compliance determination rests with qualified assessment of the full system.

---

### Design Checklist

| Area | Question |
| --- | --- |
| Hazard analysis | Which faults can cause harm, and what is the fault tolerance time for each? |
| Sensors | Is every measurement validated for finiteness, range, rate, freshness, and plausibility? |
| Redundancy | Where is redundancy required, and are channels independent of common-cause failures? |
| Actuators | Are command limits, rate limits, thermal limits, and brake behavior defined? |
| Timing | Are deadline, jitter, watchdog, and communication-timeout behaviors specified and measured? |
| Detection thresholds | Are thresholds derived from data, with debounce and hysteresis, and is the false-alarm rate measured? |
| Response table | Is there a documented response (stop category, derating, hold) for each fault? |
| State machine | Are faults latched, resets explicit, and re-enable sequences bumpless? |
| Independence | Do safety functions work if the main controller fails? |
| Diagnostics | Can faults be reconstructed from logs and pre-trigger data? |
| Testing | Has every fault path been exercised by injection, including timing faults? |
| Maintenance | Are parameters protected with checksums and versioned, and do changes trigger regression tests? |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Servicing the watchdog from a timer interrupt | Watchdog stays happy while the control task is dead | Service only from the verified end of the control cycle |
| Holding last command on communication loss | Axis keeps moving after the master dies | Drive-side watchdog with defined stop |
| Stuck-at check without motion context | False alarms on a stationary axis | Condition the check on expected motion or cross-check |
| No debounce on thresholds | Nuisance trips from single-sample glitches | Persistence counters and filtering |
| Too much debounce | Detection latency exceeds the fault tolerance time | Budget latency explicitly and verify |
| Auto-clearing latched faults | Repeated unexpected re-start of motion | Latch severe faults and require explicit reset |
| Cutting torque on a vertical axis without a brake | Load falls | Engage brake before or with torque removal |
| NaN passing through a clamp | NaN reaches the actuator | Finite check before clamping, enforce on outputs |
| Redundant sensors sharing one supply or cable | Common-cause failure defeats redundancy | Diversity and physical separation |
| Fixed following-error limit during fast moves | False trips or missed stalls | Motion-dependent limit |
| Fault handling in the same thread that is failing | Handler fails with the fault | Independent monitor, hardware watchdog, drive-side protections |
| Recovery without reinitializing state | Jump on re-enable | Initialize setpoints to actual, reset integrators and filters |
| Using only ROS-level diagnostics for safety | Middleware failure removes the protection | Safety-rated hardware and drive-level functions |
| Untested fault paths | Handler fails when first needed | Fault injection in CI and on hardware |
| Thresholds tuned on a single machine | False alarms or misses elsewhere | Validate across units, loads, temperatures |
| Logging in the real-time loop | Deadline overruns create new faults | Lock-free queue to non-real-time logger |
| Treating a cascade of alarms as separate faults | Misdiagnosis | Record and prioritize the first fault |
| Ignoring sensor noise growth | Missed incipient faults | Track noise level and trend over time |

---

**Conclusion**

Fault detection and handling in control loops is a layered discipline. Signal checks (finiteness, range, rate, freshness, stuck-at) catch gross faults cheaply; model-based residuals, redundancy, and loop-specific indicators such as following error and saturation time catch subtler ones; timing monitors and watchdogs protect against software and communication failure. Isolation logic narrows the cause, and an explicit supervisory state machine maps each fault class to a proportional response: mask, derate, controlled stop, or immediate torque removal with brake engagement. Thresholds, debounce times, and latency budgets must be derived from data and from the fault tolerance time of each hazard. Severe faults are latched, resets are explicit, and recovery is bumpless. Because the controller can be the failing element, the last line of defense belongs in independent drive-level or safety-rated hardware. All of it is trustworthy only if every detection and response path is exercised by fault injection in simulation, hardware-in-the-loop, and regression testing.

---

**Related Topics**

- Observer-based and parity-space fault diagnosis, including structured residual design
- Statistical change detection: CUSUM, GLR, and SPRT
- Fault-tolerant control and control reconfiguration
- Functional safety design: IEC 61508, ISO 13849, SIL/PL verification, and diagnostic coverage calculation
- Safety drive functions (STO, SS1, SS2, SLS, SBC) and Fail Safe over EtherCAT
- Real-time watchdog design, deadline monitoring, and worst-case execution time analysis
- Redundant architectures: TMR, lockstep processors, and 1oo2D channels
- Failure mode and effects analysis (FMEA) and fault tree analysis (FTA)
- Condition monitoring and predictive maintenance for servo systems
- Fault injection frameworks and chaos testing for robotic systems
- ROS 2 diagnostics, lifecycle management, and hardware interface error handling
- Black-box recording and post-incident analysis workflows
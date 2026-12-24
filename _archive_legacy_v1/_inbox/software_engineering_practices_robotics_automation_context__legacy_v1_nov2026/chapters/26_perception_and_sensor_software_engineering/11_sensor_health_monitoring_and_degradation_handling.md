## Sensor Health Monitoring and Degradation Handling


Sensor health monitoring is the software discipline of continuously determining whether each sensor is delivering data that is present, timely, plausible, and statistically consistent with the rest of the system. Degradation handling is the set of policies that decide what the robot does when that is no longer true: reweight, ignore, substitute, restrict behavior, or stop safely. Together they turn a perception stack that works in the lab into one that survives dirt, vibration, weather, cable faults, firmware bugs, clock problems, and adversarial environments.

**Key Points**

- Treat every sensor as untrusted until proven healthy at runtime. Health is a continuously evaluated property, not a boolean set at startup.
- Health checks form layers: transport and liveness, timing, data validity, physical plausibility, statistical consistency, and cross-sensor agreement. Cheaper layers run first.
- Detection alone is insufficient. Every detectable condition needs a mapped response (reweight, exclude, substitute, restrict, stop) and a published status that downstream consumers can act on.
- Use hysteresis, debounce, and recovery criteria to avoid state chatter. A sensor that flaps between healthy and faulted is often worse than one that is cleanly excluded.
- Degraded does not mean failed. A graded health model (for example, a quality score or covariance inflation) preserves information that a binary model discards.
- Health outputs must reach the consumer: planners, controllers, and supervisors need the status and the resulting uncertainty, not only the state estimate.
- Verify the monitoring itself with fault injection and replay. An untested monitor is an unverified safety claim.
- Thresholds, timeouts, and detection performance are system- and hardware-dependent. The values in this document are illustrative starting points and must be validated on the target platform.

---

### Fundamental Concepts

#### Fault, Error, Failure

| Term | Meaning | Robotics Example |
| --- | --- | --- |
| Fault | The underlying defect or abnormal condition | Mud covering part of a LiDAR window |
| Error | The incorrect data or state produced by the fault | Spurious near-range points |
| Failure | Observable violation of required system behavior | Robot stops or collides because of the false obstacle |

Monitoring aims to detect faults or errors before they become failures.

#### Fault Persistence

| Class | Behavior | Typical Cause | Handling Emphasis |
| --- | --- | --- | --- |
| Permanent | Persists until repaired | Broken cable, dead sensor | Exclude, report, require service |
| Intermittent | Appears and disappears | Loose connector, EMI | Debounce, count occurrences, trend analysis |
| Transient | Single or brief event | Cosmic-ray bit flip, single dropped frame | Tolerate, do not escalate |
| Environmental | Tied to operating conditions | Sun glare, rain, fog, tunnel | Condition-aware weighting, expected-degradation modeling |

#### Fault Types by Signature

| Fault Type | Signature | Example |
| --- | --- | --- |
| Dropout | No data | USB disconnect |
| Delay / latency growth | Data arrives late | Overloaded driver thread |
| Stuck-at | Constant output | Frozen IMU firmware |
| Spike / outlier | Isolated large deviation | Multipath GNSS jump |
| Bias / offset | Constant shift | Thermal drift of a gyroscope |
| Drift | Slowly growing error | Uncompensated bias random walk |
| Scale error | Gain wrong | Wheel diameter change from tire wear |
| Noise increase | Variance grows | Vibration on an IMU |
| Saturation / clipping | Output pegged at limits | Camera overexposure, accelerometer overrange |
| Partial / spatial degradation | Part of the field of view bad | Occluded camera quadrant |
| Time-stamp fault | Wrong or non-monotonic stamps | Clock jump, duplicated stamps |
| Calibration invalidation | Extrinsics or intrinsics no longer valid | Bumped camera mount |

#### Graceful Degradation

Graceful degradation means that loss of capability is proportional to the loss of sensing: the robot keeps operating at a reduced performance level (lower speed, larger safety margins, reduced autonomy) instead of failing abruptly. It requires design-time answers to three questions per sensor: what does the system lose when this sensor is gone, which other sources can partially replace it, and what is the minimum safe behavior if no replacement exists.

---

### Layered Health Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 430" width="100%" role="img">
<title>Layered Sensor Health Checks (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="430" fill="#ffffff" />
<text x="500" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Layered Sensor Health Checks (svg_diagram)</text>
<rect x="40" y="55" width="560" height="52" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="60" y="78" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">L1 Liveness and Transport</text>
<text x="60" y="96" font-family="sans-serif" font-size="12" fill="#111111">message present, rate within band, driver connected</text>
<rect x="40" y="115" width="560" height="52" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="60" y="138" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">L2 Timing</text>
<text x="60" y="156" font-family="sans-serif" font-size="12" fill="#111111">monotonic stamps, latency, jitter, clock offset</text>
<rect x="40" y="175" width="560" height="52" rx="6" fill="#fff4e5" stroke="#333333" />
<text x="60" y="198" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">L3 Data Validity</text>
<text x="60" y="216" font-family="sans-serif" font-size="12" fill="#111111">finite values, range limits, frame IDs, covariance sanity, checksum</text>
<rect x="40" y="235" width="560" height="52" rx="6" fill="#fde7e9" stroke="#333333" />
<text x="60" y="258" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">L4 Signal Quality and Plausibility</text>
<text x="60" y="276" font-family="sans-serif" font-size="12" fill="#111111">stuck-at, noise level, saturation, rate-of-change, physical limits</text>
<rect x="40" y="295" width="560" height="52" rx="6" fill="#f3e8fd" stroke="#333333" />
<text x="60" y="318" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">L5 Estimator Consistency</text>
<text x="60" y="336" font-family="sans-serif" font-size="12" fill="#111111">innovation NIS, rejection rate, residual whiteness</text>
<rect x="40" y="355" width="560" height="52" rx="6" fill="#e0f7fa" stroke="#333333" />
<text x="60" y="378" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">L6 Cross-Sensor Agreement</text>
<text x="60" y="396" font-family="sans-serif" font-size="12" fill="#111111">redundant sensors, analytical redundancy, voting</text>
<line x1="600" y1="81" x2="650" y2="230" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="600" y1="141" x2="650" y2="235" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="600" y1="201" x2="650" y2="240" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="600" y1="261" x2="650" y2="250" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="600" y1="321" x2="650" y2="260" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="600" y1="381" x2="650" y2="270" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<rect x="652" y="195" width="170" height="110" rx="8" fill="#f1f3f4" stroke="#333333" />
<text x="737" y="225" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Health Aggregator</text>
<text x="737" y="248" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">per-sensor score</text>
<text x="737" y="266" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">state machine</text>
<text x="737" y="284" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">debounce / hysteresis</text>
<line x1="822" y1="250" x2="858" y2="250" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<rect x="860" y="195" width="120" height="110" rx="8" fill="#fff9c4" stroke="#333333" />
<text x="920" y="225" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Responses</text>
<text x="920" y="248" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">reweight</text>
<text x="920" y="266" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">exclude</text>
<text x="920" y="284" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">restrict / stop</text>
</svg>

Cheaper, more fundamental layers run first and gate the later ones: there is no point evaluating signal quality on a stream that is not arriving. Higher layers (L5, L6) are more expensive and more informative, and they are the only layers that can detect subtle faults such as slow bias drift.

---

### Layer 1: Liveness and Transport Monitoring

#### Heartbeat and Rate Monitoring

Track the arrival of messages per sensor and compare against an expected rate band.

| Check | Method | Typical Parameters |
| --- | --- | --- |
| Timeout | Time since last message exceeds a threshold | 2 to 5 nominal periods for continuous sensors |
| Rate under-run | Windowed rate below lower bound | 80 to 90 percent of nominal |
| Rate over-run | Windowed rate above upper bound (duplicate publishers, driver bug) | 110 to 120 percent of nominal |
| Gap detection | Largest inter-arrival gap in a window | Application-defined |
| Sequence-number gap | Dropped packets detected from counters | Any gap, counted |

The parameter ranges above are illustrative starting points [Inference]. Derive them from each sensor's nominal rate and the consumer's tolerance for data loss.

#### Transport-Specific Signals

| Interface | Useful Health Signals |
| --- | --- |
| USB | Re-enumeration events, device presence, error counters |
| Ethernet / UDP | Packet sequence gaps, checksum failures, link status, switch counters |
| CAN / CAN-FD | Bus-off state, error frames, message counter and CRC fields (E2E protection) |
| Serial / UART | Framing errors, parity errors, buffer overruns |
| Shared-memory / middleware | Subscriber count, QoS deadline missed events, queue overflows |

Prefer sensors and protocols with message counters and CRCs, and verify them in the driver layer. A corrupted frame that passes silently into the estimator is much harder to diagnose than a dropped one.

#### Example: Rate and Timeout Monitor

```python
import time
from collections import deque


class RateMonitor:
    """Tracks arrival rate and timeout for one sensor using a monotonic clock."""

    def __init__(self, nominal_hz, window_s=2.0, timeout_periods=3.0,
                 min_ratio=0.8, max_ratio=1.2):
        self.nominal_hz = nominal_hz
        self.window_s = window_s
        self.timeout_s = timeout_periods / nominal_hz
        self.min_ratio = min_ratio
        self.max_ratio = max_ratio
        self.arrivals = deque()
        self.last_arrival = None

    def on_message(self, now=None):
        now = time.monotonic() if now is None else now
        self.arrivals.append(now)
        self.last_arrival = now
        self._trim(now)

    def _trim(self, now):
        while self.arrivals and now - self.arrivals[0] > self.window_s:
            self.arrivals.popleft()

    def evaluate(self, now=None):
        now = time.monotonic() if now is None else now
        self._trim(now)
        if self.last_arrival is None or now - self.last_arrival > self.timeout_s:
            return "TIMEOUT", 0.0
        rate = len(self.arrivals) / self.window_s
        ratio = rate / self.nominal_hz
        if ratio < self.min_ratio:
            return "LOW_RATE", rate
        if ratio > self.max_ratio:
            return "HIGH_RATE", rate
        return "OK", rate
```

Use a monotonic clock for liveness (immune to wall-clock jumps). Use injected `now` values in tests and in replay so the monitor is deterministic.

---

### Layer 2: Timing Monitoring

Timing faults silently corrupt fusion. A 20 ms stamp error on a robot moving at 2 m/s is 4 cm of position error before any filtering.

| Check | Detection | Response |
| --- | --- | --- |
| Non-monotonic stamps | `t_k <= t_{k-1}` | Drop sample, count, flag if repeated |
| Stuck stamp | Identical stamp across many messages | Mark sensor invalid |
| Future stamp | Stamp ahead of the system clock by more than tolerance | Reject, indicates clock fault |
| Excess latency | `now - stamp` above limit | Drop or lower weight, report latency |
| Latency drift | Trend in latency over time | Alert on queue buildup or clock drift |
| Jitter growth | Std of inter-arrival interval grows | Resize reorder buffer, investigate load |
| Clock jump | Sudden offset change between sensor and host clocks | Reset offset estimator, flag |

```python
class TimestampMonitor:
    def __init__(self, max_latency_s=0.1, max_future_s=0.01):
        self.prev = None
        self.max_latency = max_latency_s
        self.max_future = max_future_s

    def check(self, stamp_s, now_s):
        issues = []
        if self.prev is not None:
            if stamp_s < self.prev:
                issues.append("NON_MONOTONIC")
            elif stamp_s == self.prev:
                issues.append("DUPLICATE_STAMP")
        latency = now_s - stamp_s
        if latency > self.max_latency:
            issues.append("EXCESS_LATENCY")
        if latency < -self.max_future:
            issues.append("FUTURE_STAMP")
        self.prev = max(stamp_s, self.prev) if self.prev is not None else stamp_s
        return issues, latency
```

The clocks compared here must be the same synchronized clock (for example, PTP-disciplined hardware clocks or a validated offset estimate). Comparing a sensor's internal clock to the host clock without offset handling produces false alarms.

---

### Layer 3: Data Validity Monitoring

Cheap, stateless checks applied to every sample.

| Check | Description | Example |
| --- | --- | --- |
| Finite values | No NaN or Inf in any field | Reject whole sample |
| Range limits | Within sensor specification | Gyroscope within configured full-scale range |
| Units and frame | Declared frame ID is known | Reject unknown `frame_id` |
| Covariance sanity | Symmetric, positive semi-definite, nonzero where required | Reject all-zero covariance with a "covariance unknown" convention violation |
| Dimension and size | Array lengths match schema | Point cloud with width times height equal to point count |
| Checksum / CRC | Integrity of frame | Drop on failure |
| Quality flags from the sensor | Fix type, status bits, return counts | GNSS fix type, satellite count |
| Unit-norm checks | Quaternions, direction vectors | Norm within tolerance of 1 |

```python
import math
import numpy as np


def validate_vector(z, lo, hi):
    z = np.asarray(z, dtype=float)
    if not np.all(np.isfinite(z)):
        return "NON_FINITE"
    if np.any(z < lo) or np.any(z > hi):
        return "OUT_OF_RANGE"
    return "OK"


def validate_covariance(R, tol=1e-9):
    R = np.asarray(R, dtype=float)
    if not np.all(np.isfinite(R)):
        return "NON_FINITE"
    if not np.allclose(R, R.T, atol=tol):
        return "NOT_SYMMETRIC"
    if np.min(np.linalg.eigvalsh(0.5 * (R + R.T))) < -tol:
        return "NOT_PSD"
    if np.all(np.diag(R) == 0.0):
        return "ZERO_COVARIANCE"
    return "OK"
```

Document the sensor's covariance conventions explicitly. Many drivers use a zero or `-1` first element to mean "unknown," and silently feeding such values into a Kalman update makes the filter treat the measurement as perfect or invalid.

---

### Layer 4: Signal Quality and Plausibility

These checks examine the data content over a short window.

#### Stuck-At Detection

A healthy noisy sensor never reports exactly the same values for long. Track the number of consecutive identical samples, or the sample variance in a window.

```python
class StuckDetector:
    def __init__(self, max_identical=20, min_var=0.0):
        self.max_identical = max_identical
        self.min_var = min_var
        self.last = None
        self.count = 0

    def update(self, z):
        z = tuple(np.round(np.asarray(z, dtype=float), 12))
        self.count = self.count + 1 if z == self.last else 0
        self.last = z
        return self.count >= self.max_identical
```

A stationary robot with a quantized sensor can legitimately repeat values, so combine the test with motion context (for example, only flag a stuck wheel encoder when other sources indicate motion).

#### Noise-Level Monitoring

Estimate the running variance of a signal and compare it with the calibrated noise level. For a stationary IMU, gyroscope noise should match the characterized noise density. A variance ratio

$$\rho = \frac{\hat{\sigma}^2_{\text{window}}}{\sigma^2_{\text{nominal}}}$$

far above 1 indicates vibration, electrical interference, or a failing sensor, while a ratio near 0 indicates a stuck or over-filtered output. Under a Gaussian assumption with $N$ independent samples, the scaled statistic $(N-1)\hat{\sigma}^2/\sigma^2_{\text{nominal}}$ follows a $\chi^2_{N-1}$ distribution, which gives principled alarm bounds.

#### Saturation and Clipping

Count the fraction of samples at the sensor's range limits. A sustained high fraction means the measurement is censored and any estimate built on it is biased. Camera saturation is detectable by the fraction of pixels at maximum intensity, and range sensors by the fraction of returns at maximum range or with no return.

#### Rate-of-Change and Physical Limits

Reject or flag values that violate the platform's physics:

| Quantity | Plausibility Check |
| --- | --- |
| Linear velocity | Below platform maximum speed |
| Acceleration | Below actuator and traction limits |
| Angular rate | Below mechanical limits |
| Position jump | Between consecutive fixes, bounded by $v_{\max}\Delta t$ plus noise margin |
| Temperature | Within operating range, and within a plausible rate of change |
| Battery-related sensor values | Monotonic trends over short windows |

A jump check for a position sensor:

$$\| p_k - p_{k-1} \| \le v_{\max}\,\Delta t + 3\sigma_p$$

where $\sigma_p$ is the combined position uncertainty. Violations suggest a multipath jump, a map-matching failure, or a relocalization event.

#### Gravity and Norm Checks (IMU)

A stationary accelerometer should measure a magnitude near $g$ (about 9.81 m/s²). Large deviations while the robot is known to be stationary indicate a bias, scale error, or fault. Treat this as a soft check, since vibration and acceleration legitimately change the measured norm.

#### Perception-Specific Quality Metrics

| Sensor | Quality Indicators |
| --- | --- |
| Camera | Mean brightness, saturated pixel fraction, Laplacian variance (sharpness/blur), feature count, feature distribution across the image, frame-to-frame timing |
| LiDAR | Point count per scan, fraction of invalid or max-range returns, near-range clutter fraction, intensity statistics, ring or channel dropout, scan completeness |
| Radar | Detection count, noise floor, interference indicators |
| GNSS | Fix type, number of satellites, DOP values, reported accuracy, RTK fix vs float status, jumps in position and velocity |
| Wheel encoders | Tick continuity, left-right consistency, slip indicators from motor current |
| IMU | Noise level, bias estimate stability, saturation, temperature |
| Depth camera | Valid-depth pixel ratio, depth noise on planar surfaces, flying-pixel ratio |

```python
import numpy as np


def image_quality(gray):
    """gray: 2D uint8 array. Returns simple quality metrics (illustrative thresholds apply downstream)."""
    g = gray.astype(np.float32)
    mean = float(g.mean())
    saturated = float((gray >= 250).mean())
    dark = float((gray <= 5).mean())
    # Laplacian variance via finite differences (a standard blur proxy)
    lap = (-4 * g[1:-1, 1:-1] + g[:-2, 1:-1] + g[2:, 1:-1] + g[1:-1, :-2] + g[1:-1, 2:])
    sharpness = float(lap.var())
    return {"mean": mean, "saturated": saturated, "dark": dark, "sharpness": sharpness}
```

---

### Layer 5: Estimator-Based Consistency Monitoring

The state estimator itself provides the most powerful fault indicator, because it compares each measurement with a prediction built from everything else the system knows.

#### Innovation Test (NIS)

For a measurement with innovation $y_k$ and innovation covariance $S_k$:

$$d_k^2 = y_k^\top S_k^{-1} y_k \;\sim\; \chi^2_m$$

where $m$ is the measurement dimension. A single sample exceeding the chi-square threshold flags an outlier. Persistent elevation of the average NIS over a sliding window of $N$ samples indicates a sensor fault, a mis-modeled noise level, or a model error:

$$\overline{d^2} = \frac{1}{N}\sum_{k=1}^{N} d_k^2, \qquad N\,\overline{d^2} \;\sim\; \chi^2_{Nm}$$

Interpretation of the windowed mean:

| Observation | Likely Meaning |
| --- | --- |
| Mean NIS close to $m$ | Consistent |
| Mean NIS well above $m$ | Overconfident filter, biased or noisier sensor than modeled, model mismatch |
| Mean NIS well below $m$ | Conservative (inflated) noise models, wasted accuracy |
| Sudden single spike | Outlier or transient |
| Slowly rising mean NIS | Drift, growing bias, calibration degradation |

#### Rejection Statistics

Maintain per-sensor counters:

- Accepted and rejected updates per window.
- Consecutive rejections.
- Rejection ratio over a sliding window.

A high rejection ratio from one sensor while others are accepted points to that sensor. A high rejection ratio across all sensors points to the estimator state or model (a diverged filter), and the correct response there is reinitialization rather than sensor exclusion.

#### Innovation Whiteness

For an optimal filter the innovations are zero-mean and temporally uncorrelated. Systematic autocorrelation in the innovation sequence signals unmodeled dynamics or bias. A practical check is the lag-1 normalized autocorrelation of a scalar innovation sequence compared with the approximate $\pm 2/\sqrt{N}$ bound.

```python
class NISMonitor:
    def __init__(self, dim, window=50, chi2_gate=11.345,
                 mean_hi_factor=2.0, reject_ratio_hi=0.3):
        self.dim = dim
        self.window = window
        self.gate = chi2_gate
        self.mean_hi = mean_hi_factor * dim
        self.reject_ratio_hi = reject_ratio_hi
        self.hist = []          # tuples of (d2, accepted)

    def add(self, d2, accepted):
        self.hist.append((d2, accepted))
        if len(self.hist) > self.window:
            self.hist.pop(0)

    def status(self):
        if len(self.hist) < self.window // 2:
            return "WARMUP"
        d2 = np.array([h[0] for h in self.hist])
        rej = 1.0 - np.mean([h[1] for h in self.hist])
        if rej > self.reject_ratio_hi or d2.mean() > self.mean_hi:
            return "SUSPECT"
        return "OK"
```

The factors above are illustrative [Inference]. Choose thresholds from chi-square quantiles for a desired false-alarm rate, then tune against recorded data containing both normal operation and known faults.

#### Sequential Change Detection

To detect small persistent shifts quickly, use a cumulative-sum (CUSUM) detector on a residual statistic. For a residual $r_k$ with expected mean zero and standard deviation $\sigma$, a one-sided CUSUM is:

$$g_k = \max\!\left(0,\; g_{k-1} + \frac{r_k}{\sigma} - \kappa\right), \qquad \text{alarm if } g_k > h$$

with reference value $\kappa$ (half the shift to detect, in units of $\sigma$) and threshold $h$. CUSUM trades detection delay against false alarms and detects slow bias onset much sooner than a fixed single-sample gate.

```python
class Cusum:
    def __init__(self, sigma, kappa=0.5, h=5.0):
        self.sigma, self.kappa, self.h = sigma, kappa, h
        self.g_pos = 0.0
        self.g_neg = 0.0

    def update(self, r):
        s = r / self.sigma
        self.g_pos = max(0.0, self.g_pos + s - self.kappa)
        self.g_neg = max(0.0, self.g_neg - s - self.kappa)
        return self.g_pos > self.h or self.g_neg > self.h

    def reset(self):
        self.g_pos = self.g_neg = 0.0
```

---

### Layer 6: Cross-Sensor Agreement and Redundancy

#### Redundancy Types

| Type | Description | Example |
| --- | --- | --- |
| Hardware (physical) redundancy | Multiple identical sensors | Triple IMU |
| Dissimilar redundancy | Different sensing principles for the same quantity | Wheel odometry, visual odometry, and LiDAR odometry for velocity |
| Analytical redundancy | Model-based prediction of one quantity from others | Predict yaw rate from wheel speeds and kinematics, compare with the gyroscope |
| Temporal redundancy | Compare current values with recent history | Prediction from the previous state |

Dissimilar redundancy is preferred because identical sensors share common-cause failures (the same firmware bug, the same blinding condition).

#### Voting (Hardware Redundancy)

For three redundant scalar sensors, a median selector tolerates one arbitrary fault:

```python
def median_vote(a, b, c):
    return sorted([a, b, c])[1]
```

With $n$ redundant sensors, compare each to the consensus (median or robust mean) and compute the disagreement distance. A sensor persistently disagreeing beyond a threshold set from its noise level is isolated. Use a mid-value selection rather than averaging when faults can be arbitrary, since a single large fault biases an average.

#### Analytical Redundancy: Parity Checks

For a skid-steer or differential-drive robot, yaw rate predicted from wheel speeds is

$$\omega_{\text{wheel}} = \frac{v_r - v_l}{b}$$

where $b$ is the track width. Compare it with the gyroscope yaw rate $\omega_{\text{gyro}}$:

$$r = \omega_{\text{gyro}} - \omega_{\text{wheel}}$$

A persistent residual with a consistent sign indicates gyroscope bias or wheel slip. Because the two sources fail differently (the gyro drifts slowly, wheels slip suddenly), the temporal signature helps attribute the fault. Analytical redundancy is only valid within the modeled regime: aggressive turning on a low-friction surface legitimately violates the no-slip assumption, so condition the check on operating context.

#### Fault Isolation vs. Detection

Detecting that two sensors disagree is easy. Deciding *which* one is wrong requires a third source or a physical model. With only two sources and no model, the system can only declare "inconsistent" and must degrade conservatively (for example, inflate uncertainty and restrict motion) rather than pick arbitrarily.

#### Environmental Consistency Checks

| Check | Method |
| --- | --- |
| LiDAR vs. map | Fraction of scan points matching the map; sudden collapse means localization or sensor trouble |
| Visual vs. inertial | Feature-tracked rotation vs. gyroscope-integrated rotation over a short interval |
| GNSS vs. dead-reckoning | Position difference relative to the propagated uncertainty ellipse |
| Odometry vs. IMU | Acceleration consistency between differentiated velocity and measured acceleration |

---

### Sensor Health State Machine

Every sensor gets an explicit lifecycle state. Using a state machine rather than ad hoc flags makes transitions testable and logging unambiguous.

```mermaid
stateDiagram-v2
    [*] --> Unknown
    Unknown --> Initializing: first message received
    Initializing --> Healthy: warmup checks passed
    Initializing --> Failed: warmup timeout
    Healthy --> Degraded: quality or consistency score below threshold
    Healthy --> Stale: message timeout
    Degraded --> Healthy: score above recovery threshold for T_recover
    Degraded --> Stale: message timeout
    Degraded --> Failed: persistent faults or escalation limit
    Stale --> Recovering: message resumes
    Recovering --> Healthy: probation checks passed
    Recovering --> Degraded: probation partially passed
    Recovering --> Stale: message timeout again
    Failed --> Recovering: operator reset or driver restart succeeded
    Failed --> [*]: sensor decommissioned
```

#### State Semantics

| State | Meaning | Use in Estimator |
| --- | --- | --- |
| Unknown | No information yet | Not used |
| Initializing | Receiving data, still verifying | Not used, or used with high noise |
| Healthy | All checks pass | Full weight |
| Degraded | Usable but with reduced quality | Inflated noise or restricted use |
| Stale | No recent data | Not used |
| Recovering | Data returned, on probation | Not used, or low weight |
| Failed | Declared unusable | Excluded until explicit recovery |

#### Hysteresis, Debounce, and Escalation

| Mechanism | Purpose | Example |
| --- | --- | --- |
| Entry debounce | Avoid reacting to a single bad sample | Require N bad samples in M, or a bad window longer than T |
| Exit hysteresis | Prevent chatter near threshold | Recovery threshold stricter than the entry threshold |
| Probation period | Do not trust a just-returned sensor | Require T_recover seconds of clean data |
| Escalation counter | Distinguish transient from persistent | Count degradations in the last hour; escalate to Failed after K |
| Latching | Keep serious faults latched until acknowledged | Failed requires reset |

```python
from enum import Enum


class Health(Enum):
    UNKNOWN = 0
    INITIALIZING = 1
    HEALTHY = 2
    DEGRADED = 3
    STALE = 4
    RECOVERING = 5
    FAILED = 6


class SensorHealth:
    def __init__(self, bad_to_degrade=5, good_to_recover=50, max_degrade_events=3,
                 recent_window_s=3600.0):
        self.state = Health.UNKNOWN
        self.bad = 0
        self.good = 0
        self.degrade_events = []       # timestamps of degrade events
        self.bad_to_degrade = bad_to_degrade
        self.good_to_recover = good_to_recover
        self.max_events = max_degrade_events
        self.window = recent_window_s

    def on_sample(self, sample_ok, now):
        if self.state == Health.UNKNOWN:
            self.state = Health.INITIALIZING
        if sample_ok:
            self.good += 1
            self.bad = 0
        else:
            self.bad += 1
            self.good = 0

        if self.state == Health.INITIALIZING and self.good >= self.good_to_recover:
            self.state = Health.HEALTHY
        elif self.state == Health.HEALTHY and self.bad >= self.bad_to_degrade:
            self.state = Health.DEGRADED
            self.degrade_events.append(now)
            self.degrade_events = [t for t in self.degrade_events if now - t < self.window]
            if len(self.degrade_events) >= self.max_events:
                self.state = Health.FAILED      # escalation: too many recent degradations
        elif self.state == Health.DEGRADED and self.good >= self.good_to_recover:
            self.state = Health.HEALTHY
        elif self.state == Health.STALE:
            self.state = Health.RECOVERING
            self.good = 1 if sample_ok else 0
        elif self.state == Health.RECOVERING and self.good >= self.good_to_recover:
            self.state = Health.HEALTHY

    def on_timeout(self):
        if self.state in (Health.HEALTHY, Health.DEGRADED, Health.RECOVERING):
            self.state = Health.STALE
            self.good = 0

    def reset(self):
        """Explicit operator or supervisor reset of a latched FAILED state."""
        if self.state == Health.FAILED:
            self.state = Health.RECOVERING
            self.good = 0
            self.bad = 0
```

---

### Quantifying Health: Scores and Weights

Binary health discards information. A scalar health score $s \in [0,1]$ per sensor, combining normalized indicators, lets the downstream estimator reweight smoothly.

$$s = \prod_{i} s_i \quad\text{or}\quad s = \min_i s_i \quad\text{or}\quad s = \sum_i w_i s_i$$

| Combination | Behavior | Use When |
| --- | --- | --- |
| Product | Any poor indicator drags the score down, multiplicative | Indicators are all necessary |
| Minimum (weakest link) | Conservative, interpretable | Safety-oriented use |
| Weighted sum | Smooth, can mask a single severe indicator | Soft quality metrics only |

Map each indicator through a piecewise-linear function between a "good" and a "bad" bound:

```python
def ramp(x, good, bad):
    """Returns 1.0 at or better than 'good', 0.0 at or worse than 'bad', linear between."""
    if good == bad:
        return 1.0 if x == good else 0.0
    t = (x - bad) / (good - bad)
    return float(min(1.0, max(0.0, t)))

# Example: GNSS satellite count and reported horizontal accuracy
s_sats = ramp(n_sats, good=10, bad=4)
s_acc = ramp(h_acc_m, good=0.05, bad=3.0)
score = min(s_sats, s_acc)
```

The score should always be derived from documented, tested indicators, not subjective tuning alone.

---

### Degradation Handling Strategies

#### Strategy Catalog

| Strategy | Mechanism | Appropriate When | Risk |
| --- | --- | --- | --- |
| Measurement-noise inflation | Scale $R$ by a factor from health score | Sensor is noisy but informative | Hides a biased sensor behind extra noise |
| Robust loss / reweighting | Huber or Cauchy loss, adaptive weights | Occasional outliers | Slower convergence, tuning |
| Gating and exclusion | Reject individual measurements | Isolated outliers | Filter lock-out if used alone |
| Sensor exclusion | Remove sensor from fusion | Failed or untrustworthy sensor | Reduced observability |
| Sensor substitution | Switch to alternative sources | Dissimilar redundancy available | Switching transients |
| Mode switching | Change estimator configuration or algorithm | Large capability change (GNSS to dead-reckoning) | Discontinuities |
| Covariance inflation on the state | Increase process noise during degradation | Model confidence drops | Over-conservative |
| Behavioral restriction | Lower speed, increase margins, forbid maneuvers | Reduced perception capability | Reduced productivity |
| Safe stop / minimal-risk maneuver | Controlled stop | Perception inadequate for safe motion | Mission interruption |
| Request for assistance | Teleoperation, operator alert | Autonomy cannot continue | Latency, availability of operator |

#### Noise Inflation from Health Score

A common soft response scales the measurement covariance:

$$R' = \frac{R}{\max(s,\, s_{\min})^{\,p}}$$

with exponent $p \ge 1$ and floor $s_{\min} > 0$ to avoid division by zero. When the score reaches zero (or below an exclusion threshold), the measurement is excluded instead of inflated. Inflation is appropriate for *noisy* degradation. It is the wrong response for a *biased* measurement: a biased measurement with large covariance still pulls the estimate in the wrong direction, just more slowly. Biased faults require detection (CUSUM, cross-sensor residuals) and exclusion.

```python
def inflate_covariance(R, score, s_min=0.05, p=2.0, exclude_below=0.1):
    if score < exclude_below:
        return None                     # exclude
    return R / (max(score, s_min) ** p)
```

#### Substitution and Mode Switching

Define operating modes explicitly in terms of available sensing.

| Mode | Sensors Available | Capability |
| --- | --- | --- |
| Full | IMU, wheels, GNSS RTK, LiDAR | Centimeter-level global localization |
| GNSS-degraded | IMU, wheels, LiDAR | Map-relative localization, reduced global accuracy |
| Dead-reckoning | IMU, wheels | Short-duration navigation with growing drift |
| Perception-degraded | IMU, wheels, partial LiDAR | Reduced speed, larger obstacle margins |
| Minimal | IMU only | Safe stop only |

Mode transitions need rules to avoid discontinuities: blend the old and new state estimates over a short interval, publish a discontinuity flag, or switch only at safe moments (for example, when stationary).

#### Behavioral Capability Mapping

Link the estimated perception quality to allowed behavior.

| Perception Status | Max Speed | Planner Margin | Additional Constraints |
| --- | --- | --- | --- |
| Nominal | 100% | Standard | None |
| Degraded (one non-critical sensor) | 70% | Increased | Disable fine-precision tasks |
| Degraded (critical sensor reduced) | 40% | Large | Avoid narrow passages, no autonomous docking |
| Critical (insufficient sensing) | 0% | N/A | Controlled stop, request assistance |

The numeric percentages are placeholders [Inference]. Derive real values from stopping-distance analysis, sensor range and latency, and the hazard assessment of the application.

A common physically grounded constraint ties speed to sensing range: the robot must be able to stop within the distance it can reliably perceive.

$$v_{\max} \le \sqrt{2\,a_{\text{brake}}\,(d_{\text{perc}} - d_{\text{margin}})} - a_{\text{brake}}\,t_{\text{latency}}$$

Here $d_{\text{perc}}$ is the currently reliable perception range, $a_{\text{brake}}$ is the guaranteed deceleration, and $t_{\text{latency}}$ is the end-to-end perception and actuation delay. When fog or contamination shortens $d_{\text{perc}}$, the permitted speed falls automatically. This form assumes constant deceleration after a latency interval at constant speed, and the expression should be checked and clamped at zero when the radicand is negative.

---

### Degradation-Aware Estimation Pipeline

```mermaid
flowchart TD
    A["Raw sensor message"] --> B["L1-L3 checks: liveness, timing, validity"]
    B -- fail --> X1["Drop sample, update counters, notify health state machine"]
    B -- pass --> C["L4 signal quality metrics"]
    C --> D["Per-sensor health score and state"]
    D --> E{"State allows fusion?"}
    E -- no --> X2["Exclude from fusion, keep monitoring"]
    E -- yes --> F["Apply covariance inflation from score"]
    F --> G["Estimator: predict and gate"]
    G --> H["L5 NIS / rejection statistics"]
    H --> D
    G --> I["Estimator update"]
    I --> J["State, covariance, health summary"]
    J --> K["Capability mapper"]
    K --> L["Planner / controller limits"]
    J --> M["Diagnostics and logging"]
    D --> M
```

The feedback path from the estimator's consistency statistics (L5) back to the health state machine closes the loop: faults that the cheap layers cannot see are caught by the estimator, and the resulting health state changes how the estimator uses the sensor.

---

### Integrating Health Monitoring with the Estimator

#### Health-Aware Measurement Wrapper

Keep the estimator core unaware of health policy. A wrapper decides whether and how a measurement is applied.

```python
import numpy as np


class HealthAwareFusion:
    def __init__(self, estimator, monitors, models):
        self.est = estimator            # exposes predict(t, ...) and update(z, model) -> (ok, d2)
        self.mon = monitors             # sensor_id -> SensorHealth
        self.models = models            # sensor_id -> model with H, R, residual()
        self.nis = {sid: NISMonitor(dim=m.H.shape[0]) for sid, m in models.items()}

    def process(self, sensor_id, t, z, quality_score, now):
        health = self.mon[sensor_id]
        model = self.models[sensor_id]

        if health.state in (Health.STALE, Health.FAILED, Health.UNKNOWN, Health.INITIALIZING):
            return "SKIPPED"

        R_eff = inflate_covariance(model.R, quality_score)
        if R_eff is None:
            return "EXCLUDED_LOW_SCORE"

        # Temporarily use the inflated covariance without mutating the shared model
        eff_model = type(model)(model.name, model.H, R_eff,
                                getattr(model, "angular_rows", ()))
        ok, d2 = self.est.update(z, eff_model)

        self.nis[sensor_id].add(d2, ok)
        health.on_sample(ok and self.nis[sensor_id].status() != "SUSPECT", now)
        return "ACCEPTED" if ok else "REJECTED"
```

This sketch reuses the `LinearMeasurement` and `UnicycleEKF` pattern as an illustration of the interface (model with `H`, `R`, `residual`, and an `update` returning acceptance and NIS). Adapt names to your estimator.

#### Preventing Filter Lock-Out

If a gate rejects every measurement from a sensor after the state has genuinely moved (for example, after a long GNSS outage when the position uncertainty was underestimated), the filter never corrects itself. Mitigations:

| Mitigation | Description |
| --- | --- |
| Consecutive-rejection counter | After N rejections, inflate $R$ or covariance and retry |
| Covariance growth during outage | Ensure $Q$ realistically grows uncertainty, so later gates widen |
| Reinitialization | Reset position state from the sensor when persistent disagreement is confirmed, flagged as a discontinuity |
| Multiple hypotheses | Keep an alternative state candidate until one wins |

#### Estimator Divergence vs. Sensor Fault

| Observation | Probable Cause | Action |
| --- | --- | --- |
| One sensor rejected, others accepted | That sensor | Degrade or exclude the sensor |
| All sensors rejected | Estimator state or model | Reinitialize filter |
| NIS high for all sensors with slowly growing covariance | Underestimated process noise | Review $Q$, enable covariance floor |
| Estimator covariance NaN or non-PSD | Numerical failure | Fault state, reset to last good snapshot |

---

### Condition-Aware and Environment-Aware Degradation

Some degradation is predictable from the environment and should be modeled, not merely detected after the fact.

| Condition | Affected Sensors | Anticipatory Handling |
| --- | --- | --- |
| Direct sunlight, low sun | Cameras, some LiDAR | Reduce visual weighting, rely on LiDAR and inertial |
| Rain, fog, dust, snow | LiDAR, cameras, ultrasonics | Expect reduced range and false near returns; lower speed |
| Darkness | Cameras | Switch to thermal, LiDAR, or active illumination |
| Tunnels, urban canyons, indoor transition | GNSS | Expect dropouts; pre-select dead-reckoning mode |
| Reflective or glass surfaces | LiDAR, depth cameras | Mark returns unreliable near such surfaces |
| Featureless corridors | LiDAR odometry, visual odometry | Detect geometric degeneracy; rely on wheel and inertial constraints |
| Vibration, shock | IMU, cameras | Inflate IMU noise, detect saturation |
| Temperature extremes | IMU bias, camera calibration | Temperature-dependent bias compensation, thermal limits |
| Wheel slip surfaces | Wheel encoders | Slip detection, reduce wheel-odometry weight |

#### Geometric Degeneracy Detection

Scan-matching and registration problems can be poorly constrained in some directions (a long featureless corridor constrains lateral position but not longitudinal position). Detect this from the eigenvalues of the registration information matrix (the approximate Hessian $J^\top J$ of the alignment cost). Let $\lambda_{\min}$ be the smallest eigenvalue of the translation block:

$$\text{degenerate if}\;\; \lambda_{\min}\!\left(J_t^\top J_t\right) < \tau$$

When degeneracy is detected along a direction, constrain the update to the well-observed subspace (projection or regularization) and let other sensors determine the remaining direction. The threshold $\tau$ depends on point count, scan geometry, and the cost's scaling, so it must be calibrated per sensor and algorithm.

---

### Fault Injection and Simulation for Verification

Health monitoring is itself safety-relevant software. It is verified by deliberately provoking each fault class and checking the detection and the response.

#### Fault Injection Catalog

| Fault | Injection Method |
| --- | --- |
| Dropout | Stop forwarding messages for a period |
| Burst loss | Drop random fractions of messages |
| Latency increase | Delay messages by a fixed or growing amount |
| Clock jump | Add a step to timestamps |
| Stuck-at | Freeze values or timestamps at the last sample |
| Spike | Add large isolated offsets |
| Bias step | Add constant offset from a time $t_0$ |
| Bias drift | Add a linearly growing offset |
| Noise increase | Add Gaussian noise of larger variance |
| Saturation | Clip values to range limits |
| Scale error | Multiply values by a factor |
| Corrupted covariance | Zero, negative, NaN, or asymmetric covariance |
| Frame error | Wrong frame ID or sign-flipped axes |
| Occlusion | Zero out image or point-cloud regions |

```python
import numpy as np


class FaultInjector:
    """Wraps a sample stream; applies a configured fault in a time window."""

    def __init__(self, kind, t_start, t_end, **params):
        self.kind, self.t0, self.t1, self.p = kind, t_start, t_end, params
        self.last = None
        self.rng = np.random.default_rng(params.get("seed", 0))

    def __call__(self, t, z):
        z = np.asarray(z, dtype=float).copy()
        active = self.t0 <= t < self.t1
        if not active:
            self.last = z
            return z
        k = self.kind
        if k == "dropout":
            return None
        if k == "stuck":
            return self.last if self.last is not None else z
        if k == "bias":
            return z + self.p["offset"]
        if k == "drift":
            return z + self.p["rate"] * (t - self.t0)
        if k == "noise":
            return z + self.rng.normal(0.0, self.p["sigma"], size=z.shape)
        if k == "spike":
            if self.rng.random() < self.p.get("prob", 0.05):
                return z + self.p["magnitude"]
            return z
        if k == "scale":
            return z * self.p["factor"]
        if k == "saturate":
            return np.clip(z, self.p["lo"], self.p["hi"])
        raise ValueError(f"unknown fault kind {k}")
```

#### Verification Metrics for Detectors

| Metric | Definition |
| --- | --- |
| Detection delay | Time from fault onset to alarm |
| Detection probability | Fraction of injected faults detected within a deadline |
| False-alarm rate | Alarms per hour of fault-free operation |
| Isolation correctness | Fraction of faults attributed to the correct sensor |
| Recovery time | Time from fault end to return to Healthy |
| Missed-detection risk | Faults that grow the state error beyond tolerance before detection |

Evaluate detectors across a grid of fault magnitudes. Small faults near the noise level are fundamentally hard to detect quickly, and the trade-off between detection delay and false-alarm rate is explicit in the choice of CUSUM or gate thresholds. Perform the evaluation on both simulated data and recorded field logs with fault injection applied offline.

#### Replay-Based Regression

Record raw sensor streams and the system clock. Replaying them with a simulated clock and injected faults yields deterministic runs suitable for continuous integration. Include regression scenarios for GNSS dropout, camera blinding, wheel slip, IMU saturation, time jump, and cable disconnect, and assert on the expected state transitions and on bounds for the state error.

---

### ROS 2 Implementation Patterns

#### Diagnostics Publication

ROS 2 provides a `diagnostic_msgs/DiagnosticArray` message and the `diagnostic_updater` library for publishing structured status at a fixed rate.

```python
import rclpy
from rclpy.node import Node
from diagnostic_msgs.msg import DiagnosticArray, DiagnosticStatus, KeyValue


class SensorDiagnostics(Node):
    def __init__(self):
        super().__init__("sensor_diagnostics")
        self.pub = self.create_publisher(DiagnosticArray, "/diagnostics", 10)
        self.create_timer(1.0, self.publish)
        self.sensors = {}     # name -> SensorHealth, filled by subscriptions (omitted)

    LEVEL = {
        Health.HEALTHY: DiagnosticStatus.OK,
        Health.DEGRADED: DiagnosticStatus.WARN,
        Health.STALE: DiagnosticStatus.ERROR,
        Health.FAILED: DiagnosticStatus.ERROR,
        Health.UNKNOWN: DiagnosticStatus.STALE,
        Health.INITIALIZING: DiagnosticStatus.WARN,
        Health.RECOVERING: DiagnosticStatus.WARN,
    }

    def publish(self):
        arr = DiagnosticArray()
        arr.header.stamp = self.get_clock().now().to_msg()
        for name, h in self.sensors.items():
            st = DiagnosticStatus()
            st.name = f"sensors/{name}"
            st.hardware_id = name
            st.level = bytes([self.LEVEL[h.state]])
            st.message = h.state.name
            st.values = [KeyValue(key="state", value=h.state.name)]
            arr.status.append(st)
        self.pub.publish(arr)
```

The `level` field type (bytes versus integer) differs between ROS 2 distributions and client libraries. Verify the message definition for the distribution in use.

#### Recommended Architecture Practices

| Practice | Reason |
| --- | --- |
| Separate health monitor node (or component) per subsystem | Isolation and independent restart |
| Publish a single aggregated perception-status topic | Simple consumption by planner and supervisor |
| Use QoS deadline and liveliness policies | Middleware-level detection of missed publication |
| Use `diagnostic_aggregator` | Hierarchical grouping of status |
| Use lifecycle nodes for drivers | Controlled activate, deactivate, and recover of sensor drivers |
| Make thresholds ROS parameters, reloadable | Tuning without recompilation |
| Use a watchdog on the monitor itself | Detect a dead monitor, since silence from the monitor otherwise looks like health |

#### Middleware Liveness via QoS

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, LivelinessPolicy
from rclpy.duration import Duration

qos = QoSProfile(
    depth=5,
    reliability=ReliabilityPolicy.BEST_EFFORT,
    deadline=Duration(seconds=0, nanoseconds=100_000_000),          # expected period bound
    liveliness=LivelinessPolicy.AUTOMATIC,
    liveliness_lease_duration=Duration(seconds=1),
)
# Deadline and liveliness events are delivered through subscription event callbacks.
# QoS compatibility between publisher and subscriber is required for these to work,
# and support for specific policies varies by RMW implementation.
```

#### Aggregated Perception Status Message (Example Schema)

```yaml
# PerceptionStatus.msg (illustrative custom message)
std_msgs/Header header
uint8 mode                # FULL, GNSS_DEGRADED, DEAD_RECKONING, PERCEPTION_DEGRADED, MINIMAL
string[] degraded_sensors
string[] failed_sensors
float32 position_sigma_m  # current position uncertainty
float32 yaw_sigma_rad
float32 reliable_range_m  # current reliable obstacle detection range
float32 max_speed_mps     # recommended speed limit derived from capability mapping
bool estimate_valid       # false means downstream must not rely on the estimate
```

---

### Supervisor and Safety Integration

#### Responsibilities

| Component | Responsibility |
| --- | --- |
| Health monitors | Detect and classify; do not decide mission-level action |
| Capability mapper | Translate sensor states into available capabilities |
| Supervisor / mode manager | Decide mission-level response (continue, restrict, stop, request help) |
| Safety controller (independent) | Enforce minimal-risk behavior even if the main stack is unhealthy |

Keep the safety-critical stop path independent of the perception stack where the application requires it (for example, a separate safety-rated laser scanner wired to the motor controller's safety input). The perception health framework described here is a *performance and availability* mechanism, and it does not by itself constitute a certified safety function. For safety-rated applications, follow the applicable standards for the domain (for example, ISO 13849 and IEC 61508 families for machinery functional safety, ISO 3691-4 for driverless industrial trucks, ISO 26262 and SOTIF concepts for road vehicles, or other relevant standards). Standard applicability and requirements depend on the product and jurisdiction.

#### Watchdog of the Monitor

A silent health monitor is indistinguishable from a healthy system unless something checks that the monitor is alive. Implement a heartbeat from the monitor to the supervisor, and treat a missing heartbeat as a fault that triggers the same restricted behavior as a failed critical sensor.

#### Fail-Safe Defaults

| Principle | Implication |
| --- | --- |
| Fail to a safe state | Absence of positive "healthy" confirmation should restrict behavior |
| Unknown is not healthy | Uninitialized sensor status is treated as unavailable |
| Latch serious faults | Do not auto-clear faults that could repeat dangerously without review |
| Report uncertainty honestly | Never publish a smaller covariance than the estimator holds |

---

### Logging, Telemetry, and Post-Incident Analysis

| Item | Practice |
| --- | --- |
| Event log | Record every health state transition with timestamp, sensor, previous and new state, and triggering indicator values |
| Indicator time series | Log health scores, NIS windows, rates, and latencies at low rate for trend analysis |
| Raw data ring buffer | Keep the last N seconds of raw data in memory and flush it on fault events (flight-recorder style) |
| Rate limiting | Throttle repeated warnings to avoid log flooding, but keep counters |
| Configuration snapshot | Store thresholds, calibration versions, and software version with each log |
| Fleet-level aggregation | Collect fault statistics across robots to find systematic issues (a specific sensor batch, firmware, or site) |

#### Predictive Maintenance Indicators

Gradual degradation is a maintenance signal as well as a runtime one.

| Indicator | Trend Meaning |
| --- | --- |
| Rising baseline noise | Wear, loose mount, contamination |
| Increasing dropout count | Connector or cable degradation |
| Growing bias estimate magnitude | Thermal or aging drift |
| Decreasing valid-return ratio | Window contamination, laser degradation |
| Rising latency baseline | Compute or bus load growth |
| Calibration residual growth | Mount shifted, requiring recalibration |

Trend these over days and weeks and raise a maintenance ticket before the sensor crosses the runtime failure threshold.

---

### Worked Example: Multi-Sensor Health and Degradation for a Mobile Robot

The following self-contained program simulates a differential-drive robot with a gyro, wheel-speed sensor, and GNSS. It injects a GNSS bias fault and a gyro stuck-at fault, runs health monitors, and shows state transitions and mode selection. It is a teaching sketch, not a production implementation.

```python
import numpy as np

# ---------- Utilities ----------
def wrap(a):
    return (a + np.pi) % (2 * np.pi) - np.pi


class CusumDetector:
    def __init__(self, sigma, kappa=0.5, h=6.0):
        self.s, self.k, self.h = sigma, kappa, h
        self.gp = self.gn = 0.0

    def update(self, r):
        v = r / self.s
        self.gp = max(0.0, self.gp + v - self.k)
        self.gn = max(0.0, self.gn - v - self.k)
        return self.gp > self.h or self.gn > self.h

    def reset(self):
        self.gp = self.gn = 0.0


class StuckDetector:
    def __init__(self, n=15):
        self.n, self.last, self.c = n, None, 0

    def update(self, z):
        self.c = self.c + 1 if self.last is not None and z == self.last else 0
        self.last = z
        return self.c >= self.n


# ---------- Simulation ----------
def simulate():
    rng = np.random.default_rng(7)
    dt = 0.02
    T = 120.0
    steps = int(T / dt)

    track = 0.5                    # wheel track width, m
    v_true, w_true = 1.0, 0.15
    sig_gyro, sig_wheel, sig_gps = 0.01, 0.03, 1.0

    x = np.array([0.0, 0.0, 0.0])  # true x, y, yaw
    est = np.array([0.0, 0.0, 0.0])
    P = np.diag([4.0, 4.0, 0.05])

    cus_gps_x = CusumDetector(sigma=sig_gps * 1.2)
    cus_gyro = CusumDetector(sigma=0.02)       # gyro vs wheel-yaw-rate residual
    stuck_gyro = StuckDetector(15)

    gps_state, gyro_state = "HEALTHY", "HEALTHY"
    gps_excluded_until = -1.0
    log = []
    last_gyro = 0.0

    for k in range(1, steps + 1):
        t = k * dt

        # --- truth ---
        x = np.array([x[0] + v_true * np.cos(x[2]) * dt,
                      x[1] + v_true * np.sin(x[2]) * dt,
                      wrap(x[2] + w_true * dt)])

        # --- sensors with injected faults ---
        gyro = w_true + rng.normal(0, sig_gyro)
        if 70.0 <= t < 90.0:                 # stuck-at fault on gyro
            gyro = last_gyro
        last_gyro = gyro

        vl = v_true - w_true * track / 2 + rng.normal(0, sig_wheel)
        vr = v_true + w_true * track / 2 + rng.normal(0, sig_wheel)
        w_wheel = (vr - vl) / track
        v_wheel = 0.5 * (vl + vr)

        # --- gyro health: stuck-at + analytical redundancy ---
        gyro_bad = False
        if stuck_gyro.update(round(gyro, 12)):
            gyro_bad = True
        if cus_gyro.update(gyro - w_wheel):
            gyro_bad = True
        gyro_state = "DEGRADED" if gyro_bad else "HEALTHY"

        # --- choose yaw-rate source based on health ---
        w_used = w_wheel if gyro_state != "HEALTHY" else gyro

        # --- dead-reckoning prediction (simplified, planar) ---
        est = np.array([est[0] + v_wheel * np.cos(est[2]) * dt,
                        est[1] + v_wheel * np.sin(est[2]) * dt,
                        wrap(est[2] + w_used * dt)])
        F = np.eye(3)
        F[0, 2] = -v_wheel * np.sin(est[2]) * dt
        F[1, 2] = v_wheel * np.cos(est[2]) * dt
        P = F @ P @ F.T + np.diag([2e-4, 2e-4, 1e-5]) * dt * 50
        P = 0.5 * (P + P.T)

        # --- GNSS at 1 Hz with a bias fault between t=30 and t=50 ---
        if k % 50 == 0 and t >= gps_excluded_until:
            z = x[:2] + rng.normal(0, sig_gps, 2)
            if 30.0 <= t < 50.0:
                z = z + np.array([6.0, -4.0])          # bias fault
            H = np.array([[1, 0, 0], [0, 1, 0]], float)
            R = np.eye(2) * sig_gps ** 2
            y = z - est[:2]
            S = H @ P @ H.T + R
            d2 = float(y @ np.linalg.solve(S, y))
            persistent = cus_gps_x.update(float(np.sign(y[0]) * np.sqrt(d2) / np.sqrt(2)))
            if d2 > 9.21 or persistent:
                gps_state = "DEGRADED"
                gps_excluded_until = t + 10.0           # exclusion window
                cus_gps_x.reset()
            else:
                gps_state = "HEALTHY"
                K = np.linalg.solve(S, H @ P).T
                est = est + K @ y
                est[2] = wrap(est[2])
                I_KH = np.eye(3) - K @ H
                P = I_KH @ P @ I_KH.T + K @ R @ K.T
                P = 0.5 * (P + P.T)

        # --- mode selection ---
        if gps_state == "HEALTHY" and gyro_state == "HEALTHY":
            mode = "FULL"
        elif gps_state != "HEALTHY" and gyro_state == "HEALTHY":
            mode = "GNSS_DEGRADED"
        elif gps_state == "HEALTHY" and gyro_state != "HEALTHY":
            mode = "GYRO_SUBSTITUTED"
        else:
            mode = "DEAD_RECKONING"

        if k % 250 == 0:
            err = np.linalg.norm(est[:2] - x[:2])
            log.append((t, mode, err, float(np.sqrt(P[0, 0]))))

    return log


if __name__ == "__main__":
    print(f"{'t[s]':>6} {'mode':<18} {'pos_err[m]':>10} {'sigma_x[m]':>10}")
    for t, mode, err, sx in simulate():
        print(f"{t:6.1f} {mode:<18} {err:10.2f} {sx:10.2f}")
```

**Output**

The program prints one row every 5 seconds with time, selected mode, true position error, and the filter's reported position standard deviation. The expected qualitative behavior is: the mode starts as FULL, switches to GNSS_DEGRADED shortly after the GNSS bias fault begins (a few GNSS epochs after t = 30 s, since a CUSUM or gate needs persistent evidence), returns to FULL after the exclusion window expires and clean fixes are accepted, and switches to GYRO_SUBSTITUTED about 15 samples after the gyro freezes at t = 70 s. The position error stays bounded during these periods because the faulty source is excluded or replaced, and the reported standard deviation grows while GNSS corrections are withheld. Exact numbers depend on random seed, thresholds, and tuning, and the detection delays are illustrative [Inference].

**What the example demonstrates:**

- Stuck-at detection on the gyro and analytical redundancy (gyro vs. wheel-derived yaw rate) using CUSUM.
- GNSS gating combined with persistent-fault detection and a timed exclusion window.
- Source substitution (gyro replaced by wheel-derived yaw rate) when the gyro is unhealthy.
- Mode selection derived from per-sensor health, and honest uncertainty reporting.

---

### Testing Strategy for Health Monitoring Software

| Layer | Test |
| --- | --- |
| Unit | Each detector with synthetic sequences: no false alarm on clean noise, alarm on injected fault within a deadline; boundary values for thresholds; NaN/Inf handling |
| State machine | Exhaustive transition tests, including illegal transitions, debounce, hysteresis, latching, escalation; property test: no path reaches Healthy from Failed without reset |
| Statistical | Monte Carlo of fault-free runs to measure false-alarm rate against a target (for example, fewer than one per N hours); fault runs to measure detection delay distribution |
| Timing | Inject clock jumps, jitter, and reordering; test with simulated time to keep tests deterministic |
| Integration | Full stack in simulation with fault injectors at the middleware boundary; assert on mode transitions and on the behavioral limits published to the planner |
| Replay | Recorded incident logs replayed against new versions; golden event sequences |
| Hardware-in-the-loop | Physically disconnect cables, cover sensors, vary lighting, and induce wheel slip; verify detection and recovery |
| Monitor-of-the-monitor | Kill the monitor process and verify the supervisor reaction |

#### Tuning Thresholds from Data

1. Collect long fault-free logs across the full environmental envelope.
2. Compute each indicator's distribution and choose thresholds from a target false-alarm rate (for example, a high percentile plus margin), not from a few examples.
3. Inject faults of varying magnitude and measure detection delay and detection probability.
4. Choose operating points on the delay versus false-alarm trade-off appropriate to the severity of the hazard.
5. Re-validate after any change of sensor model, firmware, mounting, or software version.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Using receive time for liveness and arrival checks on a wall clock | False alarms after clock steps | Monotonic clock for liveness, validated stamps for data |
| Treating timeout as the only health check | Stuck, biased, or drifting sensors go undetected | Layered checks including content and consistency |
| No debounce | State chatter, log floods, control jitter | Entry debounce, exit hysteresis, probation |
| Auto-clearing latched faults | Repeated hazardous recovery cycles | Require explicit reset for severe faults |
| Inflating noise to handle biased data | Estimate still pulled off, just slower | Detect bias (CUSUM, cross-checks) and exclude |
| Fixed thresholds across environments | Constant false alarms or missed faults | Condition-aware thresholds, thresholds tuned from field data |
| Using sensor-reported accuracy as ground truth | Missed faults when the sensor reports confidence incorrectly | Verify with independent consistency checks |
| Two redundant sources with no arbiter | Can detect disagreement but cannot choose | Third source, model, or conservative degradation |
| Monitor shares failure modes with sensor stack | Common-cause failures | Independent monitoring path, diverse sensors |
| Silent monitor treated as healthy | Dead monitor hides every fault | Watchdog heartbeat, fail-safe default |
| Downstream ignores health | Planner trusts a bad estimate | Publish validity, covariance, and capability limits; make them mandatory inputs |
| Recovery without probation | Flapping at the fault boundary | Require sustained clean data before trust |
| Excluding too many sensors silently | Unobservable states with falsely small covariance | Ensure covariance growth and mode change reflect the loss |
| Health thresholds not versioned | Irreproducible behavior across robots | Version configuration with calibration and software |
| Testing only fault-free replay | Monitor logic never exercised | Systematic fault injection in CI |

---

**Conclusion**

Sensor health monitoring and degradation handling is a closed-loop software architecture. Layered detectors (liveness, timing, validity, signal quality, estimator consistency, cross-sensor agreement) feed a per-sensor state machine with debounce, hysteresis, and probation. The resulting health states and scores drive proportionate responses: noise inflation for noisy degradation, exclusion for biased or failed sensors, substitution through dissimilar or analytical redundancy, mode switching for large capability changes, and behavioral restriction or safe stop when the remaining perception cannot support safe motion. The estimator's own innovation statistics close the loop by catching faults that cheaper checks miss. The system's value depends on honest uncertainty reporting, a supervisor that translates sensor states into capability limits, an independent safety path where required, and a verification practice built on fault injection, statistical evaluation of false-alarm rate and detection delay, and deterministic replay of recorded incidents.

**Related Topics**

- Fault detection and isolation (FDI) theory: parity space, observers, and residual generation
- Integrity monitoring and RAIM-style protection levels for GNSS-based localization
- Robust estimation: M-estimators, Huber and Cauchy losses, switchable constraints in factor graphs
- Multiple-model and interacting multiple model (IMM) estimators for fault hypotheses
- Sensor calibration monitoring and online recalibration of extrinsics, intrinsics, and time offsets
- Allan variance analysis and long-term IMU bias characterization
- Time synchronization health: PTP monitoring and clock-offset estimation
- ROS 2 diagnostics, lifecycle nodes, and QoS deadline/liveliness configuration
- Functional safety standards and safety-rated sensor integration (ISO 13849, IEC 61508, ISO 3691-4, ISO 26262/SOTIF)
- Safety monitors and runtime verification for autonomous systems
- Predictive maintenance and fleet-level telemetry analytics
- Perception degradation under weather and lighting conditions, and uncertainty-aware planning
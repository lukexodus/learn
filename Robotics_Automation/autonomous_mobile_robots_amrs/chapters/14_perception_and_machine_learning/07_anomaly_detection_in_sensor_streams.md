## Anomaly Detection in Sensor Streams


### Overview

An **anomaly** in a sensor stream is a sample, window, or trend that deviates from the behavior expected of a healthy sensor operating in a physically plausible environment. For an Autonomous Mobile Robot (AMR), undetected anomalies propagate through localization, mapping, obstacle avoidance, and motion control. A stuck encoder corrupts odometry, a LiDAR blinded by dust produces phantom free space, and an IMU with a drifting bias slowly rotates the robot's pose estimate.

Anomaly detection in this setting has three goals:

1. **Detect** faults and abnormal conditions quickly, with low latency.
2. **Discriminate** between sensor faults, environmental anomalies (e.g., reflective glass, rain, crowded aisles), and platform faults (e.g., wheel slip, motor overload).
3. **Respond** proportionately by degrading gracefully, reweighting sensor fusion, alerting operators, or stopping.

**Key Points**

- Real systems combine **layers** of detectors: cheap deterministic checks, statistical and model-based residual tests, and learned models.
- Labeled anomalies are rare, so most practical detectors are **unsupervised** or **semi-supervised**, trained on healthy data only.
- The threshold and alarm-management policy often matters more to field performance than the choice of model.
- Learned detectors do not replace certified safety functions. Safety-rated sensors and controllers (e.g., safety LiDAR protective fields) remain the responsibility of standards-compliant designs; verify applicable standards such as ISO 13849 and ISO 3691-4 for your deployment.

### Anomaly Taxonomy

**By structure**

| Type | Definition | AMR example |
| --- | --- | --- |
| Point anomaly | A single sample is abnormal on its own | A one-sample ultrasonic range spike of 0.0 m |
| Contextual anomaly | A sample is abnormal only given its context (mode, location, time) | Commanded speed of 1.5 m/s inside a zone limited to 0.5 m/s; all-max-range LiDAR returns in a narrow corridor |
| Collective anomaly | A sequence is abnormal although each sample looks normal | IMU gyro z holding an exactly constant value for 5 s while the robot turns |

**By fault signature (sensor-level)**

| Fault mode | Signature | Typical first-line detector |
| --- | --- | --- |
| Spike / outlier | Isolated large deviation | Hampel filter, rate-of-change limit |
| Stuck-at | Output frozen at a constant | Windowed variance or range near zero |
| Bias / offset | Step change in mean | CUSUM, residual test against a model |
| Drift | Slowly growing offset | EWMA on residuals, trend test |
| Noise increase | Variance grows | Windowed variance ratio, chi-square variance test |
| Dropout / latency | Missing, late, or out-of-order data | Timestamp and heartbeat monitor |
| Saturation | Output clipped at limits | Range check plus fraction-at-limit |
| Scale-factor error | Gain wrong (e.g., wheel radius changes) | Cross-sensor consistency |

**By source of the anomaly**

- **Sensor fault:** hardware failure, connector fault, contamination, miscalibration.
- **Environmental:** reflective or transparent surfaces, sunlight on depth cameras, dust, fog, magnetic disturbance.
- **Platform:** wheel slip, collision, payload shift, motor stall, vibration.
- **Software or communication:** driver crash, network jitter, clock desynchronization.

Separating these sources matters because the correct response differs. A slipping wheel should reweight odometry, while a dead LiDAR should trigger a mode change.

### AMR Sensor Suite and Failure Signatures

| Sensor | Health indicators to monitor | Common anomalies |
| --- | --- | --- |
| 2D/3D LiDAR | Scan rate, valid-return ratio, max-range ratio, intensity statistics, per-beam dropout | Window contamination, blinding, reflective ghosting, beam dropout |
| Wheel encoders | Tick rate, direction consistency, left/right symmetry | Missed ticks, stuck channel, slip, wheel radius drift |
| IMU | Gyro/accel noise floor, bias at rest, saturation, temperature | Bias drift, vibration clipping, stuck output |
| RGB / depth camera | Frame rate, exposure, sharpness, invalid-pixel ratio | Lens smudge, overexposure, flying pixels, frozen frames |
| Ultrasonic / ToF | Range validity, cross-talk | Spurious short readings, multipath |
| Motor current / temperature | Current vs commanded torque, thermal trend | Stall, overload, bearing wear |
| Battery | Voltage under load, state of charge slope | Voltage sag, cell imbalance |
| GNSS (outdoor AMRs) | HDOP, satellite count, jump size | Multipath jumps, spoofing-like offsets |

### Streaming Constraints

Sensor-stream anomaly detection differs from offline analysis in several ways:

- **Latency budget:** the detector must finish within a fraction of the sensor period. For a 10 Hz LiDAR, the period is 100 ms, so detector cost should be far lower than that on the target compute [Inference: exact budget depends on the compute platform and the rest of the pipeline].
- **Single pass, bounded memory:** use recursive estimators and fixed-size windows.
- **Non-stationarity:** payload, floor surface, temperature, and tire wear change the "normal" distribution over time (concept drift).
- **Asynchronous, multi-rate data:** sensors run at different rates and with different latencies, so timestamps must be validated and aligned before cross-sensor comparison.
- **Class imbalance and label scarcity:** faults are rare and expensive to collect, so fault injection and simulation are commonly used for validation.
- **Asymmetric costs:** a missed fault can cause a collision, while a false alarm reduces fleet throughput. Alarm policies encode this trade-off.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 235" width="100%" role="img">
<title>Sensor Stream Anomaly Detection Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="235" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Sensor Stream Anomaly Detection Pipeline (svg_diagram)</text>
<rect x="20" y="70" width="150" height="90" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="95" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">1. Acquire</text>
<text x="95" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">timestamp, sync,</text>
<text x="95" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">buffer</text>
<rect x="200" y="70" width="150" height="90" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="275" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">2. Validate</text>
<text x="275" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">range, rate, stuck,</text>
<text x="275" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">timeout</text>
<rect x="380" y="70" width="150" height="90" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="455" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">3. Detect</text>
<text x="455" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">statistical, residual,</text>
<text x="455" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">ML scoring</text>
<rect x="560" y="70" width="150" height="90" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="635" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">4. Aggregate</text>
<text x="635" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">k-of-n, hysteresis,</text>
<text x="635" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">severity</text>
<rect x="740" y="70" width="150" height="90" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<text x="815" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">5. Respond</text>
<text x="815" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">degrade, stop,</text>
<text x="815" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">diagnostics</text>
<line x1="170" y1="115" x2="198" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="350" y1="115" x2="378" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="530" y1="115" x2="558" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<line x1="710" y1="115" x2="738" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
<rect x="200" y="185" width="530" height="34" rx="8" fill="#fff4e0" stroke="#c98a1b" stroke-width="2" stroke-dasharray="6,4" />
<text x="465" y="207" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Drift adaptation and threshold recalibration (healthy data only)</text>
<line x1="455" y1="185" x2="455" y2="162" stroke="#555555" stroke-width="2" marker-end="url(#arr)" />
</svg>

```mermaid
flowchart TD
    S["Raw sensor stream"] --> V["Validity checks: timestamp, range, rate, stuck"]
    V -->|"fail"| F1["Flag channel invalid"]
    V -->|"pass"| R["Residual and statistical detectors"]
    R --> ML["Multivariate ML detector"]
    F1 --> A["Alarm aggregator: k-of-n, hysteresis"]
    R --> A
    ML --> A
    A -->|"none"| N["Nominal mode"]
    A -->|"warning"| D["Degraded mode: slow down, reweight fusion"]
    A -->|"critical"| P["Protective stop, notify fleet manager"]
```

### Layer 1: Deterministic Health Checks

These checks are cheap, interpretable, and catch a large share of hardware and driver faults. Run them first, and use their results to gate the more expensive detectors.

- **Timestamp and heartbeat:** message age, monotonic timestamps, gaps, duplicates, and out-of-order stamps.
- **Range / plausibility:** values within physical limits (e.g., a wheel speed cannot exceed the motor's rated maximum).
- **Rate of change:** $|x_k - x_{k-1}| / \Delta t \le r_{max}$.
- **Stuck-at:** the range of the last $N$ samples is below a resolution-based epsilon.
- **Non-finite values:** NaN or Inf in fields where they are not part of the sensor convention.
- **Contextual caution:** an encoder legitimately reads a constant while stationary, and LiDAR `inf` ranges legitimately mean "no return" under ROS conventions. Stuck-at and invalid-ratio checks must therefore consider robot state and sensor semantics.

**Example**

The monitor below combines range, rate, stuck-at, timeout, and an adaptive z-score check. It updates statistics and the rate reference only from healthy samples, so a single spike does not poison the baseline or cause the next good sample to be flagged.

```python
import math
from collections import deque
from dataclasses import dataclass
from enum import Enum, auto


class Fault(Enum):
    OK = auto()
    NON_FINITE = auto()
    OUT_OF_RANGE = auto()
    RATE_EXCEEDED = auto()
    STUCK = auto()
    STATISTICAL = auto()
    TIMEOUT = auto()


@dataclass
class ChannelConfig:
    min_val: float
    max_val: float
    max_rate: float            # units per second
    stuck_window: int = 50
    stuck_eps: float = 1e-9
    timeout_s: float = 0.5
    alpha: float = 0.01        # exponential forgetting factor
    z_thresh: float = 4.0
    warmup: int = 100


class ChannelMonitor:
    def __init__(self, cfg: ChannelConfig):
        self.cfg = cfg
        self.mean, self.var, self.n = 0.0, 0.0, 0
        self.last_rx_t = None
        self.good_t, self.good_x = None, None
        self.window = deque(maxlen=cfg.stuck_window)

    def check_timeout(self, now: float) -> Fault:
        if self.last_rx_t is None:
            return Fault.OK
        return Fault.TIMEOUT if now - self.last_rx_t > self.cfg.timeout_s else Fault.OK

    def update(self, t: float, x: float) -> Fault:
        c = self.cfg
        self.last_rx_t = t
        if not math.isfinite(x):
            return Fault.NON_FINITE
        self.window.append(x)

        fault = Fault.OK
        if x < c.min_val or x > c.max_val:
            fault = Fault.OUT_OF_RANGE
        elif self.good_t is not None and t > self.good_t:
            if abs(x - self.good_x) / (t - self.good_t) > c.max_rate:
                fault = Fault.RATE_EXCEEDED

        if (fault is Fault.OK and len(self.window) == c.stuck_window
                and max(self.window) - min(self.window) < c.stuck_eps):
            fault = Fault.STUCK

        if fault is Fault.OK and self.n >= c.warmup:
            std = math.sqrt(self.var)
            if std > 1e-12 and abs(x - self.mean) / std > c.z_thresh:
                fault = Fault.STATISTICAL

        if fault is Fault.OK:
            self._update_stats(x)
            self.good_t, self.good_x = t, x
        return fault

    def _update_stats(self, x: float) -> None:
        if self.n == 0:
            self.mean, self.var = x, 0.0
        else:
            a, d = self.cfg.alpha, x - self.mean
            self.mean += a * d
            self.var = (1.0 - a) * (self.var + a * d * d)   # exponentially weighted variance
        self.n += 1


if __name__ == "__main__":
    cfg = ChannelConfig(min_val=0.0, max_val=12.0, max_rate=20.0,
                        stuck_window=5, warmup=5, alpha=0.1)
    mon = ChannelMonitor(cfg)
    samples = [(0.00, 2.00), (0.05, 2.01), (0.10, 1.99), (0.15, 2.02), (0.20, 2.00),
               (0.25, 2.01), (0.30, 9.50), (0.35, 2.00), (0.40, 13.0), (0.45, float("nan")),
               (0.50, 2.00), (0.55, 2.00), (0.60, 2.00), (0.65, 2.00), (0.70, 2.00)]
    for t, x in samples:
        print(f"t={t:.2f}  x={x:6.2f}  {mon.update(t, x).name}")
```

**Output**

```text
t=0.00  x=  2.00  OK
t=0.05  x=  2.01  OK
t=0.10  x=  1.99  OK
t=0.15  x=  2.02  OK
t=0.20  x=  2.00  OK
t=0.25  x=  2.01  OK
t=0.30  x=  9.50  RATE_EXCEEDED
t=0.35  x=  2.00  OK
t=0.40  x= 13.00  OUT_OF_RANGE
t=0.45  x=   nan  NON_FINITE
t=0.50  x=  2.00  OK
t=0.55  x=  2.00  OK
t=0.60  x=  2.00  OK
t=0.65  x=  2.00  OK
t=0.70  x=  2.00  STUCK
```

The stuck flag appears only when the five-sample window is fully constant, which is why the earlier repeated `2.00` readings pass.

### Layer 2: Statistical Change Detection

Statistical detectors model the healthy signal (or its residual) as a stochastic process and test for deviations.

**Z-score** flags a sample that lies many standard deviations from the running mean:

$$z_k = \frac{x_k - \hat{\mu}_k}{\hat{\sigma}_k}$$

Running estimates can be maintained with Welford's algorithm (numerically stable) or an exponentially weighted variant for non-stationary data.

**Hampel filter / MAD** is robust to outliers because it uses the median and the median absolute deviation ($MAD$) within a sliding window. A sample is an outlier when

$$|x_k - \tilde{x}| > t \cdot 1.4826 \cdot MAD$$

where $\tilde{x}$ is the window median and the constant $1.4826$ makes $MAD$ consistent with the standard deviation for Gaussian data. A common starting value is $t = 3$.

**EWMA control chart** smooths the signal to expose small persistent shifts:

$$z_k = \lambda x_k + (1-\lambda) z_{k-1}, \quad 0 < \lambda \le 1$$

Control limits are

$$\mu_0 \pm L\sigma\sqrt{\frac{\lambda}{2-\lambda}\left[1-(1-\lambda)^{2k}\right]}$$

Small $\lambda$ increases sensitivity to slow drift and reduces sensitivity to spikes.

**CUSUM** accumulates deviations from a target $\mu_0$ and is well suited to detecting **bias steps** with minimal delay:

$$S_k^{+} = \max\left(0,\; S_{k-1}^{+} + (x_k - \mu_0) - \kappa\right), \qquad S_k^{-} = \max\left(0,\; S_{k-1}^{-} - (x_k - \mu_0) - \kappa\right)$$

An alarm is raised when $S_k^{+} > h$ or $S_k^{-} > h$. The slack $\kappa$ (often about half the shift to detect) and threshold $h$ trade detection delay against false alarms.

**Example**

```python
class TwoSidedCusum:
    def __init__(self, mu0: float, kappa: float, h: float):
        self.mu0, self.kappa, self.h = mu0, kappa, h
        self.sp = self.sn = 0.0

    def update(self, x: float) -> bool:
        d = x - self.mu0
        self.sp = max(0.0, self.sp + d - self.kappa)
        self.sn = max(0.0, self.sn - d - self.kappa)
        return self.sp > self.h or self.sn > self.h
```

Apply CUSUM to **residuals** (measurement minus model prediction) rather than raw signals whenever a model exists, because the residual has a stable zero-mean baseline even while the robot moves.

### Layer 3: Model-Based Residuals and Cross-Sensor Consistency

Robots carry redundant information about their own motion. A **residual** is the difference between a measurement and a prediction, and healthy operation yields small, statistically well-behaved residuals.

**Kalman filter innovation test.** A Kalman filter is a recursive Bayesian estimator that predicts the state and corrects it with each measurement $z_k$. Its **innovation** is

$$\nu_k = z_k - H\hat{x}_{k|k-1}, \qquad S_k = H P_{k|k-1} H^{\top} + R$$

where $S_k$ is the innovation covariance. If the filter model is correct and the sensor healthy, the **Normalized Innovation Squared (NIS)**

$$\epsilon_k = \nu_k^{\top} S_k^{-1} \nu_k \;\sim\; \chi^2_m$$

is chi-square distributed with $m$ degrees of freedom (the measurement dimension). Compare $\epsilon_k$ to a chi-square quantile. Summing over a window of $N$ steps gives a more sensitive test, since $\sum_{k=j-N+1}^{j} \epsilon_k \sim \chi^2_{Nm}$.

This behavior assumes correct noise covariances $R$ and $Q$ and near-linear dynamics. Mis-tuned covariances cause systematic false alarms or missed detections, so validate on healthy logs first.

**Example**

```python
import numpy as np
from scipy.stats import chi2


def nis_gate(nu: np.ndarray, S: np.ndarray, alpha: float = 0.01):
    """nu: (m,1) innovation, S: (m,m) innovation covariance."""
    m = nu.shape[0]
    eps = float((nu.T @ np.linalg.solve(S, nu)).item())
    thr = float(chi2.ppf(1.0 - alpha, df=m))
    return eps, thr, eps > thr


S = np.diag([0.04, 0.04])
for nu in (np.array([[0.3], [-0.2]]), np.array([[0.9], [0.5]])):
    eps, thr, bad = nis_gate(nu, S, alpha=0.01)
    print(f"eps={eps:.2f} threshold={thr:.2f} anomaly={bad}")
```

**Output**

```text
eps=3.25 threshold=9.21 anomaly=False
eps=26.50 threshold=9.21 anomaly=True
```

**Cross-sensor consistency (analytical redundancy).** Compare independent estimates of the same physical quantity:

- **Yaw rate:** differential-drive odometry gives $\omega_{odom} = (v_r - v_l)/b$, where $b$ is the wheel track. Compare it with the gyro's $\omega_{gyro}$ using $r_k = \omega_{odom} - \omega_{gyro}$.
- **Translation:** wheel-odometry displacement vs LiDAR scan-matching displacement.
- **Speed:** commanded velocity vs measured wheel velocity vs motor current.

The **pattern** of residuals across sensors isolates the culprit:

| Wheel–gyro residual | Wheel–LiDAR residual | Gyro–LiDAR residual | Likely cause |
| --- | --- | --- | --- |
| Large | Large | Small | Wheel slip or encoder fault |
| Large | Small | Large | Gyro fault |
| Small | Large | Large | LiDAR matching fault (e.g., featureless corridor) |

This is a heuristic **isolation** table, and real deployments need thresholds tuned per platform and accounting for sensor latency alignment.

### Layer 4: Multivariate and Classical ML Detectors

Many faults are visible only in the **relationships** between channels (e.g., commanded torque vs current vs wheel speed). Multivariate detectors model those relationships.

**Mahalanobis distance** measures deviation accounting for correlation:

$$d^2(x) = (x-\mu)^{\top}\Sigma^{-1}(x-\mu)$$

Under a Gaussian assumption with $p$ features, $d^2 \sim \chi^2_p$.

**PCA monitoring.** Project the healthy feature vector onto the top-$k$ principal components $P$ and monitor two statistics:

$$Q = \left\|(I - PP^{\top})(x-\mu)\right\|^2 \quad\text{(squared prediction error)}, \qquad T^2 = (x-\mu)^{\top} P\Lambda^{-1}P^{\top}(x-\mu)$$

$Q$ detects broken correlations (a new failure mode), and $T^2$ detects abnormal magnitude within the known subspace.

**Isolation Forest** isolates anomalies with random axis-aligned splits, and anomalies need fewer splits on average. The original score is

$$s(x,n) = 2^{-\frac{E[h(x)]}{c(n)}}, \qquad c(n) = 2H(n-1) - \frac{2(n-1)}{n}, \qquad H(i)\approx \ln(i) + 0.5772$$

where $h(x)$ is the path length of $x$ in a tree and $n$ the subsample size. Scores near 1 indicate anomalies. Note that scikit-learn's `score_samples` returns the **negative** of this score, so lower values are more anomalous.

**Other options**

| Method | Labels needed | Streaming friendliness | Notes |
| --- | --- | --- | --- |
| One-Class SVM | Healthy only | Retrain periodically | Sensitive to kernel and `nu` settings |
| Local Outlier Factor | Healthy only | Novelty mode for scoring new data | Memory grows with stored data |
| Half-Space Trees | None | Native streaming | Available in the River library (API may vary by version) |
| Robust Random Cut Forest | None | Native streaming | Handles shifting distributions; `rrcf` Python package |
| Gaussian / GMM density | Healthy only | Cheap to evaluate | Assumes a tractable density |

**Feature engineering for windows.** Detect on **windowed features** rather than raw samples: mean, standard deviation, min, max, mean absolute first difference, percentile spread, and spectral band energy (via FFT). Vibration and noise-floor faults are especially visible in spectral features.

**Example**

```python
import numpy as np
from sklearn.ensemble import IsolationForest
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler


def window_features(x: np.ndarray, w: int = 50, step: int = 10) -> np.ndarray:
    feats = []
    for i in range(0, len(x) - w + 1, step):
        seg = x[i:i + w]
        d = np.diff(seg)
        feats.append([
            seg.mean(), seg.std(), seg.min(), seg.max(),
            np.abs(d).mean(), np.abs(d).max(),
            np.percentile(seg, 90) - np.percentile(seg, 10),
        ])
    return np.asarray(feats)


def fit_detector(healthy_signal: np.ndarray, val_signal: np.ndarray, fp_quantile: float = 0.995):
    Xtr = window_features(healthy_signal)
    Xval = window_features(val_signal)                # healthy validation data
    model = make_pipeline(StandardScaler(),
                          IsolationForest(n_estimators=200, random_state=0))
    model.fit(Xtr)
    val_scores = -model.score_samples(Xval)           # higher = more anomalous
    thr = np.quantile(val_scores, fp_quantile)
    return model, thr


def is_anomalous(model, thr, window: np.ndarray) -> bool:
    X = window_features(window, w=len(window), step=len(window))
    return bool((-model.score_samples(X))[0] > thr)
```

Setting the threshold from a high quantile of **healthy validation** scores directly bounds the expected false-alarm rate on healthy data, provided the deployment distribution matches validation.

### Layer 5: Deep Learning Detectors

Deep models capture nonlinear, temporal, and cross-channel structure. Three paradigms dominate:

1. **Reconstruction-based:** train an autoencoder (AE) or variational autoencoder (VAE) on healthy windows. The anomaly score is reconstruction error $\frac{1}{CL}\|x - \hat{x}\|^2$ for $C$ channels and window length $L$.
2. **Forecasting-based:** an LSTM, GRU, or Temporal Convolutional Network (TCN) predicts the next samples, and the score is the prediction error. This exploits temporal dynamics and works well for control-coupled signals.
3. **One-class / representation-based:** Deep SVDD and contrastive methods learn a compact embedding of healthy data, and the score is distance from the embedding center.

Transformer-based multivariate detectors (e.g., Anomaly Transformer, TranAD, USAD-style two-decoder autoencoders) exist for time series. Their benefit over a well-tuned convolutional AE varies by dataset [Inference: gains are dataset-dependent and often modest on low-dimensional robot signals], and they cost more compute on embedded hardware.

**Example**

A 1D convolutional autoencoder for multichannel windows. The window length must be a multiple of 8, since the encoder downsamples by 2 three times.

```python
import numpy as np
import torch
import torch.nn as nn
from torch.utils.data import DataLoader, TensorDataset


class ConvAE(nn.Module):
    def __init__(self, channels: int, latent: int = 16):
        super().__init__()
        self.enc = nn.Sequential(
            nn.Conv1d(channels, 32, 5, stride=2, padding=2), nn.ReLU(),
            nn.Conv1d(32, 64, 5, stride=2, padding=2), nn.ReLU(),
            nn.Conv1d(64, latent, 5, stride=2, padding=2), nn.ReLU(),
        )
        self.dec = nn.Sequential(
            nn.ConvTranspose1d(latent, 64, 4, stride=2, padding=1), nn.ReLU(),
            nn.ConvTranspose1d(64, 32, 4, stride=2, padding=1), nn.ReLU(),
            nn.ConvTranspose1d(32, channels, 4, stride=2, padding=1),
        )

    def forward(self, x):                       # x: (B, C, L)
        return self.dec(self.enc(x))


def train_ae(model, windows: np.ndarray, epochs: int = 30, lr: float = 1e-3, bs: int = 128):
    # windows: (N, C, L), already normalized with healthy-data statistics
    ds = TensorDataset(torch.tensor(windows, dtype=torch.float32))
    dl = DataLoader(ds, batch_size=bs, shuffle=True)
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    model.train()
    for _ in range(epochs):
        for (x,) in dl:
            loss = torch.mean((model(x) - x) ** 2)
            opt.zero_grad()
            loss.backward()
            opt.step()
    return model


@torch.no_grad()
def anomaly_scores(model, windows: np.ndarray) -> np.ndarray:
    model.eval()
    x = torch.tensor(windows, dtype=torch.float32)
    return torch.mean((model(x) - x) ** 2, dim=(1, 2)).numpy()

# Threshold from healthy validation scores, e.g.:
# thr = np.percentile(anomaly_scores(model, val_windows), 99.5)
```

**Perception-specific anomalies.** Perception sensors benefit from sensor-specific health metrics that feed the detectors above:

- **LiDAR:** fraction of invalid returns, fraction at max range, per-beam dropout rate, points per scan, intensity histogram shift, and range-image autoencoder error.
- **Depth camera:** invalid-pixel ratio, flying-pixel ratio near edges, and temporal frame-difference (a frozen-frame detector).
- **RGB camera:** exposure and sharpness statistics, or feature-space Mahalanobis distance from a pretrained backbone for out-of-distribution scenes.

A simple sharpness monitor for lens contamination or defocus:

```python
import cv2

def sharpness(gray_frame) -> float:
    """Variance of the Laplacian; drops when the image blurs or the lens is obstructed."""
    return float(cv2.Laplacian(gray_frame, cv2.CV_64F).var())
```

Feed this scalar into the Layer 2 detectors (EWMA or CUSUM) with a baseline learned per camera and per lighting condition, since absolute values depend heavily on the scene.

### Thresholding and Alarm Management

A detector emits a **score**, and a policy converts scores to actions.

**Threshold selection**

- **Quantile of healthy scores:** simple and interpretable, since the $q$-quantile bounds the healthy false-alarm rate.
- **Statistical thresholds:** chi-square quantiles for NIS or Mahalanobis, and $\mu \pm L\sigma$ for control charts.
- **Extreme Value Theory (Peaks-Over-Threshold):** fit a Generalized Pareto Distribution to score exceedances over a high threshold $u$, and set the alarm level for a target risk $q$ as

$$z_q \approx u + \frac{\hat\sigma}{\hat\gamma}\left(\left(\frac{q\,n}{N_u}\right)^{-\hat\gamma} - 1\right)$$

where $n$ is the number of observations, $N_u$ the number of exceedances, and $\hat\sigma,\hat\gamma$ the fitted scale and shape. This lets you choose thresholds without assuming a Gaussian score distribution.

- **Dynamic thresholds:** adapt the threshold to operating mode (e.g., higher noise while driving than while stationary).

**Alarm aggregation**

- **k-of-n debouncing:** raise an alarm only when $k$ of the last $n$ decisions are positive. This suppresses isolated false positives at the cost of added latency [Inference: 3-of-5 is a common starting point, so tune per sensor rate and risk].
- **Hysteresis:** use a higher threshold to enter the alarm state than to leave it, preventing chattering.
- **Severity levels:** map score bands to OK, WARN, ERROR, and STALE-style states.
- **Sensor-level to system-level fusion:** combine per-sensor alarms with redundancy logic (e.g., one of two LiDARs failed means degraded, while both failed means stop).

### Concept Drift and Adaptation

"Normal" changes over time on real AMRs:

- **Legitimate drift:** wheel radius shrinks with tire wear (odometry scale drift), IMU bias varies with temperature, LiDAR intensity changes with dust, and payload alters dynamics.
- **Fault drift:** a slowly degrading bearing or a contaminated lens also looks like drift.

**Distinguishing them.** Legitimate drift is typically slow, bounded, and correlated with known covariates (temperature, mileage), while faults often exceed rate bounds or break cross-sensor consistency. Explicit covariate modeling (e.g., bias as a function of temperature) turns legitimate drift into a predictable component.

**Adaptation techniques**

- Exponentially weighted statistics (as in the monitor above) with a small forgetting factor.
- Sliding-window recalibration on data verified as healthy.
- Drift detectors such as ADWIN or Page-Hinkley to trigger retraining.
- Periodic scheduled recalibration (e.g., gyro bias estimation while stationary at charging docks).

**Contamination risk.** Adapting on unverified data lets the detector "learn" a fault as normal. Gate all adaptation with the validity and alarm state so that only samples judged healthy update baselines.

### Response Policies

| Severity | Trigger example | Typical response |
| --- | --- | --- |
| Info | Single filtered outlier | Log, count for trend analysis |
| Warning | Sustained residual elevation, moderate invalid ratio | Reduce speed, increase safety margins, inflate sensor covariance in fusion |
| Degraded | One redundant sensor failed | Switch to fallback localization, restrict to safe zones, request maintenance |
| Critical | Loss of sole sensor for a safety-relevant function, inconsistent pose | Controlled stop, notify fleet manager |

Good response design follows these principles:

- **Covariance inflation over hard exclusion:** when a sensor looks suspect, increase its measurement noise $R$ in the fusion filter so it is downweighted rather than instantly discarded.
- **Fail-operational where possible, fail-safe where necessary.**
- **Log context:** when raising an alarm, store the window of raw data, detector scores, robot pose, and mode for offline diagnosis.
- **Human-readable diagnostics:** publish structured health messages so operators and fleet tools can act.

### ROS 2 Integration

ROS 2 provides the `diagnostic_msgs` package with `DiagnosticStatus` (levels OK, WARN, ERROR, STALE) and `DiagnosticArray`, conventionally published on `/diagnostics`. The node below monitors a `LaserScan` topic for rate, staleness, and invalid-return ratio. Message field and constant details can vary slightly across ROS 2 distributions.

**Example**

```python
import numpy as np
import rclpy
from rclpy.node import Node
from rclpy.qos import qos_profile_sensor_data
from sensor_msgs.msg import LaserScan
from diagnostic_msgs.msg import DiagnosticArray, DiagnosticStatus, KeyValue


class LidarHealth(Node):
    def __init__(self):
        super().__init__("lidar_health")
        self.declare_parameter("expected_rate_hz", 10.0)
        self.declare_parameter("max_invalid_ratio", 0.5)
        self.declare_parameter("hardware_id", "front_lidar")
        self.expected = self.get_parameter("expected_rate_hz").value
        self.max_invalid = self.get_parameter("max_invalid_ratio").value
        self.hardware_id = self.get_parameter("hardware_id").value

        self.last_rx = None
        self.rate_ema = None
        self.invalid_ratio = 0.0

        self.create_subscription(LaserScan, "scan", self.on_scan, qos_profile_sensor_data)
        self.pub = self.create_publisher(DiagnosticArray, "/diagnostics", 10)
        self.create_timer(0.5, self.on_timer)

    def on_scan(self, msg: LaserScan):
        now = self.get_clock().now()
        if self.last_rx is not None:
            dt = (now - self.last_rx).nanoseconds * 1e-9
            if dt > 0.0:
                inst = 1.0 / dt
                self.rate_ema = inst if self.rate_ema is None else 0.9 * self.rate_ema + 0.1 * inst
        self.last_rx = now

        r = np.asarray(msg.ranges, dtype=np.float32)
        if r.size == 0:
            self.invalid_ratio = 1.0
            return
        valid = np.isfinite(r) & (r >= msg.range_min) & (r <= msg.range_max)
        self.invalid_ratio = 1.0 - float(valid.mean())

    def on_timer(self):
        st = DiagnosticStatus()
        st.name = "lidar_health"
        st.hardware_id = self.hardware_id
        now = self.get_clock().now()

        if self.last_rx is None:
            st.level = DiagnosticStatus.STALE
            st.message = "no scans received"
        else:
            age = (now - self.last_rx).nanoseconds * 1e-9
            if age > 3.0 / self.expected:
                st.level = DiagnosticStatus.ERROR
                st.message = f"stale: {age:.2f} s since last scan"
            elif self.rate_ema is not None and self.rate_ema < 0.8 * self.expected:
                st.level = DiagnosticStatus.WARN
                st.message = f"low scan rate: {self.rate_ema:.1f} Hz"
            elif self.invalid_ratio > self.max_invalid:
                st.level = DiagnosticStatus.WARN
                st.message = f"high invalid-return ratio: {self.invalid_ratio:.2f}"
            else:
                st.level = DiagnosticStatus.OK
                st.message = "nominal"

        rate = self.rate_ema if self.rate_ema is not None else 0.0
        st.values = [
            KeyValue(key="rate_hz", value=f"{rate:.2f}"),
            KeyValue(key="invalid_ratio", value=f"{self.invalid_ratio:.3f}"),
        ]
        arr = DiagnosticArray()
        arr.header.stamp = now.to_msg()
        arr.status = [st]
        self.pub.publish(arr)


def main():
    rclpy.init()
    node = LidarHealth()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

A high invalid ratio is a **contextual** signal. Under ROS conventions, `inf` often means "no return", which is normal in open spaces, so calibrate `max_invalid_ratio` per environment or make it a function of the robot's zone.

### Fault Injection and Evaluation

**Synthetic fault injection.** Because real faults are scarce, validate detectors by injecting parametrized faults into healthy logs, then confirm behavior on recorded real faults where available.

```python
import numpy as np


def inject_fault(x, kind, start, length, rng, **kw):
    y = np.array(x, dtype=float, copy=True)
    s, e = start, start + length
    if kind == "bias":
        y[s:e] += kw.get("offset", 1.0)
    elif kind == "drift":
        y[s:e] += np.linspace(0.0, kw.get("offset", 1.0), e - s)
    elif kind == "stuck":
        y[s:e] = y[s - 1]
    elif kind == "noise":
        y[s:e] += rng.normal(0.0, kw.get("sigma", 0.5), e - s)
    elif kind == "spike":
        idx = rng.choice(np.arange(s, e), size=kw.get("n", 3), replace=False)
        y[idx] += kw.get("mag", 5.0)
    elif kind == "dropout":
        y[s:e] = np.nan
    else:
        raise ValueError(kind)
    return y
```

**Metrics.** Point-wise precision, recall, and F1 are easy to compute but misleading for streams:

- **Event-level recall:** the fraction of fault events with at least one alarm during the event.
- **Detection delay:** time from fault onset to first alarm.
- **False alarms per hour:** the operationally meaningful cost measure, since it translates directly to stops or interventions.
- **Precision-Recall AUC** is preferable to ROC AUC under extreme class imbalance.
- **Avoid the "point-adjust" shortcut** (counting a whole event as detected if any point is flagged and then scoring pointwise). It is known to inflate scores and can make even random scorers look strong.

```python
import numpy as np


def segments(mask):
    m = np.asarray(mask, dtype=bool).astype(np.int8)
    d = np.diff(np.concatenate(([0], m, [0])))
    return list(zip(np.where(d == 1)[0], np.where(d == -1)[0]))


def event_metrics(alarm, truth, fs):
    alarm = np.asarray(alarm, dtype=bool)
    truth = np.asarray(truth, dtype=bool)
    events = segments(truth)
    detected, delays = 0, []
    for s, e in events:
        hit = np.where(alarm[s:e])[0]
        if hit.size:
            detected += 1
            delays.append(hit[0] / fs)
    false_alarms = sum(1 for s, e in segments(alarm) if not truth[s:e].any())
    hours = len(alarm) / fs / 3600.0
    return {
        "event_recall": detected / max(len(events), 1),
        "mean_delay_s": float(np.mean(delays)) if delays else None,
        "false_alarms_per_hour": false_alarms / hours if hours > 0 else float("nan"),
    }
```

**Validation practice**

- Split by **time and by robot/site**, not randomly, to avoid leakage from autocorrelated samples.
- Test across operating modes (stationary, cruising, turning, docking) and environmental conditions.
- Replay recorded logs (e.g., ROS 2 bag files) through the same code path used on the robot.
- Measure **runtime and memory** on the target hardware, since results on a workstation may not transfer.

### Common Pitfalls

- **Training on contaminated data:** unlabeled "healthy" logs often contain undetected faults, so screen training data with Layer 1 checks and manual review.
- **Ignoring operating mode:** one global threshold across stationary and moving states either misses faults or floods with false alarms.
- **Timestamp misalignment:** cross-sensor residuals become large simply because of latency mismatch, so compensate for sensor and transport delays.
- **Over-reliance on reconstruction error:** an autoencoder that generalizes too well reconstructs anomalies, so limit capacity, and test with injected faults.
- **Alarm fatigue:** unactionable warnings get ignored, so tie every alarm to a defined response.
- **Silent failure of the detector itself:** monitor the detector's own heartbeat and input freshness.
- **Single-point evaluation:** report event-level recall, delay, and false alarms per hour together.

### Key Points

- Layer detection: deterministic checks, statistical and model-based residual tests, then multivariate and learned models.
- Residuals from filters and cross-sensor redundancy convert physics into powerful, interpretable detectors, and NIS follows a chi-square distribution under correct modeling.
- CUSUM excels at bias steps, EWMA at slow drift, Hampel at spikes, and PCA or autoencoders at broken correlations.
- Thresholds derived from healthy validation data, EVT, or chi-square quantiles directly control false-alarm rates.
- Aggregation (k-of-n, hysteresis, severity) and graded responses convert scores into safe robot behavior.
- Adapt to drift only with data confirmed healthy, and separate legitimate drift from faults using covariates and rate bounds.
- Evaluate with fault injection, event-level metrics, and false alarms per hour, and avoid point-adjust inflation.

### Conclusion

Anomaly detection in sensor streams gives an AMR awareness of the quality of its own data. A well-designed system uses cheap deterministic guards to catch hardware and driver failures, physics-based residuals to expose inconsistencies between sensors, and learned models for subtle multivariate patterns. Careful thresholding, drift management, and graded response policies determine whether these detectors improve uptime and safety or merely generate noise. Behavior of specific detectors varies with hardware, environment, and tuning, so validation on representative recorded and fault-injected data is essential before deployment.

### Related Topics

- Sensor fusion and Kalman/particle filtering (extended, unscented, and error-state formulations)
- Sensor calibration and online bias estimation (IMU, wheel odometry, LiDAR-camera extrinsics)
- Fault detection, isolation, and recovery (FDIR) architectures
- Out-of-distribution detection for camera and LiDAR perception networks
- Uncertainty estimation in neural networks (ensembles, Monte Carlo dropout, conformal prediction)
- Streaming ML and concept drift detection (ADWIN, Page-Hinkley)
- Functional safety for mobile robots (ISO 13849, IEC 61508, ISO 3691-4)
- Predictive maintenance from motor current and vibration data
- ROS 2 diagnostics tooling and fleet-level health monitoring
- Simulation-based fault injection and robustness testing
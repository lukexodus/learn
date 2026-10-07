## Anomaly Detection and Self-Diagnosis in Tooling


### Overview and Definitions

**Anomaly detection** answers "is the end-effector behaving differently from its healthy baseline?". **Self-diagnosis** answers "what is wrong, where, and how severe is it?". **Prognostics** answers "how long until it matters?". Together they form condition monitoring and fault management for grippers, spindles, welding torches, screwdrivers, dispensers, and tool changers.

| Term | Meaning in end-effector context |
| --- | --- |
| Anomaly | Observation deviating from the learned or specified healthy behavior; not necessarily a fault |
| Fault | Abnormal condition of a component (worn finger pad, leaking suction cup, loose collet) |
| Failure | Loss of the ability to perform the required function (part dropped, weld rejected) |
| Fault detection | Binary decision: nominal vs. abnormal |
| Fault isolation | Locating which component or subsystem is responsible |
| Fault identification | Estimating the type and magnitude of the fault |
| Diagnosis | Detection + isolation + identification |
| Prognosis / RUL | Estimating remaining useful life of a degrading component |
| Self-diagnosis | Diagnosis performed by the tool itself (on-board electronics, embedded firmware, or edge controller) without external instrumentation |
| Sensor validation | Verifying that the diagnostic sensors themselves are trustworthy |

**Key Points**

- End-effectors are the most failure-prone element of a robot cell because they physically contact the process, parts, and environment.
- Most end-effector faults appear first as subtle shifts in signals the tool already measures: motor current, pressure, vacuum level, force/torque, position, temperature, and cycle time.
- Detection should be conditioned on context (part type, grasp pose, payload, tool state), because a "normal" signal for one part can be anomalous for another.
- Detection tells you something changed; diagnosis needs fault-specific features, models, or labeled signatures.
- Behavior of any detector depends on sensor quality, sampling rate, operating-regime coverage in training data, and process variation; thresholds must be validated per installation.

### Pipeline Architecture

(svg_diagram) of the end-to-end pipeline:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 910 230" width="100%" role="img" aria-label="Anomaly detection and self-diagnosis pipeline">
<text x="455" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Anomaly Detection and Self-Diagnosis Pipeline (svg_diagram)</text>
<g font-family="sans-serif" font-size="13" fill="currentColor" stroke="currentColor" stroke-width="1.5">
<rect x="20" y="60" width="150" height="80" rx="8" fill="none" />
<rect x="200" y="60" width="150" height="80" rx="8" fill="none" />
<rect x="380" y="60" width="150" height="80" rx="8" fill="none" />
<rect x="560" y="60" width="150" height="80" rx="8" fill="none" />
<rect x="740" y="60" width="150" height="80" rx="8" fill="none" />
</g>
<g font-family="sans-serif" font-size="13" fill="currentColor" text-anchor="middle">
<text x="95" y="95" font-weight="bold">1. Sensing</text>
<text x="95" y="115">current, force, P, T</text>
<text x="275" y="95" font-weight="bold">2. Features</text>
<text x="275" y="115">windows, cycle events</text>
<text x="455" y="95" font-weight="bold">3. Detection</text>
<text x="455" y="115">SPC, residual, ML</text>
<text x="635" y="95" font-weight="bold">4. Diagnosis</text>
<text x="635" y="115">isolate + identify</text>
<text x="815" y="95" font-weight="bold">5. Action</text>
<text x="815" y="115">alert, derate, stop</text>
<text x="455" y="195" font-size="12">Context (part ID, pose, payload, tool state) conditions steps 2 to 4</text>
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none" marker-end="url(#arr)">
<line x1="170" y1="100" x2="198" y2="100" />
<line x1="350" y1="100" x2="378" y2="100" />
<line x1="530" y1="100" x2="558" y2="100" />
<line x1="710" y1="100" x2="738" y2="100" />
</g>
<g stroke="currentColor" stroke-width="1" stroke-dasharray="4 3" fill="none">
<line x1="275" y1="175" x2="275" y2="140" />
<line x1="455" y1="175" x2="455" y2="140" />
<line x1="635" y1="175" x2="635" y2="140" />
</g>
</svg>

```mermaid
flowchart TD
    S[Raw signals: current, pressure, force/torque, vibration, temperature, position] --> V{Sensor validation}
    V -- sensor fault --> SF[Flag sensor fault, use redundancy or degrade gracefully]
    V -- signals plausible --> F[Event-synchronous feature extraction]
    F --> C[Context lookup: part ID, grasp pose, payload, tool state]
    C --> D{Anomaly detector}
    D -- nominal --> U[Update baseline with forgetting factor, log health index]
    D -- anomalous --> I[Fault isolation and identification]
    I --> R{Severity and confidence}
    R -- low --> W[Warning and maintenance ticket]
    R -- medium --> DR[Derate speed or force, schedule tool change]
    R -- high --> ST[Safe stop, notify operator, quarantine part]
    U --> P[Prognostics: RUL estimate]
    W --> P
    DR --> P
```

### Failure Modes by End-Effector Type

| End-effector | Typical faults | Primary observable signals |
| --- | --- | --- |
| Parallel / angular gripper (electric) | Finger pad wear, jaw backlash, gear wear, lead-screw friction increase, encoder drift, contamination | Motor current vs. position, closing time, grip force plateau, position repeatability, temperature |
| Pneumatic gripper | Seal leak, sticking piston, slow valve, low supply pressure, cushioning misadjustment | Chamber pressure curves, stroke time from end-position sensors, air consumption |
| Vacuum gripper / suction cup | Cup wear or tear, filter clogging, ejector degradation, hose leak, porous or contaminated part | Vacuum pump-down time, hold level, leak rate, release time, flow |
| Soft / inflatable gripper | Membrane leak, fatigue crack, pressure-volume hysteresis change | Pressure-volume curve, inflation time, pressure hold decay |
| Magnetic gripper | Residual magnetization, air-gap contamination, coil degradation | Coil current, holding-force proxy, release delay |
| Spindle / cutting tool | Tool wear, chipping, breakage, bearing wear, chatter, unbalance | Spindle current/power, vibration spectrum, acoustic emission, cutting force |
| Welding torch | Contact-tip wear, spatter buildup, wire-feed slip, gas-flow loss | Arc voltage/current signature, wire-feed motor current, gas flow |
| Screwdriving / nutrunner | Cross-threading, stripped thread, worn bit, wrong fastener, missing fastener | Torque-angle curve, final torque, angle to seating, cycle time |
| Dispensing / gluing head | Nozzle clog, air in line, pump wear, viscosity drift | Line pressure, flow rate, bead profile, pump motor current |
| Automatic tool changer | Locking-mechanism wear, misalignment, air supply fault, debris on mating faces, signal-contact corrosion | Lock/unlock time, lock sensor state, air pressure, couple/decouple force |
| Tactile / force-torque sensing end-effector | Offset drift, zero shift, cable fatigue, saturation, noise growth | Baseline offset in free air, noise floor, cross-axis coupling |

### Signals and Sensors

**Signal inventory**

| Signal | Source | Typical sampling | Diagnostic value |
| --- | --- | --- | --- |
| Motor current / torque estimate | Drive or gripper controller | 1 to 20 kHz internal, 100 Hz to 1 kHz logged | Friction, load, jamming, wear; often free (no added sensor) |
| Position / velocity | Encoder, hall sensors | 1 kHz or higher | Backlash, stroke time, repeatability |
| Force/torque | Wrist F/T sensor, finger load cells | 500 Hz to 8 kHz | Grip force, slip, collision, process force |
| Pressure | Pneumatic and hydraulic transducers | 100 Hz to 1 kHz | Leaks, valve dynamics, vacuum level |
| Flow | Flow sensor / mass flow | 10 to 100 Hz | Leak, clog |
| Vibration | MEMS / piezo accelerometer | 5 to 50 kHz | Bearings, chatter, unbalance |
| Acoustic emission | Piezo AE sensor | 100 kHz to 1 MHz | Tool wear, micro-cracks, impact |
| Temperature | Thermistor, thermocouple, IR | 1 to 10 Hz | Overheating, friction growth, coil degradation |
| Tactile array | Capacitive, piezoresistive, optical | 100 Hz to 1 kHz | Contact pattern, slip, object identity |
| Camera | Inspection or in-hand | 30 to 120 fps | Pad wear, contamination, part presence |

Sampling rates are typical ranges, not requirements; choose them from the highest fault frequency of interest (Nyquist: $f_s > 2 f_{max}$, with practical margin of 2.5 to 5 times).

**Key Points**

- Prefer signals the tool already produces (current, position, pressure) as a first tier; add dedicated sensors only where fault observability requires it.
- Synchronize signal windows to the process event (grasp start, valve open, thread engage) rather than slicing by fixed time; event-synchronous windows make cycles comparable.
- Log the context variables (part ID, recipe, payload, tool serial, ambient temperature) with every cycle; without them, normal variation looks like anomaly.

### Sensor Validation (Diagnosing the Diagnostician)

A diagnostic system must separate process faults from sensor faults. Common sensor fault classes and checks:

| Sensor fault | Signature | Check |
| --- | --- | --- |
| Stuck-at | Zero variance over a window | Variance below noise floor while the process is active |
| Offset / bias drift | Free-air baseline shifts | Periodic zeroing check in a known unloaded pose |
| Gain error | Response to known reference is scaled | Reference load or calibration cycle |
| Noise increase | Spectral floor rises | Compare high-frequency band power to baseline |
| Dropout / saturation | Flat clipped values, NaN | Range and rate-of-change plausibility checks |
| Cross-sensor inconsistency | Redundant sensors disagree | Analytical redundancy (e.g., current vs. force vs. position-derived force) |

```python
import numpy as np

def plausibility_checks(x, lo, hi, max_rate, fs, min_var=1e-8):
    """Return a dict of boolean sensor-health flags for one window."""
    x = np.asarray(x, dtype=float)
    return {
        "nan": bool(np.isnan(x).any()),
        "out_of_range": bool(((x < lo) | (x > hi)).any()),
        "rate_violation": bool((np.abs(np.diff(x)) * fs > max_rate).any()),
        "stuck": bool(np.var(x) < min_var),
        "saturated": bool(np.mean((x <= lo) | (x >= hi)) > 0.05),
    }
```

### Feature Engineering

**Time-domain features** (per window or per cycle): mean, RMS, peak, peak-to-peak, standard deviation, skewness, kurtosis, crest factor $CF = x_{peak}/x_{RMS}$, slope, area under curve, zero-crossing rate.

**Frequency-domain features**: band power in selected bands, spectral centroid, dominant frequency, harmonics of rotational frequency, bearing defect frequencies (BPFO, BPFI, BSF, FTF), spectral kurtosis.

**Time-frequency features**: short-time Fourier transform, wavelet packet energies, envelope spectrum (Hilbert transform) for impulsive faults.

**Cycle-shape features** (for repetitive end-effector motions): time to reach threshold, plateau level, overshoot, settling time, hysteresis loop area, dynamic time warping (DTW) distance to a reference curve, functional PCA coefficients.

**Residual features**: difference between measurement and model prediction.

```python
import numpy as np
from scipy import signal, stats

def window_features(x, fs):
    x = np.asarray(x, dtype=float)
    rms = np.sqrt(np.mean(x**2))
    f, pxx = signal.welch(x, fs=fs, nperseg=min(1024, len(x)))
    pxx_sum = pxx.sum() + 1e-12
    return {
        "mean": x.mean(),
        "std": x.std(ddof=1),
        "rms": rms,
        "peak": np.max(np.abs(x)),
        "crest": np.max(np.abs(x)) / (rms + 1e-12),
        "skew": stats.skew(x),
        "kurt": stats.kurtosis(x),
        "centroid": float((f * pxx).sum() / pxx_sum),
        "hf_ratio": float(pxx[f > 0.25 * fs / 2].sum() / pxx_sum),
    }
```

### Detection Methods

#### Rule and Threshold-Based Checks

Fixed limits derived from specifications: maximum current, minimum vacuum level, maximum stroke time. These are simple, deterministic, and certifiable, but they are blind to gradual drift inside the limits and require manual tuning per product.

#### Statistical Process Control

For a feature with healthy mean $\mu_0$ and standard deviation $\sigma_0$:

$$z_t = \frac{x_t - \mu_0}{\sigma_0}$$

**Shewhart chart**: alarm if $|z_t| > 3$. Fast for large shifts, slow for small ones.

**EWMA** (small persistent shifts):

$$w_t = \lambda x_t + (1-\lambda) w_{t-1}, \quad w_0 = \mu_0$$



$$\text{limits: } \mu_0 \pm L\,\sigma_0 \sqrt{\frac{\lambda}{2-\lambda}\left[1-(1-\lambda)^{2t}\right]}$$

Typical choices are $\lambda \in [0.05, 0.25]$ and $L \approx 2.7$ to $3$ [Inference: depends on the desired in-control average run length].

**CUSUM** (fast detection of a shift of known size, in standardized units):

$$C_t^{+} = \max\left(0,\; C_{t-1}^{+} + z_t - k\right), \quad C_t^{-} = \max\left(0,\; C_{t-1}^{-} - z_t - k\right)$$

Alarm when $C_t^{\pm} > h$. The reference value $k$ is usually half the shift to detect (e.g., $k = 0.5$ for a 1 sigma shift), and $h \approx 4$ to $5$ is a common starting point.

```python
import numpy as np

class EwmaCusum:
    """Streaming EWMA + two-sided CUSUM on one scalar health feature."""
    def __init__(self, mu0, sigma0, lam=0.2, L=3.0, k=0.5, h=5.0):
        self.mu0, self.sigma0 = mu0, sigma0
        self.lam, self.L, self.k, self.h = lam, L, k, h
        self.w = mu0
        self.cp = 0.0
        self.cn = 0.0
        self.n = 0

    def update(self, x):
        self.n += 1
        lam = self.lam
        self.w = lam * x + (1 - lam) * self.w
        sig_w = self.sigma0 * np.sqrt(lam / (2 - lam) * (1 - (1 - lam) ** (2 * self.n)))
        ewma_alarm = abs(self.w - self.mu0) > self.L * sig_w

        z = (x - self.mu0) / self.sigma0
        self.cp = max(0.0, self.cp + z - self.k)
        self.cn = max(0.0, self.cn - z - self.k)
        cusum_alarm = max(self.cp, self.cn) > self.h

        return {"ewma": self.w, "ewma_alarm": bool(ewma_alarm),
                "cusum_pos": self.cp, "cusum_neg": self.cn,
                "cusum_alarm": bool(cusum_alarm)}

# Usage: feature = vacuum pump-down time (ms) per cycle
# det = EwmaCusum(mu0=180.0, sigma0=6.0)
# for t_seal in stream: status = det.update(t_seal)
```

#### Multivariate Statistics

When several features move together, univariate charts miss correlated deviations. The **Mahalanobis distance** accounts for covariance:

$$D^2(x) = (x-\mu)^\top \Sigma^{-1} (x-\mu)$$

For $p$ Gaussian features, $D^2$ follows a chi-square distribution with $p$ degrees of freedom, which provides a principled threshold [assumes approximate normality, which should be checked].

**PCA monitoring** splits deviation into two statistics. With $k$ retained principal components, scores $t_i$, and eigenvalues $\lambda_i$:

$$T^2 = \sum_{i=1}^{k} \frac{t_i^2}{\lambda_i}, \qquad \mathrm{SPE} = \lVert x - \hat{x} \rVert^2$$

$T^2$ flags abnormal variation inside the healthy subspace (e.g., an extreme but familiar grip force). SPE flags a break in correlation structure (e.g., current and position no longer move together), which often indicates a new fault mode.

```python
import numpy as np
from sklearn.decomposition import PCA
from sklearn.preprocessing import StandardScaler

class PcaMonitor:
    def __init__(self, var_ratio=0.95, q=0.99):
        self.scaler = StandardScaler()
        self.pca = PCA(n_components=var_ratio)
        self.q = q

    def fit(self, X_healthy):
        Z = self.scaler.fit_transform(X_healthy)
        T = self.pca.fit_transform(Z)
        self.t2_lim = np.quantile(self._t2(T), self.q)
        self.spe_lim = np.quantile(self._spe(Z, T), self.q)
        return self

    def _t2(self, T):
        return np.sum(T**2 / self.pca.explained_variance_, axis=1)

    def _spe(self, Z, T):
        Zh = self.pca.inverse_transform(T)
        return np.sum((Z - Zh) ** 2, axis=1)

    def score(self, X):
        Z = self.scaler.transform(X)
        T = self.pca.transform(Z)
        t2, spe = self._t2(T), self._spe(Z, T)
        return t2, spe, (t2 > self.t2_lim) | (spe > self.spe_lim)
```

#### Model-Based Residual Methods

Build a physics or identified model of the healthy end-effector, predict an output, and monitor the residual:

$$r(t) = y(t) - \hat{y}(t; \theta_0)$$

Under healthy operation $r(t)$ is approximately zero-mean noise; a fault produces a structured deviation. Variants include:

- **Parameter estimation**: continuously identify parameters (friction coefficient, stiffness, motor constant) and monitor drift against nominal.
- **Observers**: Luenberger or Kalman observers whose innovation sequence is monitored; the innovation of a healthy Kalman filter is white with known covariance.
- **Parity-space methods**: build redundancy relations over a window of inputs and outputs, $r = V (y - H u)$, with $V$ chosen to null the healthy dynamics.
- **Residual banks**: multiple observers each sensitive to a different fault, enabling isolation by which residuals trip (a fault signature matrix).

Example: gripper finger drive, healthy model of motor current as a function of grip force, velocity, and a constant offset.

```python
import numpy as np

def fit_current_model(F, v, i):
    """Healthy model: i = a*F + b*v + c*sign(v) + d. Fit by least squares."""
    A = np.column_stack([F, v, np.sign(v), np.ones_like(F)])
    theta, *_ = np.linalg.lstsq(A, i, rcond=None)
    resid = i - A @ theta
    return theta, resid.std(ddof=A.shape[1])

def residual_rms(theta, F, v, i, win=50):
    A = np.column_stack([F, v, np.sign(v), np.ones_like(F)])
    r = i - A @ theta
    k = np.ones(win) / win
    return np.sqrt(np.convolve(r**2, k, mode="valid"))

# Alarm when residual RMS exceeds, e.g., healthy mean + 4 * healthy std.
# Rising Coulomb term c from periodic re-fitting suggests friction growth (wear, contamination).
```

#### Unsupervised Machine Learning

Used when failures are rare and labeled fault data is scarce, which is the common situation.

| Method | Idea | Strengths | Caveats |
| --- | --- | --- | --- |
| Isolation Forest | Anomalies are isolated by fewer random splits | Fast, handles mixed scales, little tuning | Axis-aligned splits, weaker for subtle correlation breaks |
| One-class SVM | Boundary around healthy data in kernel space | Compact decision boundary | Sensitive to kernel and $\nu$; scales poorly to large data |
| Local Outlier Factor | Density ratio vs. neighbors | Handles multi-modal normal regimes | Needs stored training set; slower inference |
| Gaussian mixture model | Likelihood under mixture of healthy regimes | Natural for multiple operating modes | Needs choosing component count |
| Autoencoder | Reconstruction error as anomaly score | Learns nonlinear structure; works on raw windows | Can reconstruct anomalies too well if over-capacity |
| Variational autoencoder | Probabilistic latent model | Likelihood-style scores | More tuning |
| LSTM / TCN forecaster | Prediction error of next samples | Captures temporal dynamics | Needs enough healthy sequences |
| Transformer / contrastive models | Representation learning on windows | Strong on multivariate signals | Data and compute hungry [Unverified for small industrial datasets] |

Isolation Forest scoring (Liu et al.):

$$s(x,n) = 2^{-\frac{E[h(x)]}{c(n)}}, \qquad c(n) = 2H(n-1) - \frac{2(n-1)}{n}$$

where $h(x)$ is the path length to isolate $x$, $n$ the subsample size, and $H(i)$ the harmonic number (approximately $\ln i + 0.5772$).

```python
import numpy as np
from sklearn.ensemble import IsolationForest
from sklearn.preprocessing import StandardScaler
from sklearn.pipeline import make_pipeline

def train_iforest(X_healthy, contamination=0.005, seed=0):
    model = make_pipeline(
        StandardScaler(),
        IsolationForest(n_estimators=300, max_samples="auto",
                        contamination=contamination, random_state=seed),
    )
    model.fit(X_healthy)
    return model

def anomaly_score(model, X):
    # score_samples: higher = more normal; negate so higher = more anomalous
    return -model.score_samples(X)

# Calibrate the alarm threshold on held-out healthy cycles:
# thr = np.quantile(anomaly_score(model, X_val_healthy), 0.995)
```

Autoencoder with reconstruction-error scoring:

$$e(x) = \lVert x - g(f(x)) \rVert_2^2$$

```python
import numpy as np
import torch
import torch.nn as nn

class WindowAE(nn.Module):
    def __init__(self, d_in, d_lat=8):
        super().__init__()
        self.enc = nn.Sequential(nn.Linear(d_in, 64), nn.ReLU(),
                                 nn.Linear(64, 32), nn.ReLU(),
                                 nn.Linear(32, d_lat))
        self.dec = nn.Sequential(nn.Linear(d_lat, 32), nn.ReLU(),
                                 nn.Linear(32, 64), nn.ReLU(),
                                 nn.Linear(64, d_in))
    def forward(self, x):
        return self.dec(self.enc(x))

def train_ae(X_train, epochs=60, lr=1e-3, device="cpu"):
    X = torch.tensor(X_train, dtype=torch.float32, device=device)
    model = WindowAE(X.shape[1]).to(device)
    opt = torch.optim.Adam(model.parameters(), lr=lr, weight_decay=1e-5)
    loss_fn = nn.MSELoss()
    for _ in range(epochs):
        perm = torch.randperm(X.shape[0], device=device)
        for i in range(0, X.shape[0], 128):
            xb = X[perm[i:i + 128]]
            opt.zero_grad()
            loss = loss_fn(model(xb), xb)
            loss.backward()
            opt.step()
    return model

@torch.no_grad()
def recon_error(model, X, device="cpu"):
    model.eval()
    X = torch.tensor(X, dtype=torch.float32, device=device)
    return ((model(X) - X) ** 2).mean(dim=1).cpu().numpy()

# Threshold: np.quantile(recon_error(model, X_val_healthy), 0.995)
# Per-channel error contributions give a first explanation of which signal deviated.
```

#### Sequence and Change-Point Methods

- **Hidden Markov models**: model the grasp cycle as phases (approach, close, hold, release); log-likelihood drop or abnormal phase durations signal anomalies.
- **Dynamic time warping**: compare each cycle curve with a reference after elastic alignment; DTW distance is a robust shape score for torque-angle and pressure curves.
- **Change-point detection**: Page-Hinkley, Bayesian online change-point detection, and ADWIN detect when the statistics of a health feature shift, useful for drift and for triggering baseline re-learning.

#### Supervised Fault Classification

When labeled fault data exists (from seeded-fault experiments, accelerated wear tests, or maintenance records), classifiers (random forest, gradient boosting, 1D-CNN, small transformer) map features to fault classes. Practical points:

- Seeded-fault data may not transfer to real wear; domain mismatch is common.
- Use class-weighted losses or resampling for imbalance.
- Always include an "unknown / novel" outcome by combining the classifier with an unsupervised detector, so unseen faults are not forced into a known class.
- Simulation and digital-twin-generated faults can augment data, but sim-to-real gaps should be measured [Unverified until validated on the target tool].

#### Physics-Informed and Hybrid Approaches

Combine a first-principles model (e.g., pneumatic chamber dynamics, motor-gear-finger dynamics) with learned correction terms. The physical model gives interpretable residuals and stable behavior outside the training distribution; the learned component absorbs unmodeled effects. Parameter drift in the physical model gives directly interpretable diagnostics (leak area, friction coefficient, stiffness).

### Worked Example: Vacuum Gripper Self-Diagnosis

A vacuum end-effector with a pressure sensor logs gauge pressure (kPa, more negative means stronger vacuum) each pick cycle. The diagnostic extracts four cycle features and applies rule-based isolation on top of statistical detection.

```python
import numpy as np
from dataclasses import dataclass

@dataclass
class VacuumFeatures:
    t_seal_ms: float        # time from valve-on to reaching seal threshold
    p_hold_kpa: float       # median vacuum level during hold
    leak_kpa_per_s: float   # slope of vacuum decay during hold (positive = decaying)
    t_release_ms: float     # time from valve-off to return near ambient

def extract_vacuum_features(t, p, t_on, t_off, p_seal=-60.0, p_amb=-5.0):
    t, p = np.asarray(t, float), np.asarray(p, float)
    on = (t >= t_on) & (t < t_off)
    t_h, p_h = t[on], p[on]
    reached = np.where(p_h <= p_seal)[0]
    if reached.size == 0:
        return VacuumFeatures(np.nan, float(np.median(p_h)), np.nan, np.nan)
    s = reached[0]
    t_seal = (t_h[s] - t_on) * 1e3
    hold_t, hold_p = t_h[s:], p_h[s:]
    slope = np.polyfit(hold_t, hold_p, 1)[0] if hold_t.size > 5 else np.nan
    off = t >= t_off
    rel = np.where(p[off] >= p_amb)[0]
    t_rel = (t[off][rel[0]] - t_off) * 1e3 if rel.size else np.nan
    return VacuumFeatures(t_seal, float(np.median(hold_p)), float(slope), float(t_rel))

def diagnose_vacuum(f, base):
    """base: dict of healthy medians and spreads for the current part/cup recipe."""
    if np.isnan(f.t_seal_ms):
        return ("NO_SEAL", "Missed pick, part absent, severe leak, or supply failure")
    if f.leak_kpa_per_s > base["leak_hi"]:
        return ("HOLD_LEAK", "Worn or torn cup, porous or contaminated part, loose fitting")
    if f.t_seal_ms > base["t_seal_med"] + 4 * base["t_seal_sd"]:
        return ("SLOW_PUMPDOWN", "Clogged filter, degraded ejector or pump, supply pressure low, minor leak")
    if f.p_hold_kpa > base["p_hold_med"] + 4 * base["p_hold_sd"]:
        return ("WEAK_VACUUM", "Ejector or pump degradation, large cup-part gap")
    if f.t_release_ms > base["t_rel_med"] + 4 * base["t_rel_sd"]:
        return ("SLOW_RELEASE", "Blow-off valve fault, restricted exhaust, sticky part")
    return ("OK", "")
```

**Output** (illustrative):

```text
cycle 1042  features: t_seal=182 ms  p_hold=-72.1 kPa  leak=0.4 kPa/s  t_rel=95 ms   -> OK
cycle 1861  features: t_seal=241 ms  p_hold=-70.8 kPa  leak=0.5 kPa/s  t_rel=97 ms   -> SLOW_PUMPDOWN
cycle 1862  features: t_seal=244 ms  p_hold=-70.2 kPa  leak=0.6 kPa/s  t_rel=96 ms   -> SLOW_PUMPDOWN
cycle 2310  features: t_seal=190 ms  p_hold=-65.0 kPa  leak=6.8 kPa/s  t_rel=99 ms   -> HOLD_LEAK
```

The numbers are illustrative; real baselines must be estimated per cup type, part material, and supply pressure, and detection thresholds validated on the actual cell.

### Worked Example: Torque-Angle Curve Diagnosis for Screwdriving

A nutrunner produces a torque-vs-angle curve per fastening. Typical features: torque at seating, angle from snug to final torque, final torque, peak torque during run-down, and DTW distance to a reference curve.

| Observed pattern | Likely cause |
| --- | --- |
| Final torque reached with unusually small angle | Missing washer, bottoming out, wrong (short) fastener |
| Large angle, low final torque | Stripped thread, fastener not seating |
| Elevated run-down torque with oscillation | Cross-threading, debris, damaged thread |
| Slow rise in run-down friction across many cycles | Bit wear, thread-lubricant variation |
| No torque rise | Missing fastener or screw not engaged |

These pattern-to-cause mappings are common heuristics; confirm against the specific joint design and fastening strategy.

### Fault Isolation and Diagnostic Reasoning

**Fault signature matrix**: tabulate which residuals or features respond to which faults, then match the observed pattern of alarms.

| Fault \ Indicator | Motor current high | Closing time long | Grip force low | Position repeatability poor | Temperature high |
| --- | --- | --- | --- | --- | --- |
| Finger pad wear |  |  | X |  |  |
| Drive friction increase | X | X |  |  | X |
| Lead-screw backlash |  |  |  | X |  |
| Contamination in guide | X | X |  | X |  |
| Encoder drift |  |  |  | X |  |

**Methods**

- **Rule-based / expert systems**: transparent, auditable, quick to deploy; brittle with novel faults.
- **Fault trees and FMEA-linked logic**: connect observed symptoms to failure modes already enumerated in FMEA or FMECA. Linking detector outputs to FMEA rows gives maintenance staff recognizable actions.
- **Bayesian networks**: probabilistic reasoning over symptoms and causes, handling uncertainty and missing indicators:

$$P(F_j \mid E) \propto P(E \mid F_j)\,P(F_j)$$

- **Case-based reasoning**: retrieve similar past events and their resolutions.
- **Explainable ML**: SHAP values, per-feature z-scores, or per-channel reconstruction errors to tell the operator which signals drove an alarm.

**Key Points**

- Report a ranked list of hypotheses with confidence, not a single hard label, when evidence is ambiguous.
- Include a recommended check ("inspect cup lip", "run free-air zeroing") with each diagnosis; this makes the output actionable.

### Handling Operating Context and Drift

The largest source of false alarms in practice is legitimate variation: product changes, payload variation, temperature, supply pressure, tool wear between planned changes.

- **Context-conditioned baselines**: maintain separate baselines per recipe, part ID, or grasp class; or include context variables as model inputs.
- **Regime detection**: cluster or classify operating modes first, then monitor each mode with its own detector.
- **Normalization**: compensate known covariates (e.g., temperature compensation of friction-related current).
- **Adaptive baselines**: update baseline statistics with exponential forgetting, with a guard so that degradation is not absorbed as "new normal":

$$\mu_{t} = (1-\alpha)\mu_{t-1} + \alpha x_t \quad \text{only if the cycle was classified nominal and health index is above a floor}$$

- **Drift detection**: Page-Hinkley or ADWIN on health features; distinguish slow wear (monotonic trend) from step changes (tool change, recalibration, collision).
- **Reset events**: tie baseline resets to maintenance events (finger pad replaced, cup changed) from the maintenance record.

### Health Indices and Prognostics

A **health index** (HI) compresses many features into a scalar that is monotonic with degradation, for example a normalized Mahalanobis distance, a weighted feature combination, or the first principal component of trending features. Good HI features score high on monotonicity, trendability, and prognosability.

**Remaining useful life (RUL)** estimation approaches:

| Approach | Description |
| --- | --- |
| Threshold extrapolation | Fit a linear or exponential trend to HI, extrapolate to the failure threshold |
| Wiener / gamma process | Stochastic degradation models with drift; closed-form first-passage time |
| Particle / Kalman filtering | Track degradation state and parameters recursively, propagate forward |
| Similarity-based | Match the current HI trajectory against run-to-failure histories |
| Deep sequence models | LSTM, TCN, transformers regress RUL from feature sequences |

For a Wiener degradation process $X(t) = \mu t + \sigma B(t)$ with failure threshold $D$, the first-passage time is inverse Gaussian with:

$$E[T] = \frac{D}{\mu}, \qquad \text{shape} = \frac{D^2}{\sigma^2}$$

Usage patterns: schedule finger-pad, cup, or filter replacement at a RUL quantile (for example, the 10th percentile of the RUL distribution) rather than the mean, to bound the risk of in-process failure. Run-to-failure data for end-effectors is scarce; accelerated life testing and fleet-level data pooling are common workarounds [Unverified for any specific tool without testing].

For cutting tools, classical wear models such as Taylor's tool-life equation provide a prior:

$$v\,T^{n} = C$$

with cutting speed $v$, tool life $T$, and empirical constants $n$ and $C$ depending on tool and workpiece materials.

### Evaluation Metrics

| Metric | Definition | Why it matters |
| --- | --- | --- |
| Precision | $TP/(TP+FP)$ | Operator trust; each false alarm costs attention |
| Recall (detection rate) | $TP/(TP+FN)$ | Missed faults cost scrap or downtime |
| F1 / F-beta | Harmonic mean, with $\beta$ weighting recall | Single-number comparison under imbalance |
| False alarm rate | $FP/(FP+TN)$ per cycle or per hour | Must be translated to alarms per shift |
| Detection delay | Time or cycles from fault onset to alarm | Critical for drop prevention |
| ARL$_0$ / ARL$_1$ | Average run length in control / after shift | Standard for EWMA and CUSUM design |
| AUROC / AUPRC | Threshold-free ranking quality | AUPRC preferred under heavy imbalance |
| Isolation accuracy | Correct fault class among detected | Diagnosis quality |
| RUL error | Mean absolute error, coverage of prediction intervals | Prognostic quality |

**Evaluation practices**

- Split data by time or by tool serial, not randomly by cycle, to avoid leakage from near-duplicate adjacent cycles.
- Hold out entire tools or production batches to estimate generalization.
- Set thresholds on healthy validation data from a target false-alarm budget (for example, at most one false alarm per week per cell), then measure detection delay on seeded or historical faults.
- Use cost-sensitive threshold selection: choose the threshold minimizing $C_{FN}\cdot FN + C_{FP}\cdot FP$ using real costs of a dropped part, a stopped line, and an unnecessary inspection.

### Deployment Architecture

**Compute placement**

| Tier | Typical role | Latency scale | Example tasks |
| --- | --- | --- | --- |
| In-tool microcontroller | Hard real-time checks | microseconds to ms | Overcurrent, vacuum-loss trip, stall detection |
| Robot controller / PLC | Cycle-level diagnostics | ms to tens of ms | Feature extraction, EWMA/CUSUM, rule diagnosis |
| Edge industrial PC | Windowed ML inference | tens of ms to seconds | Autoencoder, Isolation Forest, DTW, FFT analysis |
| Plant / cloud | Fleet analytics, retraining, prognostics | seconds to days | Cross-tool comparison, RUL models, drift monitoring |

**Integration**

- Expose health outputs through the cell's standard interfaces (for example OPC UA information models, fieldbus process data, or MQTT topics) with timestamps, tool serial, and context IDs.
- Use a consistent schema so detectors are automation-friendly and programmatically parseable:

```json
{
  "tool_id": "VG-0217",
  "cycle_id": 118342,
  "timestamp": "2026-10-05T08:14:22.481Z",
  "context": {"part_id": "P-4411", "recipe": "R12", "supply_kpa": 600},
  "features": {"t_seal_ms": 241.0, "p_hold_kpa": -70.8, "leak_kpa_per_s": 0.5, "t_release_ms": 97.0},
  "scores": {"iforest": 0.61, "spe": 3.2, "ewma_z": 3.4},
  "state": "DEGRADED",
  "diagnosis": [{"code": "SLOW_PUMPDOWN", "confidence": 0.72}],
  "rul_cycles": {"p10": 4200, "p50": 9100},
  "recommended_action": "Inspect vacuum filter and cup lip at next planned stop"
}
```

- Model deployment: export to ONNX or an embedded runtime, quantize where accuracy allows, version models together with the feature code and baseline files, and log model version with every alarm for traceability.
- Handle timing: assure timestamp alignment across sensors (hardware triggers or synchronized clocks), deal with jitter, and define behavior on missing data.

### Health State Management

Define explicit health states with hysteresis to prevent chattering:

| State | Condition | Typical response |
| --- | --- | --- |
| HEALTHY | Scores within limits | Normal operation, log |
| WATCH | Trend drift or intermittent exceedance | Increase monitoring, notify maintenance |
| DEGRADED | Persistent exceedance or low RUL | Derate speed or force, plan replacement |
| FAULT | Hard fault or imminent failure | Stop cycle, safe state, quarantine parts |
| SENSOR_FAULT | Sensor validation failed | Switch to redundant channel or conservative mode |

Use $n$-of-$m$ voting (for example, 3 alarms in the last 5 cycles) before escalating, and require a sustained return to nominal before demoting a state.

### Safety and Standards Context

Anomaly detection supports reliability and maintenance, but it is not automatically a safety function. Relevant references:

| Standard | Relevance |
| --- | --- |
| ISO 13374 (series) | Condition monitoring and diagnostics: data processing, communication, and presentation |
| ISO 17359 | General guidelines for condition monitoring and diagnostics of machines |
| ISO 13379-1 | Data interpretation and diagnostics techniques |
| ISO 13381-1 | Prognostics guidelines |
| ISO 13849-1 / IEC 62061 | Safety-related control systems; diagnostic coverage (DC) of safety functions |
| IEC 61508 | Functional safety of electrical, electronic, and programmable systems |
| ISO 10218-1/-2, ISO/TS 15066 | Industrial and collaborative robot safety, including end-effector hazards such as grip force and part release |

**Key Points**

- A learned detector with no fixed, verifiable behavior should not replace a certified safety function (for example, gripping-force limiting or loss-of-vacuum protection in a collaborative application); it should complement it.
- For collaborative operation, grip-force and pinch hazards are assessed against the application's risk assessment; diagnostics can raise assurance but do not replace the assessment.
- Document diagnostic coverage, false alarm and missed detection behavior, and fail-safe state for each monitored function. Verify applicability of the listed standards and their current editions for your jurisdiction and application.

### Implementation Workflow

1. **Failure analysis**: run FMEA on the end-effector; list failure modes, effects, and detectability.
2. **Observability study**: map each failure mode to measurable signals; identify gaps needing new sensors.
3. **Data collection**: record healthy baselines across recipes, temperatures, and supply conditions; run seeded-fault and accelerated wear experiments where feasible.
4. **Feature and detector design**: begin with SPC and residuals on interpretable features; add ML where correlation structure or waveform shape demands it.
5. **Threshold calibration**: set from healthy validation data and an explicit false-alarm budget.
6. **Shadow mode**: run the detector alongside production without acting; compare alarms with operator observations and maintenance records.
7. **Gradual authority**: move from advisory alerts to derating to automatic stop only as evidence accumulates.
8. **Maintenance feedback loop**: record confirmed faults and replacements; use them to refine labels, baselines, and RUL models.
9. **Monitoring the monitor**: track detector alarm rates, score distributions, and sensor health to catch drift in the diagnostic system itself.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Single global baseline across products | Constant false alarms or masked faults | Context-conditioned baselines |
| Training on contaminated "healthy" data | Detector learns faults as normal | Curate baselines, review with maintenance logs |
| Random train/test splits across cycles | Over-optimistic metrics | Split by time, tool, and batch |
| Ignoring sensor faults | Sensor failures diagnosed as tool faults | Plausibility checks and redundancy |
| Adaptive baselines without guards | Slow degradation absorbed as normal | Update only on nominal cycles, tie to maintenance resets |
| Overly complex models on small data | Poor generalization, no explainability | Start simple, justify complexity by measured gains |
| Alert fatigue | Operators ignore alarms | Severity levels, voting, alarm budgets |
| Fixed-length windows misaligned with the cycle | Noisy, non-comparable features | Event-synchronous windowing |
| Treating anomaly as fault | Unnecessary stops | Distinguish novelty from degradation using context and persistence |

### Conclusion

Effective anomaly detection and self-diagnosis in tooling is a layered system: validated sensing, event-synchronous features, context-aware detection (statistical, residual-based, and learned), structured fault isolation tied to known failure modes, and prognostics that turn trends into maintenance decisions. Begin with physics-grounded features and simple control charts, escalate to multivariate and learned methods where the data justify them, and keep the whole chain explainable, calibrated to a false-alarm budget, and subordinate to certified safety functions. All numerical thresholds and example values here are starting points, and behavior will vary with the specific tool, sensors, process, and operating environment.

**Related Topics**

- Condition-based and predictive maintenance scheduling for end-effectors
- Digital twins of grippers and tools for fault simulation and residual generation
- Grasp success prediction and slip detection from tactile and force signals
- Tool wear estimation in machining end-effectors (cutting force, acoustic emission)
- Fault-tolerant control and graceful degradation of gripping
- Concept drift handling and continual learning for industrial detectors
- Explainable AI (SHAP, attention analysis) for maintenance decision support
- Federated and fleet-level learning across multiple robot cells
- Uncertainty quantification and conformal prediction for alarm calibration
- Functional safety integration and diagnostic coverage for end-effector subsystems
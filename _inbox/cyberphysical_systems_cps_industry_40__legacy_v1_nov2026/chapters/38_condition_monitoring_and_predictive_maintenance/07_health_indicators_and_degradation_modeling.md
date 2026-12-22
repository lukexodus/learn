## Health Indicators and Degradation Modeling


### Introduction and Scope

In a Cyber-Physical System (CPS), physical assets such as bearings, motors, pumps, cutting tools, robots, and batteries are instrumented with sensors, connected through industrial networks, and mirrored by computational models. Condition monitoring turns raw sensor streams into decisions. Two constructs sit at the center of that transformation:

- **Health Indicator (HI):** a scalar (or low-dimensional) quantity derived from sensor data that summarizes how far an asset has progressed from healthy operation toward failure.
- **Degradation model:** a mathematical description of how an HI (or the underlying damage state) evolves over time, used to forecast when it will cross a failure threshold and to quantify the uncertainty of that forecast.

Together they provide the foundation for Prognostics and Health Management (PHM), whose main output is the **Remaining Useful Life (RUL)**: the time from the present until the asset can no longer perform its function.

**Key Points**

- An HI compresses high-dimensional, noisy, operating-condition-dependent signals into a trend that is monotone, smooth, and comparable across units.
- A degradation model projects the HI forward and returns a probability distribution over RUL, not just a point estimate.
- Quality of the HI limits quality of the prognosis. A poor HI cannot be rescued by a sophisticated model.
- In Industry 4.0 deployments, HI computation typically runs at the edge, while model fitting and fleet-level learning run in fog or cloud tiers, with results fed to the digital twin and maintenance systems.

### Core Terminology

| Term | Definition |
| --- | --- |
| Condition Indicator (CI) / feature | A raw measurable quantity extracted from a signal (e.g., RMS of vibration, kurtosis). Many CIs exist per asset. |
| Health Indicator (HI) | A CI or a fusion of CIs engineered to track degradation monotonically and consistently across units. |
| Degradation / damage state | The latent physical state (crack length, wear depth, capacity fade) that the HI observes indirectly. |
| Failure threshold $w$ | The HI or damage level at which the asset is declared failed or must be removed from service. |
| End of Life (EOL) | The time instant $T$ at which the HI first crosses $w$. |
| Remaining Useful Life (RUL) | $\text{RUL}(t)=T-t$, conditioned on survival and observations up to time $t$. |
| First Predicting Time (FPT) | The instant at which degradation is first detected and prognostics start. |
| Run-to-failure (RTF) data | Complete histories from healthy state to failure; scarce in industry. |
| Censored data | Histories ended by preventive replacement or ongoing operation before failure. |
| State of Health (SoH) | Normalized HI, often scaled from 1 (new) to 0 (failed), e.g., battery capacity ratio. |

### Position in the CPS and Industry 4.0 Architecture

ISO 13374 (condition monitoring and diagnostics of machines, data processing, communication, and presentation) and the MIMOSA OSA-CBM architecture define a layered processing chain. HIs and degradation models occupy the middle and upper layers.

| ISO 13374 / OSA-CBM block | Function | Role of HI and degradation modeling |
| --- | --- | --- |
| Data Acquisition (DA) | Sensor sampling, digitization | Provides raw signals |
| Data Manipulation (DM) | Filtering, feature extraction | Computes CIs |
| State Detection (SD) | Baseline comparison, anomaly detection | Detects FPT, computes deviation-based HI |
| Health Assessment (HA) | Diagnoses fault and severity | HI fusion, health state classification |
| Prognostics Assessment (PA) | Predicts future health and RUL | Degradation model, RUL distribution |
| Advisory Generation (AG) | Maintenance recommendations | Consumes RUL for scheduling decisions |

```mermaid
flowchart LR
    S["Sensors: vibration, current, temperature, acoustic"] --> E["Edge: acquisition and feature extraction"]
    E --> H["HI construction: normalization, fusion, smoothing"]
    H --> D["State detection: anomaly and change point"]
    D --> M["Degradation model: stochastic, filter, ML"]
    M --> R["RUL distribution and confidence"]
    R --> A["Advisory: maintenance scheduling and CMMS"]
    H --> T["Digital twin and dashboards"]
    R --> T
    A --> F["Feedback: work orders and failure labels"]
    F --> M
```

### Taxonomy of Health Indicators

| Category | Description | Examples | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| Physical HI | A single physically interpretable measurement | Flank wear VB of a tool, battery capacity, IGBT on-state voltage, oil particle count | Interpretable, directly tied to failure criterion | Often needs offline or invasive measurement |
| Feature-based (statistical) HI | Signal statistics from sensors | RMS, kurtosis, spectral band energy, envelope amplitude at fault frequency | Cheap, edge-friendly | Non-monotone, sensitive to load and speed |
| Fused (virtual) HI | Multiple features combined into one index | PCA score, Mahalanobis distance, regression output, autoencoder reconstruction error | Robust, captures multivariate drift | Less interpretable, needs baseline data |
| Model-based HI | Residuals or parameters from a physical or twin model | Observer residual, identified stiffness or resistance, parameter drift | Physically grounded, works under varying operation | Requires accurate model |
| Learned (deep) HI | A latent representation trained for trendability | Autoencoder bottleneck, Siamese network embedding, supervised RUL-proxy output | Can model complex patterns | Data-hungry, can overfit to training units |

Examples of commonly used HIs by asset type:

| Asset | Typical measurements | Common HIs |
| --- | --- | --- |
| Rolling bearing | Acceleration at kHz rates | RMS, kurtosis, envelope-spectrum amplitude at BPFO/BPFI, wavelet packet energy |
| Gearbox | Vibration, oil debris | Residual signal energy, FM4, NA4 (gear-specific metrics), debris count |
| Induction motor | Stator currents, temperature | Sideband amplitudes from Motor Current Signature Analysis, insulation resistance |
| Centrifugal pump | Pressure, flow, vibration | Head-flow deviation, cavitation-band energy |
| Cutting tool | Force, acoustic emission, spindle power | Flank wear VB, force-signature features |
| Li-ion battery | Voltage, current, temperature | Capacity fade, internal resistance growth, incremental capacity peak shifts |
| Power electronics (IGBT) | Collector-emitter voltage, thermal resistance | On-state voltage increase, thermal resistance increase |
| Turbofan (simulated) | Multi-sensor gas path | Fused sensor trend, efficiency/flow deviation |

### Signal Sources and Feature Extraction

#### Time-Domain Features

For a signal segment $x_1,\dots,x_N$ with mean $\bar{x}$:

$$x_{rms}=\sqrt{\frac{1}{N}\sum_{i=1}^{N}x_i^2},\qquad \text{Kurtosis}=\frac{\frac{1}{N}\sum_{i=1}^{N}(x_i-\bar{x})^4}{\left(\frac{1}{N}\sum_{i=1}^{N}(x_i-\bar{x})^2\right)^2}$$



$$\text{Crest factor}=\frac{x_{peak}}{x_{rms}},\quad \text{Shape factor}=\frac{x_{rms}}{\frac{1}{N}\sum|x_i|},\quad \text{Impulse factor}=\frac{x_{peak}}{\frac{1}{N}\sum|x_i|}$$

| Feature | Sensitivity | Typical behavior over life |
| --- | --- | --- |
| RMS | Overall energy | Rises slowly, increases sharply late in life |
| Peak, crest factor | Impulsiveness | Rises at fault onset, may fall as damage spreads |
| Kurtosis | Early impulsive faults | Often rises early, then can decrease as the signal becomes broadband (non-monotone) |
| Skewness | Asymmetry | Usually weak for symmetric faults |
| Clearance factor | Incipient spalls | Sensitive but noisy |

#### Frequency-Domain and Envelope Features

For a rolling bearing with $n$ rolling elements, shaft frequency $f_r$, ball diameter $d$, pitch diameter $D$, and contact angle $\phi$, the kinematic defect frequencies are:

$$\text{BPFO}=\frac{n f_r}{2}\left(1-\frac{d}{D}\cos\phi\right),\qquad \text{BPFI}=\frac{n f_r}{2}\left(1+\frac{d}{D}\cos\phi\right)$$



$$\text{BSF}=\frac{D f_r}{2d}\left(1-\left(\frac{d}{D}\cos\phi\right)^2\right),\qquad \text{FTF}=\frac{f_r}{2}\left(1-\frac{d}{D}\cos\phi\right)$$

These assume pure rolling without slip. Real machines show slip, so measured peaks deviate slightly from the formulas. Practical analysis therefore uses a small search window around each nominal frequency.

A standard processing chain is: band-pass filter around a structural resonance → Hilbert envelope → FFT of the envelope → amplitude at fault frequency and harmonics.

#### Electrical Signatures

In Motor Current Signature Analysis, broken rotor bars create sidebands around the supply frequency $f_s$ at

$$f_{sb}=f_s(1\pm 2s)$$

where $s$ is the per-unit slip. The sideband-to-fundamental amplitude ratio (in dB) is a common HI.

#### Time-Frequency Features

Wavelet packet decomposition energies, STFT band energies, and spectral kurtosis (kurtogram) support non-stationary signals such as those from variable-speed machinery.

**Example**

```python
import numpy as np
from scipy import stats, signal

def time_features(x):
    x = np.asarray(x, dtype=float)
    rms = np.sqrt(np.mean(x**2))
    peak = np.max(np.abs(x))
    mean_abs = np.mean(np.abs(x))
    return {
        "mean": x.mean(),
        "std": x.std(ddof=1),
        "rms": rms,
        "peak": peak,
        "crest": peak / rms,
        "kurtosis": stats.kurtosis(x, fisher=False),
        "skewness": stats.skew(x),
        "shape": rms / mean_abs,
        "impulse": peak / mean_abs,
        "clearance": peak / (np.mean(np.sqrt(np.abs(x))) ** 2),
    }

def envelope_spectrum(x, fs, band=(2000.0, 8000.0)):
    """Band-pass -> Hilbert envelope -> FFT. Band must lie below fs/2."""
    sos = signal.butter(4, band, btype="bandpass", fs=fs, output="sos")
    xb = signal.sosfiltfilt(sos, x)
    env = np.abs(signal.hilbert(xb))
    env = env - env.mean()
    spec = np.abs(np.fft.rfft(env * np.hanning(len(env)))) / len(env)
    freqs = np.fft.rfftfreq(len(env), d=1.0 / fs)
    return freqs, spec

def fault_band_amplitude(freqs, spec, f0, half_width=2.0, harmonics=3):
    """Sum of peak amplitudes near f0 and its harmonics (tolerates slip)."""
    total = 0.0
    for h in range(1, harmonics + 1):
        m = (freqs >= h * f0 - half_width) & (freqs <= h * f0 + half_width)
        if m.any():
            total += spec[m].max()
    return total

# Per-snapshot feature vector for a run-to-failure bearing record:
# feats = [time_features(snap) | {"bpfo_amp": fault_band_amplitude(*envelope_spectrum(snap, fs), f0=bpfo)}
#          for snap in snapshots]
```

Behavior depends on sampling rate, filter band selection, and the machine's resonances, so band choices should be validated per asset class.

### Properties and Quality Metrics of a Health Indicator

A candidate HI is evaluated on a set of $M$ run-to-failure histories $h_j(k)$, $k=1,\dots,N_j$. The widely used metrics (following Coble and Hines, and Lei et al.) are:

**Monotonicity** (consistent upward or downward trend):

$$\text{Mon}=\frac{1}{M}\sum_{j=1}^{M}\frac{\left|\#(\Delta h_j>0)-\#(\Delta h_j<0)\right|}{N_j-1}$$

**Trendability** (similarity of shapes across units, after resampling to a common normalized lifetime axis):

$$\text{Tre}=\min_{i\neq j}\left|\rho\left(h_i,h_j\right)\right|$$

where $\rho$ is the Pearson correlation coefficient.

**Prognosability** (low spread of failure values relative to total change):

$$\text{Pro}=\exp\left(-\frac{\text{std}_j\left(h_j(N_j)\right)}{\text{mean}_j\left|h_j(1)-h_j(N_j)\right|}\right)$$

**Robustness** (low sensitivity to noise): commonly computed from the residual between the HI and its smoothed trend $T(k)$,

$$\text{Rob}=\frac{1}{N}\sum_{k=1}^{N}\exp\left(-\left|\frac{h(k)-T(k)}{h(k)}\right|\right)$$

**Composite fitness** for feature selection or optimization:

$$F=w_1\text{Mon}+w_2\text{Tre}+w_3\text{Pro},\qquad w_i\ge 0,\ \sum w_i=1$$

Additional desirable properties:

- **Sensitivity** to early-stage degradation (small detection delay).
- **Operating-condition invariance**, so load or speed changes are not mistaken for degradation.
- **Scale consistency** across units, which enables a single failure threshold.
- **Computational efficiency** for edge deployment.

**Example**

```python
import numpy as np

def monotonicity(h):
    d = np.diff(h)
    return abs((d > 0).sum() - (d < 0).sum()) / (len(h) - 1)

def resample(h, n=100):
    return np.interp(np.linspace(0, 1, n), np.linspace(0, 1, len(h)), h)

def trendability(runs, n=100):
    R = np.array([resample(h, n) for h in runs])
    C = np.corrcoef(R)
    iu = np.triu_indices_from(C, k=1)
    return np.min(np.abs(C[iu]))

def prognosability(runs):
    start = np.array([h[0] for h in runs])
    end = np.array([h[-1] for h in runs])
    return float(np.exp(-end.std() / np.mean(np.abs(start - end))))

def fitness(runs, w=(0.4, 0.3, 0.3)):
    mon = np.mean([monotonicity(h) for h in runs])
    return w[0] * mon + w[1] * trendability(runs) + w[2] * prognosability(runs)

# runs: list of 1-D arrays, one smoothed feature per run-to-failure unit.
# Rank all candidate features by fitness(runs) and keep the top few for fusion.
```

**Output**

The code returns a scalar in $[0,1]$ per candidate feature; higher values indicate a more prognosis-friendly feature. Exact values depend on the dataset and the smoothing applied beforehand.

### Constructing Health Indicators

#### General Pipeline

1. **Acquire and segment** data into snapshots or windows aligned with the asset's operating cycle.
2. **Extract** a broad CI library (time, frequency, time-frequency, electrical, thermal).
3. **Normalize for operating conditions** (see below).
4. **Select** features by fitness metrics or correlation with time-to-failure.
5. **Fuse** features into one or a few HIs.
6. **Smooth** the HI.
7. **Validate** with leave-one-unit-out cross-validation, because samples within a unit are highly autocorrelated.

#### Operating-Condition Normalization

When speed, load, or ambient temperature vary, degradation is confounded with operation. Two common strategies:

- **Regime clustering:** cluster operating settings (e.g., k-means), then standardize each sensor within its cluster using healthy-baseline statistics. This is the standard treatment for multi-condition turbofan benchmark data.
- **Regression residual:** fit $\hat{y}=g(\text{operating variables})$ on healthy data and use the residual $r=y-\hat{y}$ as the feature.

#### Smoothing

| Method | Notes |
| --- | --- |
| Moving average / median | Simple, introduces lag; median resists outliers |
| Exponentially weighted moving average | Single parameter $\lambda$; low memory, edge-friendly |
| Savitzky–Golay | Preserves peak shape, needs odd window length |
| Kalman or RTS smoother | Statistically principled, needs noise model |
| Isotonic regression | Enforces monotonicity, only valid when the physics guarantees irreversible damage |

Window lengths and smoothing parameters are asset- and sampling-rate-dependent and should be tuned on validation units [Inference].

#### Distance-Based Fusion: Mahalanobis Distance

Given a healthy baseline with mean $\boldsymbol{\mu}$ and covariance $\boldsymbol{\Sigma}$, the Mahalanobis distance of a feature vector $\mathbf{x}$ is

$$\text{MD}(\mathbf{x})=\sqrt{(\mathbf{x}-\boldsymbol{\mu})^{\top}\boldsymbol{\Sigma}^{-1}(\mathbf{x}-\boldsymbol{\mu})}$$

It accounts for feature correlations and scales, and grows as the system departs from the healthy cloud.

#### Subspace Fusion: PCA with $T^2$ and SPE

After fitting PCA on healthy data with $a$ retained components and scores $\mathbf{t}$:

$$T^2=\sum_{i=1}^{a}\frac{t_i^2}{\lambda_i},\qquad \text{SPE}=\left\|\mathbf{x}-\hat{\mathbf{x}}\right\|^2$$

$T^2$ tracks deviation inside the principal subspace, while SPE (Q-statistic) tracks departure from it. Either, or a combination, can serve as HI.

#### Reconstruction-Based Fusion: Autoencoders

Train an autoencoder on healthy data only. The reconstruction error $\|\mathbf{x}-\hat{\mathbf{x}}\|^2$ then grows as the data distribution drifts from healthy. Variants include denoising, variational, and LSTM autoencoders for sequences.

#### Supervised Regression HI

When run-to-failure labels exist, fit a regressor $f$ mapping features to a target health curve, such as linear health $y=1-t/T$ or a piecewise profile that is constant (1.0) until FPT and then declines. The model output on new data is the HI.

**Example**

```python
import numpy as np
from sklearn.preprocessing import StandardScaler
from sklearn.covariance import LedoitWolf
from scipy.signal import savgol_filter

def build_mahalanobis_hi(F_healthy, F_all, window=21, polyorder=2, q=99.5):
    """
    F_healthy: (n_h, d) features from the early, known-healthy period
    F_all:     (n, d)   features over the full life of one unit
    Returns smoothed HI and a statistically derived alarm threshold.
    """
    sc = StandardScaler().fit(F_healthy)
    Zh, Z = sc.transform(F_healthy), sc.transform(F_all)

    cov = LedoitWolf().fit(Zh)               # shrinkage handles small n, correlated features
    md_h = np.sqrt(cov.mahalanobis(Zh))      # mahalanobis() returns squared distance
    md = np.sqrt(cov.mahalanobis(Z))

    w = window if window % 2 == 1 else window + 1
    w = min(w, len(md) - (1 - len(md) % 2))  # window must be odd and <= signal length
    hi = savgol_filter(md, window_length=w, polyorder=polyorder)

    threshold = np.percentile(md_h, q)       # alarm threshold from healthy distribution
    return hi, threshold

# first_alarm = np.argmax(hi > threshold)    # candidate FPT (use persistence logic in practice)
```

**Key Points**

- Fit baselines on genuinely healthy data only; contamination with early degradation reduces sensitivity.
- Use shrinkage covariance estimators when the number of healthy samples is small relative to feature dimension.
- Require several consecutive exceedances before declaring FPT to limit false alarms.

### Failure Thresholds and End of Life

The threshold $w$ converts an HI trajectory into an EOL event. Options:

| Threshold type | Basis | Notes |
| --- | --- | --- |
| Functional / physical | Defined by performance or safety | E.g., battery at 80% of nominal capacity (a common convention), tool flank wear limit (ISO 3685 uses a mean flank wear criterion for tool life testing) |
| Standards-based | Vibration severity zones in ISO 20816 | Zones (A to D) depend on machine class and mounting; ISO 20816 supersedes ISO 10816 |
| Statistical | $\mu+k\sigma$ from healthy baseline, EWMA or CUSUM charts | Good for detection (alert), not necessarily for failure |
| Empirical | Distribution of HI values at failure across the fleet | Requires run-to-failure data; the HI's prognosability matters |
| Probabilistic | $w$ treated as a random variable, $w\sim\mathcal{N}(\mu_w,\sigma_w^2)$ | Propagates threshold uncertainty into RUL |

Distinguish three levels: **alert** (investigate), **alarm** (plan intervention), and **trip** (automatic protective shutdown). Prognostic EOL usually refers to the planning-level limit, not the trip.

**Start of degradation (FPT) detection** is commonly performed with the 3-sigma rule on a healthy window, CUSUM, change-point detection, or a Bayesian online change-point detector. Erroneous FPT inflates the apparent RUL.

### Degradation Modeling Fundamentals

A degradation model describes an HI process $X(t)$ and the first-passage time to threshold $w$:

$$T=\inf\{t:\ X(t)\ge w\},\qquad \text{RUL}(t)=T-t\ \text{ given }\ X(s),\ s\le t$$

The output of prognostics should be a distribution $p(\text{RUL}\mid\text{data up to }t)$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img">
<title>HI trajectory, threshold, and RUL distribution (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Health Indicator Trajectory and RUL Prediction (svg_diagram)</text>
<line x1="70" y1="320" x2="730" y2="320" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="70" y1="320" x2="70" y2="45" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="400" y="372" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Time or cycles</text>
<text x="22" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222" transform="rotate(-90 22 185)">Health indicator (HI)</text>
<line x1="70" y1="90" x2="720" y2="90" stroke="#c0392b" stroke-width="2" stroke-dasharray="8,5" />
<text x="722" y="94" font-family="sans-serif" font-size="12" fill="#c0392b" text-anchor="end" dy="-6">Failure threshold w</text>
<path d="M470,205 C510,170 540,130 570,90 L690,90 C640,120 540,185 470,205 Z" fill="#f5b041" fill-opacity="0.35" stroke="none" />
<path d="M70,300 C200,296 300,285 380,262 S450,225 470,205" fill="none" stroke="#1f618d" stroke-width="3" />
<path d="M470,205 C520,175 570,130 620,90" fill="none" stroke="#1f618d" stroke-width="3" stroke-dasharray="7,5" />
<line x1="470" y1="60" x2="470" y2="320" stroke="#7f8c8d" stroke-width="1.5" stroke-dasharray="4,4" />
<circle cx="470" cy="205" r="5" fill="#1f618d" />
<text x="470" y="52" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Current time t</text>
<text x="200" y="278" font-family="sans-serif" font-size="12" fill="#1f618d">Observed HI</text>
<text x="525" y="230" font-family="sans-serif" font-size="12" fill="#1f618d">Predicted trajectory</text>
<text x="640" y="150" font-family="sans-serif" font-size="12" fill="#b9770e">Uncertainty band</text>
<line x1="470" y1="338" x2="620" y2="338" stroke="#333333" stroke-width="1.5" marker-start="url(#arrs)" marker-end="url(#arr)" />
<text x="545" y="356" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">RUL (median)</text>
<line x1="570" y1="90" x2="570" y2="320" stroke="#b9770e" stroke-width="1" stroke-dasharray="2,4" />
<line x1="690" y1="90" x2="690" y2="320" stroke="#b9770e" stroke-width="1" stroke-dasharray="2,4" />
<text x="630" y="312" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#b9770e">EOL interval</text>
</svg>

#### Model Families

| Family | Core idea | Data need | Uncertainty handling | Typical use |
| --- | --- | --- | --- | --- |
| Physics-based | Governing laws of wear, fatigue, thermal aging | Material and load parameters, few data | Parameter distributions | Crack growth, bearing wear, insulation aging |
| Stochastic process | Random increments with drift | Moderate run-to-failure data | Closed-form first-passage law | Wear, corrosion, capacity fade |
| Random-effects regression | Unit-specific coefficients from population prior | Fleet histories | Bayesian posterior over coefficients | Bearings, batteries |
| State-space / Bayesian filter | Latent state plus noisy observations | Model structure | Posterior over state and parameters | Online prognosis, digital twins |
| Markov / HMM | Discrete health states and transitions | State labels or unsupervised fit | Duration distributions | Condition-based maintenance with discrete states |
| Machine learning | Direct mapping from signals to RUL | Large labeled datasets | Ensembles, dropout, quantile loss, conformal | Complex multivariate assets |
| Hybrid | Physics plus data correction | Both | Combined | Digital-twin-based prognostics |

### Physics-Based Models

**Paris law (fatigue crack growth)** relates crack length $a$ to the stress-intensity factor range $\Delta K$:

$$\frac{da}{dN}=C\,(\Delta K)^m,\qquad \Delta K=Y\,\Delta\sigma\sqrt{\pi a}$$

Integrating from initial crack $a_0$ to critical $a_c$ gives the cycles to failure. Parameters $C$ and $m$ are material-dependent and are usually treated as random variables.

**Archard wear law** for sliding contact: $V=k\,F\,s/H$, with wear volume $V$, normal load $F$, sliding distance $s$, hardness $H$, and wear coefficient $k$.

**Arrhenius model (thermal aging)**: life $L=A\exp\left(\frac{E_a}{k_B T}\right)$, with activation energy $E_a$ and absolute temperature $T$. A rule of thumb that insulation life roughly halves per 10 K temperature increase exists in practice but is an approximation [Inference].

**Miner's rule (cumulative fatigue damage)**: $D=\sum_i n_i/N_i$, with failure when $D\ge 1$ (a linear, load-sequence-agnostic approximation).

Physics-based models extrapolate well and need little failure data, but they require a validated model structure and parameter identification. Their parameters are often updated online with filters.

### Stochastic Process Models

#### Wiener Process with Drift

$$X(t)=x_0+\mu\,t+\sigma B(t)$$

where $B(t)$ is standard Brownian motion. Increments are independent and Gaussian, so the path is not strictly monotone, which suits HIs with measurement noise. The first-passage time to $w$ follows an Inverse Gaussian (IG) distribution:

$$f_T(t)=\frac{w-x_0}{\sqrt{2\pi\sigma^2t^3}}\exp\left(-\frac{(w-x_0-\mu t)^2}{2\sigma^2t}\right)$$

with mean $\frac{w-x_0}{\mu}$ and variance $\frac{(w-x_0)\sigma^2}{\mu^3}$. For RUL at time $t$ with current value $x_t$, replace $w-x_0$ by $d=w-x_t$.

Maximum-likelihood estimates for a single unit observed at times $t_0,\dots,t_n$:

$$\hat{\mu}=\frac{x_n-x_0}{t_n-t_0},\qquad \hat{\sigma}^2=\frac{1}{n}\sum_{i=1}^{n}\frac{(\Delta x_i-\hat{\mu}\Delta t_i)^2}{\Delta t_i}$$

Nonlinear degradation can be handled through a time transformation $\Lambda(t)$, such as $\Lambda(t)=t^{q}$ or an exponential form, so that $X(t)=x_0+\mu\Lambda(t)+\sigma B(\Lambda(t))$.

#### Gamma Process

For strictly monotone damage (wear, corrosion), increments are independent and Gamma-distributed:

$$X(t+\Delta t)-X(t)\sim\text{Gamma}\left(\alpha\Delta t,\ \beta\right)$$

so $X(t)\sim\text{Gamma}(\alpha t,\beta)$ (shape–rate form). The lifetime CDF is $P(T\le t)=P(X(t)\ge w)$, evaluated using the regularized upper incomplete gamma function.

#### Inverse Gaussian Process

Also monotone, with heavier flexibility in the shape of increments. It is useful when the gamma process underfits dispersion.

**Example**

```python
import numpy as np
from scipy.stats import invgauss

def fit_wiener(t, x):
    dt, dx = np.diff(t), np.diff(x)
    mu = (x[-1] - x[0]) / (t[-1] - t[0])
    sigma2 = np.mean((dx - mu * dt) ** 2 / dt)
    return mu, sigma2

def rul_distribution(x_now, w, mu, sigma2):
    """First-passage (Inverse Gaussian) RUL law for a drifted Wiener process."""
    d = w - x_now
    if d <= 0 or mu <= 0:
        raise ValueError("Need x_now < w and positive drift.")
    mean = d / mu
    shape = d ** 2 / sigma2
    # scipy parametrization: IG(mean, shape) == invgauss(mu=mean/shape, scale=shape)
    return invgauss(mu=mean / shape, scale=shape)

# Synthetic demonstration
rng = np.random.default_rng(42)
t = np.arange(0.0, 61.0, 1.0)
inc = 0.01 * np.diff(t) + 0.02 * np.sqrt(np.diff(t)) * rng.standard_normal(len(t) - 1)
x = np.concatenate([[0.0], np.cumsum(inc)])

mu, s2 = fit_wiener(t, x)
dist = rul_distribution(x[-1], w=1.0, mu=mu, sigma2=s2)
print(f"mu={mu:.4f}, sigma={np.sqrt(s2):.4f}")
print("RUL mean:", round(dist.mean(), 1))
print("RUL 5/50/95 %:", np.round(dist.ppf([0.05, 0.5, 0.95]), 1))
```

**Output**

Illustrative: the estimated drift is near 0.01 per time unit, the noise scale near 0.02, and the mean RUL is on the order of 40 time units with a right-skewed distribution (the median lies below the mean). Exact numbers vary with the random seed. Because $\hat{\mu}$ itself is estimated from a finite record, the interval above understates true uncertainty; a Bayesian treatment of $(\mu,\sigma^2)$ widens it.

### Regression and Random-Effects Models

A widely cited approach for fleet data uses an exponential-type degradation signal with unit-specific random coefficients:

$$S(t)=\phi+\theta\exp\left(\beta t+\epsilon(t)\right)$$

where $\phi$ is a known constant, $\theta$ is lognormal, $\beta$ is Gaussian, and $\epsilon(t)$ is measurement noise. Taking logarithms gives a linear model:

$$\ln\left(S(t)-\phi\right)=\ln\theta+\beta t+\epsilon(t)$$

The population prior on $(\ln\theta,\beta)$ is learned from historical units, and each new unit's posterior is updated in closed form (Gaussian conjugacy) as observations arrive. RUL follows from solving $S(t_w)=w$:

$$t_w=\frac{\ln\left((w-\phi)/\theta\right)}{\beta},\qquad \text{RUL}=t_w-t$$

Monte Carlo sampling from the posterior yields the RUL distribution. This approach captures unit-to-unit variability and improves as data accumulate, but assumes a fixed functional form.

### State-Space and Bayesian Filtering

Represent the latent damage state $\mathbf{x}_k$ and observed HI $z_k$ as

$$\mathbf{x}_k=f(\mathbf{x}_{k-1},\boldsymbol{\theta})+\mathbf{w}_k,\qquad z_k=h(\mathbf{x}_k)+v_k$$

#### Kalman Filter (linear Gaussian)

Prediction:

$$\hat{\mathbf{x}}_{k|k-1}=F\hat{\mathbf{x}}_{k-1|k-1},\qquad P_{k|k-1}=FP_{k-1|k-1}F^{\top}+Q$$

Update:

$$K_k=P_{k|k-1}H^{\top}\left(HP_{k|k-1}H^{\top}+R\right)^{-1}$$



$$\hat{\mathbf{x}}_{k|k}=\hat{\mathbf{x}}_{k|k-1}+K_k\left(z_k-H\hat{\mathbf{x}}_{k|k-1}\right),\qquad P_{k|k}=(I-K_kH)P_{k|k-1}$$

A common state augmentation is $\mathbf{x}=[\text{level},\text{rate}]^{\top}$ for a locally linear trend.

#### Extended / Unscented Kalman Filters

Linearize or sigma-point-propagate nonlinear $f$ and $h$. Suitable for mildly nonlinear battery equivalent-circuit or wear models.

#### Particle Filter

Represents the posterior by weighted samples, handling non-Gaussian noise and strong nonlinearity. Algorithm: propagate particles through $f$ with process noise, weight by the likelihood $p(z_k\mid\mathbf{x}_k^{(i)})$, resample when effective sample size drops, and finally propagate particles without observations until threshold crossing to obtain RUL samples. Model parameters can be appended to the state (joint state-parameter estimation).

**Example**

```python
import numpy as np
rng = np.random.default_rng(0)

def systematic_resample(w):
    n = len(w)
    pos = (rng.random() + np.arange(n)) / n
    idx = np.searchsorted(np.cumsum(w), pos)
    return np.minimum(idx, n - 1)

def weighted_quantile(values, weights, q):
    order = np.argsort(values)
    v, ww = values[order], weights[order]
    cdf = (np.cumsum(ww) - 0.5 * ww) / ww.sum()
    return np.interp(q, cdf, v)

def particle_filter_rul(t, z, w, n=3000, q_x=0.002, q_r=0.05, q_b=0.002,
                        r_obs=0.02, horizon=500):
    """
    State per particle: level x, rate r, rate-growth b.
      x_k = x_{k-1} + r_{k-1}*dt + noise
      r_k = r_{k-1} * exp(b_{k-1}*dt + noise)   (keeps r > 0)
      b_k = b_{k-1} + noise
    Observation: z_k = x_k + N(0, r_obs^2).
    Noise levels are tuning parameters and must be validated per asset.
    """
    dts = np.diff(t)
    x = rng.normal(z[0], r_obs, n)
    r = rng.lognormal(np.log(1e-3), 0.5, n)
    b = rng.normal(0.0, 0.01, n)
    wts = np.full(n, 1.0 / n)

    for k in range(1, len(t)):
        h = dts[k - 1]
        x = x + r * h + rng.normal(0, q_x, n)
        r = r * np.exp(b * h + rng.normal(0, q_r, n))
        b = b + rng.normal(0, q_b, n)

        wts = wts * np.exp(-0.5 * ((z[k] - x) / r_obs) ** 2) + 1e-300
        wts /= wts.sum()
        if 1.0 / np.sum(wts ** 2) < n / 2:          # effective sample size
            idx = systematic_resample(wts)
            x, r, b = x[idx], r[idx], b[idx]
            wts = np.full(n, 1.0 / n)

    # Forward simulation without observations until threshold crossing
    h = float(np.median(dts))
    xs, rs, bs = x.copy(), r.copy(), b.copy()
    rul = np.full(n, horizon * h)                   # censored at the horizon
    alive = xs < w
    for step in range(1, horizon + 1):
        xs = np.where(alive, xs + rs * h, xs)
        rs = np.where(alive, rs * np.exp(bs * h), rs)
        crossed = alive & (xs >= w)
        rul[crossed] = step * h
        alive &= ~crossed
        if not alive.any():
            break

    q = [0.05, 0.5, 0.95]
    return {f"p{int(100*p)}": weighted_quantile(rul, wts, p) for p in q}

# Usage: particle_filter_rul(t_obs, hi_obs, w=1.0)
```

The filter's accuracy depends on how well the process model matches true degradation and on tuned noise parameters; results should be benchmarked on held-out units.

### Markov and Hidden Markov Models

Discretize health into ordered states, e.g., Healthy, Slight, Moderate, Severe, Failed. For a left-to-right (non-recovering) chain, the transition matrix is upper triangular with the failed state absorbing.

If $Q$ is the sub-matrix of transitions among transient (non-failed) states, the expected time to absorption from each state is

$$\mathbf{m}=(I-Q)^{-1}\mathbf{1}$$

In a **Hidden Markov Model** the health state is not directly observed; observations $o_k$ (features or HI) are emitted from state-dependent distributions $b_i(o)$. Parameters are learned with Baum–Welch (EM), and the current state is decoded with the forward algorithm or Viterbi. Standard Markov chains imply geometric sojourn times with mean $1/(1-a_{ii})$ in state $i$, which is often unrealistic. **Hidden semi-Markov models (HSMM)** replace this with explicit duration distributions (e.g., Weibull, Gamma) and generally give better RUL estimates.

### Machine Learning Models for RUL

| Architecture | Characteristics |
| --- | --- |
| Random Forest / Gradient Boosting on engineered features | Strong baselines for tabular data; fast on edge gateways |
| 1D-CNN | Local temporal patterns, efficient inference |
| LSTM / GRU | Sequence memory, widely used for run-to-failure sequences |
| Temporal Convolutional Network | Long receptive field, parallel training |
| Transformer | Global attention, handles long contexts, higher compute cost |
| Siamese / metric learning | Learns embeddings where distance reflects relative health |
| Physics-informed networks | Add physical loss terms to regularize extrapolation |

**Target design:** for datasets with a long healthy phase, a **piecewise-linear RUL target** with a cap $R_{max}$ (commonly around 125 cycles on the turbofan benchmark) prevents the network from trying to predict an unobservable early-life RUL.

**Uncertainty quantification:** deep ensembles, Monte Carlo dropout, quantile regression (pinball loss), Bayesian neural networks, and split conformal prediction for distribution-free interval coverage.

**Transfer and domain adaptation** address the main industrial obstacle (few failures per asset type): pretrain on simulated or lab data, then adapt to field data with domain-adversarial training or fine-tuning.

**Example**

```python
import numpy as np
import torch
import torch.nn as nn

def make_windows(df, feats, win=30, rul_cap=125):
    """df has columns: unit, cycle, and sensor features. Units shorter than win are skipped."""
    X, y = [], []
    for _, g in df.groupby("unit"):
        g = g.sort_values("cycle")
        F = g[feats].to_numpy(dtype=np.float32)
        rul = np.minimum((g["cycle"].max() - g["cycle"]).to_numpy(), rul_cap).astype(np.float32)
        for k in range(win - 1, len(g)):
            X.append(F[k - win + 1:k + 1])
            y.append(rul[k])
    return np.stack(X), np.array(y, dtype=np.float32)

class RULNet(nn.Module):
    def __init__(self, n_feat, hidden=64, layers=2, p=0.2):
        super().__init__()
        self.rnn = nn.LSTM(n_feat, hidden, layers, batch_first=True, dropout=p)
        self.head = nn.Sequential(nn.Linear(hidden, 32), nn.ReLU(),
                                  nn.Dropout(p), nn.Linear(32, 1))
    def forward(self, x):
        out, _ = self.rnn(x)
        return self.head(out[:, -1]).squeeze(-1)

# Training notes: normalize features using training-unit statistics only (per operating
# regime where applicable), split by unit (never by window), use Huber or MSE loss, and
# evaluate with both RMSE and the asymmetric scoring function.
```

### Hybrid and Digital-Twin-Based Approaches

A digital twin supplies a physics-based simulator synchronized to the physical asset. Prognostic use patterns:

- **Residual HI:** the difference between measured outputs and twin predictions under identical inputs.
- **Parameter-tracking HI:** online identification of twin parameters (stiffness, friction, resistance) whose drift forms the HI.
- **Synthetic data generation:** simulating degradation to pretrain ML models when failures are rare.
- **Hybrid prognostics:** physics-based state propagation with a learned correction term, or ML prediction with physics-based constraints (e.g., monotonicity of wear).

### RUL Estimation and Uncertainty

A prognostic output should include:

- The predictive distribution (or at least median and credible interval) of RUL.
- The assumptions: failure threshold, future load profile, and degradation model.

Sources of uncertainty:

| Source | Treatment |
| --- | --- |
| Measurement noise | Filtering, observation-noise model |
| Process (unit-to-unit and temporal) variability | Stochastic model, random effects |
| Parameter uncertainty | Bayesian posterior, bootstrap |
| Model-form uncertainty | Model ensembles, Bayesian model averaging |
| Future operating profile | Scenario-based prediction, load forecasting |
| Threshold uncertainty | Probabilistic threshold |

Prediction should be conditioned on the future load scenario because degradation rate usually depends on stress.

### Performance Metrics

Let $d_i=\widehat{\text{RUL}}_i-\text{RUL}_i$ (positive means a late, optimistic prediction).

$$\text{RMSE}=\sqrt{\frac{1}{n}\sum_i d_i^2}$$

**Asymmetric scoring function** (as used in the 2008 PHM data challenge), which penalizes late predictions more heavily:

$$s=\sum_{i}\begin{cases}e^{-d_i/13}-1,& d_i<0\\ e^{d_i/10}-1,& d_i\ge 0\end{cases}$$

Prognostic-specific metrics (Saxena et al.):

| Metric | Meaning |
| --- | --- |
| Prognostic Horizon | How early the prediction stays within an accuracy band around true RUL |
| $\alpha$–$\lambda$ accuracy | Whether predictions at fraction $\lambda$ of life lie within $\pm\alpha$ of true RUL |
| Relative Accuracy | Normalized error at specific time points |
| Convergence | How quickly prediction error shrinks as data accumulate |

For probabilistic outputs, additionally report interval coverage (e.g., does the 90% interval contain the truth about 90% of the time?), sharpness (interval width), and proper scoring rules such as CRPS.

### Benchmark Datasets

| Dataset | Domain | Notes |
| --- | --- | --- |
| NASA C-MAPSS (FD001–FD004) | Simulated turbofan engines | 21 sensors plus 3 operational settings; subsets differ by number of operating conditions (1 or 6) and fault modes (1 or 2) |
| NASA IMS bearing | Run-to-failure bearings | Three test-to-failure experiments, 20 kHz vibration snapshots recorded periodically |
| IEEE PHM 2012 (PRONOSTIA / FEMTO-ST) | Accelerated bearing degradation | Vibration and temperature; several operating conditions; training and test split |
| XJTU-SY bearings | Run-to-failure bearings | Multiple load and speed conditions |
| NASA / CALCE battery datasets | Li-ion cells | Cycling data with capacity and impedance measurements |
| NASA milling dataset | Tool wear | Force, vibration, acoustic emission with flank wear labels |

Dataset specifics (sample counts, file layouts) should be verified against current documentation before use.

### Deployment in Industry 4.0 Systems

**Edge tier:** acquisition, feature extraction, HI computation, and lightweight anomaly checks run on a gateway or PLC-adjacent industrial PC to avoid streaming raw kHz signals. Send features and HI values, with raw snapshots on demand or on anomaly.

**Fog/cloud tier:** fleet-level training, random-effects population priors, model registry, and RUL computation for many assets.

**Interoperability:**

- Publish HI and RUL as OPC UA variables with engineering units, ranges, and status codes, or as MQTT messages with a stable schema.
- Expose health data through an Asset Administration Shell submodel so that MES, ERP, and CMMS systems can consume it uniformly.
- Include timestamps, asset identifiers, model version, and quality flags.

Example MQTT payload (JSON):

```json
{
  "assetId": "pump-017",
  "timestamp": "2026-10-24T08:15:00Z",
  "hi": {"name": "md_fused", "value": 2.84, "alarm": 3.50, "unit": "dimensionless"},
  "rul": {"p05": 112.0, "p50": 164.0, "p95": 231.0, "unit": "h"},
  "modelVersion": "wiener-2.3.1",
  "quality": "GOOD"
}
```

**Lifecycle concerns:**

| Concern | Practice |
| --- | --- |
| Concept drift (new operating regime, retrofit) | Monitor HI baseline statistics, re-baseline after maintenance |
| Maintenance interventions | Detect and handle HI resets; treat post-repair data as a new life or a partial renewal |
| Label scarcity | Use censored-data likelihoods, simulation, transfer learning |
| Data quality | Sensor-fault detection, missing-data imputation, clock synchronization |
| Latency and bandwidth | Compute HI at the edge; quantize or prune ML models |
| Security and integrity | Authenticated, encrypted transport; signed model artifacts; tamper-evident logging |
| Governance | Version models and thresholds, keep audit trails of maintenance decisions |

### End-to-End Workflow Example

**Example**

Scenario: a fleet of motor-driven pumps with accelerometers on bearing housings; a subset of units has run to failure.

1. **Acquire:** 25.6 kHz vibration snapshots every 10 minutes, plus speed and load from the drive.
2. **Extract features:** RMS, kurtosis, crest factor, envelope amplitude at BPFO and BPFI (with harmonics), wavelet packet energies.
3. **Normalize:** remove speed and load effects with a healthy-baseline regression; use residuals.
4. **Select:** rank by fitness $F=0.4\,\text{Mon}+0.3\,\text{Tre}+0.3\,\text{Pro}$ across the run-to-failure units; keep the top features.
5. **Fuse:** Mahalanobis distance against each unit's healthy start window, then Savitzky–Golay smoothing.
6. **Detect FPT:** persistence rule, e.g., several consecutive samples above the healthy 99.5th percentile.
7. **Model:** fit a Wiener process with fleet-informed priors on drift; update with the particle filter as a robustness check.
8. **Predict:** compute the RUL distribution with the Inverse Gaussian first-passage law at threshold $w$.
9. **Act:** publish $p_{05}$ and $p_{50}$ to the CMMS; schedule replacement when $p_{05}$ falls below the lead time for parts and crew.
10. **Learn:** record the actual failure or intervention outcome; refit population parameters.

**Output**

A time series of the fused HI with the alarm threshold, a table of RUL quantiles that narrows over time, and an advisory event such as "Plan bearing replacement within the next maintenance window" generated when the lower RUL quantile crosses the planning horizon.

### Common Pitfalls and Best Practices

- **Data leakage:** split by unit, never by random windows; neighboring windows are nearly identical.
- **Healthy-baseline contamination:** verify the baseline window contains no early degradation.
- **Non-monotone features:** kurtosis and crest factor often rise and then fall; do not enforce monotonicity blindly or use them alone.
- **Operating-condition confounding:** always check whether the HI correlates with load or speed in healthy data.
- **Overconfident intervals:** include parameter and model uncertainty, not only process noise.
- **Threshold misuse:** an alarm threshold from healthy statistics is not an end-of-life threshold.
- **Asymmetric costs:** late predictions generally cost more than early ones; optimize the decision rule, not just RMSE.
- **Censoring:** discarding units that did not fail biases models toward short lifetimes; use censored likelihoods.
- **Edge feasibility:** benchmark computation and memory on target hardware before committing to a feature set.
- **Explainability:** retain access to physically interpretable CIs so that maintenance engineers can verify an alert.

Statements about expected feature behavior and recommended settings are typical patterns, and actual behavior varies with machine design, sensor placement, and operating regime.

**Conclusion**

Health indicators convert heterogeneous sensor data into a trendable measure of asset condition, and degradation models extrapolate that measure to a probabilistic estimate of Remaining Useful Life. Reliable prognostics emerge from a chain: high-quality features, an HI with good monotonicity, trendability, and prognosability, a model whose assumptions match the failure mechanism, and uncertainty-aware decision rules integrated into the CPS and Industry 4.0 infrastructure that executes maintenance.

**Related Topics**

- Anomaly detection and novelty detection for baseline monitoring
- Change-point detection and First Predicting Time estimation
- Vibration analysis: order tracking, spectral kurtosis, cyclostationary analysis
- Motor Current Signature Analysis and electrical signature analysis
- Battery State-of-Health and State-of-Charge estimation
- Survival analysis, Weibull reliability models, and accelerated life testing
- Proportional hazards models with time-varying covariates
- Bayesian hierarchical models and fleet-level learning
- Physics-informed neural networks for prognostics
- Transfer learning and domain adaptation for PHM
- Digital twin synchronization and model updating
- Maintenance optimization: condition-based and predictive policies, cost models, spare-parts planning
- ISO 13374, ISO 17359, ISO 13381-1, and IEEE 1856 standards
- OPC UA information models and Asset Administration Shell for health data exchange
- Federated learning for privacy-preserving fleet prognostics
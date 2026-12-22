## Feature Engineering for Sensor and Signal Data


### Introduction

Feature engineering for sensor and signal data is the process of turning raw, high-rate, noisy, multi-channel measurements from cyber-physical systems (vibration, current, temperature, pressure, acoustic, encoder, and PLC signals) into compact, informative, and robust numerical representations (feature vectors) that machine learning models can use. In Industry 4.0 deployments it sits between data acquisition (OPC UA, MQTT, fieldbus gateways, historians) and modeling tasks such as anomaly detection, fault diagnosis, quality prediction, remaining useful life (RUL) estimation, and process optimization.

Even with deep learning, hand-crafted and physics-informed features remain valuable in CPS because:

- Labeled fault data is scarce, so low-dimensional features reduce overfitting.
- Edge devices have strict compute, memory, and latency budgets.
- Features carry physical meaning, which supports explainability and maintenance-engineer trust.
- Raw streaming at kHz–MHz rates is impractical, and feature extraction at the edge gives large bandwidth reductions.

**Key Points**

- Raw sensor signals are time-ordered, autocorrelated, non-stationary, and often multi-rate, so standard tabular feature engineering is not enough.
- A feature is only as good as its preprocessing: sampling, anti-aliasing, filtering, synchronization, and windowing decisions determine the information content.
- Feature families are organized by domain: time, frequency, time-frequency, statistical/trend, cross-channel, physics-informed, and event/discrete.
- Validation must be leakage-aware (group-wise and time-aware splits, scalers fit on training data only).
- Features must be reproducible identically in training (batch) and inference (streaming/edge).

---

### Characteristics of Sensor and Signal Data in CPS

| Property | Description | Engineering Consequence |
| --- | --- | --- |
| Sampling rate | From <1 Hz (temperature) to >100 kHz (vibration, current) and MHz (acoustic emission) | Determines the observable bandwidth (Nyquist) and the cost of feature computation |
| Quantization / resolution | ADC bit depth, sensor resolution | Limits the smallest detectable change, and low-amplitude features may be noise-dominated |
| Noise | Electrical, thermal, environmental, EMI | Needs filtering and robust statistics |
| Drift and bias | Slow offset or gain change from aging or temperature | Needs detrending, recalibration, or drift-invariant features |
| Non-stationarity | Operating regime changes (speed, load, recipe, ambient) | Needs regime-aware normalization and segmentation |
| Multi-rate channels | Different sensors sample at different rates | Needs resampling or multi-resolution alignment |
| Timestamp jitter / skew | Unsynchronized clocks across devices | Needs time alignment before cross-channel features |
| Missing data / dropouts | Network loss, sensor faults | Needs gap handling and mask features |
| Mixed data types | Continuous analog, discrete states, counters, alarms | Needs separate feature strategies per type |
| Class imbalance | Faults are rare | Features should separate normal from abnormal under limited labels |

---

### End-to-End Feature Engineering Pipeline

```mermaid
flowchart LR
    A["Sensors and PLC tags"] --> B["Acquisition and time sync"]
    B --> C["Conditioning: resample, filter, outlier handling"]
    C --> D["Segmentation: sliding windows"]
    D --> E1["Time-domain features"]
    D --> E2["Frequency-domain features"]
    D --> E3["Time-frequency features"]
    D --> E4["Cross-channel and physics-informed features"]
    E1 --> F["Feature vector assembly"]
    E2 --> F
    E3 --> F
    E4 --> F
    F --> G["Scaling and selection"]
    G --> H["Model: anomaly detection, classification, RUL"]
    H --> I["Edge or cloud deployment"]
```

---

### Signal Conditioning and Preprocessing

#### Sampling and Aliasing

A signal must be sampled at $f_s \ge 2 f_{max}$ (Nyquist criterion) to avoid aliasing, where $f_{max}$ is the highest frequency component of interest. Aliasing cannot be corrected after sampling, so an analog anti-aliasing low-pass filter must precede the ADC. When downsampling digitally, apply a low-pass filter first (for example `scipy.signal.decimate`) instead of discarding samples.

The frequency resolution of an $N$-point spectrum is:

$$\Delta f = \frac{f_s}{N}$$

A longer window gives finer spectral resolution but poorer time localization.

#### Resampling and Alignment

- **Uniform resampling** onto a common time grid is needed before cross-channel features. Use linear interpolation for slow process variables and band-limited (polyphase) resampling for high-rate signals.
- **Irregularly sampled data** (event-driven historians with deadband compression) can be handled by zero-order hold (last value carried forward) for process signals, or by Lomb–Scargle periodograms for spectral analysis.
- **Time synchronization** across devices should use PTP/NTP-disciplined timestamps. Cross-correlation can estimate residual lags.

#### Missing Values and Outliers

- Limit forward-fill or interpolation to a maximum gap duration, and encode longer gaps as a missing-ratio feature or a mask.
- The **Hampel filter** flags a sample $x_i$ as an outlier when:

$$|x_i - \text{median}(W_i)| > k \cdot 1.4826 \cdot \text{MAD}(W_i)$$

where $W_i$ is a local window, $\text{MAD}$ is the median absolute deviation, and $k$ is typically 3 [Inference: a common default, which should be tuned per sensor].

- Distinguish **sensor faults** (stuck-at, spikes, dropout), which should be cleaned or flagged, from **process anomalies**, which are the signal of interest. Removing the latter destroys useful information.

#### Filtering

| Filter Type | Use Case |
| --- | --- |
| Low-pass | Remove high-frequency noise from process variables |
| High-pass | Remove DC offset and slow drift in vibration |
| Band-pass | Isolate a resonance or fault band |
| Notch | Remove mains interference (50/60 Hz) |
| Median | Remove impulsive spikes while preserving edges |
| Savitzky–Golay | Smooth while preserving peak shape and derivatives |

Zero-phase filtering (`sosfiltfilt`) is non-causal because it uses future samples, which is acceptable offline but unavailable in real-time inference. For streaming, use causal filters (`sosfilt`) with persistent state (`zi`), and train on features computed with the same causal filter to avoid train–serve mismatch. Prefer second-order sections (SOS) for numerical stability at high filter orders.

#### Detrending and Normalization

| Method | Formula / Description | Notes |
| --- | --- | --- |
| Mean removal | $x' = x - \bar{x}$ | Removes DC offset |
| Linear detrend | Subtract least-squares line | Removes slow drift per window |
| Z-score | $z = (x-\mu)/\sigma$ | Sensitive to outliers |
| Robust scaling | $(x - \text{median})/\text{IQR}$ | Preferred for outlier-prone data |
| Min–max | $(x - x_{min})/(x_{max}-x_{min})$ | Sensitive to extremes |
| Regime-conditional | Normalize per operating condition bin (speed/load/product) | Reduces confounding by operating state |

Scalers must be fit on training data only and applied unchanged to validation and test data, or the evaluation will leak information.

---

### Windowing and Segmentation

Models consume fixed-size feature vectors, so continuous signals are segmented into windows. For a signal of length $L$, window length $W$, and hop size $H$ (stride), the number of windows is:

$$N_w = \left\lfloor \frac{L - W}{H} \right\rfloor + 1$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" role="img" aria-labelledby="swt swd">
<title id="swt">Sliding Window Segmentation (svg_diagram)</title>
<desc id="swd">A sinusoidal signal segmented into four overlapping windows with 50 percent overlap.</desc>
<rect width="760" height="260" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Sliding Window Segmentation (svg_diagram)</text>
<line x1="40" y1="90" x2="720" y2="90" stroke="#bbbbbb" stroke-width="1" stroke-dasharray="4,4" />
<path d="M40,90 Q70,55 100,90 T160,90 T220,90 T280,90 T340,90 T400,90 T460,90 T520,90 T580,90 T640,90 T700,90" fill="none" stroke="#1f77b4" stroke-width="2" />
<text x="40" y="52" font-family="sans-serif" font-size="12" fill="#1f77b4">Raw signal x[n]</text>
<line x1="40" y1="138" x2="140" y2="138" stroke="#d62728" stroke-width="2" />
<line x1="40" y1="132" x2="40" y2="144" stroke="#d62728" stroke-width="2" />
<line x1="140" y1="132" x2="140" y2="144" stroke="#d62728" stroke-width="2" />
<text x="90" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#d62728">H (hop)</text>
<rect x="40" y="150" width="200" height="18" fill="#2ca02c" fill-opacity="0.5" stroke="#2ca02c" />
<text x="140" y="164" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Window 1 (W = 200)</text>
<rect x="140" y="174" width="200" height="18" fill="#ff7f0e" fill-opacity="0.5" stroke="#ff7f0e" />
<text x="240" y="188" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Window 2</text>
<rect x="240" y="198" width="200" height="18" fill="#9467bd" fill-opacity="0.5" stroke="#9467bd" />
<text x="340" y="212" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Window 3</text>
<rect x="340" y="222" width="200" height="18" fill="#8c564b" fill-opacity="0.5" stroke="#8c564b" />
<text x="440" y="236" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Window 4</text>
<text x="570" y="170" font-family="sans-serif" font-size="13" fill="#222222">Each window yields</text>
<text x="570" y="188" font-family="sans-serif" font-size="13" fill="#222222">one feature vector f_k</text>
<text x="570" y="206" font-family="sans-serif" font-size="12" fill="#555555">50% overlap: H = W/2</text>
</svg>

**Window design guidelines**

- **Window length** should cover enough signal for the phenomenon of interest. For rotating machinery, a common rule of thumb is several shaft revolutions, and for spectral resolution $W \ge f_s/\Delta f_{required}$ [Inference: a heuristic that depends on the fault type and speed].
- **Overlap** (commonly 50–75%) increases the number of training samples and smooths feature trajectories, but it produces highly correlated samples and creates leakage risk (see the validation section).
- **Event-based windows** are triggered by process events (cycle start/end, tool engagement, batch phase) rather than fixed time, giving features aligned with the physical process.
- **Cycle-synchronous windows** are common in discrete manufacturing (a press stroke, a weld, a pick-and-place cycle) and often outperform fixed windows.
- **Angle-domain windows** use a fixed number of shaft revolutions instead of fixed time when speed varies.

---

### Time-Domain Features

Time-domain features describe amplitude distribution, energy, and shape directly from samples. They are cheap, edge-friendly, and the first baseline for most CPS tasks.

For a window $x_1, \dots, x_N$ with mean $\mu$ and standard deviation $\sigma$:

| Feature | Definition | Interpretation |
| --- | --- | --- |
| Mean | $\mu = \frac{1}{N}\sum x_i$ | DC level, sensor offset, process level |
| Std / Variance | $\sigma^2 = \frac{1}{N-1}\sum (x_i-\mu)^2$ | Signal dynamic content |
| RMS | $x_{rms}=\sqrt{\frac{1}{N}\sum x_i^2}$ | Signal energy/power, overall vibration severity |
| Peak | $x_{pk}=\max\|x_i\|$ | Maximum excursion |
| Peak-to-peak | $\max x_i - \min x_i$ | Total range |
| Crest factor | $CF = x_{pk}/x_{rms}$ | Impulsiveness, since early bearing faults raise it |
| Skewness | $\frac{1}{N}\sum \left(\frac{x_i-\mu}{\sigma}\right)^3$ | Asymmetry of the distribution |
| Kurtosis | $\frac{1}{N}\sum \left(\frac{x_i-\mu}{\sigma}\right)^4$ | Tailedness, where a Gaussian signal gives ≈ 3 and impulsive faults raise it |
| Shape factor | $x_{rms}/\overline{\|x\|}$ | Waveform shape |
| Impulse factor | $x_{pk}/\overline{\|x\|}$ | Sensitivity to isolated impulses |
| Clearance factor | $x_{pk}/\left(\frac{1}{N}\sum\sqrt{\|x_i\|}\right)^2$ | Sensitive to early wear |
| Zero-crossing rate | Fraction of sign changes of $x-\mu$ | Rough frequency content and noisiness |
| Energy | $\sum x_i^2$ | Total energy in the window |
| Line length | $\sum \|x_{i+1}-x_i\|$ | Signal complexity |

**Hjorth parameters** (cheap descriptors of complexity):

- Activity: $\text{Var}(x)$
- Mobility: $\sqrt{\text{Var}(x')/\text{Var}(x)}$, where $x'$ is the first difference
- Complexity: $\text{Mobility}(x')/\text{Mobility}(x)$

**Autocorrelation features** capture periodicity and memory:

$$r[\tau] = \frac{\sum_{i=1}^{N-\tau}(x_i-\mu)(x_{i+\tau}-\mu)}{\sum_{i=1}^{N}(x_i-\mu)^2}$$

Useful derived features include the lag of the first autocorrelation peak (estimated period), the peak height (periodicity strength), and the first zero-crossing lag.

**Entropy and complexity features** include sample entropy, permutation entropy, and approximate entropy, which quantify regularity. They are sensitive to parameter choice (embedding dimension, tolerance) and more expensive than moment-based features.

**Key Points**

- RMS, peak, crest factor, and kurtosis together give a low-cost profile of vibration severity and impulsiveness.
- Kurtosis and crest factor are sensitive to impulsive events but can saturate or decrease as damage progresses, because the background energy grows [Inference: commonly observed in bearing degradation, but behavior varies by machine and sensor placement].
- Use robust variants (median, MAD, trimmed statistics) when outliers are expected.

---

### Frequency-Domain Features

Frequency-domain features expose periodic structure that is hidden in the waveform: rotation harmonics, gear mesh frequencies, bearing defect frequencies, resonances, and electrical harmonics.

#### Discrete Fourier Transform

$$X[k] = \sum_{n=0}^{N-1} x[n]\, e^{-j 2\pi k n / N}, \quad f_k = \frac{k f_s}{N}$$

Practical considerations:

- Apply a **window function** (Hann, Hamming, Blackman–Harris, flat-top) to reduce spectral leakage. Hann is a general default, and flat-top favors amplitude accuracy.
- **Welch's method** averages the periodograms of overlapping segments to reduce variance of the power spectral density (PSD) estimate, at the cost of resolution.
- Zero-padding interpolates the spectrum but does not add true resolution.

#### Common Spectral Features

Let $P_k$ be the normalized PSD with $\sum_k P_k = 1$, and $f_k$ the frequency bins.

| Feature | Definition |
| --- | --- |
| Dominant frequency | $f_{k^*}$ where $k^* = \arg\max_k P_k$ |
| Spectral centroid | $f_c = \sum_k f_k P_k$ |
| Spectral bandwidth (spread) | $\sqrt{\sum_k (f_k - f_c)^2 P_k}$ |
| Spectral entropy | $H = -\sum_k P_k \log_2 P_k$ (often normalized by $\log_2 K$) |
| Spectral flatness | Geometric mean / arithmetic mean of PSD |
| Spectral roll-off | Frequency below which a set fraction (e.g., 85%) of energy lies |
| Band power | $\sum_{f_k \in [f_1,f_2]} \text{PSD}(f_k)\,\Delta f$ |
| Relative band power | Band power divided by total power |
| Harmonic amplitudes | Magnitudes at $1\times, 2\times, 3\times$ running speed |
| Spectral kurtosis | Kurtosis of the STFT magnitude per frequency bin, locating impulsive bands |

#### Domain-Specific Frequency Features

**Rotating machinery.** For a bearing with $n$ rolling elements, element diameter $d$, pitch diameter $D$, contact angle $\phi$, and shaft frequency $f_r$:

$$\text{BPFO} = \frac{n}{2} f_r \left(1 - \frac{d}{D}\cos\phi\right), \qquad \text{BPFI} = \frac{n}{2} f_r \left(1 + \frac{d}{D}\cos\phi\right)$$



$$\text{BSF} = \frac{D}{2d} f_r \left(1 - \left(\frac{d}{D}\cos\phi\right)^2\right), \qquad \text{FTF} = \frac{f_r}{2}\left(1 - \frac{d}{D}\cos\phi\right)$$

These are the ball-pass outer race, ball-pass inner race, ball spin, and fundamental train (cage) frequencies. Features are the spectral amplitudes at these frequencies (and harmonics and sidebands) in the **envelope spectrum**, computed by band-pass filtering around a structural resonance, taking the Hilbert envelope $|x + j\mathcal{H}\{x\}|$, and applying an FFT. Actual frequencies deviate slightly from the formulas because of slip, so integrate over a tolerance band.

**Electrical signals (motor current signature analysis, power quality).** Total harmonic distortion:

$$\text{THD} = \frac{\sqrt{\sum_{h=2}^{H} V_h^2}}{V_1}$$

Sidebands around the supply frequency at $f_s \pm k\cdot s f_s$ (slip-dependent) indicate rotor bar defects.

**Variable-speed machinery.** Order tracking resamples the signal into the angle domain using a tachometer or encoder, so that spectral lines align to shaft orders (multiples of rotation) instead of Hz. This removes smearing from speed changes.

**Key Points**

- Choose $N$ so that $\Delta f = f_s/N$ resolves the spectral lines of interest (for example, sidebands spaced at shaft frequency).
- Prefer band-energy features over single bins when speed or load fluctuates, because lines shift.
- Envelope analysis is the standard approach for localized bearing faults, where fault impulses excite a high-frequency resonance.

---

### Time-Frequency Features

Non-stationary signals (transients, speed ramps, intermittent faults) need joint time-frequency representations.

**Short-Time Fourier Transform (STFT):**

$$X(m,k) = \sum_{n} x[n]\, w[n - mH]\, e^{-j2\pi k n/N}$$

The spectrogram $|X(m,k)|^2$ is a 2-D map. Features include per-band energy trajectories, spectral centroid over time, and statistics of these trajectories (mean, std, max, slope).

**Continuous Wavelet Transform (CWT):**

$$W(a,b) = \frac{1}{\sqrt{a}}\int x(t)\,\psi^{*}\!\left(\frac{t-b}{a}\right)dt$$

where $a$ is scale and $b$ is translation. The scalogram suits transients because the window adapts to frequency (short windows at high frequency, long at low).

**Discrete Wavelet Transform (DWT) and Wavelet Packet Decomposition (WPD):** Decompose the signal into approximation and detail coefficients across levels. Common features:

- Relative energy per sub-band: $E_j / \sum_i E_i$
- Entropy of the energy distribution
- Statistics (RMS, kurtosis) of coefficients per level

Wavelet choice (Daubechies `db4`, Symlets, Morlet for CWT) affects results and should be treated as a hyperparameter.

**Other adaptive decompositions.** Empirical Mode Decomposition (EMD), Variational Mode Decomposition (VMD), and the Hilbert–Huang transform decompose a signal into intrinsic components without a fixed basis. They are useful but sensitive to parameters (for example the VMD mode count) and are computationally heavier, which matters on edge devices.

**Image-style representations.** Spectrograms and scalograms can be fed to convolutional networks as images, which moves the feature extraction into the network. Hand-crafted features remain useful as a baseline and for small datasets.

---

### Features for Slowly Varying Process Signals

Temperature, pressure, flow, level, and position signals change slowly and are usually sampled at 0.1–100 Hz. Dynamics matter more than spectra.

| Feature | Formula / Description |
| --- | --- |
| Rolling mean / std / min / max | Over trailing window |
| Rate of change | $\Delta x/\Delta t$ or slope $\beta=\frac{\sum (t_i-\bar t)(x_i-\bar x)}{\sum (t_i-\bar t)^2}$ |
| Exponentially weighted moving average | $s_t = \alpha x_t + (1-\alpha)s_{t-1}$ |
| CUSUM | $S_t = \max(0,\, S_{t-1} + x_t - \mu_0 - k)$ detects small persistent shifts |
| Time above/below threshold | Fraction of window beyond a limit |
| Settling time, overshoot, rise time | Step-response descriptors for control loops |
| Cumulative exposure | Integral of a stress variable (for example thermal load) |
| Lag features | $x_{t-1}, x_{t-2}, \dots$ for autoregressive models |
| Differencing | $x_t - x_{t-1}$, or seasonal $x_t - x_{t-s}$, to remove trend/seasonality |
| Calendar/cycle encodings | $\sin(2\pi h/24)$, $\cos(2\pi h/24)$ for hour of day |

Control-loop signals benefit from **residual features**, such as the setpoint–process-variable error (mean, integral, max) and the controller output saturation fraction, which indicate degrading actuators or tuning.

---

### Multivariate and Cross-Sensor Features

CPS faults often appear as changes in relationships between sensors rather than in any single channel.

- **Correlation and covariance** across channels in a window (for example, motor current vs. torque).
- **Cross-correlation lag** between two sensors estimates transport delay (flow-to-temperature response) and its drift can indicate fouling.
- **Magnitude-squared coherence** $C_{xy}(f)=\frac{|P_{xy}(f)|^2}{P_{xx}(f)P_{yy}(f)}$ measures frequency-wise linear coupling, for example between vibration at two locations.
- **Ratios and differences** (inlet vs. outlet temperature, phase-to-phase current imbalance, axial vs. radial vibration).
- **Principal Component Analysis (PCA)** projections of multichannel data, with monitoring statistics:
  - Hotelling's $T^2 = (x-\mu)^\top S^{-1}(x-\mu)$ measures distance within the model subspace.
  - Squared Prediction Error (SPE/Q) $= \|x-\hat{x}\|^2$ measures the residual outside the subspace.
- **Mahalanobis distance** to the healthy-data distribution as a scalar health indicator.
- **Sensor fusion features** combine modalities (vibration + current + temperature + acoustic) with per-modality normalization before concatenation.

---

### Physics-Informed and Domain Features

Features derived from physical models are often the most transferable across machines.

- **Model residuals.** Compare measured output with a first-principles or identified model prediction, for example expected motor torque from current vs. measured torque, or energy balance in a heat exchanger. The residual is a feature, and its statistics indicate degradation.
- **Efficiency and performance indices.** Pump efficiency (hydraulic power / electrical power), coefficient of performance, specific energy consumption.
- **Normalization by operating conditions.** Divide vibration amplitude by load or speed-dependent baselines, or regress out operating variables and use the residual.
- **Kinematic features.** Gear mesh frequency $= z \cdot f_r$ (teeth count times shaft frequency), with sidebands at $f_r$.
- **Health indicators for prognostics.** Features chosen for monotonic trend with degradation. A common monotonicity metric is:

$$\text{Mon} = \frac{\left|\#(d>0) - \#(d<0)\right|}{N-1}, \quad d_i = h_{i+1} - h_i$$

where $h$ is the feature trajectory. Trendability (correlation with time) and prognosability (end-of-life variance relative to range) are other standard metrics.

---

### Event and Discrete Signal Features

PLC tags, alarms, and machine states are discrete signals that need different treatment.

| Feature | Description |
| --- | --- |
| State dwell time | Duration in each machine state per window |
| Transition counts | Number of state changes (for example idle→run) |
| Duty cycle | Fraction of time a signal is ON |
| Cycle time statistics | Mean, std, and drift of cycle duration |
| Alarm frequency and burstiness | Alarms per window and inter-arrival statistics |
| Time since last event | Recency features for maintenance or failure events |
| Sequence n-grams | Frequencies of short state sequences |
| Counters | Rate of counter increments (parts/min) |

Categorical machine IDs, recipes, and shifts should be encoded carefully (one-hot or embeddings). Beware of **shortcut learning**: a model that identifies the machine from a feature signature instead of the fault will not generalize to new machines.

---

### Choosing Feature Families

```mermaid
flowchart TD
    S["Sensor signal"] --> Q1{"Stationary within window?"}
    Q1 -->|"Yes"| A["Welch PSD, band power, time-domain statistics"]
    Q1 -->|"No"| Q2{"Transient or impulsive events?"}
    Q2 -->|"Yes"| B["Wavelets, STFT, envelope analysis, spectral kurtosis"]
    Q2 -->|"No"| C["Rolling statistics, trend, slope, CUSUM"]
    S --> Q3{"Rotating machinery with varying speed?"}
    Q3 -->|"Yes"| D["Order tracking and angular resampling"]
    Q3 -->|"No"| E["Fixed-time windows are sufficient"]
    S --> Q4{"Multiple coupled sensors?"}
    Q4 -->|"Yes"| F["Coherence, cross-correlation, PCA residuals"]
    Q4 -->|"No"| G["Single-channel features"]
```

Recommended starting features by sensor type:

| Sensor | Typical Rate | Starting Features |
| --- | --- | --- |
| Accelerometer (vibration) | 5–50 kHz | RMS, kurtosis, crest factor, band powers, envelope spectrum lines |
| Motor current / voltage | 1–20 kHz | RMS, THD, sideband amplitudes, Park's vector features |
| Acoustic emission | 100 kHz–MHz | Hit counts, energy, rise time, wavelet energies |
| Temperature | 0.1–10 Hz | Rolling mean, slope, EWMA, ambient-normalized residual |
| Pressure / flow | 1–1000 Hz | Rolling stats, pulsation spectrum peaks, residual to model |
| Encoder / position | 1–10 kHz | Tracking error stats, velocity/jerk, cycle time |
| PLC discrete tags | Event-driven | Dwell times, transitions, duty cycle, alarm rates |

---

### Practical Implementation

#### Example: Windowing and Hand-Crafted Features with NumPy/SciPy

The code below builds a synthetic bearing-vibration dataset (healthy vs. impulsive-fault signals) and extracts time-domain, spectral, envelope, and wavelet features.

```python
import numpy as np
import pandas as pd
import pywt
from scipy import signal, stats

rng = np.random.default_rng(0)
FS = 12_000          # sampling rate (Hz)
FR = 30.0            # shaft frequency (Hz)
BPFO = 107.0         # assumed outer-race defect frequency (Hz)


def synth_vibration(duration_s, faulty):
    n = int(duration_s * FS)
    t = np.arange(n) / FS
    x = (np.sin(2 * np.pi * FR * t)
         + 0.5 * np.sin(2 * np.pi * 2 * FR * t)
         + 0.3 * rng.standard_normal(n))
    if faulty:
        impulses = np.zeros(n)
        impulses[:: int(FS / BPFO)] = 1.0
        k = np.arange(200) / FS
        ring = np.exp(-800 * k) * np.sin(2 * np.pi * 3000 * k)  # resonance ringing
        x += 2.0 * signal.fftconvolve(impulses, ring, mode="same")
    return x


def bandpass_sos(low, high, fs, order=4):
    return signal.butter(order, [low, high], btype="bandpass", fs=fs, output="sos")


def make_windows(x, win, hop):
    n = (len(x) - win) // hop + 1
    idx = np.arange(win)[None, :] + hop * np.arange(n)[:, None]
    return x[idx]                                   # (n_windows, win)


def time_features(w):
    mean = w.mean(axis=1)
    std = w.std(axis=1, ddof=1)
    rms = np.sqrt((w ** 2).mean(axis=1))
    peak = np.abs(w).max(axis=1)
    mean_abs = np.abs(w).mean(axis=1)
    sqrt_amp = np.sqrt(np.abs(w)).mean(axis=1) ** 2
    wc = w - mean[:, None]
    zcr = (np.signbit(wc[:, 1:]) != np.signbit(wc[:, :-1])).mean(axis=1)
    return pd.DataFrame({
        "mean": mean, "std": std, "rms": rms, "peak": peak,
        "p2p": w.max(axis=1) - w.min(axis=1),
        "crest": peak / rms,
        "skew": stats.skew(w, axis=1),
        "kurt": stats.kurtosis(w, axis=1, fisher=False),
        "shape": rms / mean_abs,
        "impulse": peak / mean_abs,
        "clearance": peak / sqrt_amp,
        "zcr": zcr,
    })


def freq_features(w, fs, bands):
    f, pxx = signal.welch(w, fs=fs, nperseg=min(1024, w.shape[1]), axis=-1)
    df = f[1] - f[0]
    p = pxx / pxx.sum(axis=1, keepdims=True)
    centroid = (f[None, :] * p).sum(axis=1)
    out = {
        "spec_centroid": centroid,
        "spec_bw": np.sqrt((((f[None, :] - centroid[:, None]) ** 2) * p).sum(axis=1)),
        "spec_entropy": -(p * np.log2(p + 1e-12)).sum(axis=1) / np.log2(len(f)),
        "dom_freq": f[np.argmax(pxx, axis=1)],
    }
    total = pxx.sum(axis=1) * df
    for name, (lo, hi) in bands.items():
        m = (f >= lo) & (f < hi)
        out[f"relpow_{name}"] = pxx[:, m].sum(axis=1) * df / total
    return pd.DataFrame(out)


def envelope_features(w, fs, res_band, fault_freqs, tol=3.0):
    sos = bandpass_sos(*res_band, fs)
    wf = signal.sosfiltfilt(sos, w, axis=-1)       # offline: zero-phase
    env = np.abs(signal.hilbert(wf, axis=-1))
    env -= env.mean(axis=1, keepdims=True)
    spec = np.abs(np.fft.rfft(env * np.hanning(env.shape[1]), axis=1)) / env.shape[1]
    f = np.fft.rfftfreq(env.shape[1], 1 / fs)
    out = {}
    for name, f0 in fault_freqs.items():
        m = (f >= f0 - tol) & (f <= f0 + tol)
        out[f"env_{name}"] = spec[:, m].max(axis=1)
    return pd.DataFrame(out)


def wavelet_energy(w, wavelet="db4", level=4):
    rows = []
    for row in w:
        coeffs = pywt.wavedec(row, wavelet, level=level)   # [cA_L, cD_L, ..., cD_1]
        e = np.array([np.sum(c ** 2) for c in coeffs])
        rows.append(e / e.sum())
    cols = [f"wd_cA{level}"] + [f"wd_cD{l}" for l in range(level, 0, -1)]
    return pd.DataFrame(rows, columns=cols)


def extract(x, win=FS, hop=FS // 2):
    w = make_windows(x, win, hop)
    return pd.concat([
        time_features(w),
        freq_features(w, FS, {"low": (0, 200), "mid": (200, 2000), "high": (2000, 5000)}),
        envelope_features(w, FS, (2000, 4000), {"bpfo": BPFO, "bpfo2": 2 * BPFO}),
        wavelet_energy(w),
    ], axis=1)


# Build a labelled dataset with a "recording" (group) id for leakage-safe CV
frames = []
for rec in range(20):
    faulty = rec % 2
    feats = extract(synth_vibration(20, faulty))
    feats["label"] = faulty
    feats["recording"] = rec
    frames.append(feats)
data = pd.concat(frames, ignore_index=True)
print(data.shape)
```

**Output**

The exact values depend on the random seed and library versions. Qualitatively, `data` has one row per window and roughly 30 feature columns plus `label` and `recording`. The faulty recordings show higher `kurt`, `crest`, `relpow_high`, and `env_bpfo` than the healthy ones.

#### Example: Leakage-Safe Evaluation

Overlapping windows from the same recording are nearly identical, so a random split places near-duplicates in both train and test sets and inflates scores. Group by recording (or machine, or time block).

```python
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import GroupKFold, cross_val_score
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import RobustScaler

X = data.drop(columns=["label", "recording"])
y = data["label"]
groups = data["recording"]

pipe = Pipeline([
    ("scale", RobustScaler()),                  # fit inside each training fold only
    ("clf", RandomForestClassifier(n_estimators=300, random_state=0, n_jobs=-1)),
])

scores = cross_val_score(pipe, X, y, groups=groups,
                         cv=GroupKFold(n_splits=5), scoring="f1_macro")
print(scores.mean(), scores.std())
```

For forecasting or RUL tasks, use time-ordered splits (`TimeSeriesSplit`) with a gap between train and test windows at least as long as the longest lookback or lag used in the features.

#### Example: Automated Feature Extraction with tsfresh and TSFEL

Libraries can generate hundreds of candidate features. Their APIs and defaults change between versions, so check the installed version's documentation.

```python
# tsfresh: expects long format with columns id, time, value
from tsfresh import extract_features, select_features
from tsfresh.feature_extraction import MinimalFCParameters
from tsfresh.utilities.dataframe_functions import impute

X_all = extract_features(df_long, column_id="id", column_sort="time",
                         default_fc_parameters=MinimalFCParameters())
impute(X_all)                               # replace NaN/inf
X_sel = select_features(X_all, y_series)    # y_series indexed by id; hypothesis-test based

# TSFEL: domain-organized feature catalogue
import tsfel
cfg = tsfel.get_features_by_domain()        # statistical, temporal, spectral
X_tsfel = tsfel.time_series_features_extractor(
    cfg, signal_df, fs=12000, window_size=12000, overlap=0.5)
```

Automated extraction is useful for exploration, but large candidate sets raise the multiple-testing risk, increase edge cost, and often include redundant features. Prune before deployment.

#### Example: Streaming Features with Constant Memory

Edge devices often compute statistics incrementally. Welford's algorithm updates mean and variance in one pass and is numerically stable:

```python
class OnlineStats:
    """One-pass mean/variance (Welford). O(1) memory per channel."""
    def __init__(self):
        self.n, self.mean, self.m2 = 0, 0.0, 0.0

    def update(self, x):
        self.n += 1
        d = x - self.mean
        self.mean += d / self.n
        self.m2 += d * (x - self.mean)

    @property
    def var(self):
        return self.m2 / (self.n - 1) if self.n > 1 else 0.0

class EWMA:
    def __init__(self, alpha):
        self.alpha, self.s = alpha, None

    def update(self, x):
        self.s = x if self.s is None else self.alpha * x + (1 - self.alpha) * self.s
        return self.s
```

---

### Feature Selection and Dimensionality Reduction

Hundreds of candidate features per channel quickly outnumber labeled examples.

| Method | Type | Notes |
| --- | --- | --- |
| Variance threshold | Filter | Drops near-constant features |
| Correlation filter | Filter | Removes one of each highly correlated pair |
| Mutual information / ANOVA F | Filter | Univariate relevance to the label |
| Hypothesis-test selection with FDR control | Filter | Used by tsfresh |
| Recursive feature elimination | Wrapper | Costly but model-aware |
| L1 (Lasso) / elastic net | Embedded | Sparse linear selection |
| Tree-based importance | Embedded | Can be biased toward high-cardinality or correlated features |
| Permutation importance | Model-agnostic | Compute on held-out groups |
| PCA / ICA / PLS | Projection | Reduces dimension, but loses direct physical interpretability |
| Autoencoder bottleneck | Learned | Useful for unsupervised settings with plentiful healthy data |

For prognostics, rank features by monotonicity, trendability, and prognosability. For anomaly detection with few or no fault labels, prefer features with stable healthy-state distributions and large sensitivity to injected or known faults.

---

### Robustness, Generalization, and Validation Pitfalls

**Key Points**

- **Window leakage.** Overlapping windows from the same run must stay in the same fold.
- **Preprocessing leakage.** Fit scalers, imputers, PCA, and selectors inside the cross-validation pipeline.
- **Label leakage through time.** Features using future samples (centered or zero-phase filters, centered rolling windows) are invalid for real-time prediction.
- **Operating-condition confounding.** If faults were recorded at one speed and healthy data at another, the model learns speed. Balance conditions or normalize by them.
- **Machine-specific shortcuts.** Validate with leave-one-machine-out splits to estimate cross-asset generalization.
- **Sensor drift and replacement.** Monitor feature distributions for covariate shift (for example Population Stability Index or Kolmogorov–Smirnov tests) and plan recalibration.
- **Numerical issues.** Guard divisions (crest factor with zero RMS), log of zero (entropy), and NaN from constant windows.
- **Unit and scaling consistency.** Keep engineering units documented per channel. A unit change or gain setting silently shifts every amplitude feature.
- **Noise robustness.** Test feature stability by adding noise or varying sensor mounting and measuring feature variance.

---

### Deployment: Edge, Fog, and Cloud

**Data reduction example.** A triaxial accelerometer sampled at 12 kHz with 16-bit samples produces $12000 \times 3 \times 2 = 72{,}000$ bytes/s. Thirty 32-bit features per second occupy $30 \times 4 = 120$ bytes/s, a reduction of about $600\times$. Edge feature extraction therefore enables cloud analytics over constrained uplinks (OPC UA PubSub, MQTT/Sparkplug).

**Design considerations**

- **Compute budget.** FFT costs $O(N\log N)$ per window, and wavelet and EMD/VMD decompositions cost more. Microcontrollers may need fixed-point arithmetic and CMSIS-DSP-style libraries.
- **Latency.** Window length plus compute time sets the minimum detection delay.
- **Train–serve parity.** Use the same feature code (or a verified port) in training and on-device. Validate with golden test vectors that compare outputs across implementations within a numerical tolerance.
- **Feature store and metadata.** Version feature definitions (window length, filter coefficients, sample rate, units) and store them alongside model artifacts.
- **Streaming state.** Causal filters, rolling buffers, and online statistics must handle restarts, gaps, and sensor reconnects.
- **Security and integrity.** Treat features as untrusted input in adversarial settings, since sensor spoofing can manipulate features.
- **Standards.** Data modeling with OPC UA companion specifications and the Asset Administration Shell helps keep feature semantics consistent across systems.

---

### Best Practices Checklist

1. Define the task and the physical failure modes first, then choose features that reflect them.
2. Verify the sampling rate and anti-aliasing against the bandwidth of the phenomenon.
3. Start with a small, interpretable baseline (RMS, kurtosis, crest factor, band powers), then add complexity only when it improves held-out performance.
4. Choose window length and overlap deliberately, and align windows to process cycles when possible.
5. Use causal processing if the features will run in real time.
6. Normalize by operating condition when the physical effect of the condition is known.
7. Split data by recording, machine, or time block, and fit all data-dependent steps inside the training fold.
8. Record every preprocessing and feature parameter for reproducibility.
9. Monitor feature drift in production and schedule recalibration.
10. Prune features for the target hardware before deployment.

**Conclusion**

Feature engineering for sensor and signal data combines signal processing, statistics, and domain physics. Careful conditioning and windowing preserve the information in the signal, and the time, frequency, time-frequency, cross-channel, and physics-informed feature families expose different aspects of machine behavior. Leakage-aware validation makes the results trustworthy, and attention to causality, compute cost, and train–serve parity makes them deployable on the edge. These practices produce models that are accurate, explainable, and robust across the changing operating conditions of real CPS.

**Related Topics**

- Order tracking and angular resampling for variable-speed machinery
- Envelope analysis, cepstrum analysis, and spectral kurtosis (kurtogram) for fault diagnosis
- Wavelet packet decomposition and VMD/EMD parameter selection
- Health indicator construction and RUL prognostics metrics (monotonicity, trendability, prognosability)
- Anomaly detection with autoencoders and one-class models on engineered features
- Representation learning for time series (1-D CNNs, TCNs, self-supervised learning)
- Domain adaptation and transfer learning across machines
- Feature stores, MLOps, and drift monitoring for industrial ML
- TinyML and fixed-point feature extraction on microcontrollers
- Physics-informed machine learning and digital-twin residual features
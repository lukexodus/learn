## Sensor Noise Characterization and Allan Variance


### Overview

**Sensor noise characterization** is the process of identifying, quantifying, and modeling the random and systematic error components in a sensor's output so that estimators, controllers, and simulators can use realistic parameters. Datasheet values are typically incomplete: they depend on bandwidth, temperature, and test conditions, and they rarely describe long-term drift. **Allan variance (AVAR)** is a time-domain analysis technique, originally developed for characterizing oscillator frequency stability, that identifies which noise processes dominate a sensor's output at each averaging time. It is the standard tool for characterizing gyroscopes, accelerometers, and other inertial and drift-prone sensors, and it produces the parameters (noise density, bias instability, random-walk coefficients) that populate filter covariance matrices such as $Q$ and $R$.

**Key Points**

- A raw sensor signal is a sum of deterministic errors (bias, scale factor, misalignment) and stochastic errors (white noise, flicker noise, random walks).
- Allan variance separates stochastic noise types by their distinct power-law slopes on a log–log plot of Allan deviation versus averaging time $\tau$.
- The method requires a long, static (stationary) recording in a controlled environment, and the achievable resolution at large $\tau$ is limited by the record length.
- Extracted coefficients feed directly into IMU noise models used by Kalman filters, visual–inertial odometry, and simulators.
- Allan variance characterizes noise only. It does not identify deterministic errors, which must be calibrated separately.

### Anatomy of Sensor Error

| Error category | Examples | Nature | Typical handling |
| --- | --- | --- | --- |
| Constant bias (turn-on bias) | Zero-rate offset | Deterministic per power cycle | Calibration, online estimation |
| Scale-factor error | Gain deviation, nonlinearity | Deterministic, may be temperature dependent | Calibration |
| Misalignment / cross-axis | Non-orthogonal axes | Deterministic | Calibration matrix |
| Temperature effects | Bias and gain drift vs. temperature | Deterministic, slowly varying | Thermal compensation |
| White noise | Thermal, electronic, quantization | Stochastic | Covariance $R$ |
| Flicker (pink) noise | Bias instability | Stochastic | Bias state modeling |
| Random walk (of rate) | Bias drift | Stochastic | Bias state with driving noise |
| Quantization | Finite ADC resolution | Bounded, approximately uniform | Variance $\Delta^2/12$ |
| Outliers / spikes | EMI, saturation | Non-Gaussian | Gating, robust estimation |

A general measurement model for a gyroscope is:

$$\tilde{\omega}(t) = (I + S + M)\,\omega(t) + b(t) + n(t)$$

where $S$ is scale-factor error, $M$ is misalignment, $b(t)$ is a slowly varying bias, and $n(t)$ is white measurement noise. The bias is commonly modeled as:

$$\dot{b}(t) = w_b(t) \quad \text{(random walk)} \qquad \text{or} \qquad \dot{b}(t) = -\tfrac{1}{\tau_c}b(t) + w_b(t) \quad \text{(Gauss–Markov)}$$

### Noise Fundamentals for Characterization

Power spectral density (PSD) describes how noise power distributes over frequency. Several noise types in inertial sensors follow power laws:

$$S_\Omega(f) = \sum_{\alpha=-2}^{2} h_\alpha f^{\alpha}$$

| Noise type | PSD shape | Origin / interpretation |
| --- | --- | --- |
| Quantization noise | $\propto f^{2}$ | ADC resolution |
| Angle (velocity) random walk | $\propto f^{0}$ (white rate noise) | Thermal and electronic noise integrated by the output rate |
| Bias instability (flicker) | $\propto f^{-1}$ | Electronics flicker, defect-related fluctuation |
| Rate (acceleration) random walk | $\propto f^{-2}$ | Random walk of bias |
| Rate ramp | Deterministic $\propto t$ | Slow monotonic drift, thermal trends |

In the Allan variance literature (and IEEE Std 952 for fiber-optic gyros), the coefficients are named: $Q$ (quantization), $N$ (angle random walk, ARW), $B$ (bias instability), $K$ (rate random walk, RRW), and $R$ (rate ramp). For accelerometers the analogous quantity to ARW is *velocity random walk* (VRW).

### Allan Variance

#### Definition

Given a stationary recording of sensor output $\Omega_k$ sampled at period $t_0$ (sampling frequency $f_s = 1/t_0$), form non-overlapping clusters of $m$ consecutive samples with averaging time $\tau = m\,t_0$. Let $\bar{\Omega}_j(\tau)$ be the average of cluster $j$. The **Allan variance** is:

$$\sigma_A^2(\tau) = \frac{1}{2}\,\mathbb{E}\left[\left(\bar{\Omega}_{j+1}(\tau) - \bar{\Omega}_j(\tau)\right)^2\right]$$

The **Allan deviation (ADEV)** is $\sigma_A(\tau) = \sqrt{\sigma_A^2(\tau)}$. The factor $\tfrac{1}{2}$ makes the AVAR equal to the ordinary variance for white noise of unit-averaged cluster means. Using differences of adjacent averages, rather than deviations from a global mean, makes the estimator converge for processes with non-stationary or divergent variance (such as random walks), which is why it is preferred over the ordinary sample variance for drift analysis.

If the sensor reports an angle (integrated rate) $\theta_k$ instead of rate, the equivalent form uses second differences:

$$\sigma_A^2(\tau) = \frac{1}{2\tau^2}\,\mathbb{E}\left[\left(\theta_{k+2m} - 2\theta_{k+m} + \theta_k\right)^2\right]$$

#### Sample Estimators

With $K$ clusters of size $m$ from $N$ samples ($K = \lfloor N/m \rfloor$):

**Non-overlapping estimator:**

$$\hat{\sigma}_A^2(\tau) = \frac{1}{2(K-1)}\sum_{j=1}^{K-1}\left(\bar{\Omega}_{j+1} - \bar{\Omega}_j\right)^2$$

**Overlapping estimator** (uses all cluster start positions, giving better confidence for the same data):

$$\hat{\sigma}_A^2(\tau) = \frac{1}{2m^2(N-2m+1)}\sum_{k=1}^{N-2m+1}\left(\sum_{i=k}^{k+m-1}\left(\Omega_{i+m} - \Omega_i\right)\right)^2$$

The overlapping form is standard in practice. Related variants include the modified Allan variance (distinguishes white from flicker phase noise), the Hadamard variance (insensitive to linear drift), and the total variance (better confidence at long $\tau$). Which variant to choose depends on the application.

#### Statistical Confidence

The relative standard error of the non-overlapping estimate for white-noise-like data is approximately:

$$\frac{\sigma\left(\hat{\sigma}_A\right)}{\sigma_A} \approx \frac{1}{\sqrt{2\left(\frac{N}{m} - 1\right)}}$$

For example, at $\tau$ equal to one tenth of the record length ($N/m = 10$), the uncertainty is roughly 24%, and it grows for larger $\tau$. This is the reason the right side of an Allan deviation plot becomes noisy. A common rule of thumb is to trust the plot only up to $\tau$ of about one third to one tenth of the record length; the exact limit depends on the noise type and the confidence needed. Confidence intervals based on equivalent degrees of freedom (chi-square) are more rigorous than this approximation.

#### Relationship to the PSD

Allan variance is an integral transform of the PSD:

$$\sigma_A^2(\tau) = 4\int_0^{\infty} S_\Omega(f)\,\frac{\sin^4(\pi f \tau)}{(\pi f \tau)^2}\,df$$

The kernel $\sin^4(\pi f\tau)/(\pi f\tau)^2$ acts as a band-pass filter whose center frequency scales as $1/\tau$, so each $\tau$ probes a different frequency band. This explains why different power-law noise terms appear as distinct slopes.

### Identifying Noise Terms on the Allan Deviation Plot

For each power-law noise type, $\sigma_A(\tau)$ follows a straight line on a log–log plot:

| Noise type | ADEV slope | Model $\sigma_A^2(\tau)$ | Coefficient read-off |
| --- | --- | --- | --- |
| Quantization noise ($Q$) | $-1$ | $\dfrac{3Q^2}{\tau^2}$ | Evaluate the fitted line at $\tau = \sqrt{3}$: $\sigma_A = Q$ |
| Angle/velocity random walk ($N$) | $-\tfrac{1}{2}$ | $\dfrac{N^2}{\tau}$ | Fitted line at $\tau = 1$: $\sigma_A = N$ |
| Bias instability ($B$) | $0$ | $\dfrac{2B^2\ln 2}{\pi}$ (at the flat region) | $B = \sigma_{A,\min}/0.664$, since $\sqrt{2\ln 2/\pi} \approx 0.664$ |
| Rate random walk ($K$) | $+\tfrac{1}{2}$ | $\dfrac{K^2\tau}{3}$ | Fitted line at $\tau = 3$: $\sigma_A = K$ |
| Rate ramp ($R$) | $+1$ | $\dfrac{R^2\tau^2}{2}$ | Fitted line at $\tau = \sqrt{2}$: $\sigma_A = R$ |

The total Allan variance for independent noise sources is the sum of the individual contributions:

$$\sigma_A^2(\tau) = \frac{3Q^2}{\tau^2} + \frac{N^2}{\tau} + \frac{2\ln 2}{\pi}B^2 + \frac{K^2\tau}{3} + \frac{R^2\tau^2}{2}$$

```mermaid
flowchart LR
    A["Short tau<br/>slope -1: quantization<br/>slope -1/2: white noise (ARW/VRW)"] --> B["Minimum region<br/>slope 0: bias instability"]
    B --> C["Long tau<br/>slope +1/2: rate random walk<br/>slope +1: rate ramp / drift"]
```

In real data, adjacent regimes overlap, so the slopes are rarely clean and the fitted coefficients are estimates that depend on temperature, record length, and the fitting range chosen. The minimum of the curve is a practical estimate of bias instability, and the reported number is often quoted with the caveat that the 0.664 scaling assumes ideal flicker noise. Also note the plot contains no data at $\tau$ below one sampling period, and sensors with internal filtering can show a lower-than-expected slope at short $\tau$.

### Unit Conventions and Conversions

Careful unit handling is the most common source of errors when moving from Allan analysis to filter parameters.

| Quantity | Typical datasheet / Allan unit | SI-consistent unit |
| --- | --- | --- |
| Gyro ARW $N$ | deg/$\sqrt{\text{hr}}$ | rad/$\sqrt{\text{s}}$ |
| Gyro noise density $\sigma_g$ | deg/s/$\sqrt{\text{Hz}}$ | rad/s/$\sqrt{\text{Hz}}$ |
| Gyro bias instability $B$ | deg/hr | rad/s |
| Gyro RRW $K$ | deg/hr/$\sqrt{\text{hr}}$ | rad/s$^2$/$\sqrt{\text{Hz}}$ ≈ rad/s/$\sqrt{\text{s}}$ |
| Accelerometer VRW | m/s/$\sqrt{\text{hr}}$ | m/s/$\sqrt{\text{s}}$ = m/s$^{1.5}$ |
| Accelerometer noise density | $\mu g/\sqrt{\text{Hz}}$ | m/s$^2$/$\sqrt{\text{Hz}}$ |
| Accelerometer bias instability | $\mu g$ | m/s$^2$ |

Useful conversion facts:

- $1\ \text{deg/}\sqrt{\text{hr}} = \dfrac{\pi}{180}\cdot\dfrac{1}{60}\ \text{rad/}\sqrt{\text{s}} \approx 2.909\times10^{-4}\ \text{rad/}\sqrt{\text{s}}$ (since $\sqrt{3600\ \text{s}} = 60\sqrt{\text{s}}$).
- The one-sided PSD noise density $\sigma_g$ (per $\sqrt{\text{Hz}}$) and ARW $N$ (per $\sqrt{\text{s}}$) are numerically related: $N$ in rad/$\sqrt{\text{s}}$ equals $\sigma_g$ in rad/s/$\sqrt{\text{Hz}}$, since the white-noise ADEV is $\sigma_A(\tau) = \sigma_g/\sqrt{\tau}$ for a one-sided PSD. Definitions of "density" differ between vendors (one-sided vs. two-sided PSD), so confirm before use.
- $1\ g = 9.80665\ \text{m/s}^2$.

### From Allan Parameters to Filter Noise Models

For a gyro with white noise density $\sigma_g$ and bias random-walk density $\sigma_{bg}$ (both continuous-time), the discrete-time equivalents at sample period $\Delta t$ are:

$$\sigma_{g,d} = \frac{\sigma_g}{\sqrt{\Delta t}}, \qquad \sigma_{bg,d} = \sigma_{bg}\sqrt{\Delta t}$$

Mapping from Allan coefficients:

- $\sigma_g \leftarrow N$ (angle random walk, in rad/$\sqrt{\text{s}}$).
- $\sigma_{bg} \leftarrow K$ (rate random walk), used to drive the bias random-walk state.
- Bias instability $B$ is often approximated with a first-order Gauss–Markov process with variance $\sigma_{GM}^2 \approx B^2$ (a heuristic) and correlation time $\tau_c$ set near the $\tau$ at which the ADEV curve reaches its minimum. This is a modeling choice; the exact mapping from flicker noise to a finite-order Markov model is only an approximation.

The first-order Gauss–Markov discrete model is:

$$b_{k+1} = e^{-\Delta t/\tau_c}\,b_k + w_k, \qquad w_k \sim \mathcal{N}\left(0,\ \sigma_{GM}^2\left(1 - e^{-2\Delta t/\tau_c}\right)\right)$$

Many visual–inertial and inertial navigation packages use only the white-noise density and the bias random-walk density, often inflating both by a factor (commonly 2 to 10, a heuristic) to account for unmodeled effects such as vibration, temperature changes, and time-synchronization error.

### Sensor Characterization Procedure

```mermaid
flowchart TD
    A["Prepare rig<br/>rigid mount, isolated from vibration"] --> B["Stabilize<br/>power-on warm-up, controlled temperature"]
    B --> C["Record static data<br/>long duration, fixed sample rate"]
    C --> D["Preprocess<br/>remove gross outliers, check timestamps,<br/>note gaps and rate jitter"]
    D --> E["Compute overlapping Allan deviation<br/>log-spaced tau values"]
    E --> F["Identify slopes<br/>fit noise terms, bounded tau ranges"]
    F --> G["Extract coefficients<br/>Q, N, B, K, R with confidence bounds"]
    G --> H["Convert units, discretize,<br/>set filter Q and R"]
    H --> I["Validate<br/>simulate noise and compare ADEV,<br/>check filter consistency NIS/NEES"]
    I -->|"Mismatch"| D
```

**Recording guidelines**

- **Duration**: to observe bias instability and rate random walk, the record should be at least several times longer than the $\tau$ of the ADEV minimum. Many practitioners record several hours (commonly 2 to 24 h or more for tactical- and consumer-grade sensors); this depends on the device and the terms of interest.
- **Sampling rate**: record at the highest rate available (or the rate used in the application) without decimation artifacts. Note that onboard low-pass filtering shapes the short-$\tau$ region.
- **Environment**: keep the sensor stationary on a stable surface, minimize vibration and airflow, control or log temperature (temperature drift shows up as rate ramp or an apparent random walk), and use a stable power supply.
- **Orientation**: for accelerometers, gravity produces a large constant offset, which is acceptable since AVAR uses differences of averages, but tilt changes from settling mount can appear as drift. Characterize each axis.
- **Multiple runs**: repeat runs and power cycles to separate turn-on bias variation from in-run stability, and to gauge run-to-run variability of the coefficients.

### Implementation Examples

#### Overlapping Allan Deviation (NumPy)

```python
import numpy as np

def overlapping_allan_deviation(x, fs, m_list=None):
    """Overlapping Allan deviation of a rate signal x sampled at fs (Hz).
    Returns tau (s) and ADEV (same units as x)."""
    x = np.asarray(x, dtype=float)
    N = len(x)
    if m_list is None:
        m_max = N // 9                      # keep at least ~9 clusters
        m_list = np.unique(np.logspace(0, np.log10(m_max), 60).astype(int))

    # Cumulative sum for O(1) cluster averages: avg(k..k+m-1)
    csum = np.concatenate(([0.0], np.cumsum(x)))

    taus, adev = [], []
    for m in m_list:
        if N < 2 * m + 1:
            break
        means = (csum[m:] - csum[:-m]) / m           # all length-m window means
        diffs = means[m:] - means[:-m]               # adjacent-window differences
        avar = 0.5 * np.mean(diffs ** 2)
        taus.append(m / fs)
        adev.append(np.sqrt(avar))
    return np.array(taus), np.array(adev)
```

#### Estimating Noise Coefficients by Curve Fitting

```python
import numpy as np
from scipy.optimize import least_squares

def avar_model(tau, Q, N, B, K, R):
    return (3 * Q**2 / tau**2
            + N**2 / tau
            + (2 * np.log(2) / np.pi) * B**2
            + K**2 * tau / 3
            + R**2 * tau**2 / 2)

def fit_allan(tau, adev, p0=None):
    y = np.log(adev**2)                                   # fit in log domain

    def resid(p):
        p = np.abs(p)                                     # enforce non-negative coefficients
        model = avar_model(tau, *p) + 1e-30
        return np.log(model) - y

    p0 = p0 if p0 is not None else np.array([1e-6, 1e-4, 1e-5, 1e-7, 1e-9])
    sol = least_squares(resid, p0, method="trf")
    return dict(zip(["Q", "N", "B", "K", "R"], np.abs(sol.x)))
```

Fitting all five terms simultaneously is often ill-conditioned because terms trade off against one another. Common practice is to fit each term only in the $\tau$ range where its slope dominates, or to fix coefficients that are clearly absent (setting them to zero). Parameter estimates depend on the fitting weights and range.

#### Simulating Noise from Allan Parameters (for Validation)

```python
import numpy as np

def simulate_gyro_noise(n_samples, dt, sigma_g, sigma_bg, seed=0):
    """Discrete gyro noise: white noise + bias random walk.
    sigma_g  : white noise density  [unit/sqrt(Hz)]
    sigma_bg : bias random-walk density [unit/s/sqrt(Hz)]"""
    rng = np.random.default_rng(seed)
    white = rng.normal(0.0, sigma_g / np.sqrt(dt), n_samples)
    bias_steps = rng.normal(0.0, sigma_bg * np.sqrt(dt), n_samples)
    bias = np.cumsum(bias_steps)
    return white + bias

fs = 200.0
dt = 1.0 / fs
sim = simulate_gyro_noise(int(3600 * fs), dt, sigma_g=2e-4, sigma_bg=2e-6)

# tau, adev = overlapping_allan_deviation(sim, fs)
# The simulated ADEV should reproduce the -1/2 slope at short tau
# and the +1/2 slope at long tau, matching the input parameters.
```

Regenerating the ADEV from simulated noise and comparing with the measured curve is a direct check that the extracted parameters reproduce the observed behavior.

#### Unit Conversion Helpers

```python
import numpy as np

DEG_PER_SQRT_HR_TO_RAD_PER_SQRT_S = np.deg2rad(1.0) / 60.0
DEG_PER_HR_TO_RAD_PER_S = np.deg2rad(1.0) / 3600.0
UG_TO_MPS2 = 9.80665e-6

def arw_to_noise_density(arw_deg_sqrt_hr):
    """ARW (deg/sqrt(hr)) -> gyro noise density (rad/s/sqrt(Hz)),
    assuming the one-sided PSD convention."""
    return arw_deg_sqrt_hr * DEG_PER_SQRT_HR_TO_RAD_PER_SQRT_S
```

### Beyond Inertial Sensors

Allan variance is broadly applicable to any sensor whose output can be recorded under constant input:

| Sensor | Typical use of Allan analysis |
| --- | --- |
| Gyroscopes, accelerometers, IMUs | ARW/VRW, bias instability, RRW for INS and VIO |
| Magnetometers | Noise floor and drift; hard/soft-iron effects must be calibrated separately |
| Barometers, pressure sensors | Drift and noise floor for altitude estimation |
| Temperature and force/torque sensors | Zero drift, noise density |
| GNSS timing and oscillators (clocks) | Original application: frequency stability of atomic and crystal oscillators |
| Cameras | Fixed-pattern versus temporal noise (photon transfer curve is the more common tool) |
| LiDAR and range sensors | Static range noise, which is often modeled directly from sample statistics |

For sensors dominated by additive white noise and no drift, simple sample statistics (mean, variance, autocorrelation, PSD) are sufficient. Allan variance adds value when drift, flicker noise, or long-term stability determines system performance.

### Complementary Characterization Methods

| Method | What it reveals | Notes |
| --- | --- | --- |
| Sample mean and variance | Bias and white noise variance | Only valid over short intervals if drift is present |
| Histogram / Q–Q plot | Gaussianity, heavy tails, quantization | Detects outliers and non-Gaussian noise |
| Autocorrelation function | Correlation time, coloration | Sensitive to non-stationarity |
| Welch PSD estimate | Spectral shape, tones (vibration, EMI, aliasing) | Complements Allan variance, offers frequency-domain identification |
| Temperature sweep | Bias and scale factor vs. temperature | Use thermal chamber; fit polynomial compensation |
| Multi-position / turntable tests | Scale factor, misalignment, g-sensitivity | Deterministic calibration |
| Innovation-based tuning | Consistency of noise parameters in the running filter | NIS/NEES tests validate the final parameters |

### Architecture and Design Guidance

```mermaid
flowchart TD
    LOG["Static logs<br/>(per sensor, per unit)"] --> PIPE["Characterization pipeline<br/>Allan, PSD, histograms"]
    TEMP["Temperature logs"] --> PIPE
    PIPE --> DB["Noise parameter database<br/>versioned, per sensor ID,<br/>temp range, sample rate, date"]
    DB --> CFG["Estimator configuration<br/>Q, R, bias models"]
    CFG --> EST["Runtime estimator<br/>(EKF / factor graph / VIO)"]
    EST --> MON["Consistency monitor<br/>NIS, NEES, innovation whiteness"]
    MON -->|"Drift from stored model"| PIPE
```

- Store noise parameters **per physical unit**, since units of the same model vary, and record metadata (sensor ID, firmware and filter settings, sample rate, temperature range, date).
- Prefer **continuous-time densities** in configuration and derive discrete covariances from actual timestamp deltas at runtime, so a change in sample rate does not silently invalidate the parameters.
- Re-characterize when sensor firmware, digital filtering, mounting, or thermal environment changes.
- Make the analysis reproducible by version-controlling scripts, fit ranges, and raw logs.
- Validate the final parameters by running the estimator on real dynamic data and checking consistency metrics, rather than trusting the static analysis alone.

### Practical Considerations

**Static versus operational noise**

- Static Allan analysis captures intrinsic sensor noise only. In operation, vibration, motor EMI, thermal transients, and mounting compliance add noise. Filters therefore typically use inflated values, tuned against dynamic data.

**Temperature and environmental drift**

- Temperature changes during a long recording can dominate the right side of the plot as a rate-ramp-like or random-walk-like term. Logging temperature and regressing it out (or running in a thermally stable enclosure) helps separate thermal drift from intrinsic noise.

**Sampling, filtering, and aliasing**

- Digital low-pass filtering inside the sensor correlates adjacent samples and lowers the apparent short-$\tau$ noise, so ARW extracted from a filtered stream applies to that bandwidth only. Decimated data may alias high-frequency noise.

**Timestamp quality**

- Jittery or irregular timestamps distort the averaging clusters. Resample to a uniform grid or verify that sample timing is stable before analysis.

**Non-Gaussian and non-stationary behavior**

- Allan variance reports second-moment behavior and cannot detect non-Gaussianity, spikes, or regime changes on its own. Inspect histograms and time-domain plots, and remove or flag glitches before computing.

**Multi-axis and cross-correlation**

- Axes may share noise sources (a common power rail, thermal coupling). Per-axis Allan analysis ignores cross-correlations, which can matter for the full covariance matrix; the cross-Allan variance or a joint analysis can quantify them.

**Statistical uncertainty of extracted values**

- Report coefficients with confidence intervals, not single numbers, and treat values at large $\tau$ as low confidence. Behavior may vary between units and runs.

### Common Pitfalls

- **Recording too short a dataset**, leaving the bias instability and random-walk regions unresolved or dominated by estimation noise.
- **Moving or vibrating sensor during recording**, which invalidates the stationarity assumption.
- **Ignoring temperature**, and attributing thermal drift to intrinsic bias instability.
- **Unit errors** (deg/hr vs. rad/s, per $\sqrt{\text{hr}}$ vs. per $\sqrt{\text{s}}$, one-sided vs. two-sided PSD).
- **Using the continuous-time density as a discrete standard deviation** without dividing by $\sqrt{\Delta t}$.
- **Over-reading a single slope** in a region where several noise types overlap, giving a biased coefficient.
- **Fitting all five terms freely**, producing unstable, non-unique coefficients.
- **Trusting the datasheet number** without validating it against the intended bandwidth and conditions.
- **Assuming Allan-variance parameters fully describe the sensor**, forgetting scale factor, misalignment, g-sensitivity, and nonlinearity.
- **Using the biased Allan variance from too few clusters**, or including the noisy long-$\tau$ tail in fits.
- **Setting filter covariances directly from static values** with no allowance for operational conditions, leading to overconfident estimates.

### Conclusion

Sensor noise characterization converts a sensor's behavior into parameters an estimator can use, and Allan variance is the principal tool for doing so for drift-prone sensors such as gyroscopes and accelerometers. By averaging over a range of cluster times and examining the log–log slope of the Allan deviation, one can separate quantization noise, angle or velocity random walk, bias instability, rate random walk, and rate ramp, and read off coefficients that map directly to filter noise densities. Reliable results depend on long stationary recordings, controlled temperature, careful unit handling, appropriate fitting ranges, and validation against dynamic data with consistency metrics. The extracted values describe intrinsic sensor noise under the test conditions and should be treated as starting points, adjusted for operational effects, and re-verified as hardware and environment change.

**Related Topics**

- IMU Calibration (Scale Factor, Misalignment, Temperature Compensation)
- Stochastic Processes and Noise Models
- Kalman Filter Tuning and Consistency Testing (NEES/NIS)
- Visual–Inertial Odometry and Inertial Navigation Error Growth
- Power Spectral Density Estimation (Welch, Periodogram)
- Modified Allan, Hadamard, and Total Variance
- Gauss–Markov Processes and Bias Modeling
- Sensor Fusion and Covariance Intersection
- Robust Estimation and Outlier Rejection
- Sensor Simulation and Synthetic Noise Generation
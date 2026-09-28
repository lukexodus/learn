## Statistical Process Control


### Overview

Statistical Process Control (SPC) is a methodology for monitoring a process over time to distinguish **common-cause variation** (natural, inherent process noise) from **special-cause variation** (an assignable, correctable deviation signaling that something has changed). In predictive maintenance, SPC is the classical statistical foundation for condition monitoring: it provides the control charts, control limits, and out-of-control detection rules that underlie many modern anomaly-detection and early-fault-warning systems.

### Key Points

- SPC assumes a process that is "in control" produces measurements from a stable distribution with constant mean and variance; deviations from this stability are the signal of interest.
- The core tool is the **control chart**: a time-ordered plot of a process statistic with a centerline and upper/lower control limits.
- In PdM, SPC is applied to condition-monitoring indicators (vibration RMS, temperature, current draw, oil particle count) to detect the onset of degradation before it becomes a functional failure.
- SPC is fundamentally about detecting a **change point** in a process, which connects it directly to fault-onset detection in machinery health monitoring.

### Common-Cause vs. Special-Cause Variation

**Key Points**

- Common-cause variation is the aggregate effect of many small, unavoidable sources of noise (sensor precision, minor load fluctuations, ambient temperature) and is present even in a healthy, well-functioning process.
- Special-cause variation arises from a specific, identifiable event (a developing fault, an operator error, a component change) and is the actionable signal SPC is designed to detect.
- A process exhibiting only common-cause variation is termed "in statistical control"; the goal of SPC is to detect the moment a process leaves this state.

### Control Chart Fundamentals

A standard Shewhart control chart plots a sample statistic $\bar{x}$ (or individual value $x$) against control limits set at:

$$UCL = \mu_0 + k\sigma_0, \qquad LCL = \mu_0 - k\sigma_0$$

where $\mu_0$ and $\sigma_0$ are the in-control process mean and standard deviation (estimated from historical "Phase I" baseline data), and $k$ is conventionally set to 3 (the "3-sigma" limits), balancing false-alarm rate against detection sensitivity.

**Key Points**

- Under the assumption of Normally distributed, independent observations, 3-sigma limits give an in-control false-alarm probability of approximately 0.27% per point — a well-established, standard result of the Normal distribution's tail probabilities.
- Control limits are statistically derived from process data, not to be confused with **specification limits**, which are externally imposed engineering tolerances; conflating the two is a common and consequential error.

### Common Control Chart Types

| Chart | Statistic Monitored | Typical PdM Use Case |
| --- | --- | --- |
| $\bar{X}$-R chart | Subgroup mean and range | Batch process monitoring (e.g., periodic calibration checks) |
| I-MR (Individuals-Moving Range) | Single measurement + moving range | Continuous sensor streams sampled infrequently (no natural subgroups) |
| p-chart / np-chart | Proportion/count of defectives | Fraction of failed units per batch, binary fault flags |
| c-chart / u-chart | Count of defects (per unit/area) | Number of fault alarms per shift, defects per inspection |
| CUSUM | Cumulative sum of deviations from target | Detecting small, sustained shifts (early-stage degradation) |
| EWMA | Exponentially weighted moving average | Detecting small shifts while smoothing sensor noise |

### Individuals-Moving Range (I-MR) Chart — The PdM Workhorse

**Key Points**

- Most continuously streamed condition-monitoring data (one reading per asset per time interval, no natural subgroup) is best suited to an I-MR chart rather than $\bar{X}$-R, which requires rational subgroups.
- The moving range $MR_i = |x_i - x_{i-1}|$ estimates short-term variability, from which $\sigma_0$ is estimated as $\overline{MR}/d_2$, with $d_2 = 1.128$ for $n=2$ — a standard constant from control-chart theory tables.

**Example**

```python
import numpy as np

def imr_chart(x, historical_baseline=None):
    """
    Build an Individuals-Moving Range control chart.
    If historical_baseline is provided, use it to estimate in-control mu/sigma (Phase I);
    otherwise estimate from x itself.
    """
    baseline = historical_baseline if historical_baseline is not None else x
    mu0 = np.mean(baseline)
    mr = np.abs(np.diff(baseline))
    mr_bar = np.mean(mr)
    d2 = 1.128  # standard control-chart constant for n=2 moving range
    sigma0 = mr_bar / d2

    ucl = mu0 + 3 * sigma0
    lcl = mu0 - 3 * sigma0

    out_of_control = np.where((x > ucl) | (x < lcl))[0]
    return mu0, sigma0, ucl, lcl, out_of_control

# Example: bearing vibration RMS readings (mm/s), one per hour
baseline_readings = np.random.normal(2.0, 0.15, 500)   # healthy baseline
new_readings = np.concatenate([np.random.normal(2.0, 0.15, 50),
                                 np.random.normal(2.8, 0.2, 20)])  # onset of fault

mu0, sigma0, ucl, lcl, oc_idx = imr_chart(new_readings, historical_baseline=baseline_readings)
print(f"UCL={ucl:.3f}, LCL={lcl:.3f}, out-of-control points at indices: {oc_idx}")
```

### CUSUM and EWMA — Detecting Small Sustained Shifts

**Key Points**

- Shewhart-type charts (including I-MR) are relatively insensitive to small, gradual shifts — precisely the signature of early-stage degradation — because they only react to points crossing a fixed limit.
- **CUSUM** accumulates deviations from a target value, making it far more sensitive to small persistent shifts:

$$C_i^+ = \max(0, \, C_{i-1}^+ + (x_i - \mu_0 - K)), \qquad C_i^- = \max(0, \, C_{i-1}^- + (\mu_0 - K - x_i))$$

where $K$ (the "slack" or reference value) is typically set to half the shift magnitude to detect, and an alarm triggers when $C_i^+$ or $C_i^-$ exceeds a decision interval $H$.

- **EWMA** applies exponentially decaying weight to past observations, giving a tunable trade-off between noise-smoothing and responsiveness:

$$z_i = \lambda x_i + (1-\lambda) z_{i-1}, \quad 0 < \lambda \leq 1$$

with control limits $\mu_0 \pm L\sigma_0\sqrt{\frac{\lambda}{2-\lambda}\left[1-(1-\lambda)^{2i}\right]}$.

- Both CUSUM and EWMA are strong candidates for early fault detection in PdM precisely because incipient degradation typically manifests as a small, sustained mean shift rather than a single large spike.

**Example**

```python
import numpy as np

def ewma_chart(x, mu0, sigma0, lam=0.2, L=3.0):
    """EWMA control chart with time-varying control limits."""
    z = np.zeros(len(x))
    z[0] = mu0
    for i in range(1, len(x)):
        z[i] = lam * x[i] + (1 - lam) * z[i-1]

    i_arr = np.arange(1, len(x) + 1)
    limit_factor = sigma0 * L * np.sqrt((lam / (2 - lam)) * (1 - (1 - lam) ** (2 * i_arr)))
    ucl = mu0 + limit_factor
    lcl = mu0 - limit_factor

    alarms = np.where((z > ucl) | (z < lcl))[0]
    return z, ucl, lcl, alarms

z, ucl, lcl, alarms = ewma_chart(new_readings, mu0=2.0, sigma0=sigma0, lam=0.2)
print(f"EWMA alarm first triggered at index: {alarms[0] if len(alarms) else 'none'}")
```

### Western Electric / Nelson Rules for Pattern Detection

**Key Points**

- Beyond simple control-limit violations, a set of supplementary pattern rules (commonly the Western Electric Rules or Nelson Rules) detect non-random patterns that indicate an out-of-control process even while all points remain within the 3-sigma limits — e.g., 8 consecutive points on the same side of the centerline, or 2 of 3 consecutive points beyond 2-sigma.
- These rules increase sensitivity to gradual trends and shifts at the cost of a higher false-alarm rate, requiring a deliberate sensitivity/specificity trade-off in system design.

### SPC-Based PdM Monitoring Workflow

```mermaid
flowchart TD
    A[Condition-monitoring sensor stream] --> B[Phase I: Establish healthy baseline]
    B --> C[Estimate mu0, sigma0 from baseline data]
    C --> D[Select chart type: I-MR / CUSUM / EWMA]
    D --> E[Phase II: Monitor new data against control limits]
    E --> F{Point or pattern violates rules?}
    F -->|No| E
    F -->|Yes| G[Flag special-cause: candidate fault onset]
    G --> H[Root-cause investigation / work order trigger]
    H --> I[Re-baseline if process legitimately shifted]
```

### Multivariate SPC

**Key Points**

- Modern condition-monitoring systems typically track many correlated sensor channels simultaneously; applying univariate charts independently to each inflates the overall false-alarm rate and ignores cross-channel correlation structure.
- **Hotelling's $T^2$ statistic** generalizes the univariate z-score to multiple correlated variables:

$$T^2 = (\mathbf{x} - \boldsymbol{\mu}_0)^T \Sigma_0^{-1} (\mathbf{x} - \boldsymbol{\mu}_0)$$

where $\Sigma_0$ is the in-control covariance matrix, with an out-of-control signal when $T^2$ exceeds a threshold derived from the F-distribution.

- Multivariate Statistical Process Control (MSPC), often combined with Principal Component Analysis (PCA) to reduce dimensionality first, is the standard extension for high-dimensional sensor fusion in modern PdM systems.

### Process Capability Analysis

**Key Points**

- Once a process is confirmed in control, capability indices quantify how well it meets specification limits: $C_p = \frac{USL - LSL}{6\sigma}$ and $C_{pk} = \min\left(\frac{USL - \mu}{3\sigma}, \frac{\mu - LSL}{3\sigma}\right)$.
- $C_{pk}$ accounts for process centering, whereas $C_p$ does not — a process can have high $C_p$ but poor $C_{pk}$ if it is off-center relative to specification limits.
- These indices are conventionally used for manufacturing quality but apply equally to asset health indicators with defined acceptable operating bands.

### Common Pitfalls

- Applying standard control limits to autocorrelated data (common in high-frequency sensor streams) without adjustment, which violates the independence assumption underlying the false-alarm-rate calculations and produces excessive false alarms.
- Using specification limits in place of statistically derived control limits, conflating "meets requirements" with "is statistically stable."
- Re-baselining $\mu_0/\sigma_0$ after every alarm without root-cause investigation, which can mask a genuine, gradually developing fault as the new "normal."
- Selecting a Shewhart-only charting approach when the failure mode of interest is a slow drift, where CUSUM/EWMA are markedly more sensitive.

**Next Steps**

- CUSUM and EWMA Tuning for Early Fault Detection
- Multivariate SPC with PCA-Based Hotelling's T² and SPE Charts
- Autocorrelation-Adjusted Control Charts for Sensor Data
- Change-Point Detection Methods (Bayesian Online Change-Point Detection)
- Process Capability Analysis and Six Sigma Metrics
- Stochastic Processes for Degradation Modeling
- Anomaly Detection Thresholding for Condition Monitoring Systems
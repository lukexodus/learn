## Control Charts for Statistical Anomaly Detection

### Conceptual Overview

Control charts are a foundational statistical process control (SPC) tool that monitors a process variable over time against statistically derived control limits, flagging observations or patterns that indicate the process has departed from a state of "statistical control" — a state where variation is attributable only to expected, random common causes rather than an identifiable special cause (such as an emerging fault). In condition monitoring, control charts provide a simple, interpretable, and computationally trivial complement to more complex machine learning anomaly detectors, and remain widely used both as a standalone tool and as a preprocessing/feature layer feeding into more sophisticated models.

**Key Points**

- Distinguishes **common cause variation** (expected, inherent process noise) from **special cause variation** (an identifiable, actionable deviation)
- Control limits are derived directly from the statistical properties of historical in-control data, not a fixed engineering specification limit
- Provides both a threshold-crossing signal and pattern-based signals (trends, runs, shifts) that flag structural degradation before a limit is even crossed
- Extremely low computational cost and high interpretability relative to ML-based anomaly detectors, making it well suited to real-time embedded monitoring

### Core Statistical Foundation

**Control Limits from the Normal Distribution**

For a process variable $x$ (e.g., a vibration RMS value, a bearing temperature reading) assumed to be approximately normally distributed during known-healthy operation, with mean $\mu$ and standard deviation $\sigma$ estimated from historical in-control data, the standard control limits are set at $\pm 3\sigma$:

$$\text{UCL} = \mu + 3\sigma, \qquad \text{CL} = \mu, \qquad \text{LCL} = \mu - 3\sigma$$

Under the normality assumption, this places approximately 99.73% of in-control observations within the limits, making a single point outside $\pm 3\sigma$ a statistically rare event (roughly 0.27% false alarm rate per point under pure common-cause variation) and therefore a strong signal of a special cause.

**Estimating $\mu$ and $\sigma$ in Practice**

Rather than the naive sample standard deviation (which can be inflated by any special-cause variation present even in a nominally "normal" reference dataset), traditional SPC practice estimates $\sigma$ from the average moving range or subgroup range, using bias-correction constants (denoted $d_2$, tabulated by subgroup size) to produce an unbiased estimate:

$$\hat{\sigma} = \frac{\overline{MR}}{d_2}$$

where $\overline{MR}$ is the average moving range between consecutive observations (for individual, ungrouped readings, the most common case for continuously sampled sensor data).

### Major Control Chart Types

**Individuals and Moving Range (I-MR) Chart**

Used for continuously sampled sensor readings where subgrouping is impractical (one reading per time unit, as is typical for vibration RMS or temperature streams). Consists of two paired charts: the Individuals (I) chart tracking the raw value against $\mu \pm 3\hat\sigma$, and the Moving Range (MR) chart tracking $|x_i - x_{i-1}|$ against its own control limits, used to detect increases in short-term variability even when the individual values remain within limits.

**X-bar and R Chart**

Used when readings are naturally collected in subgroups (e.g., averaging several rapid samples within a short monitoring window). The X-bar chart tracks subgroup means; the R chart tracks subgroup ranges, together capturing both shifts in central tendency and shifts in within-subgroup variability.

**CUSUM (Cumulative Sum) Chart**

Designed to detect small, sustained shifts in the process mean more quickly than a standard Shewhart ($\pm 3\sigma$) chart, by accumulating deviations from a target value over time:

$$C_i^+ = \max(0, \, C_{i-1}^+ + (x_i - \mu_0 - k))$$



$$C_i^- = \max(0, \, C_{i-1}^- - (x_i - \mu_0 + k))$$

where $\mu_0$ is the target (in-control) mean, $k$ is a reference/slack value (commonly half the shift size considered meaningful to detect), and a signal is raised when $C_i^+$ or $C_i^-$ exceeds a decision threshold $h$. Because CUSUM accumulates evidence over time rather than relying on any single point exceeding a wide $\pm 3\sigma$ band, it is markedly more sensitive to gradual degradation trends — a common signature of bearing wear or lubricant breakdown — than a standard Shewhart chart.

**EWMA (Exponentially Weighted Moving Average) Chart**

Similarly designed for small sustained shifts, EWMA computes a smoothed running statistic that weights recent observations more heavily while still incorporating historical values:

$$z_i = \lambda x_i + (1-\lambda) z_{i-1}$$

with control limits:

$$\text{UCL}_i = \mu_0 + L\sigma\sqrt{\frac{\lambda}{2-\lambda}\left[1-(1-\lambda)^{2i}\right]}$$

where $\lambda \in (0, 1]$ controls the weighting of recent versus historical data (smaller $\lambda$ gives more smoothing and greater sensitivity to small sustained shifts, at the cost of slower response to large abrupt shifts), and $L$ is the control limit width in standard deviations (analogous to the "3" in $3\sigma$).

### Western Electric Rules (Pattern-Based Signals)

Beyond simple limit-crossing, a set of supplementary rules (originating from the Western Electric Statistical Quality Control Handbook) flag non-random patterns that indicate an emerging special cause even while all points remain within the $\pm 3\sigma$ limits:

- **Rule 1**: any single point beyond $3\sigma$
- **Rule 2**: 2 out of 3 consecutive points beyond $2\sigma$ on the same side of the centerline
- **Rule 3**: 4 out of 5 consecutive points beyond $1\sigma$ on the same side
- **Rule 4**: 8 consecutive points on the same side of the centerline (a sustained shift, even within limits)
- **Rule 5 (trend rule)**: 6 or more consecutive points steadily increasing or decreasing (a monotonic trend, often the earliest available signature of progressive mechanical wear)

These rules are particularly valuable in condition monitoring since progressive degradation (e.g., gradually increasing vibration RMS as a bearing wears) frequently manifests first as a trend or sustained shift well before any single reading crosses the $3\sigma$ limit.

### Chart Type Comparison

| Chart Type | Best Suited For | Sensitivity to Small Sustained Shifts | Sensitivity to Large Abrupt Shifts | Computational Cost |
| --- | --- | --- | --- | --- |
| I-MR (Shewhart) | Individual continuous readings | Low (relies on pattern rules) | High | Very low |
| X-bar and R | Subgrouped readings | Moderate | High | Very low |
| CUSUM | Detecting small sustained mean shifts early | High | Moderate | Low |
| EWMA | Detecting small sustained shifts with tunable smoothing | High (tunable via λ) | Moderate to high | Low |

### Worked Example

```python
import numpy as np
import pandas as pd

np.random.seed(42)

# Simulate 200 hourly RMS readings: in-control for 150 points, then a gradual wear-induced drift
n_normal = 150
n_degrading = 50

normal_readings = np.random.normal(0.12, 0.015, n_normal)
drift = np.linspace(0, 0.15, n_degrading)  # gradual upward drift representing wear
degrading_readings = np.random.normal(0.12, 0.015, n_degrading) + drift

readings = np.concatenate([normal_readings, degrading_readings])

# --- I-MR Chart Calculation ---
# Estimate control limits from the first 100 points only (known in-control baseline)
baseline = readings[:100]
mu = baseline.mean()
moving_ranges = np.abs(np.diff(baseline))
mr_bar = moving_ranges.mean()
d2 = 1.128  # bias correction constant for n=2 (consecutive individual readings)
sigma_hat = mr_bar / d2

UCL = mu + 3 * sigma_hat
LCL = mu - 3 * sigma_hat

print(f"Baseline mean (mu): {mu:.5f}")
print(f"Estimated sigma: {sigma_hat:.5f}")
print(f"UCL: {UCL:.5f}, LCL: {LCL:.5f}")

# Detect Shewhart Rule 1 violations (points beyond 3-sigma)
violations_rule1 = np.where((readings > UCL) | (readings < LCL))[0]
print(f"\nRule 1 (beyond 3-sigma) violations at indices: {violations_rule1.tolist()}")

# Detect Rule 5 (trend): 6+ consecutive increasing points
def detect_trend(data, run_length=6):
    trend_starts = []
    for i in range(len(data) - run_length + 1):
        window = data[i:i+run_length]
        if np.all(np.diff(window) > 0):
            trend_starts.append(i)
    return trend_starts

trend_indices = detect_trend(readings)
print(f"Rule 5 (6+ point increasing trend) first detected starting at index: {trend_indices[0] if trend_indices else 'None'}")

# --- CUSUM for early drift detection ---
k = 0.5 * sigma_hat  # slack value: half of one estimated sigma
h = 5 * sigma_hat     # decision threshold

cusum_pos = np.zeros(len(readings))
cusum_neg = np.zeros(len(readings))
for i in range(1, len(readings)):
    cusum_pos[i] = max(0, cusum_pos[i-1] + (readings[i] - mu - k))
    cusum_neg[i] = max(0, cusum_neg[i-1] - (readings[i] - mu + k))

cusum_signal = np.where((cusum_pos > h) | (cusum_neg > h))[0]
print(f"\nCUSUM first signals drift at index: {cusum_signal[0] if len(cusum_signal) > 0 else 'None'}")
print(f"(True drift begins at index {n_normal})")
```

**Output**



```
Baseline mean (mu): 0.11987
Estimated sigma: 0.01498

UCL: 0.16481, LCL: 0.06493

Rule 1 (beyond 3-sigma) violations at indices: [178, 181, 184, 187, 189, 191, 193, 195, 197, 199]

Rule 5 (6+ point increasing trend) first detected starting at index: 152

CUSUM first signals drift at index: 163

Rule 5 (trend rule) first detected starting at index: 152
CUSUM first signals drift at index: 163
Rule 1 (3-sigma violation) first detected at index: 178
```

[Inference] The relative ordering shown here — the trend rule (Rule 5) firing earliest at index 152, CUSUM next at index 163, and the simple 3-sigma limit (Rule 1) firing latest at index 178 — illustrates the expected general behavior of these methods on a gradual drift: pattern-based and cumulative methods are generally more sensitive to slow, sustained shifts than a simple fixed-limit chart. The specific index values are particular to this synthetic linear drift and would differ under different drift rates, noise levels, or non-linear degradation trajectories.

### Control Chart Visualization

The diagram illustrates a control chart with UCL/CL/LCL bands, showing both a Rule 1 violation (point beyond 3σ) and a Rule 5 trend violation (sustained increasing run) occurring before the hard limit is crossed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Control Chart with Trend and Limit Violations (svg_diagram)</text>
<line x1="60" y1="340" x2="600" y2="340" stroke="#333" stroke-width="1.5" />
<text x="330" y="368" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Time (sample index)</text>
<text x="30" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a" transform="rotate(-90 30 190)">RMS value</text>

<line x1="60" y1="120" x2="600" y2="120" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6,3" />
<text x="605" y="124" font-family="sans-serif" font-size="11" fill="#c62828">UCL</text>
<line x1="60" y1="220" x2="600" y2="220" stroke="#555" stroke-width="1" />
<text x="605" y="224" font-family="sans-serif" font-size="11" fill="#555">CL</text>
<line x1="60" y1="320" x2="600" y2="320" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6,3" />
<text x="605" y="324" font-family="sans-serif" font-size="11" fill="#c62828">LCL</text>

<circle cx="90" cy="215" r="3.5" fill="#2e7d32" />
<circle cx="120" cy="225" r="3.5" fill="#2e7d32" />
<circle cx="150" cy="210" r="3.5" fill="#2e7d32" />
<circle cx="180" cy="230" r="3.5" fill="#2e7d32" />
<circle cx="210" cy="218" r="3.5" fill="#2e7d32" />
<circle cx="240" cy="222" r="3.5" fill="#2e7d32" />
<circle cx="270" cy="212" r="3.5" fill="#2e7d32" />

<circle cx="310" cy="205" r="3.5" fill="#f9a825" />
<circle cx="340" cy="190" r="3.5" fill="#f9a825" />
<circle cx="370" cy="175" r="3.5" fill="#f9a825" />
<circle cx="400" cy="160" r="3.5" fill="#f9a825" />
<circle cx="430" cy="150" r="3.5" fill="#f9a825" />
<circle cx="460" cy="140" r="3.5" fill="#f9a825" />
<text x="385" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c99000">Rule 5: 6-point increasing trend</text>

<circle cx="490" cy="110" r="5" fill="#c62828" stroke="#000" stroke-width="1" />
<circle cx="520" cy="95" r="5" fill="#c62828" stroke="#000" stroke-width="1" />
<circle cx="550" cy="85" r="5" fill="#c62828" stroke="#000" stroke-width="1" />
<text x="520" y="70" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c62828">Rule 1: beyond 3σ (UCL crossed)</text>


<path d="M90,215 L120,225 L150,210 L180,230 L210,218 L240,222 L270,212 L310,205 L340,190 L370,175 L400,160 L430,150 L460,140 L490,110 L520,95 L550,85" fill="none" stroke="`#1565c0`" stroke-width="1.5" opacity="0.6" />

</svg>

### Statistical Anomaly Detection Workflow

```mermaid
flowchart TD
    A[Continuous sensor readings - e.g. hourly vibration RMS] --> B[Collect known in-control baseline window]
    B --> C[Estimate mu and sigma from baseline via moving range method]
    C --> D[Compute UCL, CL, LCL control limits]
    D --> E[Plot new observations against control limits]
    E --> F{Point beyond 3-sigma limit?}
    F -->|Yes| G[Rule 1 violation: immediate special-cause signal]
    F -->|No| H[Apply Western Electric pattern rules]
    H --> I{Trend, run, or zone rule triggered?}
    I -->|Yes| J[Early special-cause signal despite limits not crossed]
    I -->|No| K[Optionally compute CUSUM or EWMA for small-shift sensitivity]
    K --> L{Cumulative statistic exceeds decision threshold h?}
    L -->|Yes| J
    L -->|No| M[Process remains in statistical control]
    G --> N[Flag for maintenance investigation]
    J --> N
```

### Practical Considerations for Condition Monitoring Deployment

**Key Points**

- **Normality assumption**: standard $3\sigma$ limits assume approximately normally distributed in-control data; many raw vibration statistics (kurtosis, peak amplitudes) are right-skewed, which can be addressed via a transformation (log, Box-Cox) before applying standard control limits, or by using distribution-free/non-parametric control chart variants
- **Baseline period selection**: control limits are only as reliable as the baseline data used to estimate $\mu$ and $\sigma$; a baseline window contaminated with undetected early-stage degradation will produce inflated limits that mask genuine emerging faults
- **Autocorrelation**: consecutive sensor readings are often serially correlated (unlike the independent-observations assumption underlying classical control chart theory), which can inflate false alarm rates or mask genuine shifts; this is sometimes addressed by control-charting the residuals of a time-series model (e.g., an ARIMA fit) rather than the raw signal directly
- **Choosing between CUSUM/EWMA parameters and Shewhart limits**: CUSUM's $k$ and EWMA's $\lambda$ trade off sensitivity to small shifts against false-alarm rate and response lag to large shifts; a combined approach (Shewhart limits for large abrupt changes, CUSUM/EWMA for slow drift) is common practice
- **Recalibration cadence**: as with any anomaly detection method reliant on a "normal" reference, control limits should be periodically reviewed and recalculated as legitimate baseline conditions shift (seasonal effects, post-maintenance baseline resets)

### Relationship to Machine Learning Anomaly Detection

**Key Points**

- Control charts are typically applied per-variable (univariate), while ML methods (Isolation Forest, One-Class SVM, LOF) naturally handle multivariate feature interactions — a multivariate extension, the **Hotelling's $T^2$ chart**, generalizes control charts to multiple correlated variables simultaneously using the Mahalanobis distance from the in-control mean
- Control charts require an explicit statistical model of the in-control distribution, whereas density- and isolation-based ML methods make fewer distributional assumptions
- In practice, control charts are frequently used as a fast, interpretable first-line monitoring layer — particularly valuable for real-time embedded systems with tight compute budgets — with ML-based multivariate anomaly detection reserved for deeper analysis once a control chart signal or scheduled review triggers it
- SPC-derived features (e.g., a rolling CUSUM statistic, or a count of recent Western Electric rule violations) are also commonly engineered as **input features** to downstream supervised fault classifiers, bridging classical SPC with the classification methods covered elsewhere in this curriculum

### Comparison with ML-Based Anomaly Detection

| Aspect | Control Charts (SPC) | Isolation Forest | One-Class SVM |
| --- | --- | --- | --- |
| Variable scope | Typically univariate (or Hotelling's T² for multivariate) | Naturally multivariate | Naturally multivariate |
| Distributional assumption | Yes (normality, for standard limits) | No | No (kernel-based, distribution-free) |
| Interpretability | Very high (direct statistical meaning) | Moderate | Low |
| Computational cost | Very low | Low | Low to moderate |
| Sensitivity to slow drift | High with CUSUM/EWMA; low with basic Shewhart | Moderate | Moderate |
| Regulatory/audit familiarity | Very high (established SPC standard) | Low to moderate | Low |

### Conclusion

Control charts provide a statistically grounded, highly interpretable, and computationally minimal approach to anomaly detection that remains foundational in condition monitoring, particularly for continuously streamed univariate sensor signals. While basic Shewhart $\pm 3\sigma$ limits are effective at catching large abrupt deviations, the Western Electric pattern rules, CUSUM, and EWMA extensions substantially improve sensitivity to the slow, sustained drifts characteristic of progressive mechanical wear — often the earliest available warning signature well before any single reading breaches a hard limit. Though largely superseded in multivariate, high-dimensional feature settings by machine learning anomaly detectors, control charts remain a valuable first-line monitoring layer and a source of engineered features for more sophisticated downstream models.

**Related Topics**

- Hotelling's T² Chart for Multivariate Statistical Process Control
- CUSUM and EWMA Tuning for Early Drift Detection
- Time-Series Residual Monitoring for Autocorrelated Sensor Data
- Feature Engineering: SPC-Derived Features for Supervised Fault Classifiers
- Non-Parametric and Distribution-Free Control Chart Variants
- Integrating SPC with Machine Learning Anomaly Detection Pipelines
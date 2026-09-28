## Descriptive Statistics and Distributions


### Overview

Descriptive statistics summarize the central tendency, spread, and shape of data without making inferences beyond the observed sample, while probability distributions provide theoretical models that describe how values are expected to be generated. In predictive maintenance, descriptive statistics form the first analytical pass over raw sensor data — establishing healthy operating baselines, characterizing normal variability, and detecting distributional shifts that precede or accompany equipment degradation.

### Measures of Central Tendency

**Key Points**

| Measure | Formula | Sensitivity to Outliers |
| --- | --- | --- |
| Mean | $\bar{x} = \frac{1}{n}\sum_{i=1}^n x_i$ | High |
| Median | Middle value of sorted data | Low (robust) |
| Mode | Most frequently occurring value | Low; ill-defined for continuous data without binning |

**Example**

For vibration readings (mm/s) $[2.1, 2.3, 2.2, 2.4, 8.9]$ where the last value is an anomalous spike:

- Mean: $\frac{2.1+2.3+2.2+2.4+8.9}{5} = \frac{17.9}{5} = 3.58$
- Median: sorted $[2.1, 2.2, 2.3, 2.4, 8.9]$ → middle value $= 2.3$

The mean is pulled substantially toward the outlier (3.58 vs. a "typical" reading around 2.2-2.4), while the median remains representative of the bulk of the data. [Inference] This robustness generally makes the median a more reliable summary statistic than the mean for sensor data prone to occasional spikes or transient noise, though the mean remains useful when such spikes are themselves diagnostically meaningful rather than pure noise to be filtered out.

### Measures of Spread

**Variance and Standard Deviation**

$$\text{Var}(X) = \frac{1}{n}\sum_{i=1}^n (x_i - \bar{x})^2 \quad \text{(population)}, \qquad s^2 = \frac{1}{n-1}\sum_{i=1}^n (x_i-\bar{x})^2 \quad \text{(sample, Bessel-corrected)}$$



$$\sigma = \sqrt{\text{Var}(X)}$$

[Fact] The sample variance formula divides by $n-1$ rather than $n$ (Bessel's correction), which is a documented adjustment that produces an unbiased estimator of the population variance when working with a sample rather than the full population.

**Range and Interquartile Range (IQR)**

$$\text{Range} = x_{\max} - x_{\min}, \qquad \text{IQR} = Q_3 - Q_1$$

where $Q_1$ and $Q_3$ are the 25th and 75th percentiles. IQR is robust to outliers, unlike range.

**Coefficient of Variation**

$$CV = \frac{\sigma}{\bar{x}}$$

CV expresses spread relative to the mean, useful for comparing variability across sensors with different units or scales (e.g., comparing the relative noisiness of a temperature sensor in °C against a vibration sensor in mm/s).

### Outlier Detection via Descriptive Statistics

**IQR Method**

$$\text{Lower bound} = Q_1 - 1.5 \times IQR, \qquad \text{Upper bound} = Q_3 + 1.5 \times IQR$$

```python
Q1 = df["vibration_rms"].quantile(0.25)
Q3 = df["vibration_rms"].quantile(0.75)
IQR = Q3 - Q1
outliers = df[(df["vibration_rms"] < Q1 - 1.5*IQR) | (df["vibration_rms"] > Q3 + 1.5*IQR)]
```

**Z-score Method**

$$z_i = \frac{x_i - \bar{x}}{\sigma}$$

Commonly, $|z_i| > 3$ flags a point as a statistical outlier, though [Unverified] the appropriate threshold depends on the sample size and the expected tail behavior of the underlying distribution, and should be validated against domain knowledge of what constitutes an anomalous reading for the specific sensor and equipment type in question.

Below is an SVG diagram illustrating a boxplot with IQR-based outlier detection:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 200">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Boxplot: IQR Outlier Detection (svg_diagram)</text>
<line x1="40" y1="120" x2="420" y2="120" stroke="#999" stroke-width="1" />
<line x1="60" y1="100" x2="60" y2="140" stroke="#333" stroke-width="2" />
<text x="45" y="155" font-family="sans-serif" font-size="9">lower whisker</text>
<rect x="120" y="90" width="120" height="60" fill="#4a90d9" fill-opacity="0.3" stroke="#4a90d9" stroke-width="2" />
<line x1="170" y1="90" x2="170" y2="150" stroke="#4a90d9" stroke-width="2" />
<text x="150" y="80" font-family="sans-serif" font-size="9">Q1</text>
<text x="160" y="170" font-family="sans-serif" font-size="9">median</text>
<text x="220" y="80" font-family="sans-serif" font-size="9">Q3</text>
<line x1="320" y1="100" x2="320" y2="140" stroke="#333" stroke-width="2" />
<text x="295" y="155" font-family="sans-serif" font-size="9">upper whisker</text>
<circle cx="390" cy="120" r="5" fill="#c0392b" />
<text x="370" y="105" font-family="sans-serif" font-size="9" fill="#c0392b">outlier</text>
</svg>

### Skewness and Kurtosis

**Skewness** measures asymmetry of the distribution:

$$\text{Skewness} = \frac{E[(X-\mu)^3]}{\sigma^3}$$

- Skewness $> 0$: right-tailed (long tail toward high values) — common in time-to-failure and vibration-amplitude data, where most readings are low/normal but a long tail of elevated readings exists.
- Skewness $< 0$: left-tailed.
- Skewness $\approx 0$: roughly symmetric.

**Kurtosis** measures tailedness (propensity for extreme values):

$$\text{Kurtosis} = \frac{E[(X-\mu)^4]}{\sigma^4}$$

Excess kurtosis (kurtosis $- 3$) is commonly reported relative to the normal distribution's kurtosis of 3. High excess kurtosis indicates heavier tails and more frequent extreme values than a normal distribution — relevant to vibration data, which often exhibits heavy-tailed behavior due to occasional sharp impact events (e.g., bearing spalling).

```python
from scipy import stats

skewness = stats.skew(df["vibration_rms"])
excess_kurtosis = stats.kurtosis(df["vibration_rms"])  # scipy returns excess kurtosis by default
```

### Common Probability Distributions in Practice

**Normal Distribution**

$$f(x) = \frac{1}{\sigma\sqrt{2\pi}}e^{-\frac{(x-\mu)^2}{2\sigma^2}}$$

Frequently used to model sensor noise and, via the Central Limit Theorem, aggregated statistics of many independent measurements. Many statistical process control methods (e.g., Shewhart control charts with $\pm 3\sigma$ limits) assume approximate normality of the monitored quantity.

**Log-Normal Distribution**

If $\ln(X) \sim \mathcal{N}(\mu, \sigma^2)$, then $X$ is log-normally distributed. [Inference] Vibration amplitude and other strictly positive, right-skewed physical quantities are often better modeled as log-normal than normal, because the log-normal distribution naturally respects the physical constraint that such measurements cannot be negative and often exhibits the multiplicative variability characteristic of these signals, though whether a specific sensor's data is better fit by log-normal versus another skewed distribution should be checked empirically (e.g., via a Q-Q plot or goodness-of-fit test) rather than assumed.

**Exponential Distribution**

$$f(x) = \lambda e^{-\lambda x}, \quad x \geq 0$$

Models time between independent events at a constant rate — a common (though often simplified) assumption for time-between-failures in reliability contexts, notable for its "memoryless" property: $P(X > s+t \mid X > s) = P(X > t)$.

**Weibull Distribution**

$$f(x) = \frac{k}{\lambda}\left(\frac{x}{\lambda}\right)^{k-1}e^{-(x/\lambda)^k}$$

The standard distribution for component lifetime modeling in reliability engineering, since its shape parameter $k$ can represent decreasing, constant, or increasing failure rates, unlike the exponential distribution's fixed constant-rate assumption.

Below is a Mermaid diagram (fenced per specification) illustrating a workflow for choosing an appropriate distribution to model sensor data:

```mermaid
flowchart TD
    A[Collect Sensor Data Sample] --> B[Compute Descriptive Statistics: mean, std, skew, kurtosis]
    B --> C{Approximately Symmetric and Bell-Shaped?}
    C -->|Yes| D[Consider Normal Distribution]
    C -->|No, Right-Skewed, Positive-Only| E[Consider Log-Normal or Weibull]
    C -->|No, Constant-Rate Events| F[Consider Exponential/Poisson]
    D --> G[Validate: Q-Q Plot, Goodness-of-Fit Test]
    E --> G
    F --> G
    G --> H{Fit Adequate?}
    H -->|Yes| I[Use Distribution for Thresholds/Modeling]
    H -->|No| J[Consider Empirical/Non-Parametric Approach]
```

### Visualizing Distributions

```python
import matplotlib.pyplot as plt
import seaborn as sns

fig, axes = plt.subplots(1, 3, figsize=(15, 4))

# Histogram with kernel density estimate
sns.histplot(df["vibration_rms"], kde=True, ax=axes[0])
axes[0].set_title("Distribution of Vibration RMS")

# Boxplot for outlier visualization
sns.boxplot(y=df["vibration_rms"], ax=axes[1])
axes[1].set_title("Boxplot")

# Q-Q plot to assess normality
stats.probplot(df["vibration_rms"], dist="norm", plot=axes[2])
axes[2].set_title("Q-Q Plot vs. Normal")
```

### Goodness-of-Fit Testing

```python
from scipy import stats

# Shapiro-Wilk test for normality (best for smaller samples)
stat, p_value = stats.shapiro(df["vibration_rms"].sample(500))

# Kolmogorov-Smirnov test against a fitted distribution
params = stats.weibull_min.fit(df["time_to_failure"])
ks_stat, ks_p = stats.kstest(df["time_to_failure"], "weibull_min", args=params)
```

[Fact] The Shapiro-Wilk and Kolmogorov-Smirnov tests are documented statistical hypothesis tests that assess whether a sample is consistent with a specified distribution, with a low p-value indicating the sample is unlikely to have arisen from that distribution; [Unverified] however, with very large sensor datasets, such tests often reject normality even for practically well-approximated data due to their high statistical power detecting minor deviations, so visual inspection (Q-Q plots) alongside formal tests is generally advisable for practical decision-making.

### Worked Example: Establishing a Healthy Baseline

Given 30 days of historical vibration data from a healthy pump, descriptive statistics establish a baseline for anomaly thresholds:

```python
baseline = df.loc["2026-08-01":"2026-08-30", "vibration_rms"]

stats_summary = {
    "mean": baseline.mean(),
    "std": baseline.std(),
    "median": baseline.median(),
    "IQR": baseline.quantile(0.75) - baseline.quantile(0.25),
    "skewness": stats.skew(baseline),
    "p95": baseline.quantile(0.95),
    "p99": baseline.quantile(0.99)
}

# Set an alert threshold using a statistical rule rather than an arbitrary fixed value
alert_threshold = stats_summary["mean"] + 3 * stats_summary["std"]
```

[Inference] Using $\text{mean} + 3\sigma$ as an alert threshold is a common statistical process control convention assuming approximate normality, but for right-skewed vibration data this can produce a threshold that is either too permissive or too strict depending on the actual tail shape; percentile-based thresholds (e.g., the 99th percentile of the healthy baseline) are often a more robust choice when the underlying distribution is not well-approximated by a normal distribution.

### Common Pitfalls

- **Assuming normality without checking**: applying $\pm 3\sigma$ control limits or z-score-based outlier detection to data that is actually skewed or heavy-tailed (common for vibration and time-to-failure data) can produce systematically biased thresholds.
- **Using mean/std on data with extreme outliers**: since both statistics are sensitive to outliers, a single sensor glitch can substantially distort a baseline computed naively from raw historical data; robust statistics (median, IQR, or outlier-filtered baselines) are often more appropriate.
- **Conflating population and sample formulas**: using the population variance formula (dividing by $n$) when working with a sample introduces a small but systematic downward bias, particularly noticeable for small sample sizes.
- **Over-relying on formal normality tests with large samples**: statistical tests for normality become highly sensitive to trivial deviations at large sample sizes, potentially rejecting normality even when a normal approximation remains practically useful.
- **Ignoring that a "baseline" period may itself contain undetected early-stage degradation**: descriptive statistics computed from a historical period assumed to be healthy can be silently contaminated if early degradation was already present but undiagnosed during that window.

**Related Topics**

- Probability Theory Fundamentals
- Statistical Inference and Estimation Theory
- Reliability Engineering and Survival Analysis
- Anomaly Detection Using Probabilistic Models
- Hypothesis Testing and Statistical Process Control
- Exploratory Data Analysis and Statistical Visualization
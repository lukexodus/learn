## Data Distribution Analysis for Sensor Streams

### Overview

Data distribution analysis characterizes the statistical shape of a sensor stream's values — its central tendency, spread, symmetry, tail behavior, and modality — as a foundational exploratory step distinct from temporal structure analysis (covered under Trend and Seasonality Decomposition and Change Point Detection). Where those techniques ask "how does the signal evolve over time," distribution analysis asks "what does the signal look like, independent of order," and this distinction matters directly for condition monitoring: many degradation mechanisms manifest first as a change in distributional shape (increased tail weight, emerging bimodality) before any change in simple time-ordered trend becomes visually or statistically obvious.

### Role in the Pipeline

```mermaid
flowchart LR
    A[Raw Sensor Stream] --> B[Data Distribution Analysis]
    B --> C[Distributional Shape Characterization]
    C --> D[Feature Extraction: distributional statistics as features]
    C --> E[Statistical Process Control Limit Setting]
    C --> F[Anomaly Detection Threshold Definition]
    C --> G[Assumption Validation for Downstream Models]
```

### Taxonomy of Distributional Analysis Techniques

```mermaid
flowchart TD
    D[Distribution Analysis Techniques] --> D1["Descriptive Statistics"]
    D --> D2["Graphical Methods"]
    D --> D3["Normality and Goodness-of-Fit Tests"]
    D --> D4["Distribution Fitting"]
    D --> D5["Modality Analysis"]
    D --> D6["Conditional / Segmented Distribution Analysis"]
    D1 --> A1["Mean, Median, Mode"]
    D1 --> A2["Variance, Standard Deviation, IQR"]
    D1 --> A3["Skewness, Kurtosis"]
    D2 --> B1["Histogram / KDE"]
    D2 --> B2["Box Plot / Violin Plot"]
    D2 --> B3["Q-Q Plot"]
    D2 --> B4["Empirical CDF Plot"]
    D3 --> C1["Shapiro-Wilk Test"]
    D3 --> C2["Kolmogorov-Smirnov Test"]
    D3 --> C3["Anderson-Darling Test"]
    D4 --> E1["Maximum Likelihood Fitting"]
    D4 --> E2["Weibull / Gamma / Lognormal Fitting"]
    D5 --> F1["Kernel Density Bimodality Check"]
    D5 --> F2["Gaussian Mixture Model Fitting"]
```

### Descriptive Statistics

The foundational numerical summary of a sensor stream's distribution, computed over a defined window:

**Central tendency**: mean $\bar{x} = \frac{1}{N}\sum_i x_i$, median (robust to outliers, preferred for skewed sensor data such as vibration peak values), and mode (useful for detecting a dominant discrete operating state in multi-regime data).

**Spread**: standard deviation $\sigma = \sqrt{\frac{1}{N-1}\sum_i (x_i - \bar{x})^2}$, and interquartile range (IQR = $Q_3 - Q_1$), with IQR preferred over standard deviation when the distribution is expected to contain outliers, since IQR is far less sensitive to extreme values.

**Skewness**: measures asymmetry:

$$\text{Skew} = \frac{\frac{1}{N}\sum_i (x_i - \bar{x})^3}{\left(\frac{1}{N}\sum_i (x_i-\bar{x})^2\right)^{3/2}}$$

A shift in skewness over an asset's lifecycle (e.g., a vibration amplitude distribution developing a long right tail as intermittent impacting events begin) is itself a degradation-sensitive feature, connecting directly to the distributional-change category introduced under Change Point Detection.

**Kurtosis**: measures tail weight/peakedness relative to a Gaussian distribution:

$$\text{Kurt} = \frac{\frac{1}{N}\sum_i (x_i-\bar{x})^4}{\left(\frac{1}{N}\sum_i(x_i-\bar{x})^2\right)^2} - 3$$

(excess kurtosis, zero for a Gaussian). Kurtosis is one of the most widely used single-feature health indicators in vibration-based condition monitoring precisely because it is sensitive to the emergence of impulsive, heavy-tailed fault-induced transients even when the mean and variance remain relatively stable — though, as noted under Health Indicator Construction, it tends to saturate or decline again once damage becomes widespread, making it most useful for early-stage detection rather than full-lifecycle tracking.

### Graphical Methods

#### Histogram and Kernel Density Estimation (KDE)

A histogram bins observed values into intervals and counts frequency per bin; KDE smooths this into a continuous density estimate:

$$\hat{f}(x) = \frac{1}{Nh}\sum_{i=1}^{N} K\left(\frac{x - x_i}{h}\right)$$

where $K$ is a kernel function (commonly Gaussian) and $h$ is the bandwidth controlling smoothness. Overlaying KDE curves from different lifecycle segments (early-life vs. near-failure) on the same axis is a standard first visual check for distributional drift, directly complementing the correlation-heatmap-based lifecycle comparison introduced under Visualizing Multivariate Time Series.

#### Box Plots and Violin Plots

A box plot summarizes the median, IQR, and outlier points (typically points beyond $1.5 \times \text{IQR}$ from the quartiles) in a compact form well-suited to comparing distributions across many discrete groups simultaneously (e.g., box plots of vibration RMS grouped by week-of-operation, laid side by side to visually track distributional drift). A violin plot overlays a KDE shape onto the box plot format, revealing multimodality that a box plot's five-number summary alone would hide.

#### Q-Q (Quantile-Quantile) Plot

Plots the sample quantiles of the observed data against the theoretical quantiles of a reference distribution (commonly Gaussian); points falling along the diagonal reference line indicate the data closely follows that distribution, while systematic curvature indicates skewness and S-shaped deviation at the tails indicates heavy- or light-tailedness relative to the reference. Q-Q plots are the standard visual complement to formal normality testing, since they show *how* a distribution deviates from normality rather than only whether it does.

#### Empirical CDF Plot

Plots the empirical cumulative distribution function $\hat{F}(x) = \frac{1}{N}\#\{x_i \leq x\}$; comparing empirical CDFs from two lifecycle segments directly visualizes the basis of the Kolmogorov-Smirnov test statistic described below, since that test is defined as the maximum vertical distance between two empirical CDF curves.

### Normality and Goodness-of-Fit Testing

#### Shapiro-Wilk Test

Tests the null hypothesis that a sample is drawn from a normal distribution, generally regarded as one of the most statistically powerful normality tests for small-to-moderate sample sizes, computed from the ratio of a weighted sum of order statistics to the sample variance. A rejection of normality is common and often expected for raw vibration amplitude data (which is frequently non-Gaussian even in the healthy state due to periodic mechanical excitation), so this test is most useful for confirming assumptions before applying downstream methods that presume normality, rather than as a condition-monitoring feature itself.

#### Kolmogorov-Smirnov (K-S) Test

Compares an empirical distribution to a reference distribution (one-sample form) or compares two empirical distributions directly (two-sample form) via the maximum absolute difference between their CDFs:

$$D = \sup_x \left| \hat{F}_1(x) - \hat{F}_2(x) \right|$$

The two-sample K-S test is directly useful for quantitatively confirming a suspected distributional shift between an early-life and late-life window of a sensor stream — formalizing what an overlaid KDE or empirical CDF plot suggests visually into a statistical significance test.

#### Anderson-Darling Test

A modification of the K-S test giving more weight to the tails of the distribution, making it more sensitive than K-S to deviations specifically in tail behavior — relevant for condition monitoring since fault-induced transients typically manifest as tail-heaviness before affecting the bulk of the distribution.

### Distribution Fitting

Beyond testing whether data matches a specific distribution, fitting estimates the parameters of a chosen distribution family via Maximum Likelihood Estimation:

$$\hat{\theta} = \arg\max_{\theta} \sum_{i=1}^{N} \log f(x_i; \theta)$$

**Weibull distribution** is the standard choice for reliability and failure-time data in predictive maintenance, since its shape parameter $\beta$ directly indicates failure mode character: $\beta < 1$ indicates infant-mortality/decreasing failure rate, $\beta \approx 1$ indicates random/constant failure rate, and $\beta > 1$ indicates wear-out/increasing failure rate — connecting distribution fitting directly to reliability engineering interpretation of an asset's failure behavior.

**Gamma and lognormal distributions** are commonly fit to positively-skewed sensor magnitudes (e.g., time-between-failures, or vibration envelope amplitudes), since both naturally accommodate the right-skew typical of such measurements without permitting negative values.

Goodness-of-fit for a specific fitted distribution (as opposed to a generic normality test) is then assessed via the Anderson-Darling or K-S statistic computed against the fitted distribution's CDF rather than a standard normal reference.

### Modality Analysis

A sensor stream drawn from an asset operating across multiple discrete regimes (e.g., idle vs. loaded, or two distinct duty-cycle states) will often show a **multimodal** distribution — multiple distinct peaks in its KDE — that a single set of descriptive statistics (mean, variance) would badly misrepresent, since these statistics implicitly assume a single unimodal population.

**Gaussian Mixture Model (GMM) fitting** explicitly models the distribution as a weighted sum of $K$ Gaussian components:

$$f(x) = \sum_{k=1}^{K} \pi_k \, \mathcal{N}(x; \mu_k, \sigma_k^2)$$

fit via Expectation-Maximization. Identifying the correct number of modes (via information criteria such as BIC across candidate $K$ values) is a necessary precursor to the operating-condition segmentation discussed under Trend and Seasonality Decomposition and Operating-Condition Normalization, since each mode often corresponds to a distinct, physically meaningful operating regime requiring separate baseline statistics.

```mermaid
flowchart TD
    A[Raw sensor stream] --> B[Plot KDE / histogram]
    B --> C{Visually multimodal?}
    C -->|Yes| D[Fit GMM, select K via BIC]
    C -->|No| E[Proceed with single-population descriptive statistics]
    D --> F[Segment data by assigned mode / operating regime]
    F --> G[Compute per-regime distribution statistics separately]
```

### Conditional / Segmented Distribution Analysis

Rather than analyzing a sensor's marginal (unconditional) distribution across an entire dataset, conditional distribution analysis examines the distribution *within* strata defined by a known covariate — most commonly an operating condition (load band, speed band, ambient temperature range). This directly operationalizes the operating-condition confounding caution raised repeatedly under Health Indicator Construction, Feature Engineering for Multivariate Sensor Data, and Correlation Analysis Across Sensors: comparing the *unconditional* distribution of a vibration feature across two lifecycle windows can show an apparent shift that is entirely explained by a difference in the proportion of time spent at high load in each window, whereas comparing *load-conditional* distributions isolates the degradation-attributable shift.

### Worked Example: Detecting Early-Stage Bearing Fault via Distributional Shift

**Example**

Given raw vibration acceleration data from a bearing at two lifecycle points — an early-life reference window and a suspected early-degradation window, both recorded at matched operating load:

1. Compute descriptive statistics (mean, std, skewness, kurtosis) for both windows; note that kurtosis has risen noticeably while mean and standard deviation remain nearly unchanged.
2. Overlay KDE plots of both windows to visually confirm the later window has developed a heavier tail without a substantial shift in the bulk/central density.
3. Run a two-sample Kolmogorov-Smirnov test between the two windows to formally confirm the distributions differ significantly ($p < 0.05$).
4. Fit both windows separately to a Gaussian and compare via Anderson-Darling goodness-of-fit; note the later window shows substantially worse Gaussian fit specifically in the tail region, consistent with emerging impulsive fault-related transients.

**Output**

A statistically validated, quantified distributional shift (rising kurtosis, tail-specific goodness-of-fit degradation, significant K-S result) at matched operating load, providing stronger evidence of genuine early-stage fault onset than a raw time-domain trend alone would offer at this early stage — feeding directly into feature selection for Health Indicator Construction.

### Comparative Guidance

| Technique | Detects | Robust to Outliers | Requires Distributional Assumption | Typical CM Use |
| --- | --- | --- | --- | --- |
| Descriptive statistics | Central tendency, spread, shape summary | Partial (median/IQR yes, mean/std no) | No | Quick numerical screening, direct feature candidates |
| Histogram / KDE | Overall shape, visual drift | N/A (visual) | No | Exploratory lifecycle comparison |
| Q-Q plot | Deviation from a reference distribution | N/A (visual) | Compares to assumed reference | Visualizing tail/skew deviation from normality |
| Shapiro-Wilk / K-S / Anderson-Darling | Formal (non-)normality or distributional difference | Varies | Depends on test | Statistically confirming a suspected distributional shift |
| Distribution fitting (Weibull/Gamma/Lognormal) | Parametric shape, failure-mode character | No | Yes (fits chosen family) | Reliability modeling, failure-mode interpretation |
| GMM / modality analysis | Multiple operating regimes | No | Yes (Gaussian components) | Operating-regime segmentation |

### Common Pitfalls

- **Computing unconditional distributional statistics across mixed operating regimes**: mean, variance, skewness, and kurtosis computed across data spanning multiple discrete load/speed states conflate regime-driven distributional differences with degradation-driven ones; conditional/segmented analysis or prior GMM-based regime separation is required.
- **Relying on mean and standard deviation alone for a skewed or heavy-tailed sensor stream**: these statistics can be substantially distorted by outliers or asymmetry; median/IQR and explicit skewness/kurtosis should supplement or replace them for typical vibration and acoustic emission data.
- **Assuming statistical significance from a goodness-of-fit test implies practical significance**: with very large sample sizes (common in high-rate sensor data), tests such as Shapiro-Wilk or K-S can reject the null hypothesis for practically trivial deviations; effect size (e.g., the K-S statistic's magnitude, not just its p-value) should be considered alongside significance.
- **Ignoring window length sensitivity in distributional feature computation**: skewness and especially kurtosis estimates are unstable with small sample sizes per window; window length must be chosen large enough for stable higher-moment estimation, a consideration distinct from but related to the window-choice trade-offs discussed under Trend and Seasonality Decomposition. [Inference: the minimum stable window length for higher-moment estimates is data- and sampling-rate-specific and should be validated empirically, for example via bootstrap resampling of a known-healthy segment.]

**Related Topics**

- Health Indicator Construction
- Change Point Detection
- Correlation Analysis Across Sensors
- Operating-Condition Normalization for Multi-Regime Assets
- Reliability Engineering and Weibull Failure Analysis
- Visualizing Multivariate Time Series
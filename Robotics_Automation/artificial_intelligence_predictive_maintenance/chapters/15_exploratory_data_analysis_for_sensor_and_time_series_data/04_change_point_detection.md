## Change Point Detection

### Overview

Change point detection identifies specific time indices at which the statistical properties of a time series shift abruptly — a change in mean, variance, trend slope, frequency content, or underlying distribution. In condition monitoring, change points frequently mark the transition from healthy operation to degradation onset, a step-change in operating regime, or a sudden fault event (as opposed to the gradual, continuous drift that Trend and Seasonality Decomposition isolates). Detecting these transitions precisely is a distinct exploratory and analytical task from trend extraction: a trend decomposition assumes smooth, continuous evolution, while change point detection specifically targets discontinuities.

### Role in the Pipeline

```mermaid
flowchart LR
    A[Preprocessed / Decomposed Time Series] --> B[Change Point Detection]
    B --> C[Degradation Onset Identification]
    B --> D[Operating Regime Segmentation]
    B --> E[Fault Event Flagging]
    C --> F[Health Indicator Construction: define healthy baseline window]
    D --> G[Operating-Condition Normalization]
    E --> H[Anomaly Investigation / Maintenance Triggering]
```

### Types of Change Points

```mermaid
flowchart TD
    CP[Change Point Types] --> M["Mean Shift"]
    CP --> V["Variance Shift"]
    CP --> S["Trend/Slope Change"]
    CP --> D["Distributional Change"]
    CP --> F["Frequency-Content Change"]
```

- **Mean shift**: an abrupt level change (e.g., a temperature sensor jumping to a new baseline after a process setpoint change).
- **Variance shift**: increased or decreased signal volatility without necessarily changing the mean (e.g., vibration noise floor rising as bearing clearances increase, before RMS mean itself trends noticeably).
- **Trend/slope change**: the rate of change of an underlying trend shifts (e.g., a linear degradation trend transitioning to an accelerating, near-exponential trend — the "knee point" preceding failure).
- **Distributional change**: the full probability distribution of the signal shifts shape (skewness, kurtosis) without necessarily a clear mean or variance shift alone.
- **Frequency-content change**: a shift in the dominant frequency components of a signal (e.g., a new fault-characteristic frequency emerging in a vibration spectrum), typically requiring frequency- or time-frequency-domain input rather than raw time-domain values.

### Taxonomy of Detection Methods

```mermaid
flowchart TD
    A[Change Point Detection Methods] --> A1["Statistical / Control-Chart Based"]
    A --> A2["Likelihood-Ratio / Model-Based"]
    A --> A3["Optimal Segmentation (Offline)"]
    A --> A4["Bayesian Online Change Point Detection"]
    A --> A5["Kernel and Distance-Based Methods"]
    A --> A6["Deep Learning-Based Methods"]
    A1 --> B1["CUSUM"]
    A1 --> B2["Shewhart / EWMA Control Charts"]
    A2 --> C1["Generalized Likelihood Ratio (GLR)"]
    A3 --> D1["PELT (Pruned Exact Linear Time)"]
    A3 --> D2["Binary Segmentation"]
    A3 --> D3["Dynamic Programming (Optimal Partitioning)"]
    A4 --> E1["BOCPD (Bayesian Online CPD)"]
    A5 --> F1["Kernel Change Point Detection"]
    A5 --> F2["Maximum Mean Discrepancy (MMD)"]
    A6 --> G1["Autoencoder Reconstruction-Based CPD"]
    A6 --> G2["Deep Learning Sequence Segmentation"]
```

### Statistical / Control-Chart-Based Methods

#### CUSUM (Cumulative Sum Control Chart)

CUSUM accumulates deviations from a reference (target) value, designed to detect small, persistent shifts more sensitively than a single-point threshold:

$$S_t = \max(0,\ S_{t-1} + (x_t - \mu_0 - k))$$

where $\mu_0$ is the reference (in-control) mean and $k$ is a slack/reference value (commonly set to half the shift magnitude of interest, $k = \delta/2$). A change point is flagged when $S_t$ exceeds a decision threshold $h$. A two-sided version tracks both upward and downward cumulative sums simultaneously. CUSUM is the standard first-choice method for detecting a persistent mean shift in a monitored feature or Health Indicator, given its computational simplicity and established statistical process control heritage.

```mermaid
flowchart LR
    A[Incoming signal x_t] --> B["Compute deviation from reference mean μ0"]
    B --> C["Accumulate: S_t = max(0, S_t-1 + deviation - k)"]
    C --> D{"S_t > threshold h?"}
    D -->|Yes| E[Flag change point, reset S_t]
    D -->|No| F[Continue accumulating]
```

#### Shewhart and EWMA Control Charts

Shewhart charts flag a change point when a single observation exceeds fixed control limits (typically $\mu_0 \pm 3\sigma$), making them sensitive to large, abrupt shifts but comparatively insensitive to small persistent drifts. Exponentially Weighted Moving Average (EWMA) charts weight recent observations more heavily via a smoothing parameter $\lambda$:

$$Z_t = \lambda x_t + (1-\lambda) Z_{t-1}$$

offering a middle ground between Shewhart's sensitivity to large abrupt shifts and CUSUM's sensitivity to small persistent shifts, with $\lambda$ tuned to the shift magnitude of practical interest.

### Likelihood-Ratio and Model-Based Methods

The Generalized Likelihood Ratio (GLR) test compares the likelihood of the data under a single-segment (no change) model against a two-segment model with an unknown change point $\tau$, then selects $\tau$ maximizing the likelihood ratio:

$$\Lambda(\tau) = \frac{\sup_{\theta_1, \theta_2} \, L(x_{1:\tau}; \theta_1)\, L(x_{\tau+1:N}; \theta_2)}{\sup_{\theta} \, L(x_{1:N}; \theta)}$$

A change point is declared where $\Lambda(\tau)$ exceeds a critical value, providing a statistically principled framework generalizable beyond simple mean shifts to arbitrary parametric distributional changes, at higher computational cost than CUSUM.

### Optimal Segmentation Methods (Offline / Retrospective)

These methods operate on a complete, already-collected time series (as opposed to online/streaming detection) and aim to partition it into segments each internally homogeneous, by minimizing a total cost function over all possible segmentations:

$$\min_{m, \tau_1, \dots, \tau_m} \left[ \sum_{i=0}^{m} C(x_{\tau_i:\tau_{i+1}}) + \beta \cdot m \right]$$

where $C(\cdot)$ is a segment cost function (commonly negative log-likelihood or sum of squared residuals), $m$ is the number of change points, and $\beta$ is a penalty discouraging excessive segmentation (analogous to a regularization term preventing overfitting to noise).

#### PELT (Pruned Exact Linear Time)

PELT solves this optimal partitioning problem exactly while pruning the search space to achieve linear time complexity $O(N)$ under suitable conditions, versus the naive $O(N^2)$ or worse for exhaustive search. It is the standard modern choice for offline multiple change point detection in run-to-failure datasets when the number and locations of change points are both unknown in advance.

#### Binary Segmentation

A greedy, recursive approach: detect the single most likely change point in the full series, split the series at that point, then recursively repeat within each resulting segment. Computationally cheap ($O(N \log N)$ typically) but, being greedy, can miss change points that only become detectable after an earlier split, and does not guarantee the globally optimal segmentation that PELT provides.

```mermaid
flowchart TD
    A[Full time series] --> B["Find single most likely change point"]
    B --> C[Split into two segments]
    C --> D{"Segment length/cost improvement above stopping threshold?"}
    D -->|Yes for either segment| E[Recurse on that segment]
    D -->|No| F[Stop, finalize segment as-is]
    E --> B
```

### Bayesian Online Change Point Detection (BOCPD)

BOCPD maintains a probability distribution over the "run length" $r_t$ (time since the last change point), updated recursively as each new observation arrives, making it inherently suited to **online/streaming** detection unlike the offline PELT/binary segmentation methods:

$$P(r_t \mid x_{1:t}) \propto P(x_t \mid r_{t-1}, x_{1:t-1})\, P(r_t \mid r_{t-1})$$

A sharp drop in the most probable run length (indicating the model believes a reset has just occurred) signals a detected change point in real time. This makes BOCPD directly applicable to live condition-monitoring dashboards requiring immediate degradation-onset alerts, as opposed to retrospective analysis of a completed run-to-failure dataset.

### Kernel and Distance-Based Methods

Kernel change point detection and Maximum Mean Discrepancy (MMD)-based methods compare the distributions of data before and after a candidate change point in a reproducing kernel Hilbert space, without assuming a specific parametric distribution form:

$$\text{MMD}^2(P, Q) = \left\| \mathbb{E}_{x \sim P}[\phi(x)] - \mathbb{E}_{y \sim Q}[\phi(y)] \right\|^2_{\mathcal{H}}$$

This non-parametric property makes kernel/MMD methods robust to detecting distributional changes (e.g., a shift in skewness or a multimodal shift) that mean/variance-based methods like CUSUM would miss entirely, at the cost of higher computational complexity and the need to select an appropriate kernel bandwidth.

### Deep Learning-Based Methods

An autoencoder (as introduced under Health Indicator Construction and Dimensionality Reduction Techniques) trained exclusively on a defined healthy-state window can serve directly as a change point detector: a sustained, statistically significant rise in reconstruction error above the healthy-state noise floor — rather than the error itself used as a continuous HI — can be thresholded via a CUSUM or EWMA chart applied to the error series to yield a formal change point estimate for degradation onset. Sequence-segmentation deep architectures (e.g., LSTM- or Transformer-based encoders trained with a change-point-aware loss) are an active research area for jointly learning feature representation and segmentation, particularly for multivariate sensor data where the change point in question is defined jointly across channels rather than in any single univariate series. [Inference: deep-learning-based change point detection is less standardized in production condition-monitoring tooling than CUSUM/PELT/BOCPD, and its marginal benefit should be validated against a specific dataset before adoption over established statistical methods.]

### Comparative Guidance

| Method | Online/Offline | Detects | Computational Cost | Typical CM Use |
| --- | --- | --- | --- | --- |
| CUSUM | Online | Persistent mean shift | Low | Real-time HI monitoring, degradation onset alerting |
| Shewhart / EWMA | Online | Abrupt (Shewhart) / gradual (EWMA) shifts | Low | Control-chart-style dashboards |
| GLR | Offline/Online | General parametric distributional change | Medium | Statistically rigorous single change point tests |
| PELT | Offline | Multiple change points, unknown count/location | Low (linear) | Retrospective run-to-failure segmentation |
| Binary Segmentation | Offline | Multiple change points (greedy) | Low | Fast approximate multi-change-point detection |
| BOCPD | Online | Probabilistic real-time change point | Medium | Live streaming degradation-onset alerting |
| Kernel / MMD | Offline/Online | Arbitrary distributional change | High | Complex, non-parametric distributional shifts |
| Autoencoder-based | Online/Offline | Multivariate joint distributional deviation | Medium-High | Multivariate degradation onset detection |

### Worked Example: Identifying Degradation Onset in a Run-to-Failure Dataset

**Example**

Given a full-lifecycle vibration RMS series from a bearing run-to-failure test, with the objective of identifying the precise cycle at which degradation onset occurs (to formally define the "healthy baseline" window required by Health Indicator Construction):

1. Apply PELT with a Gaussian mean-and-variance cost function across the complete series, using a standard penalty (e.g., BIC-derived) to avoid over-segmentation from noise.
2. Inspect the identified change points; the earliest substantive change point (excluding any change points attributable to a known operating-condition change logged separately) is taken as the candidate degradation-onset boundary.
3. Cross-validate this boundary visually against the stacked/overlaid plots from Visualizing Multivariate Time Series and against the trend component from Trend and Seasonality Decomposition to confirm the change point aligns with a genuine trend inflection rather than an isolated noise artifact.
4. Define all data prior to this change point as the healthy-state baseline for subsequent normalization, PCA fitting, and autoencoder training.

**Output**

A formally justified, algorithmically identified healthy/degraded boundary cycle number, replacing an arbitrary manual cutoff (e.g., "first 20% of cycles") with a statistically validated segmentation point — directly determining the baseline window used throughout the Health Indicator Construction and Dimensionality Reduction Techniques stages.

### Common Pitfalls

- **Confusing an operating-condition change with a degradation-driven change point**: a detected mean or variance shift may correspond to a logged load or speed change rather than genuine degradation onset; change points should always be cross-referenced against operating condition logs before being interpreted as degradation-relevant, echoing the same confounding risk raised under Correlation Analysis Across Sensors.
- **Over-segmentation from an insufficiently penalized offline method**: an under-penalized PELT or binary segmentation run will flag noise fluctuations as spurious change points; penalty selection (e.g., via BIC, or cross-validated against known ground-truth events when available) is essential.
- **Applying an online method's default sensitivity without tuning to the feature's noise characteristics**: CUSUM's slack parameter $k$ and threshold $h$, or EWMA's $\lambda$, must be tuned to the specific signal's noise floor and the minimum shift magnitude considered practically significant; untuned defaults produce excessive false alarms or missed detections. [Inference: appropriate parameter values are signal- and application-specific and are typically established via historical false-alarm-rate analysis on labeled healthy-state data.]
- **Treating a detected change point as itself a complete diagnosis**: change point detection identifies *when* a shift occurred, not *why*; root-cause attribution still requires the domain and multivariate correlation analysis covered under Correlation Analysis Across Sensors and Feature Engineering for Multivariate Sensor Data.

**Related Topics**

- Health Indicator Construction
- Trend and Seasonality Decomposition
- Anomaly Detection in Time Series
- Correlation Analysis Across Sensors
- Degradation Trend Extraction and Knee-Point Detection
- Run-to-Failure Dataset Construction and Censoring Handling
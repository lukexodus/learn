## Health Indicator Construction

### Overview

A Health Indicator (HI) is a scalar or low-dimensional signal derived from raw sensor data that monotonically (or at least consistently) reflects the degradation state of a physical asset over its operational life. Unlike raw sensor readings, which are noisy and often not directly correlated with remaining useful life (RUL), a well-constructed HI compresses high-dimensional, multi-sensor time series into a trend that can be thresholded, extrapolated, or fed into RUL prediction models.

The central design goal of HI construction is **monotonicity and trendability**: the indicator should move consistently in one direction as damage accumulates, with minimal reversals caused by noise, operating condition changes, or measurement artifacts.

### Role in the Predictive Maintenance Pipeline

```mermaid
flowchart LR
    A[Raw Multi-Sensor Data] --> B[Signal Preprocessing]
    B --> C[Feature Extraction]
    C --> D[Feature Fusion / Dimensionality Reduction]
    D --> E[Health Indicator]
    E --> F[Degradation Modeling]
    E --> G[RUL Prediction]
    E --> H[Threshold-Based Alarming]
```

Health Indicator Construction sits between feature extraction and downstream prognostics. Feature extraction (time-domain statistics, frequency-domain spectra, time-frequency representations) is assumed as a prerequisite step producing a feature vector per time window; HI construction operates on this feature vector.

### Desirable Properties of a Health Indicator

- **Monotonicity**: HI should trend consistently (increasing or decreasing) as degradation progresses, without significant non-monotonic fluctuation.
- **Trendability**: strong correlation with operational time or cycle count.
- **Robustness**: insensitive to measurement noise and operating condition variation (load, speed, temperature).
- **Prognosability**: consistent range and failure threshold across multiple units of the same asset type, enabling cross-unit generalization.
- **Interpretability** (secondary, often traded off): ideally traceable to a physical degradation mechanism.

These four properties (monotonicity, trendability, prognosability, robustness) are commonly quantified numerically for HI evaluation, discussed later in this document.

### Categories of Health Indicator Construction Methods

```mermaid
flowchart TD
    HI[HI Construction Methods] --> P[Physics-Based]
    HI --> S[Statistical / Signal-Based]
    HI --> ML[Data-Driven / Machine Learning]
    P --> P1["Direct physical measurement e.g. crack length, wear depth"]
    P --> P2["Model-residual based e.g. Kalman filter innovation"]
    S --> S1["Single-feature HI e.g. RMS, kurtosis trend"]
    S --> S2["Fused statistical HI e.g. PCA-based Mahalanobis distance"]
    ML --> M1["Unsupervised fusion e.g. autoencoder reconstruction error"]
    ML --> M2["Supervised/semi-supervised HI e.g. self-organizing map, SVDD"]
```

#### 1. Physics-Based Health Indicators

Derived directly from a physical damage model. Examples: crack propagation length (Paris' Law-based), bearing spall area, insulation resistance degradation. These offer strong interpretability but require domain-specific instrumentation or inspection data that is often unavailable in continuous online monitoring, limiting their use to offline validation or hybrid physics-informed data-driven models.

#### 2. Statistical / Signal-Based Health Indicators

**Single-feature HI**: A single extracted feature (e.g., vibration RMS, kurtosis, spectral kurtosis, crest factor) is used directly as the HI. Simple to implement but often fails robustness and prognosability criteria because no single feature is optimal across the full degradation lifecycle (e.g., kurtosis is sensitive early but saturates late; RMS is stable early but grows late).

**Multi-feature fused HI**: Combines several extracted features into a single indicator to overcome the single-feature limitation. Common fusion approaches:

- **Principal Component Analysis (PCA)**-based HI: project the feature vector onto principal components learned from healthy baseline data, then compute a distance metric (T² statistic or Q-statistic/SPE — Squared Prediction Error) from the healthy-state centroid.
- **Mahalanobis Distance HI**: measures the distance of the current feature vector from the healthy-state distribution, accounting for feature covariance.
- **Weighted feature fusion**: features are individually normalized and combined via a weighted sum, with weights optimized to maximize a monotonicity/trendability objective.

#### 3. Data-Driven / Machine Learning-Based Health Indicators

- **Autoencoder Reconstruction Error**: An autoencoder is trained exclusively on healthy-state data. At inference, the reconstruction error (e.g., mean squared error between input and reconstructed output) grows as the input distribution drifts from the healthy baseline due to degradation. This is one of the most widely used unsupervised HI construction approaches in current literature.
- **Self-Organizing Map (SOM) Minimum Quantization Error (MQE)**: The SOM is trained on healthy data; MQE at inference time serves as the HI.
- **Support Vector Data Description (SVDD)**: learns a minimal hypersphere enclosing healthy-state data; distance from the hypersphere boundary is the HI.
- **Deep architectures (LSTM/Transformer-based degradation embeddings)**: a sequence model learns a latent degradation trajectory directly, often trained with a monotonicity-regularized loss (discussed below).

### Constructing an HI: Step-by-Step Pipeline

```mermaid
flowchart TD
    A[Collect healthy-state baseline data] --> B[Extract feature vector per window]
    B --> C[Normalize features against baseline]
    C --> D[Select or fuse features]
    D --> E[Compute raw HI values across lifecycle]
    E --> F[Smooth HI e.g. moving average / exponential smoothing]
    F --> G[Evaluate HI: monotonicity, trendability, prognosability]
    G -->|Fails criteria| D
    G -->|Passes criteria| H[Deploy HI for RUL / threshold alarming]
```

1. **Baseline definition**: Identify a "healthy" operating window (e.g., first N cycles of run-to-failure data, or post-maintenance data) to establish a reference distribution.
2. **Feature normalization**: Normalize each feature relative to the baseline (z-score using healthy-state mean/std, or min-max scaling), which controls for unit-to-unit variability and sensor scale differences.
3. **Feature selection/fusion**: Retain or combine features with high monotonicity/trendability scores (see metrics below); discard features that are flat or highly erratic.
4. **Raw HI computation**: Apply the chosen fusion method (PCA distance, autoencoder error, weighted sum).
5. **Smoothing**: Apply a moving average, exponential weighted moving average (EWMA), or Savitzky-Golay filter to suppress noise-induced non-monotonicity without over-smoothing true degradation transitions.
6. **Quantitative evaluation**: Score the HI against the criteria below before deployment.

### Quantitative Evaluation Metrics

**Monotonicity** is commonly computed as:

$$M = \frac{1}{N-1}\left| \sum_{i=1}^{N-1} \text{sign}(x_{i+1} - x_i) \right|$$

where $x_i$ is the HI value at time step $i$ and $N$ is the number of observations. $M$ ranges from 0 (no consistent direction) to 1 (perfectly monotonic).

**Trendability** is typically the absolute Pearson correlation coefficient between the HI and operational time/cycle index:

$$T = \left| \frac{\sum_{i}(x_i - \bar{x})(t_i - \bar{t})}{\sqrt{\sum_i (x_i-\bar{x})^2}\sqrt{\sum_i (t_i - \bar{t})^2}} \right|$$

**Prognosability** measures the consistency of the HI's failure-state range across multiple units (lower variance in final HI values across units relative to the overall range indicates higher prognosability):

$$P = \exp\left(-\frac{\text{std}(x_{\text{final}})}{\text{mean}(|x_{\text{final}} - x_{\text{initial}}|)}\right)$$

These three metrics are frequently combined into a single composite fitness score to guide feature selection or fusion-weight optimization (e.g., via genetic algorithms or gradient-based optimization when weights are differentiable).

### Worked Example: PCA-Based HI for Bearing Degradation

**Example**

Given a feature matrix $F \in \mathbb{R}^{N \times d}$ (N time windows, d features such as RMS, kurtosis, crest factor, spectral kurtosis) extracted from vibration data:

1. Fit PCA on the healthy-state subset $F_{\text{healthy}}$, retaining $k$ components explaining ~95% variance.
2. For each new feature vector $f_i$, project onto the retained components to get $\hat{f}_i$, and compute the reconstruction residual:

$$Q_i = \|f_i - \hat{f}_i\|^2$$

3. $Q_i$ (the Squared Prediction Error) serves as the raw HI — it stays near zero while the bearing operates within the healthy subspace, and grows as new fault-induced feature patterns emerge outside that subspace.
4. Apply EWMA smoothing:

$$\text{HI}_i = \alpha Q_i + (1-\alpha)\,\text{HI}_{i-1}, \quad \alpha \in (0.1, 0.3]$$

5. Normalize to $[0, 1]$ using the maximum observed $Q$ across the full run-to-failure dataset (or a fixed failure threshold determined from historical units).

**Output**

A smoothed HI curve starting near 0 during healthy operation and trending toward 1 near failure, suitable as direct input to an RUL regression model or a threshold-crossing alarm (e.g., alarm when HI > 0.7).

### Health Indicator vs. Raw Feature: Illustrative Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
\<style\>
.lbl{font-family:sans-serif;font-size:13px;fill:#333;}
.title{font-family:sans-serif;font-size:14px;fill:#111;font-weight:bold;}
.axis{stroke:#888;stroke-width:1;}
\</style\>
<text x="20" y="20" class="title">Raw Feature vs. Fused HI over Asset Lifecycle (svg_diagram)</text>
<line x1="60" y1="140" x2="640" y2="140" class="axis" />
<text x="60" y="158" class="lbl">0</text>
<text x="600" y="158" class="lbl">Time (cycles) →</text>
<text x="10" y="60" class="lbl">Raw Kurtosis</text>
<polyline points="60,120 120,110 180,130 240,105 300,125 360,95 420,120 480,80 540,100 600,60" fill="none" stroke="#e07b39" stroke-width="2" />
<line x1="60" y1="290" x2="640" y2="290" class="axis" />
<text x="10" y="220" class="lbl">Fused HI (PCA-Q)</text>
<polyline points="60,285 120,283 180,280 240,270 300,255 360,230 420,195 480,150 540,100 600,60" fill="none" stroke="#2f6fab" stroke-width="2.5" />
<text x="500" y="295" class="lbl" fill="#2f6fab">Monotonic trend</text>
<text x="500" y="70" class="lbl" fill="#e07b39">Noisy, non-monotonic</text>
</svg>

The raw kurtosis trace fluctuates non-monotonically despite an underlying degradation trend, while the fused PCA-based HI produces a smoother, consistently increasing trajectory — illustrating the practical motivation for HI fusion over single-feature use.

### Common Pitfalls

- **Baseline contamination**: including early-stage degraded data in the "healthy" baseline biases the reference distribution and suppresses early fault sensitivity.
- **Over-smoothing**: aggressive filtering can mask the onset of accelerated degradation (the "knee point"), delaying alarm triggering.
- **Operating-condition confounding**: for variable-speed/variable-load assets, HI must be normalized per operating regime (e.g., using condition-specific baselines or condition-indicator regression) or degradation-driven changes will be conflated with load-driven changes. [Inference: the specific normalization strategy required is asset- and regime-dependent and should be validated empirically per application.]
- **Cross-unit generalization failure**: an HI tuned on one unit's run-to-failure data may not transfer directly to another unit of nominally the same type due to manufacturing variance; prognosability metrics should be validated across a fleet, not a single unit, before deployment.

### Key Points

- HI construction transforms extracted features into a single degradation-tracking signal via physics-based, statistical/fusion-based, or data-driven methods.
- Monotonicity, trendability, and prognosability are the standard quantitative criteria for evaluating HI quality.
- PCA-based reconstruction error and autoencoder reconstruction error are among the most widely applied unsupervised fusion techniques in current condition-monitoring literature.
- Baseline (healthy-state) definition quality directly determines HI validity; contamination or poor normalization is the most common source of downstream RUL prediction error.

**Related Topics**

- Degradation Trend Extraction and Knee-Point Detection
- Remaining Useful Life (RUL) Estimation Models
- Operating-Condition Normalization for Multi-Regime Assets
- Autoencoder-Based Anomaly Scoring for Condition Monitoring
- Feature Selection via Monotonicity/Trendability Optimization
- Run-to-Failure Dataset Construction and Censoring Handling
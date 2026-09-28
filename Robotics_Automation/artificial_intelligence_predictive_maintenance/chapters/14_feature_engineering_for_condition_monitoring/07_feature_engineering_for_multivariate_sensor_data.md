## Feature Engineering for Multivariate Sensor Data


### Overview

Multivariate sensor data arises when an asset is instrumented with multiple sensors — vibration accelerometers on different axes/locations, temperature, pressure, acoustic emission, current/voltage, oil debris, RPM/tachometer — each producing a time series simultaneously. Feature engineering for multivariate data goes beyond independently extracting univariate features per channel (as covered by standard time/frequency-domain extraction): it must additionally capture **cross-sensor relationships**, **synchronization/timing issues**, and **heterogeneous sampling rates**, since degradation mechanisms often manifest jointly across sensors before they are individually detectable in any single channel.

### Role in the Pipeline

```mermaid
flowchart LR
    A[Multiple Raw Sensor Streams] --> B[Per-Sensor Preprocessing & Synchronization]
    B --> C[Per-Channel Univariate Feature Extraction]
    B --> D[Cross-Sensor Feature Extraction]
    C --> E[Combined Multivariate Feature Vector]
    D --> E
    E --> F[Automated Feature Selection]
    E --> G[Dimensionality Reduction]
    E --> H[Health Indicator Construction]
```

### Core Challenges Specific to Multivariate Data

```mermaid
flowchart TD
    M[Multivariate Feature Engineering Challenges] --> C1["Heterogeneous Sampling Rates"]
    M --> C2["Cross-Sensor Time Synchronization"]
    M --> C3["Missing / Asynchronous Data"]
    M --> C4["Sensor-to-Sensor Correlation & Redundancy"]
    M --> C5["Operating-Condition Confounding Across Channels"]
    M --> C6["High-Dimensional Combinatorial Feature Growth"]
```

- **Heterogeneous sampling rates**: vibration is often sampled at kHz rates while temperature or process variables are sampled at Hz or sub-Hz rates, requiring resampling/alignment before joint feature computation.
- **Cross-sensor synchronization**: sensors on separate data acquisition channels or wireless nodes may have independent clocks; timestamp alignment or cross-correlation-based lag correction is required before computing cross-channel features.
- **Combinatorial feature growth**: computing pairwise cross-sensor features across $n$ channels produces $O(n^2)$ candidate features, compounding the dimensionality problem addressed by Dimensionality Reduction Techniques and Automated Feature Selection Methods.

### Per-Channel (Univariate) Feature Extraction — Baseline Layer

Before cross-sensor features are computed, each channel is independently processed using standard time-domain (RMS, kurtosis, crest factor, skewness), frequency-domain (spectral peaks, band energies, spectral kurtosis), and time-frequency (wavelet packet energy, STFT-based features) extraction. This produces a per-channel feature vector $f^{(c)} \in \mathbb{R}^{d_c}$ for each channel $c = 1, \dots, n$, which forms the baseline layer that cross-sensor features are computed on top of.

### Cross-Sensor (Multivariate-Specific) Feature Categories

```mermaid
flowchart TD
    X[Cross-Sensor Features] --> X1["Correlation-Based"]
    X --> X2["Coherence / Cross-Spectral"]
    X --> X3["Phase / Lag-Based"]
    X --> X4["Multivariate Statistical Distance"]
    X --> X5["Graph / Network-Based"]
    X1 --> A1["Pearson Cross-Correlation"]
    X2 --> B1["Magnitude-Squared Coherence"]
    X2 --> B2["Cross Power Spectral Density"]
    X3 --> C1["Cross-Correlation Time Lag"]
    X3 --> C2["Phase Synchronization Index"]
    X4 --> D1["Mahalanobis Distance"]
    X4 --> D2["Hotelling's T²"]
    X5 --> E1["Sensor Correlation Graph Metrics"]
```

#### Correlation-Based Features

The Pearson cross-correlation between two channels $x$ and $y$ over a window quantifies linear co-movement:

$$\rho_{xy} = \frac{\sum_i (x_i - \bar{x})(y_i - \bar{y})}{\sqrt{\sum_i(x_i-\bar{x})^2}\sqrt{\sum_i(y_i-\bar{y})^2}}$$

A shift in $\rho_{xy}$ over the asset lifecycle (e.g., two normally correlated vibration axes decorrelating as a bearing develops asymmetric wear) is itself a degradation-sensitive feature, distinct from either channel's individual statistics.

#### Coherence and Cross-Spectral Features

Magnitude-squared coherence measures frequency-resolved linear correlation between two signals:

$$C_{xy}(f) = \frac{|P_{xy}(f)|^2}{P_{xx}(f)\,P_{yy}(f)}$$

where $P_{xy}(f)$ is the cross power spectral density and $P_{xx}(f)$, $P_{yy}(f)$ are the individual auto power spectral densities. Coherence in specific frequency bands (e.g., a shaft's rotational frequency and its harmonics across two bearing housing accelerometers) can reveal mechanical coupling changes as a fault develops, such as increased or decreased transmission of vibration energy between measurement points.

#### Phase and Lag-Based Features

The time lag $\tau^*$ maximizing cross-correlation between two channels:

$$\tau^* = \arg\max_{\tau} \sum_i x_i \, y_{i+\tau}$$

can indicate a shift in signal propagation path or timing (e.g., a developing looseness or misalignment changing vibration transmission timing between two accelerometer locations on a rotating machine).

#### Multivariate Statistical Distance Features

Rather than treating sensors independently, the full multivariate feature vector across all channels can be summarized via a single distance-from-healthy-baseline metric — connecting directly to the PCA-based Health Indicator approach:

$$D^2_{\text{Mahalanobis}} = (x - \mu)^\top \Sigma^{-1} (x - \mu)$$

where $\mu$ and $\Sigma$ are the mean vector and covariance matrix estimated from healthy-state multivariate data. This single scalar naturally captures joint deviations across sensors that would not appear as an outlier in any single channel individually.

#### Graph/Network-Based Features

For systems with many sensors (e.g., a multi-bearing drivetrain or a fleet of interconnected process sensors), a correlation graph can be constructed by thresholding pairwise correlation or coherence values into graph edges, and standard graph metrics (node degree, clustering coefficient, graph density) computed per window serve as features summarizing how sensor interdependency structure evolves as degradation progresses. [Inference: this approach is more common in research literature on complex multi-component systems than in standard single-asset condition monitoring, and its practical benefit over simpler pairwise correlation features should be validated against a specific use case.]

### Sensor Fusion Architectures

```mermaid
flowchart TD
    F[Multivariate Fusion Strategies] --> L1["Data-Level Fusion (raw signal fusion pre-extraction)"]
    F --> L2["Feature-Level Fusion (concatenate per-channel features)"]
    F --> L3["Decision-Level Fusion (combine per-channel model outputs)"]
    L1 --> D1["e.g. weighted raw signal combination, requires tight synchronization"]
    L2 --> D2["Most common: concatenate univariate + cross-sensor features into one vector"]
    L3 --> D3["e.g. ensemble voting across per-sensor fault classifiers"]
```

- **Data-level (early) fusion**: raw or lightly preprocessed signals from multiple sensors are combined before any feature extraction (e.g., multi-channel input to a 1D-CNN or LSTM). Requires the tightest synchronization and is most sensitive to sampling-rate mismatches.
- **Feature-level (mid) fusion**: the most common approach in classical condition-monitoring pipelines — per-channel univariate features and cross-sensor features are concatenated into a single feature vector, then passed to Dimensionality Reduction Techniques or Automated Feature Selection Methods.
- **Decision-level (late) fusion**: each sensor (or sensor group) independently produces a health assessment or fault classification, and these are combined via voting, weighted averaging, or a meta-classifier. More robust to individual sensor failure but discards cross-sensor interaction information that feature-level fusion captures.

### Handling Heterogeneous Sampling Rates

**Example**

A drivetrain is instrumented with a vibration accelerometer at 25.6 kHz and a temperature RTD at 1 Hz. To compute a joint feature window:

1. Define a common window duration (e.g., 10 seconds) aligned to synchronized timestamps from both channels.
2. Downsample or aggregate the vibration channel's high-rate univariate features (already computed per 10-second window, e.g., RMS, kurtosis) to match the temperature channel's single value per window — no resampling of raw vibration is needed since feature extraction already reduces it to one value per window.
3. For any cross-channel feature requiring point-to-point alignment (e.g., cross-correlation between two vibration channels of similar rate), resample the lower-rate channel via interpolation (linear or cubic spline) to match the higher-rate channel's timestamps within the shared window, or downsample the higher-rate channel to the lower rate if only coarse-time-scale coupling is of interest.

**Output**

A single row per window containing all per-channel and cross-channel features, timestamp-aligned, suitable as input to the same downstream feature selection/fusion stages used for single-sensor data.

### Comparative Guidance

| Approach | Captures Cross-Sensor Interaction | Synchronization Sensitivity | Computational Cost | Typical Use Case |
| --- | --- | --- | --- | --- |
| Per-channel univariate only | No | Low | Low | Baseline; simple single-dominant-sensor systems |
| Correlation/coherence features | Yes (linear, frequency-resolved) | Medium | Medium | Multi-accelerometer rotating machinery |
| Mahalanobis/T² distance | Yes (joint statistical) | Medium | Low-Medium | Direct multivariate HI construction |
| Data-level fusion (CNN/LSTM) | Yes (learned, nonlinear) | High | High | End-to-end deep learning pipelines with tightly synced high-rate sensors |
| Graph-based features | Yes (structural) | Medium | Medium-High | Complex multi-component systems, research-stage |

### Common Pitfalls

- **Computing cross-sensor features on misaligned timestamps**: even small clock drift between data acquisition channels can introduce spurious phase/lag artifacts in cross-correlation or coherence features.
- **Combinatorial explosion without downstream selection**: naively computing all pairwise cross-sensor features across many channels produces a feature count that grows quadratically, making Automated Feature Selection Methods or Dimensionality Reduction Techniques a required subsequent step rather than optional.
- **Treating a sensor dropout as a valid zero/null feature value**: missing or dead-channel data must be explicitly flagged and imputed or excluded, not silently treated as a legitimate low reading, or downstream statistical/ML models will learn spurious associations with sensor failure events rather than asset degradation.
- **Assuming cross-sensor relationships are stationary across operating conditions**: correlation/coherence between two channels can shift with load or speed independent of degradation; per-condition baselining (similar to the operating-condition normalization caveat under Health Indicator Construction) is necessary to avoid confounding operating-regime changes with fault onset. [Inference: the extent of this confounding is asset- and sensor-pair-specific and should be validated empirically before deploying a cross-sensor feature as a degradation indicator.]

**Related Topics**

- Health Indicator Construction (Mahalanobis/T²-based multivariate HI)
- Dimensionality Reduction Techniques
- Automated Feature Selection Methods
- Time-Frequency Domain Feature Extraction
- Multi-Sensor Data Fusion Architectures for Deep Learning Models
- Missing Data Imputation for Time-Series Condition Monitoring
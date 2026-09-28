## Degradation Modeling Approaches


### Overview

Degradation modeling quantifies how an asset's health state evolves over time under operating stressors, forming the mathematical foundation for Remaining Useful Life (RUL) estimation in predictive maintenance (PdM). Approaches range from purely physics-based models grounded in materials science to purely data-driven models learned from sensor history, with hybrid physics-informed methods occupying a growing middle ground.

### Classification of Degradation Modeling Approaches

Degradation models are broadly categorized along two axes: **model origin** (physics-based, data-driven, hybrid) and **degradation representation** (deterministic trend, stochastic process, state-space).

#### Physics-Based Models

These models derive degradation equations from first-principles materials science or mechanics, requiring explicit knowledge of failure mechanisms.

- **Paris' Law** (fatigue crack growth): $\frac{da}{dN} = C(\Delta K)^m$, relating crack growth rate per cycle to stress intensity factor range $\Delta K$, with material constants $C$, $m$.
- **Archard's Wear Law**: $V = K \frac{F \cdot d}{H}$, relating wear volume $V$ to normal load $F$, sliding distance $d$, material hardness $H$, and wear coefficient $K$.
- **Arrhenius-based chemical degradation**: covered in thermal insulation aging, applicable to lubricant oxidation, battery electrolyte decomposition, and polymer degradation.

**Key Points**

- Physics-based models generalize well outside the training data's operating envelope, since they encode causal mechanisms rather than correlations.
- They require accurate material property inputs and simplifying assumptions (e.g., uniform stress distribution) that may not hold for a specific asset's actual geometry and loading, limiting fidelity for complex real-world components.

#### Data-Driven Models

These models learn the mapping from sensor observations to degradation state or RUL directly from historical run-to-failure data, without explicit physical equations.

**Statistical/Time-Series Approaches**

- **Trend extrapolation**: fitting linear, exponential, or polynomial curves to a health indicator (HI) time series and projecting to a failure threshold.
- **Autoregressive models (AR, ARIMA)**: model the HI as a function of its own past values, suited to stationary or trend-stationary degradation signals.
- **Hidden Markov Models (HMMs)**: model degradation as transitions between discrete latent health states (e.g., Healthy → Degrading → Critical), inferred from observable sensor emissions.
- **Kalman Filter / Particle Filter**: recursive Bayesian state estimators that track a continuous latent degradation state, updating estimates as new sensor data arrives; particle filters extend this to non-linear, non-Gaussian degradation dynamics via Monte Carlo sampling.

**Machine Learning Approaches**

- **Regression models** (Random Forest, Gradient Boosting, Support Vector Regression) mapping engineered features (statistical, frequency-domain) directly to RUL.
- **Recurrent architectures** (LSTM, GRU) capturing temporal dependencies in raw or lightly processed sensor sequences, well-suited to variable-length degradation trajectories such as those in the NASA C-MAPSS turbofan degradation benchmark dataset.
- **Convolutional architectures (1D-CNN, CNN-LSTM hybrids)** for automatic feature extraction from raw vibration or current waveforms, avoiding manual feature engineering.
- **Transformer-based architectures** applying self-attention over sensor time series, increasingly used where long-range temporal dependencies matter and where attention weights offer some interpretability into which historical periods most influence the current RUL estimate.

**[Inference]** The relative performance ranking among these architectures (LSTM vs. CNN vs. Transformer) is dataset- and failure-mode-dependent; published benchmark leaderboards (e.g., on C-MAPSS) shift periodically and should not be treated as a universal ranking across all PdM applications.

#### Stochastic Process Models

These treat degradation as a random process evolving over time, well-suited to natural degradation variability across a fleet of nominally identical assets.

- **Wiener Process**: models degradation as $X(t) = X(0) + \mu t + \sigma B(t)$, where $B(t)$ is standard Brownian motion, $\mu$ is drift rate, $\sigma$ is diffusion coefficient. Suitable for degradation that can non-monotonically fluctuate (e.g., measured wear with noise).
- **Gamma Process**: models strictly monotonic cumulative degradation (e.g., crack growth, corrosion depth) as independent gamma-distributed increments, avoiding the possibility of "negative degradation" that a Wiener process could otherwise produce.
- **Inverse Gaussian Process**: an alternative monotonic degradation model with different tail behavior than the Gamma process, sometimes better fitting fatigue and wear datasets. [Inference] Selection between Gamma and Inverse Gaussian processes for a given asset generally requires empirical goodness-of-fit testing rather than a priori theoretical preference.

RUL under a stochastic process model is typically defined via first-passage time to a failure threshold $D_f$:

$$T_{RUL} = \inf\{t : X(t) \geq D_f\}$$

#### Hybrid / Physics-Informed Models

Hybrid approaches embed physical constraints or equations into data-driven architectures, aiming to combine the extrapolation robustness of physics-based models with the pattern-recognition strength of ML.

- **Physics-Informed Neural Networks (PINNs)**: incorporate governing differential equations (e.g., Paris' Law) as additional loss terms during neural network training, penalizing predictions that violate known physical constraints.
- **Kalman filter + ML residual correction**: a physics-based Kalman filter provides a baseline state estimate, with an ML model trained to correct systematic residual errors the physical model cannot capture.
- **Digital twin-based approaches**: a calibrated physics simulation of the specific asset runs in parallel with real sensor data, with the discrepancy (simulation vs. observed) used as a degradation indicator itself.

### Health Indicator (HI) Construction

Before degradation modeling, raw sensor data is typically compressed into a scalar or low-dimensional **Health Indicator** that should be monotonic (or near-monotonic) and correlate with physical degradation state.

**Key Points**

- Common HI construction methods: Principal Component Analysis (PCA) of multivariate sensor data, autoencoder reconstruction error, statistical features (RMS, kurtosis, crest factor for vibration), or a single physically meaningful measurement (crack length, insulation resistance).
- HI quality is commonly assessed using **monotonicity**, **trendability**, and **prognosability** metrics before being used as a degradation model input — a poorly constructed HI (noisy or non-monotonic) will degrade the performance of any downstream degradation model regardless of model sophistication.

### Model Selection Considerations

| Approach | Data Requirement | Extrapolation Robustness | Interpretability | Typical Use Case |
| --- | --- | --- | --- | --- |
| Physics-based | Low (material properties) | High | High | Well-understood single failure mechanisms (fatigue, wear) |
| Statistical time-series | Moderate | Moderate | Moderate | Simple trend-based HI, limited historical failures |
| Stochastic process | Moderate | Moderate-High | High | Fleet-level degradation with natural variability |
| Machine learning (regression/DL) | High (many run-to-failure examples) | Low-Moderate | Low-Moderate | Complex, multivariate degradation with rich historical data |
| Hybrid/physics-informed | Moderate | High | Moderate-High | Sparse failure data, safety-critical extrapolation needs |

### Degradation Modeling Workflow

```mermaid
flowchart TD
    A[Raw Multi-Sensor Data] --> B[Feature Extraction]
    B --> C[Health Indicator Construction]
    C --> D{HI Quality Check: Monotonicity, Trendability}
    D -->|Insufficient| B
    D -->|Sufficient| E{Failure Mechanism Known?}
    E -->|Yes, well-characterized| F[Physics-Based Model]
    E -->|No / Complex multivariate| G[Data-Driven Model]
    E -->|Partial physical knowledge| H[Hybrid Physics-Informed Model]
    F --> I[Degradation Trajectory / State Estimate]
    G --> I
    H --> I
    I --> J[First-Passage Time to Failure Threshold]
    J --> K[RUL Distribution / Point Estimate]
    K --> L[Maintenance Decision Support]
```

### Example: Bearing Degradation Modeling Pipeline

**Example**

1. Raw tri-axial vibration data sampled at 20 kHz from a rolling-element bearing.
2. Feature extraction: RMS, kurtosis, and envelope spectrum energy at ball-pass frequencies.
3. HI construction: PCA reduces multi-feature space to a single monotonic health score.
4. Degradation model: A Gamma process is fit to historical run-to-failure HI trajectories from nominally identical bearings, since bearing wear is physically monotonic (cumulative material loss).
5. RUL estimation: First-passage time of the fitted Gamma process to a pre-defined failure threshold (e.g., HI exceeding 3σ from baseline) yields a probabilistic RUL distribution rather than a single point estimate.
6. **[Inference]** The resulting RUL confidence interval width typically narrows as more of the degradation trajectory is observed, though the specific narrowing rate depends on the process's estimated diffusion/shape parameters and is asset-specific.

**Related Topics**

- Remaining Useful Life (RUL) Estimation and Uncertainty Quantification
- Health Indicator Construction and Prognosability Metrics
- Physics-Informed Neural Networks (PINNs) for Prognostics
- Gamma and Wiener Process Parameter Estimation from Fleet Data
- Digital Twin Architectures for Asset-Specific Degradation Tracking
- NASA C-MAPSS and Benchmark Datasets for Prognostics Model Validation
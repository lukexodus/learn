## Trend and Seasonality Decomposition

### Overview

Trend and seasonality decomposition separates a time series into interpretable additive or multiplicative components — a long-term **trend**, a periodic **seasonal** component, and an irregular **residual** — enabling analysts to isolate the slow-moving degradation signal from cyclical operational patterns (e.g., diurnal thermal cycles, weekly duty-cycle patterns, or shift-based load variation) that would otherwise obscure or be mistaken for genuine degradation trends. This is a foundational exploratory technique that directly informs the operating-condition normalization and Health Indicator Construction stages downstream.

### Role in the Pipeline

```mermaid
flowchart LR
    A[Raw Sensor Time Series] --> B[Trend and Seasonality Decomposition]
    B --> C[Trend Component]
    B --> D[Seasonal Component]
    B --> E[Residual Component]
    C --> F[Degradation Trend Extraction / Health Indicator Construction]
    D --> G[Operating-Condition Normalization]
    E --> H[Anomaly / Change-Point Detection]
```

### The Decomposition Model

A time series $y_t$ is modeled as a combination of trend $T_t$, seasonal $S_t$, and residual $R_t$ components, in one of two standard forms:

**Additive model** (used when seasonal fluctuation magnitude is roughly constant regardless of trend level):

$$y_t = T_t + S_t + R_t$$

**Multiplicative model** (used when seasonal fluctuation magnitude scales with the trend level, common in sensor data where noise or cyclic amplitude grows as a machine degrades):

$$y_t = T_t \times S_t \times R_t$$

A multiplicative series can be converted to additive form via log transform: $\log(y_t) = \log(T_t) + \log(S_t) + \log(R_t)$, allowing additive decomposition methods to be applied uniformly.

```mermaid
flowchart TD
    A[Raw Time Series] --> B{Seasonal amplitude constant or scales with trend?}
    B -->|Constant| C[Additive Decomposition]
    B -->|Scales with trend| D[Multiplicative Decomposition]
    D --> E[Optional: log-transform then treat as additive]
    C --> F[T_t, S_t, R_t]
    E --> F
```

### Decomposition Methods

```mermaid
flowchart TD
    M[Decomposition Methods] --> M1["Classical Decomposition (Moving Average)"]
    M --> M2["STL (Seasonal-Trend decomposition using LOESS)"]
    M --> M3["X-13ARIMA-SEATS"]
    M --> M4["Empirical Mode Decomposition (EMD)"]
    M --> M5["Wavelet-Based Decomposition"]
```

#### Classical Decomposition (Moving Average)

The trend component is estimated first via a centered moving average with a window equal to the seasonal period $p$:

$$T_t = \frac{1}{p}\sum_{i=-p/2}^{p/2} y_{t+i}$$

The detrended series ($y_t - T_t$ for additive, $y_t / T_t$ for multiplicative) is then averaged across corresponding periods (e.g., all Mondays, or all hour-of-day values) to estimate the seasonal component $S_t$, and the residual is whatever remains. Classical decomposition is simple and interpretable but assumes a fixed, non-evolving seasonal pattern and handles trend nonlinearity poorly, since the moving-average trend estimate lags behind sharp trend changes.

#### STL (Seasonal-Trend Decomposition using LOESS)

STL is the standard modern approach, using iterative LOESS (locally weighted regression) smoothing to estimate trend and seasonal components, allowing the seasonal component to evolve over time (unlike classical decomposition's fixed seasonal assumption) and providing robustness to outliers via an optional robust-fitting iteration that downweights extreme residuals.

```mermaid
flowchart TD
    A[Initial series] --> B[Inner loop: LOESS-smooth seasonal component]
    B --> C[Inner loop: LOESS-smooth trend component]
    C --> D[Compute residual]
    D --> E{Robust outer loop enabled?}
    E -->|Yes| F[Downweight high-residual points, re-run inner loop]
    E -->|No| G[Finalize T_t, S_t, R_t]
    F --> B
```

STL exposes tunable parameters controlling smoothness:

- **Seasonal window**: controls how much the seasonal component is allowed to change from cycle to cycle; a larger window enforces a more stable (less time-varying) seasonal pattern.
- **Trend window**: controls trend smoothness; a smaller window allows the trend to track faster underlying changes (relevant for capturing an accelerating degradation trend near end-of-life) at the cost of increased sensitivity to noise.

STL's evolving-seasonal capability and robustness to outliers make it generally preferable to classical decomposition for condition-monitoring applications, where operational patterns (e.g., a duty cycle change) and isolated sensor glitches are both common. [Inference: the specific window parameter choices that best separate degradation trend from operational seasonality are dataset-dependent and typically require empirical tuning against domain knowledge of the asset's known duty cycle.]

#### X-13ARIMA-SEATS

A more elaborate decomposition method originating from econometric time-series analysis, combining ARIMA-based modeling with seasonal adjustment. It offers refined handling of calendar effects (e.g., varying month lengths, holiday effects) but is comparatively less common in industrial condition-monitoring contexts than STL, where such calendar-specific effects are typically less relevant than machine duty-cycle patterns. [Inference: adoption of X-13ARIMA-SEATS specifically for sensor/condition-monitoring time series is uncommon relative to its use in economic and business time series, and its applicability should be assessed against whether the asset's operational pattern actually resembles calendar-driven seasonality.]

#### Empirical Mode Decomposition (EMD)

EMD is a data-adaptive decomposition method (distinct from STL's fixed additive/multiplicative model) that decomposes a signal into a finite set of Intrinsic Mode Functions (IMFs) plus a residual trend, without requiring a pre-specified seasonal period:

$$y_t = \sum_{k=1}^{K} \text{IMF}_k(t) + R_t(t)$$

Each IMF represents an oscillatory mode at a locally-defined frequency, extracted via an iterative "sifting" process that identifies local extrema and constructs upper/lower envelopes. EMD is particularly relevant for condition-monitoring vibration signals with non-stationary, amplitude- and frequency-modulated oscillatory content that a fixed-period seasonal model cannot capture — connecting to the time-frequency feature extraction methods used in Feature Engineering for Multivariate Sensor Data. A well-known variant, Ensemble EMD (EEMD), adds controlled noise across multiple decomposition trials and averages the results to mitigate EMD's mode-mixing problem (where a single IMF spuriously contains oscillations of disparate frequencies).

#### Wavelet-Based Decomposition

Wavelet multi-resolution decomposition splits a signal into approximation (low-frequency, trend-like) and detail (high-frequency, oscillatory) coefficients across multiple scales using a discrete wavelet transform, providing simultaneous time and frequency localization that Fourier-based classical/STL decomposition lacks. This is especially relevant when the "seasonal" or cyclic content of interest occurs at multiple distinct time scales simultaneously (e.g., a bearing signal with both daily thermal cycling and per-revolution periodicity).

### Application to Condition Monitoring: Separating Duty Cycle from Degradation

**Example**

A pump's discharge pressure sensor exhibits a clear daily cyclic pattern driven by a scheduled operating shift pattern, superimposed on a slow upward drift hypothesized to reflect impeller wear over several months of operation.

1. Apply STL decomposition with a seasonal period corresponding to 24 hours (in samples, based on the sensor's sampling rate).
2. Inspect the extracted trend component $T_t$ in isolation — this represents the slow-moving signal with the daily operational cycle removed, directly usable as a candidate degradation-tracking feature.
3. Inspect the seasonal component $S_t$ separately to confirm it captures the expected daily shift pattern and does not contain leaked degradation-driven drift (a sign of an inappropriate seasonal window setting).
4. Evaluate the residual $R_t$ for anomalous spikes not explained by either trend or seasonal structure — these are candidates for the Anomaly and Change-Point Detection stage.

**Output**

A cleanly separated trend series suitable as direct input to Health Indicator Construction (bypassing the confounding daily operational cycle), plus a validated seasonal component confirming the operational pattern is correctly captured rather than contaminating the degradation signal, plus a residual series for downstream anomaly screening.

### Comparative Guidance

| Method | Handles Evolving Seasonality | Requires Fixed Period | Robust to Outliers | Best Suited For |
| --- | --- | --- | --- | --- |
| Classical (moving average) | No | Yes | No | Simple, quick first-pass decomposition |
| STL | Yes | Yes (period specified) | Yes (robust mode) | General-purpose CM decomposition, evolving duty cycles |
| X-13ARIMA-SEATS | Yes | Yes | Partial | Calendar-effect-heavy series (less common in CM) |
| EMD / EEMD | Yes (fully adaptive) | No | Partial | Non-stationary vibration/oscillatory signals, no known fixed period |
| Wavelet decomposition | Yes | No (multi-scale) | Partial | Multi-time-scale cyclic content |

### Common Pitfalls

- **Choosing the wrong seasonal period**: an incorrectly specified period (e.g., using a 24-hour period when the actual operational cycle is shift-based at 8 hours) causes the seasonal component to leak into the trend or residual, corrupting the degradation signal the trend is meant to isolate.
- **Treating the raw trend component as a ready-to-use Health Indicator without further evaluation**: the extracted trend still requires the standard monotonicity, trendability, and prognosability evaluation introduced under Health Indicator Construction before being deployed — decomposition isolates a candidate signal, it does not guarantee prognostic quality.
- **Applying additive decomposition to a series with multiplicative seasonality**: this produces a seasonal component whose amplitude fails to track the growing/shrinking cyclic pattern correctly, leaving systematic structure in the residual that can be mistaken for anomalous behavior.
- **Ignoring non-stationary or multi-period cyclic content**: real industrial operational patterns often combine multiple overlapping cycles (daily, weekly, batch-based) that a single fixed-period STL or classical decomposition cannot fully capture; EMD or multi-seasonal extensions (e.g., MSTL) should be considered when this is suspected. [Inference: whether a single-period or multi-period decomposition is necessary depends on the specific asset's operational schedule and should be verified against known duty-cycle documentation rather than assumed.]

**Related Topics**

- Health Indicator Construction
- Operating-Condition Normalization for Multi-Regime Assets
- Anomaly and Change-Point Detection in Time Series
- Empirical Mode Decomposition for Vibration Signal Analysis
- Visualizing Multivariate Time Series
- Degradation Trend Extraction and Knee-Point Detection
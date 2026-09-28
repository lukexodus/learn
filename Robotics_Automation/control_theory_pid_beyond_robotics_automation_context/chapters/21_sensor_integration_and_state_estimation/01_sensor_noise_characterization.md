## Sensor Noise Characterization

### Overview

Sensor noise characterization is the process of quantifying the statistical properties of measurement error in a sensor — a foundational prerequisite for nearly all state estimation techniques (Kalman filtering, sensor fusion, observer design) used throughout robotics and control. Every estimator that combines sensor measurements with a dynamic model relies on an explicit or implicit noise model to weight how much a given measurement should be trusted, and mischaracterized noise is one of the most common root causes of poorly performing or divergent state estimators.

### Key Points

- **Noise is not a single number**: A complete noise characterization typically requires the noise's distribution (commonly assumed Gaussian, but not always), its variance/covariance structure, its correlation across time (white vs. colored), and its correlation across multiple sensor axes or channels.
- **Bias and noise are distinct**: A sensor can have zero-mean noise but nonzero, slowly-varying bias — these require fundamentally different modeling and compensation strategies (noise is typically handled via filtering/averaging, bias via explicit estimation and subtraction).
- **Noise characteristics are frequently non-stationary**: Many real sensors (especially MEMS IMUs) exhibit noise whose statistics depend on temperature, time since power-on, or operating conditions, making a single static noise specification only an approximation of real behavior.

### Fundamental Noise Descriptors

**White noise**: Noise with a flat power spectral density (equal power at all frequencies) and zero autocorrelation at nonzero time lag — the simplest and most common assumption in Kalman filter design, characterized entirely by its variance $\sigma^2$ (or covariance matrix $R$ for multi-dimensional measurements).

**Colored noise**: Noise with a non-flat power spectral density, exhibiting temporal correlation — common in real sensors where the "true" noise process is filtered white noise, requiring an augmented state-space model (a shaping filter) if the correlation must be explicitly accounted for in an estimator, since a standard Kalman filter's optimality assumptions rely on white measurement noise.

**Bias (systematic error)**: A slowly time-varying or constant offset, distinct from the zero-mean random noise component. For inertial sensors, bias is frequently itself modeled as a random process (e.g., a random walk) rather than a true constant, since real sensor bias drifts slowly over time and with temperature.

**Scale factor error**: A multiplicative error proportional to the true signal magnitude, common in accelerometers and gyroscopes, distinct from both additive noise and bias.

### The Allan Variance Method

The **Allan variance** is a widely used technique, originally developed for characterizing frequency standards (oscillators) and now standard practice for inertial sensor (accelerometer, gyroscope) noise characterization, that decomposes a sensor's total noise into distinct underlying noise processes by examining how measurement variance changes as a function of averaging time.

**Procedure**: Given a long, stationary time series of sensor output (e.g., a gyroscope held stationary for an extended period), compute the variance of successive non-overlapping average values over increasing averaging times $\tau$, then plot $\sigma(\tau)$ (or $\log\sigma(\tau)$) against $\log\tau$.

**Key characteristics — Interpreting the Allan deviation plot**:

- A slope of $-1/2$ on the log-log plot indicates dominant **angle random walk** (ARW, for gyroscopes) or **velocity random walk** (VRW, for accelerometers) — pure white noise integrated over time, decreasing with more averaging.
- A flat region (slope $0$) indicates **bias instability** — a noise floor representing the best achievable stability at that sensor, unimprovable by further averaging within that time window.
- A slope of $+1/2$ at longer averaging times indicates **rate random walk** — a slowly accumulating drift process that *worsens* with longer averaging, often attributed to slow thermal or aging effects.
- The minimum point of the Allan deviation curve (transition between the $-1/2$ and $+1/2$ regions) identifies the bias instability value and the optimal averaging time for that sensor.

**[Inference]** The Allan variance method is specifically valuable because it distinguishes multiple superimposed noise processes (white noise, bias instability, rate random walk, and sometimes others such as quantization noise or flicker noise) that a simple single-number variance calculation over one fixed time window would conflate into a single, less diagnostically useful figure.

### Practical Noise Estimation for Kalman Filter Tuning

**Static/stationary data collection**: The most direct approach collects sensor data while the true quantity being measured is known and constant (e.g., a stationary IMU, a GPS receiver at a precisely known surveyed location), then computes sample variance directly:

$$\hat\sigma^2 = \frac{1}{N-1}\sum_{i=1}^{N}(x_i - \bar x)^2$$

**Cross-sensor comparison**: When a higher-accuracy reference sensor is available (e.g., comparing a consumer GPS against a survey-grade RTK GPS, or comparing a MEMS IMU against a fiber-optic reference gyroscope), the residual between the two provides a direct empirical noise estimate for the lower-accuracy sensor.

**Innovation-based tuning (post-hoc filter validation)**: After deploying a Kalman filter with an initial noise covariance estimate, the filter's **innovation sequence** (the difference between actual and predicted measurements) should itself be white and have a covariance matching the filter's predicted innovation covariance if the noise model is correctly specified — statistical tests on the innovation sequence (e.g., checking for whiteness via autocorrelation, or comparing sample variance to predicted variance) provide a feedback mechanism for refining noise parameter estimates.

**Key characteristics:**

- **[Inference]** In practice, initial noise covariance values are often obtained from a manufacturer's datasheet (typically specifying quantities like noise density in $\text{units}/\sqrt{\text{Hz}}$ for inertial sensors) as a starting point, then refined empirically via static data collection and/or innovation-based tuning, since datasheet values represent nominal/typical specifications that may not exactly match a specific individual unit's actual performance.

### Manufacturer Noise Specifications: Reading Datasheets

Inertial sensor datasheets commonly specify noise as a **noise spectral density** (e.g., $\mu g/\sqrt{\text{Hz}}$ for accelerometers, $°/\text{s}/\sqrt{\text{Hz}}$ or $°/\sqrt{\text{hr}}$ for gyroscopes) rather than a simple variance, because the effective noise variance depends on the sensor's output bandwidth/sample rate:

$$\sigma^2 = (\text{noise density})^2 \times \text{bandwidth}$$

**Key characteristics:**

- This bandwidth dependence means simply copying a datasheet's headline noise figure into a Kalman filter's covariance matrix without accounting for the actual sample rate/bandwidth in use will generally produce an incorrect (usually too large, if a wider reference bandwidth was used in the spec) noise covariance value.
- **[Inference]** Given the frequent mismatch between datasheet test conditions and actual deployment configuration (sample rate, temperature, individual unit variation), most practitioners treat datasheet noise specifications as a reasonable starting point for initial filter design, to be refined via empirical characterization (Allan variance or static data collection) once the sensor is integrated into the actual system.

### Comparative Summary

| Noise Type | Characteristic Signature | Allan Deviation Slope | Typical Mitigation |
| --- | --- | --- | --- |
| White noise (ARW/VRW) | Zero autocorrelation, flat PSD | $-1/2$ | Averaging/filtering, Kalman filter measurement update |
| Bias instability | Noise floor, doesn't improve with more averaging | $0$ (flat) | Bias state estimation, periodic recalibration |
| Rate random walk | Slowly accumulating drift | $+1/2$ | Bounding via absolute reference (e.g., GPS, magnetometer) |
| Scale factor error | Error proportional to signal magnitude | Not directly shown on standard Allan plot | Calibration against known reference inputs |
| Quantization noise | Related to ADC resolution | Distinct short-averaging-time signature | Higher-resolution ADC, dithering |

### Worked Example: Noise Density to Variance Conversion

Given a gyroscope datasheet specifying angular random walk of $0.01\,°/\sqrt{\text{hr}}$ (a common gyroscope specification unit), operating at a sample rate of $200\,\text{Hz}$:

Converting to consistent units and computing the per-sample standard deviation requires relating the ARW figure (which describes the growth of angle random walk over time) to the discrete-time measurement noise the filter actually uses — a conversion that depends on the specific relationship between the continuous-time noise density and the sensor's sampling characteristics. **[Inference]** Because this conversion involves several unit-system-dependent steps (hours to seconds, degrees to radians, and the specific relationship between ARW specification and discrete sample noise variance) that vary somewhat by manufacturer convention, practitioners typically perform this conversion carefully against the specific datasheet's stated definition, or validate the resulting covariance empirically via static data collection, rather than relying on a single universal formula applied blindly.

### Diagram: Allan Deviation Plot Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 380">
<text x="300" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Allan Deviation Plot (svg_diagram)</text>
<line x1="70" y1="320" x2="550" y2="320" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="320" x2="70" y2="60" stroke="#333" stroke-width="1.5" />
<text x="300" y="350" font-size="12" text-anchor="middle" fill="#333">log(averaging time, tau)</text>
<text x="30" y="190" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90,30,190)">log(Allan deviation)</text>
<path d="M 90 100 L 220 220 L 340 260 L 460 130" fill="none" stroke="#c0453b" stroke-width="2.5" />

<text x="100" y="150" font-size="11" fill="`#3b5fc0`">slope -1/2</text>

<text x="110" y="170" font-size="10" fill="`#3b5fc0`">(angle random walk)</text>

<text x="240" y="245" font-size="11" fill="`#3b8a4a`">flat (slope 0)</text>

<text x="230" y="263" font-size="10" fill="`#3b8a4a`">(bias instability, minimum)</text>

<text x="400" y="160" font-size="11" fill="`#c08a3b`">slope +1/2</text>

<text x="390" y="178" font-size="10" fill="`#c08a3b`">(rate random walk)</text>

<circle cx="340" cy="260" r="5" fill="#000" />
<text x="340" y="290" font-size="10" fill="#000">minimum point =</text>
<text x="340" y="305" font-size="10" fill="#000">bias instability value</text>
</svg>

### Diagram: Noise Characterization Workflow

```mermaid
flowchart TD
    A[Sensor noise characterization task] --> B[Obtain manufacturer datasheet noise density]
    B --> C[Compute initial variance estimate for actual sample rate/bandwidth]
    C --> D[Collect stationary/static sensor data]
    D --> E{Analysis method}
    E -->|Inertial sensors, long-term stability| F[Allan variance analysis]
    E -->|General sensors, simple variance| G[Direct sample variance computation]
    F --> H[Identify ARW, bias instability, rate random walk components]
    G --> I[Refine noise covariance estimate]
    H --> I
    I --> J[Deploy in Kalman filter / estimator]
    J --> K[Innovation sequence whiteness/covariance check]
    K -->|Mismatch detected| I
    K -->|Consistent| L[Noise model validated]
```

### Common Pitfalls

- **Using datasheet noise density directly without converting for actual sample rate**: Noise density figures are bandwidth-dependent; applying a headline datasheet number without the correct bandwidth conversion typically produces an incorrect covariance estimate for the actual operating configuration.
- **Conflating bias with noise**: Treating a slowly-drifting bias as if it were zero-mean white noise (or vice versa) leads to filters that either fail to track genuine drift (if bias is ignored) or unnecessarily distrust good short-term measurements (if noise is over-modeled as bias).
- **Assuming stationarity across all operating conditions**: Noise characteristics measured at one temperature or operating condition may not transfer accurately to another; MEMS inertial sensors in particular often show meaningfully temperature-dependent bias and noise behavior.
- **Skipping innovation-based validation after initial tuning**: Setting Kalman filter noise covariances once (from datasheet or static test) and never validating against the actual innovation sequence in deployment risks an undetected mismatch between assumed and actual noise statistics, which manifests as either overconfident (inconsistent) or overly conservative (sluggish) filter behavior.

**Next Steps**

- Kalman filter design and tuning fundamentals
- IMU calibration procedures (bias, scale factor, misalignment)
- Sensor fusion architectures combining multiple noise-characterized sensors
- Innovation-based filter consistency testing (NEES, NIS statistics)
- Temperature-dependent sensor calibration and compensation
- Extended and Unscented Kalman Filter formulations for nonlinear measurement models
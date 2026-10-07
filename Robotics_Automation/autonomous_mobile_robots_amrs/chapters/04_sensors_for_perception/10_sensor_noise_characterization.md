## Sensor Noise Characterization


### Overview

Sensor noise characterization is the process of statistically modeling the error behavior of a sensor so that its measurements can be properly weighted, filtered, and fused within a robot's perception and estimation pipeline. Every physical sensor used on an Autonomous Mobile Robot (AMR) — IMUs, wheel encoders, LiDAR, cameras, GNSS receivers — produces measurements corrupted by some combination of random noise, systematic bias, and time-varying drift. Understanding and quantifying these error sources is a prerequisite for designing effective state estimators (e.g., Kalman filters), since most fusion algorithms explicitly rely on accurate noise models to determine how much to trust each sensor at each point in time.

### Why Noise Characterization Matters

Sensor fusion algorithms such as the Extended Kalman Filter (EKF) or Unscented Kalman Filter (UKF) require an explicit noise covariance matrix for each sensor input. If this covariance is mis-specified:

- **Overconfident (underestimated) noise**: the filter trusts a noisy sensor too much, causing the fused state estimate to become erratic or diverge.
- **Underconfident (overestimated) noise**: the filter ignores a sensor that is actually informative, causing slower convergence or excessive reliance on other, possibly worse, sensors.

Accurate noise characterization is therefore directly responsible for the quality of downstream localization, mapping, and control performance.

### Categories of Sensor Error

**Key Points**

- **Systematic error (bias)**: a consistent, repeatable offset from the true value (e.g., a gyroscope that always reads +0.02 rad/s when stationary). Bias can often be measured and subtracted via calibration.
- **Random error (noise)**: unpredictable, typically zero-mean fluctuations around the true value, commonly modeled as white Gaussian noise for tractability in filtering algorithms.
- **Drift**: a slowly time-varying bias, often caused by temperature changes or sensor aging, which cannot be corrected by a single one-time calibration and instead requires online estimation.
- **Scale factor error**: a proportional error where the sensor's output is scaled incorrectly relative to the true input magnitude (common in accelerometers and encoders).
- **Non-linearity**: deviation from a proportional input-output relationship, often more pronounced near the sensor's measurement range limits.
- **Cross-axis sensitivity**: in multi-axis sensors (e.g., a 3-axis accelerometer), sensitivity of one axis's reading to motion or forces along a different axis.

### Statistical Noise Models

#### Gaussian White Noise

The simplest and most common noise model assumes measurement noise is drawn independently at each time step from a zero-mean Gaussian distribution:

$$z_k = x_k + \nu_k, \quad \nu_k \sim \mathcal{N}(0, \sigma^2)$$

Where $z_k$ is the measured value, $x_k$ is the true value, and $\nu_k$ is the noise term with variance $\sigma^2$. This assumption underlies the standard formulation of the Kalman filter's measurement model.

#### Allan Variance (for IMU Characterization)

For inertial sensors (gyroscopes and accelerometers), noise is rarely purely white — it typically includes multiple noise processes operating at different timescales (short-term white noise, longer-term bias instability, and rate random walk). The Allan variance technique is the standard method for decomposing these components: by computing the variance of averaged sensor output over increasing averaging times $\tau$ and plotting it on a log-log scale, distinct noise processes appear as characteristic slopes on the resulting Allan deviation curve.

```mermaid
flowchart TD
    A[Raw IMU Time Series<br/>stationary sensor] --> B[Compute Allan Variance<br/>across averaging times tau]
    B --> C[Plot Allan Deviation<br/>log-log: sigma vs tau]
    C --> D[Identify Slope Regions]
    D --> E[Slope -1/2: Angle/Velocity<br/>Random Walk]
    D --> F[Slope 0: Bias Instability]
    D --> G[Slope +1/2: Rate Random Walk]
```

Each identified noise term (angle random walk, bias instability, rate random walk, etc.) is then fed into the sensor's noise model within the fusion filter, commonly used in IMU driver configuration for tools such as ROS's `imu_filter_madgwick` or state estimators like `robot_localization`.

### Characterization Methodology

#### 1. Static (Stationary) Data Collection

The sensor is held perfectly still (or the robot is stationary on a level, vibration-free surface) for an extended period, and raw output is logged at the sensor's native sample rate.

#### 2. Bias Estimation

The mean of the stationary dataset provides an estimate of the sensor's static bias:

$$\hat{b} = \frac{1}{N}\sum_{i=1}^{N} z_i$$

This bias can then be subtracted during runtime as a calibration offset, though for sensors exhibiting drift, bias must be periodically re-estimated rather than treated as a fixed constant.

#### 3. Noise Variance Estimation

After bias removal, the sample variance of the residual signal provides an estimate of the random noise level:

$$\hat{\sigma}^2 = \frac{1}{N-1}\sum_{i=1}^{N} (z_i - \hat{b})^2$$

#### 4. Frequency-Domain Analysis

Computing the power spectral density (PSD) of the residual signal (e.g., via an FFT) reveals whether noise is genuinely white (flat spectrum) or contains structured components — periodic noise from motor commutation, vibration harmonics, or power supply ripple — that a simple Gaussian model would fail to capture.

#### 5. Cross-Correlation with Ground Truth

Where available, comparing sensor output against a higher-precision reference (e.g., a motion capture system, RTK-GNSS, or dial indicator) across a range of dynamic conditions reveals scale factor errors and non-linearities that static testing alone cannot expose.

### Example: Characterizing a Wheel Encoder

A quadrature wheel encoder's noise sources typically include:

- **Quantization error**: bounded by encoder resolution — for an encoder with $N$ counts per revolution, the angular quantization error is $\pm \frac{2\pi}{2N}$ radians per count.
- **Wheel slip**: not a sensor noise source per se, but a systematic error source that corrupts the relationship between encoder counts and true robot displacement, often modeled separately as a wheel-slip covariance term that inflates with commanded acceleration or detected terrain conditions.
- **Mechanical backlash**: play in the gear train between the motor/wheel and the encoder shaft introduces small, direction-dependent position errors.

A typical characterization approach logs encoder counts against ground-truth displacement (e.g., measured via external tracking) across a range of speeds and surfaces, then fits an error model incorporating both a base quantization variance and a slip-dependent variance term that scales with wheel acceleration or measured slip ratio.

### Noise Parameters Commonly Required for Sensor Fusion

| Sensor | Typical Noise Parameters |
| --- | --- |
| Gyroscope | Angle random walk, bias instability, rate random walk |
| Accelerometer | Velocity random walk, bias instability, scale factor error |
| Wheel encoder | Quantization variance, slip-dependent variance |
| GNSS | Position variance (often reported directly by receiver as HDOP-derived covariance) |
| LiDAR | Range noise standard deviation (often range-dependent), angular resolution |
| Camera (visual odometry) | Reprojection error variance, feature-tracking dropout rate |

### Propagating Noise Through Sensor Fusion

Once individual sensor noise covariances $R$ are characterized, they are supplied to the fusion filter's measurement update step. In the standard Kalman filter formulation, the Kalman gain $K$ explicitly weights the correction applied to the state estimate based on the relative magnitude of the process noise covariance $Q$ and measurement noise covariance $R$:

$$K_k = P_k^- H^T (H P_k^- H^T + R)^{-1}$$

A larger $R$ (more sensor noise) reduces the Kalman gain, causing the filter to trust its own prediction more than the noisy measurement; a smaller $R$ increases trust in the incoming measurement. This is precisely why accurate noise characterization directly determines fused estimation quality.

### Best Practices

- Characterize sensors under conditions representative of actual deployment (temperature range, vibration environment, typical motion profiles) rather than only in idealized lab conditions, since [Inference] many noise parameters (particularly IMU bias instability) are temperature- and vibration-sensitive in practice.
- Re-characterize periodically or after mechanical changes (new mounting, wheel replacement, sensor swap), since noise characteristics are specific to the individual sensor unit and its installation.
- Where possible, validate the fitted noise model against held-out data not used in the original characterization, to confirm the model generalizes rather than overfitting to the specific calibration run.
- Document noise parameters alongside the calibration conditions (temperature, duration, sensor firmware version) for reproducibility.

### Common Pitfalls

- Assuming pure white Gaussian noise for sensors (e.g., low-cost MEMS IMUs) that exhibit significant bias instability or drift, leading to filter divergence over long operating durations.
- Characterizing noise only in a stationary condition and failing to capture how variance changes under dynamic motion (e.g., vibration-induced accelerometer noise while driving vs. at rest).
- Treating manufacturer datasheet noise specifications as sufficient without unit-specific verification; individual sensor units, even of the same model, can show measurable manufacturing variance.
- Neglecting temperature dependence, which can substantially shift bias and noise characteristics for MEMS-based inertial sensors across a robot's operating temperature range.

**Related Topics**

- Kalman filter and Extended Kalman Filter (EKF) fundamentals
- Allan variance analysis for IMU calibration
- Sensor fusion architectures (`robot_localization`, factor graph-based estimators)
- IMU calibration and temperature compensation
- Wheel odometry error modeling and slip detection
- Power spectral density (PSD) analysis techniques
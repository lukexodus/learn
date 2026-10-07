## Complementary and Kalman Based Fusion


### Overview

Complementary filtering and Kalman-based filtering are two foundational approaches for fusing sensors with complementary spectral characteristics — most commonly a high-rate, drift-prone sensor (gyroscope/IMU) with a low-rate, drift-free but noisier sensor (accelerometer, magnetometer, or vision-based orientation estimate). Complementary filters achieve this fusion through simple, computationally cheap frequency-domain blending, while Kalman-based filters achieve a statistically optimal (for linear-Gaussian systems) fusion through explicit uncertainty propagation. Both are widely used for attitude/orientation estimation and lightweight state estimation, particularly on resource-constrained platforms (quadrotor flight controllers, small embedded systems) where full factor-graph optimization (as in the broader multi sensor fusion architectures) would be excessive.

### The Complementary Sensing Problem

Consider orientation (attitude) estimation using a gyroscope and an accelerometer:

- The **gyroscope** provides angular velocity, integrated over time to estimate orientation — accurate over short time horizons but accumulates unbounded drift due to bias and integration error.
- The **accelerometer** measures the gravity vector (plus linear acceleration), providing an absolute reference for roll/pitch — noisy and corrupted by any linear acceleration (e.g., vehicle maneuvering), but does not drift over time.

These two sensors have complementary error spectra: the gyroscope is accurate at high frequency (short-term) and the accelerometer is accurate at low frequency (long-term, steady-state), which is the namesake insight of complementary filtering.

### Complementary Filter

The complementary filter combines a high-pass-filtered version of the high-rate sensor with a low-pass-filtered version of the low-rate sensor:

$$\hat{\theta}_t = \alpha (\hat{\theta}_{t-1} + \dot{\theta}_{gyro} \cdot \Delta t) + (1-\alpha) \, \theta_{accel}$$

where $\alpha$ (typically close to 1, e.g., 0.98) is a fixed blending coefficient determined by the relative trust placed in each sensor and the filter's time constant. The gyroscope-integrated term dominates over short intervals (capturing fast dynamics without lag), while the accelerometer-derived term gradually pulls the estimate back toward the drift-free absolute reference over longer intervals.

**Properties**:

- Extremely lightweight computationally (a single weighted average per timestep, no matrix operations), making it suitable for low-power embedded processors (e.g., early quadrotor flight controllers, simple IMU-based orientation sensors).
- The blending coefficient $\alpha$ is fixed and manually tuned, rather than adapted based on actual measurement uncertainty — a key limitation relative to Kalman-based approaches.
- Does not naturally provide an uncertainty estimate (no covariance output), limiting its use in downstream systems that require confidence-aware fusion (e.g., feeding into a larger estimator).

**Variants**: nonlinear complementary filters formulated directly on $SO(3)$ (rotation manifold) rather than Euler angles avoid gimbal-lock singularities and are common in practical quadrotor attitude estimators.

### Kalman-Based Fusion for Attitude/State Estimation

Kalman-based approaches (typically EKF or UKF for attitude, since orientation dynamics are nonlinear) formalize the same complementary-sensing intuition within the general Bayes-filter framework (see probabilistic robotics fundamentals), replacing the fixed blending coefficient with a statistically-derived, time-varying Kalman gain.

**State**: typically orientation (as quaternion or rotation matrix) plus gyroscope bias, since accurately estimating and compensating for slowly-varying bias is essential for long-term drift correction:

$$x = [q, b_{gyro}]^T$$

**Prediction**: propagate orientation using gyroscope-integrated angular velocity (bias-corrected), with process noise capturing gyroscope noise and bias random-walk.

**Correction**: use accelerometer (and optionally magnetometer, for full 3-axis heading observability) measurements as the observation, with the Kalman gain determining how much the correction trusts the new measurement versus the propagated prediction — this gain is computed from the actual measurement and process noise covariances rather than fixed a priori, and **adapts automatically**: e.g., if the accelerometer reading indicates significant linear acceleration (detected via magnitude deviation from gravity), measurement covariance can be inflated to reduce trust in that particular update, something a fixed-coefficient complementary filter cannot do without additional ad hoc logic.

**Advantages over the basic complementary filter**:

- Principled, time-varying trust allocation between sensors based on actual uncertainty rather than a fixed hand-tuned constant.
- Simultaneous bias estimation, correcting for a major source of long-term gyroscope drift.
- Provides an explicit covariance output, useful for downstream consumers (e.g., a larger state estimator or a confidence-aware controller).
- Naturally extends to additional sensors (magnetometer for heading, GPS for position) within the same estimator, unlike the two-sensor-specific complementary filter formulation.

### Comparative Table

| Aspect | Complementary Filter | Kalman-Based Fusion (EKF/UKF) |
| --- | --- | --- |
| Blending mechanism | Fixed coefficient $\alpha$ | Time-varying Kalman gain from covariances |
| Computational cost | Very low (weighted average) | Moderate (matrix operations, Jacobians) |
| Uncertainty output | None | Explicit covariance |
| Bias estimation | Not inherent (requires separate logic) | Naturally included as filter state |
| Adaptivity to measurement quality | Manual/ad hoc | Automatic via covariance adjustment |
| Extensibility to more sensors | Limited, ad hoc per additional sensor | Natural, add correction steps/factors |
| Typical platform | Embedded/low-power flight controllers | General-purpose state estimation systems |

### Illustration: Complementary Filter vs. Kalman Filter Signal Blending (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320">
\<style\>
.box { fill: #eef3fb; stroke: #2c5282; stroke-width: 2; }
.txt { font-family: Arial, sans-serif; font-size: 12px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
.arrow { stroke: #2c5282; stroke-width: 2; marker-end: url(#ah9); fill: none; }
.hz { stroke: #9c4221; stroke-width: 2; fill: none; }
.lz { stroke: #276749; stroke-width: 2; fill: none; }
\</style\>
<text x="220" y="20" class="title">Complementary vs Kalman Fusion (svg_diagram)</text>

<text x="30" y="50" class="txt" font-weight="bold">Complementary Filter</text>

<rect x="30" y="60" width="180" height="45" class="box" />

<text x="45" y="87" class="txt">Gyro → High-pass (α)</text>

<rect x="30" y="120" width="180" height="45" class="box" />

<text x="45" y="147" class="txt">Accel → Low-pass (1-α)</text>

<rect x="30" y="195" width="180" height="45" class="box" />

<text x="45" y="222" class="txt">Fixed-weight Sum → θ̂</text>

<path d="M120 105 V195" class="arrow" />

<path d="M120 165 V195" class="arrow" />

<text x="450" y="50" class="txt" font-weight="bold">Kalman-Based Fusion</text>

<rect x="450" y="60" width="200" height="45" class="box" />

<text x="465" y="87" class="txt">Gyro → Predict (q, bias)</text>

<rect x="450" y="120" width="200" height="45" class="box" />

<text x="465" y="147" class="txt">Accel/Mag → Correct</text>

<rect x="450" y="195" width="200" height="45" class="box" />

<text x="465" y="222" class="txt">Kalman Gain (adaptive) → θ̂, Σ</text>

<path d="M550 105 V195" class="arrow" />

<path d="M550 165 V195" class="arrow" />

</svg>

### Mermaid Diagram: Fusion Method Selection

```mermaid
flowchart TD
    A[Attitude/orientation estimation need] --> B{Resource-constrained embedded platform?}
    B -->|Yes, minimal compute budget| C{Uncertainty output needed downstream?}
    C -->|No| D[Complementary filter - fixed alpha blending]
    C -->|Yes| E[Simplified/lightweight Kalman variant]
    B -->|No, moderate compute available| F{Need gyro bias estimation?}
    F -->|Yes| G[EKF/UKF with bias in state vector]
    F -->|No, bias pre-calibrated/negligible| H[Simpler Kalman fusion without bias state]
    G --> I{Additional sensors beyond gyro/accel - magnetometer, GPS?}
    I -->|Yes| J[Extend Kalman correction steps per sensor]
    I -->|No| K[Standard two-sensor attitude EKF]
```

### Practical Example: Complementary Filter for Quadrotor Roll/Pitch Estimation

**Scenario**: A small quadrotor flight controller with a 3-axis gyroscope and accelerometer, running at 1 kHz on a resource-constrained microcontroller.

1. **Gyro integration**: at each 1 kHz cycle, integrate bias-corrected angular velocity to update the current roll/pitch estimate: $\theta_{gyro} = \theta_{t-1} + \omega \cdot \Delta t$.
2. **Accelerometer reference**: compute roll/pitch from the accelerometer's gravity-vector measurement using standard trigonometric relations (valid only when linear acceleration is small relative to gravity).
3. **Blend**: combine via $\hat{\theta}_t = \alpha \, \theta_{gyro} + (1-\alpha) \, \theta_{accel}$ with $\alpha \approx 0.98$, giving the gyroscope dominant short-term influence while the accelerometer term prevents long-term drift accumulation.
4. **Tuning consideration**: $\alpha$ is chosen based on the platform's expected dynamics — a smaller $\alpha$ (more accelerometer trust) corrects drift faster but is more susceptible to corruption from vehicle maneuvering-induced linear acceleration; a larger $\alpha$ is smoother but drifts more before correction. This manual, fixed trade-off is precisely what a Kalman-based approach would instead resolve adaptively via measurement-covariance-driven gain, at the cost of the added computational and implementation complexity of maintaining and propagating a covariance matrix.

### Common Pitfalls

- **Fixed-coefficient brittleness**: a complementary filter's single fixed $\alpha$ is a compromise tuned for expected operating conditions; it does not adapt when the accelerometer becomes unreliable (e.g., during aggressive maneuvers with significant linear acceleration), unless supplemented with ad hoc logic (e.g., temporarily reducing accelerometer trust when total measured acceleration deviates significantly from gravity magnitude). [Inference — the practical impact depends on how frequently the platform experiences high-acceleration maneuvers]
- **Yaw/heading unobservability**: neither a simple gyro-accelerometer complementary filter nor a two-sensor Kalman filter can observe absolute heading (yaw) from gravity alone, since gravity provides no information about rotation about the vertical axis; a magnetometer or external heading reference (GPS course, vision) is required for full 3-axis orientation.
- **Ignoring gyro bias**: complementary filters and simplified Kalman filters without an explicit bias state will exhibit slow drift from uncompensated gyroscope bias even with correct blending; including bias as an estimated state (standard in most production attitude EKFs) is the standard mitigation.
- **Confusing simplicity with correctness for downstream use**: complementary filters lack a principled uncertainty output, which can be a hidden limitation if the resulting orientation estimate is later fed into a larger, uncertainty-aware fusion system (e.g., a full factor-graph estimator) expecting calibrated covariance — Kalman-based fusion is generally preferred when such downstream integration is anticipated.

### Related Topics

- Probabilistic robotics fundamentals (the Bayes filter/Kalman filter foundation generalized here)
- Multi sensor fusion architectures (the broader multi-modal fusion context this specializes)
- Visual SLAM and visual inertial odometry (IMU bias estimation within a larger tightly-coupled estimator)
- Quaternion and rotation-manifold representations for attitude estimation
- Magnetometer calibration and heading estimation
- Madgwick and Mahony filters as widely used nonlinear complementary-filter variants for orientation estimation
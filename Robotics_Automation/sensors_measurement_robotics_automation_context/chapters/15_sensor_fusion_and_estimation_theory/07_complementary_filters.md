## Complementary Filters


### Overview

The complementary filter is a lightweight, computationally inexpensive sensor fusion technique that combines two (or more) sensors by exploiting their complementary frequency-domain characteristics: one sensor is trusted at high frequencies, the other at low frequencies, and their outputs are blended via simple high-pass/low-pass weighting rather than full probabilistic (Kalman-style) estimation. It is most commonly associated with fusing gyroscope and accelerometer data for orientation/attitude estimation on embedded and resource-constrained robotic platforms, where its minimal computational footprint is a decisive practical advantage over Kalman-family filters.

### Motivating Case: Gyroscope + Accelerometer Fusion

**Key Points**

- A **gyroscope** measures angular rate directly; integrating it over time gives an orientation estimate that is highly accurate and responsive in the short term, but accumulates drift over time due to bias and integration of small persistent measurement errors — a low-frequency (long-term) weakness.
- An **accelerometer** measures the combined effect of gravity and linear acceleration; when the sensor is not undergoing significant linear acceleration, it provides a stable, drift-free estimate of the gravity vector (and hence tilt/inclination), but during motion or vibration, transient linear accelerations corrupt this estimate — a high-frequency (short-term) weakness.
- These two weaknesses occupy complementary frequency bands: the gyroscope is unreliable at low frequency (drift accumulates slowly over time) but reliable at high frequency (responds instantly and accurately to fast rotation); the accelerometer is unreliable at high frequency (corrupted by transient motion) but reliable at low frequency (stable long-term gravity reference) — this is precisely the structural relationship that makes complementary filtering effective and gives the technique its name.

### The Complementary Filter Equation

In its simplest scalar (single-axis) form:

$$\hat{\theta}_k = \alpha \left(\hat{\theta}_{k-1} + \dot{\theta}_{gyro} \cdot \Delta t\right) + (1 - \alpha)\,\theta_{accel}$$

**Terminology**

- $\hat{\theta}_{k-1} + \dot{\theta}_{gyro} \cdot \Delta t$ — the gyroscope-integrated angle estimate (high-frequency-trusted component)
- $\theta_{accel}$ — the angle computed directly from the accelerometer's gravity-vector measurement (low-frequency-trusted component)
- $\alpha$ — a weighting constant (typically close to but below 1, e.g., 0.95–0.98) controlling the blend

**Key Points**

- This is mathematically equivalent to applying a high-pass filter to the gyroscope-integrated signal and a low-pass filter to the accelerometer signal, then summing the two filtered signals — the "complementary" name refers directly to this pair of filters together spanning the full frequency spectrum (each one's stopband is the other's passband).
- The time constant of the implicit high-pass/low-pass filter pair is set by $\alpha$ and the sample period $\Delta t$: $\tau = \frac{\alpha \, \Delta t}{1 - \alpha}$ — larger $\alpha$ shifts more trust toward the gyroscope (longer time constant, slower correction from the accelerometer, more susceptible to long-term drift if $\alpha$ is too close to 1) while smaller $\alpha$ trusts the accelerometer more heavily (shorter time constant, faster drift correction, but more susceptible to short-term accelerometer noise/motion artifacts).

```mermaid
flowchart LR
    A[Gyroscope Angular Rate] --> B[Integrate over time]
    B --> C[High-Pass Filter - trust short-term]
    D[Accelerometer Reading] --> E[Compute Tilt Angle from Gravity Vector]
    E --> F[Low-Pass Filter - trust long-term]
    C --> G[Weighted Sum]
    F --> G
    G --> H[Fused Orientation Estimate]
    H -.feedback for next integration step.-> B
```

### Practical Example: Scalar Complementary Filter (Python)

```python
import math

class ComplementaryFilter:
    def __init__(self, alpha=0.98):
        self.alpha = alpha
        self.angle = 0.0

    def update(self, gyro_rate_dps, accel_x, accel_y, accel_z, dt):
        """
        gyro_rate_dps: gyroscope angular rate about the axis of interest, deg/sec
        accel_x, accel_y, accel_z: accelerometer readings, same units (e.g., g)
        dt: time step, seconds
        """
        # Angle estimate from accelerometer (example: pitch from x/z components)
        accel_angle = math.degrees(math.atan2(accel_x, math.sqrt(accel_y**2 + accel_z**2)))

        # Gyro-integrated estimate, starting from previous fused angle
        gyro_angle = self.angle + gyro_rate_dps * dt

        # Complementary blend
        self.angle = self.alpha * gyro_angle + (1 - self.alpha) * accel_angle
        return self.angle
```

**Key Points**

- The accelerometer-derived angle here uses a standard `atan2`-based tilt computation from the gravity vector components; this computation implicitly assumes the *only* acceleration present is gravity — any sustained linear acceleration (e.g., a hard turn, sudden braking) biases this angle estimate and is exactly the corrupting influence the gyroscope's high-frequency trust is meant to compensate for.
- Choosing `alpha` is typically an empirical tuning exercise balancing responsiveness against drift correction speed for the specific sensor noise characteristics and expected motion profile of the platform; there is no universally correct value, though values in the 0.95–0.99 range are commonly cited starting points for typical MEMS IMU gyro/accelerometer pairs. [Inference: exact optimal value is sensor- and application-specific.]

### Complementary Filters vs. Kalman-Family Filters

**Key Points**

- **Computational simplicity**: A complementary filter requires only a handful of multiplications and additions per update, with no matrix operations, covariance propagation, or matrix inversion — a substantial advantage on low-power microcontrollers (e.g., 8-bit or low-clock-speed embedded systems) where a full Kalman filter's computational cost may be impractical or unnecessary for the required accuracy.
- **No explicit uncertainty representation**: Unlike the Kalman filter (which maintains and propagates an explicit covariance representing estimation confidence), the complementary filter's blend weight $\alpha$ is a fixed, manually tuned constant that does not adapt to changing sensor noise conditions in real time — the Kalman filter's Kalman gain, by contrast, is recomputed each step based on current uncertainty estimates, making it theoretically better suited to time-varying noise conditions (e.g., a platform undergoing highly variable vibration).
- **Optimality**: The Kalman filter is provably the minimum-mean-squared-error linear estimator under its stated (linear-Gaussian) assumptions; the complementary filter has no equivalent formal optimality guarantee — it is a well-motivated heuristic based on the frequency-domain reasoning above, not a statistically derived optimal estimator, though it performs very well in practice for its intended narrow use case (fixed, well-characterized sensor noise spectra). [Inference: "performs very well in practice" reflects widespread embedded-systems practice rather than a formal proof.]
- **Tuning approach**: Complementary filter tuning ($\alpha$ selection) is typically empirical/manual, whereas Kalman filter tuning (setting $Q$, $R$) can in principle be informed by characterized sensor noise statistics (e.g., from datasheet specifications or Allan variance analysis), though in practice Kalman tuning is also frequently empirical.

### Extensions Beyond the Basic Scalar Form

**Key Points**

- **Quaternion-based complementary filters** extend the scalar concept to full 3D orientation (avoiding gimbal-lock issues inherent to Euler-angle representations), commonly incorporating gyroscope integration in quaternion form with a corrective term nudging the estimate toward an accelerometer- (and often magnetometer-) derived reference orientation — the **Mahony filter** and **Madgwick filter** are two widely cited, publicly documented algorithms in this category, both designed for computationally efficient orientation estimation on embedded/robotic platforms. [Unverified: specific algorithmic details, current implementation status, and licensing of these named filters should be verified against their original publications/current repositories before being treated as authoritative implementation references.]
- **Magnetometer incorporation**: Because accelerometer-based tilt correction alone cannot resolve heading/yaw (gravity provides no information about rotation around the vertical axis), a magnetometer is commonly added as a third complementary sensor, correcting yaw drift using the local magnetic field vector — subject to its own well-known limitation of sensitivity to local magnetic disturbances (nearby ferrous materials, electric motors, current-carrying wires), which is a standard practical caveat when relying on magnetometer-based heading correction on a robotic platform.
- **Adaptive complementary filters**: Some implementations dynamically adjust $\alpha$ based on detected conditions (e.g., reducing accelerometer trust when detected total acceleration deviates significantly from 1g, indicating likely linear-acceleration corruption rather than pure gravity) — a heuristic bridging some of the gap toward Kalman-filter-like adaptive weighting while retaining much of the complementary filter's computational simplicity. [Inference: specific adaptive schemes vary across implementations and are not standardized.]

### When to Choose a Complementary Filter

**Key Points**

- Well suited to resource-constrained embedded platforms (small drones, low-cost IMU modules, hobbyist robotics) where computational budget is tightly limited and the sensor noise characteristics are reasonably well understood and roughly stationary over the operating envelope.
- Less suited to applications requiring rigorous, quantified uncertainty estimates (e.g., for downstream probabilistic fusion with other sensors in a larger estimation pipeline), rapidly time-varying noise conditions, or where formal optimality/consistency guarantees are required — Kalman-family filters (or their error-state variants, common in production inertial navigation systems) are generally preferred in those cases. [Inference: reflects general engineering practice trade-offs rather than a strict rule.]

### Related Topics

- Bayesian Estimation Fundamentals and the Recursive Bayes Filter
- The Kalman Filter and Optimal Linear Estimation
- Error-State Kalman Filters for Inertial Navigation
- Mahony and Madgwick Orientation Filter Algorithms
- Magnetometer Calibration and Magnetic Disturbance Rejection
- Rationale for Sensor Fusion: Redundancy and Complementarity
- Allan Variance Analysis for IMU Noise Characterization
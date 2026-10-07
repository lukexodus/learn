## Inertial Measurement Units


### Overview

An Inertial Measurement Unit (IMU) is a proprioceptive sensor combining accelerometers and gyroscopes (and frequently magnetometers) to measure an Autonomous Mobile Robot's (AMR's) linear acceleration, angular velocity, and often derived orientation, without reference to any external signal or landmark. IMUs provide high-rate, low-latency motion sensing that complements wheel-encoder odometry (covered earlier in this chapter) and underpins orientation estimation, vibration/shock detection, and sensor fusion throughout the AMR perception and localization stack.

### Core IMU Components

**Key Points**

- **Accelerometers** measure specific force (proper acceleration) along one or more axes — critically, an accelerometer at rest measures **gravitational acceleration** (approximately 9.81 m/s² pointing "up" in the sensor frame when stationary), not zero, since it senses the reaction force supporting the sensor against gravity rather than true coordinate acceleration relative to an inertial frame.
- **Gyroscopes** measure angular velocity about one or more axes, typically via the Coriolis effect in modern **MEMS (Micro-Electro-Mechanical Systems)** vibrating-structure gyroscopes — a vibrating proof mass experiences a Coriolis force proportional to rotation rate when the sensor rotates, which is capacitively or piezoelectrically sensed.
- **Magnetometers** (when included, forming a "9-axis" IMU alongside 3-axis accelerometer and 3-axis gyroscope) measure the local magnetic field vector, providing an absolute heading reference relative to magnetic north — distinct from the accelerometer/gyroscope's purely relative/inertial measurements.
- A "6-axis" IMU refers to 3-axis accelerometer + 3-axis gyroscope (no magnetometer); a "9-axis" IMU adds the 3-axis magnetometer.

### Orientation Estimation from Raw IMU Data

**Key Points**

- **Gyroscope integration** provides orientation change over time by integrating angular velocity, but accumulates **drift** from any small, persistent bias error in the gyroscope reading — analogous in character to wheel-encoder odometry drift, but arising from angular rate integration rather than wheel slip.
- **Accelerometer-based tilt estimation**: under (quasi-)static conditions, the measured gravity vector direction directly indicates the sensor's roll and pitch relative to vertical — however, this method **cannot** determine yaw (rotation about the vertical/gravity axis, since gravity provides no information about heading) and is corrupted by any genuine linear acceleration (e.g., during active driving/braking/turning), since the accelerometer cannot distinguish gravitational acceleration from true motion-induced acceleration.
- **Magnetometer-based yaw**: provides an absolute heading reference (correcting the yaw-blindness of accelerometer-based tilt sensing) but is susceptible to magnetic interference from nearby ferrous materials, motors, and electrical currents — a significant practical concern in industrial AMR environments with substantial metal structure and electromagnetic equipment nearby.
- Because each individual sensing modality has a distinct weakness (gyroscope drifts over time but is accurate short-term and immune to magnetic interference; accelerometer provides drift-free long-term tilt reference but only under quasi-static conditions and only for roll/pitch; magnetometer provides absolute yaw but is interference-prone), practical orientation estimation nearly universally uses **sensor fusion** across all available IMU components rather than relying on any single one alone.

### Complementary Filter and Kalman Filter Fusion

**Key Points**

- A **complementary filter** combines gyroscope-integrated orientation (trusted at high frequency, since short-term gyroscope integration is accurate before drift accumulates) with accelerometer/magnetometer-derived orientation (trusted at low frequency, since these provide a drift-free but noisier/slower-responding absolute reference) via a simple weighted blend — computationally lightweight and widely used in resource-constrained embedded IMU processing.
- A representative complementary filter update (for a single-axis simplification):

$$\hat\theta_k = \alpha\left(\hat\theta_{k-1} + \omega_{\text{gyro}} \Delta t\right) + (1-\alpha)\,\theta_{\text{accel}}$$

where $\alpha$ (close to 1, e.g., 0.98) weights the fast, drift-prone gyroscope-integrated estimate against the slow, drift-free accelerometer-derived estimate.

- An **Extended Kalman Filter (EKF)** or **Unscented Kalman Filter (UKF)** provides a more rigorous, statistically-optimal (under appropriate noise assumptions) fusion approach, explicitly modeling gyroscope bias as an estimated state (allowing the filter to learn and compensate for slowly-varying bias drift over time) and properly weighting each sensor's contribution according to its noise characteristics — the standard approach in more sophisticated AMR localization stacks, particularly when the IMU is fused with additional exteroceptive or wheel-odometry data in a single unified estimator.

### Sensor Fusion Weighting Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">Complementary Filter Frequency-Domain Weighting (svg_diagram)</text>
<line x1="80" y1="280" x2="620" y2="280" stroke="#333" stroke-width="2" />
<line x1="80" y1="280" x2="80" y2="60" stroke="#333" stroke-width="2" />
<text x="620" y="305" text-anchor="end" font-size="12">Frequency (log scale)</text>
<text x="55" y="70" font-size="12">Trust weight</text>

<path d="M100,260 C 250,255 300,150 550,90" fill="none" stroke="#1f6feb" stroke-width="3" />
<text x="450" y="80" font-size="11" fill="#1f6feb">Gyroscope-integrated estimate (trusted at high freq)</text>

<path d="M100,90 C 250,95 300,200 550,260" fill="none" stroke="#e05d44" stroke-width="3" />
<text x="130" y="80" font-size="11" fill="#e05d44">Accelerometer/magnetometer estimate</text>
<text x="130" y="95" font-size="11" fill="#e05d44">(trusted at low freq / static)</text>

<text x="350" y="320" text-anchor="middle" font-size="11" fill="#555">Crossover region: both estimates blended</text>

</svg>

### IMU Error Characteristics

**Key Points**

- **Bias (offset error)**: a persistent nonzero reading even under true-zero input conditions (zero rotation for gyroscope, zero acceleration/level orientation for accelerometer's non-gravity component) — the dominant source of gyroscope integration drift, since even a small constant bias integrates into unbounded orientation error over time.
- **Bias instability**: bias itself is not perfectly constant but wanders slowly over time (and with temperature) — meaning a one-time factory calibration cannot fully eliminate bias error, motivating online bias estimation (e.g., as an EKF state) in higher-performance applications.
- **Noise density**: random, high-frequency sensor noise (specified as angular random walk for gyroscopes, velocity random walk for accelerometers) fundamentally limits achievable short-term precision independent of bias — generally the less significant error source for orientation drift compared to bias, but still relevant for raw signal quality and short-integration-window applications.
- **Scale factor error**: a proportional (rather than additive/offset) error in the sensor's reported-value-to-true-value relationship, contributing an error that scales with signal magnitude rather than being constant regardless of input level.
- **Temperature sensitivity**: MEMS IMU bias and scale factor characteristics typically vary with temperature, motivating temperature-compensated calibration (storing a temperature-dependent bias/scale correction table or model) for applications spanning a wide operating temperature range, common in AMRs deployed across varied indoor/outdoor thermal conditions.

### IMU Grade and Cost Tiers

| Grade | Typical bias stability | Typical cost | Common AMR application |
| --- | --- | --- | --- |
| Consumer/MEMS (low-cost) | Higher (larger drift) | Low | Cost-sensitive indoor AMRs, supplementary sensing alongside strong exteroceptive correction |
| Industrial/tactical MEMS | Moderate | Moderate | Mainstream commercial AMRs requiring reasonably accurate short-term orientation |
| Navigation-grade (fiber-optic or ring-laser gyro-based) | Very low (minimal drift) | High | High-precision, GPS-denied, or long-duration dead-reckoning applications where IMU-only accuracy over extended periods is critical |

**Key Points**

- Grade selection should be driven by how heavily the application relies on IMU-only accuracy over time versus how frequently exteroceptive correction (LiDAR scan-matching, visual features, GPS) is available to bound drift — an AMR with frequent, reliable exteroceptive corrections can often tolerate a lower-grade (lower-cost) IMU than one required to maintain accurate dead-reckoning through extended periods without external correction (e.g., temporary sensor occlusion or GPS-denied operation).

### Worked Example: Gyroscope Drift Estimation

**Example**

Given: a MEMS gyroscope with bias instability of $0.05°/\text{s}$ (a representative, illustrative consumer-grade figure), used for pure gyroscope-integration-based yaw estimation with no correction over a $60$-second interval.

$$\text{Accumulated yaw error} = \text{bias} \times t = 0.05°/\text{s} \times 60\ \text{s} = 3°$$

**Output**

Approximately 3° of yaw error accumulates from bias alone over just one minute of uncorrected integration — this illustrates why gyroscope integration alone is unsuitable for extended-duration orientation tracking, and why the complementary/Kalman filter fusion approaches described above (incorporating periodic accelerometer, magnetometer, or exteroceptive correction) are essential for maintaining usable orientation accuracy over realistic AMR mission durations rather than relying on gyroscope integration in isolation.

### IMU Data Processing Pipeline

```mermaid
flowchart TD
    A[Raw accelerometer, gyroscope, magnetometer readings] --> B[Apply factory/temperature calibration]
    B --> C[Bias compensation]
    C --> D{Fusion approach}
    D -->|Lightweight embedded| E[Complementary filter]
    D -->|Higher-accuracy / multi-sensor| F[Extended or Unscented Kalman Filter]
    E --> G[Estimated orientation: roll, pitch, yaw]
    F --> G
    F --> H[Estimated gyroscope bias, updated online]
    H --> C
    G --> I[Fused into overall AMR state estimator alongside odometry, LiDAR, etc.]
```

### Practical Implementation Notes

**Key Points**

- IMU **mounting rigidity and vibration isolation** matter significantly: an IMU rigidly bolted near a source of mechanical vibration (motors, gearboxes, uneven-terrain-induced chassis vibration) can pick up substantial vibration-induced noise that degrades effective sensor performance well below its datasheet specification — appropriate mechanical mounting/damping is a practical, often underappreciated, design consideration.
- IMU data is typically sampled at high rate (commonly hundreds of Hz to multiple kHz) relative to most exteroceptive sensors, making it well-suited as the high-rate "backbone" prediction step in a fused state estimator, with lower-rate exteroceptive or wheel-odometry measurements providing periodic correction updates — architecturally analogous to the proprioceptive/exteroceptive complementary roles already established earlier in this chapter.
- Many modern MEMS IMU modules include onboard sensor fusion processing (a dedicated fusion coprocessor implementing a complementary or Kalman-style filter internally), outputting pre-fused orientation estimates directly rather than requiring the host AMR compute system to implement fusion from raw sensor data — a practical convenience that shifts, but does not eliminate, the underlying fusion design considerations described above.

**Related Topics**

- Proprioceptive vs. exteroceptive sensing
- Wheel encoders and odometry sensing
- Sensor fusion and state estimation (Kalman/particle filters)
- SLAM (Simultaneous Localization and Mapping) fundamentals
- Vibration isolation and mechanical mounting for sensitive sensors
- GNSS/GPS integration for outdoor AMR localization
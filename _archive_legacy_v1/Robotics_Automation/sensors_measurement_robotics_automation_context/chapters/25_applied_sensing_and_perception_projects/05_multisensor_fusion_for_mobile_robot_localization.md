## Multi-Sensor Fusion for Mobile Robot Localization


### Overview

Multi-sensor fusion for mobile robot localization is the process of combining measurements from multiple, often heterogeneous, sensors to produce a single, more accurate and reliable estimate of a robot's pose (position and orientation) than any single sensor could provide alone. No individual sensor is sufficient on its own: wheel encoders drift, GPS is unavailable indoors and noisy outdoors, IMUs accumulate bias-driven drift, and LiDAR/camera-based localization can fail under featureless or dynamic environments. Fusion architectures exploit complementary error characteristics — one sensor's weaknesses are compensated by another sensor's strengths — to bound uncertainty growth over time.

### Why Fusion Is Necessary

**Key Points**

- **Wheel odometry** provides high-rate relative motion estimates but drifts unboundedly due to wheel slip, uneven terrain, and quantization error.
- **IMUs** (accelerometer + gyroscope) provide high-frequency orientation and acceleration data but suffer from bias instability and integration drift, especially in position (double integration of noisy acceleration).
- **GPS/GNSS** provides globally-referenced absolute position but has low update rates (typically 1–10 Hz), multipath errors near buildings, and no coverage indoors.
- **LiDAR** enables precise local geometric matching (scan matching, ICP) and mapping but is computationally heavier and can degrade in symmetric or feature-poor environments (long corridors).
- **Cameras** provide rich semantic and visual information (visual odometry, SLAM) but are sensitive to lighting, motion blur, and lack direct depth without stereo/depth sensors.

Fusing these modalities allows a system to maintain a continuously available, drift-corrected, and outlier-robust pose estimate.

### Core Mathematical Framework: Bayesian State Estimation

Localization is formulated as recursive Bayesian state estimation. The robot state $x_t$ (typically pose and velocity) is estimated given a sequence of control inputs $u_{1:t}$ and sensor observations $z_{1:t}$:

$$p(x_t \mid z_{1:t}, u_{1:t}) \propto p(z_t \mid x_t) \int p(x_t \mid x_{t-1}, u_t) \, p(x_{t-1} \mid z_{1:t-1}, u_{1:t-1}) \, dx_{t-1}$$

This decomposes into two recurring steps:

- **Prediction (motion model)**: propagate the previous state estimate forward using control/odometry input, increasing uncertainty.
- **Correction (measurement model)**: update the predicted state using a new sensor observation, decreasing uncertainty where the measurement is informative.

### Fusion Algorithms

#### 1. Extended Kalman Filter (EKF)

The EKF is the most widely deployed fusion algorithm for mobile robots due to its computational efficiency and well-understood convergence properties. It linearizes nonlinear motion and measurement models via first-order Taylor expansion (Jacobians).

**Prediction step:**

$$\hat{x}_t^- = f(\hat{x}_{t-1}, u_t)$$



$$P_t^- = F_t P_{t-1} F_t^T + Q_t$$

**Update step:**

$$K_t = P_t^- H_t^T (H_t P_t^- H_t^T + R_t)^{-1}$$



$$\hat{x}_t = \hat{x}_t^- + K_t (z_t - h(\hat{x}_t^-))$$



$$P_t = (I - K_t H_t) P_t^-$$

Where $F_t$ and $H_t$ are the Jacobians of the motion function $f$ and measurement function $h$ respectively, $Q_t$ is process noise covariance, and $R_t$ is measurement noise covariance.

**[Inference]** In practice, EKF-based fusion (e.g., `robot_localization`'s `ekf_node` in ROS) is preferred for real-time embedded platforms because it avoids the sampling overhead of particle filters while handling mild nonlinearities adequately for most ground robots.

#### 2. Unscented Kalman Filter (UKF)

The UKF avoids explicit Jacobian computation by propagating a deterministic set of sigma points through the true nonlinear functions, then reconstructing the mean and covariance from the transformed points. This gives better accuracy for highly nonlinear systems (e.g., aggressive orientation dynamics) at moderately higher computational cost than the EKF.

#### 3. Particle Filter (Monte Carlo Localization)

Particle filters represent the posterior belief as a set of $N$ weighted samples ("particles"), each a hypothesis of the robot's pose. This is standard for global localization problems (including the "kidnapped robot problem") where the belief is multi-modal and cannot be represented by a single Gaussian.

**Algorithm outline:**

1. **Sample**: propagate each particle through the motion model with added noise.
2. **Weight**: assign each particle a weight proportional to the likelihood of the current sensor observation given that particle's pose.
3. **Resample**: draw a new particle set with replacement, probability proportional to weight, to concentrate particles near high-likelihood regions.

Adaptive Monte Carlo Localization (AMCL) is a standard implementation used with occupancy-grid maps and LiDAR scan likelihood fields.

#### 4. Factor Graph Optimization (Smoothing-Based Fusion)

Rather than filtering (maintaining only the current state estimate), factor graph approaches (e.g., GTSAM, iSAM2) formulate localization/SLAM as a nonlinear least-squares optimization over the full or windowed trajectory. Each sensor measurement becomes a "factor" (constraint) connecting robot states or landmarks in the graph. This approach is standard in modern visual-inertial and LiDAR-inertial odometry systems because it naturally handles asynchronous, multi-rate sensor inputs and permits relinearization/loop closure correction.

$$x^* = \arg\min_x \sum_i \| h_i(x) - z_i \|^2_{\Sigma_i}$$

### System Architecture

```mermaid
flowchart TD
    A[Wheel Encoders] -->|Odometry: dx, dy, dtheta| F[Fusion Estimator]
    B[IMU] -->|Angular velocity, linear accel| F
    C[GPS/GNSS] -->|Lat, Lon, Alt - low rate| F
    D[LiDAR] -->|Scan matching pose correction| F
    E[Camera / Visual Odometry] -->|Relative pose delta| F
    F -->|Predict step - high rate| G[State Prediction]
    F -->|Correct step - per-sensor rate| H[State Correction]
    G --> I[Fused Pose Estimate: x, y, theta, velocity]
    H --> I
    I --> J[Navigation Stack / Path Planning]
```



```
### Sensor Fusion Levels

**Key Points**
- **Low-level (raw measurement) fusion**: raw data from multiple sensors is fused before any independent state estimate is formed (e.g., tightly-coupled visual-inertial odometry, LiDAR-inertial odometry). Generally yields the highest accuracy since no information is discarded, but is architecturally complex and tightly coupled to specific sensor models.
- **Feature-level fusion**: extracted features (corners, edges, scan-matched landmarks) from each sensor are combined before state estimation.
- **Decision-level (loosely-coupled) fusion**: each sensor independently produces a pose or pose-delta estimate, and these independent estimates are fused (e.g., combining a wheel-odometry pose with a GPS pose in an EKF). Simpler to implement and more modular, but discards cross-sensor correlation information, typically yielding lower accuracy than tight coupling.

### Practical Example: EKF Fusion of Wheel Odometry + IMU + GPS (ROS 2 `robot_localization`)

A common real-world configuration uses two chained EKF instances:
1. **`ekf_odom`**: fuses wheel odometry + IMU, publishing a continuous, locally-accurate `odom → base_link` transform (no absolute reference, smooth output for local control).
2. **`ekf_map`** (or `navsat_transform_node` + a second EKF): incorporates GPS, publishing a globally-referenced but occasionally-jumping `map → odom` transform.

Example minimal configuration snippet (YAML) for `ekf_odom`:

```yaml
ekf_filter_node:
  ros__parameters:
    frequency: 50.0
    two_d_mode: true
    odom0: /wheel/odometry
    odom0_config: [true,  true,  false,
                   false, false, true,
                   true,  false, false,
                   false, false, true,
                   false, false, false]
    imu0: /imu/data
    imu0_config: [false, false, false,
                  true,  true,  true,
                  false, false, false,
                  true,  true,  true,
                  true,  true,  false]
    imu0_remove_gravitational_acceleration: true
```

Each `_config` array selects which state variables (x, y, z, roll, pitch, yaw, vx, vy, vz, vroll, vpitch, vyaw, ax, ay, az) that sensor contributes to the fused estimate.

**[Unverified]** Exact parameter names and array ordering are current as of the ROS 2 `robot_localization` package documentation at time of writing; verify against the installed package version, since interfaces have changed across major releases.

### Handling Sensor Disagreement and Outliers

**Key Points**
- **Mahalanobis distance gating**: reject or down-weight measurements whose innovation (residual) exceeds a statistical threshold relative to the predicted covariance, preventing a single corrupted reading (e.g., GPS multipath spike) from corrupting the filter state.
- **Covariance-based weighting**: sensors report per-measurement covariance so the fusion filter naturally trusts low-noise sensors more; static or dynamically-estimated covariances both appear in practice.
- **Fault detection, isolation, and recovery (FDIR)**: cross-check redundant sensors (e.g., two IMUs) and exclude a sensor stream entirely if it becomes inconsistent with the others over a sustained window.
- **Time synchronization**: sensors sampled at different rates and with different latencies must be aligned via timestamping and interpolation/extrapolation (or hardware sync triggers) before fusion; unsynchronized fusion introduces systematic pose errors proportional to velocity times timing offset.

### Coordinate Frame Considerations

Robotic fusion systems conventionally maintain the `map → odom → base_link` transform chain (REP-105 convention in ROS):
- `map`: globally-consistent, may contain discrete jumps from loop closure or GPS correction.
- `odom`: continuous, locally-accurate, drifts over time, no jumps.
- `base_link`: the robot's physical reference frame.

Diagram illustrating this chain:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 200">
  <title>Coordinate Frame Chain (svg_diagram)</title>
  <rect x="10" y="80" width="150" height="50" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
  <text x="85" y="110" font-size="16" text-anchor="middle" fill="#1a1a1a">map</text>
  <line x1="160" y1="105" x2="250" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
  <text x="205" y="95" font-size="12" text-anchor="middle" fill="#555">discrete corrections</text>
  <rect x="250" y="80" width="150" height="50" rx="8" fill="#e6fcf5" stroke="#0ca678" stroke-width="2" />
  <text x="325" y="110" font-size="16" text-anchor="middle" fill="#1a1a1a">odom</text>
  <line x1="400" y1="105" x2="490" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
  <text x="445" y="95" font-size="12" text-anchor="middle" fill="#555">continuous</text>
  <rect x="490" y="80" width="140" height="50" rx="8" fill="#fff4e6" stroke="#e8590c" stroke-width="2" />
  <text x="560" y="110" font-size="16" text-anchor="middle" fill="#1a1a1a">base_link</text>
  </svg>

### Common Pitfalls

**Key Points**
- Fusing sensors without accounting for cross-correlated noise (e.g., visual-inertial systems where IMU bias couples with visual scale) can produce overconfident (inconsistent) covariance estimates.
- Naively averaging heading estimates across the $\pm180°$ discontinuity produces incorrect results; angular quantities require circular-mean handling or quaternion-based representations.
- Mixing sensor data expressed in different frames (body frame vs. world frame) without proper rotation leads to silently corrupted fused estimates.
- Assuming constant sensor noise covariance when actual noise is state- or environment-dependent (e.g., GPS covariance increasing near buildings) degrades fusion accuracy; adaptive covariance estimation addresses this.

### Evaluation Metrics

- **Absolute Trajectory Error (ATE)**: root-mean-square deviation between estimated and ground-truth trajectory after alignment.
- **Relative Pose Error (RPE)**: measures local drift rate over fixed time/distance intervals, useful for isolating odometric drift from global consistency errors.
- **Consistency metrics** (e.g., Normalized Estimation Error Squared, NEES): checks whether the filter's reported covariance matches its actual error statistics, revealing over/under-confidence.

### Conclusion

Multi-sensor fusion converts the individually flawed, partial observations of odometry, inertial, satellite, and exteroceptive (LiDAR/camera) sensors into a single coherent and continuously available pose estimate suitable for closed-loop navigation. The choice between EKF, UKF, particle filters, and factor-graph smoothing depends on the system's nonlinearity, multi-modality requirements, computational budget, and need for retrospective correction (loop closure).

**Related Topics**
- Extended Kalman Filter mathematical derivation and tuning ($Q$, $R$ matrix selection)
- Visual-Inertial Odometry (VIO) tight coupling architectures
- Simultaneous Localization and Mapping (SLAM) and loop closure
- LiDAR scan matching (ICP, NDT) fundamentals
- Adaptive Monte Carlo Localization (AMCL) implementation details
- Sensor time synchronization and hardware triggering
- Covariance tuning and consistency analysis (NEES/NIS)


```
## Sensor Fusion Principles


### Overview

Sensor fusion is the process of combining measurements from multiple, often heterogeneous, sensors to produce a state estimate that is more accurate, more complete, or more robust than could be obtained from any single sensor alone. For Autonomous Mobile Robots (AMRs), sensor fusion is foundational to nearly every part of the perception and navigation stack — combining IMU, wheel odometry, GNSS, LiDAR, and camera data to produce a coherent estimate of the robot's pose, velocity, and surrounding environment.

No single sensor is sufficient on its own: wheel encoders drift and slip, IMUs accumulate integration error over time, GNSS is unavailable indoors and updates slowly, and cameras/LiDAR depend on environmental structure and lighting. Fusion exploits the complementary strengths and weaknesses of different sensing modalities to compensate for individual sensor limitations.

### Why Fuse Sensors?

**Key Points**

- **Complementary coverage**: different sensors fail under different conditions (GNSS fails indoors, cameras fail in the dark, wheel odometry fails on slippery terrain), so combining them increases overall system availability.
- **Redundancy**: multiple sensors observing the same quantity (e.g., orientation from both a gyroscope and a magnetometer) allow cross-validation and fault detection.
- **Error compensation**: high-frequency but drift-prone sensors (IMU) can be corrected by low-frequency but drift-free sensors (GNSS, visual landmarks), combining the strengths of each.
- **Increased confidence**: agreement between independent sensors increases confidence in a state estimate; disagreement can flag sensor faults or unmodeled situations.

### Levels of Fusion

Sensor fusion is commonly categorized by the level of abstraction at which data is combined:

| Fusion Level | Description | Example |
| --- | --- | --- |
| Low-level (data/measurement fusion) | Raw or minimally processed sensor measurements are combined directly | Fusing raw IMU acceleration and GNSS position in an EKF |
| Feature-level fusion | Extracted features from each sensor are combined before higher-level interpretation | Combining LiDAR-detected edges with camera-detected corners for a shared landmark map |
| Decision-level fusion | Each sensor (or pipeline) independently produces a decision/estimate, which are then combined | Combining independent obstacle classifications from a camera-based detector and a LiDAR-based detector via voting or weighted averaging |

Low-level fusion generally preserves the most information and can yield the most accurate results, but requires tightly synchronized, well-characterized sensors and a shared underlying motion/measurement model. Decision-level fusion is more modular and tolerant of heterogeneous sensor pipelines but discards some information in the process of independent decision-making.

### Architectural Patterns

```mermaid
flowchart TB
    subgraph Sensors
        A[IMU]
        B[Wheel Odometry]
        C[GNSS]
        D[LiDAR / Camera]
    end
    A --> E[Fusion Estimator<br/>EKF / UKF / Factor Graph]
    B --> E
    C --> E
    D --> E
    E --> F[Fused State Estimate<br/>Pose, Velocity, Covariance]
    F --> G[Navigation Stack:<br/>Localization, Planning, Control]
```

#### Centralized Fusion

All raw sensor data streams into a single estimator that maintains one unified state vector and covariance. This allows the estimator to fully exploit cross-correlations between sensors but creates a single point of failure and can become computationally expensive as sensor count grows.

#### Decentralized / Distributed Fusion

Each sensor (or sensor subsystem) maintains its own local estimate, which are then combined at a higher level. This is more scalable and fault-tolerant, but can lose some of the cross-correlation information that centralized fusion preserves, and requires careful handling to avoid "double-counting" correlated information across nodes.

#### Track-to-Track Fusion

Common in multi-object tracking (e.g., fusing camera-based and LiDAR-based object detections in a perception stack): each sensor modality produces independent object tracks, which are then associated and merged based on spatial/temporal proximity.

### Core Mathematical Frameworks

#### Kalman Filter (KF) and Extended Kalman Filter (EKF)

The Kalman filter is the classical recursive estimator for fusing sensor data under the assumption of linear system dynamics and Gaussian noise. It operates in two alternating steps:

1. **Prediction**: propagate the current state estimate forward using a motion model (e.g., integrating IMU data).
2. **Update**: correct the predicted state using a new sensor measurement, weighted by the relative uncertainty of the prediction versus the measurement (the Kalman gain).

For AMRs, whose motion and measurement models are typically non-linear (e.g., orientation representations, non-linear sensor models), the Extended Kalman Filter (EKF) linearizes these models around the current state estimate at each timestep via a first-order Taylor expansion (Jacobian matrices), making it the most widely deployed fusion framework in practice — implemented, for example, in ROS's `robot_localization` package.

#### Unscented Kalman Filter (UKF)

The UKF addresses a key limitation of the EKF: linearization error can be significant for highly non-linear systems. Instead of linearizing the model, the UKF propagates a small set of deterministically chosen sample points (sigma points) through the true non-linear model, then reconstructs the mean and covariance from the transformed points. This generally yields better accuracy for strongly non-linear systems at moderately higher computational cost than the EKF.

#### Particle Filter

Rather than representing the state distribution as a single Gaussian (as in EKF/UKF), particle filters represent the distribution as a set of weighted random samples ("particles"). This allows particle filters to represent arbitrary, multi-modal probability distributions, making them well suited to problems like global localization (where the robot's position may initially be ambiguous between multiple hypotheses) — for example, Monte Carlo Localization (MCL) for LiDAR-based indoor localization. The tradeoff is generally higher computational cost, since accuracy scales with the number of particles maintained.

#### Factor Graph / Graph-Based Optimization

Rather than a purely recursive (filtering) approach, factor graph methods represent the entire estimation problem — poses, landmarks, and the measurements/constraints connecting them — as a graph, and solve for the maximum-likelihood set of states via non-linear least-squares optimization over a batch or sliding window of data. This approach (used in modern SLAM back-ends such as GTSAM-based systems) can revisit and refine past estimates when new information arrives (e.g., loop closure), which pure forward-only filters cannot do without additional smoothing.

### Comparison of Fusion Frameworks

| Framework | Handles Non-linearity | Multi-modal Distributions | Computational Cost | Common AMR Use |
| --- | --- | --- | --- | --- |
| Kalman Filter (KF) | No (linear only) | No | Low | Simple linear systems (rare in practice) |
| Extended KF (EKF) | Approximate (linearized) | No | Low–Moderate | IMU/odometry/GNSS fusion (`robot_localization`) |
| Unscented KF (UKF) | Better (sigma points) | No | Moderate | Highly non-linear dynamics |
| Particle Filter | Yes (sample-based) | Yes | High (scales with particle count) | Global localization (MCL) |
| Factor Graph / Smoothing | Yes (iterative optimization) | No (typically unimodal per solve) | Moderate–High (batch/windowed) | Modern SLAM back-ends |

### Practical Considerations for AMR Fusion Design

- **Time synchronization**: sensors sampled at different rates and with different latencies must be properly timestamped and, where necessary, interpolated or buffered so measurements are fused against the correct historical state rather than the current one. Poor time synchronization is a common source of subtle, hard-to-diagnose fusion errors.
- **Coordinate frame consistency**: all sensor measurements must be transformed into a common reference frame (e.g., via a well-maintained transform tree, such as ROS's `tf2`) before fusion; a mismatched or stale sensor-to-base-link transform silently corrupts fusion accuracy.
- **Noise covariance tuning**: as established in sensor noise characterization, each sensor's contribution to the fused estimate is weighted according to its specified measurement noise covariance; poorly tuned covariances lead to overconfident or overly conservative fused estimates.
- **Outlier rejection**: individual sensor readings can be corrupted by transient faults (multipath GNSS spikes, LiDAR reflections, wheel slip events); techniques such as innovation gating (rejecting measurements whose deviation from the predicted state exceeds a statistical threshold, e.g., a chi-squared test) protect the fused estimate from being corrupted by a single bad reading.
- **Graceful degradation**: a well-designed fusion architecture should continue producing a reasonable (if less accurate) estimate when one or more sensors drop out or fail, rather than failing catastrophically; this is typically achieved by dynamically adjusting each sensor's measurement covariance (or excluding it entirely) based on real-time sensor health/validity flags.

### Example: EKF Update Step

Given a predicted state $x_k^-$ with covariance $P_k^-$, and a new sensor measurement $z_k$ related to the state via a (possibly non-linear) measurement function $h(x)$ with Jacobian $H$:

$$y_k = z_k - h(x_k^-) \quad \text{(innovation)}$$



$$S_k = H P_k^- H^T + R \quad \text{(innovation covariance)}$$



$$K_k = P_k^- H^T S_k^{-1} \quad \text{(Kalman gain)}$$



$$x_k = x_k^- + K_k y_k \quad \text{(updated state)}$$



$$P_k = (I - K_k H) P_k^- \quad \text{(updated covariance)}$$

This same structural pattern — predict, compute innovation, compute gain, update — underlies fusion of virtually any sensor within an EKF-based AMR localization stack, whether the measurement is GNSS position, a wheel odometry delta, or a visual landmark observation.

### Common Failure Modes

- **Unmodeled correlations**: treating sensor errors as independent when they are actually correlated (e.g., wheel slip affecting both odometry and IMU-derived velocity simultaneously) can cause the filter to become overconfident in a jointly erroneous estimate.
- **Filter divergence**: accumulated linearization error (in EKF) or poorly tuned noise covariances can cause the estimate to diverge from the true state over time, particularly during aggressive maneuvers or extended sensor outages.
- **Time delay mismatches**: fusing a delayed sensor measurement (e.g., a camera-based detection processed several frames after capture) against the current state without proper time-alignment introduces systematic estimation error.
- **Frame/unit mismatches**: a surprisingly common practical bug source — for example, fusing an angular measurement in degrees against a filter internally operating in radians, or a mismatched sign convention between sensor and body frame.
- [Inference] The specific failure sensitivity of a given fusion architecture is heavily dependent on the chosen estimator, tuning, and the operating environment's dynamics, so system-level validation under representative conditions is typically necessary before deployment.

**Related Topics**

- Extended Kalman Filter (EKF) and Unscented Kalman Filter (UKF) implementation details
- Particle filters and Monte Carlo Localization (MCL)
- Factor graph-based SLAM back-ends (e.g., GTSAM)
- Sensor noise characterization
- Coordinate frame management (ROS `tf2`)
- Outlier rejection and robust estimation techniques
- Multi-sensor time synchronization strategies
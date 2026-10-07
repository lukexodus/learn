## Probabilistic Robotics Fundamentals


### Overview

Probabilistic robotics treats state estimation, perception, and control as inference under uncertainty rather than deterministic computation. Instead of computing a single "true" robot pose or map, the robot maintains and updates a probability distribution — a belief — over possible states given noisy sensors and imperfect actuators. This framework underlies SLAM, localization, filtering, and motion planning under uncertainty, providing the mathematical foundation (Bayes filters, motion/observation models) that specific algorithms (EKF, particle filters, factor graphs) instantiate.

### Core Concepts

#### Belief and the Bayes Filter

The belief at time $t$ is the posterior distribution over state $x_t$ given all data up to $t$:

$$bel(x_t) = p(x_t \mid u_{1:t}, z_{1:t})$$

where $u_{1:t}$ are control inputs and $z_{1:t}$ are observations. The Bayes filter recursively updates this belief in two steps:

**Prediction (motion update)**:

$$\overline{bel}(x_t) = \int p(x_t \mid u_t, x_{t-1}) \, bel(x_{t-1}) \, dx_{t-1}$$

**Correction (measurement update)**:

$$bel(x_t) = \eta \, p(z_t \mid x_t) \, \overline{bel}(x_t)$$

where $\eta$ is a normalizing constant. This two-step recursion — propagate through motion, then correct with sensing — is the structural backbone of every filtering approach in robotics (Kalman filters, particle filters, histogram filters).

#### Motion Model

$p(x_t \mid u_t, x_{t-1})$ describes how the state evolves given a control input, capturing actuation noise. Common parameterizations for ground robots:

- **Velocity motion model**: state transition driven by commanded linear/angular velocity plus Gaussian noise on each.
- **Odometry motion model**: uses relative pose change reported by wheel encoders (rotate-translate-rotate decomposition) as the control signal, with noise parameters typically fit empirically per platform.

#### Observation (Measurement) Model

$p(z_t \mid x_t)$ describes the likelihood of a sensor reading given the true state, capturing sensor noise and the environment structure. Examples:

- **Beam/ray-cast models** for range sensors (LiDAR/sonar), combining a mixture of Gaussian measurement noise, unexpected obstacles, max-range returns, and random noise.
- **Landmark models**: likelihood of observed bearing/range to a known landmark given robot pose, typically Gaussian around the geometrically predicted value.
- **Feature/appearance models**: likelihood of visual or point-cloud feature matches, used in vision-based and LiDAR-based localization.

### Filter Implementations

#### Kalman Filter (KF) and Extensions

For linear-Gaussian systems, the Kalman filter computes the exact Bayes filter posterior in closed form, representing the belief as $(\hat{x}, \Sigma)$ (mean and covariance).

**Prediction**:

$$\hat{x}_t^- = A \hat{x}_{t-1} + B u_t, \quad \Sigma_t^- = A \Sigma_{t-1} A^T + Q$$

**Correction**:

$$K_t = \Sigma_t^- C^T (C \Sigma_t^- C^T + R)^{-1}$$



$$\hat{x}_t = \hat{x}_t^- + K_t(z_t - C\hat{x}_t^-), \quad \Sigma_t = (I - K_t C)\Sigma_t^-$$

where $Q$ and $R$ are process and measurement noise covariances, and $K_t$ is the Kalman gain balancing trust between the prediction and the new measurement.

**Extended Kalman Filter (EKF)** linearizes nonlinear motion/observation models via first-order Taylor expansion (Jacobians) around the current estimate at each step, enabling KF machinery on mildly nonlinear systems — the standard workhorse for robot pose tracking, at the cost of potential divergence under strong nonlinearity or poor linearization points.

**Unscented Kalman Filter (UKF)** avoids explicit linearization by propagating a deterministic set of sigma points through the true nonlinear functions and reconstructing the Gaussian from the transformed points, generally giving better accuracy than EKF for moderately nonlinear systems at comparable computational cost.

#### Particle Filter (Monte Carlo Localization)

Represents the belief as a set of weighted samples (particles) $\{x_t^{[i]}, w_t^{[i]}\}$ rather than a parametric distribution, allowing representation of arbitrary, multimodal, non-Gaussian beliefs.

**Algorithm (Sequential Importance Resampling)**:

1. **Predict**: propagate each particle through the motion model with sampled noise.
2. **Weight**: set $w_t^{[i]} \propto p(z_t \mid x_t^{[i]})$ using the observation model.
3. **Resample**: draw a new particle set with replacement, probability proportional to weight, combating particle degeneracy (weight concentrating on few particles over time).

Particle filters handle multimodal beliefs (e.g., ambiguous symmetric environments) that Gaussian filters cannot represent, but require particle count scaling with state-space dimensionality, making them impractical for high-dimensional states (e.g., full SLAM maps) without structural tricks like Rao-Blackwellization (splitting state into a low-dimensional particle-filtered part and an analytically-solved conditional part, as in FastSLAM).

#### Information Filter

The dual representation of the Kalman filter, parameterizing the Gaussian by information matrix $\Omega = \Sigma^{-1}$ and information vector $\xi = \Omega \hat{x}$ instead of mean/covariance. Measurement updates become additive in information form, which is computationally convenient for multi-robot/multi-sensor fusion and underlies sparse factor-graph-based estimation used in modern SLAM back-ends.

### Comparative Table

| Filter | Belief Representation | Handles Nonlinearity | Handles Multimodality | Computational Scaling |
| --- | --- | --- | --- | --- |
| Kalman Filter | Gaussian $(\hat{x}, \Sigma)$ | No (linear only) | No | $O(n^3)$ per update (matrix ops) |
| EKF | Gaussian | Yes (local linearization) | No | $O(n^3)$ |
| UKF | Gaussian, sigma-point propagated | Yes (better than EKF) | No | $O(n^3)$, higher constant than EKF |
| Particle Filter | Weighted sample set | Yes (fully nonlinear) | Yes | Scales with particle count $\times$ dimensionality |
| Information Filter | Gaussian, information form | No (linear only) | No | Efficient for sparse multi-sensor fusion |

### Illustration: Bayes Filter Recursive Cycle (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 280">
\<style\>
.box { fill: #eef3fb; stroke: #2c5282; stroke-width: 2; }
.txt { font-family: Arial, sans-serif; font-size: 13px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
.arrow { stroke: #2c5282; stroke-width: 2; marker-end: url(#ah5); fill: none; }
\</style\>
<text x="230" y="20" class="title">Bayes Filter Recursive Cycle (svg_diagram)</text>
<rect x="40" y="90" width="180" height="60" class="box" />
<text x="55" y="115" class="txt">bel(x_t-1)</text>
<text x="55" y="133" class="txt">Prior Belief</text>
<rect x="310" y="90" width="180" height="60" class="box" />
<text x="325" y="115" class="txt">Prediction Step</text>
<text x="325" y="133" class="txt">using motion model p(x|u,x')</text>
<rect x="580" y="90" width="180" height="60" class="box" />
<text x="595" y="115" class="txt">Correction Step</text>
<text x="595" y="133" class="txt">using observation p(z|x)</text>
<path d="M220 120 H310" class="arrow" />
<path d="M490 120 H580" class="arrow" />
<path d="M670 150 V190 H130 V150" class="arrow" />
<text x="330" y="215" class="txt">bel(x_t) becomes prior for next cycle (t+1)</text>
</svg>

### Mermaid Diagram: Filter Selection Logic

```mermaid
flowchart TD
    A[State estimation problem] --> B{System approximately linear-Gaussian?}
    B -->|Yes| C[Kalman Filter]
    B -->|No, mildly nonlinear| D{Computational budget tight?}
    D -->|Yes| E[EKF]
    D -->|No| F[UKF]
    B -->|No, multimodal belief needed| G{State dimensionality high?}
    G -->|Low| H[Particle Filter]
    G -->|High, e.g. full SLAM map| I[Rao-Blackwellized Particle Filter - FastSLAM]
    A --> J{Multi-sensor/multi-robot fusion, sparse structure?}
    J -->|Yes| K[Information Filter / Factor Graph]
```

### Practical Example: EKF Prediction-Correction for a Differential-Drive Robot

**Scenario**: Robot state $x = [x, y, \theta]^T$, odometry-based motion model, range-bearing observations to a known landmark.

1. **Motion update**: given odometry-derived control $u_t = (\delta_{rot1}, \delta_{trans}, \delta_{rot2})$, propagate the mean through the nonlinear motion function $g(u_t, x_{t-1})$, and propagate covariance using the Jacobian $G_t = \partial g / \partial x$:



   $$\Sigma_t^- = G_t \Sigma_{t-1} G_t^T + R_t$$
2. **Predicted observation**: compute expected range/bearing to the landmark from the predicted mean $\hat{x}_t^-$.
3. **Innovation**: compute the difference between actual sensor reading and predicted observation.
4. **Correction**: compute observation Jacobian $H_t = \partial h / \partial x$, Kalman gain $K_t$, and update mean/covariance per the standard EKF correction equations above.
5. **Result**: updated belief $(\hat{x}_t, \Sigma_t)$ with reduced uncertainty in the directions constrained by the landmark observation (e.g., range/bearing typically reduces positional uncertainty more than heading uncertainty from a single observation).

This EKF localization cycle is the direct single-robot-state precursor to EKF-SLAM, where the state vector is augmented to include landmark positions alongside robot pose.

### Common Pitfalls

- **EKF linearization error**: for highly nonlinear motion or observation models (sharp turns, close-range bearing-only sensing), single-point linearization can cause the filter to diverge or produce overconfident (too-small) covariance estimates — a well-documented failure mode motivating UKF or particle filter use in such regimes. [Inference — divergence likelihood depends on the specific nonlinearity and noise magnitude]
- **Particle depletion/degeneracy**: without adequate resampling strategy, particle weights collapse onto very few particles, effectively losing the benefit of the sample-based representation; low-variance resampling is the standard mitigation.
- **Inconsistent noise tuning**: mismatched process/measurement noise covariances ($Q$, $R$) relative to the true system lead to either overconfident (underestimated uncertainty) or overly conservative (sluggish, imprecise) filters — empirical tuning or noise-adaptive filtering is typically required in practice.
- **Correlated errors in landmark-based SLAM**: naive independent treatment of landmark uncertainties ignores growing cross-correlations between robot pose and landmark estimates over time, a key motivation for full-covariance EKF-SLAM or graph-based smoothing approaches over naive per-landmark filtering.

### Related Topics

- EKF-SLAM and landmark-based simultaneous localization and mapping
- Particle filter SLAM (FastSLAM) and Rao-Blackwellization
- Factor graph optimization and pose-graph SLAM back-ends
- Motion planning under uncertainty and belief-space planning
- Sensor models for LiDAR, camera, and range-bearing systems
- Monte Carlo localization for known-map robot localization
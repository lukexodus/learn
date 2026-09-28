## Localization Techniques


### Overview

Localization is the process by which a robot estimates its own pose (position and orientation) within a known or partially known environment, using a combination of sensor measurements and motion models. Accurate localization is a prerequisite for effective path planning, obstacle avoidance, and task execution, since global plans and maps are only useful if the robot can reliably determine where it currently is relative to them.

**Key Points**

- Localization is fundamentally an estimation problem under uncertainty: both sensor measurements and motion models are noisy, so localization techniques are probabilistic in nature, maintaining a belief (probability distribution) over possible poses rather than a single deterministic estimate.
- Localization is typically distinguished by the type of prior knowledge assumed: **position tracking** (small initial uncertainty, e.g., known starting pose), **global localization** (no initial pose assumption), and the **kidnapped robot problem** (must recover after an unexpected, undetected relocation).
- Localization and mapping are frequently coupled (see SLAM) when no prior map is available, but this section addresses localization assuming a map is already known or being incrementally built by a separate/parallel process.

### The Motion and Measurement Model Framework

Nearly all probabilistic localization techniques are built on two core models:

**Motion Model**: predicts how the robot's pose distribution evolves given a control input (odometry, commanded velocity), incorporating the uncertainty inherent in actuation (wheel slip, encoder noise):

$$p(\mathbf{x}_t \mid \mathbf{x}_{t-1}, \mathbf{u}_t)$$

**Measurement (Sensor) Model**: predicts the likelihood of an observed sensor reading given a hypothesized pose and the known map:

$$p(\mathbf{z}_t \mid \mathbf{x}_t, m)$$

where $\mathbf{x}_t$ is the pose at time $t$, $\mathbf{u}_t$ is the control input, $\mathbf{z}_t$ is the sensor measurement, and $m$ is the map.

Localization proceeds recursively as a **Bayes filter**: alternating a **prediction step** (propagate the belief forward using the motion model) and an **update/correction step** (refine the belief using the measurement model and Bayes' rule):

$$\text{bel}(\mathbf{x}_t) = \eta \, p(\mathbf{z}_t \mid \mathbf{x}_t) \int p(\mathbf{x}_t \mid \mathbf{x}_{t-1}, \mathbf{u}_t) \, \text{bel}(\mathbf{x}_{t-1}) \, d\mathbf{x}_{t-1}$$

where $\eta$ is a normalization constant. Different localization algorithms are essentially different ways of representing and computing this belief distribution.

```mermaid
flowchart TD
    A[Previous belief bel_x_t-1] --> B[Prediction Step<br/>apply motion model + control u_t]
    B --> C[Predicted belief]
    D[Sensor measurement z_t] --> E[Correction Step<br/>apply measurement model]
    C --> E
    E --> F[Updated belief bel_x_t]
    F -.next cycle.-> A
```

### Odometry and Dead Reckoning

The simplest form of pose estimation, dead reckoning integrates proprioceptive sensor data (wheel encoders, IMU) over time to estimate pose change relative to a known starting point, without reference to external landmarks or a map.

$$x_t = x_{t-1} + \Delta d \cos(\theta_{t-1}), \quad
y_t = y_{t-1} + \Delta d \sin(\theta_{t-1}), \quad
\theta_t = \theta_{t-1} + \Delta \theta$$

**Key Points**

- Computationally trivial and requires no map, but error accumulates unboundedly over time (drift) since there is no external correction mechanism.
- Serves as the motion model input to nearly all more sophisticated localization techniques (Kalman filters, particle filters), rather than being used alone for any but the shortest-duration tasks.
- IMU-based dead reckoning (integrating accelerometer/gyroscope data) suffers similarly from drift, particularly in position (which requires double integration of acceleration, compounding noise faster than single-integrated orientation).

### Kalman Filter (KF) and Extended Kalman Filter (EKF) Localization

The Kalman Filter represents the belief distribution as a single Gaussian, parameterized by a mean vector $\boldsymbol{\mu}$ and covariance matrix $\boldsymbol{\Sigma}$, and is optimal for linear systems with Gaussian noise.

**Prediction Step**

$$\boldsymbol{\mu}_t^- = A_t \boldsymbol{\mu}_{t-1} + B_t \mathbf{u}_t, \qquad \boldsymbol{\Sigma}_t^- = A_t \boldsymbol{\Sigma}_{t-1} A_t^T + Q_t$$

**Update Step**

$$K_t = \boldsymbol{\Sigma}_t^- C_t^T (C_t \boldsymbol{\Sigma}_t^- C_t^T + R_t)^{-1}$$



$$\boldsymbol{\mu}_t = \boldsymbol{\mu}_t^- + K_t (\mathbf{z}_t - C_t \boldsymbol{\mu}_t^-), \qquad \boldsymbol{\Sigma}_t = (I - K_t C_t) \boldsymbol{\Sigma}_t^-$$

where $A_t, B_t$ define the linear motion model, $C_t$ the linear measurement model, $Q_t$ process noise covariance, $R_t$ measurement noise covariance, and $K_t$ the Kalman gain.

**Extended Kalman Filter (EKF)**

Since robot motion and sensor models are typically nonlinear (e.g., involving trigonometric functions of heading), the EKF linearizes both models around the current estimate at each time step using a first-order Taylor expansion (Jacobians $G_t$, $H_t$ replace $A_t$, $C_t$):

$$G_t = \left. \frac{\partial g(\mathbf{u}_t, \mathbf{x}_{t-1})}{\partial \mathbf{x}} \right|_{\mathbf{x} = \boldsymbol{\mu}_{t-1}}, \qquad H_t = \left. \frac{\partial h(\mathbf{x}_t)}{\partial \mathbf{x}} \right|_{\mathbf{x} = \boldsymbol{\mu}_t^-}$$

**Key Points**

- EKF localization is computationally efficient (closed-form, no sampling), making it well suited to real-time embedded implementation.
- The unimodal Gaussian representation is a significant limitation: EKF cannot represent ambiguous, multi-hypothesis beliefs (e.g., a robot in a symmetric environment unsure which of two similar-looking rooms it is in), and can diverge if linearization error is large or if an incorrect data association is made.
- **Unscented Kalman Filter (UKF)** improves on EKF's linearization accuracy by propagating a small set of deterministically chosen sigma points through the true nonlinear functions rather than linearizing analytically, generally providing better accuracy for moderately nonlinear systems at modest additional computational cost.

### Particle Filter (Monte Carlo Localization)

Particle filters represent the belief distribution as a set of weighted random samples ("particles"), each representing a hypothesized pose, allowing representation of arbitrary, multimodal, non-Gaussian distributions — directly addressing the EKF's key limitation.

**Monte Carlo Localization (MCL) Algorithm**

1. **Initialization**: generate $N$ particles, either distributed uniformly across the map (global localization) or clustered around a known starting pose (position tracking).
2. **Prediction**: propagate each particle through the motion model with added noise, sampling from $p(\mathbf{x}_t \mid \mathbf{x}_{t-1}, \mathbf{u}_t)$.
3. **Weighting**: assign each particle a weight proportional to the likelihood of the actual sensor measurement given that particle's hypothesized pose, $w_i = p(\mathbf{z}_t \mid \mathbf{x}_t^{(i)}, m)$.
4. **Resampling**: draw a new set of $N$ particles with replacement, with probability proportional to weight — concentrating particles in high-likelihood regions and discarding unlikely hypotheses.

```python
def monte_carlo_localization(particles, weights, u_t, z_t, motion_model, sensor_model, occupancy_map):
    # Prediction
    particles = [motion_model(p, u_t) for p in particles]

    # Weighting
    weights = np.array([sensor_model(z_t, p, occupancy_map) for p in particles])
    weights /= np.sum(weights)

    # Resampling (systematic resampling)
    indices = systematic_resample(weights)
    particles = [particles[i] for i in indices]
    weights = np.ones(len(particles)) / len(particles)

    return particles, weights
```

**Key Points**

- Naturally handles global localization and the kidnapped robot problem: since particles are not constrained to a single Gaussian mode, the filter can represent multiple simultaneous pose hypotheses and converge as ambiguity resolves.
- **Particle deprivation**: if resampling is too aggressive or particle count too low, the filter can lose diversity and converge prematurely to an incorrect pose, especially after an unmodeled large pose jump (kidnapping).
- Computational cost scales with particle count $N$, which must be tuned as a tradeoff between localization accuracy/robustness and real-time performance; adaptive techniques (e.g., KLD-sampling) dynamically adjust $N$ based on belief uncertainty.
- Standard sensor model choices for range-based sensors (e.g., LiDAR) include the **beam model** (models individual range readings probabilistically, physically motivated) and the **likelihood field model** (precomputes a smoothed distance-to-nearest-obstacle field for faster, more robust evaluation).

```mermaid
flowchart LR
    A[N particles<br/>hypothesized poses] --> B[Prediction:<br/>apply motion model + noise]
    B --> C[Weighting:<br/>compare sensor reading to map<br/>at each particle pose]
    C --> D[Resampling:<br/>keep high-weight particles]
    D --> E[Updated particle set]
    E -.next cycle.-> A
```

### Landmark-Based Localization

When the environment contains identifiable landmarks (natural features or artificial markers such as fiducial tags, beacons, or QR-style markers), localization can be formulated as triangulation/trilateration from known landmark positions.

**Triangulation** (bearing-only measurements): computes pose from angular measurements to landmarks of known position, requiring at least two landmarks (three for full pose including orientation, in the general case).

**Trilateration** (range-only measurements, e.g., UWB or GPS-style ranging): computes position from distance measurements to landmarks of known position, requiring at least three non-collinear landmarks for a unique 2D solution (four for 3D).

**Key Points**

- Landmark-based methods (especially with artificial fiducials such as ArUco/AprilTag markers) offer high accuracy and low computational cost when applicable, making them common in structured indoor environments (warehouses, labs).
- **Data association** — correctly matching an observed landmark to its known identity in the map — is a critical and sometimes error-prone step; incorrect association can cause significant, hard-to-detect localization error, particularly with visually similar or ambiguous natural landmarks.
- Often fused with dead-reckoning/EKF or particle-filter frameworks rather than used as a standalone method, since landmark sightings are typically intermittent (not available every control cycle).

### Scan Matching

Scan matching estimates pose by aligning a current sensor scan (e.g., LiDAR point cloud) against a reference — either a known map or a previous scan — by finding the rigid transformation that best explains the observed alignment.

**Iterative Closest Point (ICP)**

1. For each point in the current scan, find its nearest corresponding point in the reference scan/map.
2. Compute the rigid transformation (rotation + translation) that minimizes the sum of squared distances between corresponding point pairs.
3. Apply the transformation, then repeat until convergence (correspondences and transformation stabilize).

**Key Points**

- ICP and its variants (e.g., point-to-plane ICP, Generalized ICP) are widely used for both localization against a pre-built map and for the "scan-to-scan" registration step underlying many SLAM front-ends.
- **Local convergence only**: ICP requires a reasonably good initial pose estimate (from odometry or a prior belief) to converge to the correct alignment; a poor initial guess can converge to an incorrect local optimum, especially in environments with repetitive or symmetric geometric structure.
- [Inference] Computational cost of nearest-neighbor correspondence search is often the dominant factor in ICP's runtime, which is why efficient spatial indexing structures (k-d trees) and correspondence-search optimizations are standard in practical implementations, though exact performance depends on point cloud density and environment complexity.

### Fusion with Global Positioning (GPS/GNSS) and Multi-Sensor Fusion

For outdoor mobile robots and vehicles, GPS/GNSS provides globally-referenced position estimates but with limitations (multipath error in urban canyons, unavailability indoors, update rate and accuracy constraints), making it typically fused with other localization sources rather than used alone.

**Common Fusion Architecture**

An EKF or UKF fuses:

- IMU data (high-rate orientation and acceleration, prone to drift).
- Wheel/visual odometry (relative motion estimate).
- GPS/GNSS (absolute but lower-rate, occasionally-unavailable position).
- Optionally, landmark or scan-matching corrections against a known map.

**Key Points**

- This layered sensor fusion approach is standard in outdoor autonomous vehicles and drones, where no single sensor is sufficient across all operating conditions (e.g., GPS-denied tunnels or urban canyons requiring fallback to odometry/visual methods).
- **Visual Odometry (VO)** and **Visual-Inertial Odometry (VIO)** — estimating relative motion from camera image sequences, optionally fused with IMU data — are widely used as a GPS-independent localization source, particularly relevant for indoor or GPS-denied outdoor robotics and drones.

### Comparative Summary

| Method | Belief Representation | Handles Multimodal/Global Localization | Computational Cost | Typical Use Case |
| --- | --- | --- | --- | --- |
| Dead Reckoning | Single deterministic estimate | No | Very low | Short-term motion prediction input |
| EKF | Single Gaussian | No | Low | Real-time position tracking, sensor fusion |
| UKF | Single Gaussian (better nonlinearity handling) | No | Low-moderate | Position tracking with strong nonlinearity |
| Particle Filter (MCL) | Weighted particle set | Yes | Moderate-high (scales with $N$) | Global localization, kidnapped robot recovery |
| Landmark Triangulation/Trilateration | Direct geometric solve | Depends on landmark visibility | Low | Structured environments with fiducials/beacons |
| Scan Matching (ICP) | Point-to-map alignment | No (needs good initial guess) | Moderate | Map-based pose refinement, SLAM front-end |

### Practical Applications

**Key Points**

- **Indoor service/warehouse robots**: commonly use particle filter (MCL) localization against a pre-built occupancy grid map, fused with wheel odometry, since global localization and kidnapped-robot recovery are often operationally important (e.g., after manual repositioning).
- **Structured industrial environments**: fiducial marker (e.g., AprilTag) based landmark localization is used where high precision and low computational overhead are prioritized and environment modification (adding markers) is feasible.
- **Outdoor autonomous vehicles**: multi-sensor EKF/UKF fusion of GPS, IMU, and wheel odometry is standard, often supplemented by scan matching or visual localization against a pre-built high-definition map for lane-level accuracy.
- **Drones and GPS-denied robotics**: visual-inertial odometry (VIO) is a primary localization source, since it requires no external infrastructure and functions independently of GPS availability.

**Example**

An indoor delivery robot maintains its pose using Monte Carlo Localization against a pre-built occupancy grid map. On startup (unknown initial pose), particles are distributed uniformly across the free space of the map. As the robot moves and its LiDAR sensor updates are incorporated, particle weights concentrate around poses whose corresponding simulated LiDAR scan (via the likelihood field model) best matches the actual sensor reading, and resampling progressively narrows the particle cloud to a single confident pose estimate — resolving the global localization problem without requiring a known starting position.

**Next Steps / Related Topics**

- SLAM (Simultaneous Localization and Mapping) for localization without a pre-existing map
- Sensor fusion architectures and the general Bayes filter framework
- Path planning algorithms, which depend on an accurate localization estimate as input
- Visual-inertial odometry (VIO) and visual SLAM front-ends
- Occupancy grid mapping and map representation techniques
- Fiducial marker systems (AprilTag, ArUco) for structured-environment localization
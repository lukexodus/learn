## Sensor Fusion Fundamentals


### Overview

Sensor fusion is the process of combining measurements from multiple sensors — often with complementary strengths and weaknesses — to produce a state estimate that is more accurate, more robust, or available at a higher rate than any single sensor could provide alone. In robotics and control, sensor fusion is the mechanism by which raw, individually noisy or incomplete sensor data (IMU, GPS, cameras, LIDAR, encoders, etc.) is converted into the clean state estimates (position, velocity, orientation) that control loops (as described throughout mobile robot, aerial, and underwater vehicle control) actually consume.

### Key Points

- **Complementary vs. competitive fusion**: Sensors can be fused because they measure different, complementary aspects of the state at different rates and with different error characteristics (e.g., a fast, drift-prone IMU complemented by a slow, drift-free GPS), or because multiple sensors redundantly measure the same quantity (competitive/redundant fusion), improving accuracy through averaging and providing fault tolerance.
- **The core mathematical tool is Bayesian estimation**: Most sensor fusion algorithms (Kalman filter and its variants, particle filters) are specific implementations of the general Bayesian recursive estimation framework — combining a prior belief (from a dynamic model prediction) with new measurement likelihood to produce an updated posterior belief.
- **Fusion architecture (centralized vs. decentralized) is a design choice**: Sensor fusion can be structured as a single filter ingesting all sensor streams directly (centralized) or as multiple local filters whose outputs are subsequently combined (decentralized/federated) — each with different computational, modularity, and fault-isolation trade-offs.

### The Bayesian Recursive Estimation Framework

At its foundation, sensor fusion implements the recursive Bayesian filter, alternating between two steps:

**Prediction (time update)**: Propagate the current state belief forward using a dynamic model:

$$p(x_k \mid z_{1:k-1}) = \int p(x_k \mid x_{k-1})\, p(x_{k-1} \mid z_{1:k-1})\, dx_{k-1}$$

**Update (measurement update)**: Incorporate a new measurement $z_k$ via Bayes' rule:

$$p(x_k \mid z_{1:k}) \propto p(z_k \mid x_k)\, p(x_k \mid z_{1:k-1})$$

**Key characteristics:**

- The Kalman filter (and its extended/unscented variants) is the closed-form solution to this recursion under linear-Gaussian (or locally linearized/sigma-point-approximated) assumptions; the particle filter is a sampling-based approximation applicable to more general, non-Gaussian, and nonlinear cases at higher computational cost.
- This prediction/update cycle directly explains why a dynamic model (even an imperfect one) improves fusion quality beyond simply averaging sensor readings: the prediction step provides an informed prior between measurements, allowing the filter to intelligently interpolate and extrapolate rather than relying purely on instantaneous sensor snapshots.

### The Complementary Filter (Simplified Fusion)

Before reaching for a full Kalman filter, a widely used simpler technique — the **complementary filter** — exploits the frequency-domain complementarity of two sensors measuring the same quantity with opposite noise characteristics, most classically for attitude estimation combining a gyroscope (accurate short-term, but drifts over time due to bias integration) with an accelerometer or magnetometer (noisy short-term, but drift-free long-term reference).

$$\hat\theta_k = \alpha(\hat\theta_{k-1} + \dot\theta_{gyro}\,\Delta t) + (1-\alpha)\,\theta_{accel}$$

where $\alpha$ (close to but less than 1) weights the high-frequency-trusted gyroscope-integrated estimate against the low-frequency-trusted accelerometer-derived estimate.

**Key characteristics:**

- This is effectively a fixed-gain, simplified special case of a Kalman filter — a high-pass filter applied to the gyroscope-derived estimate and a low-pass filter applied to the accelerometer-derived estimate, summed to reconstruct the full-spectrum estimate.
- **[Inference]** Complementary filters are favored in computationally constrained or simplicity-prioritized applications (e.g., basic flight controller attitude estimation) precisely because they achieve much of the practical benefit of a full Kalman filter for this specific two-sensor, single-state-variable case, without requiring covariance matrix propagation or explicit noise modeling — though they lack a full Kalman filter's principled, model-based adaptive weighting and generalize less cleanly to more complex multi-sensor, multi-state scenarios.

### Common Multi-Sensor Fusion Combinations

**IMU + GPS (aerial/ground vehicles)**: The IMU provides high-rate (100s of Hz) acceleration/angular-rate measurements enabling short-term dead-reckoning, while GPS provides an absolute, drift-free (but low-rate, ~1–10 Hz, and occasionally unavailable) position/velocity reference — the canonical complementary fusion pair for outdoor navigation, with the IMU filling in between GPS updates and correcting the fundamentally unbounded drift that pure IMU integration would otherwise accumulate.

**IMU + Vision (visual-inertial odometry)**: Camera-derived motion estimates (from feature tracking or direct methods) provide accurate, drift-limited relative motion estimates but can be computationally expensive, subject to motion blur/lighting sensitivity, and inherently scale-ambiguous for a single camera; IMU provides high-rate motion prediction between camera frames and, critically, provides the metric scale information a single camera alone cannot recover — a widely used combination in GPS-denied navigation (indoor robots, some UAV applications).

**Wheel encoders + IMU (ground robots)**: Wheel encoder-derived odometry provides good short-term relative position estimates but accumulates drift from wheel slip; IMU provides complementary orientation-rate information, particularly valuable for correcting heading drift that wheel-slip-induced odometry error disproportionately affects.

**Multiple redundant sensors of the same type**: Combining several accelerometers or several GPS receivers, weighted by their individual noise characteristics (e.g., inverse-variance weighting), improves overall accuracy through averaging and provides fault detection capability (a sensor diverging significantly from the consensus estimate can be flagged and potentially excluded).

**Key characteristics:**

- **[Inference]** The general pattern across these combinations is consistent: pair a high-rate, locally-accurate-but-drift-prone sensor (IMU, wheel encoders) with a lower-rate, drift-free (or drift-limited) absolute or relative reference (GPS, vision, external beacons) — the fusion filter's core job is optimally blending these complementary error characteristics rather than treating any single sensor as authoritative.

### Fusion Architectures: Centralized vs. Decentralized

**Centralized fusion**: A single estimator (e.g., one large-state Kalman filter) directly ingests raw measurements from all sensors, maintaining a joint state estimate and full cross-covariance information between all state variables.

**Decentralized/federated fusion**: Multiple local filters (potentially one per sensor or sensor subsystem) each produce local state estimates, which are subsequently combined (e.g., via covariance-weighted averaging or an information-filter combination) into a global estimate.

**Key characteristics:**

- Centralized fusion generally achieves theoretically optimal estimation accuracy (given correct models) since it retains full cross-correlation information, but scales poorly in computational cost with state dimension and sensor count, and creates a single point of failure/complexity.
- Decentralized fusion improves modularity, fault isolation (a failing local filter can be more easily detected and excluded), and computational distribution, at the cost of some estimation optimality (information is generally lost in the local-to-global combination step unless cross-correlations are carefully tracked, which reintroduces much of centralized fusion's complexity).
- **[Inference]** The choice between architectures in practice often reflects system engineering constraints (modularity, computational distribution across processors, fault-tolerance requirements) as much as pure estimation-theoretic optimality considerations — a fully centralized filter is not automatically the right engineering choice even when it is the theoretically optimal one.

### Comparative Summary

| Fusion Technique | Complexity | Handles Multi-Sensor/Multi-State | Noise Model Required | Typical Application |
| --- | --- | --- | --- | --- |
| Complementary filter | Low | Limited (typically 2 sensors, simple state) | Implicit (fixed gain, tuned empirically) | Basic attitude estimation |
| Kalman filter (linear) | Moderate | Yes | Explicit (process + measurement covariance) | Linear or near-linear systems, general state estimation |
| Extended/Unscented Kalman Filter | Moderate-High | Yes | Explicit, handles nonlinear models | Most practical robotics state estimation (nonlinear dynamics/measurements) |
| Particle filter | High | Yes, including non-Gaussian/multimodal | Explicit, more general distributions allowed | Highly nonlinear/non-Gaussian problems, global localization |
| Centralized vs. decentralized | Architecture choice, not a technique per se | Both handle multi-sensor | Same underlying requirement | System engineering trade-off |

### Worked Example: Complementary Filter Weighting Intuition

For an attitude complementary filter combining gyroscope and accelerometer with time constant considerations, a typical weighting might use $\alpha = 0.98$:

$$\hat\theta_k = 0.98(\hat\theta_{k-1} + \dot\theta_{gyro}\Delta t) + 0.02\,\theta_{accel}$$

This means the filter trusts the gyroscope-integrated estimate almost entirely on a sample-to-sample basis (98% weight), while slowly (2% per sample) correcting toward the accelerometer-derived estimate — over many samples, this slow correction is sufficient to prevent unbounded gyroscope bias drift from accumulating, while the small instantaneous weight on the (noisier, but drift-free) accelerometer prevents its short-term noise from dominating the estimate. The effective time constant of this drift correction is approximately $\tau \approx \Delta t/(1-\alpha)$ — for $\Delta t = 0.01\,\text{s}$ (100 Hz) and $\alpha=0.98$, $\tau \approx 0.5\,\text{s}$, meaning the filter corrects toward the accelerometer reference with roughly a half-second time constant.

### Diagram: Complementary Fusion Frequency Domain (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340">
<text x="300" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Complementary Filter Frequency Split (svg_diagram)</text>
<line x1="70" y1="280" x2="550" y2="280" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="280" x2="70" y2="60" stroke="#333" stroke-width="1.5" />
<text x="300" y="310" font-size="12" text-anchor="middle" fill="#333">frequency</text>
<path d="M 90 80 Q 300 80 350 180 Q 400 260 530 270" fill="none" stroke="#3b5fc0" stroke-width="2.5" />
<text x="100" y="100" font-size="11" fill="#3b5fc0">gyroscope (trusted at high freq)</text>
<path d="M 90 270 Q 300 270 350 180 Q 400 100 530 90" fill="none" stroke="#c0453b" stroke-width="2.5" />
<text x="380" y="90" font-size="11" fill="#c0453b">accelerometer (trusted at low freq)</text>
<line x1="350" y1="60" x2="350" y2="280" stroke="#999" stroke-width="1" stroke-dasharray="4,3" />
<text x="360" y="300" font-size="10" fill="#666">crossover frequency</text>
<text x="60" y="340" font-size="12" fill="#1a1a1a" />
</svg>

### Diagram: Sensor Fusion Architecture Decision Flow

```mermaid
flowchart TD
    A[Multi-sensor state estimation task] --> B{Sensors complementary or redundant?}
    B -->|Complementary: different quantities/rates| C[Fuse via prediction plus correction]
    B -->|Redundant: same quantity, multiple sensors| D[Fuse via covariance-weighted combination]
    C --> E{System linear/Gaussian?}
    E -->|Yes, or simple 2-sensor case| F[Complementary filter or linear Kalman filter]
    E -->|Nonlinear dynamics/measurements| G[Extended or Unscented Kalman Filter]
    E -->|Highly nonlinear/non-Gaussian/multimodal| H[Particle filter]
    A --> I{Architecture preference}
    I -->|Modularity, fault isolation priority| J[Decentralized/federated fusion]
    I -->|Theoretical optimality priority| K[Centralized fusion]
```

### Common Pitfalls

- **Treating sensor fusion as simple averaging**: Naive averaging ignores each sensor's distinct noise characteristics, rate, and error structure; proper fusion weights contributions according to their relative uncertainty (as formalized in Kalman filter gain computation), which can differ substantially and time-vary from a naive equal-weight average.
- **Using a complementary filter for problems requiring more than two sensors or coupled multi-state estimation**: The complementary filter's simplicity is specific to its narrow, typically two-sensor, single-state-variable formulation; extending it ad hoc to more complex multi-sensor, multi-state scenarios generally reintroduces the need for a proper Kalman filter or equivalent framework.
- **Ignoring cross-correlation when combining decentralized local estimates**: Naively averaging local filter outputs without accounting for shared process noise or common dynamic model assumptions between them can produce an overconfident (inconsistent) global estimate, since the local estimates are not actually statistically independent.
- **Assuming scale is automatically recoverable from vision-only fusion**: A single camera's motion estimates are inherently scale-ambiguous; without IMU (or another metric reference like stereo baseline or known object size) fused into the estimate, position and velocity outputs from vision-only odometry cannot be trusted in real-world units.

**Next Steps**

- Kalman filter derivation and implementation details
- Extended and Unscented Kalman Filter formulations for nonlinear systems
- Particle filter fundamentals and resampling strategies
- Visual-inertial odometry architecture and scale observability
- Sensor noise characterization for fusion filter tuning
- Multi-sensor calibration and extrinsic parameter estimation
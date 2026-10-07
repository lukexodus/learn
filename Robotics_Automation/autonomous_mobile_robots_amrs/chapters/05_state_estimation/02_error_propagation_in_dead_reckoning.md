## Error Propagation in Dead Reckoning

### Overview

Dead reckoning estimates a robot's current pose by integrating a sequence of relative motion measurements starting from a known initial pose, without reference to external absolute position sources. Because each new pose estimate is computed by adding an incremental displacement to the *previous* (already imperfect) pose estimate, measurement errors do not simply accumulate additively — they propagate and compound through the recursive integration process, coupling positional and rotational uncertainty in a way that grows unbounded over time and distance traveled. Understanding this error propagation mechanism is essential for designing state estimators that appropriately model growing dead-reckoning uncertainty and for determining how frequently absolute corrections (from GNSS, SLAM loop closure, or landmark observations) are needed to keep pose uncertainty within acceptable bounds.

### Why Errors Compound Rather Than Simply Add

At each timestep, a dead-reckoning system computes an incremental pose change $(\Delta x, \Delta y, \Delta\theta)$ in the robot's *local* frame, then transforms this increment into the *global* frame using the robot's current heading estimate $\theta_k$ before adding it to the accumulated pose:

$$x_{k+1} = x_k + \Delta x \cos(\theta_k) - \Delta y \sin(\theta_k)$$



$$y_{k+1} = y_k + \Delta x \sin(\theta_k) + \Delta y \cos(\theta_k)$$



$$\theta_{k+1} = \theta_k + \Delta\theta$$

**Key Points**

- Because the global-frame transformation depends on $\theta_k$, any existing heading error at step $k$ is baked into the frame transformation used to project *every subsequent* incremental displacement into the global frame.
- This means heading error does not stay isolated to the orientation estimate — it directly leaks into positional error, and the resulting positional error grows with the *distance traveled after the heading error occurred*, not just with the heading error's own magnitude.
- Because of this coupling, dead-reckoning position uncertainty typically grows non-linearly (often approximated as growing with the square root of distance or worse under certain error models) rather than staying proportional to simple per-step noise accumulation.

### Formal Error Propagation via Covariance"Blow-Up"

In a probabilistic (Kalman-filter-style) treatment, the pose covariance matrix $P_k$ (representing the joint uncertainty in $x$, $y$, and $\theta$) is propagated forward using a linearized motion model Jacobian $F_k$ and a process noise covariance $Q_k$ representing the uncertainty of the incremental measurement itself:

$$P_{k+1} = F_k P_k F_k^T + Q_k$$

The Jacobian $F_k$ for the differential-drive motion model above includes partial derivatives with respect to $\theta_k$, capturing exactly the heading-to-position coupling described above. Because $F_k P_k F_k^T$ involves the *existing* covariance being propagated (not simply reset each step), uncertainty is never "forgotten" absent an external correction — it only grows, step after step, as $Q_k$ is added at every iteration with no compensating reduction term. This is the formal reason dead-reckoning covariance grows monotonically without bound in the absence of an absolute measurement update.

```mermaid
flowchart TD
    A["Pose Estimate at step k<br/>with covariance Pk"] --> B["Apply Motion Model<br/>using heading estimate theta_k"]
    B --> C["New Pose Estimate<br/>xk+1, yk+1, thetak+1"]
    B --> D["Propagate Covariance<br/>Pk+1 = Fk Pk Fk^T + Qk"]
    D --> E{"Absolute correction<br/>available? (GNSS, loop closure,<br/>landmark observation)"}
    E -->|No| F["Covariance continues<br/>to grow unbounded"]
    F --> A
    E -->|Yes| G["Covariance reduced via<br/>measurement update"]
    G --> A
```

### Uncertainty Growth Pattern

For a robot traveling in a relatively straight line with small, uncorrelated per-step noise, position uncertainty in the direction of travel tends to grow approximately linearly with distance traveled under simple additive noise models, while the *cross-track* uncertainty (perpendicular to the direction of travel) grows more severely because it is directly driven by accumulated heading error multiplied by distance traveled since that heading error accrued.

This produces a characteristic elongated, "banana-shaped" or "trumpet-shaped" uncertainty region when visualized: uncertainty is relatively tight near the starting pose and fans out increasingly along and across the path of travel as the robot moves further from its last known-good (corrected) pose.

**Key Points**

- Uncertainty growth rate depends on: the noise characteristics of the underlying sensor (wheel encoder resolution, IMU noise/bias), the trajectory shape (straight-line travel versus repeated turning, which more strongly excites heading-position coupling), and total distance/time since the last absolute correction.
- A robot executing many turns accumulates heading uncertainty faster than one traveling in mostly straight lines, since each turn is itself a noisy measurement contributing to $\Delta\theta$ uncertainty.
- [Inference] The exact functional form of uncertainty growth (linear, square-root, or worse) is dependent on the specific noise model assumed and the trajectory executed, so it is generally characterized empirically or through simulation for a given robot and sensor suite rather than derived as a single universal formula.

### Contributing Error Sources and Their Propagation Behavior

| Error Source | Propagation Behavior |
| --- | --- |
| Encoder quantization noise | Small per-step random error; averages out somewhat over many steps but still contributes to random-walk-like position uncertainty growth |
| Wheel diameter mismatch (systematic) | Produces a *consistent* heading bias during straight-line travel, causing position error to grow roughly quadratically with distance if uncorrected |
| Wheel separation (track width) miscalibration | Produces a *consistent* heading error specifically during turns, again compounding over subsequent travel |
| Wheel slip | Introduces large, difficult-to-model, often non-Gaussian error spikes that violate the noise assumptions of standard covariance propagation |
| Gyroscope bias (in IMU-aided dead reckoning) | Integrates directly into heading error over time, at a rate proportional to the bias magnitude, independent of robot motion |
| Timing/synchronization jitter | Introduces additional discretization error beyond the nominal per-step noise, particularly at inconsistent control loop rates |

### Practical Example: Heading Error Amplification

Consider a robot with a small, uncorrected heading bias of $0.5°$ (approximately $0.0087$ rad) traveling in what it believes is a straight line at $0.5$ m/s. After traveling 10 meters, the resulting *lateral* position error is approximately:

$$\text{lateral error} \approx d \cdot \sin(\Delta\theta) \approx 10 \times \sin(0.0087) \approx 0.087 \text{ m}$$

While this may seem modest, the same $0.5°$ heading bias compounds identically regardless of direction of travel, meaning a robot performing a long patrol route or repeated back-and-forth traversal will see this positional error continue to accumulate in a manner directly tied to *total distance traveled while under that heading error*, not simply elapsed time. Over a 100-meter route, the same fixed heading bias would produce roughly ten times the lateral error, illustrating why even small systematic calibration errors can produce operationally significant drift over extended missions.

### Mitigation Strategies

- **Periodic absolute correction**: fusing dead reckoning with an absolute reference (GNSS, SLAM-based localization against a known map, or fixed landmark/fiducial observations) resets or bounds the growing covariance, preventing unbounded drift. This is the primary mitigation used in virtually all practical AMR deployments.
- **Systematic error calibration**: procedures such as UMBmark (for differential-drive wheel odometry) identify and correct consistent biases (wheel diameter mismatch, track width error) before they have the chance to compound during operation.
- **Multi-sensor fusion**: combining wheel odometry with an independent heading source (e.g., a gyroscope, or a magnetometer for absolute heading reference) helps constrain heading uncertainty growth, since heading error is the dominant driver of downstream positional error compounding.
- **Loop closure (in SLAM contexts)**: when a robot revisits a previously mapped location, recognizing this revisit allows accumulated drift since the last visit to that location to be identified and distributed backward across the trajectory, effectively "closing the loop" on accumulated error.
- **Reducing time/distance between corrections**: increasing the frequency of absolute position fixes (e.g., more frequent GNSS updates, denser landmark placement) directly limits how much dead-reckoning error can accumulate between corrections.

### Common Failure Modes

- **Treating dead reckoning as sufficient for long-duration autonomy**: without periodic absolute correction, pose estimates will eventually drift far enough to invalidate navigation and planning decisions, particularly in GNSS-denied or landmark-sparse environments.
- **Ignoring heading-position coupling in filter design**: a naive fusion implementation that treats positional and heading uncertainty as independent (rather than correctly propagating their cross-correlation via the full covariance matrix) will systematically underestimate true positional uncertainty.
- **Uncalibrated systematic bias masquerading as random noise**: if a consistent bias (e.g., wheel diameter mismatch) is incorrectly modeled purely as random per-step noise in the process noise covariance $Q$, the resulting filter will underestimate how quickly true uncertainty grows, since systematic errors compound differently than zero-mean random errors.
- **Insufficient correction frequency for the operating environment**: a correction interval tuned for smooth, low-slip indoor floors may be inadequate for a rougher, higher-slip outdoor environment where per-step errors — and therefore the propagation rate — are substantially larger.

**Related Topics**

- Odometry-based pose estimation and differential drive kinematics
- Extended Kalman Filter (EKF) covariance propagation
- UMBmark systematic odometry error calibration
- SLAM and loop closure for drift correction
- IMU bias estimation and gyroscope drift
- GNSS/INS fusion for bounding dead-reckoning uncertainty
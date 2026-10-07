## Odometry-Based Pose Estimation

### Overview

Odometry-based pose estimation is the process of estimating a robot's position and orientation (pose) over time by integrating incremental motion measurements, most commonly derived from wheel rotation sensors. This technique — often called "dead reckoning" — computes the robot's current pose relative to a known starting pose by accumulating small displacement estimates at each timestep, without reference to external absolute position sources such as GNSS or a pre-built map.

Odometry serves as a foundational, high-frequency motion estimate in nearly every Autonomous Mobile Robot (AMR) navigation stack, typically fused with other sensors (IMU, GNSS, LiDAR/visual localization) to correct for its inherent tendency to accumulate error over time and distance traveled.

### Differential Drive Kinematics

The most common AMR drive configuration is differential drive, where two independently driven wheels (left and right) control both linear and angular velocity. Given the rotational velocities of the left and right wheels, $\omega_L$ and $\omega_R$, wheel radius $r$, and wheel separation (track width) $L$, the robot's linear velocity $v$ and angular velocity $\omega$ are:

$$v = \frac{r(\omega_R + \omega_L)}{2}$$



$$\omega = \frac{r(\omega_R - \omega_L)}{L}$$

These velocities are then integrated over each timestep $\Delta t$ to update the robot's pose $(x, y, \theta)$ in the world frame:

$$\theta_{k+1} = \theta_k + \omega \Delta t$$



$$x_{k+1} = x_k + v \Delta t \cos(\theta_k)$$



$$y_{k+1} = y_k + v \Delta t \sin(\theta_k)$$

**Key Points**

- This is a first-order (Euler) integration approximation; it assumes constant velocity within each timestep, which introduces small integration errors that grow with $\Delta t$.
- A more accurate variant, "exact" or "arc-based" integration, accounts for the curved arc traveled during rotation rather than approximating it as a straight-line segment, reducing integration error for a given timestep size.
- Smaller $\Delta t$ (higher sensor/control loop update rate) reduces integration error but increases computational and sensor sampling demands.

### Measuring Wheel Rotation

Wheel odometry typically relies on rotary encoders mounted on the motor shaft or wheel axle:

| Encoder Type | Description |
| --- | --- |
| Incremental (quadrature) encoder | Outputs pulse trains as the wheel rotates; direction determined by phase relationship between two channels (A/B) |
| Absolute encoder | Outputs a unique digital code for each angular position, providing absolute shaft angle without requiring a reference/homing sequence |

For an incremental encoder with $N$ counts per revolution, the linear distance traveled by a wheel of radius $r$ per encoder count is:

$$d_{count} = \frac{2\pi r}{N}$$

Wheel displacement is computed by multiplying the number of counted pulses since the last update by $d_{count}$.

### Odometry Pipeline

```mermaid
flowchart LR
    A[Wheel Encoders<br/>Left / Right] --> B[Pulse Counting /<br/>Quadrature Decoding]
    B --> C[Wheel Velocity<br/>Estimation]
    C --> D[Differential Drive<br/>Kinematic Model]
    D --> E[Incremental Pose Delta<br/>dx, dy, dtheta]
    E --> F[Pose Integration<br/>Accumulate over time]
    F --> G[Estimated Pose<br/>x, y, theta]
    G -.fed into.-> H[Sensor Fusion<br/>EKF / UKF]
```

### Sources of Odometry Error

**Key Points**

- **Systematic errors**: consistent, repeatable errors arising from imperfect knowledge of physical robot parameters — unequal wheel diameters, imprecisely measured wheel separation, encoder resolution limits, and uneven weight distribution affecting wheel contact.
- **Non-systematic (random) errors**: unpredictable errors from wheel slippage on the floor surface, uneven terrain, bumps, and external disturbances (e.g., collisions or being pushed).
- Errors accumulate multiplicatively over distance and rotations traveled: even small per-step errors compound into significant absolute pose drift over extended operation, since each new pose estimate builds on the (already-erroneous) previous estimate.
- Rotational errors are typically the most damaging to long-term accuracy, since a small heading error causes position error to grow linearly with subsequent distance traveled in the (incorrect) heading direction.

### The UMBmark Calibration Method

A widely referenced systematic error calibration procedure for differential-drive robots involves driving the robot around a square path in both clockwise and counter-clockwise directions and measuring the final position/heading error at the return point. By analyzing the characteristic error signatures produced by wheel diameter mismatch versus wheel separation (track width) error across both directions, the two dominant systematic error sources can be estimated and corrected via calibration factors applied to the kinematic model. [Inference] The specific correction factors derived from this procedure are specific to the individual robot unit and its wheel/encoder configuration, so recalibration is generally needed after mechanical changes.

### Wheel Slip and Its Effects

Wheel slip occurs when a wheel's rotation does not correspond to actual ground displacement — for example, during rapid acceleration, on low-friction surfaces, or when navigating over debris. Since odometry fundamentally assumes wheel rotation directly reflects ground travel, slip introduces significant, difficult-to-model error that pure wheel odometry cannot detect or correct on its own.

**Mitigation strategies:**

- Fusing wheel odometry with an IMU (particularly a gyroscope for heading) can help detect discrepancies suggesting slip has occurred, since a slipping wheel produces an odometry-implied rotation inconsistent with independently measured gyroscope rotation.
- Some systems monitor motor current or torque as an indirect slip indicator, since a slipping wheel typically exhibits different load characteristics than a wheel with full traction.
- Increasing the odometry noise covariance dynamically during detected high-slip conditions (e.g., aggressive acceleration commands, detected terrain type) allows a fusion filter to appropriately down-weight odometry during periods of likely unreliability.

### Alternative Odometry Sources

| Method | Description |
| --- | --- |
| Wheel encoder odometry | Most common; derived from wheel rotation sensors as described above |
| Visual odometry (VO) | Estimates motion by tracking visual features between consecutive camera frames |
| LiDAR odometry | Estimates motion by aligning consecutive LiDAR scans (e.g., via Iterative Closest Point, ICP) |
| IMU-based (inertial) odometry | Integrates accelerometer/gyroscope data directly; suffers from rapid drift due to double-integration of acceleration noise |

Visual and LiDAR odometry are not affected by wheel slip in the same way as wheel encoder odometry, since they measure motion directly relative to the environment rather than inferring it from wheel rotation — making them valuable complementary or alternative sources, particularly for AMRs operating on loose, slippery, or deformable terrain (e.g., outdoor or off-road platforms).

### Odometry Uncertainty Growth

Because odometry errors accumulate over time, the uncertainty (covariance) associated with an odometry-derived pose estimate grows without bound if left uncorrected by an external absolute reference:

$$P_{k+1} = F P_k F^T + Q$$

Where $F$ is the linearized motion model Jacobian and $Q$ is the process noise covariance representing per-step odometry uncertainty. Absent a correcting measurement (GNSS, loop closure, landmark observation), $P_k$ grows monotonically, reflecting the fundamental limitation that pure dead reckoning cannot bound long-term positional uncertainty on its own.

### Example: Pose Update Calculation

Given a differential-drive robot with wheel radius $r = 0.05$ m, wheel separation $L = 0.3$ m, and encoder readings over a $\Delta t = 0.1$ s interval indicating $\omega_L = 2.0$ rad/s and $\omega_R = 2.4$ rad/s:

$$v = \frac{0.05 (2.4 + 2.0)}{2} = 0.11 \text{ m/s}$$



$$\omega = \frac{0.05 (2.4 - 2.0)}{0.3} = 0.0667 \text{ rad/s}$$

Over $\Delta t = 0.1$ s, starting from $\theta_k = 0$:

$$\Delta\theta = 0.00667 \text{ rad}, \quad \Delta x \approx 0.011 \text{ m}, \quad \Delta y \approx 0.0000733 \text{ m}$$

This incremental pose delta is added to the running pose estimate and typically published as an odometry message (e.g., ROS `nav_msgs/Odometry`) for downstream consumption by the fusion and navigation stack.

### Common Failure Modes

- **Unmodeled wheel slip**: the single largest practical source of odometry error in AMRs operating on carpet, gravel, wet floors, or during collisions.
- **Encoder resolution limits**: low-resolution encoders introduce coarse quantization error, particularly noticeable at low speeds where fewer pulses are generated per control cycle.
- **Uncalibrated kinematic parameters**: incorrect wheel radius or wheel separation values in the kinematic model introduce systematic scaling errors in every pose update.
- **Timing jitter**: inconsistent control loop timing (variable $\Delta t$) without proper timestamping introduces additional integration error beyond the baseline discretization error.
- **Unbounded drift over long missions**: without periodic correction from an absolute reference, accumulated odometry error can grow large enough to invalidate the estimate entirely over extended operation, particularly in GNSS-denied or feature-sparse indoor environments.

**Related Topics**

- Extended Kalman Filter (EKF) fusion of odometry with IMU/GNSS
- Visual odometry and LiDAR odometry (ICP-based scan matching)
- UMBmark and other systematic odometry calibration procedures
- Wheel slip detection and terrain-adaptive noise modeling
- SLAM (Simultaneous Localization and Mapping) for bounding long-term drift
- ROS `nav_msgs/Odometry` message structure and conventions
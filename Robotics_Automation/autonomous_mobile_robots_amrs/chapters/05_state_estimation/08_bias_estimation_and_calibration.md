## Bias Estimation and Calibration

### Overview

Bias estimation and calibration is the process of identifying and correcting systematic, repeatable offsets in sensor measurements — as distinguished from random noise, which was addressed as part of sensor noise characterization. While random noise can be statistically modeled and handled through appropriate filter tuning, bias represents a consistent error that, left uncorrected, directly and predictably corrupts state estimates. For Autonomous Mobile Robots (AMRs), bias commonly appears in IMU gyroscopes and accelerometers, wheel odometry parameters, and sensor mounting/extrinsic calibration, and its accurate estimation is a prerequisite for reliable long-duration state estimation.

### Bias vs. Noise: A Key Distinction

**Key Points**

- **Noise** is random and zero-mean: it fluctuates unpredictably around the true value, and while individual measurements are corrupted, the *average* of many measurements tends toward the true value.
- **Bias** is systematic and non-zero-mean: it is a consistent offset that does *not* average out over repeated measurements — averaging a biased sensor's output simply converges to the (incorrect) biased value, not the true value.
- Because bias does not average out, it must be explicitly estimated and subtracted (or otherwise compensated for) rather than relying on statistical filtering alone.
- Many real sensors exhibit *both* noise and bias simultaneously, and some biases (such as IMU gyroscope bias) are themselves time-varying (bias instability/drift), requiring bias to be treated as an additional state to be continuously estimated rather than a single fixed correction applied once.

### Static (Offline) Calibration

The simplest bias correction approach involves a dedicated calibration procedure performed before normal operation, under controlled, known conditions.

#### Stationary Bias Estimation (IMU Example)

With the IMU held perfectly still, the gyroscope should ideally report zero angular velocity on all three axes, and the accelerometer should report only the local gravity vector. Any deviation from these expected values, averaged over a sufficiently long stationary period, provides a direct estimate of static bias:

$$\hat{b}_{gyro} = \frac{1}{N}\sum_{i=1}^{N} \omega_i$$

This estimated bias is then subtracted from subsequent gyroscope readings during operation:

$$\omega_{corrected} = \omega_{measured} - \hat{b}_{gyro}$$

**Key Points**

- This static calibration approach captures only the bias present *at the time of calibration*; if the true bias drifts over time (due to temperature changes, mechanical settling, or component aging), a single static calibration becomes progressively less accurate the longer the system operates without recalibration.
- Accelerometer bias calibration is complicated by the presence of gravity: the sensor's expected stationary reading is not zero but the local gravitational acceleration vector, requiring the calibration procedure to account for and separate gravitational effects from true bias.
- Multi-orientation calibration procedures (collecting stationary data with the IMU held in several distinct orientations) allow more complete separation of bias, scale factor, and cross-axis sensitivity terms than a single-orientation stationary measurement alone.

### Online (Dynamic) Bias Estimation

Because many real-world biases drift over time, most practical AMR systems treat bias not as a one-time calibration constant but as an additional state variable to be continuously estimated *during* normal operation, typically as part of the same state estimation filter used for pose/velocity fusion.

#### Augmenting the State Vector

A common approach extends the filter's state vector to explicitly include bias terms alongside pose and velocity:

$$x = \begin{bmatrix} \text{position} \\ \text{velocity} \\ \text{orientation} \\ b_{gyro} \\ b_{accel} \end{bmatrix}$$

The bias terms are typically modeled as a slow random walk process (rather than a fixed constant), reflecting the reality that true bias values drift gradually over time:

$$b_{k+1} = b_k + \eta_k, \quad \eta_k \sim \mathcal{N}(0, Q_b)$$

```mermaid
flowchart LR
    A["Augmented State:<br/>Pose, Velocity, Bias"] --> B["Predict: Apply motion model<br/>using bias-corrected<br/>sensor input"]
    B --> C["Predicted State<br/>incl. predicted bias"]
    D["New Sensor<br/>Measurement"] --> E["Update: Correct BOTH<br/>pose/velocity AND bias<br/>jointly via Kalman gain"]
    C --> E
    E --> F["Updated State +<br/>Updated Bias Estimate"]
    F -.corrected bias used<br/>in next prediction.-> B
```

When the filter incorporates an absolute correction (e.g., a GNSS position fix, or a period of detected stationarity), the resulting Kalman gain distributes the correction not only to the pose/velocity states but also, through the state's cross-correlations, to the bias states — allowing the filter to continuously refine its bias estimate as new information arrives, rather than relying solely on an initial static calibration.

### Zero-Velocity Updates (ZUPT)

A widely used technique specifically for online IMU bias estimation involves detecting periods when the robot is known (or can be inferred) to be stationary, and using this known-zero-velocity condition as an additional "virtual measurement" to correct both velocity drift and, indirectly, gyroscope/accelerometer bias.

**Key Points**

- Stationary periods can be detected through various means: commanded velocity being zero combined with low measured IMU variance, wheel encoder readings indicating no motion, or dedicated stillness-detection heuristics.
- During a detected stationary period, the filter treats the known-zero velocity as a measurement with very low noise, allowing the update step to correct accumulated velocity error — and, because velocity error and bias are correlated in the state's joint covariance, this correction also refines the bias estimate.
- ZUPT is particularly valuable for pedestrian dead reckoning and legged/wheeled robots that naturally pass through stationary phases (e.g., at stop signs, during pauses, or at the start/end of a mission), providing a convenient, naturally recurring opportunity for bias correction without requiring a dedicated calibration routine.

### Extrinsic Calibration (Sensor-to-Sensor / Sensor-to-Body)

Beyond individual sensor measurement bias, AMRs also require accurate calibration of the *physical transformation* (translation and rotation) between each sensor's reference frame and the robot's body frame, since fusion algorithms assume all measurements are correctly related to a common frame.

| Calibration Type | What It Determines |
| --- | --- |
| Camera-IMU extrinsic | Rigid transform between camera optical frame and IMU frame; critical for visual-inertial odometry |
| LiDAR-body extrinsic | Rigid transform between LiDAR sensor frame and robot base frame |
| Wheel-to-body kinematic parameters | Wheel radius, wheel separation (track width), and any systematic asymmetry between left/right wheels |
| Camera intrinsic calibration | Focal length, principal point, and lens distortion coefficients (internal to a single camera, not a sensor-to-sensor extrinsic, but often calibrated alongside extrinsics) |

An inaccurate extrinsic calibration introduces a *systematic* error into every fused measurement from that sensor, similar in character to an uncorrected bias — for example, a mis-estimated camera-to-IMU rotation causes visual-inertial odometry to consistently misinterpret the relationship between visual motion and inertial measurements, degrading fusion accuracy in a way that cannot be corrected by noise-covariance tuning alone.

### The UMBmark-Style Approach for Wheel Odometry Bias

As referenced in odometry-based pose estimation, systematic wheel odometry biases (wheel diameter mismatch, track width error) can be estimated via structured calibration maneuvers, such as driving a known closed-loop path (e.g., a square) in both directions and analyzing the characteristic error signature at the return point to separately identify each systematic error source. This is conceptually a bias-estimation procedure applied specifically to the kinematic parameters of the wheel odometry model, rather than to a single sensor's raw output.

### Observability Considerations

**Key Points**

- Not every bias term is observable (estimable) under all conditions — for example, accelerometer bias along a particular axis may be difficult to distinguish from gravity misalignment unless the robot undergoes sufficiently varied motion (e.g., changes in orientation) to make the two effects distinguishable.
- Gyroscope bias is generally well observed during any period of true zero rotation (since any non-zero reading during true stillness must be bias), making stationary periods particularly valuable for gyroscope bias correction specifically.
- [Inference] The specific observability properties of a given bias term depend on the sensor configuration, motion profile, and available complementary measurements, and are often assessed through formal observability analysis or empirically validated during system commissioning for a given robot design.

### Common Failure Modes

- **Treating bias as a one-time, fixed calibration constant**: for sensors with meaningful bias instability (particularly low-cost MEMS IMUs), a single static calibration performed at startup becomes progressively inaccurate as true bias drifts during operation, without an online estimation mechanism to track this drift.
- **Insufficient stationary calibration duration**: averaging over too short a stationary period yields a noisy, unreliable bias estimate that itself contains significant random error, rather than accurately capturing the true systematic offset.
- **Ignoring temperature dependence**: MEMS IMU bias is often significantly temperature-sensitive; a bias estimate obtained at one operating temperature may not remain accurate as the sensor warms during operation, without either temperature compensation or continuous online re-estimation.
- **Neglecting extrinsic calibration accuracy**: focusing exclusively on individual sensor measurement bias while overlooking sensor-to-body or sensor-to-sensor extrinsic calibration errors, which introduce similarly systematic and consequential errors into the fused estimate.
- **Poor observability conditions during calibration**: performing a calibration maneuver that does not sufficiently excite all bias-relevant degrees of freedom (e.g., a calibration drive that never varies orientation) can leave certain bias terms poorly estimated despite an otherwise correctly implemented calibration procedure.

**Related Topics**

- Sensor noise characterization
- Extended Kalman Filter (EKF) state augmentation
- Odometry-based pose estimation and UMBmark calibration
- Zero-velocity updates (ZUPT) for inertial navigation
- Camera-IMU extrinsic calibration (visual-inertial odometry)
- Observability analysis in state estimation
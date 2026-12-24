## Calibration Methods


### Definition and Scope

Calibration is the process of determining the parameters that relate a sensor's raw output to physically meaningful quantities, and/or the parameters relating multiple sensors' reference frames to one another. Uncalibrated or poorly calibrated sensors introduce systematic (non-random) errors that no amount of filtering or fusion can remove, since fusion algorithms assume the sensor models feeding them are accurate. Calibration is therefore a prerequisite for, not a substitute for, sensor fusion.

**Key Points**

- Calibration parameters fall into two broad classes: intrinsic (properties internal to a single sensor) and extrinsic (spatial relationship between sensors or between a sensor and a reference frame)
- Systematic (bias, scale-factor) errors are correctable via calibration; random (noise) errors are not — they are instead characterized statistically and handled by the fusion filter's noise model
- Calibration quality directly bounds the achievable accuracy of any downstream state estimation or perception pipeline, regardless of how sophisticated the fusion algorithm is

---

### 1. Intrinsic vs. Extrinsic Calibration

#### 1.1 Intrinsic Calibration

Determines parameters internal to a single sensor that map its raw output to physical units.

- **Camera Intrinsics:** Focal length, principal point, and lens distortion coefficients (see Section 3).
- **IMU Intrinsics:** Accelerometer/gyroscope bias, scale factor, and non-orthogonality (misalignment between the three physical sensing axes and the assumed orthogonal sensor frame).
- **Encoder Intrinsics:** Counts-per-revolution scale factor, and for magnetic encoders, correction of non-sinusoidal error in the raw sine/cosine outputs.

#### 1.2 Extrinsic Calibration

Determines the rigid-body transform (rotation and translation) between two coordinate frames — typically between two sensors, or between a sensor and the robot body frame.

- **Camera-to-Camera (Stereo) Extrinsics:** Relative pose between two camera sensors, required for triangulation-based depth.
- **Camera-to-IMU Extrinsics:** Relative pose and time offset between camera and IMU, required for Visual-Inertial Odometry.
- **LIDAR-to-Camera Extrinsics:** Relative pose enabling projection of LIDAR points into the camera image plane, required for early-fusion perception pipelines.
- **Sensor-to-Body Extrinsics:** Transform from a sensor's frame to the robot's defined body/base frame, required to express any sensor measurement in the robot's own control-relevant coordinate system.

---

### 2. IMU Calibration

#### 2.1 Accelerometer Calibration

- **Bias:** Static sensor output when true acceleration is zero (ideally); nonzero due to manufacturing imperfections.
- **Scale Factor Error:** Deviation of the sensor's actual sensitivity (output per unit input) from its nominal specification.
- **Six-Position Static Calibration:** A standard procedure placing the accelerometer in six orientations aligned with gravity (each axis pointing up and down in turn), using the known $\pm 1g$ reference in each position to solve for bias and scale factor via least-squares fitting.

The corrected measurement model is typically:

$$a_{true} = S^{-1}(a_{raw} - b_a)$$

where $S$ is the scale-factor (and cross-axis misalignment) matrix and $b_a$ is the bias vector.

#### 2.2 Gyroscope Calibration

- **Static Bias (Zero-Rate Offset):** Measured by averaging gyroscope output while the sensor is stationary; must be re-estimated periodically since bias drifts with temperature and over time ("bias instability").
- **Scale Factor Calibration:** Typically performed on a calibrated rate table (known constant angular velocity reference) comparing commanded vs. measured rotation rate.
- **Temperature Compensation:** MEMS gyroscope bias and scale factor are significantly temperature-dependent; higher-grade IMUs include onboard temperature sensors and factory-derived compensation tables applied in firmware.

#### 2.3 Allan Variance Characterization

Rather than correcting systematic error, Allan Variance analysis characterizes an IMU's *random* noise processes as a function of averaging time $\tau$, decomposing total noise into distinct components (angle/velocity random walk, bias instability, rate random walk) visible as characteristic slopes on a log-log Allan deviation plot. This characterization feeds directly into the process-noise covariance matrices used by EKF/UKF fusion filters — it does not remove error, but ensures the filter's assumed noise model matches the sensor's actual statistical behavior.

**Example**

An IMU exhibits a gyroscope bias of 0.05 °/s at 25°C, measured via 60 seconds of stationary averaging before each operating session (in-field bias recalibration). Because bias drifts with temperature, a purely factory-calibrated bias value would introduce systematic orientation drift once the sensor's operating temperature diverges from the factory calibration temperature — this is why many production systems re-estimate gyroscope bias at every power-up rather than relying solely on a stored factory calibration value.

---

### 3. Camera Calibration

#### 3.1 Intrinsic Calibration (Zhang's Method)

The standard procedure: capture multiple (typically 15-30) images of a planar calibration pattern (checkerboard, or ChArUco/AprilTag-based patterns for improved detection robustness) at varying poses and distances. Corner/marker detections across all views are used to jointly solve for the intrinsic matrix $\mathbf{K}$, radial/tangential distortion coefficients, and each view's extrinsic pose relative to the pattern, via nonlinear least-squares minimization of reprojection error.

$$\text{Reprojection Error} = \sum_{i} \left\| \mathbf{p}_i^{observed} - \pi(\mathbf{K}, \mathbf{R}, \mathbf{t}, \mathbf{P}_i) \right\|^2$$

where $\pi(\cdot)$ is the projection function mapping a known 3D pattern point $\mathbf{P}_i$ to its predicted image location given the current parameter estimate, and the sum is minimized jointly over all views and all corner correspondences.

#### 3.2 Calibration Pattern Selection

- **Checkerboard:** Classical, widely supported, but ambiguous at partial occlusion (corner ordering can be misdetected if part of the board is out of frame).
- **ChArUco Boards:** Combine a checkerboard grid with embedded ArUco markers at each square, enabling robust partial-view detection and unambiguous corner identification even when part of the board is occluded — generally preferred over plain checkerboards in modern calibration toolchains.
- **Circle Grids:** Alternative pattern type sometimes preferred for sub-pixel centroid accuracy, though more sensitive to blur/defocus than corner-based patterns.

#### 3.3 Extrinsic (Stereo) Calibration

Extends single-camera intrinsic calibration by simultaneously calibrating two (or more) cameras viewing the same calibration pattern, jointly solving for each camera's intrinsics plus the rigid-body transform between them. The resulting extrinsic transform enables stereo rectification (warping both images so corresponding points share a scanline) as a prerequisite for disparity-based depth computation.

#### 3.4 Hand-Eye Calibration

Determines the fixed transform between a camera (or other sensor) mounted on a robot end-effector ("eye") and the end-effector's own coordinate frame ("hand"), by moving the robot through a series of known poses while observing a fixed calibration pattern and solving the resulting $\mathbf{AX} = \mathbf{XB}$ formulation (where $\mathbf{A}$ is the known relative robot motion, $\mathbf{B}$ is the observed relative pattern motion, and $\mathbf{X}$ is the unknown hand-eye transform). Essential for any vision-guided manipulation task where the camera's observations must be converted into robot end-effector or base-frame commands.

---

### 4. Multi-Sensor Extrinsic Calibration

#### 4.1 LIDAR-Camera Calibration

Determines the rigid transform between a LIDAR and camera so that 3D LIDAR points can be accurately projected into the 2D camera image. Common approaches:

- **Target-Based:** Uses a planar checkerboard or specially designed 3D target visible to both sensors; the target's plane/edges are detected independently in LIDAR point cloud and camera image, and the transform is solved to minimize geometric inconsistency between the two detections.
- **Targetless / Motion-Based:** Estimates the extrinsic transform by aligning each sensor's independently estimated ego-motion trajectory (e.g., LIDAR odometry vs. visual odometry) over a calibration drive/motion sequence, avoiding the need for a physical calibration target but generally requiring a longer, more varied motion sequence for well-conditioned estimation.

#### 4.2 Multi-IMU / IMU-to-Body Calibration

For systems with multiple IMUs or an IMU not co-located with the robot's control reference point, extrinsic calibration determines the fixed rotation (and lever-arm translation, if the IMU is offset from the center of rotation) relating the IMU frame to the robot body frame — critical because angular velocity measured at an offset location includes an additional centripetal/tangential acceleration term not present at the true center of rotation.

#### 4.3 Time Synchronization (Temporal Calibration)

Distinct from spatial (extrinsic) calibration, temporal calibration estimates the fixed time offset between sensors with independent clocks or processing latencies (e.g., camera exposure timestamp vs. IMU sample timestamp). Even sub-10-millisecond timing errors can introduce significant pose estimation error during fast motion, making temporal calibration a standard companion step to spatial extrinsic calibration in tightly-coupled fusion systems (e.g., joint spatiotemporal calibration in VIO toolchains such as Kalibr).

**Key Points**

- Spatial (extrinsic) and temporal calibration are both required for tightly-coupled multi-sensor fusion; solving only one while neglecting the other leaves a systematic error source uncorrected
- Targetless calibration approaches trade calibration-target logistics for a requirement of sufficiently excited (varied) motion during the calibration sequence
- Hand-eye calibration is specifically required whenever a sensor's observations must be converted into robot actuator commands, distinguishing it from purely sensor-to-sensor extrinsic calibration

---

### 5. Calibration Verification and Maintenance

- **Reprojection Error Monitoring:** After calibration, residual reprojection error (Section 3.1) serves as the standard quantitative quality metric; a well-calibrated camera typically achieves sub-pixel mean reprojection error.
- **Periodic Recalibration:** Mechanical shock, thermal cycling, and vibration can shift camera/sensor mounting over a robot's operational lifetime, degrading previously valid calibration; production systems often include online recalibration checks or scheduled recalibration procedures.
- **Online/Self-Calibration:** Some modern fusion frameworks (particularly in VIO/SLAM) include the extrinsic and/or temporal calibration parameters as additional variables to be refined online within the state estimator itself, allowing slow calibration drift to be tracked without a dedicated offline recalibration procedure. [Inference: online self-calibration convergence and stability is sensitive to the richness of motion excitation during operation]

---

### 6. Calibration Workflow Diagram

```mermaid
flowchart TD
    A[Raw Sensor Data] --> B{Calibration Type}
    B -->|Intrinsic| C[Single-Sensor Parameter Estimation]
    B -->|Extrinsic| D[Multi-Sensor Relative Pose Estimation]
    B -->|Temporal| E[Time Offset Estimation]
    C --> F[Camera: K matrix, Distortion]
    C --> G[IMU: Bias, Scale Factor]
    D --> H[Stereo / LIDAR-Camera / Hand-Eye Transform]
    E --> I[Sensor Clock Offset]
    F --> J[Calibrated Sensor Models]
    G --> J
    H --> J
    I --> J
    J --> K[Sensor Fusion Pipeline]
    K --> L[Periodic Reprojection Error Check]
    L -->|Degraded| M[Recalibration Trigger]
    M --> B
```

---

### 7. Hand-Eye Calibration Geometry (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<title>Hand-Eye Calibration AX=XB Formulation (svg_diagram)</title>
<rect x="10" y="10" width="680" height="300" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="35" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Hand-Eye Calibration: AX = XB (svg_diagram)</text>
<rect x="60" y="80" width="110" height="50" rx="6" fill="#dceefb" stroke="#1f6f9f" stroke-width="2" />
<text x="115" y="110" font-size="12" text-anchor="middle" font-family="sans-serif">Robot Pose 1</text>
<rect x="60" y="200" width="110" height="50" rx="6" fill="#dceefb" stroke="#1f6f9f" stroke-width="2" />
<text x="115" y="230" font-size="12" text-anchor="middle" font-family="sans-serif">Robot Pose 2</text>
<line x1="115" y1="130" x2="115" y2="200" stroke="#1f6f9f" stroke-width="2" marker-end="url(#arrowC)" />
<text x="70" y="170" font-size="12" font-family="sans-serif">A (known)</text>
<rect x="520" y="80" width="110" height="50" rx="6" fill="#fde8e8" stroke="#d9534f" stroke-width="2" />
<text x="575" y="110" font-size="12" text-anchor="middle" font-family="sans-serif">Camera Pose 1</text>
<rect x="520" y="200" width="110" height="50" rx="6" fill="#fde8e8" stroke="#d9534f" stroke-width="2" />
<text x="575" y="230" font-size="12" text-anchor="middle" font-family="sans-serif">Camera Pose 2</text>
<line x1="575" y1="130" x2="575" y2="200" stroke="#d9534f" stroke-width="2" marker-end="url(#arrowC)" />
<text x="600" y="170" font-size="12" font-family="sans-serif">B (observed)</text>
<line x1="170" y1="105" x2="520" y2="105" stroke="#666666" stroke-width="2" stroke-dasharray="4,3" marker-end="url(#arrowC)" />
<text x="345" y="95" font-size="12" text-anchor="middle" font-family="sans-serif">X (unknown, solved for)</text>
<line x1="170" y1="225" x2="520" y2="225" stroke="#666666" stroke-width="2" stroke-dasharray="4,3" marker-end="url(#arrowC)" />
<text x="345" y="250" font-size="12" text-anchor="middle" font-family="sans-serif">X (same transform)</text>
</svg>

---

### 8. Comparative Summary

| Calibration Type | What It Determines | Typical Method | Failure Consequence if Skipped |
| --- | --- | --- | --- |
| Camera intrinsic | Focal length, distortion, principal point | Zhang's method, ChArUco pattern | Geometric distortion in all downstream vision |
| IMU intrinsic | Bias, scale factor, misalignment | Six-position static test, rate table | Unbounded orientation/velocity drift |
| Stereo extrinsic | Camera-to-camera pose | Joint multi-view pattern calibration | Incorrect stereo depth (Z = f·b/d) |
| LIDAR-camera extrinsic | Sensor-to-sensor pose | Target-based or motion-based alignment | Misprojected points, bad early fusion |
| Hand-eye | Sensor-to-end-effector transform | AX=XB solve over robot motion sequence | Incorrect vision-guided manipulation commands |
| Temporal | Inter-sensor time offset | Joint spatiotemporal optimization (e.g., Kalibr) | Pose error during fast motion |

**Conclusion**

Calibration is the foundational step that determines whether any downstream sensor fusion or perception algorithm can achieve its theoretical accuracy: intrinsic calibration corrects each sensor's internal systematic errors, extrinsic calibration establishes the spatial relationships required to combine measurements across sensors, and temporal calibration ensures those measurements are correctly aligned in time. Because fusion algorithms are only as accurate as the sensor models they assume, rigorous initial calibration together with periodic verification and recalibration is a prerequisite — not an optional refinement — for reliable multi-sensor robotic systems.

**Related Topics**

- Zhang's camera calibration method and reprojection error minimization
- Allan Variance analysis for IMU noise and bias characterization
- Hand-eye calibration (AX=XB) solvers for vision-guided manipulation
- LIDAR-camera extrinsic calibration: target-based vs. targetless methods
- Joint spatiotemporal calibration frameworks (e.g., Kalibr) for VIO systems
- Online/self-calibration within EKF and factor-graph state estimators
- ChArUco and AprilTag-based calibration pattern design
- Thermal compensation and in-field recalibration strategies for MEMS IMUs
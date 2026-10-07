## Sensor Noise, Calibration, and Validation

### Overview

Sensor noise, calibration, and validation form the foundation of trustworthy state estimation in robotic systems: every downstream perception, control, and planning decision depends on sensor data whose accuracy is bounded by how well noise is characterized and how correctly the sensor is calibrated. From a Verification & Validation (V&V) standpoint, a sensor cannot be treated as a trusted "ground truth" input by default — its noise characteristics and calibration must themselves be empirically established and periodically re-verified, since an uncalibrated or improperly modeled sensor can silently corrupt every downstream computation that depends on it.

### Sensor Noise Fundamentals

**Noise** is random variation in a sensor's output around the true underlying value, typically modeled statistically rather than deterministically.

**Common Noise Models**

- **Gaussian (white) noise**: the most commonly assumed noise model, characterized by a mean (typically zero after bias removal) and standard deviation $\sigma$, appropriate for many electronic sensors under nominal conditions.
- **Bias**: a systematic, non-random offset from the true value (e.g., a gyroscope reading a small non-zero angular velocity while stationary).
- **Drift**: a bias that changes slowly over time, often temperature- or aging-dependent (e.g., IMU gyroscope bias drift).
- **Quantization noise**: error introduced by a sensor's finite resolution (e.g., an encoder's discrete count resolution imposing a lower bound on position measurement precision).
- **Non-Gaussian and heavy-tailed noise**: some sensors (e.g., LiDAR under certain reflectivity or weather conditions, vision systems under motion blur) exhibit outlier-prone noise poorly approximated by a simple Gaussian model.

$$z = x_{true} + b + w, \quad w \sim \mathcal{N}(0, \sigma^2)$$

Where $z$ is the sensor measurement, $x_{true}$ is the true value, $b$ is bias, and $w$ is zero-mean Gaussian noise with variance $\sigma^2$ — this simple additive model underlies many Kalman-filter-based estimation approaches, though it is an approximation that does not capture non-Gaussian or state-dependent noise behavior.

### Calibration: Intrinsic and Extrinsic

**Intrinsic calibration** determines a sensor's internal parameters that map raw sensor output to physically meaningful units — e.g., a camera's focal length, principal point, and lens distortion coefficients; an IMU's scale factor and axis misalignment; an encoder's counts-per-revolution mapping.

**Extrinsic calibration** determines a sensor's position and orientation (pose) relative to the robot's reference frame or relative to other sensors — e.g., the transform between a LiDAR and a camera mounted on the same robot, essential for correctly fusing data from both into a common reference frame.

```mermaid
flowchart TD
    RAW["Raw Sensor Output"] --> INTRINSIC["Intrinsic Calibration - Internal Parameters"]
    INTRINSIC --> PHYSICAL["Physically Meaningful Measurement - e.g. Undistorted Pixel Coordinates"]
    PHYSICAL --> EXTRINSIC["Extrinsic Calibration - Sensor Pose Relative to Robot/Other Sensors"]
    EXTRINSIC --> FUSED["Common Reference Frame - Ready for Sensor Fusion"]
```

**Key Points**

- Extrinsic miscalibration between two sensors intended for fusion (e.g., camera-LiDAR) can produce fused data that appears numerically plausible while being spatially incorrect — a particularly dangerous failure mode because it may not trigger any obvious error, only a silent degradation in downstream accuracy.
- Calibration parameters are not permanently fixed: mechanical shock, thermal cycling, and normal wear can shift a sensor's mounting or internal parameters over time, meaning calibration validity has a practical shelf life that must be periodically re-verified rather than assumed indefinitely.

### Common Calibration Procedures

- **Camera intrinsic calibration**: typically performed using a known calibration target (checkerboard or ChArUco pattern) imaged from multiple angles, solving for focal length, principal point, and distortion coefficients.
- **IMU calibration**: characterizing bias, scale factor, and axis misalignment, often via controlled static and rotational reference tests; long-term bias stability is frequently characterized using Allan variance analysis.
- **Camera-LiDAR / camera-camera extrinsic calibration**: typically performed by observing a common calibration target or set of correspondences visible to both sensors and solving for the relative transform.
- **Wheel odometry calibration**: characterizing effective wheel radius and wheelbase against a known-distance/known-rotation reference to correct for systematic odometry drift.

### Sensor Validation: Beyond Calibration

Calibration establishes the correct mapping from raw output to physical units; **validation** separately establishes whether the sensor's actual performance (accuracy, noise characteristics, failure behavior) meets the requirements of its intended use, and confirms this on an ongoing basis rather than as a one-time check.

**Validation Activities**

- **Ground-truth comparison**: comparing sensor output against an independent, higher-accuracy reference (e.g., motion capture, surveyed landmarks, a calibrated reference sensor) to empirically quantify accuracy and noise characteristics rather than relying on datasheet specifications alone.
- **Cross-sensor consistency checking**: comparing redundant or complementary sensors' outputs against each other (e.g., wheel odometry vs. visual odometry) to detect divergence indicating a fault in one or the other.
- **Environmental condition sweep testing**: characterizing sensor performance across the range of environmental conditions expected in operation (lighting, temperature, humidity, vibration) rather than only under benign lab conditions.
- **Degradation and failure-mode characterization**: deliberately testing sensor behavior under known stress conditions (e.g., LiDAR under fog/dust, camera under direct sunlight or low light) to characterize graceful-degradation versus abrupt-failure behavior.

### Model-Based Fault Detection Using Redundancy

Where multiple sensors provide overlapping or complementary information, a **residual** between an expected value (from one sensor or a model) and an actual measurement (from another) can indicate a fault:

$$r(t) = z_{sensor\,A}(t) - \hat{z}_{predicted\,from\,B}(t)$$

A persistently large residual $r(t)$ may indicate that one of the two sensors has drifted out of calibration, is producing anomalous readings, or has failed — forming the basis of many onboard sensor health-monitoring systems.

[Inference] Systems relying on a single sensor modality for a safety-relevant measurement (with no independent cross-check) cannot detect a slow calibration drift or a subtle sensor fault through this residual-based approach, since there is no second, independent source to compare against — this is a common argument for sensor redundancy in safety-critical robotic applications.

### V&V Considerations Summary

| Activity | Purpose | Key Risk If Skipped |
| --- | --- | --- |
| Intrinsic calibration verification | Confirms raw-to-physical-unit mapping is correct | Systematic measurement bias propagates through all downstream processing |
| Extrinsic calibration verification | Confirms multi-sensor spatial alignment | Silent, spatially-incorrect fused data with no obvious error signature |
| Ground-truth comparison | Establishes actual (not datasheet-assumed) noise/accuracy | Overconfident state estimation based on unverified noise assumptions |
| Environmental sweep testing | Characterizes performance across operational conditions | Undetected performance degradation outside narrow lab test conditions |
| Recalibration scheduling | Accounts for drift over time/usage | Undetected calibration drift accumulating silently over the system's service life |
| Cross-sensor residual monitoring | Detects faults via redundancy | Single-point-of-failure sensor fault goes undetected |

[Unverified] Recommended recalibration intervals and drift tolerances are highly sensor- and application-specific, and should be derived from the specific sensor's datasheet, empirical drift characterization, and the accuracy requirements of the downstream application rather than assumed generically.

**Next Steps**

- Camera Intrinsic and Extrinsic Calibration Procedures (Checkerboard/ChArUco)
- Allan Variance Analysis for IMU Noise Characterization
- Sensor Fusion and Residual-Based Fault Detection
- Ground-Truth Reference Systems for Sensor Validation (Motion Capture, Survey)
- Environmental Robustness Testing for Perception Sensors
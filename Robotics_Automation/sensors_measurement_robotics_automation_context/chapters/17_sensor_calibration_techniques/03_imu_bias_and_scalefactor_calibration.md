## IMU Bias and Scale-Factor Calibration


### Overview

IMU bias and scale-factor calibration characterizes and corrects the systematic errors inherent to accelerometer and gyroscope measurements — fixed offsets (bias) and proportional gain errors (scale factor) that, left uncorrected, integrate into rapidly growing position and orientation errors in any inertial dead-reckoning or sensor-fusion application. Because IMU measurements are typically integrated (once for velocity/orientation, twice for position), even small uncorrected biases produce error that grows with time, making careful bias and scale-factor calibration a foundational step for any application relying on IMU data for state estimation — from simple attitude estimation to full visual-inertial odometry and INS/GNSS integration.

### The IMU Error Model

A standard first-order error model for a single accelerometer or gyroscope axis relates the true physical quantity to the raw sensor output:

$$\text{output} = (1 + S) \cdot \text{true value} + b + n$$

**Terminology**

- $S$ — **scale-factor error**, a proportional (multiplicative) error in the sensor's sensitivity, often expressed as a percentage or in parts-per-million (ppm).
- $b$ — **bias** (or offset), an additive error present even when the true input is zero.
- $n$ — random noise, not correctable by calibration in the same sense as bias/scale factor, since it is not a fixed, repeatable quantity (though its statistical characteristics, such as via Allan variance, are important for filter tuning).

**Key Points**

- For a 3-axis sensor, the full error model also typically includes **cross-axis sensitivity** (misalignment) terms — off-diagonal elements capturing how motion/rotation along one axis leaks into the measured output of another axis due to imperfect sensor-axis orthogonality — extending the simple per-axis model above into a full 3×3 matrix (scale factor plus misalignment) plus a 3-element bias vector.
- **Bias instability** (sometimes called bias drift) refers to the fact that bias is not perfectly constant even after calibration — it wanders slowly over time due to temperature changes and inherent sensor noise processes, meaning a single calibration performed once is not permanently valid; this is why many fusion architectures (e.g., INS/GNSS, VIO) estimate bias online as part of the running state rather than relying solely on a one-time factory or pre-mission calibration. [Inference: exact bias instability magnitude and timescale is sensor-grade- and unit-specific.]

### Accelerometer Calibration: The Six-Position Static Test

**Key Points**

- A widely used, low-cost accelerometer calibration procedure places the IMU in six distinct static orientations, each aligning one sensor axis (positive or negative) with the local gravity vector — in each orientation, that axis should ideally read exactly $\pm g$ (standard gravity, ≈9.81 m/s²) while the other two axes should read zero, providing six equations that can be used to jointly solve for the 3-axis bias vector and diagonal scale-factor terms (and, with additional analysis of the residuals across positions, cross-axis misalignment).
- This procedure exploits gravity as a known, precise, and universally available reference — a key practical advantage, since it requires no specialized calibration equipment beyond a way to hold the IMU steady in the required orientations (e.g., a calibration fixture or precision mounting surface).
- **Key limitation**: because each orientation is static, this procedure calibrates the accelerometer's response to a known DC (zero-frequency) input only — it does not characterize dynamic response errors (e.g., scale-factor or nonlinearity effects that might only manifest at higher accelerations than gravity alone), which is a recognized limitation of the six-position method relative to more elaborate calibration using a precision motion/vibration platform. [Inference: significance of this limitation depends on the required accuracy and the sensor's actual dynamic-range nonlinearity characteristics.]

```mermaid
flowchart TD
    A[Position 1: +X axis up] --> G[Collect Static Accelerometer Readings]
    B[Position 2: -X axis up] --> G
    C[Position 3: +Y axis up] --> G
    D[Position 4: -Y axis up] --> G
    E[Position 5: +Z axis up] --> G
    F[Position 6: -Z axis up] --> G
    G --> H[Least-Squares Solve for Bias and Scale Factor per Axis]
    H --> I[Calibrated Accelerometer Model]
```

### Gyroscope Calibration

**Key Points**

- **Static bias estimation**: The simplest gyroscope calibration step is averaging raw gyroscope readings over a sufficiently long period while the IMU is held perfectly stationary — since a stationary gyroscope should read exactly zero angular rate on all axes, any non-zero average reading directly estimates the static bias, which can then be subtracted from subsequent measurements.
- **Rate-table calibration**: A more rigorous procedure uses a precision rotational rate table (a device capable of rotating the IMU at precisely known, controlled angular rates) to calibrate scale factor by comparing the gyroscope's measured rate against the table's precisely known commanded rate across a range of rates — this addresses the six-position accelerometer method's analogous limitation, since it directly characterizes dynamic (non-zero-rate) scale-factor behavior rather than relying solely on a static zero-rate bias measurement. [Unverified: specific rate-table calibration procedures and achievable accuracy vary by equipment and are typically restricted to lab/manufacturing settings rather than field-deployable procedures.]
- **Temperature dependence**: Gyroscope (and accelerometer) bias and scale factor commonly vary with temperature — precision applications sometimes perform calibration across a range of operating temperatures to characterize and compensate for this dependence (temperature-compensated calibration), a more elaborate procedure generally reserved for higher-precision applications where temperature-induced error would otherwise be significant relative to the required accuracy. [Inference: necessity of temperature compensation is application- and sensor-grade-dependent.]

### Practical Example: Six-Position Accelerometer Calibration (Python, conceptual)

```python
import numpy as np

def calibrate_accelerometer(measurements, g=9.81):
    """
    measurements: dict mapping axis label to measured [ax, ay, az] in that
                   static orientation, e.g.:
                   {'+x': [...], '-x': [...], '+y': [...], '-y': [...],
                    '+z': [...], '-z': [...]}
    Each value should be the mean of many samples collected while static
    in that orientation.
    returns: bias (3-vector), scale_factor (3-vector, diagonal only)
    """
    bias = np.zeros(3)
    scale_factor = np.zeros(3)

    for axis_idx, (pos_key, neg_key) in enumerate([('+x', '-x'), ('+y', '-y'), ('+z', '-z')]):
        reading_pos = measurements[pos_key][axis_idx]
        reading_neg = measurements[neg_key][axis_idx]

        # Bias: average of the two opposite-orientation readings on this axis
        bias[axis_idx] = (reading_pos + reading_neg) / 2.0

        # Scale factor: deviation of the half-difference from expected +/- g
        half_diff = (reading_pos - reading_neg) / 2.0
        scale_factor[axis_idx] = (half_diff / g) - 1.0

    return bias, scale_factor
```

**Key Points**

- This simplified per-axis calculation assumes negligible cross-axis misalignment and processes each axis independently for clarity; a more complete implementation would jointly solve for the full 3×3 scale-factor-plus-misalignment matrix and 3-element bias vector via a single least-squares fit across all six (or more) collected orientations simultaneously, better capturing cross-axis coupling effects.
- Achieving accurate results with this method depends critically on precise, stable static positioning during data collection (any residual motion/vibration during the "static" measurement period corrupts the average) and on knowing the precise local value of $g$ (which varies slightly with latitude and altitude, though this variation is generally negligible for typical robotics/consumer IMU accuracy requirements). [Inference: significance of local gravity variation is application-precision-dependent.]

### Allan Variance Analysis

**Key Points**

- **Allan variance** is a statistical technique for characterizing an IMU's noise processes (distinguishing, for example, angle/velocity random walk from bias instability and rate random walk) by analyzing how the variance of averaged sensor output changes as a function of averaging time — plotted on a log-log scale, the resulting Allan deviation curve's characteristic slopes and features identify the dominant noise process at different timescales.
- This analysis, while not itself a bias/scale-factor calibration in the same sense as the static/rate-table procedures above, directly informs the process noise parameters ($Q$) used in Kalman-filter-based sensor fusion (INS/GNSS, VIO) — providing empirically grounded noise characterization rather than arbitrary or purely heuristic tuning of filter noise parameters. [Inference: the degree to which Allan-variance-derived parameters improve over heuristic tuning is implementation- and application-dependent.]
- Allan variance analysis typically requires collecting a long (often many hours) static dataset from the IMU under controlled, stable conditions — a data-collection requirement distinct from and generally more time-consuming than the bias/scale-factor calibration procedures described above. [Unverified: specific recommended data-collection duration varies by sensor grade and the noise-process timescales of interest; consult the relevant Allan variance standard/methodology reference (e.g., IEEE-STD-952) for current guidance.]

### Online Bias Estimation vs. Offline Calibration

**Key Points**

- Because bias instability means a fixed, once-calibrated bias value gradually becomes inaccurate over time, most production inertial-fusion systems (INS/GNSS, VIO) estimate IMU bias **online**, as part of the running Kalman filter or factor-graph state — treating the offline six-position/rate-table calibration as establishing good *initial* bias/scale-factor estimates and correcting the sensor model's gross/large-scale errors, while the online estimator continuously refines bias against absolute or drift-correcting reference measurements (GNSS, visual observations) during actual operation.
- Scale-factor errors are generally more stable over time than bias for most MEMS IMUs (i.e., scale factor drifts less than bias does), which is part of why many fusion architectures explicitly estimate bias online but treat scale factor as a fixed, offline-calibrated constant — though some higher-fidelity fusion formulations do estimate scale factor online as well, particularly for lower-grade or less stable sensors. [Inference: relative stability of bias vs. scale factor, and the resulting choice of what to estimate online, is sensor-grade- and application-specific.]

### Related Topics

- The Kalman Filter and Error-State Formulations for IMU Fusion
- Visual-Inertial Odometry and Online IMU Bias Estimation
- INS and GNSS Integration
- Allan Variance and IMU Noise Characterization Standards
- Extrinsic Multi-Sensor Calibration (Camera-IMU Time and Spatial Alignment)
- Strapdown Inertial Navigation and Mechanization Equations
- Temperature Compensation Techniques for MEMS Sensors
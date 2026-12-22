## Sensor Calibration Workflows and Tooling


### Scope and Purpose

**Sensor calibration** is the process of estimating the parameters that relate a sensor's raw output to physical reality and to other sensors. Without it, even a perfectly timestamped and well-driven sensor produces data that is biased, distorted, or expressed in the wrong frame. In robotics and automation, calibration is not a one-time lab activity. It is a **software workflow** with inputs (data collection protocols), processing (optimization), outputs (versioned parameter files), validation (quality gates), and lifecycle management (drift detection and recalibration).

This reference covers:

1. Calibration taxonomy: intrinsic, extrinsic, temporal, and sensor-specific models.
2. The mathematical foundations shared by most calibration problems.
3. Workflows and tooling for camera, IMU, LiDAR, camera-LiDAR, camera-IMU, encoder and kinematic, force/torque, GNSS and wheel odometry calibration.
4. Data collection protocols and excitation requirements.
5. Parameter storage, versioning, and distribution.
6. Quality metrics, validation, and acceptance gates.
7. Automation, online calibration, and drift monitoring.
8. Common failure modes and pitfalls.

> Tool names, command-line options, file formats, and default behaviors change between releases. Treat the commands below as representative patterns and confirm them against the documentation of the installed version.

---

### Calibration Taxonomy

| Category | What is estimated | Typical parameters | Frequency of redoing |
| --- | --- | --- | --- |
| **Intrinsic** | Internal properties of a single sensor | Camera focal length, principal point, distortion; IMU scale, misalignment, bias; LiDAR beam angles and offsets | Per unit, after lens or hardware changes |
| **Extrinsic** | Rigid-body transform between two sensors or between a sensor and the robot body | Rotation $\mathbf{R}$ and translation $\mathbf{t}$ (6 degrees of freedom) | After mounting changes, impacts, or periodically |
| **Temporal** | Time offset (and sometimes skew) between sensor clocks | $t_d$, clock skew | After pipeline or firmware changes |
| **Kinematic** | Robot geometry and joint-level parameters | Link lengths, joint zero offsets, wheel radius, track width | After assembly, repair, or wear |
| **Dynamic / load** | Mass properties and bias of attached loads | Tool mass, center of mass, F/T bias | When the tool or payload changes |
| **Radiometric** | Intensity and color response | Vignetting, white balance, color correction matrices, LiDAR intensity | Per lighting or application requirement |
| **Hand-eye** | Transform between a camera and a robot end effector or base | $\mathbf{X}$ in $\mathbf{AX}=\mathbf{XB}$ | After camera remount or robot recalibration |

```mermaid
flowchart TD
    A["Calibration need"] --> B{"Single sensor or multiple?"}
    B -- "Single" --> C["Intrinsic calibration"]
    B -- "Multiple" --> D["Extrinsic + temporal calibration"]
    C --> E["Camera: K, distortion"]
    C --> F["IMU: bias, scale, noise"]
    C --> G["LiDAR: beam model"]
    D --> H["Camera-IMU"]
    D --> I["Camera-LiDAR"]
    D --> J["LiDAR-IMU"]
    D --> K["Sensor-to-robot / hand-eye"]
    E --> L["Validate and store"]
    F --> L
    G --> L
    H --> L
    I --> L
    J --> L
    K --> L
```

**Dependency order.** Intrinsics should be calibrated before extrinsics (extrinsic estimation assumes corrected measurements), and extrinsics before any estimator that fuses the sensors. Temporal offsets are usually estimated jointly with extrinsics because the two are coupled.

---

### Calibration Pipeline Architecture

A robust calibration workflow separates data capture, estimation, validation, and deployment so that each stage can be re-run and audited.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Calibration Workflow Pipeline (svg_diagram)</title>
<text x="20" y="24" font-size="15" font-weight="bold" fill="#111111">Calibration Workflow Pipeline (svg_diagram)</text>
<rect x="20" y="50" width="120" height="70" rx="6" fill="#e8f0fe" stroke="#1a73e8" />
<text x="80" y="80" text-anchor="middle" fill="#111111" font-weight="bold">Capture</text>
<text x="80" y="100" text-anchor="middle" fill="#111111">bag / log files</text>
<rect x="160" y="50" width="120" height="70" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="220" y="80" text-anchor="middle" fill="#111111" font-weight="bold">Preprocess</text>
<text x="220" y="100" text-anchor="middle" fill="#111111">detect, filter</text>
<rect x="300" y="50" width="120" height="70" rx="6" fill="#fef7e0" stroke="#f9ab00" />
<text x="360" y="80" text-anchor="middle" fill="#111111" font-weight="bold">Estimate</text>
<text x="360" y="100" text-anchor="middle" fill="#111111">optimize</text>
<rect x="440" y="50" width="120" height="70" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="500" y="80" text-anchor="middle" fill="#111111" font-weight="bold">Validate</text>
<text x="500" y="100" text-anchor="middle" fill="#111111">metrics, gates</text>
<rect x="580" y="50" width="120" height="70" rx="6" fill="#f3e8fd" stroke="#9334e6" />
<text x="640" y="80" text-anchor="middle" fill="#111111" font-weight="bold">Deploy</text>
<text x="640" y="100" text-anchor="middle" fill="#111111">version, publish</text>
<line x1="140" y1="85" x2="160" y2="85" stroke="#5f6368" stroke-width="2" />
<line x1="280" y1="85" x2="300" y2="85" stroke="#5f6368" stroke-width="2" />
<line x1="420" y1="85" x2="440" y2="85" stroke="#5f6368" stroke-width="2" />
<line x1="560" y1="85" x2="580" y2="85" stroke="#5f6368" stroke-width="2" />
<rect x="20" y="170" width="680" height="60" rx="6" fill="#eeeeee" stroke="#5f6368" />
<text x="360" y="195" text-anchor="middle" fill="#111111" font-weight="bold">Artifact store</text>
<text x="360" y="215" text-anchor="middle" fill="#111111">raw data, config, tool version, result, report, hardware serials</text>
<rect x="20" y="250" width="680" height="50" rx="6" fill="#ffffff" stroke="#5f6368" stroke-dasharray="6,4" />
<text x="360" y="280" text-anchor="middle" fill="#111111">Monitoring: reprojection drift, residual trends, scheduled recalibration triggers</text>
<line x1="80" y1="120" x2="80" y2="170" stroke="#5f6368" stroke-dasharray="4,3" />
<line x1="360" y1="120" x2="360" y2="170" stroke="#5f6368" stroke-dasharray="4,3" />
<line x1="640" y1="120" x2="640" y2="170" stroke="#5f6368" stroke-dasharray="4,3" />
</svg>

**Design principles**

- **Reproducibility.** Store the raw calibration dataset, the tool version, the configuration, and the random seed alongside the result, so any calibration can be regenerated or audited.
- **Separation of concerns.** The capture step produces data only. The estimation step is a pure function of data and configuration. Deployment is a separate, gated step.
- **Idempotent, scriptable runs.** Calibration should run headless in CI or on the robot, not depend on a GUI session.
- **Explicit uncertainty.** Output parameters with covariances or confidence intervals, not only point estimates.

---

### Mathematical Foundations

#### Rigid-Body Transforms

An extrinsic calibration is a transform $\mathbf{T}_{B}^{A}\in SE(3)$ mapping points from frame $B$ to frame $A$:

$$\mathbf{T}_B^A = \begin{bmatrix}\mathbf{R} & \mathbf{t}\\ \mathbf{0}^\top & 1\end{bmatrix},\qquad \mathbf{p}^A = \mathbf{R}\,\mathbf{p}^B + \mathbf{t}$$

with $\mathbf{R}\in SO(3)$ (a rotation matrix with $\mathbf{R}^\top\mathbf{R}=\mathbf{I}$, $\det\mathbf{R}=1$). The inverse is:

$$\left(\mathbf{T}_B^A\right)^{-1} = \mathbf{T}_A^B = \begin{bmatrix}\mathbf{R}^\top & -\mathbf{R}^\top\mathbf{t}\\ \mathbf{0}^\top & 1\end{bmatrix}$$

Always document the **direction convention** (does the transform map $B\to A$ or $A\to B$?) with the parameter file, because the reverse convention is a frequent source of silent errors.

#### Nonlinear Least Squares

Almost all calibration is posed as minimizing the sum of squared, covariance-weighted residuals over parameters $\boldsymbol{\theta}$:

$$\hat{\boldsymbol{\theta}} = \arg\min_{\boldsymbol{\theta}}\ \sum_{i}\ \rho\!\left(\mathbf{r}_i(\boldsymbol{\theta})^\top\,\boldsymbol{\Sigma}_i^{-1}\,\mathbf{r}_i(\boldsymbol{\theta})\right)$$

where $\mathbf{r}_i$ is the $i$-th residual (for example a pixel reprojection error), $\boldsymbol{\Sigma}_i$ its noise covariance, and $\rho$ a robust loss (Huber, Cauchy) that limits the influence of outliers. Solvers (Levenberg-Marquardt, Gauss-Newton, Ceres, g2o, GTSAM, SciPy `least_squares`) iterate linearized updates:

$$\left(\mathbf{J}^\top\boldsymbol{\Sigma}^{-1}\mathbf{J} + \lambda\,\mathbf{I}\right)\delta\boldsymbol{\theta} = -\mathbf{J}^\top\boldsymbol{\Sigma}^{-1}\mathbf{r}$$

#### Parameter Uncertainty

At convergence, the approximate parameter covariance is:

$$\boldsymbol{\Sigma}_{\boldsymbol{\theta}} \approx \left(\mathbf{J}^\top\boldsymbol{\Sigma}^{-1}\mathbf{J}\right)^{-1}$$

Large variances (or a poorly conditioned $\mathbf{J}^\top\mathbf{J}$) indicate **insufficient excitation**: the data did not constrain some parameter combinations. Report the standard deviations and reject calibrations whose uncertainty exceeds the application requirement.

#### Observability and Excitation

A parameter is estimable only if the data contains motion or geometry that makes it observable. Typical requirements:

| Calibration | Required excitation |
| --- | --- |
| Camera intrinsics | Target views at varied distances, tilts, and image positions, filling the field of view including edges |
| Camera-IMU extrinsics | Rotation about all three axes and acceleration along all three axes |
| Camera-IMU time offset | Sufficient angular velocity excitation for correlation or batch estimation |
| LiDAR-IMU extrinsics | Non-planar motion, rotations and translations, in a structured environment |
| Camera-LiDAR | Target or edge observations at multiple poses with depth variation |
| Hand-eye | At least two robot motions with non-parallel rotation axes |
| Wheel odometry | Straight lines and rotations in place, long enough to average noise |

For example, camera-IMU calibration with a robot that only translates cannot recover the gyroscope-camera rotation, and constant-velocity straight-line motion cannot observe accelerometer bias separately from gravity direction.

---

### Camera Intrinsic Calibration

#### Pinhole and Distortion Model

A 3D point $\mathbf{P}=[X,Y,Z]^\top$ in the camera frame projects to normalized coordinates $x=X/Z$, $y=Y/Z$. With radial coefficients $k_1,k_2,k_3$ and tangential coefficients $p_1,p_2$ (the Brown-Conrady model, as used by OpenCV), and $r^2 = x^2+y^2$:

$$x_d = x(1+k_1 r^2+k_2 r^4+k_3 r^6) + 2p_1 xy + p_2(r^2+2x^2)$$



$$y_d = y(1+k_1 r^2+k_2 r^4+k_3 r^6) + p_1(r^2+2y^2) + 2p_2 xy$$

and pixels are obtained with the intrinsic matrix:

$$\begin{bmatrix}u\\v\\1\end{bmatrix} = \underbrace{\begin{bmatrix}f_x & 0 & c_x\\ 0 & f_y & c_y\\ 0 & 0 & 1\end{bmatrix}}_{\mathbf{K}}\begin{bmatrix}x_d\\y_d\\1\end{bmatrix}$$

The estimation minimizes the **reprojection error** over all target observations:

$$\min_{\mathbf{K},\mathbf{d},\{\mathbf{R}_j,\mathbf{t}_j\}} \sum_{j}\sum_{i}\left\|\mathbf{u}_{ij} - \pi\!\left(\mathbf{K},\mathbf{d},\mathbf{R}_j\mathbf{P}_i+\mathbf{t}_j\right)\right\|^2$$

Wide-angle and fisheye lenses need a different model, such as the OpenCV fisheye (equidistant polynomial) model, the Kannala-Brandt model, the Double Sphere model, or the unified camera model. Choose the model by the field of view, and validate it, because using a pinhole-radial-tangential model on a very wide lens leaves systematic residuals near the image border.

#### Calibration Targets

| Target | Characteristics |
| --- | --- |
| Checkerboard | Simple, sub-pixel corner detection, requires full board visibility |
| Asymmetric circle grid | Robust to blur, centroid-based detection |
| ChArUco board | Checkerboard with ArUco markers, works with partial visibility and gives corner identity |
| AprilGrid | Grid of AprilTags, widely used in Kalibr, robust to partial occlusion |

Target quality matters. Print on a flat, rigid substrate, measure the actual square size, and avoid glossy surfaces. A target flatness error enters directly as systematic calibration error.

#### Data Collection Protocol

1. Fix focus and aperture (and disable auto-focus and optical stabilization) before calibrating, since changing them changes the intrinsics.
2. Use the same resolution, binning, and ROI as in deployment.
3. Capture 20 to 60 distinct views that cover the center, corners, and edges of the image, with the target at various distances and with tilts up to roughly 45 degrees [Inference: counts and angles are common practice, not a strict rule].
4. Keep the target sharp and well lit, and avoid motion blur.
5. Include some frames where the target fills most of the image, since they constrain the focal length and distortion.

#### OpenCV Example

```python
import glob
import cv2
import numpy as np

pattern = (9, 6)          # inner corners (columns, rows)
square = 0.025            # square size in meters

objp = np.zeros((pattern[0] * pattern[1], 3), np.float32)
objp[:, :2] = np.mgrid[0:pattern[0], 0:pattern[1]].T.reshape(-1, 2) * square

obj_points, img_points = [], []
criteria = (cv2.TERM_CRITERIA_EPS + cv2.TERM_CRITERIA_MAX_ITER, 50, 1e-4)

for path in sorted(glob.glob("calib/*.png")):
    gray = cv2.imread(path, cv2.IMREAD_GRAYSCALE)
    found, corners = cv2.findChessboardCornersSB(gray, pattern)
    if not found:
        continue
    corners = cv2.cornerSubPix(gray, corners, (11, 11), (-1, -1), criteria)
    obj_points.append(objp)
    img_points.append(corners)

h, w = gray.shape
rms, K, dist, rvecs, tvecs = cv2.calibrateCamera(obj_points, img_points, (w, h), None, None)
print(f"RMS reprojection error: {rms:.3f} px")
print("K =\n", K)
print("distortion =", dist.ravel())

# Per-view error to find bad frames
for i, (op, ip) in enumerate(zip(obj_points, img_points)):
    proj, _ = cv2.projectPoints(op, rvecs[i], tvecs[i], K, dist)
    err = np.sqrt(np.mean(np.sum((ip - proj) ** 2, axis=2)))
    print(f"view {i}: {err:.3f} px")
```

**Interpreting results**

- An RMS reprojection error of well under 1 pixel is commonly considered good, and many setups reach a few tenths of a pixel [Inference: the acceptable value depends on the application and image resolution].
- A low RMS alone does not prove a good calibration. Overfitting (too many distortion coefficients, too few or poorly distributed views) can yield low training error and poor generalization. Check the **parameter standard deviations** (OpenCV's `calibrateCameraExtended` returns them), inspect the **residual vector field** across the image, and **validate on held-out images**.
- Plausibility checks: the principal point should be near the image center for most lenses, $f_x\approx f_y$ for square pixels, and distortion coefficients should be consistent with the lens type.
- Remove views with outlying per-view error, then recalibrate.

#### Rectification and Undistortion

Precompute remap tables once and reuse them:

```python
new_K, roi = cv2.getOptimalNewCameraMatrix(K, dist, (w, h), alpha=0)
map1, map2 = cv2.initUndistortRectifyMap(K, dist, None, new_K, (w, h), cv2.CV_16SC2)

def undistort(img):
    return cv2.remap(img, map1, map2, interpolation=cv2.INTER_LINEAR)
```

The `alpha` parameter trades retained field of view against black borders. Remember that after undistortion with a new matrix, downstream algorithms must use `new_K` and zero distortion.

#### Stereo Calibration

For a stereo pair, estimate each camera's intrinsics, then the rotation $\mathbf{R}$ and translation $\mathbf{T}$ between them, and compute rectification transforms so that epipolar lines are horizontal. The depth from disparity $d$ is:

$$Z = \frac{f\,B}{d}$$

where $f$ is the rectified focal length in pixels and $B$ the baseline. A depth error follows $\delta Z \approx \dfrac{Z^2}{fB}\,\delta d$, so small disparity errors from calibration drift grow with the square of the distance.

```python
flags = cv2.CALIB_FIX_INTRINSIC
ret, K1, d1, K2, d2, R, T, E, F = cv2.stereoCalibrate(
    obj_points, img_points_l, img_points_r, K1, d1, K2, d2, (w, h), flags=flags)
R1, R2, P1, P2, Q, _, _ = cv2.stereoRectify(K1, d1, K2, d2, (w, h), R, T, alpha=0)
```

Check that the epipolar (vertical) error of matched points after rectification is small, typically a fraction of a pixel.

---

### IMU Intrinsic Calibration

#### Measurement Model with Systematic Errors

Beyond bias and noise, a low-cost IMU has scale-factor errors and axis misalignment. A common model for the accelerometer is:

$$\tilde{\mathbf{a}} = \mathbf{M}_a\,\mathbf{a} + \mathbf{b}_a + \mathbf{n}_a$$

and for the gyroscope:

$$\tilde{\boldsymbol{\omega}} = \mathbf{M}_g\,\boldsymbol{\omega} + \mathbf{G}\,\mathbf{a} + \mathbf{b}_g + \mathbf{n}_g$$

where $\mathbf{M}$ is a $3\times3$ matrix combining scale factors and axis misalignment, $\mathbf{b}$ is bias, $\mathbf{G}$ is the gyroscope g-sensitivity, and $\mathbf{n}$ is noise.

#### Noise Characterization with Allan Variance

Record a long static dataset (many hours is common practice, with the IMU at a stable temperature and isolated from vibration) and compute the Allan deviation $\sigma(\tau)$:

$$\sigma^2(\tau) = \frac{1}{2(M-1)}\sum_{k=1}^{M-1}\left(\bar{y}_{k+1}-\bar{y}_k\right)^2$$

Read the parameters from the log-log plot:

| Region | Slope | Parameter |
| --- | --- | --- |
| Angle or velocity random walk | $-1/2$ | White-noise density $N$, read at $\tau = 1\ \text{s}$ |
| Bias instability | Flat minimum | Bias instability $B$ |
| Rate random walk | $+1/2$ | Random-walk density $K$, read at $\tau = 3\ \text{s}$ |

Estimators use these as the continuous-time noise densities (`gyroscope_noise_density`, `gyroscope_random_walk`, and the accelerometer equivalents). Inflate them by a modest factor in practice, because real-world conditions (vibration, temperature changes) are worse than a quiet bench [Inference: a common tuning practice, factor depends on the platform].

```python
import numpy as np

def allan_deviation(x, fs, taus=None):
    """Overlapping Allan deviation of a rate signal x sampled at fs Hz."""
    n = len(x)
    theta = np.cumsum(x) / fs                  # integrate rate to angle
    if taus is None:
        taus = np.unique(np.logspace(0, np.log10(n // 3), 60).astype(int)) / fs
    adev = []
    for tau in taus:
        m = int(round(tau * fs))
        if m < 1 or 2 * m >= n:
            adev.append(np.nan); continue
        d = theta[2 * m:] - 2 * theta[m:-m] + theta[:-2 * m]
        adev.append(np.sqrt(0.5 * np.mean(d ** 2)) / tau)
    return np.array(taus), np.array(adev)
```

Existing open-source tools such as `allan_variance_ros` and `kalibr_allan` automate this from recorded data.

#### Six-Position Static Calibration (Accelerometer)

Place the IMU in six orientations (each axis pointing up and down) while static. In each pose the accelerometer should read $\pm g$ on one axis and zero on the others. Stacking measurements gives a linear least-squares problem for $\mathbf{M}_a^{-1}$ and $\mathbf{b}_a$:

```python
import numpy as np

def calibrate_accel(meas, g=9.80665):
    """
    meas: list of (3,) mean accelerometer readings for six poses, ordered
          +x, -x, +y, -y, +z, -z pointing up.
    Returns (A, b) such that a_true = A @ (a_meas - b).
    """
    ideal = np.array([[ g, 0, 0], [-g, 0, 0],
                      [ 0, g, 0], [ 0,-g, 0],
                      [ 0, 0, g], [ 0, 0,-g]], dtype=float)
    meas = np.asarray(meas, dtype=float)
    X = np.hstack([meas, np.ones((6, 1))])           # [a_meas, 1]
    W, *_ = np.linalg.lstsq(X, ideal, rcond=None)    # (4,3)
    A = W[:3].T
    b = -np.linalg.solve(A, W[3])                    # offset in measurement space
    return A, b
```

Use more than six poses (for example a multi-position sweep or a robot-driven orientation set) to improve conditioning, and keep each pose still for several seconds to average out noise. Gyroscope scale calibration needs a turntable or a robot arm producing known rotation rates. Gyroscope bias is estimated by averaging while stationary, and it drifts with temperature, so record the temperature and consider a temperature-dependent bias model.

**Temperature compensation.** If the IMU reports temperature, fit bias versus temperature (commonly a low-order polynomial) over a thermal sweep and apply the correction in the driver or estimator.

---

### Camera-IMU Calibration (Spatial and Temporal)

#### Problem Statement

Estimate the extrinsic transform $\mathbf{T}_{I}^{C}$ (IMU to camera) and the time offset $t_d$, such that visual observations and inertial integration agree. The model for a camera observation of a target point $\mathbf{P}$ at camera time $t$ uses the IMU-derived pose at $t + t_d$.

#### Workflow with Kalibr

Kalibr is a widely used open-source toolbox that performs continuous-time (B-spline) camera-IMU calibration. A typical workflow:

1. **Prepare the target** description (an AprilGrid YAML with tag size and spacing).
2. **Calibrate camera intrinsics first** (or jointly), to produce a camera chain file.
3. **Record a dataset** by moving the sensor rig in front of the target, exciting all rotation and translation axes, keeping the target visible, avoiding motion blur, and using a short exposure.
4. **Provide IMU noise parameters** in a YAML file (from Allan variance).
5. **Run the calibration** and inspect the report.

```yaml
# target.yaml (AprilGrid)
target_type: 'aprilgrid'
tagCols: 6
tagRows: 6
tagSize: 0.088        # meters
tagSpacing: 0.3       # ratio of space between tags to tag size

# imu.yaml
accelerometer_noise_density: 2.0e-3
accelerometer_random_walk:   3.0e-3
gyroscope_noise_density:     1.7e-4
gyroscope_random_walk:       1.9e-5
update_rate:                 200.0
rostopic:                    /imu0
```

```bash
# Camera intrinsics (and optional multi-camera extrinsics)
rosrun kalibr kalibr_calibrate_cameras \
  --bag calib_cam.bag --topics /cam0/image_raw /cam1/image_raw \
  --models pinhole-radtan pinhole-radtan --target target.yaml

# Camera-IMU spatial and temporal calibration
rosrun kalibr kalibr_calibrate_imu_camera \
  --bag calib_imu.bag --cam camchain-calib_cam.yaml \
  --imu imu.yaml --target target.yaml
```

The tool outputs `camchain-imucam-*.yaml` containing `T_cam_imu` and `timeshift_cam_imu`, plus a PDF report with reprojection error plots, gyroscope and accelerometer residuals, and the estimated time shift. Package names, topic conventions, and ROS integration differ between Kalibr versions and ROS distributions (including ROS 2 ports), so verify against the installed one.

**Acceptance checks**

- Reprojection error and inertial residuals are small and unbiased (centered near zero, no strong trend over time).
- The estimated extrinsic translation is plausible against the CAD or tape-measure value (typically within a few centimeters), and the rotation matches the mounting geometry.
- Repeating the calibration with a different dataset gives consistent results within the reported uncertainty.
- The time offset is consistent across runs, since a value that wanders suggests unmodeled latency or poor excitation.

---

### LiDAR Calibration

#### Intrinsic Calibration

Spinning LiDARs have per-beam intrinsic parameters (elevation angle, azimuth offset, range offset, and sometimes range scale). Factory calibration is usually stored in the device and applied by the driver (or provided as a vendor file or via the sensor's configuration interface). Users typically **do not** recalibrate these, but they should:

- Confirm the driver loads the correct per-unit calibration file (a mismatch yields a visibly warped cloud, such as curved floors or doubled walls).
- Verify with a flat-wall or flat-floor test: fit a plane to points on a planar surface, and examine the residual distribution, which should be consistent with the datasheet range accuracy.

A plane-fit check:

```python
import numpy as np

def plane_fit_residual(pts):
    c = pts.mean(axis=0)
    u, s, vt = np.linalg.svd(pts - c)
    n = vt[-1]
    d = (pts - c) @ n
    return n, float(np.sqrt(np.mean(d ** 2))), d   # normal, RMS distance, residuals
```

Research methods exist for beam intrinsic refinement from data, but they need careful excitation and reference geometry [Inference: practical use is mainly for units without trusted factory calibration].

#### Multi-LiDAR Extrinsic Calibration

For two LiDARs with overlapping fields of view, estimate $\mathbf{T}$ by registering point clouds, typically with a coarse initial guess (from CAD or a measuring tape) followed by ICP or NDT refinement.

The point-to-plane ICP objective is:

$$\min_{\mathbf{T}}\sum_i\left(\mathbf{n}_i^\top\left(\mathbf{T}\,\mathbf{p}_i - \mathbf{q}_i\right)\right)^2$$

with source point $\mathbf{p}_i$, matched target point $\mathbf{q}_i$, and target normal $\mathbf{n}_i$.

```python
import open3d as o3d
import numpy as np

src = o3d.io.read_point_cloud("lidar_a.pcd")
tgt = o3d.io.read_point_cloud("lidar_b.pcd")
for pc in (src, tgt):
    pc.estimate_normals(o3d.geometry.KDTreeSearchParamHybrid(radius=0.5, max_nn=30))

init = np.eye(4)   # replace with CAD / measured guess
result = o3d.pipelines.registration.registration_icp(
    src, tgt, max_correspondence_distance=0.3, init=init,
    estimation_method=o3d.pipelines.registration.TransformationEstimationPointToPlane())
print(result.transformation, "fitness:", result.fitness, "rmse:", result.inlier_rmse)
```

ICP can converge to a local minimum when the initial guess is poor, so the environment should contain **non-degenerate geometry** (planes with different normals, edges, poles). A long featureless corridor or a single flat wall leaves some degrees of freedom unconstrained. Use the registration covariance or the Hessian's eigenvalues to detect degeneracy. Multi-LiDAR rigs also need their time offsets handled, because motion during the sweep couples rotation errors with timing errors.

#### LiDAR-IMU Calibration

Estimate the extrinsic $\mathbf{T}_{I}^{L}$ (and optionally the time offset) by comparing LiDAR-derived motion with IMU-integrated motion, or by directly optimizing point-to-plane residuals over a continuous-time trajectory. Open-source tools include **LI-Init** (initialization and calibration from LiDAR-inertial data without a target), **lidar_imu_calib**, and **OA-LICalib**. Data collection needs rotation about all axes and translation in multiple directions in a scene with sufficient structure. As with all motion-based calibration, planar motion makes some components unobservable (the vertical translation component, for example), so excitation should be checked against the tool's observability diagnostics.

#### LiDAR-Camera Extrinsic Calibration

| Approach | Idea | Trade-offs |
| --- | --- | --- |
| **Target-based** | Detect a known target (checkerboard, ArUco board, or a planar board with holes or circular cutouts) in both modalities and solve for the rigid transform | Accurate and controllable, needs a target and capture sessions |
| **Edge-based, targetless** | Align image edges with depth discontinuities or intensity edges in the cloud | No target needed, sensitive to the initial guess and scene texture |
| **Mutual information** | Maximize statistical dependence between LiDAR intensity or reflectivity and image intensity | Works in natural scenes, needs many frames and a decent initial guess |
| **Motion-based (hand-eye)** | Compute each sensor's ego-motion (visual odometry and LiDAR odometry) and solve $\mathbf{AX}=\mathbf{XB}$ | Needs good excitation, scale handling for monocular cameras |
| **Learning-based** | Neural networks regress the extrinsic or its correction | Needs training data and can fail to generalize across sensors [Inference] |

**Target-based formulation.** With the planar target's pose and normal $\mathbf{n}_c$, plane distance $d_c$ in the camera frame, and LiDAR points $\mathbf{p}_i$ that lie on the target in the LiDAR frame, the extrinsic $(\mathbf{R},\mathbf{t})$ from LiDAR to camera satisfies:

$$\mathbf{n}_c^\top\left(\mathbf{R}\,\mathbf{p}_i + \mathbf{t}\right) - d_c = 0\quad\forall i$$

Solving over multiple target poses (each with a different plane) yields a well-constrained estimate. Initialize with a linear solution and refine with nonlinear least squares and a robust loss.

**Verification by projection.** Project LiDAR points into the image with the estimated extrinsic and camera intrinsics, then overlay them. Depth discontinuities should align with object edges. This is a fast visual check, and it can be made quantitative with an edge-alignment score.

```python
import numpy as np

def project_lidar_to_image(points_l, T_cl, K, img_shape):
    """points_l: (N,3) LiDAR points. T_cl: 4x4 LiDAR->camera. K: 3x3."""
    pts_h = np.hstack([points_l, np.ones((len(points_l), 1))])
    pc = (T_cl @ pts_h.T).T[:, :3]
    front = pc[:, 2] > 0.1
    pc = pc[front]
    uv = (K @ pc.T).T
    uv = uv[:, :2] / uv[:, 2:3]
    h, w = img_shape[:2]
    ok = (uv[:, 0] >= 0) & (uv[:, 0] < w) & (uv[:, 1] >= 0) & (uv[:, 1] < h)
    return uv[ok], pc[ok, 2]   # pixel coordinates and depths
```

---

### Hand-Eye and Robot-Camera Calibration

#### Problem Forms

| Setup | Unknown | Equation |
| --- | --- | --- |
| **Eye-in-hand** (camera on the end effector) | Camera pose in the flange or tool frame, $\mathbf{X}={}^{\text{ee}}\mathbf{T}_{\text{cam}}$ | $\mathbf{A}_i\mathbf{X}=\mathbf{X}\mathbf{B}_i$ |
| **Eye-to-hand** (fixed camera observing the robot) | Camera pose in the robot base frame, $\mathbf{X}={}^{\text{base}}\mathbf{T}_{\text{cam}}$ | $\mathbf{A}_i\mathbf{X}=\mathbf{X}\mathbf{B}_i$ |

Here $\mathbf{A}_i$ is the relative motion of the robot end effector between two stations (from forward kinematics) and $\mathbf{B}_i$ is the relative motion of the camera (from target pose estimates). Splitting the equation into rotation and translation parts:

$$\mathbf{R}_A\mathbf{R}_X = \mathbf{R}_X\mathbf{R}_B,\qquad \mathbf{R}_A\mathbf{t}_X + \mathbf{t}_A = \mathbf{R}_X\mathbf{t}_B + \mathbf{t}_X$$

Classical solvers (Tsai-Lenz, Park, Horaud, Daniilidis) and nonlinear refinement are available in OpenCV.

#### Workflow

1. Calibrate the camera intrinsics first.
2. Mount the target rigidly (for eye-in-hand, fixed in the world, for eye-to-hand, attached to the end effector).
3. Move the robot to 15 to 30 poses that cover varied orientations (rotations about at least two non-parallel axes, large rotation angles improve conditioning) while the target remains well visible.
4. At each pose, record the robot's forward-kinematics pose and the target pose from the camera (PnP).
5. Solve and validate.

```python
import cv2
import numpy as np

# Lists of rotation matrices and translation vectors
# R_gripper2base, t_gripper2base: from robot forward kinematics at each pose
# R_target2cam,   t_target2cam:   from solvePnP at each pose
R_cam2gripper, t_cam2gripper = cv2.calibrateHandEye(
    R_gripper2base, t_gripper2base,
    R_target2cam,   t_target2cam,
    method=cv2.CALIB_HAND_EYE_PARK)

X = np.eye(4)
X[:3, :3] = R_cam2gripper
X[:3, 3] = t_cam2gripper.ravel()
```

**Validation.** For an eye-in-hand setup with a fixed target, the target's pose in the robot base frame computed at each station should be constant:

$$^{\text{base}}\mathbf{T}_{\text{target}} = {}^{\text{base}}\mathbf{T}_{\text{ee}}(i)\ \mathbf{X}\ {}^{\text{cam}}\mathbf{T}_{\text{target}}(i)$$

The scatter of this value across stations measures calibration quality, so report the standard deviation of translation (millimeters) and rotation (degrees). Hand-eye accuracy is also limited by the robot's own kinematic accuracy (repeatability is usually much better than absolute accuracy), so consider kinematic calibration if absolute accuracy matters.

---

### Encoder, Odometry, and Kinematic Calibration

#### Differential-Drive Parameters

For a differential-drive robot with left and right wheel radii $r_L, r_R$ and track width $b$, the odometry increments from encoder angle changes $\Delta\phi_L,\Delta\phi_R$ are:

$$\Delta s = \frac{r_R\Delta\phi_R + r_L\Delta\phi_L}{2},\qquad \Delta\theta = \frac{r_R\Delta\phi_R - r_L\Delta\phi_L}{b}$$

Errors in $r_L$, $r_R$, and $b$ cause **systematic** drift, unlike random noise. Calibration approaches:

- **UMBmark** (University of Michigan Benchmark): drive a square path several times in both clockwise and counterclockwise directions, measure the final position error against the start, and compute correction factors for the wheel-diameter ratio and the effective wheelbase. The bidirectional design separates the two dominant error sources.
- **Straight-line and in-place-rotation tests:** drive a known distance (laser or tape reference) to calibrate wheel scale, then rotate in place by a known number of turns to calibrate the effective track width.
- **Fit to external reference:** compare odometry against motion capture, a total station, or LiDAR odometry over diverse trajectories, and estimate $r_L, r_R, b$ by least squares.

```python
import numpy as np
from scipy.optimize import least_squares

def odom_residuals(params, dphi_l, dphi_r, ref_ds, ref_dth):
    rl, rr, b = params
    ds  = (rr * dphi_r + rl * dphi_l) / 2.0
    dth = (rr * dphi_r - rl * dphi_l) / b
    return np.concatenate([ds - ref_ds, dth - ref_dth])

x0 = np.array([0.100, 0.100, 0.450])    # nominal radius (m), track width (m)
sol = least_squares(odom_residuals, x0,
                    args=(dphi_l, dphi_r, ref_ds, ref_dth),
                    loss="huber")
print("rl, rr, b =", sol.x)
```

Wheel radius changes with tire pressure, load, and wear. Skid-steer and omnidirectional platforms have slip, so the effective track width depends on the surface, and calibration should be done on the operating surface and load.

#### Joint Encoders and Arm Kinematics

- **Joint zero offsets** (homing): the encoder zero rarely matches the kinematic model zero. Calibrate with mechanical stops, index pulses, or alignment fixtures, and store offsets in configuration.
- **Kinematic parameter calibration:** estimate link lengths and joint offsets (for example Denavit-Hartenberg parameters) from end-effector measurements by a laser tracker, camera, or touch probe, using nonlinear least squares over many configurations. This improves absolute accuracy beyond the nominal model.
- **Gear backlash and compliance:** model or measure them if precision demands it, and calibrate using motion in both directions.

---

### Force/Torque Sensor and Tool Calibration

An F/T sensor in a robot setup typically needs **bias, tool load, and mounting-frame** calibration (the factory calibration matrix is normally fixed).

1. **Bias (zero offset):** average readings in a reference configuration with minimal external load, and refresh when the thermal state or tool changes.
2. **Tool load identification:** command the robot through a set of static orientations spanning varied directions of gravity relative to the sensor, record the wrench and orientation, and solve for tool mass $m$, center of mass $\mathbf{c}$, and bias $\mathbf{w}_b$ by linear least squares. The model for each static pose is:

$$\mathbf{f}_{\text{meas}} = \mathbf{f}_b + m\,\mathbf{R}_{SW}\,\mathbf{g}_W,\qquad \boldsymbol{\tau}_{\text{meas}} = \boldsymbol{\tau}_b + \mathbf{c}\times\left(m\,\mathbf{R}_{SW}\,\mathbf{g}_W\right)$$

where $\mathbf{R}_{SW}$ is the rotation from the world to the sensor frame. Writing $m\mathbf{c}$ as a single unknown makes the system linear. Use poses with the gravity direction spanning all three sensor axes, otherwise some center-of-mass components are unobservable.

```python
import numpy as np

def skew(v):
    return np.array([[0, -v[2], v[1]], [v[2], 0, -v[0]], [-v[1], v[0], 0]])

def identify_tool(R_sw_list, wrench_list, g_w=np.array([0, 0, -9.80665])):
    """Returns bias (6,), mass, center of mass (3,) in the sensor frame."""
    rows, rhs = [], []
    for R_sw, w in zip(R_sw_list, wrench_list):
        gs = R_sw @ g_w
        rows.append(np.hstack([np.eye(3), np.zeros((3, 3)), gs[:, None], np.zeros((3, 3))]))
        rows.append(np.hstack([np.zeros((3, 3)), np.eye(3), np.zeros((3, 1)), -skew(gs)]))
        rhs.extend([w[:3], w[3:]])
    A, y = np.vstack(rows), np.hstack(rhs)
    x, *_ = np.linalg.lstsq(A, y, rcond=None)
    bias, mass, mc = x[:6], x[6], x[7:]
    com = mc / mass if abs(mass) > 1e-9 else np.full(3, np.nan)
    return bias, mass, com
```

3. **Mounting frame:** verify the sensor axes against the tool frame using known loads applied along known directions (for example hanging a calibrated weight), and apply the wrench transformation to the tool center point.
4. **Validation:** after compensation, the residual wrench at rest in arbitrary orientations should be near zero (compared with the sensor's noise level), and a hung reference mass should read the expected weight.

---

### GNSS, Antenna, and Wheel-Inertial Calibration

- **Antenna lever arm:** the offset from the robot's reference point (for example the IMU or base link) to the GNSS antenna phase center, expressed in the body frame. Measure it by tape or CAD, and refine it through a GNSS-INS estimator that includes the lever arm as a state, if the motion provides observability (rotation about multiple axes).
- **Heading alignment:** for a single-antenna system, the heading comes from motion, and a dual-antenna system derives it from the baseline vector, which requires calibrating the baseline orientation relative to the body.
- **Inertial-GNSS alignment:** initial alignment (leveling and gyrocompassing, or motion-based alignment) is part of the estimator's initialization.
- **Map-frame anchoring:** choose and record a fixed local datum (an ENU origin, as a latitude, longitude, and altitude) so that the transform between the global and map frames is reproducible.
- **Wheel-IMU-GNSS extrinsics and scale:** many estimators let you include wheel-odometry scale and the sensor extrinsics in the state vector, which is useful as an online refinement, provided there is enough excitation (turns and speed changes).

---

### Targetless and Online Calibration

#### Offline versus Online

| Aspect | Offline (target-based) | Online (targetless / continuous) |
| --- | --- | --- |
| Data | Dedicated session with controlled excitation | Normal operation data |
| Accuracy | Usually highest | Lower, depends on excitation and observability |
| Effort | Operator time and equipment | Automatic |
| Use | Commissioning, after mechanical changes | Drift tracking, fine correction |

Online methods include estimator-integrated parameters (an extrinsic and time offset as states in a visual-inertial or LiDAR-inertial estimator), self-calibration from natural scene features, and consistency checks between sensors.

**Design guidance**

- Treat online-estimated parameters as **bounded corrections** around the offline calibration, with a prior and a limit on how far they may move.
- Only update when the **excitation and observability** conditions hold, and freeze updates otherwise (for example, do not estimate extrinsic rotation while driving in a straight line).
- Log the online estimates and review the trend. A slowly changing value can indicate a loosened mount or thermal expansion, which a mechanical fix should resolve.
- Never let an online estimate silently overwrite the validated calibration file. Promote a new calibration only through a gated process.

#### Drift Monitoring

Compute health indicators during operation and compare against thresholds.

| Indicator | Computation | Suggests |
| --- | --- | --- |
| Camera-LiDAR edge alignment score | Overlap between projected depth edges and image edges | Extrinsic drift |
| Stereo vertical disparity | Median epipolar error of matches | Stereo extrinsic or lens shift |
| Visual-inertial residual statistics | Mean and variance of reprojection and inertial residuals | Time offset or extrinsic change |
| Wheel versus visual or LiDAR odometry scale ratio | Ratio of path lengths over a window | Wheel radius change |
| F/T rest wrench | Wrench at known idle pose | Bias drift |
| Online extrinsic estimate deviation | Distance of current estimate from the stored value | Mount change |

```mermaid
flowchart TD
    A["Runtime health indicators"] --> B{"Within thresholds?"}
    B -- "Yes" --> C["Continue operation"]
    B -- "No, marginal" --> D["Flag and log, schedule recalibration"]
    B -- "No, severe" --> E["Degrade or stop perception-dependent functions"]
    D --> F["Offline recalibration session"]
    E --> F
    F --> G["Validation gates"]
    G -- "Pass" --> H["Promote new calibration version"]
    G -- "Fail" --> I["Inspect hardware and repeat"]
    H --> C
```

---

### Parameter Storage, Versioning, and Distribution

#### What to Store

For each calibration artifact:

| Field | Purpose |
| --- | --- |
| Parameters and model name | The result and how to interpret it (for example `pinhole-radtan`, `equidistant`) |
| Uncertainty | Standard deviations or covariance |
| Frame IDs and direction convention | Avoids transform inversion errors |
| Sensor identity | Serial numbers, firmware versions, lens and resolution settings |
| Timestamp and operator or pipeline ID | Auditing |
| Tool name and version, configuration | Reproducibility |
| Data reference | Hash or URI of the raw dataset |
| Validation metrics | Reprojection error, held-out error, acceptance result |
| Validity | Valid-from date, expiry or recalibration interval |

#### File Formats

- **YAML or JSON** for human-readable parameters (camera info in the ROS camera calibration YAML format, Kalibr camchain YAML).
- **URDF / Xacro** for sensor mounting transforms in the robot model, so that `robot_state_publisher` publishes them as static transforms.
- **`sensor_msgs/CameraInfo`** for intrinsics published alongside images, with a consistent frame.
- **`tf2` static transforms** for extrinsics.
- Keep calibration files in version control or an artifact store with immutable, content-addressed versions, and reference a specific version in each deployment.

```yaml
# Example calibration record (illustrative schema)
calibration:
  id: cam_front_2026-10-05_a1
  type: camera_intrinsics
  sensor:
    serial: "CAM-00123"
    lens: "f=6mm"
    resolution: [1920, 1080]
    firmware: "2.4.1"
  model: pinhole-radtan
  parameters:
    fx: 1402.3
    fy: 1401.8
    cx: 957.4
    cy: 541.2
    distortion: [-0.312, 0.118, 0.0003, -0.0002, 0.0]
  uncertainty:
    fx: 0.9
    fy: 0.9
    cx: 0.6
    cy: 0.5
  metrics:
    rms_reprojection_px: 0.21
    heldout_rms_px: 0.24
    num_views: 42
  provenance:
    tool: opencv-calibrateCamera
    tool_version: "4.x"
    dataset_sha256: "<hash>"
  valid_from: 2026-10-05
  recalibration_interval_days: 180
```

#### Loading and Applying Calibration Safely

```python
from dataclasses import dataclass
import numpy as np
import yaml

@dataclass(frozen=True)
class CameraIntrinsics:
    K: np.ndarray
    dist: np.ndarray
    size: tuple

def load_intrinsics(path: str, expected_serial: str, expected_size: tuple) -> CameraIntrinsics:
    with open(path) as f:
        c = yaml.safe_load(f)["calibration"]
    if c["sensor"]["serial"] != expected_serial:
        raise ValueError("calibration serial does not match connected sensor")
    if tuple(c["sensor"]["resolution"]) != tuple(expected_size):
        raise ValueError("calibration resolution does not match stream resolution")
    p = c["parameters"]
    K = np.array([[p["fx"], 0, p["cx"]], [0, p["fy"], p["cy"]], [0, 0, 1]])
    return CameraIntrinsics(K, np.array(p["distortion"]), tuple(c["sensor"]["resolution"]))
```

Checking the serial number and resolution at load time catches the common mistake of applying one unit's calibration to another unit, or applying a full-resolution calibration to a binned or cropped stream.

---

### Tooling Landscape

| Tool | Domain | Notes |
| --- | --- | --- |
| **OpenCV** (`calib3d`) | Camera intrinsics, stereo, fisheye, hand-eye, PnP | Library-level, scriptable |
| **ROS camera_calibration** | Camera and stereo calibration GUI and CLI | Produces camera info YAML |
| **Kalibr** | Multi-camera, camera-IMU spatial and temporal calibration, rolling shutter models | Continuous-time batch optimization, needs AprilGrid |
| **allan_variance_ros / kalibr_allan** | IMU noise parameters | Allan variance from bag files |
| **Ceres Solver, g2o, GTSAM, SciPy** | Generic least squares and factor graphs | Foundation for custom calibration |
| **MoveIt Calibration / easy_handeye / visp_hand2eye_calibration** | Hand-eye calibration in ROS | Names and maintenance status vary by ROS distribution |
| **Open3D, PCL** | Point cloud registration, ICP, plane fitting | LiDAR-LiDAR and target-based LiDAR calibration |
| **LI-Init, OA-LICalib, lidar_imu_calib** | LiDAR-IMU calibration | Targetless, motion-based |
| **Autoware / Apollo calibration tools** | LiDAR-camera, radar, vehicle-level calibration | Integrated with their respective stacks |
| **MATLAB Computer Vision / Lidar Toolboxes** | Camera, stereo, LiDAR-camera calibrators | Commercial, interactive apps |
| **Vendor tools** | Sensor-specific factory or field calibration | Camera, LiDAR, and F/T vendors ship utilities |

Maintenance status, ROS 2 availability, and supported sensor models change over time, so check the project repositories for the current state before committing to a tool. [Unverified: availability of each tool for a specific ROS distribution].

---

### Automating Calibration Workflows

#### A Reproducible Pipeline

Structure calibration as versioned, containerized jobs.

```mermaid
flowchart LR
    REC["Record dataset (bag / MCAP)"] --> UP["Upload to artifact store"]
    UP --> JOB["Calibration job (container, pinned tool version)"]
    JOB --> RES["Result + report + metrics"]
    RES --> GATE{"Acceptance gates"}
    GATE -- "Pass" --> REG["Calibration registry (versioned)"]
    GATE -- "Fail" --> OP["Operator review"]
    REG --> DEP["Deploy to robot fleet"]
    DEP --> MON["Runtime drift monitors"]
    MON -->|"Alert"| REC
```

```bash
# Example: containerized, pinned, headless calibration run
docker run --rm -v "$PWD/data:/data" -v "$PWD/out:/out" \
  my-calib-tools:1.4.0 \
  python -m calib.camera_intrinsics \
    --images /data/cam_front \
    --pattern 9x6 --square 0.025 \
    --out /out/cam_front.yaml --report /out/cam_front.html
```

#### Acceptance Gates (Automated)

A calibration is promoted only if all gates pass. Example gate set (thresholds are application-specific):

| Gate | Check |
| --- | --- |
| Data sufficiency | Minimum number of valid views, coverage of image area, excitation measure |
| Fit quality | RMS residual below threshold, no systematic residual pattern |
| Parameter plausibility | Values within physical bounds (principal point near center, extrinsic within CAD tolerance) |
| Uncertainty | Parameter standard deviations below required limits |
| Repeatability | Agreement with a previous calibration or a second dataset within tolerance |
| Held-out validation | Error on data not used in fitting below threshold |
| Consistency | Cross-sensor checks pass (for example, LiDAR projection alignment score) |

```python
def gate(result, limits):
    failures = []
    if result["rms_px"] > limits["rms_px"]:
        failures.append("rms too high")
    if result["heldout_px"] > 1.5 * result["rms_px"] + 0.05:
        failures.append("possible overfitting")
    if result["num_views"] < limits["min_views"]:
        failures.append("insufficient views")
    if result["coverage"] < limits["min_coverage"]:
        failures.append("insufficient image coverage")
    if any(s > limits["max_std"][k] for k, s in result["std"].items()):
        failures.append("parameter uncertainty too high")
    return len(failures) == 0, failures
```

The held-out check shown is a heuristic [Inference: the multiplier and offset are illustrative and should be tuned on historical calibrations].

---

### Validation Methods

| Method | What it verifies |
| --- | --- |
| **Held-out data** | Generalization beyond the fitting dataset |
| **Reprojection and residual visualization** | Spatial structure in residuals indicating model mismatch |
| **Known-geometry tests** | A measured baseline, a checkerboard of known size, a calibrated length artifact, or a precision-machined fixture, to check metric scale |
| **Cross-sensor consistency** | LiDAR points projected into images, stereo versus LiDAR depth comparison |
| **Closed-loop task test** | End-to-end metric, such as pick-and-place accuracy for hand-eye, or odometry closure error over a loop |
| **Repeatability** | Repeating the calibration with fresh data and comparing the parameter spread |
| **Sensitivity analysis** | Perturb parameters by their uncertainty and check the effect on the application error |
| **Reference system comparison** | Comparison with motion capture, laser tracker, or total station |

Closing the loop with an **application-level metric** is the most meaningful check. A calibration with a tiny reprojection error but poor pick-and-place performance has not met its purpose.

---

### Data Collection Practices

1. **Environment.** Even, diffuse lighting for camera targets, no strong reflections, and stable temperature (let sensors warm up first, since intrinsics and biases shift during warm-up).
2. **Settings freeze.** Lock focus, aperture, exposure mode (or use short fixed exposure), resolution, binning, and sensor modes to match deployment.
3. **Motion discipline.** For motion-based calibration, move smoothly but with enough excitation, avoid hitting the target, and keep the target within the camera's depth of field. Avoid motion blur by using short exposures.
4. **Synchronization.** Verify timestamp quality before collecting data, because temporal errors corrupt extrinsic estimates (see the timestamping topic's mechanisms, such as hardware triggering or PTP). Record raw sensor data with its device timestamps.
5. **Coverage logging.** Visualize live which regions of the image or which orientations have been covered, so the operator can fill gaps.
6. **Record everything.** Raw data, configuration, firmware versions, ambient temperature, and environment notes.
7. **Repeat.** Collect two or more independent datasets for critical calibrations to measure repeatability.

---

### Common Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Low reprojection error but bad results in operation | Overfitting, poor view coverage, or different settings (focus, resolution) in deployment |
| Principal point far from the image center | Insufficient tilt variety, a correlated parameter trade-off with distortion, or a cropped or binned image |
| Camera-IMU time offset varies between runs | Weak rotation excitation, motion blur, or inconsistent IMU filtering |
| LiDAR-camera overlay shifts with distance | Extrinsic rotation error, intrinsics error, or timing offset |
| ICP converges to a wrong alignment | Poor initialization or degenerate geometry (flat or corridor scenes) |
| Hand-eye result unstable | Small rotation range, near-parallel rotation axes, or target pose noise |
| Odometry curves when driving straight | Unequal wheel radii or slip, not calibrated for the current load or surface |
| Calibration degrades after weeks | Mount loosened, thermal cycling, lens focus ring shifted |
| Transform appears inverted | Direction convention mix-up between the tool and the consumer |
| Rolling-shutter artifacts in calibration data | Fast motion with a global-shutter model |

---

### Common Pitfalls

1. Calibrating with a different resolution, crop, binning, or focus than in deployment.
2. Trusting a single RMS number without checking residual structure, uncertainty, and held-out data.
3. Too few views, or views that cluster near the image center.
4. Skipping intrinsic calibration (or using a poor one) before extrinsic calibration.
5. Using planar-only or straight-line motion for motion-based calibration and expecting full observability.
6. Ignoring time offsets when calibrating extrinsics between moving sensors.
7. Confusing transform direction ($A\to B$ versus $B\to A$) and quaternion ordering (xyzw versus wxyz).
8. Applying a calibration to a different serial number or lens.
9. Applying the same correction twice (in the driver and again downstream).
10. Overwriting calibration files in place with no versioning or rollback path.
11. Letting online estimation drift unbounded and untracked.
12. Using an inaccurate or warped calibration target and not measuring its actual dimensions.
13. Calibrating cold sensors that then warm up and shift in operation.
14. Not recording the provenance (tool version, data, config), which makes results unreproducible.

---

**Key Points**

- Calibration is a software workflow: capture, preprocess, estimate, validate, deploy, and monitor, with each stage versioned and reproducible.
- Most problems reduce to robust nonlinear least squares over rigid-body transforms and sensor models, and the parameter covariance tells you whether the data excited the unknowns.
- Calibrate in dependency order: single-sensor intrinsics first, then extrinsics and time offsets, then application-level checks.
- Camera calibration needs well-distributed views and a model matched to the lens, and should be judged by uncertainty, residual structure, and held-out error rather than RMS alone.
- IMU noise parameters come from Allan variance, systematic errors from multi-position and thermal tests, and camera-IMU extrinsics and time offsets from excitation-rich continuous-time optimization (for example Kalibr).
- LiDAR calibration relies on factory intrinsics plus registration-based, target-based, or motion-based extrinsic methods, all of which need non-degenerate geometry or motion.
- Hand-eye, odometry, kinematic, F/T tool, and GNSS lever-arm calibration each have distinct observability requirements and validation tests tied to task-level accuracy.
- Store calibration with uncertainty, frame conventions, sensor identity, tool versions, and dataset hashes, apply it through checked loaders, gate promotion with automated acceptance tests, and monitor drift at runtime.

**Conclusion**

Reliable perception depends on calibration that is accurate at the time of capture and stays accurate as the hardware ages. The approach is to treat calibration as an engineered pipeline: choose models matched to the sensors, design collection protocols that guarantee excitation, estimate parameters together with their uncertainty, validate against held-out data and application-level metrics, and manage the results as versioned artifacts with identity checks. Runtime drift monitors and bounded online refinement then keep the calibration trustworthy between formal recalibrations. Tool behavior, acceptable error thresholds, and sensor characteristics vary by platform and application, so confirm every threshold and procedure on the target hardware.

**Related Topics**

- Continuous-time trajectory estimation (B-splines) for spatiotemporal calibration
- Rolling-shutter camera models and calibration
- Fisheye, omnidirectional, and multi-camera rig calibration
- Radar and camera-radar extrinsic calibration
- Kinematic calibration of manipulators with laser trackers
- Factor-graph formulations with calibration states (GTSAM, Ceres)
- Observability analysis and degeneracy detection in calibration problems
- Calibration management in fleets: registries, rollout, and rollback
- Thermal modeling and compensation of sensor parameters
- Simulation-based validation of calibration pipelines
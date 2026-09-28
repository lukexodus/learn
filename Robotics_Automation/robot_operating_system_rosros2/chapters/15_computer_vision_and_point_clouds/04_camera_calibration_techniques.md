## Camera Calibration Techniques


### Overview

Camera calibration determines the parameters mapping 3D world points to 2D image pixels: **intrinsic parameters** (focal length, principal point, lens distortion) describing the camera's own optical characteristics, and **extrinsic parameters** describing the camera's pose relative to another frame (another camera, in stereo, or a robot's body frame). Accurate calibration is a prerequisite for nearly every geometric vision task covered elsewhere in this material — rectification, point cloud unprojection from depth, stereo disparity, and fiducial-marker-based pose estimation all depend directly on correct `CameraInfo` values.

### The Pinhole Camera Model

The standard intrinsic model relates a 3D point to its 2D projection via the camera matrix $K$:

$$K = \begin{bmatrix} f_x & 0 & c_x \\ 0 & f_y & c_y \\ 0 & 0 & 1 \end{bmatrix}$$

where $f_x, f_y$ are focal lengths in pixel units and $c_x, c_y$ is the principal point (optical center), typically near the image center but not necessarily exactly there. A 3D point $(X, Y, Z)$ in the camera's optical frame projects to pixel $(u, v)$ via:

$$u = f_x \frac{X}{Z} + c_x, \qquad v = f_y \frac{Y}{Z} + c_y$$

This is exactly the relationship used in reverse for depth-to-point-cloud unprojection discussed under RGBD data, and directly populates the `k` field of `sensor_msgs/msg/CameraInfo`.

### Lens Distortion

Real lenses deviate from the ideal pinhole model, primarily through radial distortion (barrel or pincushion warping, more pronounced toward image edges) and, to a lesser degree, tangential distortion (from imperfect lens-sensor alignment). The standard (Brown-Conrady) distortion model parameterizes this as:

$$x_{distorted} = x(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + 2p_1 xy + p_2(r^2 + 2x^2)$$



$$y_{distorted} = y(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + p_1(r^2 + 2y^2) + 2p_2 xy$$

where $r^2 = x^2 + y^2$, $k_1, k_2, k_3$ are radial distortion coefficients, and $p_1, p_2$ are tangential distortion coefficients — together populating `CameraInfo.d`.

**Key Points**

- Wide-angle and fisheye lenses exhibit substantially more severe radial distortion than standard lenses and commonly require an extended distortion model (e.g., the equidistant fisheye model) rather than the standard Brown-Conrady model to calibrate accurately; applying the standard model to a strongly fisheye lens typically produces poor rectification quality, especially near image edges.
- Uncorrected distortion propagates directly into any downstream geometric computation: an uncalibrated or poorly calibrated camera feeding a stereo pipeline, a fiducial pose estimator, or a point-cloud unprojection will produce systematically biased results that worsen toward the image periphery, where distortion is strongest.

### Calibration Target-Based Estimation

Standard calibration estimates $K$ and distortion coefficients by observing a target of known geometry (most commonly a checkerboard, though circle-grid and ChArUco targets are also used) from multiple viewpoints, then solving for the camera parameters that best explain the observed correspondence between known 3D target points and their detected 2D image positions across all views.

```mermaid
flowchart TD
    A[Capture N images of checkerboard<br/>at varied angles/distances/positions] --> B[Detect checkerboard corners<br/>in each image]
    B --> C[Known 3D corner geometry<br/>+ detected 2D pixel positions]
    C --> D[Nonlinear optimization:<br/>solve for K, distortion coefficients,<br/>per-image extrinsic pose]
    D --> E[Reprojection error check]
    E -->|High error| A
    E -->|Acceptable error| F[Calibration Result:<br/>K matrix + distortion coefficients]
```

**Key Points**

- Capturing calibration images across a wide range of positions, angles, and distances — including views where the target fills different regions of the frame, especially the corners and edges — is essential for accurately constraining distortion parameters; a calibration set with all images centered and similarly framed poorly constrains distortion, particularly at the image periphery where it matters most.
- **Reprojection error** (the average pixel distance between a detected corner and where the calibrated model predicts that corner should project) is the standard metric for calibration quality; a high reprojection error indicates either insufficient viewpoint diversity, an incorrect distortion model choice for the lens type, or physical issues (motion blur, poor target flatness) in the captured images themselves, and should prompt recapturing data rather than accepting a poor calibration.

### The ROS2 `camera_calibration` Tool

The `image_pipeline` metapackage's `camera_calibration` package provides an interactive checkerboard-based calibration tool that subscribes to a live camera topic, guides the user through capturing diverse viewpoints, and outputs a calibration YAML file directly consumable by camera drivers:

```bash
ros2 run camera_calibration cameracalibrator \
  --size 8x6 --square 0.108 \
  --ros-args -r image:=/camera/image_raw -p camera:=/camera
```

**Key Points**

- `--size` specifies the number of *internal* corners on the checkerboard (not the number of squares), and `--square` specifies the physical size of each square's edge in meters — both must exactly match the physical target used, since an incorrect target geometry produces a scale error propagating into every downstream metric computation using that calibration.
- The tool's live GUI displays coverage indicators (X/Y position, size, and skew of observed target poses across the captured set) specifically to guide the user toward the viewpoint diversity needed for a well-constrained calibration, rather than accepting an arbitrary sequence of similar-looking captures.
- The resulting calibration YAML is what a camera driver conventionally loads to populate its published `CameraInfo` messages; without loading a proper calibration file, `CameraInfo` fields are typically left at uncalibrated default/identity values that produce incorrect geometric results in any rectification or unprojection step trusting them.

### Stereo Calibration

Stereo calibration additionally estimates the **extrinsic transform** between two cameras — the rotation and translation relating their two optical frames — required for accurate disparity-to-depth computation in `stereo_image_proc`:

```bash
ros2 run camera_calibration cameracalibrator \
  --size 8x6 --square 0.108 --approximate 0.1 \
  --ros-args -r left:=/stereo/left/image_raw -r right:=/stereo/right/image_raw \
             -p left_camera:=/stereo/left -p right_camera:=/stereo/right
```

**Key Points**

- The `--approximate` tolerance accounts for imperfect hardware synchronization between the two cameras' shutters, following the same approximate-time-matching principle discussed for `message_filters` generally; stereo pairs with genuinely hardware-synchronized triggering can use a tighter or zero tolerance, while software-synchronized or independently-clocked stereo rigs generally need a nonzero tolerance to successfully pair frames at all.
- Accurate extrinsic calibration (the baseline distance and relative orientation between the two cameras) directly determines depth accuracy in the resulting disparity-based point cloud — a small error in the estimated baseline translates into a systematic scale error across every computed depth value, since disparity-to-depth conversion is directly proportional to baseline distance.

### Calibration for Depth/RGBD Sensors

For RGBD sensors, both the color and depth streams typically have independent intrinsic calibrations plus a fixed extrinsic offset between them (as discussed under depth-to-color registration); this extrinsic offset is conventionally provided by factory calibration rather than user-performed, since the physical depth-color baseline in most consumer RGBD hardware is fixed at manufacture and not something field recalibration typically needs to address — though verifying it against the vendor's published values is reasonable if registration quality appears degraded.

### Calibration Drift and Recalibration

**Key Points**

- Physical shocks, thermal cycling, or lens adjustment (intentional or accidental) can shift a camera's actual intrinsic parameters away from a previously performed calibration; symptomatic signs include progressively worsening rectification quality, stereo disparity artifacts, or fiducial pose estimation errors that were not present shortly after initial calibration.
- `[Inference]` For mission-critical or long-deployed systems, periodically verifying calibration validity (e.g., via a routine reprojection-error check against a known target, or cross-checking calibrated results against an independent measurement) is generally more robust than assuming a single initial calibration remains valid indefinitely, though the appropriate recalibration interval depends heavily on the specific hardware's mechanical and thermal stability.

**Related Topics**

- OpenCV Integration With ROS2
- image_transport and Camera Pipelines
- Depth Cameras and RGBD Data
- Fiducial Marker Detection and Pose Estimation (ArUco/AprilTag)
- Point Cloud Library Integration
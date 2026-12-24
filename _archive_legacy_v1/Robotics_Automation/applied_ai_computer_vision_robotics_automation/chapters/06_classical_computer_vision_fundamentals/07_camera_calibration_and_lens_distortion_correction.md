## Camera Calibration and Lens Distortion Correction


### Overview

Camera calibration is the process of estimating the parameters of the pinhole camera model — intrinsics, extrinsics, and lens distortion coefficients — from observed image data, typically images of a known calibration pattern. Accurate calibration is a prerequisite for any vision task requiring metric accuracy: stereo depth estimation, visual odometry, augmented reality overlay, robotic hand-eye coordination, and 3D reconstruction. This topic focuses on the calibration procedure and distortion correction specifically, building on the projection geometry established by the pinhole camera model.

### Why Calibration Is Necessary

The ideal pinhole projection equation assumes precisely known focal length, principal point, and zero lens distortion. Real cameras deviate from this ideal in two ways requiring correction:

1. **Intrinsic uncertainty**: the effective focal length in pixels, exact principal point location, and any sensor skew are not known a priori and vary per camera unit due to manufacturing tolerances.
2. **Lens distortion**: real lenses introduce systematic geometric deviations (radial and tangential distortion) that the linear pinhole model does not capture at all.

Without calibration, any attempt to convert pixel measurements into metric 3D quantities (distances, angles, positions) carries unknown and uncorrected systematic error.

### Calibration Target Selection

Calibration relies on observing a target with precisely known geometry, establishing correspondences between known 3D points and their observed 2D pixel locations.

| Target type | Characteristics |
| --- | --- |
| **Checkerboard** | Corners detected via `cv2.findChessboardCorners`; simple, widely supported, but corner detection can fail under partial occlusion or poor contrast |
| **ChArUco board** | Checkerboard combined with embedded ArUco markers; each square is uniquely identifiable, allowing calibration even from partially visible boards |
| **Circle grid** | Symmetric or asymmetric circular dot patterns; centroid-based detection can be more robust to certain lighting conditions than checkerboard corner detection |

**[Confirmed]** ChArUco boards' key advantage over plain checkerboards is that partial views of the board remain usable for calibration since each square's identity is independently recoverable from its embedded marker, whereas a plain checkerboard's corner ordering depends on seeing enough of the board's structure to disambiguate corner correspondence — this makes ChArUco boards preferred in practical robotics calibration setups where achieving full-board visibility from extreme angles is difficult.

### Calibration Procedure

```mermaid
flowchart TD
    A[Print/mount precisely known calibration pattern] --> B[Capture 15-30+ images from varied poses/angles/distances]
    B --> C[Detect pattern feature points in each image]
    C --> D[Establish 3D pattern-frame to 2D pixel correspondences]
    D --> E[Compute closed-form initial parameter estimate via Zhang's method]
    E --> F[Nonlinear refinement: minimize total reprojection error via Levenberg-Marquardt]
    F --> G[Output: intrinsic matrix K, distortion coefficients, per-image extrinsics]
    G --> H{Mean reprojection error acceptable? typically less than 0.5 pixel}
    H -->|No| I[Add more varied poses, check board flatness, verify pattern square size]
    H -->|Yes| J[Store calibration, apply for undistortion / 3D measurement]
    I --> B
```

**[Confirmed]** Zhang's method (Zhengyou Zhang, 2000) — using multiple views of a planar calibration pattern at different orientations to derive a closed-form initial solution before nonlinear refinement — is the standard algorithm implemented in OpenCV's `calibrateCamera` and remains the most widely used practical calibration approach, since it requires only a printable planar pattern rather than a precisely machined 3D calibration object.

**[Inference]** Calibration accuracy depends heavily on capturing genuinely varied poses — different distances, angles, and positions across the field of view, including near the image periphery where lens distortion is strongest — since insufficiently varied views leave the optimization poorly constrained (particularly for distortion coefficients, which are hardest to estimate from views that stay near the image center where distortion is minimal).

### Distortion Models

#### Radial Distortion

The dominant distortion source in most lenses, causing straight lines to curve, worse toward the image periphery:

$$x_{corrected} = x(1 + k_1r^2 + k_2r^4 + k_3r^6)$$



$$y_{corrected} = y(1 + k_1r^2 + k_2r^4 + k_3r^6)$$

where $r^2 = x^2 + y^2$ in normalized image coordinates (centered on the principal point).

- **Barrel distortion** ($k_1 < 0$): magnification decreases with radius (common in wide-angle lenses) — straight lines bow outward from the center.
- **Pincushion distortion** ($k_1 > 0$): magnification increases with radius (common in telephoto/zoom lenses) — straight lines bow inward toward the center.

#### Tangential Distortion

Caused by imperfect physical alignment between the lens and image sensor plane:

$$x_{corrected} += 2p_1xy + p_2(r^2+2x^2)$$



$$y_{corrected} += p_1(r^2+2y^2) + 2p_2xy$$

**[Confirmed]** The standard 5-parameter distortion model $(k_1, k_2, p_1, p_2, k_3)$ is the OpenCV default and the most widely used distortion parameterization in applied computer vision; tangential distortion coefficients $(p_1, p_2)$ are typically much smaller than radial coefficients for well-manufactured lenses, since tangential distortion arises from mechanical misalignment that quality lens/sensor assembly minimizes.

#### Diagram: Distortion Types (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 650 240">
<text x="325" y="24" font-size="16" text-anchor="middle" font-weight="bold">Radial Distortion Types (svg_diagram)</text>
<g transform="translate(70,50)">
<text x="90" y="-10" font-size="12" text-anchor="middle">No Distortion</text>
<rect x="0" y="0" width="180" height="140" fill="none" stroke="black" />
<line x1="45" y1="0" x2="45" y2="140" stroke="#4A90D9" />
<line x1="90" y1="0" x2="90" y2="140" stroke="#4A90D9" />
<line x1="135" y1="0" x2="135" y2="140" stroke="#4A90D9" />
</g>
<g transform="translate(280,50)">
<text x="90" y="-10" font-size="12" text-anchor="middle">Barrel (k1&lt;0)</text>
<rect x="0" y="0" width="180" height="140" fill="none" stroke="black" />
<path d="M 45 0 Q 30 70 45 140" fill="none" stroke="#E27D60" stroke-width="2" />
<path d="M 135 0 Q 150 70 135 140" fill="none" stroke="#E27D60" stroke-width="2" />
<path d="M 90 0 L 90 140" fill="none" stroke="#E27D60" stroke-width="2" />
</g>
<g transform="translate(490,50)">
<text x="90" y="-10" font-size="12" text-anchor="middle">Pincushion (k1&gt;0)</text>
<rect x="0" y="0" width="180" height="140" fill="none" stroke="black" />
<path d="M 45 0 Q 60 70 45 140" fill="none" stroke="#57A773" stroke-width="2" />
<path d="M 135 0 Q 120 70 135 140" fill="none" stroke="#57A773" stroke-width="2" />
<path d="M 90 0 L 90 140" fill="none" stroke="#57A773" stroke-width="2" />
</g>
</svg>

### Fisheye and Wide-FOV Lens Models

**[Confirmed]** The standard polynomial radial distortion model breaks down at very wide fields of view (typically beyond roughly 100-120°), since the model can produce non-monotonic or unstable mappings near the image periphery; fisheye lenses instead require dedicated projection models. The **equidistant fisheye model** relates the angle of incidence $\theta$ from the optical axis directly to radial image distance:

$$r = f\theta$$

OpenCV provides a separate fisheye calibration module (`cv2.fisheye`) implementing this and related wide-angle projection models, since the standard `calibrateCamera` pinhole-plus-polynomial-distortion pipeline is not designed for fields of view where this breakdown occurs.

### Undistortion: Applying the Correction

Once calibration parameters are known, distortion correction ("undistortion") remaps each pixel in the distorted image to its corrected location, producing an image consistent with the ideal pinhole model:

$$\text{undistorted}(u,v) = \text{distorted}\big(u_d(u,v), v_d(u,v)\big)$$

computed via inverse mapping (for each output pixel, determine the corresponding distorted source location) combined with interpolation, since the forward distortion equations do not invert in closed form. **[Confirmed]** OpenCV's `undistort` and the more efficient `initUndistortRectifyMap` + `remap` combination (precomputing the pixel remapping once, then applying it to every subsequent frame) are the standard implementation pattern, since recomputing the full undistortion mapping per frame is unnecessary when the camera and lens configuration remain fixed.

#### Diagram: Undistortion Pipeline

```mermaid
flowchart TD
    A[Calibrated K, distortion coefficients] --> B[Compute undistortion + rectification map once]
    B --> C[Raw distorted camera frame]
    C --> D[Apply precomputed remap via interpolation]
    D --> E[Undistorted frame, consistent with ideal pinhole model]
    E --> F[Downstream metric vision tasks: stereo depth, pose estimation, AR overlay]
```

**Region of interest / cropping consideration**: undistortion of a barrel-distorted image typically leaves invalid (black) regions at the image corners, since the mapping pulls periphery content inward; OpenCV's `getOptimalNewCameraMatrix` provides an option to either retain all original pixels (introducing black borders) or crop to the valid pixel region (discarding some original field of view) — this is a deployment-specific trade-off between preserving field of view and eliminating invalid border pixels, not a universally "correct" default.

### Stereo Calibration

For stereo camera rigs, calibration additionally estimates the relative pose (rotation $R$ and translation $\mathbf{t}$) between the two cameras, alongside each camera's individual intrinsics/distortion:

$$\mathbf{X}_{cam2} = R\,\mathbf{X}_{cam1} + \mathbf{t}$$

This relative pose, combined with individual calibrations, enables **stereo rectification**: warping both images so corresponding epipolar lines become horizontal and aligned, which is what allows dense stereo matching algorithms to search for correspondences along a single image row rather than a general 2D search — a substantial computational simplification foundational to real-time stereo depth pipelines.

### Calibration Quality Assessment and Failure Modes

- **Reprojection error**: the primary quantitative quality metric — the average pixel distance between detected pattern corners and their reprojected positions using the estimated calibration parameters. **[Inference]** A commonly cited practical target is a mean reprojection error below approximately 0.5 pixels for most robotics applications, though the acceptable threshold genuinely depends on the precision requirements of the downstream task (e.g., sub-pixel AR alignment demands tighter tolerance than coarse obstacle distance estimation).
- **Insufficient pose variety**: calibration images that are all captured from similar distances/angles (e.g., only frontal views) poorly constrain distortion parameters and can produce a calibration that fits the training images well but generalizes poorly to other views — the calibration equivalent of overfitting.
- **Calibration drift**: mechanical shock, temperature changes affecting lens/sensor mounting, or intentional refocus/rezoom invalidate a prior calibration. **[Confirmed]** Any change to focal length (zoom) requires recalibration since the intrinsic matrix, specifically $f_x, f_y$, is a function of focal length; a fixed-zoom lens calibration does not transfer to a different zoom setting.
- **Rolling shutter effects**: for cameras with rolling (as opposed to global) shutters, fast relative motion during capture introduces geometric distortion not captured by the static calibration model, which assumes an instantaneous, distortion-consistent frame capture — this is a separate error source from lens distortion and generally requires a different (motion-aware) correction approach if significant.

**Related Topics**

- Pinhole camera model and projection geometry
- Stereo vision and epipolar rectification
- Fisheye and omnidirectional camera calibration models
- Hand-eye calibration for robotic camera-to-manipulator alignment
- Bundle adjustment and multi-camera calibration refinement
- Rolling shutter distortion correction
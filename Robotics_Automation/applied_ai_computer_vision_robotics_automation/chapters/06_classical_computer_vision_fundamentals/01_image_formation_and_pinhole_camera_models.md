## Image Formation and Pinhole Camera Models


### Overview

The pinhole camera model is the foundational geometric abstraction connecting 3D world points to 2D image pixels. It underlies camera calibration, stereo vision, structure-from-motion, visual SLAM, and virtually every classical computer vision technique that must reason about 3D geometry from 2D images. Understanding this model precisely is a prerequisite for camera calibration, epipolar geometry, and pose estimation.

### The Pinhole Model: Geometric Basis

A pinhole camera projects light rays from a 3D scene through a single point (the pinhole, or optical center / camera center) onto an image plane. Physically, this models an idealized aperture with zero size, admitting only a single ray of light per scene point — eliminating blur but requiring infinite exposure time in a real physical pinhole, which is why real cameras use lenses to approximate this ideal geometry while admitting a usable amount of light.

#### Diagram: Pinhole Projection Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="24" font-size="16" text-anchor="middle" font-weight="bold">Pinhole Camera Projection (svg_diagram)</text>
<circle cx="150" cy="150" r="150" fill="none" />
<line x1="150" y1="60" x2="150" y2="240" stroke="#333" stroke-width="2" />
<text x="130" y="60" font-size="11">Object plane</text>
<line x1="150" y1="90" x2="450" y2="150" stroke="black" stroke-width="1.5" />
<line x1="150" y1="210" x2="450" y2="150" stroke="black" stroke-width="1.5" />
<circle cx="150" cy="150" r="20" fill="#4A90D9" />
<text x="150" y="185" font-size="11" text-anchor="middle">Object (height H)</text>
<circle cx="450" cy="150" r="4" fill="black" />
<text x="450" y="170" font-size="11" text-anchor="middle">Pinhole (Optical Center C)</text>
<line x1="600" y1="120" x2="600" y2="180" stroke="#E27D60" stroke-width="3" />
<text x="600" y="200" font-size="11" text-anchor="middle">Image plane</text>
<text x="605" y="140" font-size="10">-h (inverted)</text>
<line x1="450" y1="150" x2="700" y2="150" stroke="black" stroke-dasharray="4" />
<text x="680" y="145" font-size="10">Optical axis (Z)</text>
<line x1="450" y1="160" x2="600" y2="160" stroke="#666" stroke-dasharray="2" />
<text x="525" y="255" font-size="11" text-anchor="middle">focal length f</text>
<line x1="450" y1="240" x2="600" y2="240" stroke="black" />
<line x1="450" y1="235" x2="450" y2="245" stroke="black" />
<line x1="600" y1="235" x2="600" y2="245" stroke="black" />
<line x1="150" y1="240" x2="450" y2="270" stroke="black" />
<line x1="150" y1="235" x2="150" y2="245" stroke="black" />
<line x1="450" y1="265" x2="450" y2="275" stroke="black" />
<text x="300" y="290" font-size="11" text-anchor="middle">distance Z</text>
</svg>

By similar triangles, a 3D point at depth $Z$ with world height $H$ projects to image-plane height $h$ where:

$$\frac{h}{f} = \frac{-H}{Z} \quad \Rightarrow \quad h = -f\frac{H}{Z}$$

The negative sign reflects image inversion through the pinhole; in practice, a virtual image plane is placed *in front of* the pinhole (at the same distance $f$) to eliminate the sign flip and simplify downstream math — this virtual-plane convention is what nearly all computer vision formulations use.

### The Projection Equation

For a 3D point $\mathbf{X} = (X, Y, Z)^T$ in the camera's coordinate frame, perspective projection onto the image plane at focal length $f$ gives normalized image coordinates:

$$x = f\frac{X}{Z}, \qquad y = f\frac{Y}{Z}$$

This division by $Z$ is the defining nonlinearity of perspective projection: it is what makes farther objects appear smaller (perspective foreshortening) and is why 3D reconstruction from a single 2D image is fundamentally ambiguous — every point along the ray from the camera center through $(x,y)$ projects to the same pixel, so depth cannot be recovered without additional constraints (multiple views, known object size, etc.).

### The Camera Intrinsic Matrix

Real image sensors measure position in **pixels**, not metric units, and the origin of pixel coordinates is conventionally the top-left corner, not the optical axis. The intrinsic matrix $K$ maps normalized camera coordinates to pixel coordinates:

$$K = \begin{bmatrix} f_x & s & c_x \\ 0 & f_y & c_y \\ 0 & 0 & 1 \end{bmatrix}$$

where:

- $f_x, f_y$ are the focal length expressed in pixel units along each axis (accounting for potentially non-square pixels): $f_x = f / p_x$, $f_y = f / p_y$, with $p_x, p_y$ the physical pixel width/height.
- $c_x, c_y$ is the **principal point** — where the optical axis intersects the image plane, typically near but not exactly at the image center due to sensor mounting tolerances.
- $s$ is the **skew coefficient**, non-zero only if the sensor's pixel grid axes are not perfectly perpendicular. [Confirmed] Skew is essentially zero for virtually all modern CMOS/CCD sensors and is typically fixed at zero during calibration unless a specialized non-orthogonal sensor is used.

In homogeneous coordinates, projection of a 3D camera-frame point to a pixel is:

$$\lambda \begin{bmatrix} u \\ v \\ 1 \end{bmatrix} = K \begin{bmatrix} X \\ Y \\ Z \end{bmatrix}$$

where $\lambda = Z$ is the scale factor recovered by normalizing the third homogeneous coordinate to 1.

### Extrinsic Parameters: World-to-Camera Transform

A 3D point $\mathbf{X}_w$ in world coordinates must first be transformed into the camera's coordinate frame before projection, via a rotation $R \in SO(3)$ and translation $\mathbf{t}$:

$$\mathbf{X}_c = R\mathbf{X}_w + \mathbf{t}$$

Combining extrinsics and intrinsics gives the full projection from world coordinates to pixel coordinates:

$$\lambda \begin{bmatrix} u \\ v \\ 1 \end{bmatrix} = K\begin{bmatrix} R & \mathbf{t} \end{bmatrix} \begin{bmatrix} X_w \\ Y_w \\ Z_w \\ 1 \end{bmatrix} = P \, \mathbf{X}_w$$

where $P = K[R|\mathbf{t}]$ is the $3\times4$ **camera projection matrix**, combining all 11 degrees of freedom (5 intrinsic: $f_x, f_y, c_x, c_y, s$; 6 extrinsic: 3 rotation + 3 translation) of the ideal pinhole camera model.

### Lens Distortion (Deviation from Ideal Pinhole)

Real lenses introduce systematic deviations from the ideal pinhole projection, most significantly:

**Radial distortion** — causes straight lines to appear curved, worse toward the image periphery. Modeled as a polynomial correction on normalized image coordinates $(x, y)$ at radius $r^2 = x^2 + y^2$:

$$x_{distorted} = x(1 + k_1 r^2 + k_2 r^4 + k_3 r^6)$$



$$y_{distorted} = y(1 + k_1 r^2 + k_2 r^4 + k_3 r^6)$$

- **Barrel distortion** ($k_1 < 0$): magnification decreases with distance from center (common in wide-angle/fisheye lenses).
- **Pincushion distortion** ($k_1 > 0$): magnification increases with distance from center (common in telephoto lenses).

**Tangential distortion** — caused by imperfect lens-sensor alignment (the lens not being perfectly parallel to the image plane), modeled with additional parameters $p_1, p_2$:

$$x_{distorted} += 2p_1xy + p_2(r^2 + 2x^2)$$



$$y_{distorted} += p_1(r^2 + 2y^2) + 2p_2xy$$

**[Confirmed]** The combined 5-parameter distortion model $(k_1, k_2, p_1, p_2, k_3)$ is the standard model used by OpenCV's camera calibration module and is the most widely adopted distortion parameterization in applied computer vision and robotics pipelines. Fisheye/wide-FOV lenses often require a different distortion model (e.g., the equidistant fisheye model) since the standard polynomial model breaks down at very wide fields of view.

### Camera Calibration Workflow

Estimating $K$, distortion coefficients, and extrinsics is done via **camera calibration**, standardly performed with a known planar pattern (checkerboard, ChArUco board) observed from multiple viewpoints:

```mermaid
flowchart TD
    A[Capture N images of calibration pattern from varied poses] --> B[Detect known feature points e.g., checkerboard corners]
    B --> C[Establish 2D pixel to 3D pattern-frame correspondences]
    C --> D[Initialize intrinsic parameters via closed-form solution e.g., Zhang's method]
    D --> E[Nonlinear refinement: minimize reprojection error via Levenberg-Marquardt]
    E --> F[Output: K matrix, distortion coefficients, per-image extrinsics]
    F --> G{Reprojection error acceptable?}
    G -->|No, high error| H[Recapture with more varied angles/distances, check pattern flatness]
    G -->|Yes| I[Calibration complete: use for undistortion / 3D reconstruction]
```

**[Confirmed]** Zhang's method (Zhengyou Zhang, 2000) — using multiple views of a planar pattern to derive a closed-form initial estimate of intrinsics before nonlinear refinement — is the standard approach implemented in widely used calibration tools including OpenCV's `calibrateCamera` and MATLAB's Camera Calibrator.

The optimization objective minimizes total reprojection error across all detected correspondences:

$$\min_{K, k_i, R_j, t_j} \sum_{i,j} \left\| \mathbf{u}_{ij} - \hat{\mathbf{u}}(K, k_i, R_j, t_j, \mathbf{X}_i) \right\|^2$$

where $\hat{\mathbf{u}}(\cdot)$ is the predicted pixel location of 3D pattern point $\mathbf{X}_i$ under camera pose $j$, given current parameter estimates.

### Practical Relevance in Robotics

- **Accurate intrinsics are a prerequisite** for any downstream metric task: stereo depth estimation, visual odometry scale, AR overlay alignment, and any pipeline converting pixel measurements into real-world distances.
- **Distortion correction (undistortion)** is typically applied as a preprocessing step before feature detection or optical flow, since distortion violates the straight-line-preservation assumption many classical algorithms (e.g., line-based SLAM, homography estimation) depend on.
- **Recalibration is required** whenever the lens is refocused/rezoomed (changing focal length) or after any mechanical shock that could shift lens-sensor alignment; intrinsics calibrated once are not guaranteed stable indefinitely in a robot operating in field conditions. **[Inference]** This is a common source of silent accuracy degradation in deployed robotic vision systems, since a miscalibrated camera does not typically produce an obvious visible failure, only accumulated metric error downstream.

**Related Topics**

- Camera calibration algorithms (Zhang's method, bundle adjustment)
- Stereo vision and epipolar geometry
- Homography estimation and planar rectification
- Visual SLAM and structure from motion
- Fisheye and omnidirectional camera models
- Coordinate frame conventions (camera, world, robot base frames) in robotics
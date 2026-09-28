## LiDAR-Camera Extrinsic Calibration

### Overview

LiDAR-camera extrinsic calibration determines the rigid-body transformation — a rotation matrix $R \in SO(3)$ and translation vector $t \in \mathbb{R}^3$ — that maps 3D points from the LiDAR coordinate frame into the camera coordinate frame (or vice versa). This transformation is a prerequisite for any sensor fusion task that requires projecting LiDAR point clouds onto camera images or associating detections across modalities, such as colorized point clouds, camera-LiDAR object fusion, and cross-modal SLAM.

The transformation is expressed as:

$$P_{cam} = R \cdot P_{lidar} + t$$

where $P_{lidar}$ is a 3D point in the LiDAR frame and $P_{cam}$ is the same physical point expressed in the camera frame. Once $P_{cam}$ is known, standard pinhole projection (using the camera's intrinsic matrix $K$, obtained separately via intrinsic calibration) maps it into pixel coordinates.

### Key Points

- **Distinct from intrinsic calibration**: Extrinsic calibration assumes camera intrinsics ($f_x, f_y, c_x, c_y$, distortion coefficients) are already known and fixed.
- **Degrees of freedom**: 6-DoF (3 rotation + 3 translation), typically represented as a $4 \times 4$ homogeneous transformation matrix $T \in SE(3)$.
- **Sensitivity**: Small rotational errors (on the order of 0.5°) can cause meter-scale projection errors at long range, since angular error scales with distance. Translation errors have a comparatively smaller, roughly constant-offset effect.
- **Target-based vs. targetless**: The two dominant calibration paradigms differ in whether a known calibration object (checkerboard, ArUco markers) is required.

### Homogeneous Transformation Representation

$$T = \begin{bmatrix} R & t \\ 0^T & 1 \end{bmatrix}, \quad
\begin{bmatrix} P_{cam} \\ 1 \end{bmatrix} = T \begin{bmatrix} P_{lidar} \\ 1 \end{bmatrix}$$

$R$ is commonly parameterized to avoid the 6-parameter redundancy and singularities of Euler angles:

- **Rotation matrix** (9 params, orthonormality-constrained)
- **Axis-angle / Rodrigues vector** (3 params) — common in optimization-based solvers
- **Quaternion** (4 params, unit-norm constrained) — avoids gimbal lock, preferred in nonlinear least-squares (e.g., Ceres Solver)

### Calibration Method 1: Target-Based (Checkerboard/Planar Target)

This is the most widely used method due to its accuracy and reproducibility.

**Procedure:**

1. Place a planar checkerboard (or ArUco/AprilTag board) at multiple poses visible to both sensors simultaneously.
2. In the camera image, detect checkerboard corners using standard corner detection (e.g., OpenCV's `findChessboardCorners`), and compute the checkerboard's plane pose in the camera frame via PnP.
3. In the LiDAR point cloud, manually or automatically segment the planar region corresponding to the checkerboard, then fit a plane model (via RANSAC or least-squares) to extract the plane's normal vector and centroid in the LiDAR frame.
4. Establish correspondences: since both sensors observe the same physical plane, the plane equation (normal + offset) or the checkerboard's corner points give geometric constraints linking the two frames.
5. Solve a nonlinear least-squares optimization across many target poses to minimize a reprojection or plane-alignment residual.

**Cost function (plane-to-plane form):**

$$\min_{R,t} \sum_{i=1}^{N} \left\| n_i^{cam \top} (R \cdot P_{lidar,i} + t) - d_i^{cam} \right\|^2$$

where $n_i^{cam}$ and $d_i^{cam}$ describe the $i$-th checkerboard plane in the camera frame, and $P_{lidar,i}$ are LiDAR points on that plane.

**Practical requirements:**

- Minimum of 3 non-parallel target poses to fully constrain rotation and translation (more poses, e.g., 15–30, are used in practice for robustness against noise).
- Target must occupy a significant portion of the LiDAR's field of view to get enough point density for reliable plane fitting; low-resolution or long-range LiDAR scans of small targets degrade accuracy.
- Vary target poses across the full range of distances and angles the system will operate in, since calibration accuracy does not extrapolate well outside the sampled pose distribution.

### Calibration Method 2: Targetless / Motion-Based

Used when physical access for target placement is impractical (e.g., calibrating an already-deployed vehicle).

**Common approaches:**

- **Edge-alignment**: Extract natural edges (depth discontinuities) from the LiDAR point cloud and corresponding edges (intensity gradients) from the camera image; optimize the extrinsic transform to maximize alignment between projected LiDAR edges and image edges.
- **Mutual information maximization**: Since LiDAR reflectivity/intensity and camera pixel intensity are correlated at object boundaries, the extrinsic parameters are optimized to maximize statistical mutual information between the projected LiDAR intensity channel and the grayscale image.
- **Ego-motion-based (hand-eye calibration)**: If both sensors are rigidly mounted on a moving platform, each sensor's independently estimated trajectory (via LiDAR odometry and visual odometry, respectively) can be related through the classic hand-eye calibration formulation $AX = XB$, solved via methods like Tsai-Lenz or dual quaternions.

**Hand-eye formulation:**

$$A_i X = X B_i$$

where $A_i$ is the relative motion of the LiDAR between two timestamps, $B_i$ is the relative motion of the camera over the same interval, and $X$ is the unknown LiDAR-to-camera extrinsic transform. [Inference] This approach is more sensitive to odometry drift and generally yields lower accuracy than target-based methods unless motion is highly excited across all axes (avoiding degenerate straight-line or planar motion).

### Example: Reprojection Verification Workflow

After computing $T_{lidar}^{cam}$, a standard sanity check colorizes or overlays LiDAR points onto the image:

```python
import numpy as np
import cv2

# T: 4x4 LiDAR-to-camera extrinsic transform
# K: 3x3 camera intrinsic matrix
# points_lidar: Nx3 array of LiDAR points

def project_lidar_to_image(points_lidar, T, K, dist_coeffs, image_shape):
    N = points_lidar.shape[0]
    points_h = np.hstack([points_lidar, np.ones((N, 1))])  # Nx4
    points_cam_h = (T @ points_h.T).T                       # Nx4
    points_cam = points_cam_h[:, :3]

    # Keep only points in front of the camera
    valid = points_cam[:, 2] > 0
    points_cam = points_cam[valid]

    rvec, _ = cv2.Rodrigues(np.eye(3))  # already in camera frame, no extra rotation
    tvec = np.zeros((3, 1))

    pixels, _ = cv2.projectPoints(points_cam, rvec, tvec, K, dist_coeffs)
    pixels = pixels.reshape(-1, 2)

    h, w = image_shape[:2]
    in_bounds = (pixels[:, 0] >= 0) & (pixels[:, 0] < w) & \
                (pixels[:, 1] >= 0) & (pixels[:, 1] < h)
    return pixels[in_bounds], points_cam[in_bounds]
```

**Output**: A visualization where LiDAR points, colorized by depth, overlay precisely onto object edges (e.g., vehicle silhouettes, curbs) in the camera image. Systematic misalignment (parallax-like offsets that shift with depth, or a uniform pixel-space shift) indicates residual rotation or translation error respectively.

### Calibration Pipeline Diagram

```mermaid
flowchart TD
    A[Collect synchronized LiDAR scans and camera images] --> B{Target-based?}
    B -->|Yes| C[Detect checkerboard corners in image via PnP]
    B -->|No| F[Extract edges / intensity features from both modalities]
    C --> D[Segment and fit plane in LiDAR point cloud]
    D --> E[Solve nonlinear least-squares for R, t]
    F --> G[Optimize R, t via edge alignment or mutual information]
    E --> H[Assemble 4x4 homogeneous transform T]
    G --> H
    H --> I[Reproject LiDAR points onto image]
    I --> J{Alignment acceptable?}
    J -->|No| A
    J -->|Yes| K[Deploy extrinsic transform in fusion pipeline]
```

### Sensor Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">LiDAR-Camera Extrinsic Geometry (svg_diagram)</text>

<circle cx="140" cy="180" r="6" fill="#2b6cb0" />
<text x="140" y="205" text-anchor="middle" font-size="13" fill="#2b6cb0">LiDAR Origin</text>
<line x1="140" y1="180" x2="200" y2="180" stroke="#2b6cb0" stroke-width="2" marker-end="url(#arrowB)" />
<text x="205" y="184" font-size="12" fill="#2b6cb0">X_L</text>
<line x1="140" y1="180" x2="140" y2="120" stroke="#2b6cb0" stroke-width="2" marker-end="url(#arrowB)" />
<text x="130" y="112" font-size="12" fill="#2b6cb0">Z_L</text>

<circle cx="440" cy="120" r="6" fill="#c05621" />
<text x="440" y="100" text-anchor="middle" font-size="13" fill="#c05621">Camera Origin</text>
<line x1="440" y1="120" x2="500" y2="120" stroke="#c05621" stroke-width="2" marker-end="url(#arrowO)" />
<text x="505" y="124" font-size="12" fill="#c05621">X_C</text>
<line x1="440" y1="120" x2="440" y2="60" stroke="#c05621" stroke-width="2" marker-end="url(#arrowO)" />
<text x="430" y="52" font-size="12" fill="#c05621">Z_C</text>

<line x1="146" y1="170" x2="434" y2="128" stroke="#38a169" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowG)" />
<text x="270" y="140" text-anchor="middle" font-size="13" fill="#38a169" font-weight="bold">T = [R | t]</text>

<circle cx="330" cy="250" r="5" fill="#333" />
<text x="330" y="270" text-anchor="middle" font-size="12">P (physical point)</text>
<line x1="140" y1="180" x2="330" y2="250" stroke="#2b6cb0" stroke-width="1.5" />
<text x="220" y="230" font-size="11" fill="#2b6cb0">P_lidar</text>
<line x1="440" y1="120" x2="330" y2="250" stroke="#c05621" stroke-width="1.5" />
<text x="400" y="190" font-size="11" fill="#c05621">P_cam</text>
</svg>

### Common Failure Modes

| Symptom | Likely Cause |
| --- | --- |
| Depth-dependent pixel drift | Residual rotational error |
| Constant pixel offset at all depths | Residual translational error |
| Good alignment near target poses, poor elsewhere | Overfitting to a narrow calibration pose set; insufficient pose diversity |
| Jitter/instability in optimization convergence | Degenerate target poses (all planes near-parallel), insufficient point density on target |
| Fine misalignment only at long range | Angular error amplified by distance; requires tighter rotational tolerance |

### Evaluation Metrics

- **Reprojection error**: mean pixel distance between projected LiDAR corner/edge points and their detected image counterparts.
- **Plane-to-plane residual**: root-mean-square distance between LiDAR points (transformed into camera frame) and the corresponding fitted image-derived plane.
- **Cross-validation on held-out poses**: computing extrinsics from a subset of target poses and validating reprojection accuracy on unseen poses, guarding against overfitting.

**Next Steps**

- LiDAR Intrinsic Calibration (range/angle bias correction)
- Camera Intrinsic Calibration and Distortion Modeling
- Multi-LiDAR Extrinsic Calibration (LiDAR-to-LiDAR)
- Temporal Synchronization and Hardware Triggering for Multi-Sensor Rigs
- Online/Continuous Extrinsic Calibration (self-calibration during operation)
- Sensor Fusion Architectures: Early vs. Late Fusion for LiDAR-Camera Perception
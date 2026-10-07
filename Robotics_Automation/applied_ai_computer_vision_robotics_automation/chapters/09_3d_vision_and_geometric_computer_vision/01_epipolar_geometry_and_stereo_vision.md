## Epipolar Geometry and Stereo Vision


### Overview

Epipolar geometry describes the intrinsic projective geometric relationship between two camera views observing the same 3D scene. It constrains where a point observed in one image can appear in the other image — reducing a 2D search problem for correspondences to a 1D search along a line. This constraint underlies stereo vision, the technique for recovering depth (3D structure) from two or more 2D images captured from different viewpoints, analogous to human binocular vision.

**Key Points**

- Epipolar geometry is determined purely by the relative pose (rotation, translation) and intrinsic parameters of the two cameras — it is independent of scene structure.
- Stereo vision uses epipolar geometry to constrain correspondence search, then triangulates matched points into 3D coordinates.
- The pipeline: camera calibration → rectification → correspondence matching → triangulation → depth map.

### Pinhole Camera Model Recap

Each camera projects a 3D world point $\mathbf{X} = [X, Y, Z]^T$ onto a 2D image point $\mathbf{x} = [u, v]^T$ via:

$$s \begin{bmatrix} u \\ v \\ 1 \end{bmatrix} = K [R \mid \mathbf{t}] \begin{bmatrix} X \\ Y \\ Z \\ 1 \end{bmatrix}$$

where $K$ is the $3 \times 3$ intrinsic matrix (focal lengths $f_x, f_y$, principal point $c_x, c_y$, skew), $R$ and $\mathbf{t}$ are the extrinsic rotation and translation relative to the world frame, and $s$ is a scale factor. This model underlies both the epipolar constraint and the triangulation step described below.

### Epipolar Geometry Fundamentals

#### Terminology

- **Baseline**: The line segment connecting the two camera centers $C_1$ and $C_2$.
- **Epipole**: The point where the baseline intersects each image plane ($e_1$ in image 1, $e_2$ in image 2). It is the projection of one camera's center into the other camera's image.
- **Epipolar plane**: The plane defined by a 3D point $\mathbf{X}$ and the two camera centers $C_1, C_2$.
- **Epipolar line**: The intersection of the epipolar plane with an image plane. For a point $\mathbf{x}_1$ in image 1, its corresponding point $\mathbf{x}_2$ in image 2 must lie on the epipolar line $l_2$ — this is the **epipolar constraint**.

Every epipolar plane (one per 3D point) passes through the baseline, so all epipolar lines in an image pass through that image's epipole.

#### The Essential Matrix

For calibrated cameras (known intrinsics, normalized image coordinates), the relationship between corresponding rays is captured by the **essential matrix** $E$:

$$\mathbf{x}_2^T E \mathbf{x}_1 = 0$$

where $\mathbf{x}_1, \mathbf{x}_2$ are normalized homogeneous image coordinates (i.e., $K^{-1}$ already applied). $E$ is defined as:

$$E = [\mathbf{t}]_\times R$$

Here $[\mathbf{t}]_\times$ is the skew-symmetric matrix form of the translation vector $\mathbf{t}$ (enabling the cross product $\mathbf{t} \times$ to be expressed as matrix multiplication), and $R$ is the rotation between the two camera frames. $E$ has 5 degrees of freedom (3 for rotation, 2 for translation direction up to scale) and rank 2.

#### The Fundamental Matrix

For uncalibrated cameras (raw pixel coordinates, intrinsics unknown or not applied), the **fundamental matrix** $F$ generalizes this relationship:

$$\mathbf{p}_2^T F \mathbf{p}_1 = 0$$

where $\mathbf{p}_1, \mathbf{p}_2$ are raw pixel homogeneous coordinates. The relationship between $F$ and $E$ is:

$$F = K_2^{-T} E K_1^{-1}$$

$F$ has 7 degrees of freedom and is also rank 2 (its determinant is zero), which is a critical constraint enforced during estimation (typically via SVD, zeroing the smallest singular value).

Given $F$, the epipolar line in image 2 corresponding to a point $\mathbf{p}_1$ in image 1 is:

$$l_2 = F \mathbf{p}_1$$

and symmetrically $l_1 = F^T \mathbf{p}_2$.

#### Estimating F: The Eight-Point Algorithm

Given $\geq 8$ point correspondences $(\mathbf{p}_1^{(i)}, \mathbf{p}_2^{(i)})$, each correspondence yields one linear equation in the 9 unknowns of $F$ (up to scale):

$$u_2 u_1 f_{11} + u_2 v_1 f_{12} + u_2 f_{13} + v_2 u_1 f_{21} + v_2 v_1 f_{22} + v_2 f_{23} + u_1 f_{31} + v_1 f_{32} + f_{33} = 0$$

Stacking $n \geq 8$ such equations into $A \mathbf{f} = 0$ and solving via SVD (taking the singular vector corresponding to the smallest singular value) gives an initial estimate of $F$, which is then rank-2 enforced by zeroing its smallest singular value in a second SVD. Correspondence coordinates should be normalized (translated/scaled so centroid is at origin and average distance is $\sqrt{2}$) prior to solving — this normalization step (Hartley normalization) is critical for numerical conditioning; skipping it commonly produces severely degraded $F$ estimates.

**Note**: In practice, correspondences from feature matching contain outliers, so $F$ or $E$ estimation is embedded in a RANSAC loop: repeatedly sample minimal point sets (8 points, or 5 for the calibrated essential-matrix case via the five-point algorithm), fit a candidate matrix, count inliers via the epipolar constraint residual, and keep the matrix with the highest inlier count.

### Recovering Pose from the Essential Matrix

Given $E$, singular value decomposition $E = U \Sigma V^T$ yields four possible $(R, \mathbf{t})$ combinations (two rotation choices × two translation sign choices). Only one combination places triangulated 3D points in front of both cameras (positive depth / cheirality constraint), which is used to disambiguate and select the correct relative pose.

### Image Rectification

Raw stereo image pairs generally have epipolar lines at arbitrary orientations, making correspondence search along them computationally awkward. **Rectification** applies a projective transformation (homography) to both images so that:

1. Epipolar lines become horizontal and mutually aligned (corresponding epipolar lines in both images fall on the same image row).
2. Epipoles are moved to infinity (parallel camera model).

After rectification, the epipolar constraint reduces to: for a point at row $v$ in image 1, its correspondence in image 2 lies at the same row $v$, only differing in column (horizontal disparity). This converts the 2D correspondence search into a 1D horizontal scan-line search, which is the practically indispensable preprocessing step for dense stereo matching pipelines.

Standard rectification (e.g., Fusiello's or Bouguet's algorithm as implemented in OpenCV's `stereoRectify`) computes a pair of rotation homographies that align both principal axes and re-project the epipoles to infinity while minimizing distortion.

```mermaid
flowchart TD
    A[Stereo Image Pair] --> B[Camera Calibration: K1, K2, R, t]
    B --> C[Compute Fundamental/Essential Matrix]
    C --> D[Stereo Rectification]
    D --> E[Rectified Image Pair - epipolar lines horizontal]
    E --> F[Correspondence Matching along scan lines]
    F --> G[Disparity Map]
    G --> H[Triangulation]
    H --> I[Depth Map / 3D Point Cloud]
```

### Disparity and Depth

For a rectified stereo pair with baseline $b$ and focal length $f$ (identical for both cameras post-rectification), a 3D point at depth $Z$ projects to horizontal pixel positions differing by the **disparity** $d = u_1 - u_2$. The depth relationship is:

$$Z = \frac{f \cdot b}{d}$$

**Key Points**

- Disparity is inversely proportional to depth: nearby objects have large disparity, distant objects approach zero disparity.
- Depth resolution degrades quadratically with distance ($\partial Z/\partial d \propto Z^2$), meaning stereo depth estimates become increasingly imprecise at large ranges relative to the baseline.
- A wider baseline improves far-range depth precision but shrinks the common field of view and increases the risk of occlusion mismatches (parts of the scene visible to one camera but not the other).

### Correspondence Matching Algorithms

#### Local (Window-Based) Methods

Slide a matching window along the epipolar scan line and compute a similarity/dissimilarity score at each candidate disparity:

- **Sum of Squared Differences (SSD)**: $\sum_{(x,y) \in W} (I_1(x,y) - I_2(x-d,y))^2$
- **Sum of Absolute Differences (SAD)**: same with $|\cdot|$ instead of squares — cheaper, more robust to outlier pixels.
- **Normalized Cross-Correlation (NCC)**: robust to linear brightness/contrast differences between the two cameras.

Local methods are fast but perform poorly in textureless regions (repetitive or flat areas lack a distinctive matching signal) and near depth discontinuities (window straddles a foreground/background boundary).

#### Semi-Global Matching (SGM)

SGM approximates a global 2D smoothness optimization by aggregating matching costs along multiple 1D paths (typically 8 or 16 directions) radiating from each pixel, minimizing an energy function that combines the per-pixel matching cost with smoothness penalties on neighboring disparities:

$$E(D) = \sum_p C(p, D_p) + \sum_{q \in N_p} P_1 \cdot \mathbb{1}[|D_p - D_q| = 1] + \sum_{q \in N_p} P_2 \cdot \mathbb{1}[|D_p - D_q| > 1]$$

where $P_1$ penalizes small disparity changes (e.g., slanted surfaces) and $P_2$ (typically $P_2 \gg P_1$) penalizes larger discontinuities (depth edges), with $P_2$ often adapted based on local intensity gradients to avoid over-smoothing across true object boundaries. SGM is widely used (OpenCV's `StereoSGBM`) because it offers a favorable balance between depth-map quality and computational cost relative to full global (graph-cut/belief-propagation) optimization.

#### Learned / Deep Stereo Matching

Modern approaches replace hand-crafted cost functions with learned feature extractors and cost-volume regularization:

- **Cost volume construction**: Extract learned features per pixel with a CNN, then build a 3D or 4D cost volume by correlating/concatenating features across a disparity range.
- **3D convolution regularization**: Architectures like GC-Net and PSMNet apply 3D convolutions over the (height, width, disparity) cost volume to aggregate context and regularize the disparity estimate.
- **Iterative refinement**: RAFT-Stereo and related architectures use recurrent update operators (GRU-based) that iteratively refine a disparity field using correlation lookups, in a manner similar to RAFT's optical flow formulation.
- **Transformer-based matching**: Approaches such as STTR (Stereo Transformer) replace explicit disparity-range cost volumes with attention-based matching along the epipolar line, which can handle varying disparity ranges without a fixed maximum-disparity hyperparameter.

[Inference] Learned stereo methods generally outperform classical SGM on benchmark leaderboards (e.g., KITTI, Middlebury, ETH3D) in terms of raw accuracy metrics, but SGM and its variants remain heavily used in real-time embedded/robotics deployments where compute and power budgets are constrained, since 3D-convolution cost-volume networks are comparatively expensive to run at high frame rates on edge hardware.

### Triangulation

Given corresponding rectified points $(u_1, v)$ and $(u_2, v)$ (or general, non-rectified correspondences with known camera matrices $P_1 = K_1[R_1|\mathbf{t}_1]$, $P_2 = K_2[R_2|\mathbf{t}_2]$), the 3D point is recovered by intersecting the two back-projected rays. In practice, due to noise, the rays do not exactly intersect, so triangulation solves a least-squares problem:

**Linear (DLT) triangulation**: Set up $A\mathbf{X} = 0$ from the two projection equations $\mathbf{p}_1 \times (P_1 \mathbf{X}) = 0$ and $\mathbf{p}_2 \times (P_2 \mathbf{X}) = 0$, and solve via SVD for the null-space vector, which is algebraically convenient but not geometrically optimal.

**Optimal (midpoint / reprojection-minimizing) triangulation**: Minimizes the sum of squared reprojection errors of the estimated 3D point back into both images, typically via nonlinear least squares (Levenberg-Marquardt) — this is the geometrically correct maximum-likelihood estimate under Gaussian pixel noise and is standard in bundle adjustment pipelines.

### Stereo Camera Calibration Workflow

**Key Points**

1. Capture multiple views of a calibration pattern (checkerboard, ChArUco board) visible simultaneously to both cameras.
2. Detect corner/marker correspondences in each view.
3. Individually calibrate each camera's intrinsics ($K_1, K_2$, distortion coefficients) via standard single-camera calibration (e.g., Zhang's method).
4. Jointly optimize the stereo extrinsics $(R, \mathbf{t})$ between the two cameras using the same correspondence set (e.g., OpenCV's `stereoCalibrate`).
5. Compute rectification homographies (`stereoRectify`) and generate per-pixel undistortion-rectification maps (`initUndistortRectifyMap`) applied to every subsequent frame pair before matching.

### Practical Example: OpenCV Stereo Pipeline

```python
import cv2
import numpy as np

# Assume K1, D1, K2, D2, R, T already obtained from stereoCalibrate
image_size = (1280, 720)

R1, R2, P1, P2, Q, roi1, roi2 = cv2.stereoRectify(
    K1, D1, K2, D2, image_size, R, T, alpha=0
)

map1x, map1y = cv2.initUndistortRectifyMap(K1, D1, R1, P1, image_size, cv2.CV_32FC1)
map2x, map2y = cv2.initUndistortRectifyMap(K2, D2, R2, P2, image_size, cv2.CV_32FC1)

left_rect = cv2.remap(left_img, map1x, map1y, cv2.INTER_LINEAR)
right_rect = cv2.remap(right_img, map2x, map2y, cv2.INTER_LINEAR)

stereo = cv2.StereoSGBM_create(
    minDisparity=0,
    numDisparities=128,   # must be divisible by 16
    blockSize=5,
    P1=8 * 3 * 5**2,
    P2=32 * 3 * 5**2,
    disp12MaxDiff=1,
    uniquenessRatio=10,
    speckleWindowSize=100,
    speckleRange=32,
)

disparity = stereo.compute(left_rect, right_rect).astype(np.float32) / 16.0

# Q matrix reprojects disparity to 3D directly (accounts for baseline, focal length, principal points)
points_3d = cv2.reprojectImageTo3D(disparity, Q)
```

**Output**

- `disparity`: per-pixel disparity map in the rectified left-camera frame; invalid/unmatched pixels typically marked with a sentinel value (e.g., negative disparity).
- `points_3d`: dense array of $(X, Y, Z)$ coordinates in the left camera's coordinate frame, derived from disparity via the $Q$ reprojection matrix, which internally encodes $f$, $b$, and the principal points.

### Failure Modes and Practical Considerations

**Key Points**

- **Textureless surfaces**: Correspondence matching fails or produces noisy disparity on uniform regions (blank walls, reflective metal surfaces common in industrial settings) — often mitigated with active stereo (projected structured-light pattern) to inject artificial texture.
- **Repetitive patterns**: Periodic textures (grates, tiled floors, fabric weaves) cause ambiguous matches at multiples of the pattern period, producing periodic disparity errors.
- **Specular/transparent/reflective surfaces**: Violate the Lambertian (view-independent brightness) assumption underlying most matching cost functions, causing systematic errors on glass, polished metal, or liquid surfaces frequently encountered in robotics/automation inspection tasks.
- **Occlusion boundaries**: Regions visible in one camera but occluded in the other cannot be matched at all; robust pipelines detect these via left-right consistency checks (compute disparity independently from left-to-right and right-to-left, discard pixels where the two disagree beyond a tolerance).
- **Calibration drift**: Mechanical vibration or thermal expansion in a rigidly mounted stereo rig can degrade calibration accuracy over time in industrial deployments; some systems incorporate online/self-recalibration routines. Behavior in this regard is highly dependent on rig construction and operating environment.

### Applied Robotics & Automation Context

Stereo vision is widely deployed for:

- **Obstacle detection and navigation**: Mobile robots and AGVs (Automated Guided Vehicles) use stereo depth maps to detect obstacles and free space without relying solely on LiDAR.
- **Bin-picking and grasp planning**: Depth maps from stereo (or structured-light stereo) rigs feed into 6-DoF pose estimation pipelines for robotic manipulators picking parts from bins.
- **Dimensional inspection**: Triangulated 3D measurements support automated quality-control checks (verifying part dimensions, weld seam profiles) on production lines.
- **SLAM front-ends**: Stereo camera rigs provide metric-scale depth directly (unlike monocular SLAM, which suffers scale ambiguity), simplifying visual odometry and mapping pipelines used in mobile robotics.

**Next Steps**

- Structure from Motion (SfM) and bundle adjustment
- Monocular depth estimation and scale ambiguity
- Structured light and time-of-flight depth sensing
- Visual SLAM (stereo and RGB-D variants)
- Point cloud registration (ICP and variants)
- Camera calibration: Zhang's method and lens distortion models
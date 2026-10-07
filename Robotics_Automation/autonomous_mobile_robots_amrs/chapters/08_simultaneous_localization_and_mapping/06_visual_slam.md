## Visual SLAM


### Overview

**Visual SLAM (vSLAM)** is Simultaneous Localization and Mapping performed primarily with **cameras** as the exteroceptive sensor. The robot estimates its own 6-DOF motion and reconstructs a model of the environment (sparse landmarks, semi-dense depth, or dense surfaces) from image sequences. Cameras are attractive for AMRs because they are inexpensive, lightweight, low-power, and provide rich appearance information that supports place recognition and semantic understanding. Their main drawbacks are sensitivity to illumination, motion blur, textureless scenes, and (for monocular setups) the loss of metric scale.

**Refresher on the underlying problem:** SLAM jointly estimates a robot trajectory and a map from motion and observation data. *Graph-based SLAM* expresses this as a sparse nonlinear least-squares problem over poses and landmarks connected by probabilistic factors. Visual SLAM is most commonly solved in this graph form, where the dominant constraint type is the **reprojection error** of 3D points into camera images, and the associated optimization is called **bundle adjustment (BA)**.

**Key Points**

- Camera-based SLAM is a **sensor-configuration family**: monocular, stereo, RGB-D, and visual-inertial variants differ mainly in scale observability and robustness.
- Algorithms are categorized by **what they use from the image**: *feature-based (indirect)* methods minimize geometric reprojection error; *direct* methods minimize photometric error; *semi-direct* and *learned* methods blend or replace components.
- A **monocular** system cannot observe absolute scale; scale is fixed by stereo baseline, depth sensor, IMU, or known object size.
- The typical architecture is **tracking (front end) plus local mapping plus loop closing plus global optimization (back end)**, often multithreaded.
- **Bundle adjustment** is the computational core; its sparse structure is exploited with the Schur complement.
- Failure modes include fast rotation, low texture, dynamic objects, lighting change, rolling-shutter distortion, and pure-rotation motion (which yields no parallax for triangulation).

---

### Sensor Configurations

| Configuration | Sensors | Scale observable | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| **Monocular** | One camera | No (up to a global similarity) | Cheapest, simplest hardware | Scale ambiguity and drift, initialization requires parallax, scale-drift over time |
| **Stereo** | Two synchronized cameras with known baseline | Yes (from disparity) | Metric scale, instant depth for near points, no special initialization motion | Depth precision degrades with distance (limited by baseline), calibration-sensitive |
| **RGB-D** | Color camera plus active depth sensor (structured light or time-of-flight) | Yes | Dense metric depth, simple initialization | Short range, poor outdoors in sunlight, sensitive to reflective and transparent surfaces |
| **Visual-inertial (VI)** | Camera(s) plus IMU | Yes (from accelerometer), plus gravity direction | Robust to fast motion and short visual outages, observable roll/pitch | Needs time synchronization and extrinsic calibration, IMU bias estimation |
| **Multi-camera / fisheye / omnidirectional** | Several cameras or wide-FoV lenses | Depends on configuration | Larger field of view improves robustness | More complex calibration and compute |

For stereo, the depth of a point with disparity $d$ (pixels), focal length $f$ (pixels), and baseline $b$ is:

$$Z = \frac{f \, b}{d}$$

and the depth uncertainty grows quadratically with distance:

$$\sigma_Z \approx \frac{Z^2}{f\, b}\, \sigma_d$$

where $\sigma_d$ is the disparity noise. This is why stereo systems with short baselines effectively behave as monocular systems for distant scenery.

---

### Camera Geometry Fundamentals

#### Pinhole Projection Model

A 3D point $\mathbf{P}_c = (X, Y, Z)^\top$ expressed in the camera frame projects to pixel coordinates $(u, v)$ by:

$$\begin{bmatrix} u \\ v \\ 1 \end{bmatrix} = \frac{1}{Z}
\underbrace{\begin{bmatrix} f_x & 0 & c_x \\ 0 & f_y & c_y \\ 0 & 0 & 1 \end{bmatrix}}_{K}
\begin{bmatrix} X \\ Y \\ Z \end{bmatrix}$$

where $K$ is the **intrinsic matrix** with focal lengths $f_x, f_y$ and principal point $(c_x, c_y)$. A world point $\mathbf{P}_w$ is first transformed into the camera frame using the pose $T_{cw} \in SE(3)$:

$$\mathbf{P}_c = R_{cw} \mathbf{P}_w + \mathbf{t}_{cw}$$

Define the projection function $\pi(\cdot)$ as $\pi(\mathbf{P}_c) = \left( f_x \tfrac{X}{Z} + c_x,\; f_y \tfrac{Y}{Z} + c_y \right)^\top$.

#### Lens Distortion

Real lenses require a distortion model applied before or after $K$. The common radial-tangential (Brown-Conrady) model in normalized coordinates $(x, y) = (X/Z, Y/Z)$ with $r^2 = x^2 + y^2$ is:

$$\begin{aligned}
x_d &= x\,(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + 2 p_1 x y + p_2 (r^2 + 2x^2) \\
y_d &= y\,(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + p_1 (r^2 + 2y^2) + 2 p_2 x y
\end{aligned}$$

Wide-angle and fisheye lenses require other models (for example, equidistant or Kannala-Brandt). Images are usually **undistorted once** after loading so that downstream geometry can assume a pinhole camera.

#### Two-View Geometry

Given corresponding normalized image points $\mathbf{x}_1, \mathbf{x}_2$ observed from two camera poses related by rotation $R$ and translation $\mathbf{t}$:

- **Epipolar constraint:** $\mathbf{x}_2^\top E\, \mathbf{x}_1 = 0$ with the **essential matrix** $E = [\mathbf{t}]_\times R$.
- For uncalibrated pixel coordinates $\mathbf{p}_1, \mathbf{p}_2$: $\mathbf{p}_2^\top F\, \mathbf{p}_1 = 0$ with the **fundamental matrix** $F = K^{-\top} E K^{-1}$.
- **Homography** $H$ relates two views of a planar scene or a pure rotation: $\mathbf{p}_2 \sim H \mathbf{p}_1$.

Consequences for monocular initialization:

- $E$ (or $F$) is estimated by the 5-point or 8-point algorithm inside a RANSAC loop, then decomposed into $R$ and $\mathbf{t}$. **The translation $\mathbf{t}$ is recovered only up to scale**, which is the origin of monocular scale ambiguity.
- The decomposition yields four candidate $(R, \mathbf{t})$ pairs; the correct one is selected by the **cheirality check** (triangulated points must lie in front of both cameras).
- Planar scenes or low-parallax motion make $E$ estimation degenerate; robust systems estimate both a homography and a fundamental matrix and select the better-scoring model.

---

### Visual SLAM Pipeline

```mermaid
flowchart TD
    A[Image stream / stereo / RGB-D / IMU] --> B[Preprocessing: undistortion, rectification, exposure handling]
    B --> C[Feature extraction or direct pixel selection]
    C --> D[Tracking: initial pose estimate + pose refinement]
    D --> E{New keyframe needed?}
    E -- no --> A
    E -- yes --> F[Keyframe insertion + triangulate new map points]
    F --> G[Local mapping: local bundle adjustment + culling]
    G --> H[Loop closing: place recognition + geometric verification]
    H --> I{Loop detected?}
    I -- yes --> J[Pose graph / essential graph optimization]
    J --> K[Global bundle adjustment]
    I -- no --> A
    K --> L[Updated map: keyframes + map points]
    G --> L
    L --> D
```

#### Front End: Tracking

1. **Initialization.** Monocular systems select two frames with sufficient parallax, estimate $E$ or $H$, triangulate an initial point set, and fix the scale arbitrarily (for example, median depth equals 1). Stereo and RGB-D systems initialize from a single frame.
2. **Pose prediction.** Use a constant-velocity motion model, IMU integration, or wheel odometry to predict the new camera pose.
3. **Data association.** Match features from the current frame to projected map points (guided search around the prediction) or track pixels directly.
4. **Pose refinement.** Minimize reprojection (or photometric) error over the camera pose only, with map points held fixed (motion-only bundle adjustment).
5. **Relocalization.** If tracking is lost, query the place recognition database and solve a Perspective-n-Point (PnP) problem with RANSAC.
6. **Keyframe decision.** Insert a keyframe when tracked features drop below a threshold, when enough time or motion has passed, or when the view has changed sufficiently. Selection policy affects both accuracy and compute.

#### Back End: Mapping and Optimization

- **Triangulation:** new map points are created from feature matches between keyframes with enough baseline (linear DLT triangulation followed by nonlinear refinement).
- **Local bundle adjustment:** jointly refine the poses of recent keyframes and the map points they observe.
- **Map culling:** remove redundant keyframes and low-quality map points (for example, points seen in too few frames or with a low ratio of found-to-visible).
- **Loop closing:** detect revisits, correct accumulated drift with a similarity or rigid transform, and propagate corrections through the graph.
- **Global bundle adjustment:** optional full refinement after a loop closure, often run in a background thread.

---

### Feature-Based (Indirect) Methods

Indirect methods extract sparse **keypoints and descriptors**, match them across frames, and minimize **geometric reprojection error**.

#### Keypoint Detectors and Descriptors

| Feature | Type | Descriptor | Notes |
| --- | --- | --- | --- |
| **ORB** | Oriented FAST corners with rotated BRIEF | 256-bit binary | Fast, rotation-invariant, matched with Hamming distance; widely used in real-time systems |
| **SIFT** | Scale-space extrema | 128-D float | Highly distinctive and scale/rotation invariant; heavier compute |
| **SURF** | Hessian-based | 64/128-D float | Faster than SIFT; patented history affected availability |
| **AKAZE** | Nonlinear scale space | Binary (M-LDB) | Better edge preservation than Gaussian scale space |
| **Shi-Tomasi / Harris + KLT** | Corners tracked by optical flow | None (patch tracked) | Used for sparse optical-flow tracking in VIO |
| **Learned (SuperPoint, R2D2, DISK and others)** | CNN keypoints and descriptors | Float or binary | Improved robustness to illumination and viewpoint change; require a GPU or accelerator for real-time use on many platforms |
| **Learned matchers (SuperGlue, LightGlue, LoFTR and others)** | Attention-based matching | n/a | Higher match quality in hard conditions; higher compute cost |

Practical considerations: uniform spatial distribution of features (grid-based bucketing) matters more for pose accuracy than raw feature count, and multi-scale pyramids provide scale robustness.

#### Reprojection Error and Motion-Only Refinement

For a map point $\mathbf{P}_j$ observed at pixel $\mathbf{u}_{ij}$ in keyframe $i$ with pose $T_{iw}$:

$$\mathbf{e}_{ij} = \mathbf{u}_{ij} - \pi\!\left( T_{iw} \, \mathbf{P}_j \right)$$

**Motion-only refinement** solves for a single pose with points fixed:

$$T_{iw}^{*} = \arg\min_{T_{iw}} \sum_{j} \rho\!\left( \mathbf{e}_{ij}^\top \Sigma_{ij}^{-1} \mathbf{e}_{ij} \right)$$

where $\rho(\cdot)$ is a robust kernel (Huber or Cauchy) and $\Sigma_{ij}$ reflects the keypoint's pyramid-level-dependent uncertainty.

#### Perspective-n-Point (PnP)

Given $n \ge 3$ correspondences between known 3D points and their 2D projections, PnP estimates the camera pose. Minimal solvers (P3P, AP3P) run inside RANSAC; EPnP and non-minimal solvers give more stable estimates from larger inlier sets. PnP is used for tracking-by-projection, relocalization, and loop-closure geometric verification.

#### Triangulation

For a point observed in two views with projection matrices $P_1 = K[R_1 | \mathbf{t}_1]$ and $P_2 = K[R_2 | \mathbf{t}_2]$ and pixel observations $(u_1, v_1)$, $(u_2, v_2)$, the linear (DLT) system is:

$$\begin{bmatrix}
u_1 \mathbf{p}_1^{3\top} - \mathbf{p}_1^{1\top} \\
v_1 \mathbf{p}_1^{3\top} - \mathbf{p}_1^{2\top} \\
u_2 \mathbf{p}_2^{3\top} - \mathbf{p}_2^{1\top} \\
v_2 \mathbf{p}_2^{3\top} - \mathbf{p}_2^{2\top}
\end{bmatrix}
\mathbf{X} = \mathbf{0}$$

where $\mathbf{p}_k^{r\top}$ is row $r$ of $P_k$. The homogeneous solution $\mathbf{X}$ is the right singular vector of the smallest singular value. Triangulated points are accepted only when the **parallax angle** is large enough (small parallax yields large depth uncertainty) and the reprojection error is small in both views.

---

### Direct and Semi-Direct Methods

Direct methods skip feature extraction and matching and instead minimize **photometric error** on pixel intensities.

$$E_{\text{photo}}(T_{ji}) = \sum_{\mathbf{p} \in \Omega_i} \rho\!\left( I_j\!\left( \pi\!\left( T_{ji}\, \pi^{-1}(\mathbf{p}, d_{\mathbf{p}}) \right) \right) - I_i(\mathbf{p}) \right)$$

where $\pi^{-1}(\mathbf{p}, d_{\mathbf{p}})$ back-projects pixel $\mathbf{p}$ of image $I_i$ using its depth $d_{\mathbf{p}}$, $T_{ji}$ transforms the point into frame $j$, and $\pi$ projects it into image $I_j$.

| Category | Pixels used | Map density | Examples |
| --- | --- | --- | --- |
| **Dense** | All pixels | Dense depth maps | DTAM, KinectFusion (RGB-D) |
| **Semi-dense** | Pixels with sufficient intensity gradient | Semi-dense depth | LSD-SLAM |
| **Sparse direct** | Selected high-gradient points | Sparse | DSO |
| **Semi-direct** | Direct alignment for tracking, features for mapping | Sparse | SVO |

**Advantages:** use of low-texture and edge information, no descriptor matching cost, sub-pixel alignment accuracy, well suited to high frame rates.

**Disadvantages:**

- Rely on the **brightness constancy** assumption, so auto-exposure changes, vignetting, and rolling shutter degrade accuracy unless photometric calibration (exposure time, response function, vignetting) is modeled.
- Narrower **convergence basin** than feature-based methods (the photometric cost is highly nonconvex), so they need good initialization and coarse-to-fine pyramids.
- Harder to reuse for **loop closure and relocalization**, since no descriptors are stored (loop closing is often bolted on via a separate feature-based module).

| Aspect | Feature-based (indirect) | Direct |
| --- | --- | --- |
| **Cost minimized** | Geometric (reprojection) error | Photometric error |
| **Uses** | Sparse keypoints | Pixel intensities (dense to sparse) |
| **Robustness to illumination change** | Higher (descriptor invariance) | Lower without photometric calibration |
| **Low-texture performance** | Poor (few corners) | Better (uses gradients and edges) |
| **Large inter-frame motion** | Handles better via descriptor matching | Needs a good prior or pyramids |
| **Relocalization and loop closure** | Natural (bag of words on descriptors) | Requires extra machinery |
| **Compute profile** | Feature extraction dominates | Optimization over many pixels dominates |

---

### Bundle Adjustment

#### Formulation

Bundle adjustment jointly refines camera poses $\{T_i\}$ and 3D points $\{\mathbf{P}_j\}$ (and optionally intrinsics) by minimizing total reprojection error:

$$\{T_i^{*}, \mathbf{P}_j^{*}\} = \arg\min_{\{T_i\},\{\mathbf{P}_j\}} \sum_{(i,j) \in \mathcal{O}} \rho\!\left( \left\| \mathbf{u}_{ij} - \pi(T_i \mathbf{P}_j) \right\|^2_{\Sigma_{ij}} \right)$$

where $\mathcal{O}$ is the set of observations (camera $i$ sees point $j$).

#### Sparse Structure and the Schur Complement

Each observation involves exactly one camera and one point, so the Hessian has the block form:

$$H = \begin{bmatrix} B & E \\ E^\top & C \end{bmatrix}$$

with:

- $B$: block-**arrow/banded** camera-camera block (small, moderately dense);
- $C$: **block-diagonal** point-point block (each point block is $3 \times 3$), so it is trivially invertible;
- $E$: camera-point coupling block, sparse.

The normal equations $H \begin{bmatrix} \Delta \xi \\ \Delta P \end{bmatrix} = -\begin{bmatrix} b_\xi \\ b_P \end{bmatrix}$ are solved by eliminating points via the **Schur complement**:

$$\left( B - E C^{-1} E^\top \right) \Delta \xi = -b_\xi + E C^{-1} b_P$$

This **reduced camera system** has size proportional to the number of cameras only. After solving for $\Delta \xi$, the point updates follow by back-substitution:

$$\Delta P = C^{-1} \left( -b_P - E^\top \Delta \xi \right)$$

Because there are usually far more points than cameras, this reduction is what makes BA tractable.

#### Gauge Freedom

Monocular BA has a **7-DOF gauge freedom** (3 translation, 3 rotation, 1 scale). Stereo, RGB-D, and VI systems have 6 (or 4 with gravity-aligned VI, where global yaw and translation remain unobservable). The gauge is fixed by holding the first keyframe pose (and, for monocular, the scale via one additional fixed quantity) constant.

#### Local vs. Global BA

| Type | Optimized variables | Trigger | Purpose |
| --- | --- | --- | --- |
| **Motion-only** | Current frame pose | Every frame | Fast tracking refinement |
| **Local BA** | Poses in a covisibility window plus their points; outer keyframes fixed | New keyframe | Keep the local map consistent in real time |
| **Global BA** | All keyframes and points | After loop closure or at map completion | Final accuracy; expensive, usually asynchronous |
| **Sliding-window BA / fixed-lag smoothing** | Recent $N$ keyframes; older ones marginalized | Every keyframe (VIO) | Bounded compute for odometry-style systems |

---

### Loop Closure and Place Recognition

Loop closure limits drift by detecting revisits and adding constraints between distant keyframes.

#### Bag of Visual Words (BoVW)

1. Quantize descriptors into a **vocabulary** (a hierarchical k-means tree, for example DBoW2 or DBoW3).
2. Represent each keyframe as a weighted histogram of visual words (TF-IDF weighting).
3. Query an **inverted index** with the current keyframe to retrieve candidates, scoring similarity (for example, an L1-based score).
4. Require **temporal consistency** (candidate detected over several consecutive frames) and exclude keyframes covisible with the current one to avoid trivial matches.
5. **Geometric verification:** RANSAC with PnP (or Sim(3) alignment for monocular) to accept only geometrically consistent candidates.

Learned alternatives include global descriptors from CNNs (for example, NetVLAD-style methods) and transformer-based retrieval; they improve appearance-change robustness at the cost of compute [Inference: relative benefit depends on dataset and environment].

#### Scale Drift and Sim(3)

Monocular systems accumulate **scale drift** in addition to rotation and translation drift, so loop correction must estimate a **similarity transform** $\mathrm{Sim}(3)$ (rotation, translation, and scale) between the two ends of the loop, and the pose graph optimization is performed over $\mathrm{Sim}(3)$ (7-DOF) rather than $SE(3)$. Stereo, RGB-D, and VI systems can use $SE(3)$ because scale is observable.

#### Essential Graph

To keep loop-closure optimization cheap, systems such as ORB-SLAM optimize an **essential graph**: a sparse subgraph consisting of a spanning tree of keyframes, strong covisibility edges, and loop-closure edges. After pose graph optimization, map points are transformed with their reference keyframes, and a global BA can refine the result.

#### Perceptual Aliasing

Repetitive textures (identical windows, warehouse racking, corridors) cause false loop closures. Defenses: geometric verification, temporal consistency checks, covisibility exclusion, robust back-end kernels, and consistency checks against the odometry estimate.

---

### Visual-Inertial SLAM

Adding an **Inertial Measurement Unit (IMU)** resolves scale, provides gravity direction (making roll and pitch observable), and bridges frames where vision fails.

#### IMU Measurement Model

The IMU outputs angular velocity $\tilde{\boldsymbol{\omega}}$ and specific force $\tilde{\mathbf{a}}$ in the body frame:

$$\tilde{\boldsymbol{\omega}}(t) = \boldsymbol{\omega}(t) + \mathbf{b}_g(t) + \mathbf{n}_g(t), \qquad
\tilde{\mathbf{a}}(t) = R_{bw}(t)\left(\mathbf{a}_w(t) - \mathbf{g}_w\right) + \mathbf{b}_a(t) + \mathbf{n}_a(t)$$

where $\mathbf{b}_g, \mathbf{b}_a$ are slowly varying gyroscope and accelerometer biases (modeled as random walks), $\mathbf{n}_g, \mathbf{n}_a$ are white measurement noises, and $\mathbf{g}_w$ is gravity in the world frame.

#### IMU Preintegration

Between keyframes $i$ and $j$, IMU samples are integrated into **preintegrated measurements** $\Delta R_{ij}$, $\Delta \mathbf{v}_{ij}$, $\Delta \mathbf{p}_{ij}$ expressed relative to frame $i$ and independent of the (changing) global state. These become a single **IMU factor** between states $(T_i, \mathbf{v}_i, \mathbf{b}_i)$ and $(T_j, \mathbf{v}_j, \mathbf{b}_j)$. When the bias estimate changes slightly during optimization, the preintegrated terms are corrected with first-order Jacobians instead of re-integrating (Forster et al.).

#### Coupling Strategies

| Strategy | Description | Examples |
| --- | --- | --- |
| **Loosely coupled** | Vision and IMU produce separate pose estimates that are fused afterward | Simple EKF fusion of a VO pose with IMU |
| **Tightly coupled, filter-based** | Raw visual features and IMU processed in one filter state | MSCKF, ROVIO, OpenVINS |
| **Tightly coupled, optimization-based** | Reprojection and IMU factors in one sliding-window or graph optimization | VINS-Mono, OKVIS, ORB-SLAM3 |

Tightly coupled systems are generally more accurate and robust than loosely coupled ones [Inference: magnitude varies by dataset]. VI systems require careful **IMU-camera extrinsic and temporal calibration** (for example, Kalibr), and an initialization procedure that jointly estimates scale, gravity direction, velocity, and gyroscope bias.

---

### Map Representations

| Representation | Content | Use | Notes |
| --- | --- | --- | --- |
| **Sparse landmark map** | 3D points with descriptors | Localization, tracking | Compact; not directly usable for navigation or collision avoidance |
| **Semi-dense / dense depth maps** | Per-pixel depth for keyframes | Reconstruction, obstacle detection | Higher compute and memory |
| **Volumetric (TSDF / voxel grids)** | Signed distance or occupancy in 3D | Obstacle avoidance, mesh extraction | Memory grows with volume unless hashed or octree-based (for example, voxel hashing, OctoMap) |
| **Surfel maps** | Oriented discs with confidence | Real-time dense mapping, loop-closure deformation | Used in ElasticFusion-style pipelines |
| **Mesh** | Triangle surface | Visualization, simulation | Derived from TSDF or depth fusion |
| **Neural implicit / radiance fields and 3D Gaussian splatting** | Learned continuous scene function or Gaussian primitives | Photorealistic reconstruction, dense mapping research | Active research area; compute-intensive and less mature for real-time AMR deployment [Inference] |
| **Semantic / object-level map** | Landmarks with class labels or object models | Task-level reasoning, dynamic-object handling | Requires detectors or segmenters |

A sparse vSLAM map is generally **not sufficient for navigation** by itself: AMRs typically derive an occupancy grid or costmap from depth, stereo, or projected point clouds for the planner.

---

### Representative Systems

| System | Sensors | Approach | Notes |
| --- | --- | --- | --- |
| **MonoSLAM** | Monocular | EKF, sparse features | Early real-time monocular SLAM |
| **PTAM** | Monocular | Parallel tracking and mapping, keyframe BA | Introduced the tracking/mapping thread split |
| **ORB-SLAM / ORB-SLAM2 / ORB-SLAM3** | Mono, stereo, RGB-D; ORB-SLAM3 adds visual-inertial and multi-map (Atlas) | Feature-based (ORB), local BA, DBoW2 loop closing, essential-graph optimization | Widely used reference implementation |
| **LSD-SLAM** | Monocular (stereo extensions) | Semi-dense direct, pose graph over Sim(3) | Large-scale direct monocular |
| **DSO** | Monocular | Sparse direct with photometric calibration | High accuracy, no loop closure in the base method |
| **SVO** | Mono, stereo | Semi-direct | Very fast; designed for micro aerial vehicles |
| **VINS-Mono / VINS-Fusion** | Mono or stereo plus IMU | Tightly coupled sliding-window optimization, loop closure | Popular open-source VIO |
| **OKVIS** | Stereo plus IMU | Keyframe-based tightly coupled optimization |  |
| **MSCKF / OpenVINS** | Camera plus IMU | Filter-based tightly coupled | Efficient, linear cost in features |
| **RTAB-Map** | RGB-D, stereo, LiDAR | Appearance-based graph SLAM with memory management | Common ROS mapping package, supports multi-session mapping |
| **KinectFusion / ElasticFusion** | RGB-D | Dense volumetric / surfel fusion | GPU-based dense reconstruction |
| **DROID-SLAM** | Mono, stereo, RGB-D | Learned recurrent dense optical flow with differentiable bundle adjustment | Deep-learning-based; GPU required |
| **Learned and neural-map SLAM (for example, iMAP, NICE-SLAM, and Gaussian-splatting SLAM variants)** | RGB-D or RGB | Neural implicit or Gaussian scene representations | Research-stage; verify current status and licensing before use [Unverified] |

Recent and rapidly changing systems and their maintenance status should be verified against their official repositories before adoption.

---

### Example

A minimal **monocular visual odometry front end** with OpenCV: ORB features, matching, essential-matrix estimation with RANSAC, pose recovery, triangulation, and a motion-only refinement step using PnP. It illustrates the geometric core (not a full SLAM system: no local map management, keyframing policy, bundle adjustment, or loop closure).

```python
import numpy as np
import cv2

def load_intrinsics():
    # Replace with values from your calibration (fx, fy, cx, cy) and distortion
    K = np.array([[718.856,   0.0,   607.193],
                  [  0.0,   718.856, 185.216],
                  [  0.0,     0.0,     1.0  ]])
    dist = np.zeros(5)
    return K, dist

class MonoVO:
    def __init__(self, K, dist, n_features=2000):
        self.K, self.dist = K, dist
        self.orb = cv2.ORB_create(nfeatures=n_features)
        self.bf = cv2.BFMatcher(cv2.NORM_HAMMING, crossCheck=True)
        self.prev_gray = None
        self.prev_kp = None
        self.prev_des = None
        self.R_w = np.eye(3)               # camera-to-world rotation
        self.t_w = np.zeros((3, 1))        # camera-to-world translation (scale arbitrary)

    def _detect(self, gray):
        kp, des = self.orb.detectAndCompute(gray, None)
        return kp, des

    def process(self, frame_bgr):
        gray = cv2.cvtColor(frame_bgr, cv2.COLOR_BGR2GRAY)
        gray = cv2.undistort(gray, self.K, self.dist)
        kp, des = self._detect(gray)

        if self.prev_des is None or des is None or len(kp) < 50:
            self.prev_gray, self.prev_kp, self.prev_des = gray, kp, des
            return self.R_w, self.t_w, 0

        matches = self.bf.match(self.prev_des, des)
        matches = sorted(matches, key=lambda m: m.distance)[:800]
        if len(matches) < 30:
            self.prev_gray, self.prev_kp, self.prev_des = gray, kp, des
            return self.R_w, self.t_w, 0

        pts_prev = np.float32([self.prev_kp[m.queryIdx].pt for m in matches])
        pts_curr = np.float32([kp[m.trainIdx].pt for m in matches])

        # Essential matrix with RANSAC
        E, mask = cv2.findEssentialMat(pts_curr, pts_prev, self.K,
                                       method=cv2.RANSAC, prob=0.999, threshold=1.0)
        if E is None or mask is None:
            self.prev_gray, self.prev_kp, self.prev_des = gray, kp, des
            return self.R_w, self.t_w, 0

        # Pose recovery (includes the cheirality check); t has unit norm (scale unobservable)
        n_inliers, R, t, mask_pose = cv2.recoverPose(E, pts_curr, pts_prev, self.K, mask=mask)

        if n_inliers >= 30:
            # recoverPose returns the transform mapping prev-camera coords to curr-camera coords
            # for the point order passed (curr, prev): x_prev = R x_curr + t.
            # Accumulate camera-to-world motion (monocular: translation scale is arbitrary).
            scale = 1.0                                   # replace with wheel odometry / IMU scale
            self.t_w = self.t_w + scale * (self.R_w @ t)
            self.R_w = self.R_w @ R

        self.prev_gray, self.prev_kp, self.prev_des = gray, kp, des
        return self.R_w, self.t_w, int(n_inliers)

def triangulate_two_views(K, R, t, pts1, pts2):
    """Triangulate matched points between view 1 (identity) and view 2 (R, t)."""
    P1 = K @ np.hstack([np.eye(3), np.zeros((3, 1))])
    P2 = K @ np.hstack([R, t])
    X_h = cv2.triangulatePoints(P1, P2, pts1.T, pts2.T)
    X = (X_h[:3] / X_h[3]).T
    # Keep only points in front of both cameras
    z1 = X[:, 2]
    z2 = (R @ X.T + t).T[:, 2]
    good = (z1 > 0) & (z2 > 0)
    return X, good

def refine_pose_pnp(K, dist, pts3d, pts2d):
    """Motion-only pose estimation from 3D-2D correspondences using PnP + RANSAC."""
    ok, rvec, tvec, inliers = cv2.solvePnPRansac(
        pts3d.astype(np.float32), pts2d.astype(np.float32), K, dist,
        iterationsCount=200, reprojectionError=2.0, confidence=0.999,
        flags=cv2.SOLVEPNP_ITERATIVE)
    if not ok:
        return None
    # Optional nonlinear refinement on inliers only (Levenberg-Marquardt)
    rvec, tvec = cv2.solvePnPRefineLM(pts3d[inliers[:, 0]].astype(np.float32),
                                      pts2d[inliers[:, 0]].astype(np.float32),
                                      K, dist, rvec, tvec)
    R, _ = cv2.Rodrigues(rvec)
    return R, tvec, inliers

if __name__ == "__main__":
    K, dist = load_intrinsics()
    vo = MonoVO(K, dist)
    cap = cv2.VideoCapture("sequence.mp4")            # or an image-sequence pattern
    trajectory = []
    while True:
        ok, frame = cap.read()
        if not ok:
            break
        R, t, n = vo.process(frame)
        trajectory.append(t.ravel().copy())
        print(f"inliers={n:4d}  position={np.round(t.ravel(), 3)}")
    cap.release()
```

**Output**

```text
inliers= 412  position=[0.003 0.000 0.998]
inliers= 397  position=[0.007 0.001 1.994]
inliers= 380  position=[0.012 0.002 2.987]
...
```

The positions are in arbitrary monocular units because translation is recovered only up to scale; they are illustrative, not a benchmark. Exact values depend on the sequence, calibration, OpenCV version, and parameters. A production pipeline adds keyframe selection, a persistent map with triangulated points, PnP tracking against the map, local bundle adjustment, and loop closure [Unverified for any specific dataset].

#### Bundle Adjustment with Ceres (Sketch)

```cpp
// Reprojection cost functor for a camera pose (angle-axis + translation) and a 3D point.
struct ReprojectionError {
  ReprojectionError(double u, double v, double fx, double fy, double cx, double cy)
      : u_(u), v_(v), fx_(fx), fy_(fy), cx_(cx), cy_(cy) {}

  template <typename T>
  bool operator()(const T* const camera,   // [0..2] angle-axis, [3..5] translation
                  const T* const point,    // [0..2] world point
                  T* residuals) const {
    T p[3];
    ceres::AngleAxisRotatePoint(camera, point, p);
    p[0] += camera[3]; p[1] += camera[4]; p[2] += camera[5];
    T xp = p[0] / p[2];
    T yp = p[1] / p[2];
    residuals[0] = T(fx_) * xp + T(cx_) - T(u_);
    residuals[1] = T(fy_) * yp + T(cy_) - T(v_);
    return true;
  }

  static ceres::CostFunction* Create(double u, double v,
                                     double fx, double fy, double cx, double cy) {
    return new ceres::AutoDiffCostFunction<ReprojectionError, 2, 6, 3>(
        new ReprojectionError(u, v, fx, fy, cx, cy));
  }
  double u_, v_, fx_, fy_, cx_, cy_;
};

// Problem setup: add one residual block per observation with a robust loss,
// then solve using the Schur-complement-based linear solver.
//   problem.AddResidualBlock(ReprojectionError::Create(...),
//                            new ceres::HuberLoss(1.0), camera_ptr, point_ptr);
//   options.linear_solver_type = ceres::SPARSE_SCHUR;
//   options.trust_region_strategy_type = ceres::LEVENBERG_MARQUARDT;
//   ceres::Solve(options, &problem, &summary);
//   // Fix gauge freedom: problem.SetParameterBlockConstant(first_camera_ptr);
```

`SPARSE_SCHUR` (or `ITERATIVE_SCHUR` for very large problems) instructs Ceres to eliminate the point parameters through the Schur complement described earlier. Ceres API details vary across versions; verify option names against the installed release [Unverified].

---

### Evaluation

| Metric | Definition | Notes |
| --- | --- | --- |
| **Absolute Trajectory Error (ATE)** | RMSE of translational differences between estimated and ground-truth poses after optimal rigid (or Sim(3) for monocular) alignment | Measures global consistency |
| **Relative Pose Error (RPE)** | Error in relative motion over a fixed interval $\Delta$ | Measures local drift; less sensitive to alignment |
| **Tracking success rate / failure count** | Fraction of frames tracked, number of relocalizations | Robustness measure |
| **Runtime and resource usage** | Per-frame latency, CPU/GPU load, memory | Critical for AMR onboard compute budgets |
| **Map quality** | Reconstruction accuracy and completeness against a reference model | For dense and semi-dense maps |

Monocular trajectories must be aligned with a **similarity** transform (including scale) before computing ATE. Standard tools include the `evo` package and TUM/KITTI/EuRoC evaluation scripts; common benchmark datasets are TUM RGB-D, KITTI, EuRoC MAV, and TUM-VI [Confirmed as commonly used; consult each dataset's evaluation protocol].

---

### Common Challenges and Mitigation

| Challenge | Cause | Mitigation |
| --- | --- | --- |
| **Scale ambiguity and drift (monocular)** | Depth unobservable from a single view | Use stereo, RGB-D, IMU, wheel odometry, or a known-size reference; Sim(3) loop closure |
| **Pure-rotation motion** | No parallax, so triangulation is degenerate | Delay triangulation, use homography-based tracking, add IMU |
| **Low-texture scenes** | Few detectable corners (white walls, corridors) | Direct methods, line and plane features, active depth sensors, sensor fusion |
| **Motion blur and fast motion** | Long exposure, rapid rotation | Short exposure, global shutter, IMU fusion, higher frame rate |
| **Rolling shutter** | Row-wise exposure distorts geometry under motion | Global-shutter cameras or rolling-shutter-aware models |
| **Illumination change** | Auto-exposure, day/night, shadows | Photometric calibration or fixed exposure, illumination-robust features (learned), histogram equalization (with care) |
| **Dynamic objects** | Moving people, vehicles violate the static-world assumption | RANSAC and robust kernels, semantic segmentation to mask dynamic classes, dynamic-object tracking |
| **Perceptual aliasing** | Repetitive structure causes false loop closures | Geometric verification, temporal consistency, robust back end |
| **Initialization failure** | Insufficient parallax, planar scene | Model selection between $H$ and $F$, wait for adequate baseline |
| **Calibration errors** | Wrong intrinsics, extrinsics, or time offsets | Careful calibration (checkerboard/AprilGrid tools such as Kalibr), online calibration where supported |
| **Computational load** | Feature extraction, BA, and dense processing on embedded hardware | Reduce resolution and features, keyframing, GPU or accelerator offload, sliding-window optimization |
| **Map growth** | Unbounded keyframes and points | Keyframe and point culling, map compression, submaps, multi-session merging |

---

### Practical Considerations for AMR Deployments

- **Sensor selection:** for indoor AMRs, stereo or RGB-D plus wheel odometry gives metric scale with modest complexity; visual-inertial adds robustness where the platform undergoes vibration or aggressive maneuvers. Monocular-only setups are rarely sufficient without an additional scale source.
- **Camera choice:** prefer **global-shutter** cameras with hardware triggering and precise timestamps; disable or carefully control auto-exposure/gain for direct methods; choose lens field of view to balance parallax and feature overlap.
- **Calibration discipline:** intrinsic, stereo, camera-IMU, and camera-to-robot-base extrinsics all directly limit accuracy; recalibrate after mechanical shocks or temperature excursions.
- **Sensor fusion with the AMR stack:** fuse wheel odometry and IMU for a robust motion prior; feed the visual pose into a state estimator (for example, an EKF) that publishes the `odom`-to-`base` transform, and use the SLAM output for the `map`-to-`odom` correction.
- **Lighting and environment:** warehouses with repetitive racking, glare, and low light are challenging; consider active illumination or supplementing with LiDAR.
- **Map reuse:** mapping-once, localize-later workflows (save the sparse map or keyframe database, then run in localization-only mode) reduce runtime cost and risk in production; verify that the chosen system supports map serialization and relocalization.
- **Dense navigation layers:** derive obstacle representations from depth or stereo (for example, voxel layers or projected costmaps) separately from the sparse localization map.
- **Failure handling:** monitor tracking state (inlier counts, keyframe rate, pose covariance) and define fallback behavior (stop, switch to odometry-only, relocalize) when tracking is lost.
- **ROS 2 integration:** wrappers exist for several systems (ORB-SLAM3, RTAB-Map, VINS-Fusion, OpenVINS, and others); interfaces, maintenance status, and supported distributions vary, so confirm against each project's repository and documentation [Unverified].
- **Compute planning:** measure end-to-end latency on the target hardware; embedded ARM boards may require reduced resolution, fewer features, or hardware acceleration (GPU, NPU, or FPGA).

---

### Comparison with LiDAR SLAM

| Aspect | Visual SLAM | LiDAR SLAM |
| --- | --- | --- |
| **Sensor cost and power** | Low | Higher (varies widely by unit) |
| **Direct metric range** | Only with stereo, RGB-D, or IMU/odometry | Yes, direct and accurate range |
| **Lighting dependence** | High | Largely independent |
| **Texture dependence** | High | Depends on geometric structure |
| **Place recognition richness** | High (appearance information) | Lower (geometry only) unless intensity/learned descriptors used |
| **Semantic information** | Rich (color, texture) | Limited without fusion |
| **Long-range accuracy** | Limited by baseline and resolution | Generally strong |
| **Typical AMR role** | Cost-sensitive localization, semantics, multi-sensor fusion | Primary mapping and safety-critical navigation in many industrial AMRs |
| **Common combination** | Visual-LiDAR-inertial fusion for robustness |  |

The two modalities are complementary, and many production systems fuse them rather than choosing one.

---

### Conclusion

Visual SLAM estimates camera motion and scene structure from images, typically by extracting features or photometric information, tracking against a map, and refining poses and points with bundle adjustment inside a graph optimization framework. Its design space is defined by the sensor configuration (monocular, stereo, RGB-D, visual-inertial), the image-measurement model (feature-based, direct, semi-direct, or learned), and the map representation (sparse, dense, volumetric, or neural). Reliable AMR deployments depend on accurate calibration, a source of metric scale, careful handling of illumination, dynamics, and degenerate motion, robust loop closure with geometric verification, and integration with wheel odometry, IMU, and complementary sensors such as LiDAR.

---

**Related Topics**

- Camera calibration: intrinsics, distortion, stereo, and camera-IMU extrinsics (Kalibr)
- Two-view geometry: essential matrix, fundamental matrix, homography, and epipolar constraints
- Feature detection, description, and matching (ORB, SIFT, SuperPoint, LightGlue)
- Perspective-n-Point solvers and RANSAC variants
- Bundle adjustment, Schur complement, and sparse solvers (Ceres, g2o, GTSAM)
- Visual-inertial odometry: IMU preintegration, MSCKF, and sliding-window optimization
- Place recognition: DBoW2, NetVLAD-style descriptors, and learned retrieval
- Sim(3) pose graph optimization and scale drift correction
- Direct methods: photometric calibration, DSO, LSD-SLAM
- Dense reconstruction: TSDF fusion, surfel maps, and voxel hashing
- Deep-learning-based SLAM: DROID-SLAM, neural implicit and Gaussian-splatting SLAM
- Dynamic and semantic SLAM
- Rolling-shutter and event-camera SLAM
- Visual-LiDAR-inertial fusion
- SLAM evaluation: ATE, RPE, and benchmark datasets (TUM, KITTI, EuRoC)
- Deploying ORB-SLAM3, RTAB-Map, and VINS-Fusion in ROS 2
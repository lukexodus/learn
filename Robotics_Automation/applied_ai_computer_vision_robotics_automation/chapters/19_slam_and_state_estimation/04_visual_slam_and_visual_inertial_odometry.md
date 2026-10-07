## Visual SLAM and Visual Inertial Odometry


### Overview

Visual SLAM (vSLAM) estimates camera pose and reconstructs scene structure from image sequences, using visual features or dense photometric information as the primary measurement source. Visual-Inertial Odometry (VIO) fuses camera data with an inertial measurement unit (IMU) to improve robustness, recover metric scale (monocular cameras alone are scale-ambiguous), and handle fast motion or temporary visual degradation (motion blur, low texture, occlusion). Both build on the general graph-based SLAM and probabilistic robotics foundations, specialized to camera/IMU sensing.

### Visual SLAM Front-End Approaches

#### Feature-Based (Indirect) Methods

Extract and track sparse keypoints (corners, blobs) across frames using descriptors (ORB, SIFT, SURF), then estimate camera motion from feature correspondences via epipolar geometry or PnP (Perspective-n-Point).

- **ORB-SLAM (and ORB-SLAM2/3)**: the reference architecture for feature-based vSLAM, using ORB features for tracking, a separate local mapping thread for triangulating new map points and local bundle adjustment, and a loop-closing thread for place recognition (via bag-of-words) and global pose-graph optimization — directly building on the front-end/back-end split from graph based SLAM.
- **Robustness**: feature-based methods are generally robust to photometric variation (lighting changes) since descriptors are designed for invariance, but degrade in low-texture environments where insufficient distinctive features can be extracted.

#### Direct Methods

Optimize camera pose directly against pixel intensities (photometric error) rather than extracted features, minimizing:

$$E = \sum_{p \in \Omega} \| I_2(\pi(T \cdot \pi^{-1}(p, d_p))) - I_1(p) \|^2$$

where $\pi$ is the camera projection, $T$ the relative pose, and $d_p$ the depth at pixel $p$.

- **DSO (Direct Sparse Odometry)** and **LSD-SLAM**: use direct photometric alignment over sparse or semi-dense sets of high-gradient pixels, avoiding the computational cost of feature extraction/matching, and can perform well in low-texture scenes where feature-based methods struggle — at the cost of higher sensitivity to photometric calibration (exposure, vignetting) and generally smaller convergence basin (requiring good initialization).

#### Dense Methods

Reconstruct dense or semi-dense depth maps of the scene (e.g., via direct dense alignment, or more recently via learned depth networks), producing richer 3D structure at higher computational cost, historically used more for reconstruction-focused applications (e.g., KinectFusion-style systems with RGB-D sensors) than large-scale trajectory estimation.

### IMU Preintegration

Combining high-rate IMU measurements (typically 100-1000 Hz) with lower-rate camera frames (typically 10-30 Hz) naively would require re-integrating all IMU measurements every time an earlier pose estimate is adjusted during optimization — computationally prohibitive. **IMU preintegration** solves this by integrating IMU measurements between consecutive camera keyframes into a single relative motion constraint (change in position, velocity, orientation) independent of the absolute state at the start of the interval, expressed on the manifold to correctly handle rotation. This preintegrated term becomes a single edge/factor between consecutive keyframe nodes in a factor graph, avoiding re-integration when earlier poses are updated during optimization — a technique introduced to make tightly-coupled VIO tractable in a graph-optimization framework.

### Loosely-Coupled vs. Tightly-Coupled VIO

**Loosely-coupled**: visual odometry and inertial odometry are estimated independently (e.g., by separate EKFs or independent front-ends) and their outputs are fused afterward (e.g., via a fusion filter). Simpler to implement and computationally cheaper, but suboptimal since it discards cross-correlations between visual and inertial error sources.

**Tightly-coupled**: visual and inertial measurements are jointly optimized within a single estimator (filter or graph), sharing one consistent state representation. This is standard in modern systems since it makes full use of the complementary error characteristics of each sensor (IMU: accurate short-term, drifts long-term; camera: accurate long-term structure, degrades with motion blur/low texture).

- **Filter-based tightly-coupled**: e.g., **MSCKF (Multi-State Constraint Kalman Filter)**, which augments the EKF state with a sliding window of recent camera poses and uses feature observations across multiple poses as constraints without adding 3D landmark positions to the filter state — avoiding the landmark-scaling cost of EKF-SLAM while remaining a filtering (not smoothing) approach.
- **Optimization-based tightly-coupled**: e.g., **VINS-Mono/VINS-Fusion, OKVIS**, which formulate a factor graph over a sliding window of keyframes with visual reprojection factors and IMU preintegration factors, solved via nonlinear least-squares (directly analogous to graph based SLAM's back-end, specialized with IMU factors) — generally offering better accuracy than filter-based approaches at higher computational cost, mitigated via sliding-window marginalization.

### Scale Observability

A monocular camera alone cannot recover absolute metric scale — a scene and its motion scaled by any factor $k$ produce identical image projections. Adding an IMU resolves this: the accelerometer measures true metric acceleration, making scale observable given sufficient motion excitation (particularly non-constant-velocity motion, since scale is weakly observable under constant velocity). This scale-recovery property is one of the primary motivations for VIO over pure monocular VO, alongside improved robustness to visual degradation. Stereo or RGB-D cameras sidestep this scale ambiguity via direct depth measurement (baseline-derived), even without IMU fusion.

### Comparative Table

| System Type | Feature Basis | Scale Recoverable? | Coupling | Robustness to Low Texture | Typical Examples |
| --- | --- | --- | --- | --- | --- |
| Monocular feature-based vSLAM | Sparse features | No (scale-ambiguous) | N/A (vision only) | Poor | ORB-SLAM (mono) |
| Direct monocular vSLAM | Photometric/gradient pixels | No | N/A | Better than sparse-feature | DSO, LSD-SLAM |
| Stereo/RGB-D vSLAM | Features or dense | Yes (via baseline/depth) | N/A | Moderate-good | ORB-SLAM2 (stereo/RGB-D) |
| MSCKF-style VIO | Sparse features | Yes (via IMU) | Tightly-coupled, filter | Moderate (IMU compensates) | MSCKF, ROVIO |
| Optimization-based VIO | Sparse features + IMU preint. | Yes (via IMU) | Tightly-coupled, graph | Moderate-good | VINS-Mono, OKVIS |

### Illustration: Tightly-Coupled VIO Factor Graph (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300">
\<style\>
.pose { fill: #eef3fb; stroke: #2c5282; stroke-width: 2; }
.lm { fill: #fbf3ee; stroke: #9c4221; stroke-width: 2; }
.imu { stroke: #276749; stroke-width: 3; fill: none; }
.vis { stroke: #718096; stroke-width: 1.5; stroke-dasharray: 4,3; fill: none; }
.txt { font-family: Arial, sans-serif; font-size: 12px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
\</style\>
<text x="220" y="20" class="title">Tightly-Coupled VIO Factor Graph (svg_diagram)</text>
<circle cx="100" cy="150" r="24" class="pose" />
<text x="85" y="155" class="txt">x_k</text>
<circle cx="300" cy="150" r="24" class="pose" />
<text x="280" y="155" class="txt">x_k+1</text>
<circle cx="500" cy="150" r="24" class="pose" />
<text x="480" y="155" class="txt">x_k+2</text>
<circle cx="700" cy="150" r="24" class="pose" />
<text x="680" y="155" class="txt">x_k+3</text>
<path d="M124 150 H276" class="imu" />
<text x="150" y="140" class="txt" fill="#276749">IMU preint.</text>
<path d="M324 150 H476" class="imu" />
<text x="350" y="140" class="txt" fill="#276749">IMU preint.</text>
<path d="M524 150 H676" class="imu" />
<text x="550" y="140" class="txt" fill="#276749">IMU preint.</text>
<circle cx="200" cy="60" r="18" class="lm" />
<text x="185" y="64" class="txt">lm1</text>
<circle cx="400" cy="240" r="18" class="lm" />
<text x="385" y="244" class="txt">lm2</text>
<circle cx="600" cy="60" r="18" class="lm" />
<text x="585" y="64" class="txt">lm3</text>
<path d="M110 135 L190 72" class="vis" />
<path d="M300 135 L200 72" class="vis" />
<path d="M300 165 L390 228" class="vis" />
<path d="M500 165 L400 228" class="vis" />
<path d="M500 135 L590 72" class="vis" />
<path d="M700 135 L600 72" class="vis" />

<text x="60" y="290" class="txt">Solid green = IMU preintegration factors. Dashed grey = visual reprojection factors to landmarks.</text>

</svg>

### Mermaid Diagram: VIO Architecture Selection

```mermaid
flowchart TD
    A[Camera + IMU sensor suite] --> B{Loosely or tightly coupled?}
    B -->|Loosely, simpler| C[Independent VO + IMU, fuse outputs]
    B -->|Tightly, better accuracy| D{Filter-based or optimization-based?}
    D -->|Filter, lower compute| E[MSCKF-style sliding-window EKF]
    D -->|Optimization, higher accuracy| F[Factor graph - VINS-Mono/OKVIS style]
    F --> G[IMU preintegration between keyframes]
    F --> H[Visual reprojection factors to landmarks]
    G --> I[Sliding-window nonlinear least-squares solve]
    H --> I
    I --> J{Loop closure needed for large-scale operation?}
    J -->|Yes| K[Add place recognition + global pose-graph optimization]
    J -->|No, local odometry sufficient| L[Sliding-window VIO output only]
```

### Practical Example: VINS-Style Tightly-Coupled Estimation

**Scenario**: A drone with a monocular camera (20 Hz) and IMU (200 Hz) needs real-time, metrically-scaled pose estimation for indoor navigation.

1. **Feature tracking**: extract and track sparse corner features (e.g., via KLT optical flow) across consecutive camera frames.
2. **IMU preintegration**: between each pair of consecutive keyframes, preintegrate the ~10 IMU measurements (at 200 Hz over a 20 Hz frame interval) into a single relative motion factor (position, velocity, orientation delta), along with a preintegration covariance and bias-correction Jacobians.
3. **Initialization**: since monocular vision alone lacks scale, an initialization procedure runs pure visual SfM over a short window, then aligns it with IMU preintegration to jointly recover metric scale, gravity direction, and initial velocity — a known bootstrapping step required before steady-state tight coupling can begin.
4. **Sliding-window optimization**: maintain a window of recent keyframes; each optimization iteration jointly minimizes IMU preintegration residuals and visual reprojection residuals across all landmarks visible in the window, solved via Gauss-Newton/Levenberg-Marquardt (as in graph based SLAM's back-end).
5. **Marginalization**: as the window slides, the oldest keyframe is marginalized out (converted into a prior factor on the remaining window) rather than discarded outright, preserving its informational contribution without unbounded growth.
6. **Loop closure (optional)**: a separate place-recognition module can detect revisits and add global pose-graph corrections, analogous to the loop-closure mechanism in graph based SLAM.

### Common Pitfalls

- **Poor visual-inertial initialization**: a bad initial scale/gravity estimate during startup can bias the entire subsequent trajectory; robust initialization routines with sufficient motion excitation (not purely constant-velocity) are required. [Inference — required excitation magnitude is platform- and IMU-noise-dependent]
- **IMU bias drift**: accelerometer/gyroscope biases drift slowly over time and must be estimated online (typically as additional graph/filter state variables) — neglecting bias estimation causes systematic long-term drift even with accurate visual constraints.
- **Rolling shutter and time synchronization**: camera-IMU timestamp misalignment or rolling-shutter distortion (common in consumer cameras) introduces systematic errors unless explicitly modeled or calibrated for.
- **Low-texture / dynamic scenes**: feature-based visual front-ends can fail in textureless environments (blank walls) or scenes dominated by moving objects (violating the static-world assumption); IMU data provides short-term robustness during such degraded visual conditions but cannot substitute indefinitely due to its own drift characteristics.

### Related Topics

- Graph based SLAM and pose graph optimization (the back-end formalism VIO builds on)
- Probabilistic robotics fundamentals and Kalman filtering (MSCKF's filtering foundation)
- Loop closure detection and place recognition for large-scale visual SLAM
- Camera-IMU extrinsic and temporal calibration
- Structure from motion and bundle adjustment
- LiDAR-inertial odometry as an analogous sensor-fusion paradigm for range sensors
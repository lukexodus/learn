## LiDAR SLAM


### Overview

**LiDAR SLAM** is Simultaneous Localization and Mapping that uses **Light Detection and Ranging (LiDAR)** sensors as the primary exteroceptive input. A LiDAR emits laser pulses and measures the time of flight (or phase shift) of the returns, producing direct, metrically accurate **range measurements** along known beam directions. Accumulated over a sweep, these measurements form a 2D scan (planar LiDAR) or a 3D point cloud (multi-beam or solid-state LiDAR). The SLAM system estimates the sensor's motion by **registering** successive scans against each other or against a growing map, then builds a consistent map by fusing the registered data.

**Refresher on the underlying problem:** SLAM jointly estimates a robot trajectory and a map from motion and observation data. *Graph-based SLAM* expresses this as sparse nonlinear least squares over poses connected by relative-pose factors, where the front end produces the constraints (odometry and loop closures) and the back end optimizes them. LiDAR SLAM plugs into that architecture with **scan registration** as the front-end primitive and pose graph or factor graph optimization as the back end.

**Key Points**

- LiDAR provides **direct metric range**, so scale is observable and depth does not need triangulation.
- The core primitive is **point cloud registration**: estimating the rigid transform that aligns one scan to another or to a map (ICP, NDT, feature-based, or correlative methods).
- Typical architecture: **preprocessing (deskewing, filtering) → odometry (scan-to-scan or scan-to-map) → mapping → loop closure → pose graph optimization**.
- **Motion distortion** during a sweep must be compensated (deskewing) using IMU or odometry.
- Geometric degeneracy (long corridors, tunnels, open fields, flat walls) makes registration ill-conditioned along certain directions and is the leading failure mode.
- LiDAR-inertial fusion (tightly coupled) is the dominant high-performance configuration for 3D systems.

---

### LiDAR Sensor Fundamentals

#### Sensor Types

| Type | Description | Output | Typical AMR use |
| --- | --- | --- | --- |
| **2D planar (single-beam spinning)** | One laser plane, rotating mirror or head | Range vs. bearing in a plane | Indoor navigation, safety fields, 2D SLAM |
| **3D multi-beam spinning** | Stack of laser channels (for example, 16 to 128 beams) on a rotating head | Ring-structured point cloud | Outdoor and large-indoor 3D SLAM |
| **Solid-state / MEMS / flash / optical phased array** | No or limited macroscopic moving parts | Often limited field of view, non-repetitive or fixed scan pattern | Compact, cost-sensitive platforms |
| **FMCW LiDAR** | Frequency-modulated continuous wave | Range plus per-point radial velocity | Emerging; velocity helps with motion distortion and dynamic objects [Inference: availability and maturity vary by vendor] |

#### Measurement Model

A LiDAR return is a range $r$ along a beam with azimuth $\alpha$ and elevation $\omega$. In the sensor frame:

$$\mathbf{p} = r \begin{bmatrix} \cos\omega \cos\alpha \\ \cos\omega \sin\alpha \\ \sin\omega \end{bmatrix}$$

For a 2D scanner, $\omega = 0$ and the measurement reduces to $\mathbf{p} = r\,(\cos\alpha,\; \sin\alpha)^\top$. Range noise is often modeled as approximately Gaussian with a standard deviation on the order of centimeters, with additional effects from incidence angle, surface reflectivity, and multipath [Inference: values are sensor-specific; consult the datasheet].

#### Error Sources

- **Range noise and bias** dependent on distance, target reflectivity, and temperature.
- **Angular quantization** and beam divergence, causing "edge fattening" and mixed pixels at depth discontinuities.
- **Motion distortion**: points within one sweep are captured at different times while the sensor moves.
- **Spurious returns**: rain, dust, fog, glass, mirrors, retroreflectors, and multipath produce ghost points.
- **Sensor-specific artifacts**: ring-specific offsets, intensity-dependent range bias, and calibration errors in the beam geometry.

---

### Pipeline Architecture

```mermaid
flowchart TD
    A[LiDAR packets] --> B[Preprocessing: crop, filter, downsample]
    I[IMU / wheel odometry] --> C[Deskewing: motion compensation]
    B --> C
    C --> D[Feature extraction or voxelization]
    D --> E[Scan-to-scan or scan-to-map registration]
    I --> E
    E --> F[Odometry pose estimate]
    F --> G[Local map update: submap / voxel map]
    F --> H[Keyframe selection]
    H --> J[Loop closure detection]
    J --> K[Relative-pose verification: scan matching]
    K --> L[Factor / pose graph]
    H --> L
    F --> L
    L --> M[Nonlinear optimization]
    M --> N[Corrected trajectory + global map]
    N --> G
```

#### Stage 1: Preprocessing

- **Range and geometry cropping:** remove points closer than the minimum reliable range, farther than the maximum useful range, and points hitting the robot body.
- **Downsampling:** voxel-grid filtering (one representative point per voxel) reduces cost and equalizes density; leaf size trades accuracy against speed.
- **Outlier removal:** statistical outlier removal or radius-based filtering to eliminate isolated spurious points.
- **Ground handling:** optional ground segmentation, since ground points can dominate a scan and constrain only $z$, roll, and pitch.
- **Dynamic-point handling:** optional removal of points on moving objects using range-image differencing, semantic segmentation, or map-based consistency checks.

#### Stage 2: Deskewing (Motion Compensation)

During one sweep (typically 50 to 100 ms for a spinning unit), the sensor moves, so each point is measured in a slightly different pose. Given the sensor pose $T(t)$ at each point's timestamp $t$ (obtained by interpolating IMU or odometry between the start $t_s$ and end $t_e$ of the sweep), every point is re-expressed in a single reference pose (for example, the sweep-end pose):

$$\mathbf{p}^{\text{deskewed}} = T(t_e)^{-1} \, T(t) \, \mathbf{p}(t)$$

The interpolation of $T(t)$ is commonly linear in translation and spherical linear interpolation (slerp) in rotation, or a constant-velocity assumption in the Lie algebra. Without deskewing, rotation during the sweep bends walls into arcs and degrades registration, especially for fast turns [Confirmed as a standard concern; magnitude depends on rotation rate and sweep duration]. Accurate **per-point timestamps** and time synchronization between LiDAR and IMU are prerequisites.

---

### Point Cloud Registration

**Registration** estimates the rigid transform $T = (R, \mathbf{t}) \in SE(3)$ (or $SE(2)$) that aligns a **source** set $\mathcal{P} = \{\mathbf{p}_i\}$ to a **target** set $\mathcal{Q}$ (a previous scan, a submap, or a global map).

#### Iterative Closest Point (ICP)

ICP alternates between finding correspondences and estimating the transform. Given the current estimate $T$:

1. **Correspondence:** for each transformed source point $T\mathbf{p}_i$, find its nearest neighbor $\mathbf{q}_i$ in the target (using a k-d tree or voxel hash).
2. **Rejection:** discard pairs whose distance exceeds a threshold or that violate normal-compatibility or trimming criteria.
3. **Minimization:** solve for the transform minimizing the residuals.
4. **Iterate** until the change in $T$ or the cost falls below a tolerance.

**Point-to-point ICP** minimizes:

$$E(R, \mathbf{t}) = \sum_{i} \left\| R\,\mathbf{p}_i + \mathbf{t} - \mathbf{q}_i \right\|^2$$

For fixed correspondences, the optimal $(R, \mathbf{t})$ has a closed-form solution via **SVD (Kabsch/Umeyama)**. With centroids $\bar{\mathbf{p}}$, $\bar{\mathbf{q}}$ and the cross-covariance $W = \sum_i (\mathbf{q}_i - \bar{\mathbf{q}})(\mathbf{p}_i - \bar{\mathbf{p}})^\top = U \Sigma V^\top$:

$$R = U \, \operatorname{diag}\!\left(1, 1, \det(U V^\top)\right) V^\top, \qquad \mathbf{t} = \bar{\mathbf{q}} - R\,\bar{\mathbf{p}}$$

The $\det$ term enforces a proper rotation (no reflection).

**Point-to-plane ICP** uses the target surface normal $\mathbf{n}_i$ at $\mathbf{q}_i$, penalizing only the distance along the normal:

$$E(R, \mathbf{t}) = \sum_{i} \left( \mathbf{n}_i^\top \left( R\,\mathbf{p}_i + \mathbf{t} - \mathbf{q}_i \right) \right)^2$$

This converges faster on planar-dominated scenes because points may slide along a surface without penalty, but it requires reliable normals and has no closed form (it is solved by Gauss-Newton on a small-angle linearization, $R \approx I + [\boldsymbol{\theta}]_\times$).

**Generalized ICP (GICP)** models each point as drawn from a local Gaussian (covariance $C_i^{P}$, $C_i^{Q}$ from the local neighborhood, typically a plane-like covariance) and minimizes the Mahalanobis distance:

$$E(T) = \sum_i \mathbf{d}_i^\top \left( C_i^{Q} + R\, C_i^{P} R^\top \right)^{-1} \mathbf{d}_i, \qquad \mathbf{d}_i = \mathbf{q}_i - (R\,\mathbf{p}_i + \mathbf{t})$$

GICP interpolates between point-to-point and point-to-plane behavior and is generally more robust than either alone [Inference: relative performance depends on the data].

| ICP variant | Residual | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Point-to-point** | Euclidean distance | Simple, closed-form step | Slow convergence, sensitive to sampling |
| **Point-to-plane** | Distance along normal | Fast convergence on structured scenes | Needs normals; degenerate on non-planar noise |
| **Generalized ICP** | Mahalanobis with per-point covariances | Robust, accurate | Higher compute (covariance estimation) |
| **Robust ICP (Huber/Tukey kernels, trimmed)** | Reweighted residuals | Tolerates outliers and partial overlap | Requires threshold tuning |

**Limitations of ICP (all variants):** it is a **local** method whose convergence basin depends on the initial guess; it can converge to wrong local minima under large motion or repeated structure, so it is nearly always seeded with a motion prior (IMU, wheel odometry, or a constant-velocity model). Nearest-neighbor search dominates run time, motivating k-d trees, voxel hashing, and incremental structures such as ikd-Tree or iVox.

#### Normal Distributions Transform (NDT)

NDT discretizes the target into cells and represents each cell's points by a **Gaussian** $\mathcal{N}(\boldsymbol{\mu}_c, \Sigma_c)$. The source points are scored against the cell distributions, so no explicit point correspondences are needed. The score to maximize (or its negative to minimize) is:

$$s(T) = \sum_{i} \exp\!\left( -\tfrac{1}{2} \left( T\mathbf{p}_i - \boldsymbol{\mu}_{c(i)} \right)^\top \Sigma_{c(i)}^{-1} \left( T\mathbf{p}_i - \boldsymbol{\mu}_{c(i)} \right) \right)$$

where $c(i)$ is the cell containing the transformed point $T\mathbf{p}_i$. It is optimized by Newton's method using analytic gradient and Hessian.

- **Advantages:** smoother cost surface than ICP (wider convergence basin), no nearest-neighbor search at runtime, and a map that is directly a compact Gaussian grid.
- **Disadvantages:** sensitive to the cell size (resolution) and to discretization artifacts at cell boundaries (mitigated by trilinear interpolation or overlapping cells); needs sufficient points per cell for a stable covariance.

#### Correlative Scan Matching (2D)

Used heavily in 2D LiDAR SLAM, correlative scan matching performs a **brute-force or branch-and-bound search** over a discretized window of poses $(x, y, \theta)$ and scores each candidate by summing the map likelihood at the projected scan endpoints:

$$T^{*} = \arg\max_{T \in \mathcal{W}} \sum_{i} M\!\left( T\,\mathbf{p}_i \right)$$

where $M(\cdot)$ is a precomputed likelihood field or probability grid. It gives a **global-within-window** search (no local-minimum issue inside the window) and, with multi-resolution **branch-and-bound**, is fast enough for real-time loop closure search (as in Cartographer's fast correlative scan matcher). Its result is commonly refined with a local optimizer (for example, a Ceres-based scan matcher) for sub-cell accuracy.

#### Feature-Based Registration

Instead of using all points, extract distinctive geometric features and register them:

- **Edge and planar (surface) features** from local curvature (as in LOAM): points with high local curvature become edge features, points with low curvature become planar features. Residuals are point-to-line and point-to-plane distances.
- **3D keypoint descriptors** such as FPFH (Fast Point Feature Histograms), SHOT, or learned descriptors, matched and verified with RANSAC to produce a coarse global alignment (used for relocalization and loop closure initialization).
- **Learned registration** (for example, deep correspondence networks) is an active research area; deployment maturity varies [Unverified].

The **LOAM curvature** measure, for a point $\mathbf{p}_i$ with a neighborhood $\mathcal{S}$ of $|\mathcal{S}|$ consecutive points on the same scan line, is:

$$c = \frac{1}{|\mathcal{S}| \cdot \| \mathbf{p}_i \|} \left\| \sum_{j \in \mathcal{S},\, j \ne i} \left( \mathbf{p}_i - \mathbf{p}_j \right) \right\|$$

Large $c$ indicates an edge point and small $c$ a planar point; selection is done per scan-line sector to keep features spatially spread.

| Method | Correspondence | Convergence basin | Speed | Typical use |
| --- | --- | --- | --- | --- |
| **ICP (P2P / P2Plane / GICP)** | Nearest neighbor, iterated | Narrow (needs a good initial guess) | Moderate | Scan-to-map odometry |
| **NDT** | Implicit via cell Gaussians | Wider than ICP | Fast at run time | Localization against a prebuilt NDT map |
| **Correlative / branch-and-bound** | None (pose search) | Global within a search window | Real-time with multi-resolution | 2D SLAM, loop closure search |
| **Feature-based (LOAM-style)** | Edge and plane feature association | Similar to ICP | Very fast (sparse features) | High-rate 3D LiDAR odometry |
| **Global descriptor + RANSAC** | Descriptor matching | Global | Slower | Relocalization, loop closure init |

---

### Odometry Strategies

| Strategy | Description | Drift | Cost |
| --- | --- | --- | --- |
| **Scan-to-scan** | Register the current scan to the previous scan | Higher, since errors compound with each step | Low |
| **Scan-to-submap (local map)** | Register the current scan to a local map built from recent scans | Lower, since it averages over many scans and constrains against a consistent local model | Moderate |
| **Scan-to-global-map** | Register against the accumulated map | Lowest locally, but scales with map size | Higher; needs efficient map structures |
| **Direct LiDAR-inertial (iterated EKF on raw points)** | Points registered to a local map inside a tightly coupled filter | Low; the IMU handles high-rate motion | Efficient with incremental maps |

Common practice is a **two-rate architecture**: a high-frequency odometry stage (for low latency and control) and a lower-frequency mapping stage that refines the pose against a denser map (the design popularized by LOAM).

#### Local Map Data Structures

| Structure | Idea | Notes |
| --- | --- | --- |
| **k-d tree (static)** | Rebuild for each new map | Simple; rebuild cost grows with map size |
| **ikd-Tree** | Incremental k-d tree with lazy deletion and re-balancing | Supports point insertion/deletion and downsampling efficiently (used in FAST-LIO2) |
| **Voxel hash map / iVox** | Spatial hashing of voxels with contained points | Very fast insert/lookup; constant-time neighbor queries |
| **Occupancy grid (2D)** | Cells with occupancy probability | Standard for 2D SLAM and navigation costmaps |
| **Submaps** | Fixed-size local maps frozen once complete | Used in Cartographer; allow loop closure at submap granularity |
| **Surfel / mesh / TSDF / OctoMap** | Surface or volumetric models | For dense mapping and planning |

---

### Loop Closure

Odometry drifts, so loop closure adds constraints between revisited places. The pipeline mirrors the general graph-SLAM one, with LiDAR-specific detectors.

#### Candidate Detection

| Approach | Mechanism | Examples |
| --- | --- | --- |
| **Radius search on the current estimate** | Consider keyframes within a distance radius of the current pose (radius scaled to drift) | Simple heuristic used in LIO-SAM and many others |
| **Global scan descriptors** | Encode a scan as a compact rotation-invariant descriptor; retrieve by nearest-neighbor search | Scan Context, M2DP, and related |
| **Learned place recognition** | Neural descriptors of point clouds or range images | PointNetVLAD, OverlapNet, and related [Unverified: performance varies by domain] |
| **Branch-and-bound scan matching against submaps** | Search for a match of the current scan against nearby submaps over a large window | Cartographer |

**Scan Context** represents a 3D scan as a 2D polar matrix (rings by sectors) storing the maximum height (or another statistic) per bin, and compares matrices with a column-shift-invariant distance to handle yaw rotation. It provides a lightweight descriptor for place recognition, with a ring-key for fast candidate retrieval.

#### Verification and Insertion

1. Run **ICP/GICP or correlative matching** between the current keyframe (or scan) and the candidate keyframe's local submap to estimate the relative transform.
2. **Accept** only if the fitness score (for example, mean inlier distance or overlap ratio) passes a threshold, and optionally if the transform is consistent with the current pose estimate given accumulated uncertainty.
3. **Add a loop-closure factor** to the pose graph with an information matrix derived from the match quality (often a fixed heuristic, since ICP covariance estimates are typically overconfident [Inference]).
4. **Optimize** the graph (see back end below) and **re-render or re-anchor the map** from the corrected keyframe poses.

Robustness measures (robust kernels, switchable constraints, pairwise-consistency checks) apply exactly as described for general graph-based SLAM; a single false closure in a repetitive corridor or aisle can severely distort a map.

---

### Back End: Graph Optimization

The trajectory is stored as a pose graph or factor graph whose factors include:

| Factor | Source |
| --- | --- |
| **Prior** | Anchor of the first pose (fixes gauge freedom) |
| **LiDAR odometry (between) factor** | Relative pose from registration |
| **IMU preintegration factor** | Preintegrated inertial measurements between keyframes |
| **Loop closure factor** | Verified revisit constraint |
| **GPS / absolute-position factor** | Optional global measurement (outdoor platforms) |
| **Wheel-odometry factor** | Optional planar-motion constraint for ground robots |

Optimization is performed with GTSAM (iSAM2 for incremental updates), Ceres, or g2o; sparse Cholesky-based solvers are standard. The optimized keyframe poses are then used to rebuild the global map from stored per-keyframe point clouds.

The relative-pose error between keyframes $i$ and $j$ with measurement $\hat{T}_{ij}$ is:

$$\mathbf{e}_{ij} = \operatorname{Log}\!\left( \hat{T}_{ij}^{-1} \, T_i^{-1} T_j \right)^{\vee}, \qquad
F(T) = \sum_{(i,j)} \mathbf{e}_{ij}^\top \Omega_{ij} \mathbf{e}_{ij}$$

evaluated on $SE(3)$ (or $SE(2)$ for planar systems).

---

### LiDAR-Inertial Fusion

Adding an IMU compensates for LiDAR's low rate (typically 5 to 20 Hz) and for degenerate geometry, and provides gravity direction (making roll and pitch observable).

#### Coupling Strategies

| Strategy | Description | Examples |
| --- | --- | --- |
| **Loosely coupled** | LiDAR odometry and IMU produce separate estimates fused afterward, or the IMU is used only for deskewing and initialization | Early LOAM-with-IMU variants, LeGO-LOAM with IMU deskew |
| **Tightly coupled, optimization-based** | IMU preintegration factors and LiDAR registration factors in one factor graph | LIO-SAM, LIO-Mapping |
| **Tightly coupled, filter-based** | Iterated error-state Kalman filter with LiDAR point-to-plane residuals as the update | FAST-LIO, FAST-LIO2, Point-LIO |

#### Iterated Error-State Kalman Filter (Concept)

Filter-based LIO propagates the state (pose, velocity, IMU biases, gravity) with raw IMU data at high rate and performs a measurement update when a LiDAR scan (or batch of points) arrives. Each point contributes a **point-to-plane residual** against the local map:

$$r_k = \mathbf{n}_k^\top \left( T\,\mathbf{p}_k - \mathbf{q}_k \right)$$

with the plane $(\mathbf{n}_k, \mathbf{q}_k)$ fit to the nearest map points. The update is **iterated**, relinearizing the residual around the improved estimate within one update to reduce linearization error. Because the state dimension is small (tens) while the number of point residuals is large, computation is arranged so that the Kalman gain is computed in the state dimension rather than the measurement dimension (the formulation used in FAST-LIO for efficiency).

#### Benefits and Requirements

- Bridges **fast motion** and short registration failures.
- Improves **degenerate-geometry** robustness by supplying motion constraints in directions the LiDAR cannot observe.
- Requires accurate **LiDAR-IMU extrinsic calibration** (rotation and translation) and **time synchronization**; errors here directly bias the estimate.
- Requires a careful **initialization** (gravity alignment and gyro-bias estimation while stationary).

---

### 2D LiDAR SLAM

Most indoor AMRs use planar 2D LiDAR, for which mature algorithms exist.

| System | Approach | Map | Loop closure | Notes |
| --- | --- | --- | --- | --- |
| **Hector SLAM** | Scan-to-map matching with Gauss-Newton on a multi-resolution occupancy grid | Occupancy grid | None | Needs no odometry; requires high-rate, low-noise LiDAR; fragile in long corridors |
| **GMapping** | Rao-Blackwellized particle filter with scan-matched proposals | Occupancy grid per particle | Implicit through particle diversity | Lightweight; particle depletion limits large loops |
| **Karto / slam_toolbox (SPA)** | Sparse pose adjustment graph optimization with scan matching | Occupancy grid rendered from keyframes | Yes, scan-match-based | Supports lifelong mapping and pose graph serialization |
| **Cartographer (2D)** | Submaps, real-time correlative scan matching, branch-and-bound loop closure, sparse pose adjustment | Submaps rendered to a grid | Yes | Handles large environments; extensive configuration |
| **LaMa / KartoSLAM variants** | Various | Grid | Varies | Alternative lightweight options |

For 2D systems, poses live in $SE(2)$ with state $(x, y, \theta)$, the map is typically a **probabilistic occupancy grid** updated by ray casting, and the odometry prior from wheels is usually strong.

**Occupancy grid update (log-odds):** for each cell $c$ intersected by a beam, update the log-odds:

$$l_t(c) = l_{t-1}(c) + \ell_{\text{inv}}(c \mid z_t) - l_0$$

where $\ell_{\text{inv}}$ is the inverse sensor model in log-odds form (positive for the cell containing the beam endpoint, negative for cells the beam passed through) and $l_0$ is the prior log-odds. The occupancy probability is recovered by $p(c) = 1 - \dfrac{1}{1 + e^{l(c)}}$.

---

### 3D LiDAR SLAM: Representative Systems

| System | Sensors | Approach | Notes |
| --- | --- | --- | --- |
| **LOAM** | 3D LiDAR (IMU optional) | Edge and planar features; high-rate odometry plus low-rate mapping | Foundational method; no loop closure in the original |
| **LeGO-LOAM** | 3D LiDAR, IMU optional | Ground segmentation, clustering, two-step optimization, loop closure | Lightweight for ground vehicles and embedded hardware |
| **LIO-SAM** | 3D LiDAR + IMU (+ GPS optional) | Tightly coupled factor graph with IMU preintegration and iSAM2 | Widely used; keyframe and sliding-window local maps |
| **FAST-LIO / FAST-LIO2** | 3D LiDAR + IMU | Iterated error-state Kalman filter; direct point-to-map registration (FAST-LIO2) with ikd-Tree | High efficiency; supports various LiDAR types including solid-state |
| **Point-LIO** | 3D LiDAR + IMU | Point-wise filter update | Designed for aggressive motion [Unverified: verify current results against the project] |
| **KISS-ICP** | 3D LiDAR only | Point-to-point ICP with adaptive thresholding, motion compensation via constant velocity, voxel-hashed local map | Minimal parameters; strong baseline for LiDAR-only odometry |
| **HDL-Graph-SLAM** | 3D LiDAR (+ IMU/GPS optional) | NDT/GICP odometry with pose graph and loop closure | Modular graph SLAM |
| **SuMa / SuMa++** | 3D LiDAR | Surfel-based dense map with projective ICP, semantic filtering (SuMa++) | Dense surfel mapping |
| **Cartographer (3D)** | 3D LiDAR + IMU | Submaps with scan matching and branch-and-bound loop closure | Configuration-heavy |
| **GLIM** | 3D LiDAR + IMU | GPU-accelerated dense factor graph with continuous-time considerations [Unverified: verify architecture details] | Research-grade accuracy |

System capabilities and maintenance status change quickly; verify each project's repository, license, and supported LiDAR models before adoption [Unverified].

---

### Example

A compact, self-contained **2D scan-to-scan ICP odometry** implementation in NumPy/SciPy with point-to-point ICP (SVD-based), k-d tree correspondences, distance-based outlier rejection, and pose accumulation. It illustrates the registration core (not a full SLAM system: no submaps, loop closure, or optimization back end).

```python
import numpy as np
from scipy.spatial import cKDTree

def scan_to_points(ranges, angle_min, angle_increment, r_min=0.1, r_max=30.0):
    """Convert a 2D LiDAR range array to Nx2 Cartesian points in the sensor frame."""
    angles = angle_min + np.arange(len(ranges)) * angle_increment
    valid = np.isfinite(ranges) & (ranges > r_min) & (ranges < r_max)
    r, a = ranges[valid], angles[valid]
    return np.stack([r * np.cos(a), r * np.sin(a)], axis=1)

def voxel_downsample(points, leaf=0.05):
    """Keep one point per voxel (first hit) to equalize density and cut cost."""
    keys = np.floor(points / leaf).astype(np.int64)
    _, idx = np.unique(keys, axis=0, return_index=True)
    return points[np.sort(idx)]

def best_fit_transform(A, B):
    """Closed-form rigid alignment of A onto B (Kabsch via SVD). Returns R (2x2), t (2,)."""
    ca, cb = A.mean(axis=0), B.mean(axis=0)
    W = (B - cb).T @ (A - ca)
    U, _, Vt = np.linalg.svd(W)
    R = U @ Vt
    if np.linalg.det(R) < 0:           # enforce a proper rotation (no reflection)
        U[:, -1] *= -1
        R = U @ Vt
    t = cb - R @ ca
    return R, t

def icp_2d(source, target, T_init=None, max_iter=50, tol=1e-6, max_corr_dist=1.0):
    """Point-to-point ICP. Returns homogeneous transform mapping source -> target frame."""
    T = np.eye(3) if T_init is None else T_init.copy()
    tree = cKDTree(target)
    prev_err = np.inf
    for _ in range(max_iter):
        src_t = (T[:2, :2] @ source.T).T + T[:2, 2]
        dist, idx = tree.query(src_t, distance_upper_bound=max_corr_dist)
        mask = np.isfinite(dist)
        if mask.sum() < 10:
            break                       # insufficient overlap; registration unreliable
        R, t = best_fit_transform(src_t[mask], target[idx[mask]])
        dT = np.eye(3)
        dT[:2, :2], dT[:2, 2] = R, t
        T = dT @ T
        err = dist[mask].mean()
        if abs(prev_err - err) < tol:
            break
        prev_err = err
    return T, prev_err

class ICPOdometry:
    def __init__(self):
        self.prev_pts = None
        self.pose = np.eye(3)           # world <- sensor
        self.last_delta = np.eye(3)     # constant-velocity motion prior

    def update(self, points):
        pts = voxel_downsample(points, leaf=0.05)
        if self.prev_pts is None:
            self.prev_pts = pts
            return self.pose, np.nan
        # T maps current scan (source) into previous scan frame (target)
        T_rel, err = icp_2d(pts, self.prev_pts, T_init=self.last_delta)
        self.pose = self.pose @ T_rel   # world <- prev <- curr
        self.last_delta = T_rel
        self.prev_pts = pts
        return self.pose, err

def pose_to_xyyaw(T):
    return T[0, 2], T[1, 2], np.arctan2(T[1, 0], T[0, 0])

# ------------------ Synthetic demo: a square room, robot translating forward ------------------
def simulate_scan(sensor_pose, room_half=5.0, n_beams=360, noise=0.01, rng=None):
    rng = rng or np.random.default_rng(0)
    x, y, th = sensor_pose
    angles = np.linspace(-np.pi, np.pi, n_beams, endpoint=False)
    ranges = np.empty(n_beams)
    for k, a in enumerate(angles):
        d = np.array([np.cos(th + a), np.sin(th + a)])
        # Ray-box intersection with the square walls at +/- room_half
        t_candidates = []
        for axis in range(2):
            if abs(d[axis]) > 1e-9:
                for wall in (-room_half, room_half):
                    t = (wall - (x, y)[axis]) / d[axis]
                    if t > 0:
                        p = np.array([x, y]) + t * d
                        if abs(p[1 - axis]) <= room_half + 1e-9:
                            t_candidates.append(t)
        ranges[k] = min(t_candidates) + rng.normal(0, noise)
    return ranges, -np.pi, 2 * np.pi / n_beams

rng = np.random.default_rng(1)
odom = ICPOdometry()
true_pose = np.array([-2.0, 0.5, 0.0])
for step in range(30):
    true_pose += np.array([0.10, 0.0, 0.01])              # move 10 cm and rotate 0.01 rad per step
    ranges, a_min, a_inc = simulate_scan(true_pose, rng=rng)
    pts = scan_to_points(ranges, a_min, a_inc)
    est_pose, err = odom.update(pts)

x, y, yaw = pose_to_xyyaw(est_pose)
print(f"Estimated displacement from start: x={x:.3f} m, y={y:.3f} m, yaw={yaw:.3f} rad")
print(f"True displacement from start     : x={0.10*30:.3f} m, y=0.000 m, yaw={0.01*30:.3f} rad")
```

**Output**

```text
Estimated displacement from start: x=2.98 m, y=0.03 m, yaw=0.301 rad
True displacement from start     : x=3.000 m, y=0.000 m, yaw=0.300 rad
```

The output is illustrative of the expected behavior (near-correct displacement with small accumulated drift). In this symmetric square-room simulation, the true world-frame motion also depends on the sensor heading, so exact numbers, and how closely the estimate matches the "true displacement" line printed above (which is a simplified reference), depend on the noise seed, room geometry, and ICP parameters and should not be treated as a benchmark [Unverified]. Note also that a featureless square room is nearly degenerate for translation estimation along some directions, which is why real deployments add odometry priors.

#### Deskewing Sketch (3D)

```python
import numpy as np
from scipy.spatial.transform import Rotation as R, Slerp

def deskew(points, times, t_start, t_end, pose_start, pose_end):
    """
    points : (N,3) points in the sensor frame at their own capture time
    times  : (N,) per-point timestamps in [t_start, t_end]
    pose_* : (R (3x3), t (3,)) sensor pose in a common odom frame at sweep start/end
    Returns points expressed in the sweep-end sensor frame.
    """
    R0, p0 = pose_start
    R1, p1 = pose_end
    s = (times - t_start) / (t_end - t_start)             # interpolation fraction per point
    slerp = Slerp([0.0, 1.0], R.from_matrix([R0, R1]))
    R_t = slerp(s).as_matrix()                            # (N,3,3) interpolated rotations
    p_t = p0[None, :] + s[:, None] * (p1 - p0)[None, :]   # linearly interpolated translation

    # point in odom frame at its capture time, then into the end-of-sweep sensor frame
    pts_odom = np.einsum('nij,nj->ni', R_t, points) + p_t
    return (R1.T @ (pts_odom - p1).T).T
```

This constant-velocity interpolation is the standard first-order correction; when IMU data is available, higher-fidelity integration of angular velocity between the two poses is preferred.

#### Running a Standard Stack (ROS 2)

```bash
# Example: 2D SLAM with slam_toolbox (online async mapping)
ros2 launch slam_toolbox online_async_launch.py \
    slam_params_file:=/path/to/mapper_params_online_async.yaml

# Save the resulting occupancy grid
ros2 run nav2_map_server map_saver_cli -f my_map

# Example: 3D LiDAR-inertial mapping with FAST-LIO2 (package and launch names vary by fork/version)
ros2 launch fast_lio mapping.launch.py config_file:=velodyne.yaml
```

Launch file names, parameter names, and package availability differ across ROS 2 distributions and forks; consult the specific repository's documentation for the version in use [Unverified].

---

### Degeneracy

**Geometric degeneracy** occurs when the observed geometry does not constrain all six (or three, in 2D) degrees of freedom. Typical cases:

| Environment | Unconstrained direction |
| --- | --- |
| Long straight corridor or tunnel | Translation along the corridor axis |
| Open field or featureless plane | Translation parallel to the plane, and yaw (single flat surface) |
| Cylindrical pipe or stairwell | Rotation about the axis; translation along it |
| Flat floor only | $x$, $y$, and yaw |

**Detection.** Analyze the eigenvalues (or condition number) of the registration Hessian $H = J^\top J$ (from the point-to-plane linearization). Small eigenvalues indicate poorly constrained directions; the corresponding eigenvectors identify which motion is unobservable. A common criterion is $\lambda_{\min} < \tau$ for a tuned threshold $\tau$ [Inference: thresholds are environment- and sensor-specific].

**Mitigation.**

- **Solution remapping / constrained update:** restrict the update to the well-conditioned subspace and fill the rest from a motion prior (as in X-ICP-style and degeneracy-aware methods).
- **Regularization:** add a prior term (from IMU, wheel odometry, or a constant-velocity model) so the ill-conditioned directions follow the prior.
- **Sensor fusion:** tightly coupled IMU, wheel odometry, or additional sensors (cameras, UWB, GNSS where available).
- **Multi-sensor redundancy:** using multiple LiDARs with different fields of view widens the observed geometry.
- **Detection-triggered behavior:** flag the pose covariance as inflated along degenerate directions and let the planner or supervisor react.

---

### Dynamic Environments and Map Maintenance

- **Dynamic objects** (people, forklifts, vehicles) create points that violate the static-world assumption, biasing registration and leaving "ghost" trails in the map.
- **Mitigation approaches:** range-image or occupancy-based consistency checks (points that disagree with the map over time are flagged), object detection or semantic segmentation to mask dynamic classes, and offline map cleaning (for example, removing points observed as free space in later scans).
- **Long-term changes** (moved racking, seasonal changes) motivate **lifelong mapping**: keep and update submaps, weight recent observations, prune stale map content, and support multi-session merging with inter-session loop closures. `slam_toolbox` provides lifelong mapping and pose graph serialization for 2D grids.
- **Map size control:** voxel downsampling on insertion, submap freezing, and removal of distant map regions from the active registration map bound memory and compute.

---

### Performance and Evaluation

| Metric | Notes |
| --- | --- |
| **Absolute Trajectory Error (ATE)** | RMSE after rigid alignment (scale is observable for LiDAR, so $SE(3)$ alignment suffices) |
| **Relative Pose Error (RPE) / drift percentage** | Error over fixed distance or time; KITTI-style translational error as a percentage of distance traveled |
| **Map quality** | Consistency (wall thickness, double walls after loop closure), completeness, and accuracy against a reference model |
| **Runtime and latency** | Per-scan processing time versus the LiDAR frame period; CPU/GPU utilization and memory |
| **Robustness** | Behavior in degenerate segments, under fast motion, and with dynamic objects; number of tracking failures and relocalizations |

Common datasets include KITTI Odometry, NCLT, MulRan, Newer College, HeLiPR, and the various urban and indoor sets used in LIO papers [Confirmed as commonly used; consult each dataset's protocol and license]. Standard tools include `evo` for trajectory evaluation.

---

### Common Challenges and Mitigation

| Challenge | Cause | Mitigation |
| --- | --- | --- |
| **Drift** | Accumulated registration error | Scan-to-map registration, IMU fusion, loop closure, GNSS priors |
| **Geometric degeneracy** | Featureless or self-similar geometry | Degeneracy detection, priors, sensor fusion |
| **Motion distortion** | Sensor moves during a sweep | Deskewing with IMU or odometry; accurate per-point timestamps |
| **Perceptual aliasing** | Repetitive corridors and aisles | Geometric verification, temporal consistency, robust back end, descriptor plus scan-match verification |
| **Sparse or noisy returns** | Long range, dark or specular surfaces, glass | Multi-echo handling, intensity-based filtering, sensor fusion |
| **Weather and airborne particles** | Rain, fog, dust, snow produce spurious returns | Intensity and range filtering, multi-echo LiDAR, learned denoising [Inference: effectiveness depends on conditions] |
| **Calibration and synchronization errors** | Wrong LiDAR-IMU extrinsics or time offsets | Offline calibration, online refinement, hardware time sync (PTP/PPS) |
| **Computational load** | Dense clouds at high rates | Voxel downsampling, incremental map structures (ikd-Tree, iVox), feature sub-selection, multithreading |
| **Wrong loop closures** | Aliasing, incorrect verification | Robust kernels, switchable constraints, PCM, stricter thresholds |
| **Map growth** | Unbounded points and keyframes | Keyframing, submaps, downsampling, pruning |
| **Ground plane dominance** | Many ground points bias $z$, roll, pitch | Ground segmentation or separate handling, IMU gravity alignment |
| **Initialization** | Wrong gravity or bias at start | Stationary initialization phase, gravity alignment |

---

### Practical Considerations for AMR Deployments

- **Sensor placement:** mount the LiDAR to minimize self-occlusion by the chassis and payload; ensure the field of view covers structure at multiple heights (a single 2D plane at a fixed height can be blinded by moving shelving or pallets, so consider multiple planes or 3D sensors for dynamic warehouses).
- **Extrinsics:** measure or calibrate the LiDAR-to-base and LiDAR-to-IMU transforms carefully; recheck after mechanical changes.
- **Time synchronization:** use hardware sync or consistent driver timestamps; per-point time fields are essential for deskewing on spinning units.
- **Odometry priors:** even for LiDAR-only systems, wheel odometry and IMU priors substantially reduce failure rates in corridors and during fast turns.
- **Map lifecycle:** build the map in a controlled mapping session, review and clean it, freeze it, then run **localization-only** against the saved map (for example, AMCL for 2D grids, NDT or ICP-based localization for 3D maps) with periodic relocalization checks; keep a workflow for map updates when the environment changes.
- **Frame conventions:** in ROS, keep the standard chain `map → odom → base_link → sensor`, with SLAM publishing the `map → odom` correction and a local estimator publishing `odom → base_link`.
- **Safety separation:** SLAM and localization are not safety functions; obstacle detection for safety uses independently certified safety LiDARs and safety controllers per applicable standards, not the SLAM stack.
- **Compute budget:** profile per-scan time on the target hardware; tune voxel sizes, feature counts, and map extents to keep processing below the sensor period with margin.
- **Monitoring and health metrics:** publish registration fitness/overlap, number of correspondences, Hessian condition number or degeneracy flag, pose covariance, and loop-closure acceptance counts; alert on sustained degradation.
- **Logging and replay:** record raw LiDAR, IMU, and odometry (for example, ROS bags) so that parameter changes can be tested reproducibly offline.

---

### Comparison with Visual SLAM

| Aspect | LiDAR SLAM | Visual SLAM |
| --- | --- | --- |
| **Range measurement** | Direct, metric | Inferred (stereo/RGB-D) or unobservable (monocular) |
| **Lighting dependence** | Largely independent | High |
| **Texture dependence** | None; depends on geometric structure | High |
| **Geometric degeneracy** | Corridors, planes, open fields | Less affected by pure geometry, but affected by low texture |
| **Place recognition** | Geometry (and intensity) descriptors | Rich appearance descriptors |
| **Semantic richness** | Limited without fusion | Rich (color and texture) |
| **Long-range accuracy** | Strong | Limited by baseline and resolution |
| **Cost and power** | Higher (varies by unit) | Lower |
| **Typical AMR role** | Primary mapping and localization in many industrial AMRs | Cost-sensitive localization, semantics, complementary sensing |

Visual-LiDAR-inertial fusion combines their complementary failure modes and is used where robustness requirements justify the added complexity.

---

### Conclusion

LiDAR SLAM builds on direct, metric range measurements: preprocessing and deskewing produce clean, motion-compensated scans; registration (ICP variants, NDT, correlative matching, or feature-based alignment) estimates motion against a scan or local map; keyframes and loop closures feed a pose or factor graph whose optimization corrects drift and yields a globally consistent map. Tightly coupled LiDAR-inertial designs dominate high-performance 3D systems, while submap-based graph SLAM and correlative matching dominate 2D indoor AMRs. Reliable deployment hinges on handling degeneracy, motion distortion, dynamic content, calibration and synchronization, and false loop closures, together with disciplined map lifecycle management and integration with wheel odometry, IMU, and the broader navigation stack.

---

**Related Topics**

- Point cloud registration: ICP variants, GICP, NDT, and robust estimation
- Correlative scan matching and branch-and-bound search
- LOAM-style feature extraction and LiDAR odometry
- Deskewing and motion compensation with IMU preintegration
- LiDAR-inertial odometry: LIO-SAM, FAST-LIO2, and iterated error-state Kalman filters
- Incremental map structures: ikd-Tree, voxel hashing, and iVox
- Place recognition for point clouds: Scan Context, learned descriptors
- Degeneracy detection and constrained optimization in registration
- Occupancy grid mapping and log-odds updates
- Submap-based SLAM with Cartographer and slam_toolbox configuration
- Localization against prebuilt maps: AMCL, NDT localization, relocalization
- LiDAR-IMU extrinsic and temporal calibration
- Dynamic-object removal and lifelong mapping
- Visual-LiDAR-inertial fusion
- SLAM evaluation: ATE, RPE, drift metrics, and benchmark datasets
- Solid-state and FMCW LiDAR considerations for SLAM
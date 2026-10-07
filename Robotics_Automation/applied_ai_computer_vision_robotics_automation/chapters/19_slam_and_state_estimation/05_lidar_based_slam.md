## LiDAR Based SLAM


### Overview

LiDAR-based SLAM estimates robot pose and builds a map using direct range measurements from laser scanners rather than camera imagery. LiDAR provides accurate, direct 3D geometric measurements largely invariant to lighting conditions, at the cost of typically higher hardware expense, sparser semantic information, and larger per-scan data volume compared to cameras. LiDAR SLAM shares the same graph-based back-end machinery (see graph based SLAM and pose graph optimization) but relies on distinct front-end techniques for motion estimation and loop closure, centered on point-cloud registration.

### Scan Matching Fundamentals

The core front-end operation in LiDAR SLAM is estimating the relative transform between two point clouds (or a point cloud and the accumulated map) — scan matching.

#### Iterative Closest Point (ICP)

Given a source point cloud $P$ and target point cloud $Q$, ICP alternates:

1. **Correspondence**: for each point in $P$, find its nearest neighbor in $Q$ (typically accelerated via a k-d tree).
2. **Transform estimation**: compute the rigid transform $T$ minimizing:



   $$\sum_i \| T \cdot p_i - q_i \|^2$$

   solved in closed form for point-to-point ICP (via SVD on the cross-covariance matrix), or iteratively for point-to-plane variants.
3. **Apply and repeat**: apply $T$ to $P$ and repeat until convergence (correspondence set stabilizes or error falls below threshold).

**Point-to-plane ICP** minimizes the distance along the target surface normal rather than raw Euclidean distance, generally converging faster and more accurately on structured (planar-rich) environments than point-to-point ICP.

**Generalized ICP (GICP)** models each point's local neighborhood as a small Gaussian distribution (plane-like or surface-like), combining point-to-point and point-to-plane behavior probabilistically, and is widely used as a robust default in modern LiDAR pipelines.

**Limitations**: ICP requires a good initial transform guess to avoid convergence to incorrect local minima (particularly in geometrically repetitive or symmetric environments — e.g., long straight corridors), and provides no explicit uncertainty estimate without additional formulation.

#### Normal Distributions Transform (NDT)

Discretizes the target point cloud into a grid of cells, each modeled as a Gaussian distribution over the points within it (mean, covariance), then optimizes the transform of the source cloud to maximize the summed probability density of transformed source points under these cell-wise Gaussians. NDT avoids explicit point-to-point correspondence search each iteration (replaced by cell lookup), which can be computationally advantageous, and tends to be more robust to sparse or noisy point clouds than raw ICP, at the cost of sensitivity to grid cell resolution.

#### Feature-Based LiDAR Odometry

Rather than matching raw dense point clouds, some methods (notably **LOAM — LiDAR Odometry and Mapping**) extract sparse geometric features — edge points (high local curvature) and planar points (low curvature, flat surfaces) — from each scan, then match these feature sets against the accumulated map using point-to-line and point-to-plane distance metrics. This reduces the point count used per registration by orders of magnitude versus dense ICP, enabling real-time operation, and has become a standard architecture pattern (LOAM, LeGO-LOAM, LIO-SAM and derivatives) in modern LiDAR odometry/SLAM systems.

### LiDAR-Inertial Odometry (LIO)

Analogous to visual-inertial odometry, LiDAR-inertial systems fuse IMU preintegration (see visual SLAM and visual inertial odometry) with LiDAR scan-matching constraints to improve robustness during fast motion or geometrically degenerate scenes (e.g., long featureless corridors, open fields with few planar/edge features — "geometric degeneracy").

- **Tightly-coupled LIO** (e.g., **LIO-SAM, FAST-LIO**) jointly optimizes IMU preintegration factors and LiDAR point-to-plane/point-to-edge factors within a factor-graph or filter framework, sharing the same principled structure as tightly-coupled VIO.
- **FAST-LIO** uses an iterated Kalman filter (rather than factor-graph optimization) with an efficient incremental k-d tree (ikd-Tree) for map management, prioritizing computational efficiency for real-time onboard operation on resource-constrained platforms.
- IMU integration additionally provides motion-distortion correction: because LiDAR scans are acquired over a nonzero rotation period (mechanical spinning LiDARs typically sweep over ~100 ms), the robot's motion during the sweep causes point-cloud distortion; IMU-derived motion estimates allow de-skewing individual points within a scan to their correct relative positions before registration.

### Loop Closure in LiDAR SLAM

- **Geometric verification**: candidate loop closures are typically verified via ICP/NDT alignment between the current scan and the candidate historical scan/submap, accepting the match if alignment converges with sufficiently low residual.
- **Global descriptors**: place recognition over point clouds uses global shape descriptors (e.g., Scan Context, which encodes a bird's-eye-view polar occupancy signature of a scan) to efficiently retrieve loop-closure candidates from a database of prior scans without exhaustive pairwise matching — analogous in role to bag-of-visual-words in visual SLAM but operating on geometric rather than photometric structure.

### Map Representations

- **Point cloud maps**: raw or voxel-downsampled accumulated points; simple but can grow unbounded without voxel-grid filtering or submap management.
- **Occupancy grids (2D or 3D/OctoMap)**: probabilistic occupied/free/unknown cell representation, well suited to 2D ground-robot navigation and standard costmap-based local planning (see local planning and reactive obstacle avoidance).
- **Submap-based representations**: the environment is divided into local submaps (each built from a bounded window of scans), with submap-to-submap loop closures forming the graph structure — reduces the cost of maintaining one giant global point cloud and is standard in large-scale LiDAR SLAM systems (e.g., Cartographer).

### Comparative Table

| Method | Registration Basis | Real-Time Suitability | Robustness to Sparse/Noisy Data | Typical System |
| --- | --- | --- | --- | --- |
| Point-to-point ICP | Dense correspondence | Moderate (dense clouds costly) | Lower | General baseline |
| Point-to-plane ICP | Dense, surface-normal-aware | Moderate-good | Better than point-to-point | Structured indoor environments |
| GICP | Probabilistic plane/point hybrid | Moderate | Good | General-purpose default |
| NDT | Grid-based Gaussian cells | Good | Good on sparse/noisy data | Autonomous driving (e.g., early Autoware) |
| Feature-based (LOAM-style) | Sparse edge/plane features | Excellent | Good in structured scenes | LOAM, LeGO-LOAM, LIO-SAM |
| Tightly-coupled LIO (FAST-LIO) | Features/points + IMU | Excellent | Good, IMU aids degeneracy | FAST-LIO, LIO-SAM |

### Illustration: LiDAR SLAM Front-End Pipeline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300">
\<style\>
.box { fill: #f0f7fb; stroke: #2b6cb0; stroke-width: 2; }
.txt { font-family: Arial, sans-serif; font-size: 12px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
.arrow { stroke: #2b6cb0; stroke-width: 2; marker-end: url(#ah6); fill: none; }
\</style\>
<text x="240" y="20" class="title">LiDAR SLAM Front-End Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="150" height="55" class="box" />
<text x="30" y="83" class="txt">Raw Point Cloud</text>
<text x="30" y="100" class="txt">Scan</text>
<rect x="210" y="60" width="150" height="55" class="box" />
<text x="220" y="83" class="txt">Motion De-Skew</text>
<text x="220" y="100" class="txt">(IMU-based)</text>
<rect x="400" y="60" width="180" height="55" class="box" />
<text x="410" y="83" class="txt">Feature Extraction</text>
<text x="410" y="100" class="txt">(edge / planar points)</text>
<rect x="620" y="60" width="180" height="55" class="box" />
<text x="630" y="83" class="txt">Scan Registration</text>
<text x="630" y="100" class="txt">(ICP / NDT / feature match)</text>
<rect x="400" y="180" width="180" height="55" class="box" />
<text x="410" y="203" class="txt">Local Map / Submap</text>
<text x="410" y="220" class="txt">Update</text>
<rect x="640" y="180" width="180" height="55" class="box" />
<text x="650" y="203" class="txt">Loop Closure</text>
<text x="650" y="220" class="txt">(Scan Context, etc.)</text>
<path d="M170 87 H210" class="arrow" />
<path d="M360 87 H400" class="arrow" />
<path d="M580 87 H620" class="arrow" />
<path d="M710 115 V150 H490 V180" class="arrow" />
<path d="M580 207 H640" class="arrow" />
</svg>

### Mermaid Diagram: LiDAR SLAM Method Selection

```mermaid
flowchart TD
    A[LiDAR sensor data] --> B{Real-time onboard constraints tight?}
    B -->|Yes| C[Feature-based odometry - LOAM-style]
    B -->|No, offline/higher compute available| D[Dense ICP or GICP registration]
    A --> E{IMU available for fusion?}
    E -->|Yes| F{Prioritize efficiency or accuracy?}
    F -->|Efficiency| G[FAST-LIO - iterated KF + ikd-Tree]
    F -->|Accuracy, factor graph| H[LIO-SAM - tightly-coupled factor graph]
    E -->|No, LiDAR only| I[Pure LiDAR odometry - LOAM]
    A --> J{Environment geometrically degenerate - e.g. long corridor?}
    J -->|Yes| K[Rely on IMU / additional sensing to bridge degeneracy]
    J -->|No| L[Standard scan-matching sufficient]
```

### Practical Example: LOAM-Style Feature Extraction and Matching

**Scenario**: A ground robot with a mechanical spinning LiDAR (10 Hz) traversing a structured indoor environment with walls, furniture edges, and flat floors.

1. **Curvature computation**: for each point in a scan line, compute local curvature from neighboring points within the same laser ring; high curvature indicates an edge feature (corners, object boundaries), low curvature indicates a planar feature (walls, floor).
2. **Feature selection**: select the highest-curvature points per scan sector as edge features, and lowest-curvature points as planar features, distributing selection across sectors to avoid clustering.
3. **Odometry estimation**: match extracted edge features to nearby edge lines in the accumulated local map (point-to-line distance) and planar features to nearby planes (point-to-plane distance), solving for the relative transform minimizing combined residuals via nonlinear least-squares.
4. **Mapping**: register the current scan's features into the accumulated map at the estimated pose, and periodically down-sample the map (voxel filtering) to bound growth.
5. **Loop closure (if enabled)**: on returning to a previously visited area, a global descriptor match triggers scan alignment verification, and the resulting constraint feeds into a pose-graph back-end for global correction — structurally the same mechanism described in graph based SLAM.

### Common Pitfalls

- **Geometric degeneracy**: environments lacking sufficient geometric structure in certain directions (long straight corridors, open featureless fields) leave scan matching under-constrained along that axis, causing drift; IMU fusion or supplementary sensing (wheel odometry, GPS) is the standard mitigation. [Inference — degeneracy severity depends on the specific geometry and available feature density]
- **Motion distortion**: failing to de-skew points within a scan for a moving robot introduces systematic geometric error, particularly pronounced during fast rotation; IMU-based or constant-velocity-model de-skewing is standard practice.
- **Poor ICP initialization**: as with general scan matching, ICP-based registration can converge to incorrect local minima without a reasonable initial guess (e.g., from odometry or IMU integration), especially in repetitive/symmetric structures.
- **Map growth without bound**: naive point-cloud accumulation without voxel downsampling or submap management leads to unmanageable memory/compute growth over long-duration operation.

### Related Topics

- Graph based SLAM and pose graph optimization (shared back-end formalism)
- Visual SLAM and visual inertial odometry (analogous camera-based sensor fusion patterns)
- Occupancy grid mapping and 3D map representations (OctoMap)
- Loop closure detection and place recognition for point-cloud data
- Sensor fusion architectures combining LiDAR, camera, IMU, and wheel odometry
- Multi-sensor calibration (LiDAR-IMU, LiDAR-camera extrinsics)
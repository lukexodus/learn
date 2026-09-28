## SLAM (Simultaneous Localization and Mapping)


### Overview

SLAM addresses the joint problem of a robot building a map of an unknown environment while simultaneously estimating its own pose within that map, using only its own sensor data and motion — without relying on an externally provided map or global positioning reference. SLAM is fundamentally a chicken-and-egg estimation problem: an accurate map requires knowing the robot's pose at each measurement, while accurate localization (as covered in localization techniques) requires already having a map, and SLAM solves both simultaneously and recursively.

**Key Points**

- SLAM is required whenever a robot must operate in an environment with no pre-existing map, or where the map itself may need continuous updating (e.g., changing warehouse layouts).
- The core theoretical formulation is a joint probability distribution over the entire robot trajectory and the map, conditioned on all control inputs and sensor measurements:

$$p(\mathbf{x}_{1:t}, m \mid \mathbf{z}_{1:t}, \mathbf{u}_{1:t})$$

- The central computational challenge is that the number of variables (robot poses over time plus all map features/cells) grows unboundedly, and errors in early pose estimates propagate into the map, which then feeds back into future localization — necessitating strategies to bound and correct accumulated drift.

### The SLAM Problem Formulation

SLAM implementations are generally categorized by two design choices: the **map representation** (feature-based/landmark maps vs. dense/grid-based maps) and the **estimation backend** (filtering-based vs. graph-based/optimization-based).

**Full SLAM vs. Online SLAM**

- **Full SLAM**: estimates the entire trajectory $\mathbf{x}_{1:t}$ jointly with the map $m$ — this is the formulation underlying graph-based SLAM.
- **Online SLAM**: estimates only the current pose $\mathbf{x}_t$ jointly with the map, marginalizing out past poses — this is the formulation underlying filtering-based approaches (EKF-SLAM, particle-filter SLAM).

```mermaid
flowchart TD
    A[SLAM Problem] --> B[Map Representation]
    A --> C[Estimation Backend]
    B --> D[Feature/Landmark-based]
    B --> E[Dense/Grid-based]
    B --> F[Pose Graph + Point Cloud submaps]
    C --> G[Filtering: EKF-SLAM, FastSLAM]
    C --> H[Graph-based / Optimization: Graph SLAM, Bundle Adjustment]
```

### EKF-SLAM

EKF-SLAM extends the Extended Kalman Filter to jointly estimate the robot pose and the positions of all observed landmarks within a single augmented state vector and covariance matrix.

**State Vector**

$$\mathbf{y}_t = \begin{bmatrix} \mathbf{x}_t \\ m_1 \\ m_2 \\ \vdots \\ m_n \end{bmatrix}$$

where $\mathbf{x}_t$ is the robot pose and $m_1, \ldots, m_n$ are estimated landmark positions. The full covariance matrix $\boldsymbol{\Sigma}$ has dimension $(3 + 2n) \times (3 + 2n)$ for a 2D robot pose plus $n$ 2D landmarks, and critically includes off-diagonal cross-correlation terms between the robot pose and every landmark, and between landmarks themselves — these correlations are what allow observing one landmark to improve the estimate of others via the shared pose estimate.

**Algorithm Outline**

1. **Prediction**: propagate the robot pose portion of the state and covariance using the motion model (landmark estimates are assumed static and unaffected by robot motion).
2. **Data Association**: match each new sensor observation to an existing landmark in the map, or flag it as a new landmark.
3. **Update**: for each associated observation, apply the standard EKF correction step, updating the robot pose, the observed landmark's estimate, and all cross-correlation terms.
4. **Landmark Initialization**: for observations flagged as new, augment the state vector and covariance with the new landmark's initial estimate.

**Key Points**

- **Computational complexity is $O(n^2)$ per update** (due to the dense covariance matrix growing with landmark count), making EKF-SLAM impractical for maps with a large number of landmarks or large-scale environments.
- **Data association errors** are particularly damaging in EKF-SLAM: an incorrect landmark match directly corrupts the joint Gaussian estimate and, because of the shared covariance structure, can propagate error into the entire map and pose estimate. This motivates conservative, high-confidence association techniques over naive nearest-neighbor matching.
- The unimodal Gaussian assumption shared with standard EKF localization limits EKF-SLAM's ability to represent ambiguous loop-closure hypotheses (see below) until they are essentially already resolved.

### FastSLAM (Particle Filter-Based SLAM)

FastSLAM exploits a key structural insight: conditioned on the robot's trajectory, the landmark estimates are independent of each other. This allows the joint SLAM posterior to be factored as:

$$p(\mathbf{x}_{1:t}, m \mid \mathbf{z}_{1:t}, \mathbf{u}_{1:t}) = p(\mathbf{x}_{1:t} \mid \mathbf{z}_{1:t}, \mathbf{u}_{1:t}) \prod_{i=1}^{n} p(m_i \mid \mathbf{x}_{1:t}, \mathbf{z}_{1:t})$$

**Architecture**

- A **particle filter** represents the distribution over robot trajectories (as in Monte Carlo Localization).
- Each particle carries its **own independent set of small EKFs**, one per landmark, conditioned on that particle's hypothesized trajectory.

**Key Points**

- Reduces per-update computational complexity to $O(n \log n)$ (using tree-based data structures for the per-particle landmark EKFs), a substantial improvement over EKF-SLAM's $O(n^2)$, enabling much larger maps.
- Naturally handles multimodal trajectory uncertainty (via the particle representation) while retaining efficient per-landmark estimation (via small per-particle EKFs) — combining strengths of both prior approaches.
- **Particle depletion** remains a risk, as in standard particle-filter localization: insufficient particle diversity can cause premature convergence to an incorrect trajectory hypothesis, which is particularly consequential in SLAM since an incorrect trajectory corrupts the corresponding map permanently within that particle's history.

### Graph-Based SLAM

Graph-based SLAM (often simply "Graph SLAM" or "Pose Graph SLAM") reformulates the full SLAM problem as a graph optimization: nodes represent robot poses (and optionally landmarks) at different points in time, and edges represent spatial constraints derived from odometry or sensor observations (including loop closures). The full trajectory and map are recovered by finding the node configuration that best satisfies all edge constraints simultaneously.

**Formulation**

Each edge $(i, j)$ encodes a relative pose measurement $\mathbf{z}_{ij}$ (from odometry between consecutive poses, or from a matched observation between non-consecutive poses) with an associated information matrix $\Omega_{ij}$ (inverse covariance, representing measurement confidence). The optimization minimizes the total weighted error across all edges:

$$\mathbf{x}^* = \arg\min_{\mathbf{x}} \sum_{(i,j)} \mathbf{e}_{ij}(\mathbf{x})^T \, \Omega_{ij} \, \mathbf{e}_{ij}(\mathbf{x})$$

where $\mathbf{e}_{ij}(\mathbf{x})$ is the error between the predicted relative pose (from current node estimates $\mathbf{x}_i, \mathbf{x}_j$) and the measured relative pose $\mathbf{z}_{ij}$. This is a nonlinear least-squares problem, typically solved via Gauss-Newton or Levenberg-Marquardt iteration, exploiting the sparsity of the underlying graph structure for efficient large-scale solving.

```mermaid
graph LR
    P1((Pose 1)) -- odometry --> P2((Pose 2))
    P2 -- odometry --> P3((Pose 3))
    P3 -- odometry --> P4((Pose 4))
    P4 -- odometry --> P5((Pose 5))
    P5 -.loop closure constraint.-> P1
```

**Key Points**

- **Front-end vs. back-end separation**: the front-end handles data association and constraint generation (scan matching, feature matching, loop-closure detection), while the back-end performs the graph optimization itself — this modularity is a key architectural advantage over tightly-coupled filtering approaches.
- **Sparsity exploitation**: because each pose is typically only constrained by a small number of neighboring poses/landmarks, the information matrix $\Omega$ is sparse, allowing efficient sparse solvers (e.g., sparse Cholesky factorization) to scale graph SLAM to very large maps — a major reason graph-based methods have become the dominant modern SLAM backend.
- Graph SLAM naturally supports **incremental and batch optimization**; incremental solvers (e.g., iSAM, iSAM2) efficiently update the solution as new nodes/edges are added, avoiding full re-optimization at every step.

### Loop Closure

Loop closure is the process of recognizing that the robot has returned to a previously visited location, generating a constraint that links the current pose to a much earlier pose in the graph (or triggering a filter correction), which is essential for correcting the accumulated drift that inevitably builds up over long trajectories using odometry and local sensing alone.

**Detection Approaches**

- **Appearance-based (place recognition)**: compares the current sensor observation (often a camera image, via techniques like Bag-of-Visual-Words or learned image descriptors) against a database of previously visited locations to detect a likely revisit, independent of accumulated pose drift.
- **Proximity-based**: checks whether the current estimated pose is geometrically close to any previously visited pose in the map, then verifies via scan matching (e.g., ICP) — vulnerable to failure if accumulated drift has made the pose estimate significantly inaccurate.

**Key Points**

- Loop closure is often the single most impactful correction mechanism in SLAM: a single successful loop closure can retroactively correct drift accumulated over an entire long trajectory, since the graph optimization back-end propagates the correction across all connected poses.
- **False loop closures** are particularly damaging (more so than a missed loop closure), since an incorrect constraint can severely distort the entire map; robust back-end formulations (e.g., switchable constraints, dynamic covariance scaling) are used to make optimization resilient to occasional erroneous loop-closure edges.
- [Inference] Appearance-based loop closure is generally considered more robust to accumulated drift than proximity-based approaches, since it does not depend on the current pose estimate being accurate — though its reliability is still contingent on the environment having sufficiently distinctive, non-repetitive visual or geometric features.

### Map Representations

**Feature-Based / Landmark Maps**

Represent the environment as a sparse set of discrete landmarks (points, lines, or higher-level features) with estimated positions — compact and efficient, well suited to EKF-SLAM and FastSLAM, but provide limited information for tasks requiring dense spatial understanding (e.g., detailed obstacle avoidance).

**Occupancy Grid Maps**

Discretize the environment into a regular grid of cells, each storing the probability of occupancy — dense, intuitive for path planning and obstacle avoidance, and does not require discrete feature extraction, but memory scales with environment size and grid resolution, and is generally less directly compatible with landmark-based EKF/particle-filter estimation backends (more commonly paired with scan-matching and grid-based mapping algorithms like Grid-based FastSLAM or Occupancy Grid Mapping with known poses).

**Point Cloud / Submap-Based Maps**

Store raw or locally-aggregated sensor point clouds (common in LiDAR and RGB-D-based SLAM), often organized into local submaps linked by a pose graph — well suited to graph-based SLAM backends and provides rich geometric detail, at the cost of higher memory and processing requirements than sparse feature maps.

**Key Points**

- Map representation choice interacts strongly with SLAM backend choice: dense grid/point-cloud maps are typically paired with graph-based or scan-matching-centric SLAM pipelines, while sparse landmark maps are the natural fit for EKF-SLAM/FastSLAM.
- Modern large-scale SLAM systems frequently combine representations — e.g., a sparse pose graph of keyframes, each associated with a local dense point cloud submap — balancing global optimization efficiency with locally rich map detail.

### Visual SLAM (vSLAM)

Visual SLAM uses camera imagery (monocular, stereo, or RGB-D) as the primary sensing modality, extracting and tracking visual features across frames to jointly estimate camera trajectory and a sparse or dense 3D map.

**Key Components**

- **Feature extraction and tracking**: detecting and matching distinctive image features (e.g., ORB, SIFT-family descriptors, or direct pixel-intensity methods) across consecutive frames.
- **Visual Odometry (VO) front-end**: estimates frame-to-frame relative camera motion from matched features, providing the incremental pose constraints fed into the SLAM back-end.
- **Bundle Adjustment**: the visual-SLAM-specific instance of graph-based optimization, jointly refining camera poses and 3D landmark positions by minimizing reprojection error (the difference between observed and predicted 2D feature locations across frames).

**Key Points**

- **Monocular VO/SLAM** suffers from inherent **scale ambiguity** (depth cannot be recovered from a single camera without additional information), typically resolved via known object sizes, an IMU (visual-inertial SLAM/VIO), or stereo/depth sensing.
- Widely used in resource-constrained platforms (drones, AR/VR devices, mobile robots) where cameras offer a lightweight, low-power, information-rich sensing alternative to LiDAR.
- [Inference] Visual SLAM's accuracy and robustness are generally more sensitive to challenging lighting conditions, textureless surfaces, and dynamic scenes (moving objects) compared to LiDAR-based SLAM, since feature extraction and matching quality depend directly on scene appearance rather than direct geometric ranging — though the degree of sensitivity varies significantly by specific algorithm and environment.

### LiDAR-Based SLAM

LiDAR SLAM uses laser range-finding sensors to directly obtain accurate geometric distance measurements, commonly using scan-matching techniques (see localization techniques: ICP and variants) as the front-end for both odometry estimation and loop-closure verification.

**Key Points**

- Provides direct, accurate geometric measurements largely independent of lighting conditions, making it robust in low-light or visually feature-poor environments where visual SLAM would struggle.
- 2D LiDAR SLAM (e.g., using occupancy grid representations) is standard for ground robots operating on a planar surface; 3D LiDAR SLAM (using point-cloud submaps and 6-DOF pose graphs) is standard for outdoor vehicles and drones requiring full 3D mapping.
- Generally higher cost, weight, and power consumption than camera-based sensing, a key tradeoff consideration in platform selection alongside the environmental robustness benefits.

### Comparative Summary

| Approach | Backend Type | Complexity Scaling | Map Type | Strengths |
| --- | --- | --- | --- | --- |
| EKF-SLAM | Filtering | $O(n^2)$ per update | Sparse landmarks | Simple, well-understood theory |
| FastSLAM | Filtering (particle-based) | $O(n \log n)$ per update | Sparse landmarks | Handles larger maps, multimodal trajectory |
| Graph SLAM | Optimization (batch/incremental) | Scales with sparse graph structure | Landmarks, grids, or point clouds | Dominant modern approach; scalable, flexible |
| Visual SLAM | Typically graph-based (bundle adjustment) | Depends on feature count/keyframes | Sparse/dense 3D points | Lightweight sensing, rich semantic potential |
| LiDAR SLAM | Typically graph-based (scan matching) | Depends on point cloud/submap size | Occupancy grid or point cloud | High geometric accuracy, lighting-robust |

### Practical Applications

**Key Points**

- **Indoor service and warehouse robots**: 2D LiDAR SLAM with occupancy grid mapping is standard for ground robots operating on a planar floor, given the balance of accuracy, computational cost, and directly path-planning-compatible map output.
- **Autonomous vehicles**: 3D LiDAR SLAM (often fused with GPS/IMU) is used for high-definition map construction and localization refinement, given the accuracy demands of on-road navigation.
- **Drones and AR/VR devices**: visual-inertial SLAM (VIO/VI-SLAM) is standard given strict weight, power, and cost constraints that favor cameras and IMUs over LiDAR.
- **Multi-session / lifelong mapping**: graph-based SLAM's modularity supports merging maps built across multiple sessions or updating a map over time as an environment changes, an increasingly important capability for long-term robot deployment.

**Example**

A mobile robot exploring a previously unmapped warehouse uses 2D LiDAR-based graph SLAM. As it moves, consecutive LiDAR scans are matched (scan matching/ICP) to estimate relative pose changes, added as sequential edges (nodes) to the pose graph, while an occupancy grid map is incrementally built. After the robot completes a large loop back near its starting aisle, an appearance/proximity-based loop-closure detector recognizes the revisit and adds a loop-closure edge; the graph-based back-end then re-optimizes the entire pose graph, propagating the correction backward through the trajectory and substantially reducing the accumulated drift visible in the final occupancy grid map.

**Next Steps / Related Topics**

- Localization techniques (Kalman filters, particle filters) as the estimation foundation SLAM builds upon
- Path planning algorithms, which consume the map produced by SLAM
- Sensor fusion and visual-inertial odometry (VIO)
- Occupancy grid mapping and 3D point cloud map representations
- Bundle adjustment and nonlinear least-squares optimization
- Loop closure detection and place recognition techniques
- Multi-robot collaborative SLAM
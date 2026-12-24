## Feature-Based Mapping

### Overview

Feature-based mapping is a spatial representation approach in which the environment is described as a sparse collection of distinct, identifiable landmarks (features) — such as corners, edges, visual keypoints, or geometric primitives — rather than as a dense grid of occupancy probabilities, as in occupancy grid mapping. For Autonomous Mobile Robots (AMRs), feature-based maps offer a compact, memory-efficient alternative particularly well suited to large-scale environments and to SLAM formulations that jointly estimate robot trajectory and landmark positions within a unified state vector.

### Feature-Based vs. Dense (Occupancy Grid) Mapping

| Property | Feature-Based Mapping | Occupancy Grid Mapping |
| --- | --- | --- |
| Representation | Sparse set of discrete landmarks | Dense grid of per-cell occupancy probabilities |
| Memory scaling | Scales with number of distinct features, largely independent of environment area | Scales with environment area / cell resolution |
| Suitability for path planning | Requires additional processing (e.g., generating a traversability layer) since raw landmarks don't directly indicate free space | Directly usable for grid-based path planning |
| Suitability for large-scale/outdoor SLAM | Well suited — compact representation scales favorably | Can become memory-intensive over very large areas without compression techniques |
| Loop closure detection | Naturally supports landmark re-observation matching | Requires scan-matching or other dense comparison techniques |
| Sensitivity to environment structure | Requires sufficient distinguishable features; struggles in feature-poor (e.g., long, uniform corridor) environments | Works with any range-sensing geometry, regardless of feature richness |

### What Constitutes a "Feature"

**Key Points**

- **Geometric features**: corners, line segments, or planar surfaces extracted from range sensor data (LiDAR, depth cameras) — common in 2D LiDAR-based indoor mapping, where wall corners and line segments are natural, stable landmarks.
- **Visual features**: distinctive, repeatably detectable image keypoints (e.g., from a camera), commonly extracted using feature detectors such as ORB, SIFT, or SURF, and represented by both a 2D/3D location and a descriptor vector enabling re-identification across different viewpoints and lighting conditions.
- **Semantic/object-level features**: higher-level recognized objects or structures (e.g., a specific doorway, sign, or piece of furniture) used as landmarks in more semantically aware mapping systems.
- A useful feature for mapping purposes should be **distinctive** (reliably distinguishable from other features), **repeatable** (detectable again from different viewpoints or lighting), and **stable** (unlikely to move or change appearance significantly over time).

### The Feature-Based Mapping Pipeline

```mermaid
flowchart TD
    A["Raw Sensor Data<br/>(LiDAR scan / Camera image)"] --> B["Feature Extraction<br/>(corners, keypoints, edges)"]
    B --> C["Feature Descriptor<br/>Computation"]
    C --> D["Data Association:<br/>Match new features against<br/>previously mapped landmarks"]
    D --> E{"Match found?"}
    E -->|Yes| F["Update existing<br/>landmark estimate"]
    E -->|No| G["Add new landmark<br/>to the map"]
    F --> H["Updated Feature Map<br/>+ Robot Pose Estimate"]
    G --> H
```

#### 1. Feature Extraction

Raw sensor data is processed to identify candidate landmark locations. For 2D LiDAR, this commonly involves detecting corners or fitting line segments to consecutive scan points (e.g., via the split-and-merge algorithm or RANSAC-based line fitting); for camera-based systems, this involves running a keypoint detector across the image.

#### 2. Descriptor Computation

Each detected feature is characterized by a descriptor — a representation (often a numerical vector) capturing the feature's local appearance or geometric properties, designed so that the same physical landmark, if re-observed later from a different position or under different conditions, produces a similar descriptor value, enabling reliable re-identification.

#### 3. Data Association

When a new feature is detected, the system must determine whether it corresponds to a previously mapped landmark (in which case the existing landmark estimate should be updated) or represents a genuinely new landmark (in which case it should be added to the map). This data association step is one of the most challenging aspects of feature-based mapping, since incorrect association (matching a new observation to the wrong existing landmark) can introduce significant, hard-to-detect map corruption.

#### 4. Landmark Position Estimation

Once associated, a landmark's estimated position is refined using the new observation, commonly as part of a broader SLAM estimation framework (e.g., EKF-SLAM, where landmark positions are included directly in the filter's state vector, or a factor-graph-based approach where landmark observations become constraints in a joint optimization).

### EKF-SLAM: Feature-Based Mapping via Kalman Filtering

One of the historically foundational approaches to feature-based SLAM, EKF-SLAM extends the Extended Kalman Filter's state vector to jointly include both the robot's pose and the positions of all currently mapped landmarks:

$$x = \begin{bmatrix} x_{robot} \\ y_{robot} \\ \theta_{robot} \\ x_{L1} \\ y_{L1} \\ x_{L2} \\ y_{L2} \\ \vdots \end{bmatrix}$$

**Key Points**

- Because the full joint covariance matrix captures correlations between the robot's pose and every mapped landmark, observing (and correcting) any one landmark can, through these cross-correlations, also improve the estimated positions of other correlated landmarks and the robot's own pose — a property sometimes described as the filter's ability to perform implicit loop closure.
- The joint covariance matrix grows quadratically with the number of landmarks (since it must represent the covariance between every pair of state variables), making standard EKF-SLAM computationally expensive for large numbers of landmarks — a significant practical limitation for large-scale mapping.
- Data association errors are particularly consequential in EKF-SLAM, since incorrectly associating an observation with the wrong landmark directly corrupts the joint state estimate in a way that can be difficult to detect or correct after the fact.

### Graph-Based (Factor Graph) Feature Mapping

Modern feature-based SLAM systems more commonly use a factor graph / pose-graph optimization approach rather than a pure EKF, representing robot poses and landmark positions as nodes in a graph, with sensor observations and motion estimates as edges (constraints) connecting them. The full graph is then solved as a batch or sliding-window non-linear least-squares optimization problem to find the maximum-likelihood configuration of all poses and landmarks jointly.

**Key Points**

- Unlike a pure forward-filtering approach (such as EKF-SLAM), factor graph methods can revisit and refine earlier pose/landmark estimates when new information (particularly loop closures) becomes available, rather than only ever updating the current state estimate going forward.
- This approach generally scales more favorably to large maps with many landmarks than dense EKF-SLAM, since the underlying graph optimization can exploit sparsity in the constraint structure (most landmarks are only connected to a small number of nearby poses, not to the entire trajectory).
- Widely used optimization back-ends for this approach include GTSAM and g2o, which provide efficient sparse non-linear least-squares solvers tailored to the specific structure of SLAM-style factor graphs.

### Loop Closure in Feature-Based Maps

A key advantage of feature-based mapping is its natural support for loop closure detection: when the robot revisits a previously mapped area, re-observing previously mapped landmarks (or recognizing a previously visited location via feature matching, e.g., using techniques like bag-of-visual-words for appearance-based place recognition) allows the system to recognize the revisit and correct accumulated drift across the entire trajectory since that location was last visited.

```mermaid
flowchart LR
    A["Robot revisits previously<br/>mapped area"] --> B["Re-observes known<br/>landmarks"]
    B --> C["Data association matches<br/>new observations to<br/>existing landmarks"]
    C --> D["Loop closure constraint<br/>added to graph/filter"]
    D --> E["Accumulated drift since<br/>last visit is distributed<br/>across the trajectory"]
    E --> F["Globally consistent<br/>corrected map"]
```

Without loop closure, accumulated dead-reckoning and mapping drift (as discussed under error propagation in dead reckoning) can cause a genuinely closed physical loop to appear as a non-closing, offset path in the estimated map; loop closure detection and correction is what allows feature-based SLAM systems to produce globally consistent maps over long trajectories and large environments.

### Comparison of Feature Types by Sensor Modality

| Sensor | Common Feature Types | Typical Extraction Method |
| --- | --- | --- |
| 2D LiDAR | Corners, line segments | Split-and-merge, RANSAC line fitting |
| 3D LiDAR / Depth camera | Planes, edges, geometric primitives | Plane segmentation, edge detection |
| Camera (monocular/stereo) | Visual keypoints (corners, blobs) | ORB, SIFT, SURF, or learned feature detectors |
| Radar | Point returns from reflective surfaces | Clustering, CFAR (constant false alarm rate) detection |

### Limitations

- **Environment dependency**: feature-based mapping performs poorly in genuinely feature-poor environments (long, uniform corridors; open fields; repetitive, texture-less surfaces) where insufficient distinguishable landmarks exist to support reliable data association and localization.
- **Data association sensitivity**: incorrect landmark matching (associating an observation with the wrong existing landmark, known as a data association error or "perceptual aliasing" when caused by visually/geometrically similar but physically distinct locations) can introduce significant, difficult-to-detect map corruption.
- **No direct traversability information**: unlike an occupancy grid, a sparse set of landmarks does not directly indicate which regions of space are free versus obstructed, requiring additional processing or a complementary dense representation for path planning purposes.
- **Landmark stability assumptions**: the approach assumes landmarks remain largely static over the mapping timeframe; environments with significant landmark movement (e.g., furniture rearrangement, seasonal vegetation change in outdoor settings) can degrade long-term map reliability. [Inference] The degree of degradation depends on how frequently and substantially the environment's landmark set changes relative to the map's intended lifespan.

### Common Failure Modes

- **Perceptual aliasing**: visually or geometrically similar but physically distinct locations (e.g., identical-looking corridor intersections) being incorrectly matched as the same landmark or place, causing severe map corruption if not caught by additional consistency checks.
- **Feature scarcity in degenerate environments**: attempting feature-based mapping in an environment with too few distinguishable landmarks (e.g., a long, empty, uniformly-walled corridor) leaves certain directions or regions of the state poorly constrained, degrading localization and mapping accuracy specifically along the under-constrained dimension.
- **Unbounded computational growth (EKF-SLAM specifically)**: allowing the landmark count to grow without bound in a dense EKF-SLAM implementation leads to quadratic computational and memory growth, eventually making real-time operation impractical without switching to a more scalable graph-based or sparse approach.
- **False loop closures**: an incorrect loop closure (matching the current location to an incorrect previously visited location) can introduce a severe, large-scale map distortion that is often much harder to detect and correct than an isolated single-landmark data association error, since it introduces a strong, globally inconsistent constraint into the graph/filter.

**Related Topics**

- Occupancy grid mapping
- SLAM (Simultaneous Localization and Mapping)
- Extended Kalman Filter (EKF) and EKF-SLAM
- Factor graph optimization (GTSAM, g2o)
- Visual feature detection (ORB, SIFT, SURF)
- Loop closure detection and place recognition
- Particle filter methods (FastSLAM)
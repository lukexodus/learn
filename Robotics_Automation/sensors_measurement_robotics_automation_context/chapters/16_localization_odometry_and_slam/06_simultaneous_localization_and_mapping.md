## Simultaneous Localization and Mapping


### Overview

Simultaneous Localization and Mapping (SLAM) is the problem of a robot constructing a map of an unknown environment while simultaneously determining its own location within that map, using only its own sensor measurements and motion — without relying on an external absolute reference (such as GNSS) or a pre-existing map. SLAM is a foundational capability for autonomous operation in unknown or GNSS-denied environments (indoor spaces, underground, underwater, planetary exploration), and it is fundamentally a chicken-and-egg estimation problem: an accurate map requires knowing the robot's poses from which observations were made, while accurate localization requires having an accurate map to localize against — SLAM solves both jointly rather than assuming either is independently known.

### The SLAM Problem Formulation

**Key Points**

- Formally, SLAM seeks to estimate the joint posterior over the entire robot trajectory $X = \{x_1, \ldots, x_T\}$ and the map $M$ (a set of landmarks or a dense/grid representation), given all control inputs $U$ (odometry) and all sensor observations $Z$:

$$p(X, M \mid Z, U)$$

- This formulation directly builds on the general recursive Bayesian estimation framework, but extends it: rather than estimating only a current state (as in pure localization with a known map), SLAM jointly estimates both the unknown map and the trajectory used to build it, making the state space substantially larger and the estimation problem correspondingly more complex.
- SLAM is inherently subject to **drift**: because the map is built incrementally from a trajectory that itself has estimation error (from odometry, IMU, or visual/LiDAR-based relative motion), errors accumulate into the map over time — a robot's belief about its position relative to features it saw long ago can drift significantly by the time it returns to a previously visited area, which is precisely the condition that **loop closure** exists to detect and correct.

```mermaid
flowchart TD
    A[Sensor Measurements - LiDAR, Camera, etc.] --> B[Feature/Landmark Extraction]
    C[Odometry / IMU] --> D[Motion Estimate Between Poses]
    B --> E[Data Association - match observations to map features]
    D --> F[SLAM Estimator - Filter or Graph Optimization]
    E --> F
    F --> G[Estimated Trajectory]
    F --> H[Estimated Map]
    G --> I[Loop Closure Detection]
    I -->|Loop Found| F
    H --> E
```

### Two Major Algorithmic Families

#### Filtering-Based SLAM (EKF-SLAM, FastSLAM)

**EKF-SLAM** maintains a single joint Gaussian belief over the current robot pose and all mapped landmark positions within one large state vector and covariance matrix, updated recursively via the standard Extended Kalman Filter prediction/correction cycle (using a nonlinear motion model for prediction and nonlinear landmark observation models, such as range-bearing measurements, for correction).

**Key Points**

- EKF-SLAM's joint covariance matrix grows quadratically with the number of landmarks (since it must represent correlations between every pair of landmarks and the robot pose), making its computational cost per update scale poorly (quadratically or worse, depending on implementation details) as the map grows — a well-recognized scalability limitation that motivated the development of alternative approaches for larger-scale mapping.
- **FastSLAM** addresses this by using a particle filter to represent the robot's trajectory (each particle representing one hypothesized trajectory) while maintaining independent per-landmark EKFs conditioned on each particle's trajectory hypothesis — exploiting the conditional independence of landmarks given the trajectory to avoid EKF-SLAM's quadratic joint covariance, achieving better scaling with landmark count at the cost of the particle filter's own limitations (particle depletion, degraded performance in high-dimensional pose spaces). [Inference: exact computational scaling and trade-offs depend on specific implementation details and problem structure.]

#### Graph-Based (Optimization-Based) SLAM

Represents the full trajectory and map as a **factor graph**, with variable nodes for poses (and often landmarks) and factor nodes for odometry constraints, landmark observations, and loop closures, then solves for the maximum a posteriori (MAP) trajectory/map estimate via nonlinear least-squares optimization (Gauss-Newton or Levenberg-Marquardt), exploiting the graph's sparsity for efficient large-scale solving.

**Key Points**

- Graph-based SLAM retains the full pose history as optimizable variables (unlike EKF-SLAM, which recursively marginalizes out past poses), allowing a loop closure to retroactively correct the *entire* affected portion of the trajectory rather than only the current pose — this capability, combined with better computational scaling via sparse linear algebra, is the primary reason graph-based methods have become the dominant paradigm for most modern large-scale SLAM systems, largely displacing EKF-SLAM outside of some smaller-scale or resource-constrained applications. [Inference: reflects general research/practice consensus rather than a claim of universal replacement.]
- **Incremental solvers** (such as those in the iSAM/iSAM2 family) allow near-real-time graph-based SLAM by updating only the portions of the solution affected by new measurements rather than re-solving the entire graph from scratch at every step. [Unverified: specific solver names and current capabilities should be verified against current documentation, as SLAM optimization tooling evolves.]

### Front-End and Back-End Decomposition

**Key Points**

- Modern SLAM systems are commonly decomposed into a **front-end** (processing raw sensor data into usable constraints — feature extraction and matching, scan matching, place recognition for loop closure detection) and a **back-end** (the estimator, whether filter- or graph-based, that takes these constraints and computes the optimal trajectory/map estimate) — this decomposition allows front-end sensor-specific processing (LiDAR scan matching, visual feature tracking) to be developed somewhat independently of the back-end estimation mathematics.
- The specific front-end sensing modality distinguishes major SLAM sub-categories: **visual SLAM** (using camera imagery, closely related to visual odometry but with added loop-closure and global map consistency), **LiDAR SLAM** (using laser range scans, typically via scan-matching techniques such as Iterative Closest Point, ICP, or normal distributions transform, NDT), and **visual-inertial SLAM** (combining visual-inertial odometry's tightly coupled camera/IMU fusion with loop closure and global optimization).

### Data Association

**Key Points**

- **Data association** — determining which currently observed feature/landmark corresponds to which previously mapped feature (or recognizing it as newly observed) — is a critical and nontrivial SLAM sub-problem: incorrect data association (confusing two visually or geometrically similar but physically distinct landmarks) can introduce serious, difficult-to-detect errors into the map and trajectory estimate.
- **Loop closure detection** is a large-scale, long-range instance of the data association problem: recognizing that the robot has returned to a previously visited location, typically via appearance-based place recognition (e.g., bag-of-visual-words matching for visual SLAM, or point-cloud descriptor matching for LiDAR SLAM) followed by a geometric verification step to confirm and precisely estimate the loop-closure constraint before adding it to the estimator.
- **False-positive loop closures** — incorrectly identifying two different locations as the same place — are a serious failure mode, since an incorrect loop-closure constraint fed into the back-end optimizer can severely distort the resulting map; this motivates both careful geometric verification in the front-end and robust cost functions/outlier-rejection mechanisms in the back-end optimizer, exactly as discussed in general factor-graph optimization.

### Map Representations

**Key Points**

- **Landmark-based (sparse feature) maps**: A collection of discrete point features (visual keypoints, geometric corners) with estimated positions — compact and efficient for localization against, but sparse and not directly usable for tasks like obstacle avoidance or path planning that need dense free-space/obstacle information.
- **Occupancy grid maps**: A discretized grid over the environment where each cell holds a probability of being occupied — dense and directly usable for navigation/path planning, common in 2D LiDAR-based SLAM for indoor mobile robots, at the cost of memory scaling with the mapped area and grid resolution.
- **Dense/semi-dense point clouds or meshes**: Common in visual and LiDAR SLAM systems targeting detailed 3D reconstruction (e.g., for inspection or detailed environment modeling) rather than purely navigational use — generally requiring more storage and processing than sparse landmark or grid representations.
- **Topological maps**: Represent the environment as a graph of places/nodes and connectivity relationships rather than precise metric geometry — useful for very large-scale or long-term mapping where full metric consistency across the entire map is either unnecessary or computationally prohibitive to maintain. [Inference: specific use-case suitability depends on the application's navigation and planning requirements.]

### Practical Considerations for Robotic Deployment

**Key Points**

- **Real-time constraints**: Robotic SLAM systems generally must run online (or with limited latency) to support navigation decisions — this drives the widespread adoption of incremental/windowed optimization techniques and computationally efficient front-ends (e.g., ORB features over more expensive SIFT/SURF alternatives) suited to the platform's available compute budget.
- **Sensor choice trade-offs**: LiDAR SLAM generally provides accurate, direct geometric measurements largely independent of lighting conditions but at higher sensor cost and typically sparser semantic information; visual SLAM is lower-cost and semantically rich but more sensitive to lighting, texture, and motion blur — an instance of the same modality-complementarity trade-offs discussed generally under sensor fusion rationale, motivating many production systems to fuse multiple modalities (LiDAR + camera + IMU) rather than relying on a single SLAM front-end sensor type.
- **Long-term operation and map maintenance**: Environments change over time (moved furniture, seasonal foliage changes, construction) — SLAM systems intended for long-term deployment (rather than a single mapping session) must address map maintenance/updating challenges (sometimes termed "lifelong SLAM"), which is an active and evolving area distinct from the core single-session SLAM problem. [Unverified: specific current techniques and their maturity should be verified against current literature, as this remains an active research area.]

### Related Topics

- Factor Graph and Optimization-Based Estimation
- Visual Odometry and Visual-Inertial Odometry
- The Kalman Filter, EKF-SLAM, and FastSLAM
- Loop Closure Detection and Place Recognition Techniques
- Occupancy Grid Mapping and Path Planning Integration
- Iterative Closest Point and LiDAR Scan Matching
- Bayesian Estimation Fundamentals and the Recursive Bayes Filter
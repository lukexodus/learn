## Structure from Motion


### Overview

Structure from Motion (SfM) is the process of jointly recovering 3D scene structure (a sparse point cloud) and camera motion (poses across a sequence of images) from a set of 2D images taken from different, generally unconstrained, viewpoints. Unlike calibrated stereo vision, where the two camera poses and baseline are known a priori, SfM typically assumes unknown or partially known camera parameters and an arbitrary (often unordered) collection of images, solving for structure and motion simultaneously.

**Key Points**

- SfM generalizes the two-view epipolar geometry problem (essential/fundamental matrix estimation) to $N$ views.
- Output: a sparse 3D point cloud plus a camera pose (rotation and translation) for every input image, all in a single consistent coordinate frame, up to an unresolved scale ambiguity in the monocular case.
- SfM is the classical precursor to Multi-View Stereo (MVS), which uses the recovered poses to compute dense depth/surface reconstruction.

### Pipeline Stages

```mermaid
flowchart TD
    A[Input Image Collection] --> B[Feature Detection]
    B --> C[Feature Matching]
    C --> D[Geometric Verification - RANSAC]
    D --> E[Initial Pair / View Graph]
    E --> F[Incremental or Global Pose Estimation]
    F --> G[Triangulation of 3D Points]
    G --> H[Bundle Adjustment]
    H --> I{More Images to Register?}
    I -- Yes --> F
    I -- No --> J[Sparse 3D Point Cloud + Camera Poses]
    J --> K[Multi-View Stereo - Dense Reconstruction]
```

### Stage 1: Feature Detection and Description

Each image is processed independently to extract keypoints (distinctive, repeatable locations) and descriptors (vectors summarizing local appearance):

- **Classical detectors**: SIFT (Scale-Invariant Feature Transform), which remains a strong default in SfM pipelines for its rotation/scale invariance and robustness to moderate illumination change; ORB as a faster, patent-unencumbered binary-descriptor alternative.
- **Learned detectors**: SuperPoint (jointly learns keypoint detection and description via a self-supervised homographic adaptation scheme) and more recent transformer-based joint matchers such as LoFTR and its successors, which skip explicit keypoint detection in favor of dense, detector-free matching.

The choice of feature type materially affects downstream robustness: SIFT-family features tend to generalize well across varied datasets, while learned matchers such as SuperGlue/LoFTR often show stronger performance under wide baselines, textureless regions, and repetitive structures, at higher computational cost.

### Stage 2: Feature Matching and Geometric Verification

For every candidate image pair, descriptors are matched (nearest-neighbor search, typically with a ratio test such as Lowe's ratio test to reject ambiguous matches). Because appearance-based matching alone produces outliers, matches are then geometrically verified:

1. Estimate the fundamental matrix $F$ (uncalibrated) or essential matrix $E$ (if intrinsics are known/assumed) between the pair using RANSAC, as in two-view epipolar geometry.
2. Retain only matches consistent with the estimated $F$/$E$ (inliers) within a pixel-reprojection tolerance.
3. Discard image pairs with too few verified inliers, since these likely do not share sufficient visual overlap.

This produces a **view graph** (or "scene graph"): a graph where nodes are images and edges represent geometrically verified pairwise matches, weighted by inlier count or track length.

For large unordered image collections, exhaustive pairwise matching is $O(n^2)$ and often infeasible; **vocabulary tree** or global image descriptor retrieval (e.g., NetVLAD) is used to propose a shortlist of likely-overlapping pairs before running full geometric verification, avoiding the need to match every image against every other image.

### Stage 3: Initialization

An initial two-view reconstruction seeds the entire pipeline:

1. Select a well-conditioned image pair — one with a large number of verified matches and sufficient baseline (a small/near-degenerate baseline yields poorly conditioned triangulation).
2. Estimate relative pose via the essential matrix (five-point algorithm) if calibrated, or via $F$ decomposition otherwise.
3. Triangulate the initial 3D point set from this pair's correspondences.
4. Optionally run bundle adjustment on this initial pair to refine before proceeding.

### Stage 4: Incremental Reconstruction (Incremental SfM)

The dominant classical strategy (used in COLMAP, Bundler, VisualSFM) grows the reconstruction one image at a time:

1. **Next-image selection**: Choose the unregistered image with the most 2D-3D correspondences (matches to already-triangulated 3D points), since this yields the most robust pose estimate.
2. **Pose estimation (PnP)**: Given known 2D-3D correspondences, solve the Perspective-n-Point (PnP) problem to estimate the new camera's pose, typically via EPnP or P3P inside a RANSAC loop to reject outlier correspondences.
3. **Triangulate new points**: Any matched 2D features in the new image that correspond to features in already-registered images but lack a 3D point yet are triangulated to extend the point cloud.
4. **Bundle adjustment**: Periodically (or after every new image, in smaller reconstructions) jointly refine all camera poses and 3D points to minimize accumulated drift.
5. Repeat until no further images can be confidently registered.

**Key Points on Incremental SfM**

- Advantage: robust, well-understood, produces high-quality results even on unordered/challenging image sets.
- Disadvantage: computationally expensive at scale — repeated bundle adjustment after each image addition scales poorly ($O(n)$ or worse re-optimizations over an ever-growing problem), and reconstruction is sensitive to the order in which images are added ("drift" can compound before global correction).

### Stage 4 (Alternative): Global SfM

Global SfM methods estimate all camera poses simultaneously rather than incrementally:

1. Estimate relative rotations for all verified pairs.
2. **Rotation averaging**: Jointly solve for globally consistent absolute rotations from the set of pairwise relative rotations (an optimization robust to a subset of outlier pairwise estimates), since pairwise-only chaining would accumulate drift.
3. **Translation averaging**: Given the now-fixed absolute rotations, solve for absolute camera translations (a harder, more outlier-sensitive step than rotation averaging, since translation directions from two-view estimation lack scale).
4. Triangulate points using the recovered global poses.
5. Run a single global bundle adjustment pass to refine.

[Inference] Global SfM methods are generally faster on large datasets since they avoid the repeated re-optimization inherent to incremental approaches, but they are typically considered less robust to outlier relative pose estimates than incremental SfM, which benefits from continuous per-image RANSAC-based verification during registration.

### Bundle Adjustment

Bundle adjustment (BA) is the nonlinear least-squares refinement step central to SfM accuracy. It jointly optimizes all camera parameters $\{K_i, R_i, \mathbf{t}_i\}$ and all 3D point positions $\{\mathbf{X}_j\}$ to minimize total reprojection error:

$$\min_{\{R_i, \mathbf{t}_i, K_i\}, \{\mathbf{X}_j\}} \sum_{i,j} v_{ij} \left\| \mathbf{p}_{ij} - \pi(K_i, R_i, \mathbf{t}_i, \mathbf{X}_j) \right\|^2$$

where $\pi(\cdot)$ is the camera projection function, $\mathbf{p}_{ij}$ is the observed 2D feature location of point $j$ in image $i$, and $v_{ij} \in \{0,1\}$ indicates whether point $j$ is visible in image $i$.

This is a large but sparse nonlinear least-squares problem, typically solved with the Levenberg-Marquardt algorithm. The characteristic sparsity pattern (each 3D point is observed by only a subset of cameras) is exploited via the **Schur complement trick**, which eliminates 3D point variables first to solve a much smaller reduced system over just the camera parameters, making large-scale BA (thousands of images, millions of points) tractable. Libraries such as Ceres Solver and g2o implement this sparse BA machinery and are used as the optimization backend in COLMAP and similar systems.

**Robust loss functions**: To limit the influence of outlier correspondences that survived earlier RANSAC filtering, BA commonly uses robust cost kernels (Huber loss, Cauchy loss) rather than a raw squared-error term, which downweights residuals with unusually large reprojection error.

### The Scale Ambiguity Problem

With purely monocular imagery and no additional metric reference, SfM recovers structure and motion only up to an unknown global scale factor: scaling all translations $\mathbf{t}_i$ and all point positions $\mathbf{X}_j$ by the same constant $\lambda$ produces identical image observations (a phenomenon sometimes summarized as "you cannot tell a toy car photographed up close from a real car photographed far away"). This ambiguity is resolved by introducing external metric information, such as:

- A known physical distance between two reconstructed points (a calibration object or measured reference length in the scene).
- GPS or IMU data associated with images (common in drone/aerial mapping workflows).
- A stereo camera baseline (removes the ambiguity entirely, since baseline provides metric scale directly) — this is a key practical advantage of stereo-based systems over monocular SfM.

### Degenerate Configurations

**Key Points**

- **Pure rotation**: If the camera only rotates about its optical center with no translation, the essential/fundamental matrix estimation becomes degenerate (zero baseline provides no triangulation constraint) — SfM cannot recover depth from such image pairs.
- **Planar scenes**: If all observed 3D points lie on (or very near) a single plane, the two-view relationship degenerates to a homography rather than a full fundamental matrix, and standard SfM pipelines must detect this case (e.g., comparing the inlier ratio of a homography model to that of a fundamental matrix model, as in ORB-SLAM's model-selection heuristic) and handle it separately.
- **Insufficient parallax**: Small camera baselines relative to scene depth yield poorly conditioned triangulation (large depth uncertainty for a given pixel disagreement), a direct geometric consequence of the same depth-disparity relationship seen in stereo vision.

### SfM vs. Multi-View Stereo (MVS) vs. SLAM

| Aspect | SfM | MVS | Visual SLAM |
| --- | --- | --- | --- |
| Output | Sparse point cloud + poses | Dense point cloud/mesh | Sparse/semi-dense map + real-time pose |
| Processing mode | Typically offline, batch | Offline, given SfM poses | Online, real-time, sequential |
| Image ordering | Often unordered | Uses SfM's registered views | Sequential video stream |
| Primary use case | Photogrammetry, mapping | Detailed 3D model/mesh generation | Robot/vehicle localization while mapping |

SfM and MVS are typically run in sequence: SfM (e.g., via COLMAP) establishes camera poses and a sparse point cloud, then MVS algorithms (e.g., PatchMatch-based dense stereo across many views, as in COLMAP's dense reconstruction stage) use those fixed poses to compute per-pixel depth maps and fuse them into a dense point cloud or mesh.

### Practical Example: COLMAP Command-Line Pipeline

```bash
# Feature extraction
colmap feature_extractor \
    --database_path database.db \
    --image_path images/ \
    --ImageReader.camera_model PINHOLE

# Feature matching (exhaustive; use vocab_tree_matcher for large sets)
colmap exhaustive_matcher \
    --database_path database.db

# Incremental SfM reconstruction
colmap mapper \
    --database_path database.db \
    --image_path images/ \
    --output_path sparse/

# Dense reconstruction (MVS)
colmap image_undistorter \
    --image_path images/ \
    --input_path sparse/0 \
    --output_path dense/

colmap patch_match_stereo \
    --workspace_path dense/

colmap stereo_fusion \
    --workspace_path dense/ \
    --output_path dense/fused.ply
```

**Output**

- `sparse/0/`: contains `cameras.bin`, `images.bin`, `points3D.bin` — the recovered intrinsics, per-image poses, and sparse 3D point cloud with associated track/color information.
- `dense/fused.ply`: a dense, colored 3D point cloud in standard PLY format, suitable for meshing (e.g., Poisson surface reconstruction) or direct visualization.

### Neural / Learning-Based Alternatives

**Key Points**

- **Deep feature matching front-ends**: SuperGlue and LightGlue replace hand-crafted matching heuristics (ratio test) with learned graph-neural-network-based correspondence estimation, often improving robustness under wide baselines and repetitive texture, while still feeding into a classical geometric-verification and BA backend.
- **Differentiable / end-to-end SfM**: Approaches such as DROID-SLAM and more recent dense neural reconstruction methods (e.g., DUSt3R-family models) fold correspondence, pose estimation, and even dense structure directly into a learned, differentiable pipeline, in some cases bypassing explicit epipolar-geometry estimation entirely by regressing pointmaps or depth directly from image pairs.
- [Speculation] The relative maturity, computational cost, and accuracy trade-offs of these end-to-end neural pipelines compared to classical incremental SfM (COLMAP-style) are an active research area, and their suitability for a given production pipeline should be validated empirically on the target domain's imagery rather than assumed from benchmark leaderboard rankings alone.

### Applied Robotics & Automation Context

- **Facility/site 3D mapping**: SfM from a drone or handheld camera sweep is used to build accurate 3D models of factory floors, warehouses, or construction sites for planning robot navigation paths or verifying as-built layouts against CAD models.
- **Visual odometry initialization**: Two-view or short-window SfM techniques underlie the initialization phase of many monocular visual SLAM systems (e.g., ORB-SLAM's map initialization uses parallel homography/fundamental-matrix model fitting before beginning continuous tracking).
- **Sensor placement and calibration verification**: SfM reconstructions of a robot cell can validate the physical placement of fixed cameras against their calibrated extrinsics, catching drift or mounting errors before deployment.
- **Digital twin generation**: Dense MVS output following SfM is used to generate textured 3D models of equipment/environments for simulation and digital-twin pipelines feeding robot motion planning.

**Next Steps**

- Multi-View Stereo (MVS) and dense 3D reconstruction
- Bundle adjustment: sparse solvers and the Schur complement in depth
- Visual SLAM (ORB-SLAM, monocular vs. stereo vs. RGB-D variants)
- Camera calibration and lens distortion models
- Point cloud registration and mesh reconstruction (Poisson, TSDF fusion)
- Neural implicit reconstruction (NeRF, 3D Gaussian Splatting) as alternatives to explicit point-cloud SfM/MVS pipelines
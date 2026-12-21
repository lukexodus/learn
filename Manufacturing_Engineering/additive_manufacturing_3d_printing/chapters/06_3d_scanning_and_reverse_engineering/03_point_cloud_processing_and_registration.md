## Point Cloud Processing and Registration


### Overview

A **point cloud** is an unordered set of 3D points $\{\mathbf{p}_i\}_{i=1}^{N}$, optionally carrying attributes such as normals, color, intensity, or timestamps. It is the raw output of optical scanners (structured light, laser triangulation), photogrammetry, LiDAR, and CT-derived surface extraction. Raw clouds are rarely usable directly. They contain noise, outliers, redundant density, missing regions, and exist in separate coordinate frames when captured from multiple views. **Point cloud processing** cleans and enriches the data, and **registration** aligns multiple clouds into one common coordinate frame so they can be merged, meshed, converted to CAD, or checked against a design model before additive manufacturing (AM).

**Key Points**

- Processing order matters: typically crop, denoise, downsample, estimate normals, register, merge, then mesh.
- Registration is a two-stage problem: **coarse (global) alignment** supplies an initial guess, and **fine (local) alignment** such as ICP refines it. ICP converges only to a local minimum, so a poor initial guess gives a wrong result.
- Accuracy is limited by sensor noise, overlap between scans, geometric distinctiveness (flat or symmetric objects are ambiguous), and error accumulation across many scans.
- Numeric parameters (voxel size, radii, thresholds) are scale dependent and must be tied to point spacing and feature size. Values shown are starting points and should be tuned per dataset.
- Library behavior and function names vary by version, so verify against current documentation.

### Point Cloud Data Fundamentals

#### Attributes and Structure

| Attribute | Description | Use |
| --- | --- | --- |
| Position $(x,y,z)$ | Coordinates in sensor or world frame | Geometry |
| Normal $\mathbf{n}$ | Estimated surface orientation | Registration (point-to-plane), meshing, shading |
| Color (RGB) | Texture from camera | Color-aided registration, visualization |
| Intensity / reflectance | Return strength | Segmentation, quality filtering |
| Curvature / feature descriptors | Local shape measures | Feature matching |
| Timestamp / scan ID | Acquisition metadata | Motion correction, multi-scan bookkeeping |

#### Common File Formats

| Format | Notes |
| --- | --- |
| PLY | Flexible, supports normals and color, ASCII or binary |
| PCD | Point Cloud Library format |
| XYZ / CSV / TXT | Simple text, no metadata, large files |
| LAS / LAZ | LiDAR standard, includes classification and georeferencing |
| E57 | ASTM standard for 3D imaging data, multi-scan with poses |
| OBJ / STL | Mesh formats, usually the result of later stages |

#### Spatial Data Structures

Efficient neighbor search underpins nearly every operation (filtering, normals, ICP correspondence).

| Structure | Property | Typical use |
| --- | --- | --- |
| **k-d tree** | Binary space partition; nearest neighbor query $O(\log N)$ on average | k-nearest and radius search, ICP |
| **Octree** | Hierarchical cubic subdivision | Downsampling, occupancy, compression, adaptive density |
| **Voxel grid / hash grid** | Regular cells keyed by integer coordinates | Fast downsampling and spatial hashing |
| **Sparse voxel tree (for example, OpenVDB)** | Stores only occupied regions | Large scans, level-set operations |

### Preprocessing

#### Cropping and Region of Interest

Remove background, fixtures, turntable, and ground planes by bounding-box cropping, plane segmentation, or masking. Removing irrelevant geometry early reduces compute and prevents registration from locking onto fixtures instead of the object.

#### Noise and Outlier Removal

Sources of noise include sensor noise, specular reflections, edge (mixed-pixel) artifacts, and motion.

**Statistical outlier removal (SOR).** For each point, compute the mean distance $\bar{d}_i$ to its $k$ nearest neighbors. With global mean $\mu$ and standard deviation $\sigma$ of all $\bar{d}_i$, remove points where:

$$\bar{d}_i > \mu + \alpha\,\sigma$$

A typical $\alpha$ is in the range of about 1 to 3, with $k$ between roughly 10 and 50 [Inference: dataset dependent].

**Radius outlier removal.** Remove points with fewer than $m$ neighbors within radius $r$. This is effective for isolated floating points but should use a radius larger than the local point spacing.

**Smoothing.**

| Method | Behavior | Caution |
| --- | --- | --- |
| Moving Least Squares (MLS) | Fits a local polynomial surface and projects points onto it | Can erode sharp edges and thin features |
| Bilateral filtering | Weights neighbors by both distance and normal similarity, preserving edges better | Parameter sensitive |
| Gaussian / Laplacian smoothing | Averages neighbor positions | Shrinks the model and blurs detail |
| Statistical or median filters | Robust to outliers | Slower on dense data |

Smoothing reduces noise but also removes real detail, so apply the minimum needed and compare deviations afterward.

#### Downsampling

Downsampling reduces point count while keeping geometry.

| Method | Description | Properties |
| --- | --- | --- |
| **Voxel grid** | Replace points in each cubic cell of size $v$ by their centroid | Uniform density, fast, deterministic |
| Random sampling | Keep a random subset | Fast but density becomes uneven |
| Uniform (every k-th) | Keep every $k$-th point | Depends on ordering |
| Poisson-disk sampling | Enforces a minimum distance between samples | Evenly spaced, higher cost |
| Curvature-adaptive | Keep more points in high-curvature regions | Preserves detail, more complex |

A common guideline is to choose a voxel size related to the scan resolution and the smallest feature to preserve, and to use a coarser voxel for coarse registration and a finer voxel for refinement. [Inference] These choices are rules of thumb, not standards.

#### Normal Estimation

Normals are estimated by fitting a plane to the local neighborhood $\mathcal{N}(\mathbf{p})$. With the neighborhood centroid $\bar{\mathbf{p}}$, form the covariance matrix:

$$C = \frac{1}{|\mathcal{N}|}\sum_{\mathbf{q}\in\mathcal{N}} (\mathbf{q}-\bar{\mathbf{p}})(\mathbf{q}-\bar{\mathbf{p}})^{\top}$$

The normal is the eigenvector of $C$ with the smallest eigenvalue $\lambda_0$ (eigenvalues ordered $\lambda_0 \le \lambda_1 \le \lambda_2$). The surface variation, a curvature proxy, is:

$$\sigma_{\text{curv}} = \frac{\lambda_0}{\lambda_0 + \lambda_1 + \lambda_2}$$

The eigenvector sign is ambiguous, so normals must be **oriented consistently**, either toward the sensor viewpoint (when sensor positions are known) or by propagating orientation through a minimum spanning tree or tangent-plane graph. Inconsistent normals are a common cause of failed Poisson reconstruction and bad point-to-plane ICP.

The neighborhood size is a trade-off: small neighborhoods are noisy, and large ones blur edges and corners.

#### Segmentation and Feature Extraction

- **RANSAC plane, cylinder, and sphere fitting** removes supporting surfaces and extracts primitives useful for reverse engineering.
- **Euclidean clustering** separates connected components, removing floating debris.
- **Region growing** groups points by normal and curvature similarity into smooth patches.
- **Edge and boundary detection** identifies creases and scan borders.

RANSAC estimates a model from random minimal subsets and keeps the one with the most inliers. The expected number of iterations $k$ to find an all-inlier sample with probability $P$, given inlier ratio $w$ and sample size $s$, is:

$$k = \frac{\ln(1-P)}{\ln(1-w^{s})}$$

### Registration

#### Problem Statement

Given a source cloud $P$ and a target cloud $Q$ in different frames, find the rigid transform $T = (R, \mathbf{t})$, $R \in SO(3)$, $\mathbf{t}\in\mathbb{R}^3$, that best aligns $P$ onto $Q$:

$$\min_{R,\mathbf{t}} \sum_{i} \rho\big(\lVert R\,\mathbf{p}_i + \mathbf{t} - \mathbf{q}_{c(i)}\rVert\big)$$

where $c(i)$ is the correspondence (index of the matching target point) and $\rho$ is a loss function. The difficulty is that **correspondences are unknown**. Scale is fixed for metric scanners, though photogrammetry-derived clouds may need a **similarity transform** (rotation, translation, and uniform scale $s$) to solve scale ambiguity.

#### Closed-Form Solution for Known Correspondences

If correspondences are given, the optimal rigid transform follows from the SVD (Kabsch/Horn method):

1. Compute centroids $\bar{\mathbf{p}}$ and $\bar{\mathbf{q}}$.
2. Form the cross-covariance matrix $H = \sum_i (\mathbf{p}_i - \bar{\mathbf{p}})(\mathbf{q}_i - \bar{\mathbf{q}})^{\top}$.
3. Compute the SVD $H = U\Sigma V^{\top}$.
4. The rotation is $R = V\,\mathrm{diag}\!\left(1,1,\det(VU^{\top})\right)U^{\top}$, and the translation is $\mathbf{t} = \bar{\mathbf{q}} - R\,\bar{\mathbf{p}}$.

The determinant term guards against a reflection solution.

#### Registration Pipeline

```mermaid
flowchart TD
    A[Input scans in separate frames] --> B[Preprocess: crop, denoise, downsample, normals]
    B --> C{Initial alignment available?}
    C -- Yes: markers, tracker, turntable pose --> E[Fine registration: ICP variants]
    C -- No --> D[Coarse registration: features + RANSAC, or global methods]
    D --> E
    E --> F{Converged and overlap sufficient?}
    F -- No --> D
    F -- Yes --> G[Build pose graph across all scans]
    G --> H[Global optimization: loop closure, pose graph or bundle adjustment]
    H --> I[Merge into a single cloud]
    I --> J[Resample and clean merged cloud]
    J --> K[Surface reconstruction and validation]
```

### Coarse (Global) Registration

Coarse registration finds an approximate alignment without a good initial guess.

#### Marker and Hardware-Based Methods

- **Reference markers or coded targets** placed on or around the object give unambiguous correspondences. Three or more non-collinear common targets define a transform.
- **Turntables, robot arms, or optical trackers** supply a known pose for each view. Calibration errors in axis or kinematics propagate into the registration, so fine registration is still usually applied.

#### Feature-Based Methods

Compute a local 3D descriptor per keypoint, match descriptors between clouds, and use RANSAC to find the transform consistent with the most matches.

| Descriptor | Idea | Notes |
| --- | --- | --- |
| FPFH (Fast Point Feature Histograms) | Histograms of angular relations between a point's normal and its neighbors' normals | Widely used, fast, needs good normals |
| SHOT | Signature of histograms of orientations in a local reference frame | Robust, higher dimensional |
| Spin images | 2D histograms around the normal axis | Older, simple |
| 3D keypoints (ISS, Harris 3D) | Detect distinctive, repeatable points | Reduce matching cost |
| Learned descriptors (for example, FCGF, Predator) | Neural-network features | Often strong on benchmarks; [Unverified] generalization to specific scanner data varies |

**RANSAC-based alignment**: repeatedly sample $s=3$ correspondences, compute the rigid transform, count inliers within a distance threshold, and retain the best. Pruning checks (edge-length similarity, normal agreement) speed up rejection of bad samples.

#### Other Global Methods

- **Super4PCS and 4-Points Congruent Sets**: use coplanar point quadruples with invariant ratios for correspondence-free global alignment.
- **Fast Global Registration (FGR)**: optimizes a robust objective over feature correspondences with no iterative correspondence updates.
- **Globally optimal methods (for example, Go-ICP, branch-and-bound)**: guarantee global optimality but are slower.
- **Principal component alignment**: aligns centroids and principal axes. Fast, but ambiguous for symmetric objects and sensitive to partial overlap.
- **Robust estimators (for example, TEASER++)**: certifiable methods tolerant of very high outlier ratios among correspondences. [Unverified] Practical performance depends on the quality of the input correspondences.

### Fine Registration: Iterative Closest Point (ICP)

#### Algorithm

ICP alternates two steps until convergence:

1. **Correspondence**: for each transformed source point, find the closest target point (k-d tree search).
2. **Transform estimation**: solve for the rigid transform minimizing the error metric, then apply it.

**Point-to-point error:**

$$E_{\text{pt}}(R,\mathbf{t}) = \sum_i \lVert R\,\mathbf{p}_i + \mathbf{t} - \mathbf{q}_i\rVert^2$$

**Point-to-plane error**, using target normals $\mathbf{n}_i$, which allows points to slide along flat regions and typically converges faster on smooth surfaces:

$$E_{\text{pl}}(R,\mathbf{t}) = \sum_i \Big( (R\,\mathbf{p}_i + \mathbf{t} - \mathbf{q}_i)\cdot\mathbf{n}_i \Big)^2$$

Point-to-plane has no closed form, so it is solved by linearizing the rotation for small angles:

$$R \approx \begin{bmatrix} 1 & -\gamma & \beta \\ \gamma & 1 & -\alpha \\ -\beta & \alpha & 1 \end{bmatrix}$$

and solving a linear least-squares system in $(\alpha,\beta,\gamma,\mathbf{t})$ at each iteration.

**Plane-to-plane (Generalized ICP)** models each point's local covariance and minimizes a Mahalanobis-type distance, improving robustness to noise and non-uniform sampling:

$$E_{\text{GICP}} = \sum_i \mathbf{d}_i^{\top}\big(C_i^{Q} + T\,C_i^{P}\,T^{\top}\big)^{-1}\mathbf{d}_i, \qquad \mathbf{d}_i = \mathbf{q}_i - T\mathbf{p}_i$$

#### ICP Variants and Options

| Aspect | Options | Effect |
| --- | --- | --- |
| Point selection | All, uniform subsample, normal-space sampling | Speed and stability on featureless regions |
| Matching | Nearest neighbor, normal-compatible, color-augmented | Fewer false matches |
| Rejection | Distance threshold, percentile (trimmed ICP), normal angle threshold | Handles partial overlap and outliers |
| Weighting | By distance, normal agreement, or sensor confidence | Reduces noisy point influence |
| Error metric | Point-to-point, point-to-plane, GICP | Convergence speed and accuracy |
| Robust loss | Huber, Tukey, Cauchy | Reduces outlier influence |
| Colored ICP | Adds a photometric term | Helps on geometrically flat but textured surfaces |
| Multi-resolution (coarse to fine) | Run ICP on progressively finer voxels | Wider convergence basin |

#### Convergence and Limitations

ICP decreases the error monotonically but can stop at a **local minimum**. Typical stopping criteria are a small change in transform, a small relative change in error, or a maximum iteration count.

Known failure cases:

- **Insufficient overlap** (commonly less than roughly 30 to 40 percent, though this varies) causes false matches [Inference].
- **Geometric degeneracy**: planes, cylinders, and spheres leave directions unconstrained (a plane cannot constrain sliding, a cylinder cannot constrain rotation about its axis, and a sphere cannot constrain rotation). Add features, markers, or other constraints.
- **Symmetry** gives multiple equally valid alignments.
- **Large initial misalignment** leads to a wrong local minimum.
- **Non-rigid change** (object deformation or scanner drift) violates the rigid model.

Quality indicators from ICP include **fitness** (fraction of source points with a correspondence within the threshold) and **inlier RMSE** (root-mean-square distance of those inliers). Low RMSE alone does not guarantee a correct alignment, so check fitness and inspect visually.

### Multi-Scan (Global) Registration

Aligning many scans pairwise accumulates error (drift), and the chain does not close consistently when the last scan returns to the first (a loop closure error).

#### Pose Graph Optimization

Model each scan $i$ as a node with pose $T_i$, and each pairwise registration as an edge with measured relative transform $\tilde{T}_{ij}$ and an information matrix $\Omega_{ij}$ (confidence). Optimize all poses simultaneously:

$$\min_{\{T_i\}} \sum_{(i,j)\in\mathcal{E}} \mathbf{e}_{ij}^{\top}\,\Omega_{ij}\,\mathbf{e}_{ij}, \qquad \mathbf{e}_{ij} = \log\!\left(\tilde{T}_{ij}^{-1}\,T_i^{-1}T_j\right)$$

where $\log(\cdot)$ maps the pose error to its $se(3)$ vector representation. Edges include sequential neighbors (odometry-like) and loop-closure edges between non-adjacent but overlapping scans. Robust edge weighting can down-weight false loop closures, which is important because a single wrong loop closure can distort the whole model. Libraries such as Open3D, g2o, GTSAM, and Ceres provide solvers.

#### Simultaneous Multi-View Registration

Alternatives to pairwise chaining include **multi-view ICP**, which minimizes error across all overlapping pairs together, and **bundle-adjustment-style** optimization when scans are tied to targets or images.

### Merging and Post-Processing the Aligned Data

After registration:

1. **Merge** all clouds into one frame.
2. **Resample** the overlap zones, since merged clouds have uneven density where scans overlap. Voxel or Poisson-disk resampling evens density.
3. **Remove duplicates and re-filter outliers**, because registration residuals produce a thin double layer ("ghost" surface) that SOR may not remove. A small amount of smoothing or a volumetric fusion approach combines this layer.
4. **Recompute normals** on the merged data.
5. **Fill holes** later in the meshing stage (volumetric methods interpolate across gaps, and local hole filling patches small gaps).
6. **Surface reconstruction**: Poisson, ball pivoting, or volumetric TSDF fusion.

**TSDF fusion** accumulates signed distance observations into a voxel grid with a truncation distance $\mu$ and weights, and then extracts a surface at the zero level set. It averages noise across many views and is widely used for depth camera streams.

### Quality Assessment

#### Registration Error Metrics

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Inlier RMSE | $\sqrt{\frac{1}{n}\sum d_i^2}$ over inlier pairs | Residual alignment error |
| Fitness / overlap ratio | Inliers divided by source points | Fraction of the source explained |
| Target (marker) residuals | Distance between transformed common targets | Direct, independent accuracy check |
| Pose graph residual | Sum of weighted edge errors | Global consistency |
| Cloud-to-mesh / cloud-to-CAD deviation | Signed distance from points to a reference | Final accuracy against a design model or reference |

For scanner-to-reference comparison, report mean deviation, RMS, and maximum deviation, and view a color-mapped deviation display to spot systematic warping.

For two rigid transforms, the rotation error between estimated $R$ and reference $R^{*}$ is:

$$\theta_{\text{err}} = \arccos\!\left(\frac{\operatorname{tr}\!\left(R^{*\top}R\right) - 1}{2}\right)$$

and the translation error is $\lVert \mathbf{t} - \mathbf{t}^{*}\rVert$.

#### Accuracy Budget

Total registered-model error combines sensor noise, calibration error, registration residuals, and drift. A simple root-sum-square estimate (assuming independent contributions) is:

$$\sigma_{\text{total}} \approx \sqrt{\sigma_{\text{sensor}}^2 + \sigma_{\text{cal}}^2 + \sigma_{\text{reg}}^2 + \sigma_{\text{drift}}^2}$$

[Inference] Errors are often not fully independent, so treat this as an estimate. Validate with a calibrated reference artifact.

### Practical Example: End-to-End Pipeline in Python

The example uses Open3D to downsample, compute FPFH features, run RANSAC coarse registration, refine with point-to-plane ICP, and evaluate. The API reflects common usage and may vary by library version. File names are placeholders.

```python
import numpy as np
import open3d as o3d

def preprocess(pcd, voxel):
    """Downsample, estimate normals, and compute FPFH features."""
    down = pcd.voxel_down_sample(voxel)
    down.estimate_normals(
        o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 2.0, max_nn=30))
    fpfh = o3d.pipelines.registration.compute_fpfh_feature(
        down, o3d.geometry.KDTreeSearchParamHybrid(radius=voxel * 5.0, max_nn=100))
    return down, fpfh

src = o3d.io.read_point_cloud("scan_a.ply")
tgt = o3d.io.read_point_cloud("scan_b.ply")

voxel = 1.0   # mm; choose relative to point spacing and feature size
src_d, src_f = preprocess(src, voxel)
tgt_d, tgt_f = preprocess(tgt, voxel)

# Coarse alignment: RANSAC on FPFH correspondences
dist = voxel * 1.5
coarse = o3d.pipelines.registration.registration_ransac_based_on_feature_matching(
    src_d, tgt_d, src_f, tgt_f, True, dist,
    o3d.pipelines.registration.TransformationEstimationPointToPoint(False),
    3,
    [o3d.pipelines.registration.CorrespondenceCheckerBasedOnEdgeLength(0.9),
     o3d.pipelines.registration.CorrespondenceCheckerBasedOnDistance(dist)],
    o3d.pipelines.registration.RANSACConvergenceCriteria(100000, 0.999))
print("coarse fitness:", round(coarse.fitness, 3), "RMSE:", round(coarse.inlier_rmse, 3))

# Fine alignment: point-to-plane ICP starting from the coarse result
fine = o3d.pipelines.registration.registration_icp(
    src_d, tgt_d, voxel * 0.8, coarse.transformation,
    o3d.pipelines.registration.TransformationEstimationPointToPlane())
print("fine fitness:", round(fine.fitness, 3), "RMSE:", round(fine.inlier_rmse, 3))

# Apply to the full-resolution source and merge
src.transform(fine.transformation)
merged = (src + tgt).voxel_down_sample(voxel * 0.3)
o3d.io.write_point_cloud("merged.ply", merged)
```

**Output**

The script prints the fitness and inlier RMSE after the coarse and fine stages, then writes `merged.ply`. A well-aligned pair typically shows a clear improvement in RMSE and a high fitness after ICP, but actual values depend on the data, overlap, voxel size, and library version. If coarse fitness is very low, increase overlap, improve normals or voxel size, or add markers before refining.

### Tools and Libraries

| Tool | Type | Notes |
| --- | --- | --- |
| Open3D | Open-source library (Python/C++) | Filtering, features, RANSAC, ICP, pose graphs, TSDF, Poisson |
| PCL (Point Cloud Library) | Open-source C++ | Mature filters, segmentation, registration, descriptors |
| CloudCompare | Open-source GUI | Interactive alignment, cleaning, cloud-to-mesh distance |
| MeshLab | Open-source GUI | Point cloud and mesh processing, alignment, Poisson |
| PyMeshLab, trimesh | Python wrappers/libraries | Scripting mesh and cloud operations |
| Commercial inspection and reverse engineering suites | Proprietary | Guided alignment, deviation reports, scan-to-CAD; features vary by vendor and version |
| g2o, GTSAM, Ceres | Optimization libraries | Pose graph and bundle adjustment backends |

[Unverified] Specific features and licensing change over time, so confirm in current documentation.

### Common Problems and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| ICP converges to a wrong pose | Poor initial guess, symmetry, low overlap | Use markers or coarse global registration; add more overlap |
| Scans slide along a flat or cylindrical region | Geometric degeneracy | Include distinctive features, markers, or fixture geometry |
| Double surface after merging | Registration residual or drift | Global optimization, tighter threshold, volumetric fusion |
| Pose graph distorted | False loop closure | Robust edge weighting, verify loop edges with fitness and visual checks |
| Normals flipped, mesh has inside-out patches | Inconsistent normal orientation | Orient toward sensor or propagate orientation consistently |
| Fine detail erased | Over-smoothing or coarse voxel size | Reduce smoothing, use a finer voxel, filter more selectively |
| RANSAC finds few inliers | Voxel and radius mismatched to point spacing | Rescale feature radii to local density |
| Slow processing | Dense data, large search radii | Downsample, use multi-resolution, use octree/GPU methods |
| Large global scale error (photogrammetry) | Scale ambiguity | Apply similarity transform with scale bars or control points |
| Fixture or turntable dominates alignment | Background retained | Crop or segment out the support before registering |

### Practical Guidance

1. **Plan the scan**: ensure ample overlap between views, include distinctive geometry or markers, and capture views that close loops.
2. **Clean before aligning**: crop supports, remove outliers, and downsample sensibly.
3. **Use a two-stage approach**: obtain a coarse alignment from markers, tracking, or features, then refine with point-to-plane ICP.
4. **Tie parameters to scale**: derive voxel sizes and search radii from point spacing.
5. **Optimize globally** when using many scans, and verify loop closures.
6. **Validate independently**: check target residuals or a reference artifact, and view deviation maps.
7. **Record parameters** (units, voxel sizes, thresholds, library versions) so processing is reproducible.

**Conclusion**

Point cloud processing and registration turn raw, noisy, multi-view scan data into a single consistent, clean dataset suitable for meshing, CAD reconstruction, inspection, or printing. Careful cropping, denoising, downsampling, and normal estimation make later steps stable. Registration then proceeds from coarse global alignment to fine ICP refinement and finally global pose graph optimization to control drift. Results should be validated against independent references because a low residual does not always imply a correct alignment. Parameter choices are scale and dataset dependent, so numeric values here are starting points to be tuned and verified.

**Related Topics**

- Surface reconstruction (Poisson, ball pivoting, TSDF fusion)
- Mesh repair, hole filling, and remeshing
- Scan-to-CAD parametric reconstruction and primitive fitting
- Deviation analysis and GD&T inspection from scan data
- 3D feature descriptors (FPFH, SHOT) and learned registration
- Pose graph optimization and loop closure
- Non-rigid registration and deformation analysis
- SLAM and handheld scanner tracking
- Octree, k-d tree, and sparse volumetric data structures
- Calibration artifacts and optical scanner acceptance testing
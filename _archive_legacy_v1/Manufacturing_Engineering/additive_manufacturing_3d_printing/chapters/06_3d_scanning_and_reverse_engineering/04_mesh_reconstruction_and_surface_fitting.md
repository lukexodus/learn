## Mesh Reconstruction and Surface Fitting


### Overview

**Mesh reconstruction** converts a registered point cloud (an unordered set of 3D samples, optionally with normals, color, or confidence) into a continuous surface, usually a triangle mesh. **Surface fitting** goes further by approximating the data with analytic or parametric surfaces (planes, cylinders, spheres, cones, NURBS, subdivision surfaces) so the result can be used in parametric CAD, dimensioned, toleranced, and edited. Both stages sit between raw scanning and downstream additive manufacturing (AM) tasks: printing the mesh directly, redesigning the part, or comparing it against nominal geometry.

**Key Points**

- Reconstruction is an **ill-posed inverse problem**: many surfaces are consistent with sparse, noisy samples. Every algorithm embeds assumptions (smoothness, watertightness, sampling density) that determine how it fills gaps and treats noise.
- Algorithms fall into three broad families: **interpolating** (connect the points directly), **approximating/implicit** (fit a field and extract its zero level set), and **volumetric fusion** (accumulate signed distances).
- Input quality drives output quality: consistent normals, even density, and low registration error matter more than the choice of algorithm.
- A triangle mesh is a **faceted approximation**. Surface fitting recovers design intent (primitives, constraints, feature edges) that a mesh cannot express.
- Parameters such as octree depth, ball radius, and smoothing weight are scale dependent. Values here are starting points and should be tuned per dataset.
- Library behavior and function names vary by version, so verify against current documentation.

### Data Requirements and Preparation

Reconstruction assumes the cloud has been cleaned and aligned. Typical prerequisites:

| Requirement | Why it matters | Typical action |
| --- | --- | --- |
| Registered, single coordinate frame | Misalignment creates double surfaces and thick shells | Global registration, pose graph optimization |
| Outliers removed | Isolated points create spikes and floating islands | Statistical or radius outlier removal |
| Consistent, oriented normals | Implicit methods use the normal field to decide inside versus outside | Orient toward sensor or propagate orientation across a neighbor graph |
| Reasonably uniform density | Strong density variation causes holes or over-smoothing | Voxel or Poisson-disk resampling |
| Known units and scale | Radii and tolerances depend on physical size | Confirm units before setting parameters |
| Sensor viewpoints (if available) | Enable visibility-based carving and normal orientation | Keep per-scan origin metadata |

Normals are commonly estimated from the covariance of a local neighborhood $\mathcal{N}(\mathbf{p})$. With centroid $\bar{\mathbf{p}}$:

$$C = \frac{1}{|\mathcal{N}|}\sum_{\mathbf{q}\in\mathcal{N}} (\mathbf{q}-\bar{\mathbf{p}})(\mathbf{q}-\bar{\mathbf{p}})^{\top}$$

The normal is the eigenvector for the smallest eigenvalue, and its sign must be fixed separately. Wrongly oriented normals are the single most common cause of inside-out patches and failed Poisson reconstruction.

### Mesh Fundamentals

A triangle mesh is a set of vertices $V$, edges $E$, and faces $F$. Properties relevant to AM:

| Property | Definition | Why it matters for printing |
| --- | --- | --- |
| **Manifold** | Every edge is shared by exactly two faces; vertex neighborhoods are disks | Slicers need unambiguous inside and outside |
| **Watertight (closed)** | No boundary edges | Defines a bounded volume |
| **Consistent orientation** | Face normals agree and point outward | Prevents inverted volumes |
| **No self-intersections** | Faces do not cross each other | Prevents slicing errors |
| **No degenerate faces** | No zero-area triangles or duplicate vertices | Avoids numerical failures |

The Euler characteristic for a closed orientable surface relates counts to the genus $g$ (number of handles):

$$\chi = V - E + F = 2 - 2g$$

This gives a quick sanity check: a closed mesh topologically equivalent to a sphere should yield $\chi = 2$, and a torus-like part with one through-hole should yield $\chi = 0$. Unexpected values after reconstruction often indicate spurious holes, handles, or disconnected components.

### Reconstruction Algorithms

#### Taxonomy

| Family | Examples | Output | Handles noise | Fills holes |
| --- | --- | --- | --- | --- |
| Interpolating | Ball pivoting, Delaunay / alpha shapes, Crust | Mesh through the original points | Poorly | No |
| Implicit approximation | Poisson, screened Poisson, RBF, Moving Least Squares (MLS), Hoppe | Smooth watertight surface | Well | Yes, by extrapolation |
| Volumetric fusion | TSDF, KinectFusion-style, VDB fusion | Averaged surface from many views | Very well | Partly |
| Learning-based | DeepSDF, occupancy networks, Points2Surf | Neural implicit or mesh | Varies | Yes, from learned priors |

#### Poisson Surface Reconstruction

Poisson reconstruction treats oriented points as samples of the gradient of an **indicator function** $\chi$ (1 inside, 0 outside). It seeks a scalar field whose gradient matches the vector field $\vec{V}$ built from the point normals:

$$\min_{\chi}\ \lVert \nabla\chi - \vec{V}\rVert^2 \;\Longrightarrow\; \Delta\chi = \nabla\cdot\vec{V}$$

The Poisson equation is solved on an adaptive octree, and the surface is extracted at the isovalue equal to the average of $\chi$ at the sample points. **Screened Poisson** adds a term that pulls the field toward the sample positions, which preserves detail and reduces over-smoothing:

$$E(\chi) = \int \lVert \nabla\chi - \vec{V}\rVert^2\,dx \;+\; \alpha\,\frac{\text{Area}(P)}{|P|}\sum_{\mathbf{p}\in P}\chi(\mathbf{p})^2$$

Characteristics:

- **Strengths**: watertight output, robust to noise, handles non-uniform sampling, smooth hole filling.
- **Weaknesses**: needs good oriented normals; can **extrapolate balloon-like surfaces** over unscanned regions; smooths sharp edges; the octree depth must match feature size.
- **Key parameter**: octree depth $d$. Resolution scales as roughly $2^{d}$ cells along each axis, so a depth increase by one halves the finest cell size but increases memory and time substantially.
- **Post-processing**: trim vertices with low sample support (a density attribute) to remove balloons over scan gaps.

#### Ball Pivoting Algorithm (BPA)

A virtual ball of radius $\rho$ rolls over the point set. Starting from a seed triangle, the ball pivots around each boundary edge until it touches another point, forming a new triangle.

- **Strengths**: interpolates the original points (no smoothing of position), preserves detail on clean, evenly sampled data.
- **Weaknesses**: leaves holes where density exceeds the ball radius, sensitive to noise, not guaranteed watertight, often run with several radii in sequence.
- **Guideline**: choose $\rho$ somewhat larger than the average point spacing and a few multiples of it for a multi-radius pass. [Inference] These ratios are rules of thumb.

#### Delaunay, Alpha Shapes, and Crust

The **Delaunay tetrahedralization** of the points gives a space partition from which a surface is extracted. **Alpha shapes** keep simplices whose circumscribed sphere radius is below $\alpha$, and the **Crust / Cocone** families select Delaunay facets that approximate the medial-axis-bounded surface. These methods carry provable guarantees under dense, noise-free sampling conditions, but they degrade with noise and are less common in practical scanner software.

#### Moving Least Squares and RBF Implicit Surfaces

**MLS** defines the surface as the set of stationary points of a local polynomial projection. For a query $\mathbf{x}$, fit a weighted local plane or polynomial using a kernel $\theta$:

$$\min_{\mathbf{n}, c}\ \sum_{i}\big(\mathbf{n}\cdot\mathbf{p}_i - c\big)^2\,\theta\big(\lVert\mathbf{x}-\mathbf{p}_i\rVert\big)$$

**Radial basis function (RBF) interpolation** fits a global implicit function from points plus offset points along normals:

$$f(\mathbf{x}) = \sum_{i}\lambda_i\,\phi\big(\lVert\mathbf{x}-\mathbf{c}_i\rVert\big) + \text{poly}(\mathbf{x}), \qquad f(\mathbf{p}_i)=0,\ \ f(\mathbf{p}_i\pm\epsilon\mathbf{n}_i)=\pm\epsilon$$

RBF solves a dense linear system, so it scales poorly without compact-support kernels or fast solvers. MLS and RBF produce smooth surfaces and denoise implicitly.

#### Volumetric Fusion (TSDF)

A **truncated signed distance function** (TSDF) grid stores, per voxel, a weighted running average of the signed distance to observed surfaces, truncated at $\pm\mu$. For each new observation with signed distance $s_k$ and weight $w_k$:

$$D_{k} = \frac{W_{k-1}D_{k-1} + w_k s_k}{W_{k-1}+w_k}, \qquad W_k = W_{k-1}+w_k$$

The surface is extracted at $D=0$ by marching cubes. TSDF fusion averages out noise over many views, is order independent, and is a standard approach for depth-camera streams and some handheld scanners. Resolution is bounded by voxel size, and thin structures smaller than about one voxel can disappear. Sparse structures (hashed voxels, OpenVDB) avoid dense memory growth.

#### Surface Extraction from a Field

Once an implicit field $f(\mathbf{x})$ exists, a polygonal surface is extracted at the isosurface $f=0$:

| Method | Notes |
| --- | --- |
| **Marching Cubes** | Classic, fast, lookup-table based; rounds sharp edges; can produce many small or sliver triangles |
| **Marching Tetrahedra** | Avoids some ambiguous cases; more triangles |
| **Dual Contouring** | Places vertices using gradient (Hermite) data, which preserves sharp edges and corners better |
| **Adaptive / octree variants** | Concentrate triangles near the surface and in high-curvature areas |

Surface positional error from linear interpolation on a grid with spacing $h$ is of order $O(h^2)$ for smooth fields. [Inference] The practical error also depends on noise and registration quality.

#### Learning-Based Reconstruction

Neural methods learn a shape prior, for example a network $f_\theta(\mathbf{x})$ approximating an SDF or occupancy field, or direct point-to-surface predictors. They can complete missing regions plausibly. [Unverified] Their metric accuracy and generalization to unseen industrial parts are not guaranteed, and they are not yet standard for dimensionally critical engineering work. Treat completed regions as plausible rather than measured.

### Choosing a Reconstruction Method

```mermaid
flowchart TD
    A[Registered, cleaned point cloud] --> B{Normals reliable and oriented?}
    B -- No --> C[Estimate and orient normals, or use TSDF with sensor poses]
    B -- Yes --> D{Need watertight printable result?}
    C --> D
    D -- Yes --> E{Noisy or non-uniform data?}
    D -- No, preserve original points --> F[Ball pivoting or Delaunay-based]
    E -- Yes --> G[Screened Poisson or TSDF fusion]
    E -- No --> H[Poisson or RBF/MLS implicit]
    G --> I[Trim low-density regions]
    H --> I
    F --> J[Hole filling and cleanup]
    I --> J
    J --> K[Mesh repair and validation]
    K --> L{Need parametric CAD?}
    L -- Yes --> M[Segment, fit primitives and NURBS, rebuild CAD]
    L -- No --> N[Remesh, decimate, export STL or 3MF]
```

### Mesh Cleanup and Repair

Raw reconstructed meshes usually need repair before they can be sliced or fitted.

| Defect | Detection | Repair |
| --- | --- | --- |
| Holes (boundary loops) | Boundary edge extraction | Fill by planar, curvature-continuous, or volumetric patching; avoid filling intentional openings |
| Non-manifold edges and vertices | Edge valence greater than two; pinched vertex fans | Split or remove offending elements, re-triangulate |
| Self-intersections | Triangle-triangle intersection tests | Remove, remesh locally, or run a volumetric re-extraction |
| Duplicate vertices and degenerate triangles | Merge by tolerance; area threshold | Weld vertices, delete zero-area faces |
| Inverted normals | Winding consistency, signed volume sign | Flip orientation consistently |
| Floating islands | Connected-component analysis | Delete small components |
| Spikes and noise | Local curvature or distance outliers | Bilateral or feature-preserving smoothing |
| Thin or overly detailed regions | Wall thickness analysis | Thicken, offset, or redesign (see Printability Checks) |

The signed volume of a closed, consistently oriented mesh uses the divergence theorem and gives a quick orientation check:

$$V = \frac{1}{6}\sum_{f\in F}\ \mathbf{v}_{0}^{f}\cdot\big(\mathbf{v}_{1}^{f}\times\mathbf{v}_{2}^{f}\big)$$

A negative volume indicates inverted (inside-out) orientation.

#### Smoothing

| Method | Behavior | Caution |
| --- | --- | --- |
| Laplacian | Moves each vertex toward the centroid of its neighbors | Shrinks the model and blurs features |
| Taubin ($\lambda|\mu$) | Alternates shrinking and expanding steps | Reduces shrinkage, still softens edges |
| Bilateral / feature-preserving | Weights by normal similarity | Parameter sensitive |
| Curvature-flow | Smooths according to mean curvature | Can erode thin features |

The Laplacian update with step $\lambda$ is:

$$\mathbf{v}_i' = \mathbf{v}_i + \lambda\,L(\mathbf{v}_i), \qquad L(\mathbf{v}_i)=\frac{1}{|\mathcal{N}_i|}\sum_{j\in\mathcal{N}_i}\mathbf{v}_j-\mathbf{v}_i$$

Smoothing reduces noise but also removes genuine detail, so apply the minimum needed and compare against the scan afterward.

#### Remeshing and Decimation

- **Decimation** reduces triangle count by collapsing edges according to an error metric. **Quadric Error Metrics (QEM)** pick collapses that minimize the sum of squared distances to the original planes. The cost of placing a vertex at $\mathbf{v}$ is $\mathbf{v}^{\top}Q\mathbf{v}$ with $Q$ the accumulated quadric matrix.
- **Isotropic remeshing** produces near-uniform triangle sizes, which improves downstream simulation and fitting stability.
- **Adaptive remeshing** keeps small triangles in high-curvature zones and large triangles on flat zones.
- Set the decimation tolerance well below the smallest feature and the target accuracy so that detail is preserved.

### Surface Fitting

Surface fitting approximates segments of the mesh or cloud with analytic or parametric surfaces. The aim is design intent: clean, dimensionable geometry rather than a faceted copy of the scan.

#### Segmentation First

Fitting a single surface to a whole part fails, so the data are partitioned into regions that each correspond to one surface.

| Technique | Idea |
| --- | --- |
| **Region growing** | Start from seed points; add neighbors with similar normals and low curvature |
| **RANSAC primitive detection** | Repeatedly fit planes, spheres, cylinders, cones, tori to random samples and retain those with many inliers |
| **Curvature-based segmentation** | Classify points by principal curvatures $\kappa_1,\kappa_2$ into planar, cylindrical, spherical, saddle, and so on |
| **Feature-edge detection** | Find creases via dihedral angle thresholds, then segment between them |
| **Clustering and graph cuts** | Group by normal, position, and fit residual |
| **Learned segmentation** | Neural networks label primitive types or parts [Unverified: generalization varies] |

The principal curvatures give the Gaussian and mean curvature:

$$K = \kappa_1\kappa_2, \qquad H = \frac{\kappa_1+\kappa_2}{2}$$

Typical classification: $K\approx0, H\approx0$ for planes; $K\approx0, H\neq0$ for cylinders and cones; $K>0$ for elliptic (sphere-like) regions; $K<0$ for saddle regions.

#### Fitting Analytic Primitives

Each primitive is fit by minimizing the sum of squared orthogonal distances to the data:

$$\min_{\boldsymbol{\theta}}\ \sum_{i} d\big(\mathbf{p}_i,\ \mathcal{S}(\boldsymbol{\theta})\big)^2$$

| Primitive | Parameters | Notes |
| --- | --- | --- |
| **Plane** | Normal $\mathbf{n}$, offset $d$ | Closed-form via the smallest eigenvector of the covariance of the points |
| **Sphere** | Center $\mathbf{c}$, radius $r$ | Linear algebraic initial fit, then nonlinear refinement |
| **Cylinder** | Axis point, axis direction, radius | Nonlinear; ambiguous on short arcs; needs a good initial axis |
| **Cone** | Apex, axis, half-angle | Nonlinear; often confused with cylinders on small angles |
| **Torus** | Center, axis, major and minor radii | Nonlinear; sensitive to initialization |

**Plane fit example.** For points with centroid $\bar{\mathbf{p}}$, the normal is the eigenvector with the smallest eigenvalue of the covariance matrix, and the offset is $d=\mathbf{n}\cdot\bar{\mathbf{p}}$. The point-to-plane distance is $|\mathbf{n}\cdot\mathbf{p}-d|$.

**Algebraic sphere fit.** Starting from $\lVert\mathbf{p}-\mathbf{c}\rVert^2=r^2$, expand to a linear system in unknowns $(\mathbf{c}, k)$ where $k=r^2-\lVert\mathbf{c}\rVert^2$:

$$2\,\mathbf{p}_i\cdot\mathbf{c} + k = \lVert\mathbf{p}_i\rVert^2$$

Solve by linear least squares, then recover $r=\sqrt{k+\lVert\mathbf{c}\rVert^2}$. Algebraic fits are fast but biased, so refine with a geometric (orthogonal distance) fit when accuracy matters.

Typical post-fit steps:

- Report **fit residuals** (RMS and maximum) per primitive to judge whether the primitive is justified.
- **Snap and constrain**: enforce parallelism, perpendicularity, concentric axes, equal radii, and symmetry within tolerance. Constraint snapping turns a fitted set of primitives into a coherent design.
- **Round to design values** only when residuals support it, for example snapping a 24.97 mm bore to 25 mm when the scan uncertainty is larger than the difference.

#### Free-Form Surface Fitting (NURBS and Splines)

Organic regions that no primitive describes are fit with **NURBS** patches. A tensor-product NURBS surface of degrees $p,q$ is:

$$\mathbf{S}(u,v)=\frac{\sum_{i=0}^{m}\sum_{j=0}^{n} N_{i,p}(u)\,N_{j,q}(v)\,w_{ij}\,\mathbf{P}_{ij}}{\sum_{i=0}^{m}\sum_{j=0}^{n} N_{i,p}(u)\,N_{j,q}(v)\,w_{ij}}$$

where $N_{i,p}$ are B-spline basis functions, $\mathbf{P}_{ij}$ are control points, and $w_{ij}$ are weights.

Fitting procedure:

1. **Parameterize** the data: assign each point a $(u,v)$ coordinate (chord-length, centripetal, or projection onto a base surface).
2. **Choose a knot vector and control net size**: more control points fit more detail but risk overfitting noise.
3. **Solve a regularized least squares** problem:

$$\min_{\mathbf{P}}\ \sum_{k}\lVert\mathbf{S}(u_k,v_k)-\mathbf{x}_k\rVert^2 \;+\; \lambda\,E_{\text{smooth}}(\mathbf{S})$$

where $E_{\text{smooth}}$ penalizes bending energy such as $\int\!\!\int \lVert\mathbf{S}_{uu}\rVert^2+2\lVert\mathbf{S}_{uv}\rVert^2+\lVert\mathbf{S}_{vv}\rVert^2\,du\,dv$.

4. **Reparameterize iteratively** by projecting points onto the current surface (foot-point projection) and refitting, which reduces error.

5. **Stitch patches** with continuity constraints ($G^0$ position, $G^1$ tangent, $G^2$ curvature) along shared boundaries.

A pragmatic route is to first build a quad-dominant mesh with an **automatic patch layout**, then fit a NURBS patch per quad region, which gives a clean, watertight surface network with controlled continuity.

#### Subdivision Surfaces

Subdivision surfaces (for example Catmull-Clark) refine a coarse control cage into a smooth limit surface and are widely used for organic modeling. Fitting a cage to a scan is an approximation problem. Subdivision surfaces can be converted to NURBS in many CAD tools, though the conversion is approximate near extraordinary vertices.

### Scan-to-CAD Reconstruction Workflow

```mermaid
flowchart LR
    A[Clean mesh] --> B[Align to a datum frame: planes, axes, origin]
    B --> C[Segment into regions]
    C --> D[Fit primitives and free-form patches]
    D --> E[Extract sketch profiles and sections]
    E --> F[Rebuild feature tree: extrude, revolve, loft, fillet]
    F --> G[Apply constraints and design values]
    G --> H[Deviation analysis against scan]
    H --> I{Within tolerance?}
    I -- No --> D
    I -- Yes --> J[Release parametric CAD]
```

Approaches differ in how much design intent is rebuilt:

| Approach | Description | Pros | Cons |
| --- | --- | --- | --- |
| **Mesh-only (direct print)** | Repair and print the mesh | Fast, preserves the as-scanned shape | Not editable, carries scan noise and wear |
| **Auto-surfacing** | Fit a NURBS surface network to the whole mesh | Fast to obtain a solid; follows the data closely | No feature tree; dimension editing is poor |
| **Feature-based (parametric) rebuild** | Fit primitives, sketches, and features in CAD | Editable, dimensioned, matches design intent | Time-consuming; needs expertise |
| **Hybrid** | Parametric for prismatic features, auto-surface for organic regions | Efficient balance | Requires careful interface handling |

Practical rules:

- Align the mesh to a **datum frame** first, using fitted planes and axes, so features sit on clean coordinates.
- Reverse engineer **the intended part**, not the worn or deformed scan. Scans include wear, warpage, and damage, so correct them where intent is clear.
- Use cross-sections of the mesh to extract sketch profiles for extrudes, revolves, and lofts.
- Keep a copy of the original scan as the **deviation reference** throughout.

### Deviation Analysis and Validation

After reconstruction or fitting, compare the result with the scan data. For each scan point $\mathbf{p}_i$, compute the signed distance $d_i$ to the model surface (positive outside, negative inside by convention):

$$\text{RMS}=\sqrt{\frac{1}{n}\sum_{i=1}^{n}d_i^{2}}, \qquad \text{Mean}=\frac{1}{n}\sum_i d_i, \qquad \text{Max}=\max_i |d_i|$$

Another useful measure is the **Hausdorff distance** between the data set $A$ and the model $B$:

$$d_H(A,B)=\max\Big\{\sup_{a\in A}\inf_{b\in B}\lVert a-b\rVert,\ \sup_{b\in B}\inf_{a\in A}\lVert a-b\rVert\Big\}$$

It captures the worst-case deviation but is sensitive to single outliers, so it is often reported with a percentile (for example, the 95th percentile of $|d_i|$).

Good practice:

- View a **color-mapped deviation map** to find systematic bias such as warping, shrinkage, or misalignment, which numeric summaries can hide.
- Compare the deviation with the **scanner's stated uncertainty**. A fit tighter than the measurement uncertainty is not meaningful.
- For critical dimensions, cross-check against an independent measurement such as calipers or a coordinate measuring machine (CMM).
- Verify **topology** (Euler characteristic, component count) and **manifold status** before export.

### Printability Checks on the Reconstructed Model

| Check | Concern | Action |
| --- | --- | --- |
| Watertight and manifold | Slicer cannot determine volume | Repair holes and non-manifold elements |
| Minimum wall thickness | Thin walls fail to print or break | Offset or thicken; compare against process minimum from vendor guidance |
| Overhangs and supports | Unsupported regions | Reorient or add supports |
| Triangle count and file size | Very large files slow slicers | Decimate within tolerance; consider 3MF |
| Feature resolution | Details below process resolution vanish | Simplify or enlarge |
| Scale and units | Wrong size output | Confirm units at export |
| Internal voids and trapped volumes | Powder or resin entrapment | Add drain/escape holes |
| Shrinkage compensation | Part ends smaller than nominal | Apply process-specific compensation |

### Practical Example: Poisson Reconstruction and Primitive Fitting in Python

The example uses Open3D to reconstruct a mesh with screened Poisson, trim unsupported regions, clean it, detect a dominant plane with RANSAC, and report deviation. API names reflect common usage and may vary by library version. File names are placeholders.

```python
import numpy as np
import open3d as o3d

# 1. Load a registered, cleaned point cloud (placeholder file name)
pcd = o3d.io.read_point_cloud("registered_scan.ply")

# 2. Normals: estimate, then orient consistently
pcd.estimate_normals(o3d.geometry.KDTreeSearchParamHybrid(radius=3.0, max_nn=50))
pcd.orient_normals_consistent_tangent_plane(k=30)

# 3. Screened Poisson reconstruction (depth controls resolution)
mesh, density = o3d.geometry.TriangleMesh.create_from_point_cloud_poisson(pcd, depth=9)

# 4. Trim low-support vertices (removes balloon artifacts over scan gaps)
density = np.asarray(density)
mesh.remove_vertices_by_mask(density < np.quantile(density, 0.05))

# 5. Cleanup
mesh.remove_degenerate_triangles()
mesh.remove_duplicated_triangles()
mesh.remove_duplicated_vertices()
mesh.remove_non_manifold_edges()
mesh.compute_vertex_normals()

# 6. Optional feature-preserving smoothing and decimation
mesh = mesh.filter_smooth_taubin(number_of_iterations=10)
mesh = mesh.simplify_quadric_decimation(target_number_of_triangles=200_000)

print("watertight:", mesh.is_watertight(),
      "| manifold edges:", mesh.is_edge_manifold(),
      "| triangles:", len(mesh.triangles))

# 7. Detect the dominant plane with RANSAC (a base or mounting face, for example)
plane, inliers = pcd.segment_plane(distance_threshold=0.2, ransac_n=3, num_iterations=2000)
a, b, c, d = plane
print(f"plane: {a:.4f}x + {b:.4f}y + {c:.4f}z + {d:.4f} = 0 | inliers: {len(inliers)}")

# 8. Deviation: distance from scan points to the reconstructed mesh
scene = o3d.t.geometry.RaycastingScene()
scene.add_triangles(o3d.t.geometry.TriangleMesh.from_legacy(mesh))
pts = o3d.core.Tensor(np.asarray(pcd.points), dtype=o3d.core.Dtype.Float32)
dist = scene.compute_distance(pts).numpy()
print("deviation mean/RMS/max (mm):",
      round(dist.mean(), 4), round(np.sqrt((dist**2).mean()), 4), round(dist.max(), 4))

o3d.io.write_triangle_mesh("reconstructed.stl", mesh)
```

**Output**

The script prints whether the mesh is watertight and edge-manifold with its triangle count, the fitted plane coefficients with the inlier count, and the unsigned deviation statistics between the scan points and the mesh. It then writes `reconstructed.stl`. Actual values depend on the data, depth setting, trimming quantile, units, and library version. Note that `compute_distance` returns unsigned distances here. A mesh that is not watertight after trimming needs hole filling before printing, since trimming deliberately opens the surface over poorly supported regions.

### Tools and Libraries

| Tool | Type | Notes |
| --- | --- | --- |
| Open3D | Open-source library | Poisson, ball pivoting, TSDF, RANSAC, mesh filtering and decimation |
| CGAL | Open-source C++ | Robust geometry, Poisson, advancing-front, alpha shapes, mesh processing |
| PCL | Open-source C++ | Surface reconstruction and filtering modules |
| MeshLab / PyMeshLab | Open-source GUI / Python | Poisson, ball pivoting, cleaning, remeshing, decimation |
| CloudCompare | Open-source GUI | Cloud-to-mesh distance, primitive fitting (RANSAC shape detection), cross sections |
| Meshmixer (legacy), Netfabb, Materialise Magics | Repair and print prep | Mesh repair and analysis; [Unverified] maintenance status and features vary |
| Geomagic Design X, Geomagic Wrap, other scan-to-CAD suites | Commercial | Auto-surfacing, parametric rebuild, deviation reports; features vary by version |
| Blender, Instant Meshes, QuadRemesher-type tools | Mesh/DCC | Remeshing and quad topology for patch layouts |
| OpenVDB | Open-source sparse volumes | Level-set operations, volume-to-mesh |

[Unverified] Product features and licensing change over time, so confirm in current documentation.

### Common Problems and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Inside-out patches or noisy blobs in Poisson output | Inconsistent normal orientation | Re-orient normals using sensor viewpoints or tangent-plane propagation |
| Balloon-like surface over unscanned areas | Poisson extrapolation | Trim by density, rescan the region, or accept an open surface |
| Fine detail smoothed away | Octree depth too low or heavy smoothing | Increase depth, use screened Poisson, reduce smoothing |
| Ball pivoting leaves many holes | Radius too small or density uneven | Use several radii, resample, then fill holes |
| Double or thick surface | Registration residual between scans | Improve registration, volumetric fusion, or filter the merged cloud |
| Sharp edges rounded | Marching cubes or implicit smoothing | Use dual contouring or fit primitives and recompute intersections |
| Mesh not watertight after repair | Complex holes or self-intersections | Volumetric re-extraction (voxelize and remesh), then validate |
| Cylinder fit has a skewed axis | Short arc or poor initialization | Use more surface coverage, constrain with neighboring features |
| NURBS patches show wavy or oscillating surfaces | Too many control points or weak regularization | Reduce degrees of freedom, raise the smoothness weight |
| Huge mesh files | Over-dense reconstruction | Adaptive remeshing, QEM decimation within tolerance, 3MF |
| Dimensions off from the real part | Scale, calibration, or shrinkage | Verify units, check against reference artifacts, apply compensation |
| Fitted primitives conflict (not parallel or concentric) | No constraints applied | Add geometric constraints and refit |

### Practical Guidance

1. **Verify inputs**: confirm registration quality, cleaning, units, and oriented normals before reconstructing.
2. **Match method to data**: Poisson or TSDF for noisy and non-uniform data, ball pivoting when points are clean and evenly spaced and fidelity to the samples is required.
3. **Tie parameters to physical scale**: derive depth, radii, and tolerances from point spacing and the smallest important feature.
4. **Trim and fill deliberately**: remove unsupported extrapolation, and fill only holes that are genuinely unscanned areas.
5. **Preserve features**: use feature-preserving smoothing and dual contouring, or fit primitives and intersect them to recover crisp edges.
6. **Choose the fitting depth to suit the goal**: direct mesh printing, auto-surfacing, or full parametric rebuild.
7. **Validate quantitatively**: deviation maps, RMS, percentile deviations, topology checks, and independent measurements.
8. **Document the pipeline**: record library versions, parameters, and units for reproducibility.

**Conclusion**

Mesh reconstruction converts discrete scan samples into a continuous surface, and surface fitting lifts that surface into clean, editable geometry. Implicit methods such as screened Poisson and volumetric fusion handle noise and produce watertight meshes, interpolating methods preserve original points on clean data, and learning-based methods can complete missing regions with plausible but unmeasured geometry. Primitive and NURBS fitting recover design intent, allowing dimensioning, constraints, and parametric rebuild. Across all stages, quality depends on input registration and normals, on parameters tied to physical scale, and on quantitative deviation checks against the original scan. Because algorithm behavior and numeric settings are dataset and version dependent, the values given here are starting points to be tuned and verified.

**Related Topics**

- Point cloud registration and pose graph optimization
- Marching cubes, dual contouring, and adaptive isosurface extraction
- Mesh repair, hole filling, and remeshing algorithms
- RANSAC primitive detection and constrained fitting
- NURBS fitting, patch layout, and continuity ($G^0$, $G^1$, $G^2$)
- Scan-to-CAD and feature-based parametric reverse engineering
- Deviation analysis and GD&T inspection from scan data
- TSDF fusion, OpenVDB, and sparse volumetric methods
- Neural implicit surfaces (DeepSDF, occupancy networks) and metric accuracy
- Printability analysis: wall thickness, overhangs, and shrinkage compensation
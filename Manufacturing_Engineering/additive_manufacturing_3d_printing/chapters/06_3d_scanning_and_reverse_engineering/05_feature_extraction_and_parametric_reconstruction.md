## Feature Extraction and Parametric Reconstruction


### Overview

**Feature extraction** identifies geometrically meaningful entities in scan data (planes, cylinders, cones, spheres, tori, sharp edges, fillets, sketch profiles, symmetry elements) from a point cloud or mesh. **Parametric reconstruction** uses those entities to rebuild an editable CAD model: a feature tree of sketches, extrudes, revolves, lofts, fillets, and patterns driven by dimensions and geometric constraints. The goal is **design intent**, not a faceted copy of the scan. A parametric model can be dimensioned, toleranced, modified, re-oriented for additive manufacturing (AM), compensated for shrinkage, and regenerated as variants, none of which a raw mesh supports.

**Key Points**

- A mesh records *what the surface looks like*. A parametric model records *how the part was designed*. Reverse engineering reconstructs the second from the first.
- The workflow is: align to a datum frame, segment, classify and fit primitives, detect relations (parallel, concentric, equal radius), extract sketch profiles, rebuild the feature tree, then validate by deviation analysis.
- Scans contain **wear, warpage, damage, and measurement noise**. The task is to recover the *intended* geometry, not to reproduce every defect.
- Fit residuals must be judged against **scanner uncertainty**. Snapping a dimension to a round design value is justified only when the scan uncertainty exceeds the difference.
- Automatic tools accelerate primitive detection, but feature-tree design decisions (feature order, sketch planes, dimensioning scheme) still require engineering judgment.
- Numeric thresholds in this reference are scale dependent starting points and should be tuned per dataset. Software behavior and function names vary by version.

### Input Data and Preparation

Feature extraction assumes a cleaned, registered mesh or point cloud with reliable normals.

| Requirement | Purpose | Typical action |
| --- | --- | --- |
| Registered single frame | Prevents double surfaces that corrupt fits | Global registration and pose graph optimization |
| Noise and outliers reduced | Stabilizes curvature and normal estimates | Outlier removal, mild feature-preserving smoothing |
| Oriented normals | Primitive detection and region growing rely on them | Orient toward sensor or propagate consistently |
| Even sampling density | Avoids biased fits in dense regions | Voxel or Poisson-disk resampling |
| Known units and scanner uncertainty | Sets fit and snapping tolerances | Record from calibration or datasheet |
| Watertight mesh (for some tools) | Needed for solid-based operations | Repair holes and non-manifold elements |

**Excessive smoothing is a trap.** It rounds sharp edges, shifts crease locations, and shrinks small radii, so subsequent fits are biased. Preserve edges during denoising whenever features will be extracted.

### Geometric Descriptors for Feature Detection

#### Local Surface Analysis

Local shape is derived from the covariance matrix of a neighborhood $\mathcal{N}(\mathbf{p})$ with centroid $\bar{\mathbf{p}}$:

$$C = \frac{1}{|\mathcal{N}|}\sum_{\mathbf{q}\in\mathcal{N}}(\mathbf{q}-\bar{\mathbf{p}})(\mathbf{q}-\bar{\mathbf{p}})^{\top}$$

With eigenvalues $\lambda_0\le\lambda_1\le\lambda_2$, the normal is the eigenvector of $\lambda_0$, and the **surface variation** (curvature proxy) is:

$$\sigma = \frac{\lambda_0}{\lambda_0+\lambda_1+\lambda_2}$$

Eigenvalue ratios also classify local structure:

| Pattern | Interpretation |
| --- | --- |
| $\lambda_0\approx 0$, $\lambda_1,\lambda_2$ comparable | Planar neighborhood |
| $\lambda_0,\lambda_1\approx 0$, $\lambda_2$ large | Linear structure (edge, thin ridge) |
| All three comparable | Corner or isotropic scatter |

#### Principal Curvatures

For a surface point, principal curvatures $\kappa_1,\kappa_2$ yield Gaussian curvature $K$ and mean curvature $H$:

$$K=\kappa_1\kappa_2,\qquad H=\frac{\kappa_1+\kappa_2}{2}$$

| Region type | $K$ | $H$ | Principal curvatures |
| --- | --- | --- | --- |
| Plane | $\approx 0$ | $\approx 0$ | Both $\approx 0$ |
| Cylinder | $\approx 0$ | $\neq 0$ | One $\approx 0$, one constant |
| Cone | $\approx 0$ | $\neq 0$ | One $\approx 0$, other varies with distance from apex |
| Sphere | $>0$ | $\neq 0$ | $\kappa_1\approx\kappa_2$ |
| Torus | Varies in sign | Varies | Two distinct constants along different directions |
| Saddle | $<0$ | Varies | Opposite signs |

Curvature estimated from noisy data is unstable, so it is usually computed on a larger neighborhood or from a locally fitted quadric patch. On a mesh, curvature can be computed with discrete operators such as the cotangent Laplacian and angle-deficit methods. The neighborhood size trades noise suppression against loss of small features.

#### Sharp Edge and Crease Detection

On a mesh, an edge is flagged as a **crease** when the dihedral angle between adjacent face normals exceeds a threshold $\theta_c$:

$$\theta_{ij}=\arccos(\mathbf{n}_i\cdot\mathbf{n}_j)>\theta_c$$

A typical $\theta_c$ is in the range of roughly 20 to 45 degrees, but this depends on tessellation and noise. [Inference] Thresholds should be tuned using a known sharp edge on the same scan. On point clouds, edge points are detected from eigenvalue patterns (high surface variation with one dominant direction), from normal discontinuities across a neighborhood, or by detecting points where two fitted planes meet within a small radius. Detected crease points are then linked into polylines and fitted with lines, arcs, or splines.

### Segmentation

A single analytic surface cannot describe a whole part, so the data is partitioned into regions that each correspond to one underlying surface.

| Method | Principle | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Region growing** | Grow from seeds, adding neighbors with similar normal and low curvature | Simple, produces connected patches | Sensitive to seed choice and thresholds; leaks across smooth fillets |
| **RANSAC shape detection** | Fit candidate primitives to random minimal samples, keep those with most inliers | Robust to noise and outliers, detects several primitive types | Can produce spurious or fragmented detections; needs distance and normal thresholds |
| **Hough-style voting** | Accumulate votes in parameter space | Robust for planes and simple shapes | Memory heavy for higher-dimensional parameters |
| **Curvature-based classification** | Label by $K$ and $H$ | Fast overview of surface types | Noise sensitive |
| **Edge-bounded segmentation** | Cut at detected creases, then group faces within each loop | Respects sharp boundaries | Misses smooth transitions (tangent-continuous blends) |
| **Graph cuts / clustering** | Optimize a labeling by normal, position, and fit residual | Handles complex partitions | Tuning heavy |
| **Learning-based segmentation** | Network predicts primitive type or part label per point | Can generalize across shapes | [Unverified] Accuracy on unseen industrial scans varies; labels need verification |

**RANSAC iteration count.** To find at least one all-inlier minimal sample with probability $P$ given inlier ratio $w$ and sample size $s$:

$$k=\frac{\ln(1-P)}{\ln(1-w^{s})}$$

Primitives need different minimal samples (a plane needs 3 points; with normals, a sphere, cylinder, or cone needs fewer points), so normals reduce the required iterations.

**Fillets and blends** are a common failure point. A smooth region between two primary surfaces has gradually changing normals and may be absorbed into a neighbor by region growing. Strategies include detecting fillets as constant-radius cylindrical or toroidal bands between already-fitted neighbors, segmenting primary surfaces first, and treating the leftover transitional regions as blend candidates to be recreated later with fillet features.

### Fitting Geometric Primitives

Each segment is fit by minimizing orthogonal distance to the data:

$$\min_{\boldsymbol{\theta}}\sum_i d\big(\mathbf{p}_i,\mathcal{S}(\boldsymbol{\theta})\big)^2$$

| Primitive | Parameters | Fitting notes |
| --- | --- | --- |
| **Plane** | Normal $\mathbf{n}$, offset $d$ | Closed form: the normal is the smallest eigenvector of the covariance; $d=\mathbf{n}\cdot\bar{\mathbf{p}}$ |
| **Sphere** | Center $\mathbf{c}$, radius $r$ | Linear algebraic fit, then geometric refinement |
| **Cylinder** | Axis point, axis direction, radius | Nonlinear; axis ambiguous for short arcs; initialize from normals (axis is perpendicular to normals) |
| **Cone** | Apex, axis, half-angle | Nonlinear; confusable with a cylinder at small half-angles |
| **Torus** | Center, axis, major radius $R$, minor radius $r$ | Nonlinear; sensitive to initialization; common in rounded corners and pipe bends |
| **Line / circle / ellipse (2D sketch entities)** | Position, direction, radii | Fit to section or edge polylines |
| **Extrusion / revolution surface** | Profile curve plus axis or direction | Detected by finding a constant direction or axis consistent with all normals |

**Algebraic sphere fit.** Expanding $\lVert\mathbf{p}-\mathbf{c}\rVert^2=r^2$ yields a linear system in $(\mathbf{c},k)$ with $k=r^2-\lVert\mathbf{c}\rVert^2$:

$$2\,\mathbf{p}_i\cdot\mathbf{c}+k=\lVert\mathbf{p}_i\rVert^2,\qquad r=\sqrt{k+\lVert\mathbf{c}\rVert^2}$$

Algebraic fits are fast but biased, so refine with a geometric (orthogonal distance) fit using Levenberg-Marquardt or Gauss-Newton.

**Cylinder axis from normals.** For a cylinder, all surface normals are perpendicular to the axis direction $\mathbf{a}$. The axis is therefore the eigenvector of the normal covariance matrix $\sum_i \mathbf{n}_i\mathbf{n}_i^{\top}$ with the smallest eigenvalue. The radius and axis position follow by projecting points onto the plane perpendicular to $\mathbf{a}$ and fitting a circle.

**Circle fit in 2D (Kasa algebraic fit).** For projected points $(x_i,y_i)$:

$$x_i^2+y_i^2 = 2 a x_i + 2 b y_i + c,\qquad r=\sqrt{c+a^2+b^2}$$

solved by linear least squares for center $(a,b)$.

**Model selection.** Choose the simplest primitive that explains the data within tolerance. A cone with a half-angle near zero should be a cylinder, and a torus with a very large major radius may be a cylinder. Compare candidate fits using residual RMS, the number of parameters, and information criteria, for example:

$$\text{BIC}=n\ln\!\left(\frac{\text{RSS}}{n}\right)+k\ln n$$

where $n$ is the number of points, $k$ the number of parameters, and RSS the residual sum of squares. Lower BIC favors a simpler model that fits adequately. [Inference] This criterion assumes roughly independent Gaussian residuals, which scan data only approximates.

#### Fit Quality Metrics

| Metric | Meaning |
| --- | --- |
| RMS residual | Typical orthogonal deviation of points from the primitive |
| Max residual / 95th percentile | Worst-case deviation, less outlier sensitive with percentiles |
| Inlier ratio | Fraction of segment points within tolerance |
| Coverage angle (for cylinders and spheres) | Fraction of the full surface sampled, since short arcs give poorly conditioned fits |
| Parameter uncertainty | Covariance of fitted parameters from the Jacobian, $\Sigma_\theta \approx \sigma^2 (J^{\top}J)^{-1}$ |

Short arcs and small patches produce large parameter uncertainty, particularly in radius and axis position, so prefer relations and constraints from well-sampled neighbors to pin them down.

### Constraint Inference and Design-Intent Recovery

Fitted primitives are individually accurate but not mutually consistent. Real designs have exact relationships that fitting only approximates.

| Relation | Detection test (within tolerance) | Constraint applied |
| --- | --- | --- |
| Parallel planes or axes | Angle between directions below $\epsilon_\theta$ | Parallel |
| Perpendicular | Angle within $\epsilon_\theta$ of 90 degrees | Perpendicular |
| Coaxial / concentric | Axis-to-axis distance below $\epsilon_d$ and parallel | Coaxial |
| Equal radius | Radii differ by less than $\epsilon_r$ | Equal radius |
| Tangent continuity | Adjacent surfaces share a boundary with matching normals | Tangent (fillet or blend) |
| Symmetry | Reflection or rotation maps the model onto itself within tolerance | Mirror or circular pattern |
| Regular spacing | Equal distances between repeated features | Linear pattern with spacing |
| Standard dimension | Value near a standard size (for example, nominal hole, thread, or stock thickness) | Round to the standard value |

Tolerance thresholds should be tied to the **scan uncertainty** $u$ and not chosen arbitrarily. A reasonable principle is to snap only when the deviation from the ideal is within the measurement uncertainty:

$$|x_{\text{fit}}-x_{\text{design}}| \le k\,u,\qquad k \approx 1\text{ to }2$$

[Inference] The coverage factor $k$ is a convention, and the appropriate value depends on the acceptable risk of wrongly snapping.

**Symmetry detection.** Candidate mirror planes can be found by aligning the mesh to its reflection with ICP or by testing planes through the centroid and perpendicular to principal axes. A candidate plane is validated by the RMS distance between the model and its reflection. Rotational and cyclic symmetry are tested similarly with candidate axes and angles $2\pi/n$.

**Wear and defect handling.** Worn threads, dented edges, sink marks, and warped planes should not be copied. Use neighboring undamaged geometry, symmetry, and engineering knowledge to infer the original form, and document these decisions.

**Design-value rounding example.** A fitted bore diameter of 24.97 mm with scan uncertainty of about 0.05 mm is consistent with a 25.00 mm nominal. A fitted 24.60 mm diameter is not within uncertainty of 25 mm and may be a legitimate feature (for example, a reduced bore or worn component), so it should not be snapped silently.

### Sketch Profile Extraction

Prismatic and revolved features are built from 2D profiles extracted from the scan.

1. **Choose sketch planes** from fitted planar faces (for example, a base face), mid-planes of symmetric features, or planes perpendicular to fitted axes.
2. **Slice the mesh** with the plane to obtain cross-section polylines, which are noisy and faceted.
3. **Segment the polyline** into lines and arcs at curvature extremes or corners. Common approaches are corner detection by turning angle, followed by recursive splitting (Douglas-Peucker style) and model selection between line, arc, and spline segments.
4. **Fit entities**: lines by orthogonal regression, arcs by circle fit, freeform sections by least squares B-splines.
5. **Close the loop** by enforcing endpoint coincidence and tangency where entities meet.
6. **Apply constraints** (horizontal, vertical, equal, tangent, concentric) and dimensions.
7. **Compare** the fitted sketch against the section polyline and iterate until the deviation is within tolerance.

A turning-angle test flags corners where successive tangent directions change sharply:

$$\phi_i=\arccos\!\left(\frac{(\mathbf{p}_i-\mathbf{p}_{i-1})\cdot(\mathbf{p}_{i+1}-\mathbf{p}_i)}{\lVert\mathbf{p}_i-\mathbf{p}_{i-1}\rVert\,\lVert\mathbf{p}_{i+1}-\mathbf{p}_i\rVert}\right)$$

Segments between corners with approximately constant curvature are tested as arcs, and those with near-zero curvature as lines.

**Revolve profiles.** For a turned part, fit the axis of revolution from the cylindrical, conical, and spherical regions, then slice with a plane containing the axis to obtain the half-profile. Revolving it reproduces the body.

**Extrusion detection.** A region is extruded along direction $\mathbf{d}$ if all normals are perpendicular to $\mathbf{d}$ ($\mathbf{n}_i\cdot\mathbf{d}\approx 0$). The direction is the smallest eigenvector of $\sum_i \mathbf{n}_i\mathbf{n}_i^{\top}$, and the profile is the section perpendicular to $\mathbf{d}$.

### Datum Frame and Alignment

Before fitting features, align the scan to a **datum reference frame** so the parametric model sits on clean coordinates.

1. **Primary datum**: fit the largest, most stable plane (a mounting or base face) and align its normal to a coordinate axis.
2. **Secondary datum**: fit a second plane or an axis (a long cylinder or edge) perpendicular to the first to fix rotation.
3. **Tertiary datum**: fit a third feature (a plane, hole axis, or pin) to fix the remaining translation.

This mirrors the 3-2-1 principle in GD&T datum schemes. It makes dimensions meaningful and simplifies pattern and symmetry detection. If the original drawing or functional datums are known, align to those. Otherwise choose datums that correspond to how the part mounts and functions, not just what is easiest to fit.

### Feature Tree Reconstruction

The extracted geometry is rebuilt into a feature-based CAD model.

#### Recommended Feature Order

| Stage | Typical features | Rationale |
| --- | --- | --- |
| 1. Base body | Extrude or revolve of the main profile | Establishes overall volume |
| 2. Major additive and subtractive features | Bosses, pockets, ribs, large holes, steps | Captures primary shape |
| 3. Patterns and symmetry | Linear, circular, mirror features | Encodes repeated design intent |
| 4. Functional details | Bores, counterbores, slots, threads (cosmetic or modeled) | Interfaces with mating parts |
| 5. Blends | Fillets, chamfers, drafts | Applied last to avoid fragile reference chains |
| 6. Freeform regions | Lofted or NURBS surfaces, hybrid with prismatic features | Organic or complex zones |

Applying fillets and chamfers last is standard practice because early blends make later edits and regeneration fragile.

#### Choosing Reconstruction Strategy by Region

| Region type | Preferred approach |
| --- | --- |
| Prismatic, machined, standard hole features | Fully parametric feature tree |
| Revolved or turned | Revolve from a fitted half-profile |
| Sheet-metal-like thin walls | Offset surfaces and thickness, or sheet-metal features |
| Cast or molded with draft | Parametric features plus draft angles |
| Organic or sculpted | Auto-surface (NURBS patches) or loft, then blend into prismatic features |
| Lattices and highly intricate micro-structure | Keep as mesh or implicit model; parametric reconstruction is impractical |

A **hybrid** workflow is common: rebuild functional interfaces and datum features parametrically, and use auto-surfaced patches for organic regions.

#### Threads

Threads in scans are difficult to model precisely. Typical practice is to identify the thread size by measuring the major diameter and pitch (from a section), match it to a standard series (for example, ISO metric or UNC), and then add a **standard thread feature** (cosmetic or modeled) to a plain hole or shaft of the nominal size. [Inference] Directly fitting helical geometry from noisy scan data is rarely worth the effort unless the thread profile itself is non-standard.

### Free-Form Surface Reconstruction

For regions no primitive describes, fit NURBS or other spline surfaces. A tensor-product NURBS surface of degrees $p,q$ is:

$$\mathbf{S}(u,v)=\frac{\sum_{i=0}^{m}\sum_{j=0}^{n}N_{i,p}(u)N_{j,q}(v)\,w_{ij}\,\mathbf{P}_{ij}}{\sum_{i=0}^{m}\sum_{j=0}^{n}N_{i,p}(u)N_{j,q}(v)\,w_{ij}}$$

Fitting is a regularized least-squares problem:

$$\min_{\mathbf{P}}\sum_k\lVert\mathbf{S}(u_k,v_k)-\mathbf{x}_k\rVert^2+\lambda E_{\text{smooth}}(\mathbf{S})$$

Practical steps:

1. **Patch layout**: divide the region into four-sided patches, ideally aligned to principal curvature directions or feature lines. Automatic quad remeshing followed by per-quad patch fitting is a common approach.
2. **Parameterize** the data points in $(u,v)$.
3. **Choose control net density** to fit real detail without fitting noise.
4. **Fit and reparameterize** iteratively through foot-point projection.
5. **Enforce continuity** across patch boundaries: $G^0$ (position), $G^1$ (tangent), and $G^2$ (curvature) where required for appearance or flow.
6. **Trim and knit** patches into a watertight shell and combine with prismatic features.

Freeform regions lack dimension-driven intent, so they are edited by control points or by re-fitting, and their parametric benefit is limited. Keep the control point count low enough that edits remain practical.

### Workflow Overview

```mermaid
flowchart TD
    A[Clean registered mesh or point cloud] --> B[Align to datum frame]
    B --> C[Detect creases and compute curvature]
    C --> D[Segment into regions]
    D --> E[Classify and fit primitives and splines]
    E --> F[Infer relations: parallel, coaxial, equal, symmetric]
    F --> G[Snap values within scan uncertainty]
    G --> H[Extract sketch profiles and axes]
    H --> I[Build feature tree: base, features, patterns, blends]
    I --> J[Deviation analysis against scan]
    J --> K{Within tolerance and intent preserved?}
    K -- No --> E
    K -- Yes --> L[Review design intent and add tolerances]
    L --> M[Export STEP and native CAD, plan AM or machining]
```

### Validation

#### Deviation Analysis

Compare the rebuilt model with the scan. For each scan point, compute the signed distance $d_i$ to the CAD surface:

$$\text{RMS}=\sqrt{\frac{1}{n}\sum_i d_i^2},\qquad \text{Mean}=\frac{1}{n}\sum_i d_i,\qquad \text{Max}=\max_i|d_i|$$

Report percentiles (for example, the 95th percentile of $|d_i|$), since the maximum is outlier sensitive. A color-mapped deviation display reveals systematic bias that summary statistics hide: global scaling error, warping, misaligned datums, or a feature built in the wrong position.

**Interpretation rules:**

- A deviation tighter than the scanner uncertainty is not meaningful.
- Intentional corrections (wear removal, snapped nominal values, restored damaged areas) will appear as deviations. They should be reviewed and documented, not eliminated.
- Check **feature-level deviation** (for example, hole position and diameter) in addition to global deviation, because a good global RMS can hide a mislocated small feature.

#### Design Intent and Engineering Checks

| Check | Verification |
| --- | --- |
| Edit robustness | Change key dimensions and confirm the model regenerates without failure |
| Constraint completeness | Sketches fully defined with no unintended degrees of freedom |
| Functional interfaces | Mating dimensions agree with the mating part or standard |
| Manufacturing feasibility | Draft, minimum wall, tool access, and process limits for the chosen method |
| Datum scheme | Datums reflect function, not scan convenience |
| Independent measurement | Critical dimensions verified by calipers or a coordinate measuring machine (CMM) |

### Practical Example: Primitive Detection and Cylinder Fit in Python

The following example uses Open3D and NumPy to detect planes with RANSAC, then fit a cylinder axis from normals on the remaining points and report residuals. API names reflect common usage and may vary by library version. File names and thresholds are placeholders.

```python
import numpy as np
import open3d as o3d

pcd = o3d.io.read_point_cloud("aligned_scan.ply")   # cleaned and registered
pcd.estimate_normals(o3d.geometry.KDTreeSearchParamHybrid(radius=2.0, max_nn=40))

# 1. Peel off dominant planes with sequential RANSAC
rest = pcd
planes = []
for _ in range(3):
    model, inl = rest.segment_plane(distance_threshold=0.15, ransac_n=3, num_iterations=3000)
    if len(inl) < 2000:          # stop when support is too small
        break
    planes.append((model, len(inl)))
    rest = rest.select_by_index(inl, invert=True)

for (a, b, c, d), n in planes:
    print(f"plane {a:.4f}x + {b:.4f}y + {c:.4f}z + {d:.4f} = 0  inliers={n}")

# 2. Cylinder fit on the remaining points (assume 'rest' is one bore or boss)
pts = np.asarray(rest.points)
nrm = np.asarray(rest.normals)

# Axis direction: smallest eigenvector of sum(n n^T) (normals are perpendicular to the axis)
M = nrm.T @ nrm
w, v = np.linalg.eigh(M)
axis = v[:, 0]                                   # eigenvalues are ascending

# Build a 2D frame perpendicular to the axis and fit a circle (Kasa fit)
u = np.cross(axis, [1, 0, 0]);  u = u / np.linalg.norm(u) if np.linalg.norm(u) > 1e-6 else np.cross(axis, [0, 1, 0])
u = u / np.linalg.norm(u)
vv = np.cross(axis, u)
x, y = pts @ u, pts @ vv
A = np.column_stack([2 * x, 2 * y, np.ones_like(x)])
rhs = x**2 + y**2
(cx, cy, k), *_ = np.linalg.lstsq(A, rhs, rcond=None)
radius = np.sqrt(k + cx**2 + cy**2)

# Residuals: radial distance from the fitted axis
resid = np.sqrt((x - cx)**2 + (y - cy)**2) - radius
print(f"axis = {np.round(axis, 4)}, radius = {radius:.3f}")
print(f"cylinder RMS = {np.sqrt((resid**2).mean()):.4f}, "
      f"95th pct |r| = {np.percentile(np.abs(resid), 95):.4f}")
```

**Output**

The script prints the coefficients and inlier counts of up to three detected planes, then the fitted cylinder axis direction, radius, RMS radial residual, and 95th percentile residual. Actual values depend on the data, units, thresholds, and library version. The cylinder fit assumes the remaining points belong to a single cylinder. In real scans, segment first (clustering or region growing) so that unrelated surfaces do not contaminate the fit. A large RMS relative to scanner uncertainty suggests mixed surfaces, a wrong primitive, or a poorly estimated axis.

### Tools and Software

| Tool | Type | Notes |
| --- | --- | --- |
| Geomagic Design X | Commercial scan-to-CAD | Guided primitive extraction, sketch and feature-tree rebuild, live transfer to CAD; features vary by version |
| SolidWorks ScanTo3D, Fusion mesh tools, Siemens NX, Creo reverse engineering extensions | CAD-integrated mesh tools | Mesh sections, mesh-to-solid, and fitting; capability varies by product and version |
| Rhino with plug-ins | NURBS and mesh | Mesh sections, surface fitting, and patch layout tools |
| Polyworks, Verisurf, GOM Inspect, Hexagon inspection suites | Metrology and inspection | Primitive fitting, alignment, and deviation reports |
| CloudCompare | Open-source GUI | RANSAC shape detection plugin, cross-sections, cloud-to-mesh distance |
| Open3D, PCL, CGAL | Open-source libraries | RANSAC, region growing, normals, and shape detection building blocks |
| CadQuery, build123d, FreeCAD (Python) | Code-based or open CAD | Script the rebuild from fitted parameters, enabling repeatable parametric models |
| Learning-based tools (for example, research code for primitive and CAD-sequence inference) | Research and emerging | [Unverified] Reliability on arbitrary industrial scans is not established; verify outputs |

[Unverified] Product capabilities and licensing change frequently, so confirm in current vendor documentation.

### Rebuilding in Code (Parametric Script Example)

Fitted parameters can drive a code-based CAD model so the result is regenerable. The sketch below uses the CadQuery Python API and illustrative values. The API reflects common usage and may vary by version.

```python
import cadquery as cq

# Parameters recovered from fitted primitives (mm), snapped within scan uncertainty
length, width, height = 60.0, 40.0, 12.0     # base block from fitted planes
bore_dia, bore_x      = 10.0, 15.0           # fitted cylinder, snapped to nominal
boss_dia, boss_h      = 18.0, 6.0            # fitted boss on the top face
edge_fillet           = 2.0                  # fitted blend radius

part = (
    cq.Workplane("XY").box(length, width, height)
    .faces(">Z").workplane()
    .pushPoints([(-bore_x, 0), (bore_x, 0)])  # symmetric pair, one mirror constraint
    .circle(boss_dia / 2).extrude(boss_h)
    .faces(">Z").workplane()
    .pushPoints([(-bore_x, 0), (bore_x, 0)])
    .hole(bore_dia)
    .edges("|Z").fillet(edge_fillet)
)

cq.exporters.export(part, "rebuilt_part.step")
cq.exporters.export(part, "rebuilt_part.stl")
```

**Output**

The script writes `rebuilt_part.step` (exact B-Rep for CAD exchange) and `rebuilt_part.stl` (for printing). Editing the parameter block regenerates the part. Mirror symmetry is encoded by using the same offset on both sides, which is how detected symmetry becomes an editable relationship.

### Applications in AM Workflows

| Goal | How parametric reconstruction helps |
| --- | --- |
| Replace an obsolete or unavailable part | Dimensioned model enables regeneration and modification |
| Improve a legacy design for AM | Add lattices, consolidate assemblies, change orientation, adjust wall thickness (DfAM) |
| Shrinkage and tolerance compensation | Apply scale or per-feature offsets to clean geometry instead of a noisy mesh |
| Custom fit (jigs, fixtures, enclosures, adapters) | Offset or Boolean against fitted mating surfaces |
| Remove wear or damage | Rebuild intended geometry for reproduction |
| Variants and families | Drive dimensions to produce sizes without rescanning |
| Inspection and compliance | Compare production scans against the reconstructed nominal with GD&T-style analysis |

### Common Problems and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Fitted cylinder axis is skewed | Short arc, mixed surfaces, poor initialization | Increase coverage, re-segment, initialize axis from normals, constrain with neighbors |
| Cone detected where a cylinder is expected | Slight taper from noise or a true draft | Compare residuals and BIC; check against draft in the design |
| Fillets merged into adjacent surfaces | Region growing leaks through tangent transitions | Segment primary surfaces first; detect blends as constant-radius bands |
| Many tiny fragmented primitives | Thresholds too tight for noise | Loosen distance and normal thresholds; denoise with edge preservation |
| Snapped values introduce deviation | Tolerance too loose or uncertainty underestimated | Tie snapping to scan uncertainty; review each snap |
| Model fails to regenerate when edited | Fragile references, fillets applied early, over-constrained sketches | Reorder features, reference datums, apply blends last, simplify constraints |
| Global deviation looks good but a feature is off | Local fit error hidden in global statistics | Check feature-level deviation and independent measurements |
| Sketch profile has jagged or wavy segments | Fitting each facet instead of simplifying | Simplify polylines, fit arcs and lines, enforce tangency |
| Symmetry not detected | Datum frame off, noise, or part truly asymmetric | Verify alignment, loosen tolerance modestly, confirm physically |
| Thread geometry unusable | Fitting helical detail from noisy data | Identify the standard size and add a thread feature |
| Freeform surface oscillates | Too many control points, weak regularization | Reduce degrees of freedom, increase the smoothness weight |
| Scan includes wear that was copied | No intent review | Restore intended geometry using symmetry and neighbors; document changes |

### Practical Guidance

1. **Scan for features**: capture enough coverage and resolution of critical surfaces, edges, and bores, because sparse short arcs produce poorly conditioned fits.
2. **Preserve sharp features** during cleaning and meshing, since smoothing biases extracted edges and radii.
3. **Align to functional datums** before fitting so dimensions and relations are meaningful.
4. **Segment before fitting**, and fit the simplest primitive that explains each region within tolerance.
5. **Tie thresholds to uncertainty**: scanner accuracy, registration error, and surface condition set what can be claimed.
6. **Recover intent, not defects**: use symmetry, patterns, standards, and engineering knowledge, and record every correction.
7. **Build a robust feature tree**: major features first, patterns and symmetry encoded, blends last, with fully defined sketches.
8. **Validate at feature and global level** with deviation maps and independent measurement of critical dimensions.
9. **Archive** the neutral-format model (STEP), the native file, the original scan, and the processing parameters for traceability.

**Conclusion**

Feature extraction and parametric reconstruction convert scan geometry into editable, dimensioned CAD by detecting surface types, fitting primitives and splines, inferring geometric relations, and rebuilding a robust feature tree. The central challenge is separating design intent from measurement noise, wear, and damage, which depends on tolerances grounded in scanner uncertainty and on engineering judgment about what the part was meant to be. Automated segmentation and fitting speed up the work, but constraint decisions, datum choice, and feature ordering determine whether the result is a usable, editable model. Validation by deviation analysis and independent measurement closes the loop. Because algorithm behavior, thresholds, and software capabilities vary by dataset and version, all numeric values here are starting points to be tuned and verified.

**Related Topics**

- Mesh reconstruction, repair, and remeshing
- RANSAC and Hough-based primitive detection
- NURBS fitting, patch layout, and surface continuity ($G^0$, $G^1$, $G^2$)
- Constraint solving and geometric constraint inference
- Datum reference frames and GD&T for inspection
- Deviation analysis and scan-to-CAD comparison
- Symmetry detection and pattern recognition in geometry
- Code-based CAD (CadQuery, build123d, OpenSCAD) for regenerable models
- Learning-based CAD reconstruction and primitive inference
- Design for Additive Manufacturing after reverse engineering
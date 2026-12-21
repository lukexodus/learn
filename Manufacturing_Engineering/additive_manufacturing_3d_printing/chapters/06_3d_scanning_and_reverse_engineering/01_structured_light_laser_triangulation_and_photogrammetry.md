## Structured Light, Laser Triangulation and Photogrammetry


### Overview

Structured light, laser triangulation, and photogrammetry are the three dominant **optical, non-contact 3D acquisition** techniques used to capture the geometry of physical objects for reverse engineering, inspection, and additive manufacturing (AM) workflows. All three recover depth from images using **geometric triangulation**, but they differ in how they establish correspondences:

- **Laser triangulation** projects a known laser point or line and observes it with a camera at a fixed baseline.
- **Structured light** projects a known pattern (stripes, binary codes, phase-shifted fringes) and decodes it per camera pixel.
- **Photogrammetry** uses only passive images from many viewpoints, matching natural features across images to reconstruct geometry (Structure from Motion and Multi-View Stereo).

The output is typically a **point cloud**, which is cleaned, registered, meshed, and optionally converted to parametric CAD or sent to print.

**Key Points**

- Active methods (laser, structured light) supply their own illumination and correspondence, so they work on featureless surfaces. Passive photogrammetry needs texture and overlapping views.
- Accuracy, resolution, speed, cost, and portability trade off against each other. No method dominates in all of them.
- Surface properties (gloss, transparency, dark or translucent materials, fine hair or mesh) strongly affect all optical methods. Matte developer sprays or removable coatings are commonly used on difficult surfaces.
- Accuracy figures depend on the instrument, calibration, working distance, object, and environment. Numeric values here are representative ranges, and any specific scanner's performance should be taken from its documentation and verified with a calibrated reference artifact.
- The scan is only the first step: registration, noise filtering, meshing, and hole filling decide whether the data are printable or usable for CAD.

### Fundamentals: Triangulation Geometry

All three techniques rely on the same principle. Two known viewpoints (or one viewpoint and one projector) observe the same point, and the point's 3D position follows from the intersection of two rays.

For a simple rectified stereo or camera-projector pair with baseline $B$, focal length $f$ (in pixels), and disparity $d$ (the pixel offset between the two observations), depth is:

$$Z = \frac{f\,B}{d}$$

Differentiating with respect to disparity gives the depth uncertainty for a disparity error $\delta d$:

$$\delta Z \approx \frac{Z^2}{f\,B}\,\delta d$$

**Implications of the error relation:**

- Depth error grows with the **square of distance**, so close working distances give much better accuracy.
- A longer **baseline** $B$ improves depth precision but increases occlusion (shadowed regions visible to one sensor only) and makes the system larger.
- A higher focal length (narrower field of view) or higher pixel density improves precision at the cost of coverage.

The general pinhole camera model projects a 3D point $\mathbf{X}$ to an image point $\mathbf{x}$:

$$\mathbf{x} \sim K\,[R \mid \mathbf{t}]\,\mathbf{X}, \qquad K = \begin{bmatrix} f_x & s & c_x \\ 0 & f_y & c_y \\ 0 & 0 & 1 \end{bmatrix}$$

where $K$ is the intrinsic matrix (focal lengths, skew $s$, principal point $(c_x, c_y)$) and $[R \mid \mathbf{t}]$ are the extrinsic rotation and translation. Lens distortion is added on top, typically as radial and tangential terms:

$$x_d = x\,(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + \text{tangential terms}, \qquad r^2 = x^2 + y^2$$

**Triangulation from two rays.** Given two camera centers $\mathbf{C}_1$, $\mathbf{C}_2$ and ray directions $\mathbf{d}_1$, $\mathbf{d}_2$, the 3D point is often estimated as the midpoint of the shortest segment between the rays, or by minimizing reprojection error with the Direct Linear Transform (DLT) followed by non-linear refinement.

### Laser Triangulation

#### Principle

A laser emits a point or a projected line. A camera, offset by a known baseline and angle, images the laser on the surface. The position of the laser spot or stripe in the image encodes depth.

For a laser line, each image row (or column) contains one profile, a set of depth samples along the line. Moving the sensor or the object (by a linear stage, turntable, robot arm, or handheld tracking) sweeps the line across the surface to build the full 3D shape.

With the laser at angle $\theta$ to the baseline and the camera ray at angle $\phi$, the range from the baseline follows from the law of sines:

$$Z = \frac{B\,\sin\theta\,\sin\phi}{\sin(\theta + \phi)}$$

#### Types of Laser Scanners

| Type | Description | Typical use |
| --- | --- | --- |
| Single-point laser | One spot, measures distance per point | Slow profiling, displacement sensors |
| Laser line (profile) scanner | Projects a line, captures a full profile per frame | Inspection lines, robot-mounted scanning, handheld scanners |
| Handheld laser scanner | Multiple crossing lines and self-positioning using markers or geometry | Reverse engineering of medium to large parts |
| Fixed-stage / turntable scanner | Object rotates under a fixed line scanner | Small objects, dental models, hobby scanning |
| Articulated-arm scanner | Line probe on a measuring arm | Metrology-style inspection |

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| High accuracy at close range and good repeatability | Specular and dark surfaces cause missed or noisy points |
| Works on many surfaces without a pattern | Laser speckle adds noise on rough or diffusing surfaces |
| Robust in moderate ambient light (narrow-band filters) | Line sweeps are sequential, so motion during scanning distorts data |
| Fast line rates for production inspection | Limited field of view per profile, requiring many passes |
| Eye-safety class laser variants available | Occlusion and shadowing along the baseline |

Representative accuracy for industrial laser line scanners is often in the range of tens of micrometers up to a few hundred micrometers depending on the field of view. [Unverified] Specific figures vary widely by device and should be taken from vendor datasheets and confirmed by verification measurements.

**Laser safety**: Scanners are classified by laser class (for example, Class 1 and 2 are generally considered low risk, while higher classes need eye protection and controlled access). Follow the manufacturer's safety instructions and local regulations.

### Structured Light Scanning

#### Principle

A projector casts a known 2D light pattern onto the object, and one or two cameras observe the deformed pattern. Because each projector pixel (or stripe) has a known identity, the system recovers correspondence between projector and camera directly, then triangulates.

The key advantage over laser line scanning is that **a whole area is captured in one shot or a short sequence**, giving millions of points per capture.

#### Pattern Coding Strategies

| Strategy | Description | Properties |
| --- | --- | --- |
| **Binary (Gray) code** | Sequence of black-and-white stripe patterns that uniquely encode each projector column | Robust to noise, needs $\lceil \log_2 N \rceil$ patterns for $N$ columns; resolution limited to stripe width |
| **Phase-shifting** | Sinusoidal fringes shifted by fixed phase steps; phase is decoded per pixel | Sub-pixel, high-resolution depth; sensitive to ambient light and surface reflectivity |
| **Gray code + phase shift** | Gray code resolves coarse period, phase refines | Common high-accuracy approach |
| **Multi-frequency phase unwrapping** | Several fringe frequencies resolve phase ambiguity | Robust unwrapping with fewer artifacts |
| **De Bruijn / color-coded patterns** | A single pattern whose local windows are unique | One-shot capture for moving subjects; lower accuracy |
| **Speckle / pseudo-random patterns** | Random dot pattern correlated between views | Used in compact depth cameras; moderate accuracy |
| **Fourier transform profilometry** | Single fringe image analyzed in frequency domain | Fast one-shot capture; assumes smooth surface |

#### Phase-Shifting Mathematics

For an $N$-step phase-shifting scheme, the intensity at a pixel for the $n$-th pattern is:

$$I_n(x,y) = A(x,y) + B(x,y)\cos\left(\phi(x,y) + \frac{2\pi n}{N}\right), \qquad n = 0,\dots,N-1$$

where $A$ is the background (ambient plus average) intensity, $B$ is the modulation amplitude, and $\phi$ is the phase to recover. The wrapped phase is:

$$\phi(x,y) = -\arctan\!\left(\frac{\sum_{n=0}^{N-1} I_n \sin(2\pi n/N)}{\sum_{n=0}^{N-1} I_n \cos(2\pi n/N)}\right)$$

For the common four-step case ($N = 4$, shifts of $0, \pi/2, \pi, 3\pi/2$):

$$\phi = \arctan\!\left(\frac{I_3 - I_1}{I_0 - I_2}\right)$$

The result is **wrapped** to $(-\pi, \pi]$ and must be **unwrapped** (using Gray code or multi-frequency methods) to an absolute phase $\Phi$. The projector coordinate is then related to the absolute phase by the fringe period $p$:

$$x_p = \frac{\Phi}{2\pi}\,p$$

The **data modulation** $\gamma = B/A$ is a useful quality metric, and pixels with low modulation (dark, shadowed, or saturated areas) are rejected.

#### System Components

- **Projector**: DLP or LCD or LED-based, defining pattern resolution and brightness.
- **Cameras**: One or two machine-vision cameras, usually monochrome with global shutter and a defined baseline to the projector.
- **Calibration**: Intrinsic parameters for each camera and projector, and the extrinsic transform between them. Checkerboard or circle-grid targets are typical.
- **Turntable or positioning**: Multiple views are registered into one model.
- **Software**: Pattern generation, phase decoding, triangulation, registration, and meshing.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Very high point density and accuracy over a measurement volume | Sensitive to ambient light and strong sunlight |
| Fast area capture | Specular, transparent, and very dark surfaces fail without treatment |
| Good for small to medium parts | Occlusions and shadows from projector and camera angles |
| Repeatable, calibrated measurement volumes | Subject motion during a multi-pattern sequence degrades quality |
| Color capture possible with a texture camera | Larger objects need many captures and registration |

Representative accuracy for professional structured light scanners can reach tens of micrometers on small volumes. [Unverified] Values depend strongly on field of view, calibration state, and surface properties, so verify against the manufacturer's accuracy specification (often given per standardized tests such as VDI/VDE 2634).

### Photogrammetry

#### Principle

Photogrammetry reconstructs 3D geometry from **overlapping 2D photographs** taken from many positions, with no active illumination. It solves for both the **camera poses** and the **3D structure** simultaneously.

The typical pipeline has these stages:

1. **Image acquisition** with sufficient overlap and varied viewpoints.
2. **Feature detection and description** (for example, SIFT, SURF, ORB, or learned features) to find distinctive keypoints.
3. **Feature matching** across image pairs, filtered with geometric verification (RANSAC with the fundamental or essential matrix).
4. **Structure from Motion (SfM)**: incremental or global estimation of camera poses and a sparse point cloud.
5. **Bundle adjustment**: joint non-linear refinement of cameras and points.
6. **Multi-View Stereo (MVS)**: dense reconstruction using photo-consistency across views.
7. **Meshing and texturing**: surface reconstruction (Poisson, Delaunay-based) and texture projection.
8. **Scaling and orientation**: applying known scale from scale bars or coded targets.

#### Epipolar Geometry

For corresponding points $\mathbf{x}$ and $\mathbf{x}'$ in two views, the fundamental matrix $F$ satisfies:

$$\mathbf{x}'^{\top} F\,\mathbf{x} = 0$$

For calibrated cameras, the essential matrix $E = K'^{\top} F K$ relates the relative pose by $E = [\mathbf{t}]_{\times} R$, and can be decomposed into rotation and (up-to-scale) translation. This is why **pure photogrammetry has an inherent scale ambiguity** unless a known length, calibrated stereo rig, or measured control points are included.

#### Bundle Adjustment

Bundle adjustment minimizes total reprojection error over all cameras $i$ and points $j$:

$$\min_{\{P_i\},\{\mathbf{X}_j\}} \sum_{i,j} \rho\!\left(\left\lVert \mathbf{x}_{ij} - \pi\!\left(P_i,\mathbf{X}_j\right)\right\rVert^2\right)$$

where $\pi$ is the projection function, $\mathbf{x}_{ij}$ is the observed image point, and $\rho$ is a robust loss function that reduces the influence of outliers. The problem is large but sparse and is solved with methods such as Levenberg-Marquardt using sparse linear algebra.

#### Ground Sample Distance and Accuracy

The object-space size of one pixel (ground sample distance, GSD) at distance $Z$ is:

$$\text{GSD} = \frac{Z\,p_{\text{pix}}}{f}$$

where $p_{\text{pix}}$ is the sensor pixel pitch and $f$ is the focal length (same units). Reconstruction accuracy is commonly some fraction to a few multiples of the GSD, depending on image geometry and texture. [Inference] This is a rule of thumb and actual accuracy should be validated against reference measurements.

#### Capture Best Practices

| Aspect | Guidance |
| --- | --- |
| Overlap | High overlap between neighboring images (commonly 60 to 80 percent or more); orbiting captures at multiple heights |
| Baseline-to-distance ratio | Moderate ratios give stronger geometry; extremely small baselines give noisy depth |
| Camera settings | Fixed focal length, fixed focus, small aperture for depth of field, fast shutter, low ISO, avoid zoom changes mid-capture |
| Lighting | Soft, even, diffuse light; avoid hard shadows that change between views; polarizers reduce specular reflections |
| Background | Static; moving backgrounds confuse matching (or mask them) |
| Texture | Add removable texture (speckle, markers, removable tape) to featureless objects |
| Scale | Include scale bars or coded targets with known distances |
| Image quality | Sharp, well-exposed, RAW capture where possible; avoid motion blur |
| Image count | Dozens for small objects, hundreds to thousands for large scenes |

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Low hardware cost: a camera or phone is enough | Needs textured, matte, static surfaces |
| Scales from tiny objects to buildings and terrain (with drones) | Scale is not recoverable without references |
| Captures color texture natively | Reflective, transparent, and featureless surfaces fail |
| Portable and flexible | Computationally heavy processing |
| Good for large or inaccessible objects | Accuracy usually lower than calibrated active scanners at small scale |

#### Software Landscape

| Category | Examples (non-exhaustive) |
| --- | --- |
| Open-source SfM / MVS | COLMAP, OpenMVG with OpenMVS, Meshroom (AliceVision), MVE |
| Commercial | RealityCapture, Agisoft Metashape, Pix4D, 3DF Zephyr |
| Mobile / consumer | Apps using photo capture or LiDAR-assisted capture on supported devices |
| Neural reconstruction | NeRF and Gaussian-splatting-based pipelines, which are mainly view synthesis methods; [Unverified] conversion to metrically accurate meshes for engineering use is still an active area |

Software features and versions change frequently, so verify current capabilities and licenses.

### Comparison of the Three Techniques

| Criterion | Laser triangulation | Structured light | Photogrammetry |
| --- | --- | --- | --- |
| Illumination | Active (laser) | Active (projected pattern) | Passive (ambient or controlled light) |
| Capture mode | Line or point sweep | Area capture, multi-pattern or one-shot | Many images, offline processing |
| Typical accuracy | High at close range | High over its calibrated volume | Moderate to high with careful capture |
| Point density | High along scan lines | Very high (area) | Depends on image resolution and texture |
| Speed | Fast sweeping, continuous | Fast per view | Fast capture, slow processing |
| Scale recovery | Metric from calibration | Metric from calibration | Requires scale references |
| Surface sensitivity | Specular, dark, translucent issues | Specular, dark, translucent issues | Needs texture; shiny and transparent fail |
| Ambient light | Moderate tolerance | Sensitive | Sensitive to lighting consistency |
| Portability | Handheld to fixed | Tripod-based to handheld | Highly portable |
| Cost | Mid to high | Mid to high | Low to mid (software may be costly) |
| Best for | Inspection lines, medium parts, handheld scanning | Small to medium parts, high detail | Large objects, texture capture, low-cost scanning |

### Workflow: From Scan to Printable Model

```mermaid
flowchart TD
    A[Define goal: inspection, replication, or redesign] --> B[Select method by size, accuracy, surface]
    B --> C[Prepare object: developer spray, markers, fixturing]
    C --> D[Calibrate scanner or camera]
    D --> E[Acquire data from multiple viewpoints]
    E --> F[Align and register scans: markers, features, ICP]
    F --> G[Filter noise and remove outliers]
    G --> H[Merge into a single point cloud]
    H --> I[Surface reconstruction: Poisson or Delaunay mesh]
    I --> J[Mesh repair: holes, non-manifold edges, self-intersections]
    J --> K{Need parametric CAD?}
    K -- Yes --> L[Fit primitives and surfaces, rebuild CAD]
    K -- No --> M[Remesh, decimate, smooth]
    L --> N[Validate against scan: deviation analysis]
    M --> N
    N --> O[Export STL / 3MF and slice]
    O --> P[Print and inspect]
```

#### Registration and the ICP Algorithm

Multiple scans are aligned into a common frame. When no markers are used, the Iterative Closest Point (ICP) algorithm minimizes distances between overlapping point sets. Given source points $\mathbf{p}_i$ and their closest target points $\mathbf{q}_i$, each iteration solves for the rigid transform:

$$\min_{R,\mathbf{t}} \sum_{i} \left\lVert R\,\mathbf{p}_i + \mathbf{t} - \mathbf{q}_i \right\rVert^2$$

and then updates the correspondences. A point-to-plane variant uses surface normals $\mathbf{n}_i$ and often converges faster:

$$\min_{R,\mathbf{t}} \sum_{i} \left( \left(R\,\mathbf{p}_i + \mathbf{t} - \mathbf{q}_i\right)\cdot \mathbf{n}_i \right)^2$$

ICP needs a **reasonable initial alignment**, since it converges to a local minimum. Coarse alignment can come from markers, feature descriptors (such as FPFH), or manual picking. A final **global registration** step distributes accumulated error across all scans to avoid drift.

#### Meshing

Common surface reconstruction approaches:

- **Poisson surface reconstruction**: Solves for an indicator function from oriented points to produce a watertight surface. Requires good normals and tends to smooth fine detail and fill holes by extrapolation.
- **Ball pivoting and Delaunay-based methods**: Connect points directly, preserving detail but needing clean, evenly sampled data.
- **Moving Least Squares / implicit methods**: Smooth noisy data into an implicit surface that is then meshed.

Mesh cleanup typically includes removing duplicate points and floating islands, filling holes, fixing non-manifold edges, and checking for self-intersections. A manifold, watertight mesh is generally necessary for slicing.

#### Deviation Analysis

To check how well a mesh or CAD model matches the scan, compute the signed distance from each scan point to the model surface and display it as a color map. Common summary statistics are the mean deviation and the RMS deviation:

$$\text{RMS} = \sqrt{\frac{1}{n}\sum_{i=1}^{n} d_i^2}$$

### Practical Example: Point Cloud Registration and Meshing with Python

The following example uses the Open3D library to register two partial scans with ICP and reconstruct a mesh. The API shown reflects common usage, and behavior can vary by library version. The file names are placeholders.

```python
import numpy as np
import open3d as o3d

# 1. Load two overlapping scans (placeholder file names)
src = o3d.io.read_point_cloud("scan_view1.ply")
tgt = o3d.io.read_point_cloud("scan_view2.ply")

# 2. Downsample and estimate normals for stable registration
voxel = 0.5  # mm, chosen relative to point spacing
src_d = src.voxel_down_sample(voxel)
tgt_d = tgt.voxel_down_sample(voxel)
for pc in (src_d, tgt_d):
    pc.estimate_normals(o3d.geometry.KDTreeSearchParamHybrid(radius=voxel*3, max_nn=30))

# 3. Point-to-plane ICP from an initial guess (identity here; use a coarse alignment in practice)
init = np.eye(4)
result = o3d.pipelines.registration.registration_icp(
    src_d, tgt_d,
    max_correspondence_distance=voxel * 2,
    init=init,
    estimation_method=o3d.pipelines.registration.TransformationEstimationPointToPlane()
)
print("fitness:", round(result.fitness, 3), "inlier RMSE:", round(result.inlier_rmse, 4))

# 4. Apply transform, merge, and clean
src.transform(result.transformation)
merged = src + tgt
merged, _ = merged.remove_statistical_outlier(nb_neighbors=20, std_ratio=2.0)
merged.estimate_normals()
merged.orient_normals_consistent_tangent_plane(30)

# 5. Poisson reconstruction and low-density trimming
mesh, densities = o3d.geometry.TriangleMesh.create_from_point_cloud_poisson(merged, depth=9)
d = np.asarray(densities)
mesh.remove_vertices_by_mask(d < np.quantile(d, 0.02))   # trim poorly supported regions
mesh.remove_degenerate_triangles()
mesh.remove_non_manifold_edges()

o3d.io.write_triangle_mesh("merged_mesh.stl", mesh)
print("watertight:", mesh.is_watertight(), "triangles:", len(mesh.triangles))
```

**Output**

The script prints the ICP `fitness` (fraction of inlier correspondences) and `inlier RMSE`, then writes `merged_mesh.stl` and prints whether the mesh is watertight and its triangle count. Actual values depend on the data, overlap, initial alignment, and library version. A low fitness score signals poor overlap or a poor initial guess, and a mesh that is not watertight needs additional hole filling before printing.

### Surface Preparation and Difficult Materials

| Surface condition | Problem | Mitigation |
| --- | --- | --- |
| Glossy or metallic | Specular saturation, missing data, multipath reflection | Matte developer or scanning spray, cross-polarization, change angle |
| Transparent or translucent | Light passes through or scatters inside | Opaque coating (removable), or alternative method |
| Very dark | Low signal | Higher exposure, lighter coating |
| Featureless or uniform | No features for photogrammetry | Add speckle pattern or markers; use an active method |
| Fine hair, fur, mesh, thin edges | Incomplete data | Accept limits, scan from multiple angles, manual rebuild |
| Deformable or living subjects | Motion distorts data | Fast one-shot capture, multi-camera rigs |
| Deep cavities and undercuts | Occlusion | Additional viewpoints, repositioning, or CT scanning for internal geometry |

Spray coatings add a thin layer of thickness that can bias measurements at micron scale. Choose products designed for this purpose and verify they are compatible with the object.

### Calibration and Accuracy Verification

- **Calibration**: Camera and projector intrinsics (focal length, principal point, distortion) and extrinsics are estimated from images of a known target, for example by Zhang's method using a planar checkerboard. Recalibrate after impacts, temperature changes, or lens changes.
- **Reference artifacts**: Scan calibrated objects, such as spheres on a bar or step gauges, to verify length and form errors. Sphere-spacing error and probing error are common acceptance metrics.
- **Standards**: Optical scanner acceptance often follows guideline families such as VDI/VDE 2634 (optical 3D measuring systems) and ISO 10360 for coordinate measuring systems. Check the current versions and their applicability to your instrument.
- **Environment**: Stabilize temperature, minimize vibration, and control ambient light. Allow warm-up time for projectors and sensors.
- **Uncertainty**: Report scan results with an uncertainty estimate where decisions depend on them, since optical accuracy varies with surface, angle, and distance.

### Selection Guidance

| Use case | Likely good fit | Rationale |
| --- | --- | --- |
| Small precision parts, dental models, jewelry | Structured light (fixed, turntable) | High resolution over a small volume |
| Medium to large industrial parts, on-site reverse engineering | Handheld laser or structured-light scanner | Portable with good accuracy |
| Production line inspection | Fixed laser line profile sensors | Speed and repeatability |
| Large objects, vehicles, architecture, terrain | Photogrammetry (with scale control) or long-range scanners | Coverage and cost |
| Textured, colored artifacts (cultural heritage, props) | Photogrammetry or structured light with color | Texture fidelity |
| Hobby and low budget | Smartphone photogrammetry or entry-level scanners | Low cost |
| Reflective or transparent objects | Coated surface plus active scanning, or alternative methods | Surface preparation needed |
| Internal geometry | Not optical; consider CT scanning | Optical methods see only exterior surfaces |

### Common Problems and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Holes in the scan | Occlusion, specular surface, shadows | More viewpoints, matte spray, change angles |
| Noisy or rough surface | Low light, speckle, poor focus, long distance | Reduce distance, improve lighting, filter |
| Misaligned scans or doubled surfaces | Poor registration, drift, object moved | Add markers, fix the object, global registration |
| Warped or scaled model | Missing scale reference or bad calibration | Add scale bars, recalibrate |
| Photogrammetry fails to reconstruct | Too few features, blur, low overlap | Add texture, reshoot with more overlap |
| Mesh not watertight | Holes, non-manifold edges | Repair, hole fill, or re-run reconstruction |
| Fine features lost | Over-smoothing or decimation, low resolution | Reduce smoothing, increase point density, scan finer |
| Ghost surfaces | Moving subject or lighting changes | Stabilize subject and lighting |
| Inaccurate dimensions | Calibration drift, temperature | Verify against artifacts, recalibrate |

**Conclusion**

Laser triangulation, structured light, and photogrammetry convert physical objects into digital geometry through the same underlying triangulation principle, but with different trade-offs in accuracy, speed, cost, portability, and surface requirements. Laser and structured light systems give calibrated, metric, high-quality data on cooperative surfaces, while photogrammetry offers flexibility, color, and low cost at the price of scale ambiguity and a dependence on surface texture. The quality of the end result depends as much on surface preparation, capture strategy, registration, and mesh processing as on the sensor itself. Stated accuracies are specific to each instrument and setup, so verify them with reference artifacts and validate the final model by deviation analysis before it is used for CAD reconstruction, inspection, or printing.

**Related Topics**

- Camera calibration (Zhang's method, distortion models, bundle adjustment)
- ICP variants, global registration, and feature-based alignment (FPFH, RANSAC)
- Poisson, ball pivoting, and implicit surface reconstruction
- Time-of-flight, LiDAR, and phase-shift laser scanning
- Industrial CT scanning for internal geometry
- Scan-to-CAD parametric reconstruction
- Mesh repair, hole filling, and remeshing for printability
- Deviation analysis and GD&T inspection from scan data
- VDI/VDE 2634 and ISO 10360 acceptance testing
- Neural reconstruction (NeRF, Gaussian splatting) and metric accuracy considerations
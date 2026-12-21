## Tessellation, Chord Tolerance and Faceting Error


### Overview

**Tessellation** is the process of approximating a smooth, exact surface with a set of flat polygons, almost always triangles. In additive manufacturing (AM), tessellation is the step that converts a CAD solid into the mesh that formats such as STL and 3MF store and that slicers consume. Because flat triangles cannot reproduce curvature exactly, every tessellated model contains a geometric deviation from the original design, called **faceting error**. The main user-controlled parameter that limits this error is the **chord tolerance** (also called chordal deviation, chord height or sagitta tolerance).

Three refreshers help before going further:

- **Boundary representation (B-rep):** a solid described by exact faces (planes, cylinders, NURBS surfaces), edges and vertices. B-rep is what native CAD and neutral STEP files store.
- **Triangle mesh:** a set of vertices and triangular facets. Each facet is planar, so curvature is represented only by the angle between neighboring facets.
- **Slicer:** software that intersects the mesh with horizontal planes to produce layer contours and toolpaths. The slicer works on the mesh, not on the original B-rep, so any error introduced during tessellation propagates into the printed part.

**Key Points**

- Tessellation always **under- or over-approximates** curved geometry. For a convex surface, a triangle mesh with vertices on the true surface lies *inside* it, so printed parts tend to be slightly undersized at convex features and slightly oversized at concave ones (such as holes) [consequence of vertex placement; depends on exporter behavior].
- **Chord tolerance** bounds the maximum distance between the true surface and a facet. **Angular tolerance** bounds the angle between adjacent facet normals. Most CAD exporters expose one or both.
- Facet count grows quickly as tolerance tightens. For a circle, the segment count scales roughly with $1/\sqrt{s}$, so a 100-fold tighter tolerance multiplies segments by about 10.
- A tolerance finer than the process can resolve inflates file size and slicing time without improving the part.
- Tessellation quality also includes **triangle shape** (aspect ratio) and **mesh validity** (watertight, manifold, consistent normals), not only deviation.

### Where Tessellation Occurs in the AM Chain

```mermaid
flowchart LR
    A[Native CAD or STEP B-rep] --> B[Tessellation: chord and angular tolerance]
    B --> C[Triangle mesh STL or 3MF]
    C --> D[Mesh repair and orientation]
    D --> E[Slicing into layer contours]
    E --> F[Toolpaths or scan vectors]
    F --> G[Printed part]
    B -. faceting error .-> G
    E -. staircase error .-> G
```

Two geometric error sources coexist in the final part: **faceting error** from tessellation (in-plane and out-of-plane approximation of curvature) and **staircase error** from layering (stepped approximation of sloped surfaces). Reducing one does not reduce the other.

### Geometry of Faceting Error

#### Chord Deviation on a Circle

Consider a circular arc of radius $r$ approximated by a straight chord of length $c$. The maximum distance between the arc and the chord, measured at the arc midpoint, is the **sagitta** $s$:

$$s = r - \sqrt{r^2 - \left(\tfrac{c}{2}\right)^2}$$

If each chord subtends a central angle $\theta$, then:

$$c = 2r\sin\left(\tfrac{\theta}{2}\right), \qquad s = r\left(1 - \cos\tfrac{\theta}{2}\right)$$

For small $\theta$, a useful approximation follows from the series expansion of cosine:

$$s \approx \frac{r\,\theta^2}{8} \approx \frac{c^2}{8r}$$

#### Solving for Required Segment Count

Given a target chord tolerance $s$, the largest permissible central angle is:

$$\theta_{\max} = 2\arccos\left(1 - \frac{s}{r}\right)$$

The number of segments needed for a full circle is:

$$N = \left\lceil \frac{2\pi}{\theta_{\max}} \right\rceil$$

Using the small-angle approximation, this simplifies to:

$$N \approx \pi\sqrt{\frac{2r}{s}}$$

**Example**

A cylindrical hole of radius $r = 5$ mm tessellated to a chord tolerance $s = 0.005$ mm:

$$\theta_{\max} = 2\arccos\left(1 - \frac{0.005}{5}\right) = 2\arccos(0.999) \approx 2(0.04473) = 0.08946\ \text{rad}$$



$$N = \left\lceil \frac{2\pi}{0.08946} \right\rceil = \lceil 70.24 \rceil = 71$$

Using the approximation: $N \approx \pi\sqrt{2(5)/0.005} = \pi\sqrt{2000} \approx 140.5$.

**Output**

The exact formula gives 71 segments, while the approximation above gives about 140. These do not agree, which signals an algebra slip in the approximation. The correct small-angle form follows from $s \approx r\theta^2/8$, giving $\theta \approx \sqrt{8s/r}$ and therefore:

$$N = \frac{2\pi}{\theta} \approx 2\pi\sqrt{\frac{r}{8s}} = \pi\sqrt{\frac{r}{2s}}$$

Evaluating: $N \approx \pi\sqrt{5/(2 \times 0.005)} = \pi\sqrt{500} \approx 70.2$, which agrees with the exact result of 71. The corrected scaling is $N \approx \pi\sqrt{r/(2s)}$, and the earlier shorthand $\pi\sqrt{2r/s}$ should not be used.

#### Scaling Behavior

From $N \approx \pi\sqrt{r/(2s)}$:

| Change | Effect on segment count $N$ |
| --- | --- |
| Tolerance $s$ reduced by 4× | $N$ doubles |
| Tolerance $s$ reduced by 100× | $N$ increases by 10× |
| Radius $r$ increased by 4× at fixed $s$ | $N$ doubles |

For a cylinder of length $L$ cut into triangle strips, the facet count is roughly $2N$ per longitudinal segment, so file size scales with $N$ and with the number of distinct curved features.

#### Table of Segment Counts

Values computed from the exact formula $N = \lceil 2\pi / (2\arccos(1 - s/r)) \rceil$:

| Radius $r$ (mm) | $s = 0.1$ mm | $s = 0.05$ mm | $s = 0.01$ mm | $s = 0.001$ mm |
| --- | --- | --- | --- | --- |
| 2 | 15 | 21 | 45 | 141 |
| 5 | 23 | 32 | 71 | 223 |
| 10 | 32 | 45 | 100 | 315 |
| 25 | 50 | 71 | 158 | 499 |

Counts are rounded up to whole segments and rounded-for-illustration at the table level; recompute with the formula for any value that matters.

### Dimensional Consequences: Inscribed vs. Circumscribed

Standard tessellators place **all vertices on the true surface**. The chords then lie inside a convex arc, so the mesh underestimates the cylinder radius between vertices.

The **average radial error** across a chord is smaller than the maximum. For a chord of half-angle $\alpha = \theta/2$, the mean radius of the polygon edge relative to $r$ is:

$$\bar{r} = \frac{r\sin\alpha}{\alpha}$$

so the mean relative shrinkage is:

$$\epsilon_{\text{mean}} = 1 - \frac{\sin\alpha}{\alpha} \approx \frac{\alpha^2}{6}$$

**Example**

The previous hole ($r = 5$ mm, $N = 71$) has $\alpha = \pi/71 = 0.04425$ rad:

$$\epsilon_{\text{mean}} \approx \frac{0.04425^2}{6} = 3.26 \times 10^{-4}$$



$$\Delta r_{\text{mean}} = 5 \times 3.26 \times 10^{-4} \approx 0.0016\ \text{mm}$$

**Output**

The mean radial deficit is about 1.6 µm, which is one third of the 5 µm maximum chord tolerance. The facet-induced difference between the digital model and the true cylinder is therefore small compared with typical process accuracy, but it is systematic.

#### Which Direction Does the Error Go?

| Feature | Vertices on true surface | Effect on printed part |
| --- | --- | --- |
| External cylinder (convex) | Polygon inscribed | Slightly smaller diameter |
| Hole (concave) | Polygon inscribed in the *void* | Hole polygon is smaller, so material gets *added*, making the hole slightly smaller |
| Flat faces | Exact | No faceting error |
| Spheres, fillets | Inscribed | Slightly undersized, with facet visibility at low tolerance |

Both features lose a little material in the sense that the solid's boundary moves toward the feature's center of curvature for convex shapes. For holes, the boundary moves into the void space between true-surface points, so holes print slightly small. Some tessellators or compensation workflows offset vertices to center the error about the true surface; this is software-dependent [version-dependent].

### Tolerance Parameters in Practice

#### Common Controls

| Parameter | Definition | Typical Unit |
| --- | --- | --- |
| **Chord tolerance / deviation** | Maximum distance between true surface and facet | mm or % of size |
| **Angular tolerance** | Maximum angle between adjacent facet normals (or subtended by an edge) | degrees or radians |
| **Maximum edge length** | Upper bound on triangle edge length | mm |
| **Aspect ratio limit** | Maximum ratio of longest edge to shortest altitude | dimensionless |
| **Relative vs. absolute mode** | Tolerance scaled by part size or applied absolutely | flag |

Controls and naming vary between CAD systems and mesh libraries. Many exporters use a **resolution preset** (coarse, fine, custom) that maps to internal tolerance values, and the mapping differs by software and version [version-dependent].

#### Relationship Between Chord and Angular Tolerance

For a circle of radius $r$ with chord tolerance $s$, the equivalent angular tolerance is $\theta_{\max}$ from above. Where the chord control is relative and the angular control is independent, the tighter of the two governs.

**Example**

A fillet of radius $r = 1$ mm with chord tolerance $s = 0.01$ mm and angular tolerance $10^\circ$ ($0.1745$ rad):

$$\theta_{s} = 2\arccos(1 - 0.01) = 2(0.14190) = 0.2838\ \text{rad} \approx 16.3^\circ$$

Since $10^\circ < 16.3^\circ$, the angular tolerance governs for this feature, so segments subtend at most $10^\circ$ and the actual chord deviation is:

$$s = 1 \times \left(1 - \cos 5^\circ\right) = 0.00381\ \text{mm}$$

**Output**

The angular limit produces a deviation of about 3.8 µm, tighter than the 10 µm chord setting. On small radii the angular tolerance tends to dominate, and on large radii the chord tolerance dominates.

### Choosing a Tolerance for AM

#### Matching Tolerance to Process Resolution

A practical guideline is to set the chord tolerance **below the smallest meaningful process resolution**, so tessellation does not add a visible error source. Indicative process scales (machine- and material-dependent) [Unverified for any specific machine]:

| Process Family | Representative Feature Scale | Suggested Chord Tolerance Range |
| --- | --- | --- |
| FFF / FDM | Line width ~0.4 mm, layer ~0.1-0.3 mm | 0.01-0.05 mm |
| Vat photopolymerization (SLA/DLP) | Voxel/pixel ~0.025-0.1 mm | 0.005-0.02 mm |
| Laser powder bed fusion | Spot ~0.05-0.1 mm, layer ~0.02-0.06 mm | 0.005-0.02 mm |
| Binder jetting / SLS polymer | Feature ~0.1-0.3 mm | 0.01-0.05 mm |

These ranges are starting heuristics, not standards. Part function (sealing surfaces, press fits, optical surfaces) can justify tighter values, and large decorative parts can justify looser ones.

#### Facet Count and File Size

Binary STL stores 50 bytes per triangle (12 bytes per normal and 36 bytes for three vertices, each of 3 float32 values, plus a 2-byte attribute count) plus an 80-byte header and a 4-byte count.

$$\text{size}_{\text{bytes}} = 84 + 50\,N_{\triangle}$$

**Example**

A mesh with 2,000,000 triangles:

$$\text{size} = 84 + 50 \times 2{,}000{,}000 = 100{,}000{,}084\ \text{bytes} \approx 95.4\ \text{MiB}$$

**Output**

Aggressive tolerances on complex parts can push STL files into the hundreds of megabytes, which slows loading, slicing and repair. 3MF stores shared vertices and compresses via ZIP, so it is usually smaller for the same mesh [dependent on content].

#### Adaptive Tessellation

Many tools vary facet size with local curvature: dense triangles on tight curves, large triangles on flat regions. This preserves tolerance where it matters and avoids wasted triangles elsewhere. Flat faces tessellate into the minimum number of triangles, so a part dominated by planar faces is cheap to tessellate even at tight tolerance.

### Faceting Error vs. Staircase Error

Faceting is an error of the **mesh** relative to the CAD. Staircase error is an error of the **layered approximation** relative to the mesh.

For a surface inclined at angle $\beta$ from the vertical (build) axis and layer thickness $t$, the maximum cusp height measured normal to the surface for a simple rectangular-layer model is:

$$c_{\text{stair}} = t\,\sin\beta$$

**Example**

With $t = 0.1$ mm and a 45° inclined wall:

$$c_{\text{stair}} = 0.1 \times \sin 45^\circ = 0.0707\ \text{mm}$$

**Output**

A 0.1 mm layer produces up to about 71 µm of cusp on a 45° surface, which is about 14 times larger than a 5 µm chord tolerance. Tightening the chord tolerance below the staircase magnitude gives no visible benefit on such surfaces, though it can still matter on near-vertical walls where $\beta \to 0$ and staircase error vanishes. The simple rectangular-layer formula is a model; real cusp profiles depend on process, bead shape and cure or melt behavior [Unverified for any specific process].

### Mesh Quality Beyond Deviation

Chord tolerance alone does not make a mesh good. Additional properties:

| Property | Requirement | Failure Consequence |
| --- | --- | --- |
| **Watertight (closed)** | Every edge shared by exactly two facets | Slicer cannot determine inside from outside |
| **Manifold** | No edge shared by more than two facets, no vertex pinching | Ambiguous contours and failed slicing |
| **Consistent orientation** | Normals point outward and vertex winding agrees | Inverted regions slice as voids |
| **No self-intersections** | Facets do not penetrate each other | Unpredictable contour union |
| **Triangle aspect ratio** | Avoid long slivers | Numerical instability, poor slicing and simulation |
| **No duplicate or degenerate facets** | Zero-area triangles removed | Spurious contour points |

**Normal faceting and vertex normals:** an STL stores one normal per facet, so smooth shading in a viewer relies on the viewer computing vertex normals. This affects appearance only, not the printed geometry.

### Practical Workflows

#### Tessellating a STEP File with a Chord Tolerance (OpenCASCADE)

```python
from OCC.Core.STEPControl import STEPControl_Reader
from OCC.Core.IFSelect import IFSelect_RetDone
from OCC.Core.BRepMesh import BRepMesh_IncrementalMesh
from OCC.Core.StlAPI import StlAPI_Writer

def tessellate(src: str, dst: str, linear_deflection: float, angular_deflection: float):
    reader = STEPControl_Reader()
    if reader.ReadFile(src) != IFSelect_RetDone:
        raise RuntimeError("STEP read failed")
    reader.TransferRoots()
    shape = reader.OneShape()

    # linear_deflection acts as the chord tolerance (model units).
    # is_relative=False: absolute value. angular_deflection in radians.
    BRepMesh_IncrementalMesh(shape, linear_deflection, False, angular_deflection, True)

    writer = StlAPI_Writer()
    writer.SetASCIIMode(False)
    writer.Write(shape, dst)

tessellate("part.step", "part.stl", linear_deflection=0.01, angular_deflection=0.2)
```

The linear deflection parameter in OpenCASCADE corresponds to chord deviation, and angular deflection is in radians. Constructor signatures differ across pythonocc-core versions [version-dependent].

#### Measuring Triangle Count and Mesh Health

```python
import trimesh

mesh = trimesh.load("part.stl")
print("Triangles:", len(mesh.faces))
print("Watertight:", mesh.is_watertight)
print("Volume (mm^3):", mesh.volume)
print("Surface area (mm^2):", mesh.area)
print("Bounding box extents:", mesh.extents)
```

Comparing `mesh.volume` between a coarse and a fine tessellation of the same part exposes how much volume the coarse mesh loses.

#### Estimating Faceting Error for a Circle

```python
import math

def segments_for_tolerance(r: float, s: float) -> int:
    theta_max = 2 * math.acos(1 - s / r)
    return math.ceil(2 * math.pi / theta_max)

def sagitta(r: float, n: int) -> float:
    return r * (1 - math.cos(math.pi / n))

for r, s in [(2, 0.01), (5, 0.005), (10, 0.01)]:
    n = segments_for_tolerance(r, s)
    print(f"r={r} mm, s={s} mm -> N={n}, actual sagitta={sagitta(r, n):.5f} mm")
```

The `sagitta` function confirms that the rounded-up segment count meets or beats the requested tolerance. The function requires $s < r$ to avoid an invalid `acos` argument.

#### Measuring Deviation from a Reference Surface

```python
import trimesh
import numpy as np

def max_radial_error(mesh_path: str, radius: float, axis_point, axis_dir):
    mesh = trimesh.load(mesh_path)
    d = np.asarray(axis_dir, dtype=float)
    d /= np.linalg.norm(d)
    v = mesh.vertices - np.asarray(axis_point, dtype=float)
    radial = np.linalg.norm(v - np.outer(v @ d, d), axis=1)
    return float(np.max(np.abs(radial - radius)))
```

This function checks **vertex** deviation from a known cylinder. Because vertices lie on the surface, it reports near zero for a good tessellation. The true chord error appears at **facet midpoints**, so evaluate sample points on the facets (for example, facet centroids or edge midpoints) to measure it. Real inspection typically uses best-fit comparison tools in metrology software.

### Common Faceting Problems and Remedies

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Visible flats on round features | Chord or angular tolerance too coarse | Re-export with tighter tolerance, prioritizing angular on small radii |
| Huge file and slow slicing | Tolerance far below process resolution | Relax tolerance to match process; use adaptive tessellation |
| Holes print undersized | Inscribed polygon plus process shrinkage | Tighten tessellation; apply design compensation or a printed-hole offset |
| Press-fit parts do not mate | Facet error added to process error | Verify with a test coupon; consider compensating in CAD |
| Slivers and long triangles | Poor tessellator or imported surfaces with tiny edges | Heal B-rep before export; remesh; remove small edges |
| Smooth model looks faceted in preview only | Viewer lacks vertex-normal smoothing | Appearance only; check geometry deviation numerically |
| Mesh not watertight after tessellation | Gaps in source surfaces (common after IGES import) | Heal and sew in CAD before tessellation |
| Coarse features near sharp curvature | Uniform tolerance with large maximum edge length | Reduce maximum edge length or use curvature-adaptive tessellation |

### Alternatives and Mitigations

| Approach | Description | Trade-off |
| --- | --- | --- |
| **Fine uniform tessellation** | Simply lower the tolerance | Simple, but large files |
| **Adaptive remeshing** | Refine only on curved regions | Requires tool support |
| **Curved-triangle formats (AMF)** | Standardized to describe curved patches | Limited software support |
| **Direct slicing of B-rep** | Slice exact NURBS or analytic surfaces without a mesh | Eliminates faceting, but few slicers support it and results can be harder to validate [version-dependent] |
| **Slice-extension packages (3MF)** | Pre-sliced polygons carrying the slicing outcome | Fixed to a chosen layer thickness |
| **Arc fitting in G-code** | Convert short segments into arcs after slicing | Reduces command count, does not recover lost accuracy |
| **Design compensation** | Offset hole and boss dimensions in CAD | Must be calibrated per process and material |

### Best Practices

- Keep the **native CAD or STEP file as the master**, and tessellate only for the specific process and purpose, because a mesh cannot be re-tessellated to higher accuracy without the source.
- Choose chord tolerance **from the process resolution and functional tolerance**, not from a default preset, and document the value used.
- Set **both chord and angular tolerances**, because angular tolerance dominates on small radii and chord tolerance dominates on large ones.
- Compare **volume, surface area and bounding box** between the CAD model and the mesh to catch tessellation errors and unit mistakes.
- Check the mesh for **watertightness, manifoldness and orientation** before slicing.
- Treat **critical features** (bearing bores, threads, sealing faces, press fits) separately: tessellate finer, or compensate geometrically, and verify with test prints.
- Avoid re-tessellating an already tessellated mesh (for example by decimating and subdividing repeatedly), since errors accumulate and cannot be recovered.
- Prefer **3MF** over STL for large meshes to reduce file size through shared vertices and compression.

### Conclusion

Tessellation replaces exact surfaces with triangles, and the resulting faceting error is governed by chord tolerance and angular tolerance. For a circle, the segment count follows $N \approx \pi\sqrt{r/(2s)}$, so tightening tolerance grows facet count roughly with the inverse square root of the tolerance. Because the staircase error from layering is often larger than the faceting error, the most effective setting matches the chord tolerance to the process resolution and the functional needs of the part, then verifies the mesh with volume, watertightness and test-print checks.

**Related Topics**

- Mesh repair: hole filling, non-manifold edge removal and normal reorientation
- Adaptive slicing and variable layer height to control staircase error
- STL, 3MF and AMF mesh formats and their internal structure
- Curvature-based remeshing and decimation algorithms
- Geometry healing and sewing tolerances in CAD kernels
- Dimensional accuracy, hole compensation and design-for-AM tolerance allowances
- Direct B-rep and implicit-surface slicing
- Surface roughness prediction from layer thickness and build orientation
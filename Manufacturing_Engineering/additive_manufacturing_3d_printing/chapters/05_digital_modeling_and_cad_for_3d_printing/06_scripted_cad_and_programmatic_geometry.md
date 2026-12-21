## Scripted CAD and Programmatic Geometry


### Overview

Scripted CAD (also called code-CAD or programmatic geometry) describes a part as a **program** rather than as a sequence of mouse-driven feature operations. The source file is the design: running it produces geometry (a mesh, a boundary representation, or an implicit field), which is then exported to a printable format such as STL, 3MF, or STEP.

For additive manufacturing (AM), this approach is valuable because:

- **Parametrization is native.** Dimensions, tolerances, and counts are variables, not edited sketch constraints.
- **Reproducibility.** A text file is diffable, reviewable, and version-controllable with Git.
- **Batch generation.** Test coupons, size ranges, and custom-fit parts are produced by loops and CI jobs.
- **Geometry that GUI CAD struggles with.** Lattices, gyroids, field-driven variation, and generative structures are natural to express in code.
- **Manufacturing-aware logic.** Printer-specific compensation (hole shrinkage, minimum wall, clearance) can be encoded once and reused.

**Key Points**

- Three geometry paradigms dominate: **CSG/mesh**, **B-Rep (boundary representation)**, and **implicit/field representation (F-Rep, SDF)**.
- The geometry kernel determines what you can do downstream: B-Rep keeps exact curves and exports STEP; mesh kernels export STL/3MF directly; implicit models excel at lattices but must be polygonized.
- Tessellation (converting exact geometry to triangles) is an explicit, controllable source of dimensional error.

### Geometry Paradigms

| Paradigm | Core idea | Typical tools | Native export | Strengths | Weaknesses |
| --- | --- | --- | --- | --- | --- |
| CSG (Constructive Solid Geometry) | Solids built from primitives via union, difference, intersection, transforms | OpenSCAD, SolidPython | STL, 3MF, OFF | Simple mental model, fast to learn | No true fillets/chamfers on arbitrary edges; geometry is faceted |
| B-Rep (boundary representation) | Solid defined by faces, edges, vertices with exact surfaces (NURBS, planes, cylinders) | CadQuery, build123d, FreeCAD Python, Fusion 360 API, Onshape FeatureScript | STEP, BREP, STL | Exact curves, fillets, chamfers, STEP interchange | Kernel booleans can fail on degenerate geometry |
| Implicit / F-Rep / SDF | Solid defined by a scalar field $f(x,y,z)$; the solid is where $f\le 0$ | libfive/Ntop-style kernels, NumPy + marching cubes | Mesh after polygonization | Lattices, smooth blends, variable-density fields | Result is a mesh; sharp features need care; resolution-limited |
| Voxel | Solid is a 3D grid of occupancy | OpenVDB, custom NumPy | Mesh or slice stacks | Robust booleans, multi-material | Memory scales as $O(n^3)$; stair-stepping |

### Pipeline

```mermaid
flowchart LR
    A[Parameters<br/>dimensions, tolerances] --> B[Script<br/>OpenSCAD / CadQuery / build123d]
    B --> C[Geometry Kernel<br/>CSG / OpenCASCADE / SDF]
    C --> D[Validation<br/>watertight, volume, bounds]
    D --> E[Export<br/>STL / 3MF / STEP]
    E --> F[Slicer<br/>G-code]
    F --> G[Printer]
    D -- fail --> B
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 120" width="640" height="120" font-family="sans-serif" font-size="12">
<text x="320" y="18" text-anchor="middle" font-weight="bold">Scripted CAD Pipeline (svg_diagram)</text>
<rect x="10" y="40" width="110" height="50" rx="6" fill="#e8f0fe" stroke="#335" />
<text x="65" y="70" text-anchor="middle">Parameters</text>
<rect x="150" y="40" width="110" height="50" rx="6" fill="#e8f0fe" stroke="#335" />
<text x="205" y="70" text-anchor="middle">Script</text>
<rect x="290" y="40" width="110" height="50" rx="6" fill="#e8f0fe" stroke="#335" />
<text x="345" y="70" text-anchor="middle">Kernel</text>
<rect x="430" y="40" width="90" height="50" rx="6" fill="#e8f0fe" stroke="#335" />
<text x="475" y="70" text-anchor="middle">Validate</text>
<rect x="550" y="40" width="80" height="50" rx="6" fill="#e8f0fe" stroke="#335" />
<text x="590" y="70" text-anchor="middle">STL/3MF</text>
<path d="M120 65 H150 M260 65 H290 M400 65 H430 M520 65 H550" stroke="#335" stroke-width="2" fill="none" />
</svg>

### Tool Landscape

**OpenSCAD** is a declarative CSG language. You describe the final shape; the program has no mutable geometry state. It is the most widely used code-CAD tool in the maker community.

**CadQuery** is a Python library on the OpenCASCADE (OCCT) kernel with a fluent, chainable API (`Workplane`, selectors such as `">Z"` and `"|Z"`). It produces exact B-Rep solids and exports STEP.

**build123d** is a Python library, also on OCCT, that offers a context-manager "builder" style (`BuildPart`, `BuildSketch`, `BuildLine`) alongside a direct "algebra" style using operators. It is generally considered a more explicit, Pythonic evolution of the CadQuery ideas.

**FreeCAD Python API** exposes the full FreeCAD document model and the `Part` module (OCCT), allowing scripted access to a GUI-capable environment.

**Commercial/embedded APIs** include the Fusion 360 API (Python/C++), Onshape FeatureScript, and Rhino/Grasshopper (visual programming plus Python/C# scripting). Their behavior and API surface vary by version.

**Implicit modeling** is done either in dedicated kernels or in general-purpose numerical Python (NumPy, SciPy, scikit-image, trimesh, OpenVDB bindings).

### Example 1: Parametric Plate in OpenSCAD

```openscad
// parametric_plate.scad
width     = 40;   // mm
height    = 30;   // mm
thickness = 4;    // mm
hole_d    = 5;    // nominal hole diameter, mm
corner_r  = 3;    // mm
margin    = 10;   // hole inset from edge, mm
$fn       = 64;   // facets per full circle

module rounded_plate(w, h, t, r) {
    linear_extrude(height = t)
        offset(r = r) offset(delta = -r)   // rounds convex corners
            square([w, h]);
}

difference() {
    rounded_plate(width, height, thickness, corner_r);
    for (x = [margin, width - margin], y = [margin, height - margin])
        translate([x, y, -0.1])
            cylinder(d = hole_d, h = thickness + 0.2);  // overshoot avoids coplanar faces
}
```

Command-line batch rendering overrides parameters without editing the file:

```bash
openscad -o plate_5p2.stl -D 'hole_d=5.2' parametric_plate.scad
```

**Key Points**

- The `-0.1` / `+0.2` overshoot on the cutter prevents coplanar-face artifacts in the Boolean difference.
- `$fn` (or `$fa`/`$fs`) controls tessellation; see the tessellation section below.
- Recent OpenSCAD releases can use the Manifold backend for much faster Booleans than the older CGAL backend; availability and default behavior depend on the version.

### Example 2: Same Part in CadQuery (B-Rep)

```python
import cadquery as cq

w, h, t = 40.0, 30.0, 4.0
hole_d = 5.0
corner_r = 3.0

plate = (
    cq.Workplane("XY")
    .box(w, h, t)
    .edges("|Z").fillet(corner_r)          # fillet the four vertical edges
    .faces(">Z").workplane()
    .rectArray(w - 20, h - 20, 2, 2)       # 2x2 grid, spacing between centers
    .hole(hole_d)
)

cq.exporters.export(plate, "plate.step")   # exact geometry
cq.exporters.export(plate, "plate.stl", tolerance=0.01, angularTolerance=0.1)
```

The STEP file preserves true cylindrical and filleted surfaces; the STL is a tessellation whose deviation is controlled by `tolerance` (linear, in model units) and `angularTolerance` (radians).

### Example 3: Same Part in build123d

```python
from build123d import *

with BuildPart() as plate:
    Box(40, 30, 4)
    fillet(plate.edges().filter_by(Axis.Z), radius=3)
    with GridLocations(20, 20, 2, 2):
        Hole(radius=2.5)

export_step(plate.part, "plate.step")
export_stl(plate.part, "plate.stl")
```

### Example 4: FreeCAD Part Module

```python
import FreeCAD as App
import Part

doc = App.newDocument("Plate")
body = Part.makeBox(40, 30, 4)
for x, y in [(10, 10), (30, 10), (10, 20), (30, 20)]:
    body = body.cut(Part.makeCylinder(2.5, 4, App.Vector(x, y, 0)))
Part.show(body)
body.exportStl("/tmp/plate.stl")
```

### Tessellation and Dimensional Accuracy

When a circle of radius $r$ is approximated by a regular $n$-gon inscribed in the circle, the maximum radial deviation (sagitta) is:

$$\delta = r\left(1-\cos\frac{\pi}{n}\right)$$

Solving for the facet count needed to keep the deviation below a tolerance $\delta_{max}$:

$$n \ge \frac{\pi}{\arccos\left(1-\delta_{max}/r\right)}$$

**Example:** for a hole with $r=2.5$ mm and $\delta_{max}=0.01$ mm, $\arccos(1-0.004)\approx 0.0895$ rad, so $n\ge 35.1$, meaning at least 36 facets. Using $n=64$ gives $\delta\approx 0.0030$ mm.

An inscribed polygon always lies inside the true circle, so printed holes run slightly **small** and printed pins slightly **small** in the same sense of radial shrinkage of the solid. Some workflows use a circumscribed polygon for holes to bias toward clearance; [Inference] this is a convention, not a universal standard.

OpenSCAD controls: `$fn` sets a fixed fragment count; `$fa` sets the minimum angle per fragment (degrees); `$fs` sets the minimum fragment size (mm). When `$fn` is nonzero it takes precedence.

### Parametric Design Patterns for AM

**1. Single source of truth for parameters.** Group all dimensions at the top of the file or in a dataclass.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class PrinterProfile:
    nozzle: float = 0.4
    layer: float = 0.2
    hole_comp: float = 0.15      # added to hole diameters, mm
    xy_clearance: float = 0.20   # sliding-fit gap, mm
    min_wall: float = 1.2        # typically a multiple of nozzle width
```

**2. Compensation helpers.** Apply printer-specific corrections in one function, not scattered through the model.

```python
def comp_hole(d_nominal: float, p: PrinterProfile) -> float:
    return d_nominal + p.hole_comp
```

**3. Assertions as design rules.** Fail the build when a design violates manufacturing constraints.

```python
def check_wall(thickness: float, p: PrinterProfile):
    assert thickness >= p.min_wall, f"Wall {thickness} mm below minimum {p.min_wall} mm"
```

**4. Print-in-place clearance.** Moving joints are built with an explicit gap parameter; sweeping the gap produces a calibration series.

**5. Orientation-aware features.** Features such as teardrop holes (to avoid unsupported horizontal circles) and 45° chamfers (to remove overhang support) are written as reusable functions.

### Example 5: Tolerance Coupon Sweep

```python
import cadquery as cq

def peg_and_socket(clearance: float):
    peg = cq.Workplane("XY").circle(4.0).extrude(10)
    socket = (
        cq.Workplane("XY").rect(16, 16).extrude(10)
        .faces(">Z").workplane().hole(2 * 4.0 + 2 * clearance)
    )
    return peg, socket

for c in [0.10, 0.15, 0.20, 0.25, 0.30]:
    peg, socket = peg_and_socket(c)
    cq.exporters.export(peg,    f"peg_{c:.2f}.stl")
    cq.exporters.export(socket, f"socket_{c:.2f}.stl")
```

Printing the series and recording which clearance gives the desired fit yields a printer/material-specific value for `xy_clearance`.

### Implicit Geometry and Lattices

An implicit model defines a **signed distance field (SDF)** or general scalar field $f(\mathbf{x})$ with the solid at $f(\mathbf{x})\le 0$ and the surface at $f(\mathbf{x})=0$. Boolean operations become arithmetic:

| Operation | Field expression |
| --- | --- |
| Union | $\min(f_1,f_2)$ |
| Intersection | $\max(f_1,f_2)$ |
| Difference | $\max(f_1,-f_2)$ |
| Offset by $r$ | $f-r$ |

Sharp min/max produce creases. A **polynomial smooth minimum** with blend width $k$ produces fillet-like transitions:

$$h=\frac{\max(k-|a-b|,0)}{k},\qquad \mathrm{smin}(a,b)=\min(a,b)-\frac{h^2k}{4}$$

**Triply periodic minimal surfaces (TPMS)** are popular lattices in AM because they are self-supporting, continuous, and tunable. The gyroid is approximated by:

$$\sin x\cos y+\sin y\cos z+\sin z\cos x=0$$

A **sheet** (thickened wall) solid uses $|g|\le t$, where $g$ is the gyroid field and $t$ controls wall thickness and therefore relative density.

### Example 6: Gyroid Sheet via Marching Cubes

```python
import numpy as np
import trimesh
from skimage import measure

n = 96                    # grid resolution per axis
L = 20.0                  # cube edge length, mm
periods = 2
t = 0.35                  # sheet half-thickness in field units

ax = np.linspace(0, 2 * np.pi * periods, n)
x, y, z = np.meshgrid(ax, ax, ax, indexing="ij")

g = np.sin(x) * np.cos(y) + np.sin(y) * np.cos(z) + np.sin(z) * np.cos(x)
solid = t - np.abs(g)                       # positive inside the sheet wall

# Pad with "outside" values so the mesh is closed at the bounding box
solid = np.pad(solid, 1, constant_values=-1.0)

spacing = (L / (n - 1),) * 3
verts, faces, normals, _ = measure.marching_cubes(solid, level=0.0, spacing=spacing)
verts -= np.array(spacing)                  # undo the 1-voxel pad offset

mesh = trimesh.Trimesh(vertices=verts, faces=faces)
mesh.fix_normals()
print("watertight:", mesh.is_watertight, "volume mm^3:", mesh.volume)
mesh.export("gyroid.stl")
```

**Output** (representative; exact values depend on parameters and library versions)



```
watertight: True volume mm^3: <value dependent on t, n, periods>
```

**Key Points**

- Resolution must be high enough that the wall thickness spans several voxels; [Inference] at least 3–4 voxels per wall is a reasonable rule of thumb to avoid noisy or broken walls.
- Mesh triangle counts grow rapidly with $n$; decimate or choose adaptive polygonization for large lattices.
- Wall thickness in millimeters is $t_{mm}\approx t\cdot L/(2\pi\cdot periods)/|\nabla g|_{avg}$ in a rough sense, so verify thickness empirically (e.g., by ray casting) rather than assuming it from $t$.

### Mesh Validation and Export

After generation, validate before slicing:

```python
import trimesh

m = trimesh.load("plate.stl")
print("watertight:", m.is_watertight)
print("winding consistent:", m.is_winding_consistent)
print("volume (mm^3):", m.volume)
print("bounds (mm):", m.bounds.tolist())
print("components:", len(m.split(only_watertight=False)))
```

Checks of interest for AM:

- **Watertight / manifold:** every edge shared by exactly two faces. Non-manifold meshes can produce slicer errors or missing layers.
- **Positive volume:** a negative volume indicates inverted normals.
- **Bounds:** the part fits the build volume.
- **Component count:** unintended floating fragments often signal a failed Boolean.

**Export format guidance**

| Format | Content | Use in AM |
| --- | --- | --- |
| STL | Triangles only, no units, no color | Universal but lossy |
| 3MF | Triangles, units, colors, materials, metadata, build plates | Preferred modern mesh format |
| STEP | Exact B-Rep | CAD exchange, CNC, later edits |
| OBJ/PLY | Triangles with optional color/attributes | Multi-color or textured prints |

### Version Control and Automation

Because the source is text, a typical workflow is:

```mermaid
flowchart TD
    A[Commit .py / .scad] --> B[CI job]
    B --> C[Run script headless]
    C --> D[Validate mesh + design rules]
    D -- pass --> E[Publish STL/3MF artifacts]
    D -- fail --> F[Fail build and report]
```

Example headless CI step and test:

```bash
python build_part.py --clearance 0.2 --out build/
pytest tests/test_geometry.py
```

```python
# tests/test_geometry.py
import trimesh

def test_plate_is_printable():
    m = trimesh.load("build/plate.stl")
    assert m.is_watertight
    assert m.volume > 0
    assert (m.bounds[1] - m.bounds[0] <= [250, 210, 210]).all()  # build volume, mm
```

Good practice: pin library versions (kernel updates can change tessellation or Boolean behavior), keep generated artifacts out of the source tree, and record the parameter set alongside each exported file.

### Common Failure Modes

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Boolean produces holes, slivers, or fails | Coplanar or tangent faces, near-degenerate geometry | Overshoot cutters; nudge dimensions by small epsilon; simplify |
| Fillet/chamfer errors (B-Rep) | Radius larger than adjacent faces allow | Reduce radius; fillet before cutting small features; select edges explicitly |
| Faceted curves on print | Low `$fn` or loose tessellation tolerance | Apply the sagitta formula; tighten tolerance |
| Slicer reports non-manifold edges | Zero-thickness walls, self-intersections | Thicken features; run mesh repair; validate before export |
| Parts too tight/loose | No compensation for process shrinkage/over-extrusion | Tolerance coupon sweep; central compensation parameters |
| Very slow render | Large CSG trees, high `$fn`, legacy Boolean backend | Lower preview resolution; use faster backend where available (version-dependent); simplify hierarchy |
| Selector grabs wrong edges (CadQuery/build123d) | Ambiguous or order-dependent selectors | Use more specific selectors, tag/name geometry explicitly |

### Choosing an Approach

- **Simple mechanical parts, quick prototypes, learning:** OpenSCAD.
- **Mechanical parts needing fillets, STEP export, and assemblies:** CadQuery or build123d.
- **Need GUI inspection plus scripting, or working in an existing FreeCAD ecosystem:** FreeCAD Python.
- **Lattices, graded density, organic blends:** implicit/field approach with polygonization.
- **Corporate PLM or existing Fusion/Onshape/Rhino workflows:** the respective APIs.

**Conclusion**

Scripted CAD turns a part into versioned, testable, parameter-driven code. The central skills are choosing the right geometry representation for the task, controlling tessellation and tolerance explicitly, encoding printer-specific rules once, and validating meshes automatically before they reach the slicer. Exact API names and defaults differ between tool versions, so confirm against the documentation of the version in use.

**Related Topics**

- Parametric constraint-based CAD (sketch constraints, feature trees, design tables)
- Mesh repair, remeshing, and decimation
- Design for Additive Manufacturing (overhang, minimum feature size, support minimization)
- Lattice and topology-optimized structures, graded infill
- File formats: STL, 3MF, STEP, AMF, and slicer metadata
- Generative and computational design (Grasshopper, field-driven design)
- Tolerance and fit calibration for FDM, SLA, and SLS
- Slicer scripting and G-code post-processing
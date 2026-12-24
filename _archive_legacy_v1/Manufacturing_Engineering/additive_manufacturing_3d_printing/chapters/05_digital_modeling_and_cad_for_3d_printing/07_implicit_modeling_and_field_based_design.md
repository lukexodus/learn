## Implicit Modeling and Field Based Design


### Overview

Implicit modeling represents geometry as a **scalar field** rather than as an explicit boundary (a mesh of triangles or a B-Rep of trimmed surface patches). A shape is defined by a function $f(\mathbf{x})$ evaluated at any point $\mathbf{x} \in \mathbb{R}^3$, and the surface is the set of points where that function crosses a chosen value, usually zero.

$$S = \{ \mathbf{x} \in \mathbb{R}^3 \mid f(\mathbf{x}) = 0 \}$$

By convention in most additive manufacturing (AM) tools, $f(\mathbf{x}) < 0$ is inside the solid, $f(\mathbf{x}) > 0$ is outside, and $f(\mathbf{x}) = 0$ is the boundary. Some packages invert this sign convention, so verify it before combining fields from different sources.

**Key Points**

- Geometry is a function, so it can be queried, blended, offset, and combined with other functions using plain arithmetic.
- Boolean operations, offsets, and blends are robust because they are operations on numbers, not on surface topology.
- Spatially varying properties (thickness, density, cell size, orientation) can be driven by other fields, which is the basis of **field based design**.
- Implicit models are resolution independent until the moment they are converted to a mesh or voxel grid for slicing.
- Implicit modeling is the dominant technique behind modern lattice generation, topology optimization post-processing, and generative design in AM software.

### Explicit vs Implicit Representations

| Aspect | Explicit (B-Rep / Mesh) | Implicit (Field) |
| --- | --- | --- |
| Definition | Boundary surfaces, edges, vertices | Function $f(\mathbf{x})$ over space |
| Boolean operations | Surface intersection and trimming; can fail on tolerance issues | Pointwise `min`/`max`; very robust |
| Offsetting / shelling | Often fragile on complex geometry | Subtract a constant from the field |
| Lattices with millions of cells | Heavy memory, slow, high failure risk | Evaluated procedurally, compact |
| Variable thickness | Hard to parameterize | Natural, via a field modulating the offset |
| Direct dimensioning (hole at 10 mm) | Natural | Less direct; needs a field construct |
| Output to slicer | Native (STL/3MF) | Requires meshing or direct slicing |
| Sharp features | Exact | Can be rounded unless explicitly preserved |

Implicit modeling complements, and does not replace, parametric B-Rep CAD. A common workflow uses B-Rep for precise interfaces and datum features, and implicit modeling for interior structure and organic regions.

### Mathematical Foundations

#### Signed Distance Functions (SDF)

A signed distance function returns the shortest distance from a point to the surface, signed by inside or outside.

$$f(\mathbf{x}) = \pm \min_{\mathbf{p} \in S} \lVert \mathbf{x} - \mathbf{p} \rVert$$

A true SDF satisfies the **Eikonal equation**:

$$\lVert \nabla f(\mathbf{x}) \rVert = 1$$

This property makes offsets exact: the surface offset by distance $d$ is simply $f(\mathbf{x}) = d$. Many operations (blends, smooth booleans, transforms with non-uniform scaling) break the Eikonal property, producing a **pseudo-distance** or bound that is still usable but whose offsets are only approximate. Re-initialization (for example by fast marching) can restore a true SDF on a grid.

**Primitive SDFs**

Sphere of radius $r$ centered at the origin:

$$f(\mathbf{x}) = \lVert \mathbf{x} \rVert - r$$

Axis-aligned box with half-extents $\mathbf{b}$:

$$\mathbf{q} = |\mathbf{x}| - \mathbf{b}, \qquad f(\mathbf{x}) = \lVert \max(\mathbf{q}, 0) \rVert + \min(\max(q_x, q_y, q_z), 0)$$

Infinite cylinder along $z$ with radius $r$:

$$f(\mathbf{x}) = \sqrt{x^2 + y^2} - r$$

#### R-Functions and Boolean Operations

For true or pseudo SDFs, the simple min/max booleans are:

$$f_{A \cup B} = \min(f_A, f_B), \qquad f_{A \cap B} = \max(f_A, f_B), \qquad f_{A \setminus B} = \max(f_A, -f_B)$$

These are exact on the zero level set (the boundary is correct), but the resulting field is not a true distance field near the crease. Smooth variants avoid hard creases and can introduce fillet-like blends.

**Smooth minimum (polynomial)**, with blend radius $k$:

$$h = \max(k - |a - b|, 0)/k, \qquad \text{smin}(a, b, k) = \min(a, b) - \tfrac{1}{4} k h^2$$

**Smooth minimum (exponential)**:

$$\text{smin}(a, b, k) = -\tfrac{1}{k}\ln\left(e^{-ka} + e^{-kb}\right)$$

The polynomial form has local support (only affects the region within $k$ of the crease), while the exponential form is global and associative but more expensive. Smooth booleans are widely used to generate organic fillets where struts or lattice beams meet a solid.

#### Offsetting, Shelling, and Thickening

Given a field $f$, an outward offset by $d$ and a hollow shell of wall thickness $t$ are:

$$f_{\text{offset}}(\mathbf{x}) = f(\mathbf{x}) - d$$



$$f_{\text{shell}}(\mathbf{x}) = \max\left(f(\mathbf{x}), \; -f(\mathbf{x}) - t\right)$$

This produces an interior-hollow part with wall thickness $t$ measured inward. Because $f$ is a distance (or near-distance) field, $t$ is a physically meaningful dimension, which is why shelling is dependable for resin-printing hollowing and for lightweighting.

#### Transformations

For a rigid transform $T$ (rotation and translation), $f'(\mathbf{x}) = f(T^{-1}\mathbf{x})$. Uniform scaling by $s$ requires rescaling the result:

$$f'(\mathbf{x}) = s \cdot f(\mathbf{x}/s)$$

Non-uniform scaling and bending/twisting domain warps violate the distance property. The result remains a valid implicit (zero level set is correct) but offsets measured on it are only approximate.

#### Gradient and Normal

The unit surface normal at a point on the surface is the normalized field gradient:

$$\mathbf{n}(\mathbf{x}) = \frac{\nabla f(\mathbf{x})}{\lVert \nabla f(\mathbf{x}) \rVert}$$

Numerically, a central difference with step $\varepsilon$ gives:

$$\frac{\partial f}{\partial x} \approx \frac{f(x+\varepsilon, y, z) - f(x-\varepsilon, y, z)}{2\varepsilon}$$

Normals are needed for overhang analysis, support generation, and shading of the meshed result.

### Other Implicit Representations

**Analytical / function representation (F-Rep)**: Geometry defined by a closed-form expression (for example, a gyroid). Compact and exact, but only for shapes with known formulas.

**Voxel / sampled grids**: The field is stored as values on a regular 3D grid. Dense grids are simple and fast to query via trilinear interpolation, but memory grows as $O(n^3)$. Sparse structures (for example, OpenVDB's hierarchical tree) store only the narrow band near the surface and are standard for large AM geometry.

**Metaballs / blobby objects**: A sum of radial kernels:

$$f(\mathbf{x}) = \sum_i w_i \, \phi\left(\lVert \mathbf{x} - \mathbf{c}_i \rVert\right) - T$$

where $\phi$ is a decaying kernel and $T$ is the iso-threshold.

**Radial basis function (RBF) interpolation**: Fits a smooth field through scattered data points (for example, reconstructing a surface from a point cloud scan).

**Neural implicit representations**: A neural network $f_\theta(\mathbf{x})$ trained to approximate an SDF or occupancy field. These are an active research area in shape learning and generative design. [Speculation] Their routine use as production AM geometry kernels is not yet standard, and the manufacturing tolerances they can guarantee are unestablished.

### Field Based Design

Field based design means controlling geometric or material attributes by **spatially varying fields** that are themselves computed from engineering data or from geometry. The shape is the combination of a base field with one or more driving fields.

#### Types of Driving Fields

| Driving field | Source | Typical effect on the part |
| --- | --- | --- |
| Distance field | Distance to a surface, curve, or point | Grade thickness or cell size with proximity to a load path, interface, or edge |
| Stress / strain field | FEA result (for example, von Mises stress) | Densify lattice where stress is high; thin it where low |
| Topology optimization density field | SIMP-type result $\rho(\mathbf{x}) \in [0,1]$ | Convert density to wall thickness or strut radius |
| Thermal field | Thermal simulation | Add or remove material for heat spreading; vary channel geometry |
| Orientation / direction field | Principal stress directions | Align lattice struts or fibers with load direction |
| Process field | Build-orientation or overhang metric | Adapt features to be self-supporting |
| User-defined field | Mathematical expression, image, or point cloud | Aesthetic gradients, logos, texture |

#### The Field-Combination Pattern

A common construct is to let a driving field $g(\mathbf{x})$ modulate a periodic or geometric field $\psi(\mathbf{x})$:

$$f(\mathbf{x}) = \psi(\mathbf{x}) - t\left(g(\mathbf{x})\right)$$

Here $\psi$ could be a triply periodic minimal surface (TPMS) and $t(\cdot)$ maps the driving field to a wall-thickness parameter (the level-set offset). Increasing $t$ thickens the walls in the region where $g$ is large.

To grade the **cell size** as well, the periodic field is evaluated at a scaled coordinate:

$$\psi\left(\frac{2\pi}{L(\mathbf{x})} \mathbf{x}\right)$$

Naively scaling coordinates with a spatially varying $L(\mathbf{x})$ introduces phase distortion and extra gradients. Robust implementations compute a **phase field** $\Phi(\mathbf{x})$ whose gradient magnitude equals the desired local frequency, then evaluate $\psi(\Phi(\mathbf{x}))$. This detail matters if cell size changes quickly.

#### Mapping Functions

The map from field value to a design parameter is usually clamped and often smoothed. A common choice is a linear remap:

$$t(g) = t_{\min} + (t_{\max} - t_{\min}) \cdot \text{clamp}\left(\frac{g - g_{\min}}{g_{\max} - g_{\min}}, 0, 1\right)$$

Always clamp to the printable range (see Design for Additive Manufacturing considerations below), since an unconstrained mapping can produce walls thinner than the process can resolve.

### Lattice Structures via Implicit Modeling

Lattices are the flagship application of implicit modeling in AM because explicit B-Rep lattices with thousands of struts are slow and failure-prone.

#### Strut-Based (Beam) Lattices

Each strut is a capsule SDF between endpoints $\mathbf{a}$ and $\mathbf{b}$ with radius $r$:

$$\mathbf{h} = \text{clamp}\left(\frac{(\mathbf{x}-\mathbf{a})\cdot(\mathbf{b}-\mathbf{a})}{\lVert \mathbf{b}-\mathbf{a}\rVert^2}, 0, 1\right), \qquad f(\mathbf{x}) = \lVert \mathbf{x} - \mathbf{a} - \mathbf{h}(\mathbf{b}-\mathbf{a}) \rVert - r$$

The full lattice is the union (min or smooth min) of all capsule fields. Strut radius can vary per strut or along a strut, driven by a stress or density field. Common unit cells include simple cubic, body-centered cubic (BCC), face-centered cubic (FCC), octet-truss, and diamond.

#### Surface-Based Lattices (TPMS)

Triply periodic minimal surfaces are defined by trigonometric approximations (nodal approximations of the true minimal surfaces). With $\omega = 2\pi/L$:

**Gyroid**:

$$\psi_G(\mathbf{x}) = \sin(\omega x)\cos(\omega y) + \sin(\omega y)\cos(\omega z) + \sin(\omega z)\cos(\omega x)$$

**Schwarz Primitive (P)**:

$$\psi_P(\mathbf{x}) = \cos(\omega x) + \cos(\omega y) + \cos(\omega z)$$

**Schwarz Diamond (D)**:

$$\psi_D(\mathbf{x}) = \sin(\omega x)\sin(\omega y)\sin(\omega z) + \sin(\omega x)\cos(\omega y)\cos(\omega z) + \cos(\omega x)\sin(\omega y)\cos(\omega z) + \cos(\omega x)\cos(\omega y)\sin(\omega z)$$

Two ways to convert a TPMS field into a solid:

- **Sheet (shell) network**: material occupies a thickened wall around the zero level set, $|\psi(\mathbf{x})| \le c$ (equivalently $\max(\psi - c, -\psi - c) \le 0$). Both sides of the wall remain open channels.
- **Solid network**: material occupies one side of the level set, $\psi(\mathbf{x}) \le c$. The constant $c$ biases volume fraction (for the gyroid, $c = 0$ gives roughly 50% volume).

Advantages of TPMS for AM: smooth, continuous surfaces with no sharp strut junctions (reducing stress concentrations), a naturally connected porosity (useful for powder removal in powder-bed processes and for fluid flow in heat exchangers), and self-supporting angles over much of the surface. Actual mechanical performance depends on process, material, and orientation, and should be confirmed by testing.

#### Conformal and Graded Lattices

A conformal lattice follows the outer surface and an interior skeleton by using a distance field as a coordinate. Concretely, a lattice in the "offset coordinate" $d = f_{\text{part}}(\mathbf{x})$ forms layered skins that follow the part contour. Graded lattices vary $L$, $t$, or the cell type across space via the combination pattern above.

### Pipeline: From Field to Printed Part

```mermaid
flowchart TD
    A[Design Intent and Boundary Conditions] --> B[Base Geometry: B-Rep or SDF primitives]
    B --> C[Convert to Implicit Field]
    C --> D[Compute Driving Fields: stress, distance, density]
    D --> E[Combine Fields: booleans, blends, lattice, offsets]
    E --> F[Apply Manufacturing Constraints: min wall, overhang, escape holes]
    F --> G{Validate: simulation and printability checks}
    G -- Fail --> D
    G -- Pass --> H[Sample Field on Grid]
    H --> I[Extract Surface: Marching Cubes or Dual Contouring]
    I --> J[Mesh Cleanup and Decimation]
    J --> K[Export STL / 3MF / Direct Slice]
    K --> L[Slice and Print]
```

#### Surface Extraction

To print the implicit model, the zero level set must be converted to a boundary representation or sliced directly.

- **Marching Cubes**: Samples the field on a grid, classifies cube corners as inside or outside, and emits triangles from a lookup table. Simple and robust, but produces rounded sharp edges and can create many small triangles.
- **Dual Contouring**: Uses the field gradient (Hermite data) to place vertices inside cells, preserving sharp features better than marching cubes.
- **Marching Tetrahedra / adaptive methods**: Reduce ambiguity cases and allow refinement near the surface via octrees.
- **Direct slicing**: For layer-based AM, each layer is the 2D level set $f(x, y, z_k) = 0$. Contours can be extracted per layer, skipping the 3D mesh stage and avoiding the file-size explosion of dense lattices.

**Resolution trade-off**: The grid spacing $h$ must be small enough to resolve the smallest feature. A common guideline is that the smallest feature should span several voxels, for example $h \le t_{\min}/3$ to $t_{\min}/4$. [Inference] These ratios are a rule of thumb, and the required resolution depends on the field curvature and the accuracy the application demands. Surface-position error is on the order of $O(h^2)$ for smooth fields with linear interpolation.

**File-size warning**: A dense lattice meshed at high resolution can reach tens of millions of triangles. Options include adaptive meshing, decimation within a tolerance, using 3MF with compression, or direct slicing formats.

### Worked Example: Graded Gyroid Infill with Python

The following example uses NumPy and scikit-image to build a gyroid sheet network inside a cylindrical envelope, with wall thickness graded by distance from the axis, then extracts a mesh. Library behavior can vary by version.

```python
import numpy as np
from skimage import measure
import trimesh

# 1. Sample the domain on a regular grid
n = 160
lim = 20.0                                  # half-extent in mm
lin = np.linspace(-lim, lim, n)
X, Y, Z = np.meshgrid(lin, lin, lin, indexing="ij")
h = lin[1] - lin[0]                         # voxel spacing in mm

# 2. Envelope: cylinder SDF (radius 15 mm, half-height 15 mm)
R, H = 15.0, 15.0
dxy = np.sqrt(X**2 + Y**2) - R
dz = np.abs(Z) - H
q = np.stack([dxy, dz], axis=-1)
envelope = (np.linalg.norm(np.maximum(q, 0), axis=-1)
            + np.minimum(np.maximum(dxy, dz), 0))

# 3. Gyroid field with cell size L = 8 mm
L = 8.0
w = 2 * np.pi / L
gyroid = (np.sin(w*X) * np.cos(w*Y)
          + np.sin(w*Y) * np.cos(w*Z)
          + np.sin(w*Z) * np.cos(w*X))

# 4. Driving field: radial distance from axis, mapped to wall parameter c
g = np.sqrt(X**2 + Y**2) / R                # 0 at the axis, 1 at the rim
c_min, c_max = 0.2, 0.9                     # sheet half-thickness in field units
c = c_min + (c_max - c_min) * np.clip(g, 0, 1)

# 5. Sheet-network field: negative inside the thickened wall
sheet = np.abs(gyroid) - c

# 6. Intersect with envelope (max = intersection); add a 1.5 mm outer skin
skin = np.maximum(envelope, -(envelope + 1.5))   # shell of thickness 1.5 mm
lattice = np.maximum(sheet, envelope)            # lattice clipped to envelope
field = np.minimum(lattice, skin)                # union of lattice and skin

# 7. Extract the zero level set
verts, faces, normals, _ = measure.marching_cubes(
    field, level=0.0, spacing=(h, h, h)
)
verts -= lim                                 # shift back to world coordinates

mesh = trimesh.Trimesh(vertices=verts, faces=faces, vertex_normals=normals)
mesh.export("graded_gyroid.stl")
print("watertight:", mesh.is_watertight, "faces:", len(mesh.faces))
```

**Output**

Expected result: a cylinder with a 1.5 mm solid outer skin whose interior is a gyroid sheet lattice that thickens toward the outer rim. The printed output of `watertight` and `faces` depends on grid resolution and library versions; a watertight result is typical for a closed band-limited field but is not guaranteed.

**Key Points on the Example**

- The gyroid field is in *field units* (roughly $[-1.5, 1.5]$), not millimeters, so `c` is a dimensionless threshold, not a physical thickness. The physical wall thickness scales with $L$ and with the local gradient magnitude, approximately $t_{\text{phys}} \approx 2c / \lVert\nabla\psi\rVert$. [Inference] Calibrate `c` against measured wall thickness on the meshed result before relying on it.
- The skin uses a true SDF for the envelope, so its 1.5 mm thickness is physically accurate.
- Taking the union with the skin ensures the lattice is closed at the outer surface, which helps for powder-bed and resin processes.

### Design for Additive Manufacturing Constraints

Implicit modeling makes it easy to *generate* geometry that the process cannot actually produce, so constraints should be built into the field.

| Constraint | Concern | Field-based handling |
| --- | --- | --- |
| Minimum feature / wall thickness | Process resolution (nozzle, laser spot, pixel size) | Clamp the mapping function; verify thickness by distance-field analysis of the result |
| Overhang angle | Unsupported surfaces sag or fail | Use the gradient: overhang where $\mathbf{n}\cdot\hat{\mathbf{z}}$ is below a threshold; bias lattice cell type (for example, diamond or gyroid over simple cubic) |
| Trapped material (powder or resin) | Enclosed voids cannot be cleared | Ensure connected porosity (TPMS) and add drain/escape holes by subtracting small cylinders |
| Stair-stepping and anisotropy | Layer-wise build direction | Orient the part and align graded features with build direction analysis |
| Thermal distortion | Large solid blocks in metal powder bed | Replace bulk with lattice or shell; grade thickness with thermal field |
| Maximum file / memory size | Dense meshes are enormous | Adaptive extraction, direct slicing, or sparse voxel (VDB) pipelines |

Exact numerical limits (minimum wall, minimum hole diameter, maximum overhang angle) vary by process, machine, material, and parameter set, so they should be taken from the machine vendor's guidance or from your own calibration prints and not from generic values.

### Topology Optimization Integration

Topology optimization (TO) typically produces a density field $\rho(\mathbf{x}) \in [0,1]$ on a finite element mesh. Raw TO output is often a rough, voxelized or faceted result. Implicit modeling provides a clean conversion:

1. Interpolate $\rho$ onto a regular grid or smooth it with a filter.
2. Define the implicit field $f(\mathbf{x}) = \rho_{\text{threshold}} - \rho(\mathbf{x})$ (negative where material is present).
3. Optionally smooth with a Gaussian or curvature-flow step, and re-initialize to an SDF.
4. Apply offsets or smooth booleans to merge with fixed interfaces (bolt bosses, mounting faces).
5. Extract the mesh.

**Level-set topology optimization** goes further by evolving the implicit function directly according to the Hamilton-Jacobi equation:

$$\frac{\partial \phi}{\partial t} + V_n \lVert \nabla \phi \rVert = 0$$

where $V_n$ is the normal boundary velocity derived from shape sensitivities. The boundary is always sharply defined and topology changes (holes merging or splitting) occur naturally.

### Software and Tooling Landscape

| Tool / library | Type | Notes |
| --- | --- | --- |
| nTop (formerly nTopology) | Commercial implicit modeling platform | Block-based workflow with field-driven design and lattice tools |
| Autodesk Fusion (lattice features) | Commercial CAD | Includes lattice and generative capabilities; feature set varies by version |
| Siemens NX, Dassault 3DEXPERIENCE, Altair Inspire | Commercial CAD/CAE | Offer lattice and implicit-style modules; verify the current feature set |
| Materialise 3-matic, Oqton | Commercial AM data prep | Lattice and field-based tooling tied to AM workflows |
| Grasshopper plug-ins (for example, Crystallon, Millipede-style tools, field components) | Visual programming | Community plug-ins; capabilities vary by plug-in and version |
| libfive | Open-source (C++/Scheme/Python) | Implicit kernel with meshing; used by Ao and related tools |
| OpenVDB / PyOpenVDB | Open-source sparse volumes | Industry-standard sparse level sets and CSG on VDB grids |
| sdf (Python, by fogleman) | Open-source | Concise SDF modeling in Python with mesh export |
| scikit-image, trimesh, PyMeshLab | Open-source Python | Marching cubes, mesh repair, and processing |
| Blender (Geometry Nodes, volume-to-mesh) | Open-source DCC | Usable for experimental implicit and volumetric workflows |
| OpenSCAD | Open-source CAD | Explicit CSG, not implicit field based, but often compared |

[Unverified] Specific feature names, licensing terms, and versions of commercial tools change frequently; consult each vendor's current documentation before committing to a toolchain.

### Variable-Property and Multi-Material Fields

Because a field can be queried at any point, implicit models extend naturally to **functionally graded materials (FGM)** and multi-material printing:

- A material-fraction field $m(\mathbf{x}) \in [0, 1]$ specifies blend ratios between two materials.
- Voxel-based multi-material printers (for example, PolyJet-class systems) can consume voxel or per-voxel-material data derived directly from fields. Format and capability support is printer and software specific.
- Gradients in stiffness can be produced from a **single material** by grading lattice relative density, since effective stiffness scales with relative density. A common empirical scaling model is $E^{*} / E_s \propto (\rho^{*}/\rho_s)^{n}$, with $n \approx 1$ for stretch-dominated and $n \approx 2$ for bending-dominated lattices. Exponents vary with geometry and material and should be calibrated experimentally.

### Practical Workflow Example

A representative field-based lightweighting workflow for a bracket:

1. Import the bracket as a B-Rep and designate **keep-out regions** (bolt holes, mating faces) that must remain solid.
2. Run a structural FEA with the service loads, exporting a stress field.
3. Convert the bracket volume to an SDF; shell it to a solid skin of 1.2 mm (value depends on process).
4. Build a gyroid sheet lattice in the interior with wall thickness mapped from normalized stress, clamped to the printable minimum.
5. Smooth-union the lattice into the skin and into the keep-out regions to avoid stress-concentrating junctions.
6. Subtract powder-escape holes at low points identified from the build orientation.
7. Re-run FEA on the final meshed geometry to confirm margins and compare against the original.
8. Export to 3MF and slice.

**Conclusion**

Implicit modeling reframes geometry as computation: shapes become fields that can be added, blended, offset, and modulated using the same operations as ordinary arithmetic. Field based design builds on this by letting engineering data (stress, distance, density, orientation, thermal behavior) drive geometry directly. The combination is especially effective for lattices, lightweighting, and graded structures that are impractical in conventional B-Rep CAD. The principal cautions are resolution management at the meshing stage, the loss of true-distance properties after non-isometric operations, and the need to encode manufacturing constraints in the field itself. Actual part performance must always be validated by simulation and physical testing for the specific process and material.

**Related Topics**

- Triply periodic minimal surface (TPMS) parameterization and homogenization
- Level-set and SIMP topology optimization
- Marching cubes, dual contouring, and adaptive meshing algorithms
- OpenVDB sparse volume data structures and CSG
- Generative design and design space exploration
- Direct slicing and voxel-based print file formats (3MF volumetric extension)
- Graded lattice mechanical homogenization and calibration testing
- Neural implicit representations (DeepSDF, occupancy networks) for shape generation
- Support-free design and overhang-aware field design
- Multi-material and functionally graded additive manufacturing
## Conformal and Graded Lattices


### Overview

A **uniform lattice** repeats one unit cell, with constant size and constant strut or wall thickness, inside a rectangular region. Real parts are curved, loaded non-uniformly and constrained by process limits, so two extensions are widely used in additive manufacturing (AM) design:

- **Graded lattices** vary a lattice parameter (relative density, strut radius, wall thickness, cell size, orientation or topology) smoothly in space, so local properties follow local demand.
- **Conformal lattices** deform the lattice so that cells follow the boundary or a guiding direction field of a curved part, rather than being cut off by it.

The two are independent and routinely combined. A conformal lattice can also be graded, and a graded lattice can be non-conformal (trimmed from a regular grid).

**Relative density** $\bar{\rho} = V_{\text{solid}}/V_{\text{envelope}}$ is the ratio of lattice material volume to the volume it occupies. It is the most common grading variable because effective properties follow power-law scaling in $\bar{\rho}$.

| Concept | What changes | What stays fixed | Typical goal |
| --- | --- | --- | --- |
| Uniform lattice | Nothing | Cell size, thickness, topology | Baseline lightweighting |
| Density-graded | $r(\mathbf{x})$ or $t(\mathbf{x})$ | Cell size and topology | Stiffness or strength matched to load |
| Cell-size-graded | $a(\mathbf{x})$ | Topology, often $\bar{\rho}$ | Pore size, permeability, feature-size control |
| Topology-graded (hybrid) | Unit cell type | Parameters within each region | Combine stiff and compliant behaviors |
| Orientation-graded | Local cell axes | Topology, density | Align anisotropic stiffness with load paths |
| Conformal | Cell shape follows geometry | Topology, connectivity | Boundary-aligned, full cells at surfaces |

```mermaid
flowchart TD
    A["Design domain and load case"] --> B["Choose grading target"]
    B --> C["Density field: rho(x) or r(x), t(x)"]
    B --> D["Cell size field: a(x)"]
    B --> E["Orientation field: R(x)"]
    B --> F["Topology blend: w(x)"]
    C --> G["Choose conformal strategy"]
    D --> G
    E --> G
    F --> G
    G --> H["Trim from regular grid (non-conformal)"]
    G --> I["Mapped / parametric conformal"]
    G --> J["Field-driven implicit conformal"]
    H --> K["Generate geometry"]
    I --> K
    J --> K
    K --> L["Check connectivity, min feature, overhangs, powder removal"]
    L --> M["FE or homogenization-based validation"]
    M --> N["Print coupons, measure as-built, update model"]
```

**Key Points**

- Graded and conformal are separate design choices that are frequently combined.
- Grading must be slow compared with the cell size so that the homogenized property-versus-density relations used for design remain valid.
- Continuity of the lattice at cell interfaces matters more than the average density. A discontinuous change in strut radius or topology creates stress concentrations and printability problems.
- All property predictions are idealized. As-built behavior depends on material, machine, orientation and process parameters.

---

### Graded Lattices

#### Grading Variables

| Variable | Symbol | Effect | Practical limit |
| --- | --- | --- | --- |
| Strut radius | $r(\mathbf{x})$ | $\bar{\rho} \propto r^2$ for slender struts | Minimum printable strut diameter, maximum $r/a$ before nodes dominate |
| Wall or sheet thickness | $t(\mathbf{x})$ | $\bar{\rho} \propto t$ for thin walls | Minimum printable wall |
| Cell size | $a(\mathbf{x})$ | Changes pore size, surface area, and $\bar{\rho}$ at fixed $r$ | Needs a whole number of cells across thin regions |
| Level-set isovalue | $c(\mathbf{x})$ | Controls skeletal triply periodic minimal surface (TPMS) volume fraction | Range limited by connectivity |
| Cell orientation | $\mathbf{R}(\mathbf{x})$ | Aligns anisotropic stiffness with load | Orientation gradients distort cells |
| Topology blend | $w(\mathbf{x})$ | Morphs between cell types | Blended cell must stay connected |

For a fixed topology, the relation between local radius and local relative density, in the slender limit, is:

$$\bar{\rho}(\mathbf{x}) \approx \frac{\pi\,r(\mathbf{x})^2\,L_{\text{tot}}}{a^3}$$

where $L_{\text{tot}}$ is the total strut length per cell and $a$ is the cell edge. Node overlap is ignored, so this overestimates $\bar{\rho}$ as $r/a$ grows. Inverting gives the radius field required for a target density field:

$$r(\mathbf{x}) = a\sqrt{\frac{\bar{\rho}_{\text{target}}(\mathbf{x})}{\pi\,L_{\text{tot}}/a}}$$

#### Grading Schemes

**Step (discrete) grading** assigns a different density to each region (layer or zone). It is simple but creates abrupt stiffness jumps at interfaces and can concentrate stress.

**Continuous grading** varies the parameter smoothly. Common profiles along a coordinate $s \in [0, 1]$ between $\bar{\rho}_0$ and $\bar{\rho}_1$ are:

$$\bar{\rho}_{\text{lin}}(s) = \bar{\rho}_0 + (\bar{\rho}_1 - \bar{\rho}_0)\,s$$



$$\bar{\rho}_{\text{pow}}(s) = \bar{\rho}_0 + (\bar{\rho}_1 - \bar{\rho}_0)\,s^{p}$$



$$\bar{\rho}_{\text{smooth}}(s) = \bar{\rho}_0 + (\bar{\rho}_1 - \bar{\rho}_0)\,(3s^2 - 2s^3)$$

The smoothstep form has zero slope at both ends, which avoids kinks at the transition into uniform regions.

**Radial and spatial-function grading** uses a distance field, for example $\bar{\rho}(\mathbf{x}) = f\!\left(d(\mathbf{x})\right)$ where $d$ is the distance to a surface, so density decreases from a stiff shell to a light core.

**Field-driven grading** derives $\bar{\rho}(\mathbf{x})$ from analysis results (stress, strain energy density, thermal gradient), covered below.

#### Property-Driven Grading Using Scaling Laws

If the effective modulus follows a calibrated power law $E^*(\bar{\rho}) = C\,E_s\,\bar{\rho}^{\,n}$, a target modulus field maps directly to a density field:

$$\bar{\rho}(\mathbf{x}) = \left(\frac{E^*_{\text{target}}(\mathbf{x})}{C\,E_s}\right)^{1/n}$$

Here $C$ is a topology and loading-direction prefactor and $n$ is the scaling exponent, near 1 for stretching-dominated and near 2 for bending-dominated 3D cells. Both should be obtained by homogenization FE or tests on as-built specimens, over the density range of interest.

**Example**

Matching an implant region to bone. For a target $E^* = 3\ \text{GPa}$ in Ti-6Al-4V ($E_s \approx 110\ \text{GPa}$) with assumed $C = 0.8$ and $n = 1.85$ [Inference: illustrative values, not measured]:

$$\bar{\rho} = \left(\frac{3}{0.8 \times 110}\right)^{1/1.85} = (0.03409)^{0.5405} \approx 0.16$$

A target of $E^* = 10\ \text{GPa}$ gives $\bar{\rho} \approx 0.31$. Grading $\bar{\rho}$ between these two values produces a lattice whose stiffness varies by roughly 3 times through the thickness, reducing the mismatch with bone for stress shielding mitigation. Whether this matches specific bone sites depends on anatomy and loading.

#### Stiffness Gradient and Strain Distribution

For a uniaxial column of graded lattice loaded in series (stress $\sigma$ uniform through the cross-section, density varying along the load axis), the strain and total displacement are:

$$\varepsilon(z) = \frac{\sigma}{E^*(z)}, \qquad \delta = \sigma\int_0^{H}\frac{dz}{E^*(z)}$$

Soft layers carry more strain, so the soft region dominates deformation. For energy-absorbing graded lattices, a density gradient causes **sequential layer collapse**: the weakest (lowest density) layer yields first, then collapse progresses toward the stronger layers. A positive gradient (increasing density from the impact side) gives a rising stress plateau and a lower initial peak [Unverified: observed behavior depends on the material, topology and loading rate].

#### Continuity Requirements

Adjacent cells must share the same node positions and the same connection geometry at their interface. Rules that keep graded strut lattices connected:

- Keep **node coordinates** fixed across cells and vary only the radius, so the graph stays identical.
- When grading by radius, ensure the radius changes by a small fraction between neighboring cells. A practical rule is to limit the relative change per cell to roughly 10 to 20% [Inference: heuristic, not a standard].
- For **cell-size grading**, vary $a$ smoothly and use mapped or implicit methods so that nodes remain shared. Abrupt changes in $a$ create hanging nodes and unattached struts.
- For **topology grading**, use a hybrid or transition cell whose faces match both neighbors.

---

### Conformal Lattices

#### The Boundary Problem

A regular Cartesian grid intersected with a curved part gives:

- Partial cells at the boundary with cut struts and dangling ends.
- Thin slivers that are below the minimum feature size.
- Poor load transfer to the surface and non-uniform stiffness near the skin.

A conformal lattice fills the part so that cells are complete, deformed copies of the unit cell that follow the geometry.

#### Conformal Strategies

| Strategy | Principle | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Trimmed regular grid** | Intersect a Cartesian lattice with the part | Simple, robust, uniform cells | Partial cells at boundaries, cut struts |
| **Mapped (parametric) conformal** | Map the unit cell into a curved hexahedral parametric domain | Complete cells, direct control | Needs a hexahedral parametrization, cell distortion near singularities |
| **Mesh-based (FE mesh as lattice)** | Place a cell in each element of a hex mesh (or struts on tet-mesh edges) | Natural for FE-derived data | Cell size is tied to the mesh, tet-edge lattices have irregular topology |
| **Surface-conformal (skin-following)** | Offset layers from a surface and fill between them | Follows curved shells, good for skins and sandwich cores | Self-intersection at high curvature |
| **Field-driven implicit conformal** | Evaluate lattice function in a deformed coordinate system | Smooth, works with TPMS and gradation | Requires implicit modeling workflow |

#### Mapping Formulation

A conformal lattice maps a regular periodic lattice from a reference (parametric) domain $\Omega_0$ to the physical domain $\Omega$ through a smooth map $\mathbf{x} = \boldsymbol{\Phi}(\boldsymbol{\xi})$. The local deformation of a cell is described by the Jacobian:

$$\mathbf{J}(\boldsymbol{\xi}) = \frac{\partial \mathbf{x}}{\partial \boldsymbol{\xi}}, \qquad \det\mathbf{J} > 0$$

A physical strut with reference direction $\mathbf{d}_0$ becomes locally $\mathbf{d} \approx \mathbf{J}\,\mathbf{d}_0$. Useful quality measures:

- **Local volume scaling**: $\det\mathbf{J}$ is the ratio of physical cell volume to reference cell volume. If strut radius is held constant while cells expand, $\bar{\rho}$ falls by the factor $1/\det\mathbf{J}$, to first order.
- **Anisotropic stretch**: singular values $\sigma_1 \ge \sigma_2 \ge \sigma_3$ of $\mathbf{J}$ give the stretch along principal directions. Their ratio $\sigma_1/\sigma_3$ measures how far the cell is from its ideal shape.
- **Scaled Jacobian** (mesh quality): the determinant of the Jacobian normalized by the edge-length product, with values near 1 for undistorted cells.

For a thin-wall density target under mapping, a constant-density conformal lattice can be obtained by scaling radius locally:

$$r(\mathbf{x}) \propto \sqrt{\det\mathbf{J}(\mathbf{x})}\;\;\text{(so that } \bar{\rho}\text{ remains constant)}$$

This follows from $\bar{\rho} \propto r^2 L_{\text{tot}}/V_{\text{cell}}$. Since strut length scales as $\sim(\det\mathbf{J})^{1/3}$ and cell volume as $\det\mathbf{J}$, the ratio gives $r^2 \propto (\det\mathbf{J})^{2/3}$, so $r \propto (\det\mathbf{J})^{1/3}$ for exactly isotropic scaling. The more accurate statement is therefore $r \propto (\det\mathbf{J})^{1/3}$ under isotropic stretch, and the former expression only applies if the mapping is volume-preserving per unit length. The robust approach is to compute the actual CAD volume after generation and correct $r$ iteratively [Inference: first-order scaling only].

#### Hex Meshes and Conformal Cells

An all-hexahedral FE mesh provides a natural parametrization. Each hexahedron has eight nodes and is the image of the reference cube under trilinear interpolation:

$$\mathbf{x}(\xi,\eta,\zeta) = \sum_{i=1}^{8} N_i(\xi,\eta,\zeta)\,\mathbf{x}_i, \qquad N_i = \tfrac{1}{8}(1+\xi_i\xi)(1+\eta_i\eta)(1+\zeta_i\zeta)$$

where $\xi_i, \eta_i, \zeta_i = \pm 1$ are the corner coordinates in the reference cube. A strut lattice is created by taking each unit cell strut, defined by reference endpoints $\boldsymbol{\xi}_A, \boldsymbol{\xi}_B$, and mapping those endpoints with the trilinear map. Struts across neighboring elements share nodes on the common face when the mapped node positions coincide, which trilinear maps guarantee for conforming meshes. Note that mapped straight struts do not follow curved paths inside the element, which is acceptable when elements are small.

For TPMS, the nodal level-set function is evaluated at the reference coordinates and carried through the map:

$$\phi_{\text{phys}}(\mathbf{x}) = \phi\!\left(\frac{2\pi}{L}\,\boldsymbol{\Phi}^{-1}(\mathbf{x})\right)$$

#### Surface-Conformal and Shell Lattices

For curved skins, sandwich panels and lattice-filled shells, a thickness-direction parametrization is built from the surface:

$$\mathbf{x}(u,v,w) = \mathbf{S}(u,v) + w\,\mathbf{n}(u,v)$$

where $\mathbf{S}(u,v)$ is the base surface, $\mathbf{n}$ its unit normal and $w$ the offset distance. Cells are placed in the $(u,v,w)$ coordinate system. Constraints:

- The offset surface self-intersects when $w$ exceeds the local radius of curvature, so $w_{\max} < 1/\kappa_{\max}$ for a concave offset direction, where $\kappa_{\max}$ is the maximum principal curvature.
- Cells stretch on the outer offset surface and compress on the inner one. A uniform $(u,v)$ grid gives non-uniform physical cell sizes, so strut radius should be corrected locally.
- Curvature singularities (poles, sharp edges) need special treatment, such as unstructured patch layouts.

**Example**

Cell count and size for a lattice shell between radii $R_{in} = 20\ \text{mm}$ and $R_{out} = 30\ \text{mm}$ with $N_\theta = 24$ cells around the circumference, wrapped from a rectangular-grid unit cell:

$$a_\theta(R) = \frac{2\pi R}{N_\theta}$$

At $R_{in}$: $a_\theta = 5.24\ \text{mm}$. At $R_{out}$: $a_\theta = 7.85\ \text{mm}$. A straight radial strut keeps its length, so the cell aspect ratio changes by 1.5 across the thickness. To keep $\bar{\rho}$ uniform, the radius of circumferential struts can be adjusted, or the cell count can be increased with radius, which creates topology transitions.

#### Orientation Fields

Anisotropic cells (for example octet, simple cubic or lamellar) are aligned to principal stress directions through a local rotation field $\mathbf{R}(\mathbf{x}) \in SO(3)$. The orientation field is derived from:

- Principal stress directions from an FE solution of a reference design.
- Distance-field gradients, so that cell axes align with $\nabla d$ (boundary-normal alignment).
- User-specified guide curves or surfaces.

Constraints on orientation fields:

- The field must be smooth, because large rotation gradients distort cells strongly.
- Principal stress directions are undefined where eigenvalues coincide (isotropic points), and orientation fields have topological singularities of the same kind as those in tensor and cross fields. These regions need regularization.
- Cubic-symmetry cells have 24 equivalent orientations, so the field is defined only up to these symmetries, which matters when smoothing.

---

### Field-Driven (Implicit) Design

#### Implicit Representation

In implicit (field-based) modeling, the lattice is a scalar field $\phi(\mathbf{x})$ whose zero level set bounds the material. Boolean operations, blending and offsets reduce to arithmetic on fields, and grading is a matter of making the field's parameters depend on $\mathbf{x}$. Common field forms:

**Strut lattice by signed distance to the strut graph**:

$$f(\mathbf{x}) = \min_{e \in E}\;\left(d(\mathbf{x}, e) - r_e(\mathbf{x})\right)$$

where $d(\mathbf{x},e)$ is the distance from the point to strut $e$, $r_e(\mathbf{x})$ is the local radius, and negative values are solid. The minimum acts as a union. A smooth minimum produces filleted nodes.

**Sheet TPMS** with spatially varying cell size, isovalue and thickness:

$$|\phi(\mathbf{k}(\mathbf{x})\cdot\mathbf{x}) - c(\mathbf{x})| \le t_\phi(\mathbf{x})$$

For a space-varying cell size $L(\mathbf{x})$, the argument of the trigonometric functions must be the integral of the local frequency (a phase function), not simply $2\pi\mathbf{x}/L(\mathbf{x})$:

$$\psi(\mathbf{x}) \text{ with } \nabla\psi = \frac{2\pi}{L(\mathbf{x})}\,\mathbf{m}(\mathbf{x})$$

Substituting $2\pi x/L(x)$ directly makes the effective local frequency $2\pi/L - 2\pi x L'/L^2$, which is wrong when $L$ varies. A conformal phase field $\boldsymbol{\psi}(\mathbf{x}) = (\psi_1,\psi_2,\psi_3)$ is then used as the argument of the trigonometric functions, for example:

$$\phi_G = \sin\psi_1\cos\psi_2 + \sin\psi_2\cos\psi_3 + \sin\psi_3\cos\psi_1$$

This guarantees the surface remains continuous, while the local cell shape is determined by the Jacobian of $\boldsymbol{\psi}$. The constant-thickness approximation uses the gradient magnitude:

$$\frac{|\phi - c|}{|\nabla\phi|} \le \frac{t}{2}$$

with $\nabla\phi$ computed through the chain rule, including the phase-field Jacobian.

**Hybrid or morphing topologies**:

$$\phi = \big(1 - w(\mathbf{x})\big)\,\phi_1 + w(\mathbf{x})\,\phi_2, \qquad w \in [0,1]$$

#### Advantages and Limits of Implicit Methods

| Aspect | Implicit / field-driven | Explicit B-rep or graph |
| --- | --- | --- |
| Grading | Direct, smooth, any field | Per-strut parameters, node matching needed |
| Boolean operations | Arithmetic on fields | Expensive and failure-prone on many struts |
| Smooth transitions | Natural | Needs transition cells |
| File size | Small until meshing | Large with many struts |
| Final output | Needs meshing at sufficient resolution | Direct (but large) |
| Tool examples | nTop, Autodesk Netfabb, Materialise 3-matic, Altair Inspire, custom Python | CAD with pattern tools, Within-type tools |

Tool names are examples only. Features and licensing vary, so check current documentation.

---

### Optimization-Driven Grading

#### Concept

Instead of prescribing a density field, compute it from a load case. The standard approach uses **homogenization-based topology optimization** with a lattice material model: the density $\bar{\rho}(\mathbf{x})$ per element is the design variable, and the element stiffness uses the homogenized $C^{\text{eff}}(\bar{\rho})$ of the chosen unit cell. This is the **variable-density lattice** (or "infill optimization") approach, and it can be formulated as:

$$\min_{\bar{\boldsymbol{\rho}}}\; c = \mathbf{F}^T\mathbf{U} \quad \text{s.t.}\quad \mathbf{K}(\bar{\boldsymbol{\rho}})\mathbf{U} = \mathbf{F},\;\; \frac{\sum_e \bar{\rho}_e v_e}{V_0} \le f,\;\; \bar{\rho}_{\min} \le \bar{\rho}_e \le \bar{\rho}_{\max}$$

where $c$ is compliance, $\mathbf{F}$ the load vector, $\mathbf{U}$ the displacement vector, $\mathbf{K}$ the stiffness matrix, $v_e$ the element volume and $f$ the allowed volume fraction. The bounds $\bar{\rho}_{\min}$ and $\bar{\rho}_{\max}$ keep every cell printable.

The element stiffness uses the calibrated scaling:

$$\mathbf{C}_e = \bar{\rho}_e^{\,p}\,\mathbf{C}_0, \qquad p \text{ from the scaling law}$$

#### Optimality-Criteria Update

For compliance minimization with a volume constraint, a standard update uses sensitivities $\partial c/\partial\bar{\rho}_e = -p\,\bar{\rho}_e^{p-1}\,\mathbf{u}_e^T\mathbf{k}_0\,\mathbf{u}_e$:

$$\bar{\rho}_e^{\text{new}} = \text{clip}\!\left(\bar{\rho}_e\,\left(\frac{-\partial c/\partial\bar{\rho}_e}{\Lambda\,v_e}\right)^{\eta},\;\bar{\rho}_{\min},\;\bar{\rho}_{\max}\right)$$

where $\Lambda$ is the Lagrange multiplier found by bisection to satisfy the volume constraint and $\eta \approx 0.5$ is a damping exponent. Details differ between implementations.

#### Practical Pipeline

1. Run a reference FE analysis for loads and constraints.
2. Run density-based optimization with homogenized lattice stiffness.
3. Apply a **density filter** (for example a radius-based weighted average) so the density field varies on a length scale of at least a few cells.
4. Map $\bar{\rho}(\mathbf{x})$ to geometry parameters ($r$, $t$ or $c$) using the calibrated relation.
5. Generate the lattice, check connectivity and printability, and verify with a full-resolution or beam-element FE model.

Because the optimization assumes scale separation, the density filter length should be at least several unit-cell sizes, and results should be verified on the fully resolved lattice.

---

### Manufacturing Constraints for Graded and Conformal Lattices

| Constraint | Effect on grading and conformality | Mitigation |
| --- | --- | --- |
| Minimum strut or wall thickness | Sets $\bar{\rho}_{\min}$ for a given cell size | Increase cell size where density is low |
| Maximum $r/a$ | Sets $\bar{\rho}_{\max}$ before nodes dominate | Switch topology or reduce $a$ |
| Overhang angle | Conformal deformation changes strut angles | Check angles after mapping, reorient part |
| Powder or resin removal | Closed-cell regions trap material | Use open cells, add escape holes |
| Cell size versus part thickness | Too few cells across thin regions | Use conformal or graded cell size |
| Mesh and file size | Fine implicit meshes become very large | Adaptive meshing, decimation, lattice-aware slicers |
| As-built strut diameter | Differs from CAD, shifts local $\bar{\rho}$ | Calibrate effective diameter from coupons |

**Sensitivity to dimensional error.** For a property scaling as $\bar{\rho}^n$ and $\bar{\rho} \propto d^2$, a relative diameter error $\delta$ changes the property by:

$$\frac{P_{\text{built}}}{P_{\text{CAD}}} = (1 + \delta)^{2n}$$

At low density, where the struts are thin, a fixed absolute error (for example 50 micrometers of extra fused powder) is a larger relative error. Graded lattices therefore have a **larger relative stiffness error in their low-density regions**. This may flatten or distort the intended gradient. Calibrate with coupons across the full density range. Behavior varies with the machine, material and orientation.

**Overhang change under conformal mapping.** A strut at angle $\theta$ from the build plate becomes locally $\theta'$ after the map. The sign of the change depends on the orientation of the map relative to the build axis. Any strut with $\theta' < \theta_{\min}$ (commonly around 30 to 45 degrees in laser powder bed fusion for metals, process dependent) needs support, reorientation or redesign [Inference: threshold depends on material and parameters].

---

### Worked Example: Graded and Conformal Gyroid in Python

The following script builds a sheet gyroid with a **density gradient** along $z$ and a **conformal cylindrical shell** variant. It uses a phase-field formulation, so the cell size varies smoothly. Dependencies: `numpy`, `scikit-image` and `trimesh`.

**Example**

```python
import numpy as np
from skimage import measure
import trimesh

def gyroid(p1, p2, p3):
    return np.sin(p1)*np.cos(p2) + np.sin(p2)*np.cos(p3) + np.sin(p3)*np.cos(p1)

def smoothstep(s):
    s = np.clip(s, 0.0, 1.0)
    return 3*s**2 - 2*s**3

def to_mesh(solid_field, spacing, origin=(0, 0, 0)):
    """solid_field < 0 is solid. Pads with +1 so the surface is capped."""
    s = np.pad(solid_field, 1, mode="constant", constant_values=1.0)
    v, f, _, _ = measure.marching_cubes(s, level=0.0, spacing=spacing)
    v = v - np.array(spacing) + np.array(origin)
    mesh = trimesh.Trimesh(vertices=v, faces=f, process=True)
    trimesh.repair.fix_normals(mesh)
    return mesh

# ---------- 1. Thickness-graded sheet gyroid in a block ----------
size = np.array([20.0, 20.0, 30.0])       # mm
cell = 5.0                                # mm, constant cell size
vox = 0.25                                # mm voxel (20 voxels per cell)
nx, ny, nz = (size / vox).astype(int) + 1
x = np.linspace(0, size[0], nx)
y = np.linspace(0, size[1], ny)
z = np.linspace(0, size[2], nz)
X, Y, Z = np.meshgrid(x, y, z, indexing="ij")

k = 2*np.pi/cell
phi = gyroid(k*X, k*Y, k*Z)

# physical thickness grows from 0.4 mm (z = 0) to 1.2 mm (z = 30 mm)
t_mm = 0.4 + (1.2 - 0.4) * smoothstep(Z / size[2])

# constant-thickness first-order estimate: |phi| / |grad phi| <= t / 2
gx, gy, gz = np.gradient(phi, vox)
gnorm = np.maximum(np.sqrt(gx**2 + gy**2 + gz**2), 1e-9)
solid = np.abs(phi) / gnorm - t_mm / 2.0

# report density by layer
rho_z = (solid < 0).mean(axis=(0, 1))
for zi in (0, nz // 2, nz - 1):
    print(f"z = {z[zi]:5.1f} mm  local relative density = {rho_z[zi]:.3f}")

trimesh_graded = to_mesh(solid, (vox, vox, vox))
print("graded block watertight:", trimesh_graded.is_watertight)

# ---------- 2. Conformal gyroid shell (cylindrical map) ----------
R_in, R_out, H = 20.0, 30.0, 20.0
N_theta, N_h, N_r = 24, 4, 2               # whole cells around, along height, radially
vox2 = 0.3
ax = np.arange(-R_out - 1, R_out + 1 + vox2, vox2)
az = np.arange(0, H + vox2, vox2)
XX, YY, ZZ = np.meshgrid(ax, ax, az, indexing="ij")
R = np.hypot(XX, YY)
TH = np.arctan2(YY, XX)

# phase field: whole number of cells around the circumference keeps the pattern continuous
psi1 = N_theta * TH                        # = 2*pi*N_theta*(theta / 2*pi)
psi2 = 2*np.pi*N_h * ZZ / H
psi3 = 2*np.pi*N_r * (R - R_in) / (R_out - R_in)
phi_c = gyroid(psi1, psi2, psi3)

gradients = np.gradient(phi_c, vox2)
gn = np.maximum(np.sqrt(sum(g**2 for g in gradients)), 1e-9)
t_shell = 0.6
sheet = np.abs(phi_c) / gn - t_shell / 2.0
domain = np.maximum(R - R_out, R_in - R)     # negative inside the annulus
solid_shell = np.maximum(sheet, domain)      # Boolean intersection
mesh_shell = to_mesh(solid_shell, (vox2, vox2, vox2), origin=(ax[0], ax[0], 0.0))
print("conformal shell watertight:", mesh_shell.is_watertight)
mesh_shell.export("conformal_gyroid_shell.stl")
```

**Output**



```
z =   0.0 mm  local relative density = 0.XXX   (lowest of the three, thin sheet)
z =  15.0 mm  local relative density = 0.XXX   (intermediate)
z =  30.0 mm  local relative density = 0.XXX   (highest, thick sheet)
graded block watertight: True
conformal shell watertight: True
```

The printed densities are not fixed numbers. They depend on the voxel resolution and the first-order thickness approximation, so read them from your own run. The expected trend is monotonic increase with $z$. The watertight check should report `True` for properly capped and sufficiently resolved fields, though library versions and resolution can change this. In the conformal shell, $N_\theta$ must be an integer so that the phase $N_\theta\theta$ returns to the same value after one turn, which prevents a seam. The radial and axial cell counts are integers for the same reason on those boundaries. The Cartesian gradient of the cylindrical phase field $\psi_1 = N_\theta\,\theta$ is automatically handled by the finite-difference gradient. Near the axis $R \to 0$ the field is singular, but the annular Boolean mask removes that region.

---

### Worked Example: Density Field to Strut Radius

**Example**

A density-graded BCC lattice must vary $\bar{\rho}$ from 0.08 to 0.25 linearly across 10 cell layers with cell edge $a = 5\ \text{mm}$. For BCC in the slender limit, $\bar{\rho} \approx 4\sqrt{3}\pi\,(r/a)^2 = 21.77\,(r/a)^2$:

| Layer | $\bar{\rho}$ target | $r/a$ | $r$ (mm) | $d$ (mm) |
| --- | --- | --- | --- | --- |
| 1 | 0.080 | 0.0606 | 0.303 | 0.61 |
| 4 | 0.137 | 0.0793 | 0.397 | 0.79 |
| 7 | 0.194 | 0.0944 | 0.472 | 0.94 |
| 10 | 0.250 | 0.1072 | 0.536 | 1.07 |

The step in diameter from one layer to the next is about 0.04 mm to 0.05 mm per layer for layers 1 to 4, which is within the 10 to 20% change per cell rule of thumb stated above. The largest values of $r/a$ approach 0.11, where node overlap makes the slender estimate over-predict the volume, so measure the CAD volume and rescale $r$ in each layer. The thinnest strut of 0.61 mm diameter must also be above the minimum printable strut for the chosen process and material, and as-built diameters in the lowest-density layers often exceed the CAD value [Inference: magnitude depends on machine and parameters].

---

### Validation and Verification

#### Verification Checks

- **Connectivity**: confirm the lattice forms a single connected solid body, with no floating islands (check connected components after meshing).
- **Watertightness and manifoldness** of the final mesh, plus no inverted or self-intersecting triangles.
- **Local relative density map**: compute by sampling the voxelized or meshed solid in windows of at least one cell, and compare with the target field.
- **Minimum feature size map**: evaluate local strut or wall thickness (for example from a distance transform) and flag regions below the process limit.
- **Overhang analysis**: compute the angle between local surface normals and the build direction.
- **Scale separation**: compare the density gradient length scale with the cell size. If $|\nabla\bar{\rho}|\,a / \bar{\rho}$ is not small, the homogenized design relations lose accuracy [Inference: no universal threshold].

#### Validation Strategy

1. Print **uniform coupons** at 3 to 5 or more densities and fit $C$ and $n$ for the chosen cell, using as-built $\bar{\rho}$ and testing standards such as ISO 13314 for porous and cellular metals.
2. Print a **graded specimen** and compare the measured response against a prediction from the graded model.
3. Use **micro-CT** to measure as-built local density, thickness and defects.
4. Compare **full-resolution beam or solid-element FE** against the homogenized graded model to quantify the error from the scale-separation assumption.

---

### Applications

| Application | Grading or conformal role | Typical rationale |
| --- | --- | --- |
| Orthopedic implants | Radial or axial density grading, conformal to bone-contact surface | Reduce stress shielding, promote bone ingrowth through pore size |
| Helmet and protective padding | Density gradient or zoned cells following head shape | Tune impact response, conform to curved geometry |
| Footwear midsoles and seating | Zoned stiffness conformal to body contours | Local comfort and support |
| Lightweight aerospace brackets | Stress-driven density grading | Mass reduction at fixed stiffness |
| Heat exchangers | Cell-size and thickness grading of TPMS | Control flow distribution and thermal performance |
| Sandwich panels and shells | Surface-conformal core | Follow curved skins, uniform core thickness |
| Filters and catalyst supports | Pore-size gradient | Staged filtration |
| Energy absorbers | Density gradient for sequential collapse | Control force-displacement response |

---

### Common Pitfalls

- Using $2\pi\mathbf{x}/L(\mathbf{x})$ directly as the argument of a TPMS function when $L$ varies, which distorts local cell frequency. Use an integrated phase field instead.
- Grading density with large steps between layers, which causes stress concentration at interfaces and possible delamination-like failure along the step.
- Ignoring the as-built diameter error in low-density regions, which can erase the intended gradient.
- Allowing mapped cells to become too distorted (large stretch ratios or near-zero Jacobian), which changes the behavior away from the unit-cell homogenization.
- Failing to check overhang angles after a conformal map.
- Using a fixed radius in a conformal lattice whose cells expand, which unintentionally lowers $\bar{\rho}$ where cells are large.
- Producing very large meshes without adaptive refinement, leading to slicer failure.
- Closed-cell conformal regions with no escape path for powder or resin.
- Treating a density-optimized field as final without verifying on the fully resolved lattice.

**Conclusion**

Graded lattices vary density, cell size, orientation or topology in space so that local properties follow local demand, and conformal lattices deform complete cells to follow part geometry, giving boundary-aligned structure and avoiding cut cells and slivers. Both are best implemented by smooth fields (parametric maps, signed-distance fields or phase fields) rather than by patching regions together. The property-versus-density relations from homogenization or calibrated coupons convert target property fields into geometry parameters, while optimization can supply the target field itself. Success depends on keeping node connectivity across cells, keeping gradients slow compared with the cell size, respecting process limits on minimum feature size, overhangs and powder removal, and calibrating against as-built geometry, since behavior varies with machine, material and orientation.

---

### Related Topics

- Implicit modeling, signed distance fields and field-driven design workflows
- Numerical homogenization with periodic boundary conditions
- Relative density and property scaling laws (Gibson–Ashby relations)
- Homogenization-based topology optimization and variable-density infill
- Hex meshing and parametric volume mapping for conformal lattices
- Stress shielding and bone ingrowth in porous implants
- Energy absorption of graded lattices and crashworthiness metrics
- Hybrid and transition unit cells between lattice topologies
- Design for AM of lattices: overhangs, minimum feature size and support-free orientation
- Micro-CT characterization and as-built lattice calibration
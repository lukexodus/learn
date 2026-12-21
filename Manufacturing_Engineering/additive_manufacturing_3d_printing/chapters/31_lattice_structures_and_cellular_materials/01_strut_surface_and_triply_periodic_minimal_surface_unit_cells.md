## Strut, Surface and Triply Periodic Minimal Surface Unit Cells


### Overview

A **unit cell** is the smallest repeating geometric volume that, when translated along three lattice vectors $\mathbf{a}_1, \mathbf{a}_2, \mathbf{a}_3$, fills space and generates a cellular material. Node positions in the tessellated lattice are:

$$\mathbf{r} = \mathbf{r}_0 + n_1\mathbf{a}_1 + n_2\mathbf{a}_2 + n_3\mathbf{a}_3, \quad n_i \in \mathbb{Z}$$

In additive manufacturing (AM), unit cells fall into three geometric families:

| Family | Geometric primitive | Representation | Typical examples |
| --- | --- | --- | --- |
| **Strut-based** | 1D beams joined at nodes | Nodes + edges (graph), swept cross-section | Simple cubic, BCC, octet truss, diamond, Kelvin |
| **Surface-based (plate/shell)** | 2D thin plates or shells | Thickened planar or curved panels, B-rep/mesh | Plate lattices, closed-cell cubic, honeycomb, closed-cell foams |
| **TPMS-based** | Smooth surface of zero mean curvature, periodic in 3 directions | Implicit level-set function $\phi(x,y,z)$ | Schwarz P, Schwarz D (diamond), Schoen gyroid, Neovius, IWP |

```mermaid
flowchart TD
    A["Periodic unit cell families"] --> B["Strut-based"]
    A --> C["Surface-based"]
    A --> D["TPMS-based"]
    B --> B1["Stretching-dominated: octet, FCC-type"]
    B --> B2["Bending-dominated: BCC, diamond, Kelvin"]
    C --> C1["Plate lattices: closed-cell cubic, octet plate"]
    C --> C2["Extruded 2.5D: honeycomb, corrugated"]
    D --> D1["Skeletal / network: one labyrinth solid"]
    D --> D2["Sheet / matrix: thickened surface"]
    D1 --> E["Isovalue c sets volume fraction"]
    D2 --> F["Thickness t sets volume fraction"]
```

**Key Points**

- The unit cell topology, not only the base material, governs stiffness, strength, energy absorption, permeability and manufacturability.
- Strut cells are described by graphs, surface cells by panels, and TPMS cells by implicit functions. This difference drives the choice of CAD or implicit-modeling workflow.
- All three families are controlled by the same few parameters: cell size, relative density, and a local thickness or radius.

---

### Foundational Concepts

#### Relative Density

The relative density of a cellular solid is:

$$\bar{\rho} = \frac{\rho^*}{\rho_s} = \frac{V_{\text{solid}}}{V_{\text{cell}}}$$

where $\rho^*$ is the lattice effective density and $\rho_s$ is the density of the parent (fully dense) material. Porosity is $1 - \bar{\rho}$.

#### Gibson–Ashby Scaling

Effective properties of cellular solids are commonly modeled with a power law:

$$\frac{E^*}{E_s} = C\left(\frac{\rho^*}{\rho_s}\right)^n$$

- $n \approx 1$: **stretching-dominated** behavior. Struts or walls carry load axially or in membrane action, so stiffness and strength scale roughly linearly with density.
- $n \approx 2$: **bending-dominated** behavior. Struts bend under load, so stiffness drops quickly as density decreases.
- $C$ and $n$ depend on topology, loading direction and density range. The exponents are idealized, slender-limit values.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 380" width="580" height="380" font-family="sans-serif" font-size="11">
<title>Gibson-Ashby scaling regimes (svg_diagram)</title>
<rect x="0" y="0" width="580" height="380" fill="white" />
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="bold">Gibson-Ashby Scaling Regimes (svg_diagram)</text>
<line x1="60" y1="300" x2="520" y2="300" stroke="black" />
<line x1="60" y1="40" x2="60" y2="300" stroke="black" />
<line x1="60" y1="300" x2="60" y2="306" stroke="black" />
<line x1="290" y1="300" x2="290" y2="306" stroke="black" />
<line x1="520" y1="300" x2="520" y2="306" stroke="black" />
<text x="60" y="320" text-anchor="middle">0.01</text>
<text x="290" y="320" text-anchor="middle">0.1</text>
<text x="520" y="320" text-anchor="middle">1</text>
<text x="290" y="342" text-anchor="middle">Relative density (log scale)</text>
<text x="52" y="304" text-anchor="end">1e-6</text>
<text x="52" y="217" text-anchor="end">1e-4</text>
<text x="52" y="130" text-anchor="end">1e-2</text>
<text x="52" y="44" text-anchor="end">1</text>
<text x="14" y="170" transform="rotate(-90 14,170)" text-anchor="middle">Relative stiffness (log scale)</text>
<line x1="60" y1="127" x2="520" y2="40" stroke="#1f77b4" stroke-width="2.5" />
<line x1="60" y1="213" x2="520" y2="40" stroke="#d62728" stroke-width="2.5" />
<line x1="60" y1="300" x2="520" y2="40" stroke="#2ca02c" stroke-width="2.5" />
<text x="300" y="105" fill="#1f77b4">n = 1 stretching-dominated (octet, plate lattices)</text>
<text x="300" y="180" fill="#d62728">n = 2 bending-dominated (BCC, diamond, skeletal TPMS)</text>
<text x="190" y="270" fill="#2ca02c">n = 3 in-plane thin-wall honeycomb</text>
<text x="290" y="362" text-anchor="middle" font-style="italic">Idealized with C = 1; real prefactors are lower</text>
</svg>

#### Rigidity: Maxwell Criterion and Connectivity

For a pin-jointed 3D frame with $b$ struts and $j$ joints, the extended Maxwell–Calladine relation is:

$$M = b - 3j + 6 = s - m$$

where $s$ is the number of states of self-stress and $m$ is the number of mechanisms. A frame with $M < 0$ must contain mechanisms and is bending-dominated. $M \ge 0$ is necessary but not sufficient for rigidity. For infinite periodic lattices the constant term changes because counts are taken per unit cell under periodic boundary conditions, and conventions vary [Unverified: exact constant depends on the counting convention]. A widely used practical rule is that a periodic 3D pin-jointed lattice needs nodal connectivity $Z \ge 12$ to be stretching-dominated for all loading directions.

#### Homogenization

Effective elastic constants are obtained by numerical homogenization on a single unit cell with periodic boundary conditions:

$$\bar{\sigma}_{ij} = C^{\text{eff}}_{ijkl}\,\bar{\varepsilon}_{kl}, \qquad \mathbf{u}(\mathbf{x}+\mathbf{L}) - \mathbf{u}(\mathbf{x}) = \bar{\boldsymbol{\varepsilon}}\,\mathbf{L}$$

Cubic symmetry cells are characterized by $C_{11}$, $C_{12}$, $C_{44}$ and the **Zener anisotropy ratio**:

$$A = \frac{2C_{44}}{C_{11} - C_{12}}$$

$A = 1$ is elastically isotropic. Most strut cells deviate strongly from 1.

---

### Strut-Based Unit Cells

#### Description

A strut cell is a graph of **nodes** (joints) and **edges** (struts). Each strut is a beam with a cross-section (usually circular, sometimes square or elliptical) and a length set by the cell edge $a$. In the slender limit, relative density follows from strut count, length and cross-section:

$$\bar{\rho} \approx \frac{\pi r^2 \sum_i L_i}{a^3}$$

with $r$ the strut radius and $L_i$ the lengths of the struts per cell, counting each strut shared between neighboring cells only once. This ignores the overlap volume at nodes, so it **overestimates** $\bar{\rho}$ as $r/a$ grows.

#### Common Strut Topologies

| Cell | Coordination $Z$ | Unique struts per cell | Strut length | $\bar{\rho}$ (slender, $\propto (r/a)^2$) | Typical behavior |
| --- | --- | --- | --- | --- | --- |
| Simple cubic (SC) | 6 | 3 | $a$ | $3\pi \approx 9.42$ | Stiff along cube axes; shear carried by bending |
| BCC | 8 | 8 | $\frac{\sqrt{3}}{2}a \approx 0.866a$ | $4\sqrt{3}\pi \approx 21.77$ | Bending-dominated, compliant, good energy absorption |
| BCCZ (BCC + vertical struts) | 8 (6+ at corners) | 9 | mixed | $(4\sqrt{3}+1)\pi \approx 24.9$ | Improved axial stiffness along $z$ |
| Octet truss | 12 | 24 | $\frac{a}{\sqrt{2}} \approx 0.707a$ | $12\sqrt{2}\pi \approx 53.31$ | Stretching-dominated, near-optimal stiffness per mass among strut cells |
| Diamond (cubic) | 4 | 16 | $\frac{\sqrt{3}}{4}a \approx 0.433a$ | $4\sqrt{3}\pi \approx 21.77$ | Bending-dominated, tetrahedral nodes |
| Kelvin (truncated octahedron) | 4 | 24 | $\frac{a}{2\sqrt{2}} \approx 0.354a$ | $6\sqrt{2}\pi \approx 26.66$ | Bending-dominated, near-isotropic geometry, foam-like |

Naming conventions (for example "FCC", "FCCZ", "BCCZ", "isotruss") differ between software tools. The same name can refer to different strut sets, so check the actual edge list before comparing published data.

#### Stretching vs. Bending Behavior

- **Octet truss**: based on an arrangement of triangles and tetrahedra, so every strut is loaded mainly axially. For slender struts the idealized pin-jointed Young's modulus is commonly cited as $E^*/E_s \approx \bar{\rho}/9$ along the cube axes (Deshpande, Ashby, Fleck).
- **BCC**: has mechanisms under uniaxial load, so struts bend and $E^*/E_s \propto \bar{\rho}^2$. Collapse is progressive, which suits energy absorption.
- **Simple cubic**: axial stiffness along cube axes follows $E^*/E_s \approx \bar{\rho}/3$ (one third of struts carry load), but it has very low shear stiffness because the cell has no diagonal members.

#### Design Parameters

- **Cell size** $a$, set by the minimum feature size of the process and the required number of cells across the part.
- **Strut radius** $r$ (or diameter $d = 2r$), which sets $\bar{\rho}$. Slenderness is usually described by $r/L$. Euler–Bernoulli beam theory is reasonable for slender struts, and Timoshenko theory or continuum FE is better when $r/L$ exceeds roughly 0.1 [Inference: threshold is a rule of thumb].
- **Node treatment**: Boolean union of cylinders, spherical node blends, or filleted joints. Fillets reduce stress concentration at nodes but add mass.
- **Cross-section shape and taper**: tapered struts can balance stress along strut length.
- **Gradation**: $r$ or $a$ can vary with position, giving functionally graded density. Node positions must remain matched across cells to preserve connectivity.

#### Manufacturing Considerations

- **Overhang angle** is critical in laser powder bed fusion (L-PBF) and many other processes. For a cube-aligned BCC cell, each strut lies about $35.3^\circ$ from the horizontal plane (about $54.7^\circ$ from the build axis), which is shallow for unsupported printing. Rotating the lattice relative to the build axis or adding supports changes this.
- **Horizontal struts** in SC, octet and similar cells bridge unsupported spans. Their quality depends on span length, material and process.
- **As-built strut diameter** typically differs from CAD because of partial melting of adjacent powder, stair-stepping and downskin roughness. Effective diameter calibration against measured specimens is standard practice. Behavior varies by machine, material and parameter set.
- **Powder or resin removal** is generally easier for open strut lattices than for closed-cell structures.

**Example**

Python code to compute unique strut counts, total length and slender-limit relative density for SC, BCC and octet cells in a periodic setting:

```python
import itertools
import numpy as np

corners = list(itertools.product((0, 1), repeat=3))

# --- Simple cubic: three edges meeting at the origin ---
sc = [((0,0,0),(1,0,0)), ((0,0,0),(0,1,0)), ((0,0,0),(0,0,1))]

# --- BCC: centre node to 8 corners ---
center = (0.5, 0.5, 0.5)
bcc = [(center, c) for c in corners]

# --- Octet: FCC nearest-neighbour bonds ---
faces = [(0.5,0.5,0), (0.5,0.5,1), (0.5,0,0.5), (0.5,1,0.5), (0,0.5,0.5), (1,0.5,0.5)]
nn = np.sqrt(0.5)
octet = []
for f in faces:                                  # face centre -> corners of its own face
    for c in corners:
        if np.isclose(np.linalg.norm(np.subtract(f, c)), nn):
            octet.append((f, c))
for f1, f2 in itertools.combinations(faces, 2):  # face centre -> adjacent face centre
    if np.isclose(np.linalg.norm(np.subtract(f1, f2)), nn):
        octet.append((f1, f2))

def canonical(p, q, dec=6):
    """Periodic-image-invariant key for a strut (cell edge a = 1)."""
    p = np.array(p, float); q = np.array(q, float)
    d = q - p
    k1 = (tuple(np.round(p, dec) % 1.0), tuple(np.round(d, dec)))
    k2 = (tuple(np.round(q, dec) % 1.0), tuple(np.round(-d, dec)))
    return min(k1, k2)

def analyse(struts, r_over_a):
    unique = {canonical(p, q): np.linalg.norm(np.subtract(q, p)) for p, q in struts}
    total_len = sum(unique.values())
    rho = np.pi * r_over_a**2 * total_len   # a = 1, node overlap ignored
    return len(unique), total_len, rho

for name, s in [("SC", sc), ("BCC", bcc), ("Octet", octet)]:
    n, L, rho = analyse(s, r_over_a=0.05)
    print(f"{name:6s} struts/cell={n:2d}  total length={L:7.4f} a  rho={rho:.4f}")
```

**Output**



```
SC     struts/cell= 3  total length= 3.0000 a  rho=0.0236
BCC    struts/cell= 8  total length= 6.9282 a  rho=0.0544
Octet  struts/cell=24  total length=16.9706 a  rho=0.1333
```

**Example**

Sizing a BCC cell to a target relative density of 10% with $a = 4\ \text{mm}$:

$$\frac{r}{a} = \sqrt{\frac{\bar{\rho}}{4\sqrt{3}\pi}} = \sqrt{\frac{0.10}{21.77}} \approx 0.0678 \;\Rightarrow\; r \approx 0.271\ \text{mm},\; d \approx 0.54\ \text{mm}$$

Node overlap makes the true volume slightly lower than this estimate, so verify the final CAD volume and measure printed specimens.

---

### Surface-Based Unit Cells (Plate and Shell Lattices)

#### Description

Surface-based cells use thin plates or shells in place of beams. Material is distributed along 2D surfaces, which allows membrane stress states rather than the bending of struts. Examples include:

- **Plate lattices**: closed-cell cubic, octet-plate, truncated-cube and similar topologies built from planar panels.
- **Extruded 2.5D honeycombs**: hexagonal, re-entrant or corrugated profiles extruded along one axis.
- **Closed-cell foam-like cells**, such as a Kelvin cell with walls instead of edges.

Berger et al. (2017) showed that certain plate-lattice topologies can approach the Hashin–Shtrikman upper bound on isotropic elastic stiffness at low density, a performance strut lattices cannot match. Practical realization depends on manufacturing quality [Inference: real specimens fall below the theoretical limit].

#### Relative Density

For a **cubic plate lattice** with three orthogonal panel sets of thickness $t$ in a cell of edge $a$, inclusion–exclusion on the overlapping slabs gives:

$$\bar{\rho} = 3\tau - 3\tau^2 + \tau^3, \qquad \tau = \frac{t}{a}$$

and for thin walls, $\bar{\rho} \approx 3\tau$. Axial stiffness along cube axes approaches $E^*/E_s \approx \bar{\rho}/3$, because one of three plate sets is aligned with the load.

For a **regular hexagonal honeycomb** with wall thickness $t$ and cell wall length $l$, the thin-wall approximations (Gibson–Ashby) are:

$$\bar{\rho} \approx \frac{2}{\sqrt{3}}\frac{t}{l}, \qquad \frac{E^*_{\text{in-plane}}}{E_s} \approx 2.3\left(\frac{t}{l}\right)^3$$

In-plane loading is bending-dominated, while out-of-plane loading is stretching-dominated with $E^*/E_s \approx \bar{\rho}$.

#### Design Parameters

- **Panel thickness** $t$, which sets relative density and the minimum printable wall.
- **Cell size** $a$ and panel orientation.
- **Escape holes**: required in closed-cell designs so that unfused powder (L-PBF, SLS, MJF) or uncured resin (VAT photopolymerization) can be removed. Holes reduce stiffness and strength, so their size and placement are design variables.
- **Panel connectivity**: sharp panel intersections concentrate stress, so fillets are often added.

#### Trade-offs Versus Struts

| Aspect | Strut-based | Plate/shell-based |
| --- | --- | --- |
| Specific stiffness at low density | Moderate (octet best) | Higher potential |
| Powder/resin evacuation | Easy (open) | Hard if closed-cell, needs vent holes |
| Anisotropy | Often strong | Often strong unless topology chosen for isotropy |
| Buckling | Strut buckling | Local plate buckling |
| Fluid transport | Open, high permeability | Closed-cell blocks flow |

---

### Triply Periodic Minimal Surface (TPMS) Unit Cells

#### Mathematical Definition

A **minimal surface** has zero mean curvature at every point:

$$H = \frac{\kappa_1 + \kappa_2}{2} = 0$$

where $\kappa_1, \kappa_2$ are the principal curvatures. Because $\kappa_1 = -\kappa_2$, the Gaussian curvature $K = \kappa_1\kappa_2 = -\kappa_1^2 \le 0$, so the surface is everywhere saddle-shaped or flat. A **triply periodic** minimal surface is an infinite, non-self-intersecting minimal surface that repeats along three independent lattice directions. It divides space into two interpenetrating, continuous labyrinths.

Schwarz P, Schwarz D (diamond) and Schoen's gyroid (G) are members of the same **Bonnet associate family**, related by an angle parameter $\theta$: D at $0^\circ$, G at approximately $38^\circ$, and P at $90^\circ$. Their ideal space-group symmetries are commonly given as $Im\bar{3}m$ (P), $Pn\bar{3}m$ (D) and $I4_132$ (G).

#### Nodal (Level-Set) Approximations

Exact TPMS require Weierstrass-type parametrizations. AM design practice instead uses trigonometric **nodal approximations**, which are implicit functions $\phi(x,y,z) = 0$ with $x = \frac{2\pi X}{L}$ (and similarly $y, z$), where $L$ is the cell size and $X, Y, Z$ are physical coordinates:

$$\text{Primitive (P):}\quad \cos x + \cos y + \cos z = c$$



$$\text{Gyroid (G):}\quad \sin x\cos y + \sin y\cos z + \sin z\cos x = c$$



$$\text{Diamond (D):}\quad \sin x\sin y\sin z + \sin x\cos y\cos z + \cos x\sin y\cos z + \cos x\cos y\sin z = c$$



$$\text{Neovius:}\quad 3(\cos x + \cos y + \cos z) + 4\cos x\cos y\cos z = c$$



$$\text{IWP:}\quad 2(\cos x\cos y + \cos y\cos z + \cos z\cos x) - (\cos 2x + \cos 2y + \cos 2z) = c$$

These functions are approximations, so only near $c = 0$ is the surface close to having zero mean curvature. For $c \ne 0$ the level sets are not minimal surfaces, but they remain smooth, periodic and manufacturable. The range of $\phi$ is approximately $[-3, 3]$ for P and $[-1.5, 1.5]$ for G.

The surface normal and mean curvature of a level set $\phi = c$ are:

$$\mathbf{n} = \frac{\nabla\phi}{|\nabla\phi|}, \qquad H = -\frac{1}{2}\nabla\cdot\left(\frac{\nabla\phi}{|\nabla\phi|}\right)$$

(sign depends on the normal convention).

#### Skeletal (Network) vs. Sheet (Matrix) TPMS

| Type | Solid region | Volume fraction control | Resulting geometry |
| --- | --- | --- | --- |
| **Skeletal / solid-network** | $\phi(x,y,z) \ge c$ (one labyrinth filled) | Isovalue $c$ | Strut-like smooth network; one continuous solid, one continuous void |
| **Sheet / matrix** | $-t_\phi \le \phi - c \le t_\phi$ (thickened surface) | Thickness parameter $t_\phi$ (and $c$) | Thin continuous shell, two congruent or non-congruent void channels |

At $c = 0$, P, D and G have a symmetry that maps $\phi \to -\phi$, so skeletal cells have a volume fraction of exactly 50% in the continuous limit, which is a useful check of any implementation.

**Constant-thickness correction.** Thickening by a level-set offset $|\phi| \le t_\phi$ produces a physical thickness that varies with the field gradient:

$$\delta \approx \frac{2t_\phi}{|\nabla\phi|}$$

A first-order constant-thickness sheet of physical thickness $t$ uses the signed-distance approximation:

$$\frac{|\phi - c|}{|\nabla\phi|} \le \frac{t}{2}$$

#### Sheet Relative Density

For thin sheets, relative density is approximately the surface area times thickness divided by cell volume:

$$\bar{\rho} \approx \frac{A_{\text{cell}}}{a^2}\cdot\frac{t}{a}$$

Commonly cited surface areas per cell for the $c = 0$ surface are approximately $2.35a^2$ (P), $3.09a^2$ (G) and $3.84a^2$ (D). The approximation degrades as $t$ becomes comparable to the surface's radius of curvature [Inference].

**Example**

Target $\bar{\rho} = 0.20$ with a sheet gyroid and $a = 5\ \text{mm}$:

$$t \approx \frac{\bar{\rho}\,a}{A/a^2} = \frac{0.20 \times 5}{3.09} \approx 0.32\ \text{mm}$$

Verify with the actual mesh volume, since the thin-sheet approximation is only first-order.

#### Mechanical and Functional Characteristics

- **Mechanics**: Studies of metallic AM TPMS (for example Al-Ketan, Rowshan and Abu Al-Rub) report that sheet-based TPMS are generally stiffer and stronger than skeletal TPMS of the same topology and relative density, and that sheet gyroid and similar cells show more stretching-dominated behavior ($n$ closer to 1) than skeletal cells ($n$ closer to 2). Results depend on material, process and density range.
- **Stress concentration**: smooth, continuous curvature avoids the sharp strut-node junctions of strut lattices, which is commonly linked to improved fatigue and failure behavior. Process-induced surface roughness and porosity often dominate in practice.
- **Isotropy**: the gyroid is among the most elastically isotropic cubic-symmetry architectures, with a Zener ratio often reported near 1 in some density ranges, whereas P and D are more anisotropic. Values vary with density [Unverified: exact ratios depend on model and density].
- **Transport**: continuous, tortuous, interconnected channels with high surface-area-to-volume ratio suit heat exchangers, catalyst supports, filters and bone scaffolds.
- **Manufacturability**: sheet and skeletal gyroid and diamond cells are largely self-supporting for L-PBF in typical orientations because there are no long flat horizontals or thin sharp overhangs. Exact limits vary with process and material.

#### Design Parameters and Variants

- **Cell size** $L$, **isovalue** $c$ and **thickness** $t$.
- **Grading**: letting $c(x,y,z)$, $t(x,y,z)$ or $L(x,y,z)$ vary produces smooth graded density and pore size. This is easier than strut grading because the implicit field stays continuous.
- **Hybridization (blending)**: $\phi = (1 - w)\phi_1 + w\phi_2$ with $w(\mathbf{x}) \in [0,1]$ morphs between different TPMS types.
- **Anisotropic scaling and conformal mapping**: stretch or map the field onto a curved design domain.
- **Boolean trimming**: intersect with the part envelope and union with solid skins or mounting features.
- **Slicer gyroid infill**: material-extrusion slicers use a gyroid-based pattern, evaluated per layer as a 2D slice of the 3D function. It reuses the same math but is not a fully 3D lattice design.

#### Implicit Modeling Workflow

TPMS are best modeled with **implicit (field-based) geometry** rather than B-rep, because the geometry is evaluated as a scalar field and meshed at the end. Commercial tools such as nTop, Autodesk Netfabb and Materialise 3-matic support this, as do scripting approaches with Python libraries. The following example uses `numpy`, `scikit-image` and `trimesh`.

**Example**

```python
import numpy as np
from skimage import measure
import trimesh

def phi_gyroid(x, y, z):
    return np.sin(x)*np.cos(y) + np.sin(y)*np.cos(z) + np.sin(z)*np.cos(x)

def phi_primitive(x, y, z):
    return np.cos(x) + np.cos(y) + np.cos(z)

def phi_diamond(x, y, z):
    return (np.sin(x)*np.sin(y)*np.sin(z) + np.sin(x)*np.cos(y)*np.cos(z)
            + np.cos(x)*np.sin(y)*np.cos(z) + np.cos(x)*np.cos(y)*np.sin(z))

FIELDS = {"gyroid": phi_gyroid, "primitive": phi_primitive, "diamond": phi_diamond}

def build_field(kind="gyroid", cell_mm=5.0, n_cells=2, vox_per_cell=48):
    n = n_cells * vox_per_cell + 1
    ax = np.linspace(0.0, n_cells * cell_mm, n)
    X, Y, Z = np.meshgrid(ax, ax, ax, indexing="ij")
    k = 2.0 * np.pi / cell_mm
    return FIELDS[kind](k*X, k*Y, k*Z), cell_mm / vox_per_cell, k

def solid_field(phi, mode, c=0.0, t=0.3):
    """Negative values are solid (convention required by the mesher below)."""
    if mode == "skeletal":
        return c - phi                   # solid where phi > c
    if mode == "sheet":
        return np.abs(phi - c) - t       # solid where |phi - c| < t (level-set thickness)
    raise ValueError(mode)

def sheet_constant_thickness(phi, d, t_mm, c=0.0):
    """First-order constant physical thickness t_mm using |phi|/|grad phi|."""
    gx, gy, gz = np.gradient(phi, d)
    gnorm = np.sqrt(gx**2 + gy**2 + gz**2)
    return np.abs(phi - c) / np.maximum(gnorm, 1e-9) - t_mm / 2.0

def to_mesh(s, spacing):
    s_pad = np.pad(s, 1, mode="constant", constant_values=1.0)   # positive = outside, caps the volume
    v, f, _, _ = measure.marching_cubes(s_pad, level=0.0, spacing=(spacing,)*3)
    v = v - spacing                                              # undo padding offset
    mesh = trimesh.Trimesh(vertices=v, faces=f, process=True)
    trimesh.repair.fix_normals(mesh)
    return mesh

phi, d, k = build_field("gyroid")
fields = {
    "skeletal c=0.0":       solid_field(phi, "skeletal", c=0.0),
    "skeletal c=0.6":       solid_field(phi, "skeletal", c=0.6),
    "sheet |phi|<=0.3":     solid_field(phi, "sheet", t=0.3),
    "sheet t=0.32 mm":      sheet_constant_thickness(phi * 1.0, d, 0.32),
}
for label, s in fields.items():
    print(f"{label:18s} voxel relative density = {(s < 0).mean():.3f}")

mesh = to_mesh(fields["sheet t=0.32 mm"], d)
print("watertight:", mesh.is_watertight)
mesh.export("gyroid_sheet.stl")
```

**Output**

The first line (skeletal $c = 0$) prints approximately `0.500` by the symmetry argument above, up to discretization. The other densities depend on the chosen isovalue and thickness, so read them from your own run. The `watertight` check should print `True` for a properly capped, adequately resolved field. Library versions and resolution can change this behavior.

Rule-of-thumb meshing guidance: use at least about 30–50 voxels per cell, and enough resolution that the thinnest wall spans several voxels. Coarse grids produce faceted surfaces and inaccurate volume estimates. Because TPMS meshes are large, apply mesh decimation or adaptive meshing before slicing [Inference: exact thresholds depend on part size and slicer].

---

### Comparison of the Three Families

| Criterion | Strut | Plate/Shell | TPMS (sheet) | TPMS (skeletal) |
| --- | --- | --- | --- | --- |
| Geometry description | Graph + beams | Panels | Implicit field | Implicit field |
| Load transfer | Axial or bending | Membrane/plate | Mixed, curvature-dependent | Bending-leaning |
| Stiffness scaling $n$ | 1 (octet) to 2 (BCC) | Near 1 | Near 1 to ~1.3 reported | Near 2 reported |
| Stress concentration | At nodes | At panel intersections | Low (smooth) | Low (smooth) |
| Powder/resin removal | Easy | Hard if closed | Good (two open channels) | Good |
| Gradation ease | Moderate (node matching) | Moderate | Easy | Easy |
| Typical uses | Lightweight structures, energy absorbers | High specific stiffness panels | Heat exchangers, implants, structural | Scaffolds, filters |

**Key Points**

- Pick the topology for the dominant load path: stretching-dominated cells for stiffness and strength, bending-dominated cells for compliance and energy absorption.
- Closed-cell plate lattices have high theoretical stiffness but require vent holes in powder and resin processes.
- TPMS cells combine smooth geometry, continuous porosity and straightforward grading, but demand implicit-modeling tools and large meshes.
- Slender-limit formulas are useful for first sizing. For $\bar{\rho}$ above about 0.2–0.3, or where node and fillet geometry matters, use measured CAD volume and FE homogenization.
- Measure as-built dimensions and calibrate. Printed strut and wall thicknesses typically deviate from CAD and the deviation varies by process, machine and orientation.

---

### Selection Guidelines

1. **Define the load case**: uniaxial, multiaxial, impact or fatigue.
2. **Choose the family**: stiffness-critical, plate or octet-type; energy-absorbing, BCC, diamond or skeletal gyroid; fluid-transport or biological, TPMS.
3. **Check the process limits**: minimum feature size, overhang angle, powder or resin evacuation path, support strategy.
4. **Size to the target relative density** with analytic formulas, then verify with CAD volume.
5. **Validate** with FE homogenization and physical coupons at the intended build orientation.

---

### Related Topics

- Relative density and effective property homogenization with periodic boundary conditions
- Functionally graded lattices (density, cell size, topology grading)
- Lattice node design, fillets and stress-concentration mitigation
- Design for additive manufacturing of lattices: overhang, minimum feature size and support-free orientation
- Mechanical metamaterials: auxetic, re-entrant and chiral unit cells
- Implicit modeling, signed distance fields and field-driven lattice design
- Lattice topology optimization and microstructure-aware design
- Powder and resin removal strategies for internal channels and closed cells
- Fatigue, buckling and failure modes of cellular structures
- Thermal and fluid performance of TPMS heat exchangers and scaffolds
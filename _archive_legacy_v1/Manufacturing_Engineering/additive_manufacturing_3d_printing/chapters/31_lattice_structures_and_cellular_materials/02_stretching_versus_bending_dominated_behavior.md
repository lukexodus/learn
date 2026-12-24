## Stretching versus Bending Dominated Behavior

### Overview

In a lattice or cellular solid, applied loads travel through the struts or walls in one of two ways:

- **Stretching-dominated**: members carry load mainly as axial tension or compression. The lattice is kinematically rigid even if every joint is a frictionless pin.
- **Bending-dominated**: the pin-jointed version of the lattice contains mechanisms (zero-energy deformation modes), so the members must bend, and the joints must resist rotation, to carry the load.

This distinction controls stiffness, strength, post-yield response, energy absorption, density scaling and sensitivity to additive manufacturing (AM) dimensional errors.

| Property | Stretching-dominated | Bending-dominated |
| --- | --- | --- |
| Dominant member load | Axial force | Bending moment |
| Pin-jointed lattice | Rigid (no mechanisms) | Contains mechanisms |
| Stiffness scaling, 3D | $E^*/E_s \propto \bar{\rho}$ | $E^*/E_s \propto \bar{\rho}^2$ |
| Stiffness scaling, 2D | $E^*/E_s \propto \bar{\rho}$ | $E^*/E_s \propto \bar{\rho}^3$ |
| Stiffness and strength at low density | High | Low |
| Typical post-peak response | Sharp softening, collapse | Long stress plateau, then densification |
| Typical use | Lightweight stiff structures | Energy absorbers, compliant structures |
| Example cells | Octet, FCC-type, triangular, kagome | BCC, diamond, Kelvin, honeycomb (in-plane) |

Here $\bar{\rho} = \rho^*/\rho_s$ is the relative density, the lattice effective density divided by the parent solid density. $E^*$ is the effective Young's modulus of the lattice and $E_s$ is the Young's modulus of the parent solid.

```mermaid
flowchart TD
    A["Candidate unit cell"] --> B["Count nodes j, struts b, connectivity Z"]
    B --> C{"Maxwell count satisfied? (3D: Z at least 6)"}
    C -- "No" --> D["Mechanisms certain: bending-dominated"]
    C -- "Yes" --> E["Check for hidden mechanisms: affine stiffness null space or beam FE modal analysis"]
    E --> F{"Zero-energy macroscopic strain modes?"}
    F -- "Yes" --> G["Bending-dominated for those load cases"]
    F -- "No" --> H["Stretching-dominated"]
    D --> I["Stiffness ~ rho^2 (3D) or rho^3 (2D)"]
    G --> I
    H --> J["Stiffness ~ rho"]
    I --> K["Plateau response, energy absorption"]
    J --> L["High stiffness and strength, buckling and softening risk"]
    K --> M["Validate by homogenization FE and coupon tests"]
    L --> M
```

**Key Points**

- Behavior is a property of the topology together with the load case. The same lattice can be stretching-dominated under one loading and bending-dominated under another.
- Slender-limit exponents ($n = 1$ versus $n = 2$) describe low relative density. At high density, joint volume and bending contributions blur the distinction.
- All scaling laws below are idealized. Real AM specimens deviate because of process-induced geometry errors, and behavior varies by material, machine, build orientation and test conditions.

---

### Physical Basis

#### Axial versus Flexural Stiffness of a Strut

Consider a strut of length $l$ with square cross-section of side $t$, so $A = t^2$ and $I = t^4/12$. The axial stiffness and the transverse stiffness (relative lateral displacement of the ends, rotation constrained) are:

$$k_{\text{axial}} = \frac{E_s A}{l} = \frac{E_s t^2}{l}, \qquad k_{\text{bend}} = \frac{12 E_s I}{l^3} = \frac{E_s t^4}{l^3}$$

Their ratio is:

$$\frac{k_{\text{bend}}}{k_{\text{axial}}} = \left(\frac{t}{l}\right)^2$$

For slender struts this ratio is much less than 1. A lattice that forces struts to bend is therefore far more compliant than one in which they stretch.

#### From Strut Stiffness to Lattice Modulus

For a 3D cell of edge of order $l$, the slender-limit relative density scales as $\bar{\rho} \approx c\,(t/l)^2$, where $c$ is a topology constant (for example $c = 3$ for a simple cubic cell with square struts of side $t$ and edge $l$). The effective modulus is the strut stiffness divided by a length of order $l$:

$$\frac{E^*}{E_s} \sim \left(\frac{t}{l}\right)^2 \propto \bar{\rho} \quad \text{(stretching)}, \qquad \frac{E^*}{E_s} \sim \left(\frac{t}{l}\right)^4 \propto \bar{\rho}^2 \quad \text{(bending)}$$

In 2D (struts of thickness $t$ and unit out-of-plane depth), $\bar{\rho} \propto t/l$. Stretching still gives $E^*/E_s \propto \bar{\rho}$, but bending gives $E^*/E_s \propto (t/l)^3 \propto \bar{\rho}^3$.

#### Mechanisms Illustrated

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 310" width="640" height="310" font-family="sans-serif" font-size="12">
<title>Mechanism versus braced frame (svg_diagram)</title>
<rect x="0" y="0" width="640" height="310" fill="white" />
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Mechanism versus Braced Frame (svg_diagram)</text>
<line x1="40" y1="210" x2="180" y2="210" stroke="#555555" stroke-width="3" />
<polygon points="60,110 160,110 160,210 60,210" fill="none" stroke="#1f77b4" stroke-width="3" />
<polygon points="100,110 200,110 160,210 60,210" fill="none" stroke="#d62728" stroke-width="2" stroke-dasharray="6,4" />
<line x1="55" y1="92" x2="105" y2="92" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<circle cx="60" cy="110" r="4" fill="#333333" />
<circle cx="160" cy="110" r="4" fill="#333333" />
<circle cx="160" cy="210" r="4" fill="#333333" />
<circle cx="60" cy="210" r="4" fill="#333333" />
<text x="110" y="238" text-anchor="middle" font-weight="bold">Square pin-jointed frame</text>
<text x="110" y="256" text-anchor="middle">b = 4, j = 4: M = 4 - 8 + 3 = -1</text>
<text x="110" y="274" text-anchor="middle">Shears into a rhombus (dashed)</text>
<text x="110" y="292" text-anchor="middle" fill="#d62728">Mechanism: bending-dominated</text>
<line x1="380" y1="210" x2="520" y2="210" stroke="#555555" stroke-width="3" />
<polygon points="400,110 500,110 500,210 400,210" fill="none" stroke="#1f77b4" stroke-width="3" />
<line x1="400" y1="210" x2="500" y2="110" stroke="#2ca02c" stroke-width="3" />
<line x1="395" y1="92" x2="445" y2="92" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<circle cx="400" cy="110" r="4" fill="#333333" />
<circle cx="500" cy="110" r="4" fill="#333333" />
<circle cx="500" cy="210" r="4" fill="#333333" />
<circle cx="400" cy="210" r="4" fill="#333333" />
<text x="450" y="238" text-anchor="middle" font-weight="bold">Braced pin-jointed frame</text>
<text x="450" y="256" text-anchor="middle">b = 5, j = 4: M = 5 - 8 + 3 = 0</text>
<text x="450" y="274" text-anchor="middle">Diagonal carries axial tension</text>
<text x="450" y="292" text-anchor="middle" fill="#2ca02c">Rigid: stretching-dominated</text>
</svg>

---

### Maxwell–Calladine Rigidity Criterion

#### Finite Frames

For a pin-jointed frame with $b$ bars and $j$ joints, the Maxwell–Calladine relation counts states of self-stress $s$ and mechanisms $m$:

$$M = b - 3j + 6 = s - m \quad \text{(3D)}, \qquad M = b - 2j + 3 = s - m \quad \text{(2D)}$$

- $M < 0$ guarantees at least $|M|$ mechanisms.
- $M \ge 0$ is **necessary but not sufficient** for rigidity, because states of self-stress can numerically mask mechanisms.

#### Periodic Lattices

For a large periodic lattice, the boundary and rigid-body terms become negligible per node. With nodal connectivity $Z$ (bars meeting at a node), $b = Zj/2$, so the count per node becomes:

$$\frac{M}{j} \to \frac{Z}{2} - 3 \;\;\Rightarrow\;\; Z \ge 6 \;\text{(3D)}, \qquad \frac{M}{j} \to \frac{Z}{2} - 2 \;\;\Rightarrow\;\; Z \ge 4 \;\text{(2D)}$$

The exact constant offset for a single periodic cell depends on how macroscopic strain degrees of freedom are counted, and conventions vary [Unverified: constant term is convention-dependent]. The large-lattice limits above are the standard practical rule.

Three consequences matter in practice:

- $Z \ge 6$ (3D) or $Z \ge 4$ (2D) is a **necessary** condition for stretching-dominated behavior. Lattices that satisfy it only marginally are "isostatic" (for example kagome in 2D).
- It is **not sufficient**. The simple cubic lattice has $Z = 6$ and $b - 3j = 0$ per cell, yet it has three shear mechanisms. BCC has $Z = 8$ and $b - 3j = 2$ per cell, yet it also has macroscopic mechanisms, hidden by states of self-stress.
- Fully triangulated, close-packed topologies such as the octet truss ($Z = 12$) are rigid under all loading. A rule of thumb for 3D fully stretching-dominated cells is $Z = 12$ [Inference: conservative heuristic, not a theorem, since isostatic 3D trusses with $Z = 6$ exist for some load cases].

#### Classification of Common Cells

| Cell | Dim. | $Z$ | Behavior (pin-jointed limit) |
| --- | --- | --- | --- |
| Honeycomb | 2D | 3 | Bending-dominated in-plane for uniaxial and shear loading |
| Square grid | 2D | 4 | Stretching along the axes, shear mechanism |
| Triangular | 2D | 6 | Stretching-dominated, isotropic in-plane |
| Kagome | 2D | 4 | Isostatic, stretching-dominated under any macroscopic stress |
| Simple cubic (SC) | 3D | 6 | Stretching along axes, three shear mechanisms |
| Diamond | 3D | 4 | Bending-dominated (non-affine node motion) |
| Kelvin (truncated octahedron) | 3D | 4 | Bending-dominated |
| BCC | 3D | 8 | Bending-dominated for uniaxial loading along cube axes |
| Octet (FCC bonds) | 3D | 12 | Stretching-dominated for all loadings |

---

### Scaling Laws

#### Gibson–Ashby Relations

Properties of cellular solids follow power laws in relative density:

$$\frac{E^*}{E_s} = C\,\bar{\rho}^{\,n}$$

where the prefactor $C$ and exponent $n$ depend on topology, loading direction and density range.

| Property | Stretching-dominated | Bending-dominated (3D open-cell) | Bending-dominated (2D) |
| --- | --- | --- | --- |
| Young's modulus $E^*/E_s$ | $\propto \bar{\rho}$ | $\propto \bar{\rho}^2$ | $\propto \bar{\rho}^3$ |
| Yield or plastic collapse $\sigma^*/\sigma_{ys}$ | $\propto \bar{\rho}$ | $\propto \bar{\rho}^{3/2}$ | $\propto \bar{\rho}^2$ |
| Elastic strut buckling $\sigma_{el}^*/E_s$ | $\propto \bar{\rho}^2$ | $\propto \bar{\rho}^2$ | $\propto \bar{\rho}^3$ |

The $3/2$ exponent for 3D plastic collapse arises from plastic hinge formation. The fully plastic moment of a strut scales as $\sigma_{ys}t^3$, so the collapse stress scales as $\sigma_{ys}(t/l)^3 \propto \bar{\rho}^{3/2}$.

#### Buckling Limits Stretching-Dominated Strength

Axially loaded struts can buckle before they yield. Euler buckling of a strut gives a lattice stress scaling as $\bar{\rho}^2$, whereas strut yield scales as $\bar{\rho}$. Elastic buckling therefore becomes the controlling failure mode below a transition density of order $\sigma_{ys}/(c\,E_s)$, where $c$ is a topology-dependent constant [Inference: order-of-magnitude estimate]. Very slender stretching-dominated lattices can lose their strength advantage to buckling.

#### Hydrostatic Loading Is an Exception

Under uniform dilatation, every strut is stretched equally and no mechanisms are excited, provided symmetry keeps node motion affine. For any such lattice, the bulk modulus (pin-jointed limit) is:

$$K = \frac{\bar{\rho}E_s}{d^2}$$

with $d = 3$ for 3D and $d = 2$ for 2D. Therefore bending-dominated cells such as BCC and the 2D honeycomb are still stretching-dominated in their bulk response, with $K \propto \bar{\rho}$ [Inference: holds where symmetry enforces affine hydrostatic deformation]. Classification must always be tied to the load case.

#### Local Exponent at Finite Density

Real lattices combine both mechanisms. A common empirical form is:

$$\frac{E^*}{E_s} \approx a\bar{\rho} + b\bar{\rho}^2$$

with local exponent:

$$n_{\text{eff}} = \frac{d\ln E^*}{d\ln\bar{\rho}} = \frac{a\bar{\rho} + 2b\bar{\rho}^2}{a\bar{\rho} + b\bar{\rho}^2}$$

**Example**

For an illustrative rigid-jointed octet-type lattice, take $a = 1/9$ (the pin-jointed axial coefficient derived below) and an assumed bending coefficient $b = 0.5$ [Inference: illustrative value, not measured]:

| $\bar{\rho}$ | $a\bar{\rho}$ | $b\bar{\rho}^2$ | $n_{\text{eff}}$ |
| --- | --- | --- | --- |
| 0.02 | 0.00222 | 0.00020 | 1.08 |
| 0.10 | 0.01111 | 0.00500 | 1.31 |
| 0.30 | 0.03333 | 0.04500 | 1.57 |

As density rises, the apparent exponent drifts from 1 toward 2. This is why experimental exponents fitted over a density range often lie between 1 and 2 [Unverified: reported values vary between studies and processes].

---

### Affine Stiffness Model for Pin-Jointed Trusses

For a pin-jointed truss in which all nodes move affinely with the macroscopic strain, the stiffness tensor is a length-weighted sum over strut directions:

$$C_{ijkl} = \bar{\rho}\,E_s \sum_{m}\phi_m\, n_i^m n_j^m n_k^m n_l^m, \qquad \sum_m \phi_m = 1$$

where $\mathbf{n}^m$ is the unit vector of strut direction $m$ and $\phi_m$ is the share of total strut volume in that direction (total length per direction when cross-sections are equal). Two properties follow:

- The tensor satisfies the Cauchy relation $C_{12} = C_{44}$ (cubic notation).
- Affine deformation is exact only if no node can relax non-affinely. This holds when every node sits at a center of inversion symmetry (SC, BCC, octet). For diamond and Kelvin cells the affine result is an **upper bound**, since relaxation lowers stiffness.

For cubic cells with directions equally weighted by $\phi_m$, the results (in units of $\bar{\rho}E_s$) are:

| Cell | Strut directions | $C_{11}$ | $C_{12}$ | $C_{44}$ | $E_{[100]}$ | Zener $A$ |
| --- | --- | --- | --- | --- | --- | --- |
| SC | $\langle 100\rangle$, 3 dir. | $1/3$ | $0$ | $0$ | $1/3$ | $0$ |
| BCC | $\langle 111\rangle$, 4 dir. | $1/9$ | $1/9$ | $1/9$ | $0$ | $\infty$ |
| Octet | $\langle 110\rangle$, 6 dir. | $1/6$ | $1/12$ | $1/12$ | $1/9$ | $2$ |
| Isotropic strut distribution | uniform on sphere | $1/5$ | $1/15$ | $1/15$ | $1/6$ | $1$ |

with $E_{[100]} = C_{11} - 2C_{12}^2/(C_{11}+C_{12})$ and $A = 2C_{44}/(C_{11}-C_{12})$.

Derived quantities for the pin-jointed octet truss follow from $C_{11}$, $C_{12}$, $C_{44}$:

- $E_{[100]} = \bar{\rho}E_s/9$, $G = C_{44} = \bar{\rho}E_s/12$, bulk modulus $K = \bar{\rho}E_s/9$, Poisson's ratio $\nu_{[100]} = C_{12}/(C_{11}+C_{12}) = 1/3$.
- Directional modulus from the compliance tensor: $E_{[100]} = \bar{\rho}E_s/9$, $E_{[110]} = \bar{\rho}E_s/6$, $E_{[111]} = \bar{\rho}E_s/5$. The octet is therefore stiffest along $\langle 111\rangle$ and softest along the cube axes.
- The isotropic-distribution limit gives $E = \bar{\rho}E_s/6$ and $\nu = 1/4$, a standard upper reference for isotropic stretching-dominated trusses.

The BCC row shows the signature of bending dominance. With $C_{11} = C_{12}$, the uniaxial modulus along a cube axis and the tetragonal shear stiffness $C_{11} - C_{12}$ both vanish, so these deformations can only be resisted by strut bending.

**Example**

The following code builds the affine stiffness matrix in Voigt notation from strut directions and counts zero-energy macroscopic strain modes. A zero eigenvalue marks a mechanism that only bending can resist.

```python
import numpy as np

VOIGT = [(0, 0), (1, 1), (2, 2), (1, 2), (0, 2), (0, 1)]

def affine_stiffness(directions, lengths, rho_bar, E_s=1.0):
    n = np.asarray(directions, dtype=float)
    n = n / np.linalg.norm(n, axis=1, keepdims=True)
    phi = np.asarray(lengths, dtype=float)
    phi = phi / phi.sum()          # share of strut volume per direction
    C = np.zeros((6, 6))
    for I, (i, j) in enumerate(VOIGT):
        for J, (k, l) in enumerate(VOIGT):
            C[I, J] = rho_bar * E_s * np.sum(phi * n[:, i] * n[:, j] * n[:, k] * n[:, l])
    return C

def report(name, C, tol=1e-9):
    ev = np.linalg.eigvalsh(C)
    zero_modes = int(np.sum(ev < tol))
    C11, C12, C44 = C[0, 0], C[0, 1], C[3, 3]
    E100 = C11 - 2 * C12**2 / (C11 + C12)
    A = 2 * C44 / (C11 - C12) if abs(C11 - C12) > tol else float("inf")
    print(f"{name:6s} C11={C11:.4f} C12={C12:.4f} C44={C44:.4f} "
          f"E100={E100:.4f} A={A:.2f} zero-energy modes={zero_modes}")
    print("       eigenvalues:", np.round(ev, 4) + 0.0)

rho = 0.1
cells = {
    "SC":    ([[1,0,0],[0,1,0],[0,0,1]], [1,1,1]),
    "BCC":   ([[1,1,1],[1,1,-1],[1,-1,1],[-1,1,1]], [1,1,1,1]),
    "Octet": ([[1,1,0],[1,-1,0],[1,0,1],[1,0,-1],[0,1,1],[0,1,-1]], [1]*6),
}
for name, (dirs, lens) in cells.items():
    report(name, affine_stiffness(dirs, lens, rho))
```

**Output**

Approximate values (units of $E_s$, $\bar{\rho} = 0.1$). Last-digit formatting may vary with the NumPy version:



```
SC     C11=0.0333 C12=0.0000 C44=0.0000 E100=0.0333 A=0.00 zero-energy modes=3
       eigenvalues: [0.     0.     0.     0.0333 0.0333 0.0333]
BCC    C11=0.0111 C12=0.0111 C44=0.0111 E100=0.0000 A=inf zero-energy modes=2
       eigenvalues: [0.     0.     0.0111 0.0111 0.0111 0.0333]
Octet  C11=0.0167 C12=0.0083 C44=0.0083 E100=0.0111 A=2.00 zero-energy modes=0
       eigenvalues: [0.0083 0.0083 0.0083 0.0083 0.0083 0.0333]
```

Only the zero-eigenvalue count is interpreted here. The null-space dimension does not depend on whether engineering or tensorial shear components are used. SC has three shear mechanisms, BCC has two tetragonal-type modes, and the octet has none. The affine model can only overestimate stiffness, so zero modes it reports are real, while a lattice with internal node freedom may have additional mechanisms it cannot detect.

---

### Strength, Failure and Energy Absorption

#### Stress–Strain Response

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 360" width="620" height="360" font-family="sans-serif" font-size="12">
<title>Compressive response of the two behaviors (svg_diagram)</title>
<rect x="0" y="0" width="620" height="360" fill="white" />
<text x="310" y="22" text-anchor="middle" font-size="14" font-weight="bold">Schematic Compressive Response (svg_diagram)</text>
<line x1="70" y1="300" x2="580" y2="300" stroke="black" stroke-width="1.5" />
<line x1="70" y1="300" x2="70" y2="45" stroke="black" stroke-width="1.5" />
<text x="325" y="335" text-anchor="middle">Compressive strain</text>
<text x="25" y="175" transform="rotate(-90 25,175)" text-anchor="middle">Compressive stress</text>
<path d="M70,300 L125,90 Q138,78 152,110 L185,225 Q230,240 330,232 Q440,225 500,80" fill="none" stroke="#d62728" stroke-width="2.5" />
<path d="M70,300 L105,225 Q112,200 130,198 L400,192 Q470,185 510,70" fill="none" stroke="#1f77b4" stroke-width="2.5" />
<line x1="505" y1="300" x2="505" y2="75" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="505" y="316" text-anchor="middle">densification strain</text>
<text x="165" y="68" fill="#d62728" font-weight="bold">Stretching-dominated</text>
<text x="165" y="84" fill="#d62728">high peak, sharp softening</text>
<text x="215" y="178" fill="#1f77b4" font-weight="bold">Bending-dominated: long plateau</text>
<text x="310" y="270" text-anchor="middle" font-style="italic">Schematic only, not measured data</text>
</svg>

- **Stretching-dominated**: high initial stiffness and a high peak stress, followed by abrupt softening when struts buckle or fracture, often through a localized collapse band. After the drop, the crush stress can be lower than that of a bending-dominated lattice of equal density.
- **Bending-dominated**: lower peak stress, but a long plateau as struts bend and plastic hinges form layer by layer, ending at densification when struts contact.

Real curves depend on material ductility, process-induced defects and build orientation, so these shapes are tendencies and not guarantees [Unverified: collapse mode varies by material and process].

#### Energy Absorption

Energy absorbed per unit volume up to densification is:

$$W = \int_0^{\varepsilon_D}\sigma\,d\varepsilon \approx \sigma_{pl}^{*}\,\varepsilon_D, \qquad \varepsilon_D \approx 1 - 1.4\,\bar{\rho}$$

The densification-strain approximation is the Gibson–Ashby foam estimate and is approximate for strut lattices [Inference]. Bending-dominated cells are generally preferred for energy absorption because their plateau stress is flat and predictable. Stretching-dominated cells are preferred where stiffness or load-bearing capacity is the objective.

#### Other Consequences

- **Fatigue and local stress**: in bending-dominated lattices, flexure concentrates stress at nodes and strut-node junctions, so fatigue cracks commonly initiate there. Stretching-dominated lattices distribute load more uniformly, but their peak local stresses at nodes still depend on joint geometry.
- **Poisson's ratio**: pin-jointed stretching-dominated cells tend to have fixed Poisson's ratios set by geometry (for example $\nu = 1/3$ for the triangular lattice). Bending-dominated cells allow wider tuning, including negative values with re-entrant geometry.
- **Anisotropy**: stretching-dominated cells can be strongly anisotropic (the octet has $A = 2$), so orientation relative to the load matters.

---

### Additive Manufacturing Implications

#### Sensitivity to Strut Diameter Error

Because stiffness scales with a higher power of strut size in bending-dominated cells, dimensional errors affect them more. Since $\bar{\rho} \propto d^2$ for a fixed topology and cell size:

- Stretching-dominated: $E^* \propto d^2$.
- Bending-dominated (3D): $E^* \propto d^4$.

**Example**

If as-built struts are 10% thicker than the CAD model (for example from partially fused powder in laser powder bed fusion):

$$\frac{E^*_{\text{built}}}{E^*_{\text{CAD}}} = 1.1^2 = 1.21 \;\;\text{(stretching)}, \qquad 1.1^4 \approx 1.46 \;\;\text{(bending)}$$

A 10% diameter error shifts a stretching-dominated stiffness prediction by about 21% and a bending-dominated one by about 46%. Effective strut diameters are usually calibrated from measured specimens, and the deviation varies with machine, material and build orientation.

#### Stiffness Advantage and Density

Combining the scaling laws, the stiffness ratio of a stretching cell (with $E^*/E_s = \bar{\rho}/9$, as for the octet along the cube axes) to a bending cell with prefactor $C$ is:

$$\frac{E_{\text{stretch}}}{E_{\text{bend}}} = \frac{1}{9\,C\,\bar{\rho}}$$

For $C = 1$, this ratio is about 11 at $\bar{\rho} = 0.01$ and about 1.1 at $\bar{\rho} = 0.1$ [Inference: $C$ for a specific cell must come from beam FE or tests, and is often well below 1]. The advantage of stretching-dominated topology is largest at low density and shrinks as density increases.

#### Practical Notes

- **Joint rigidity**: AM struts are monolithic with rigid joints, so even pin-jointed "mechanisms" carry some load through joint bending. Mechanism-containing cells are therefore not zero-stiffness, only far more compliant. Node fillets raise this bending contribution.
- **Overhangs**: BCC struts inclined about $35^\circ$ from the horizontal are shallow for unsupported printing in powder bed processes, which can bias the practical choice between topologies.
- **Slenderness limit**: Euler–Bernoulli beam models are adequate for slender struts. Timoshenko beams or solid-element FE are more reliable when the strut radius-to-length ratio exceeds about 0.1 [Inference: rule of thumb].
- **Testing**: compression testing of porous and cellular metals follows ISO 13314. Fitting the exponent $n$ requires at least three or four relative density levels, plotted on log–log axes.
- **Simulation**: periodic-boundary homogenization on a single unit cell gives $C^{\text{eff}}$ and reveals zero-energy modes directly. Always check whether FE predictions are calibrated against as-built geometry.

---

### Design Strategies

1. **Select by function**: stiff and strong parts favor stretching-dominated cells (octet-type). Impact absorption favors bending-dominated cells (BCC, diamond, Kelvin).
2. **Hybridize**: adding axial struts to a bending-dominated cell (for example vertical struts in BCC to form BCCZ) raises stiffness along the reinforced axis and can shorten the plateau.
3. **Grade**: varying strut diameter or cell size across a part can combine a stiff stretching region with a compliant energy-absorbing region.
4. **Orient**: align the stiffest direction of an anisotropic cell with the dominant load path.
5. **Check the failure mode**: confirm whether strut yield, elastic buckling or plastic hinging governs at the target density, using the scaling table above.
6. **Verify**: use periodic homogenization FE, then physical coupons at the intended build orientation, since behavior varies by process and material.

**Conclusion**

Stretching-dominated lattices carry load as axial force and have stiffness and strength that scale linearly with relative density. Bending-dominated lattices contain mechanisms, so their stiffness and strength fall off faster ($\bar{\rho}^2$ or $\bar{\rho}^{3/2}$ in 3D), but they gain a long collapse plateau useful for energy absorption. Connectivity counts ($Z$, Maxwell–Calladine) provide a necessary screening test, and affine stiffness eigen-analysis or beam FE gives a definitive check for mechanisms. The classification depends on the load case, and in real AM lattices it blends together at higher density, so exponents and prefactors should be measured on as-built specimens.

---

### Related Topics

- Maxwell–Calladine counting, states of self-stress and isostatic lattices (kagome, pyrochlore)
- Numerical homogenization with periodic boundary conditions
- Gibson–Ashby models for open-cell and closed-cell foams
- Euler and local buckling of lattice struts
- Hybrid and graded lattices (BCCZ, FCCZ, density grading)
- Energy absorption metrics and crashworthiness of lattice structures
- Auxetic and re-entrant mechanical metamaterials
- Plate and shell lattices approaching Hashin–Shtrikman bounds
- Calibrating as-built strut diameter in powder bed fusion lattices
- Fatigue and node stress concentration in lattice structures
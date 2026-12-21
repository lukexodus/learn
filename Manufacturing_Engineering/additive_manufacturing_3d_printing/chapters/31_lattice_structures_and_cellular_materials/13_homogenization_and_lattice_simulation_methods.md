## Homogenization and Lattice Simulation Methods


### Overview

A lattice part can contain thousands to millions of struts or sheet segments. Meshing every feature with solid finite elements is possible but expensive. It is also unnecessary for most design iterations, because many lattice regions behave like a continuum with effective properties. **Homogenization** replaces the repeating microstructure with an equivalent homogeneous material whose effective stiffness (and other properties) is computed from one unit cell. **Lattice simulation methods** are the model types and solver strategies that predict how lattice parts behave at different fidelity levels.

The methods fall into five groups:

1. **Analytical models:** Maxwell rigidity counting and Gibson–Ashby scaling give first estimates.
2. **Unit-cell homogenization:** a periodic finite element (FE) or beam model of one cell gives the full effective stiffness tensor.
3. **Beam-element lattice models:** whole lattice parts are modeled as networks of beams.
4. **Continuum (solid-element or voxel) models:** fully resolved geometry, either designed or CT-measured.
5. **Concurrent multiscale methods:** macro and micro models are coupled (FE², de-homogenization, surrogates).

**Key Points**

- Homogenization is valid only when the cell size is small compared with the length scale over which loads, geometry, or grading change (scale separation). Small parts with few cells violate this.
- For a perfectly periodic lattice, one unit cell with periodic boundary conditions gives the exact effective elastic tensor of the underlying model. Larger domains matter for finite-size effects, instabilities, and non-periodic (stochastic or graded) structures.
- The result is only as good as the geometry that goes in. As-built strut diameters, node shapes, surface roughness, and defects often shift stiffness and strength by amounts larger than the discretization error.
- Pin-jointed (truss) idealizations fail for bending-dominated lattices. Beam models need Timoshenko shear terms and a node treatment when struts are stubby.
- Homogenization predicts stiffness well. Strength, fatigue, and buckling depend on local fields and need local (strut-scale) recovery or fully resolved models.
- Numerical values and guidelines in this reference are starting points. They depend on topology, material, process, software, and mesh, and they must be validated.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Unit cell | The smallest repeating geometric element (the periodic cell) of a lattice |
| RVE | Representative volume element, a volume large enough to give the same effective property as the bulk material |
| Scale separation | The condition that the micro length scale $\ell$ is much smaller than the macro length scale $L$, so $\varepsilon_s=\ell/L\ll1$ |
| Effective (homogenized) property | The property of the equivalent homogeneous continuum, for example the effective stiffness tensor $\mathbf{C}^{H}$ |
| Apparent property | A property measured on a finite sample, which depends on size and boundary conditions |
| Periodic boundary conditions (PBC) | Constraints that make opposite faces of the cell deform compatibly so that cells tile space without gaps or overlaps |
| Fluctuation field | The displacement part $\tilde{\mathbf{u}}$ left after subtracting the affine macroscopic strain field |
| Voigt notation | Engineering-style storage of stress and strain tensors as 6-vectors in the order $xx,yy,zz,yz,xz,xy$, with engineering shear strain $\gamma=2\varepsilon$ |
| Stretch- / bending-dominated | Lattice deformation that is carried mainly by strut axial forces / by strut bending |
| Schur complement | The condensed matrix $\mathbf{K}_{\varepsilon\varepsilon}-\mathbf{K}_{\varepsilon q}\mathbf{K}_{qq}^{+}\mathbf{K}_{q\varepsilon}$ obtained by eliminating internal degrees of freedom |
| Zener ratio | A cubic-symmetry anisotropy measure, $A=2C_{44}/(C_{11}-C_{12})$, equal to 1 for isotropy |
| FE² | A nested multiscale scheme where each macro integration point solves a micro-scale FE problem |
| De-homogenization | Reconstruction of an explicit lattice from a macro-scale density and orientation field |

**Gibson–Ashby refresher.** For an open-cell cellular solid, effective modulus scales with relative density $\rho_r$ (solid volume fraction) as $E^{*}/E_s=C_1\rho_r^{\,n}$, where $E_s$ is the parent material modulus, $n\approx1$ for stretch-dominated cells, and $n\approx2$ for bending-dominated cells. This scaling serves as a check on homogenization results below.

---

### Simulation Fidelity Hierarchy

| Level | Model | Typical degrees of freedom | Captures | Misses or risks | Typical use |
| --- | --- | --- | --- | --- | --- |
| 0 | Analytical scaling (Gibson–Ashby, Maxwell counting) | None | Trends, order of magnitude | Anisotropy, node effects, defects | Concept screening |
| 1 | Unit-cell homogenization with beam elements | Hundreds to thousands per cell | Full stiffness tensor, anisotropy | Node and surface effects if struts are stubby | Property libraries, macro-model inputs |
| 2 | Unit-cell homogenization with solid elements | $10^4$ to $10^6$ per cell | Node geometry, TPMS, stubby struts | Higher cost per cell | Accurate libraries, TPMS, calibration |
| 3 | Full-lattice beam model | $10^5$ to $10^7$ | Real boundary conditions, graded and conformal lattices, strut-level loads | Beam assumptions, node stiffening | Part-level stiffness, strut load recovery, buckling checks |
| 4 | Full-lattice solid or voxel model | $10^7$ to $10^9$ | Local stresses, contact, plasticity | Cost, mesh dependence | Detailed verification of critical regions |
| 5 | Homogenized macro model (continuum with effective properties) | $10^4$ to $10^6$ | Part-scale response | Scale separation, local strength | Design iteration, topology optimization |
| 6 | Concurrent multiscale (FE², surrogates) | Nested | Nonlinear, history-dependent effects | Cost, implementation complexity | Nonlinear lattice parts |
| 7 | Image-based as-built model (micro-CT) | $10^7$ to $10^9$ | Actual geometry, defects, roughness | Resolution, segmentation uncertainty | Validation and calibration |

The degree-of-freedom ranges are order-of-magnitude values that vary with mesh, element type, and part size.

```mermaid
flowchart TD
    A["Define question: stiffness, strength, buckling, crush, flow"] --> B{"Many cells with slowly varying properties?"}
    B -- "Yes" --> C{"Need local strut or node stresses?"}
    B -- "No: few cells or strong gradients" --> G["Full-lattice beam or solid model"]
    C -- "No" --> D["Homogenize unit cell, run macro continuum model"]
    C -- "Yes" --> E["Homogenized macro model, then recover strut loads or de-homogenize"]
    D --> F{"Struts stubby or TPMS or sheet-based?"}
    E --> F
    F -- "Yes" --> H["Solid-element or voxel unit cell"]
    F -- "No" --> I["Beam-element unit cell with Timoshenko terms"]
    G --> J{"Slender struts, moderate size?"}
    J -- "Yes" --> K["Beam model of full lattice"]
    J -- "No" --> L["Solid or voxel model, submodeling for critical regions"]
    H --> M["Validate against coupon tests and micro-CT"]
    I --> M
    K --> M
    L --> M
```

---

### Scale Separation and the Representative Volume Element

#### Scale Separation

Homogenization assumes the cell size $\ell$ is small relative to the macroscopic length $L$ over which loading or geometry varies:

$$\varepsilon_s=\frac{\ell}{L}\ll1$$

Practical consequences:

- A part with only two or three cells across its thickness behaves as a structure, not a continuum. Homogenized models can be wrong by large margins in bending, because the cells near the surface are not surrounded by neighbors.
- Near load-introduction points, supports, and free surfaces, the macro strain field varies over a distance comparable to one cell, so effective-property models are least accurate there.
- In graded lattices, the relative-density gradient should be small over one cell, $\lvert\nabla\rho_r\rvert\,\ell/\rho_r\ll1$ (a heuristic). Abrupt transitions need a resolved model.
- A commonly cited guideline for finite specimens is that apparent stiffness approaches the bulk value after something like 5 to 10 cells per direction, with more required for shear and for lower-connectivity topologies [Inference: depends on cell type, property, and boundary conditions].

#### Hill–Mandel Macro-Homogeneity

The energy at both scales must be consistent. The condition

$$\langle\boldsymbol{\sigma}:\boldsymbol{\varepsilon}\rangle=\langle\boldsymbol{\sigma}\rangle:\langle\boldsymbol{\varepsilon}\rangle$$

states that the volume average of the microscopic stress power equals the product of the averages, where $\langle\cdot\rangle=\frac{1}{V}\int_V(\cdot)\,dV$. It is satisfied by periodic boundary conditions, uniform kinematic boundary conditions, and uniform static (traction) boundary conditions.

#### Boundary Conditions on a Finite RVE

| Boundary condition | Prescribed | Effective stiffness estimate | Convergence with RVE size |
| --- | --- | --- | --- |
| Kinematic uniform (KUBC, "affine displacement") | $\mathbf{u}=\bar{\boldsymbol{\varepsilon}}\mathbf{x}$ on the boundary | Upper bound on the apparent stiffness | Slow, with over-stiff boundary layer |
| Static uniform (SUBC, "uniform traction") | $\mathbf{t}=\bar{\boldsymbol{\sigma}}\mathbf{n}$ on the boundary | Lower bound | Slow, with over-soft boundary layer |
| Periodic (PBC) | $\mathbf{u}=\bar{\boldsymbol{\varepsilon}}\mathbf{x}+\tilde{\mathbf{u}}$, with $\tilde{\mathbf{u}}$ periodic and tractions anti-periodic | Lies between the bounds | Fastest, and exact for a one-cell periodic problem |

The ordering of apparent stiffness, SUBC $\le$ periodic $\le$ KUBC in the energy sense, is a standard result (Hill; Huet). The gap between the bounds shrinks as the RVE grows and is a practical indicator of whether the size is adequate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<rect width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Two-Scale Homogenization Concept (svg_diagram)</text>
<rect x="30" y="80" width="200" height="140" fill="url(#hgA)" stroke="#333333" stroke-width="2" />
<rect x="300" y="95" width="132" height="110" fill="url(#hgB)" stroke="#333333" stroke-width="2" />
<rect x="540" y="80" width="190" height="140" fill="#b9c3cf" stroke="#333333" stroke-width="2" />
<text x="130" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Lattice part</text>
<text x="130" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">many cells, ℓ small vs L</text>
<text x="366" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Periodic unit cell / RVE</text>
<text x="366" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">periodic BCs, 6 unit strains</text>
<text x="635" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Equivalent continuum</text>
<text x="635" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">effective tensor C_eff (6x6)</text>
<text x="635" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="22" fill="#222222">C_eff</text>
<line x1="235" y1="130" x2="295" y2="130" stroke="#b03a2e" stroke-width="3" marker-end="url(#ahR)" />
<text x="265" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b03a2e">strain</text>
<line x1="437" y1="170" x2="535" y2="170" stroke="#1f5fa8" stroke-width="3" marker-end="url(#ahB)" />
<text x="486" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f5fa8">avg stress</text>
<text x="486" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1f5fa8">to C_eff</text>
<text x="380" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Macro strain is passed down to the cell. Volume-averaged stress and energy are passed back up as effective properties.</text>
</svg>

---

### Analytical Foundations

#### Maxwell Rigidity Counting

For a pin-jointed frame with $b$ struts and $j$ joints, Maxwell's rule (as extended by Calladine) for a 3D free-standing frame requires

$$M=b-3j+6\ge0$$

as a necessary (not sufficient) condition for rigidity. For an infinite periodic lattice counted per unit cell, a counting argument is more useful. The unknowns are the nodal fluctuation displacements ($3j$, minus 3 rigid translations) plus the 6 macroscopic strain components, and each strut supplies one elongation constraint. A pin-jointed periodic lattice can resist all six macroscopic strains only if

$$b\ge3j+3$$

where $b$ and $j$ are counted per periodic cell. This is again necessary but not sufficient, because struts can be redundant or aligned so that mechanisms remain. Examples:

| Cell (conventional cubic, periodic count) | $j$ | $b$ | $3j+3$ | Result |
| --- | --- | --- | --- | --- |
| Simple cubic | 1 | 3 | 6 | Not rigid. No shear stiffness without bending |
| BCC | 2 | 8 | 9 | Not rigid. Bending-dominated in some modes |
| FCC / octet truss | 4 | 24 | 15 | Passes the count. Stretch-dominated |
| Diamond | 8 | 16 | 27 | Not rigid. Bending-dominated |

Rigid-jointed beam lattices carry bending moments at nodes, so mechanisms in the pin-jointed model produce a small but non-zero stiffness that scales with the bending stiffness, $E^{*}\propto\rho_r^{2}$ instead of $\rho_r$. The eigenvalue spectrum of the strut elongation (compatibility) matrix gives the exact count of mechanisms and states of self-stress for a specific geometry.

#### Gibson–Ashby Scaling and Ideal Values

$$\frac{E^{*}}{E_s}=C_1\rho_r^{\,n},\qquad\frac{\sigma^{*}}{\sigma_{y,s}}=C_2\rho_r^{\,m}$$

| Deformation mode | $n$ | $m$ (plastic collapse) |
| --- | --- | --- |
| Bending-dominated | 2 | 1.5 |
| Stretch-dominated | 1 | 1 |

Reference values for slender-strut, pin-jointed cubic-symmetry cells at low relative density (these are verified numerically in the worked example below):

- Simple cubic along an axis: $E^{*}\approx\rho_rE_s/3$.
- BCC pin-jointed: $C_{11}=C_{12}=C_{44}=\rho_rE_s/9$, so $E_{100}\to0$ and bulk modulus $K=\rho_rE_s/9$.
- Octet truss: $E^{*}\approx\rho_rE_s/9$ along cubic axes (Deshpande, Ashby, and Fleck, 2001).

The slender-strut relative density $\rho_r\approx\sum A_bL_b/V$ ignores node overlap and overestimates density as struts get thicker. Use CAD or CT volume for accuracy.

Sensitivity to strut diameter follows from $\rho_r\propto d^{2}$ for slender struts:

$$\frac{\Delta E^{*}}{E^{*}}\approx n\,\frac{\Delta\rho_r}{\rho_r}\approx2n\,\frac{\Delta d}{d}$$

A 5 % diameter error therefore gives about 10 % stiffness error for a stretch-dominated cell and about 20 % for a bending-dominated cell.

#### Hashin–Shtrikman and Voigt Bounds

Two sanity checks hold for any porous single-phase solid with relative density $\rho_r$, bulk modulus $K_s$, and shear modulus $G_s$:

- **Voigt bound (any microgeometry):** any directional modulus satisfies $E(\mathbf{n})\le\rho_rE_s$. It is attained only by structures with all material aligned along the load (a bundle of parallel fibres).
- **Hashin–Shtrikman bound on bulk modulus (any microgeometry):**

$$K^{HS}=\frac{4K_sG_s\rho_r}{3K_s(1-\rho_r)+4G_s}$$

- **Hashin–Shtrikman bound on shear modulus (statistically isotropic structures):**

$$G^{HS}=G_s\,\frac{\rho_r\,(9K_s+8G_s)}{9K_s+8G_s+6(1-\rho_r)(K_s+2G_s)}$$

The Young's modulus bound $E^{HS}=9K^{HS}G^{HS}/(3K^{HS}+G^{HS})$ applies to isotropic structures only. An anisotropic lattice can exceed it in a single direction, up to the Voigt bound. A computed effective bulk modulus above $K^{HS}$ signals a modelling error.

---

### Asymptotic (Two-Scale) Homogenization Theory

Mathematical homogenization (Bensoussan, Lions, and Papanicolaou; Sanchez-Palencia) expands the displacement field of a periodic body in the small parameter $\varepsilon_s$ with two spatial variables, the macro coordinate $\mathbf{x}$ and the micro coordinate $\mathbf{y}=\mathbf{x}/\varepsilon_s$:

$$\mathbf{u}^{\varepsilon}(\mathbf{x})=\mathbf{u}^{0}(\mathbf{x})+\varepsilon_s\,\mathbf{u}^{1}(\mathbf{x},\mathbf{y})+\varepsilon_s^{2}\,\mathbf{u}^{2}(\mathbf{x},\mathbf{y})+\cdots$$

with $\mathbf{u}^{1}$ periodic in $\mathbf{y}$. Collecting leading-order terms gives a **cell problem** for each unit macroscopic strain $\boldsymbol{\varepsilon}^{0(kl)}$. Find the periodic characteristic displacement $\boldsymbol{\chi}^{kl}$ such that

$$\int_Y E_{ijpq}\,\varepsilon_{ij}(\mathbf{v})\,\varepsilon_{pq}(\boldsymbol{\chi}^{kl})\,dY=\int_Y E_{ijpq}\,\varepsilon_{ij}(\mathbf{v})\,\varepsilon^{0(kl)}_{pq}\,dY\qquad\forall\,\mathbf{v}\in V_Y$$

where $Y$ is the unit cell domain, $E_{ijpq}$ is the local (parent material) stiffness, which is zero in voids, and $V_Y$ is the space of $Y$-periodic test functions. The effective stiffness is

$$C^{H}_{ijkl}=\frac{1}{\lvert Y\rvert}\int_Y E_{pqrs}\left(\varepsilon^{0(ij)}_{pq}-\varepsilon_{pq}(\boldsymbol{\chi}^{ij})\right)\left(\varepsilon^{0(kl)}_{rs}-\varepsilon_{rs}(\boldsymbol{\chi}^{kl})\right)dY$$

This is the formulation used by Bendsøe and Kikuchi (1988) for topology optimization and by Hassani and Hinton (1998) in their review. Properties:

- $C^{H}$ has the major and minor symmetries and is positive semi-definite. It is positive definite only if the lattice has no mechanisms.
- The integral is over the whole cell, but voids contribute zero. Numerically, voids in a continuum mesh are either excluded from the mesh or given a very small stiffness ($10^{-6}$ to $10^{-3}$ of the solid) to avoid singular matrices.
- Higher-order terms give gradient (size) corrections when scale separation is weak (see the section on generalized continua below).

---

### Computational Homogenization

#### Procedure

1. **Build the periodic cell** (beam network, solid mesh, or voxel grid) with matching features on opposite faces.
2. **Impose six unit macroscopic strains** one at a time (three normal and three shear). Each load case is $\mathbf{u}=\bar{\boldsymbol{\varepsilon}}\mathbf{x}+\tilde{\mathbf{u}}$, with $\tilde{\mathbf{u}}$ periodic.
3. **Solve** for the fluctuation field $\tilde{\mathbf{u}}$ with rigid-body motion fixed (anchor one node, or use a pseudo-inverse).
4. **Average the stress** $\bar{\boldsymbol{\sigma}}=\frac{1}{V}\int_V\boldsymbol{\sigma}\,dV$. The column of $\mathbf{C}^{H}$ associated with the load case is the averaged stress in Voigt form.
5. **Check** symmetry, positive definiteness, and energy: $\frac{1}{V}\,\mathrm{(strain\ energy)}=\tfrac12\bar{\boldsymbol{\varepsilon}}^{T}\mathbf{C}^{H}\bar{\boldsymbol{\varepsilon}}$.
6. **Post-process** anisotropy, directional moduli, Poisson's ratios, and bounds.

For a pin-jointed truss cell, averaged stress is $\bar\sigma_{ij}=\frac{1}{V}\sum_bN_bL_bt_it_j$, where $N_b$ is the axial force, $L_b$ the length, and $t_i$ the direction cosine of strut $b$. For beam or solid cells, it is simpler to use the energy (Schur complement) form.

#### Periodic Boundary Conditions in a General FE Code

For a mesh with matching nodes on opposite faces, each pair $(\mathbf{x}^{+},\mathbf{x}^{-})$ is tied by

$$\mathbf{u}(\mathbf{x}^{+})-\mathbf{u}(\mathbf{x}^{-})=\bar{\boldsymbol{\varepsilon}}\,(\mathbf{x}^{+}-\mathbf{x}^{-})$$

Edges and corners need the same constraints applied consistently, with one pair of constraints per periodic direction (edges are tied through two or three of the face constraints, and the eight corners reduce to one master node). Implementation options:

- **Direct elimination (master–slave):** substitute slave degrees of freedom. It is efficient but needs careful bookkeeping.
- **Lagrange multipliers or penalty constraints:** simple to script but add equations or conditioning problems.
- **Reference-point (macro-strain) degrees of freedom:** the six macro strain components are extra "driver" nodes, so prescribing one non-zero component and fixing the others gives each load case. Many commercial codes and plug-ins do this.
- **Non-matching meshes:** require mortar or interpolation-based tying. Meshing the cell with a periodic mesh is simpler and more accurate.

Anchoring one node removes the three translation modes. Mechanisms in pin-jointed or low-connectivity models make the system singular beyond that, and a pseudo-inverse or small regularization stiffness gives the correct energy-minimizing solution.

```mermaid
flowchart TD
    A["Unit cell geometry: strut network, TPMS, or CT voxels"] --> B["Mesh or discretize with periodic node layout"]
    B --> C["Assign parent material: E, nu, optional plasticity"]
    C --> D["Apply 6 unit macro strains with periodic BCs"]
    D --> E["Solve for fluctuation field"]
    E --> F["Volume-average stress and energy"]
    F --> G["Assemble 6x6 effective stiffness"]
    G --> H{"Checks: symmetric, positive semi-definite, below Voigt and HS bounds?"}
    H -- "No" --> I["Fix mesh, BCs, or geometry"]
    I --> B
    H -- "Yes" --> J["Extract E(n), G, nu, anisotropy, bulk modulus"]
    J --> K["Use in macro model, property library, or optimization"]
```

#### FFT-Based Homogenization

For voxelized geometry (for example from micro-CT or implicit modeling), the Moulinec–Suquet method solves the cell problem on a regular grid using the Fast Fourier Transform. It rewrites equilibrium as the Lippmann–Schwinger equation with a reference medium $\mathbf{C}^{0}$:

$$\boldsymbol{\varepsilon}(\mathbf{x})=\bar{\boldsymbol{\varepsilon}}-\boldsymbol{\Gamma}^{0}*\boldsymbol{\tau}(\mathbf{x}),\qquad\boldsymbol{\tau}=\boldsymbol{\sigma}-\mathbf{C}^{0}:\boldsymbol{\varepsilon}$$

Here $\boldsymbol{\Gamma}^{0}$ is the periodic Green operator of the reference medium and $\boldsymbol{\tau}$ the polarization field. Properties:

- No meshing or matrix assembly. Memory scales with the number of voxels and each iteration costs $O(N\log N)$.
- Periodicity is built in, which suits unit cells.
- Convergence of the basic fixed-point scheme degrades with phase contrast, and void regions (infinite contrast) need a small but non-zero void stiffness, commonly $10^{-6}$ to $10^{-3}$ of the solid, together with accelerated or Krylov (conjugate-gradient-type) solvers [Inference: the best void-stiffness ratio is problem-dependent].
- Voxel staircasing and Gibbs-type oscillations near sharp interfaces affect local fields more than average stiffness. Filtered (rotated-staggered-grid or finite-difference) discretizations reduce them.

#### Homogenization of Non-Mechanical Properties

The same cell-problem structure applies to other linear transport and coupled properties:

- **Thermal or electrical conductivity:** solve $\nabla\cdot(\boldsymbol{\kappa}\nabla T)=0$ with a periodic fluctuation and an applied unit temperature gradient. The averaged flux gives $\bar{\mathbf{q}}=-\boldsymbol{\kappa}^{eff}\nabla\bar T$. A conductive solid with insulating voids gives a conductivity with the same cell-problem form as the stiffness tensor.
- **Thermal expansion:** for a single isotropic solid phase with traction-free voids and uniform temperature change, the effective thermal expansion coefficient equals that of the solid. This is a useful check, and it fails only if constraints or temperature gradients are present.
- **Permeability:** solve the periodic Stokes problem in the pore space, then relate average velocity to pressure gradient by Darcy's law, $\bar{\mathbf{v}}=-\frac{\mathbf{k}}{\mu}\nabla\bar p$, where $\mathbf{k}$ is the permeability tensor and $\mu$ the viscosity.
- **Mass and relative density:** exact from the geometry.

---

### Beam-Based Lattice Modeling

#### Why Beam Elements

A strut network with $N$ struts needs only a few elements per strut (often one to four) instead of thousands of solid elements. A part with $10^5$ struts becomes a manageable model. Beam elements carry axial force, two bending moments, and torsion, with six degrees of freedom per node.

#### Euler–Bernoulli and Timoshenko Beams

For a circular strut of diameter $d$ and length $L$, the section properties are

$$A=\frac{\pi d^{2}}{4},\qquad I=\frac{\pi d^{4}}{64},\qquad J=\frac{\pi d^{4}}{32}$$

An Euler–Bernoulli element neglects shear deformation and is accurate for slender struts. A Timoshenko element adds shear flexibility through the dimensionless parameter

$$\Phi=\frac{12EI}{\kappa GAL^{2}},\qquad\kappa=\frac{6(1+\nu)}{7+6\nu}\ \text{(circular section, Cowper)}$$

The bending part of the local stiffness matrix in one plane becomes

$$\mathbf{k}_b=\frac{EI}{L^{3}(1+\Phi)}\begin{bmatrix}12&6L&-12&6L\\6L&(4+\Phi)L^{2}&-6L&(2-\Phi)L^{2}\\-12&-6L&12&-6L\\6L&(2-\Phi)L^{2}&-6L&(4+\Phi)L^{2}\end{bmatrix}$$

For a circular section with $\nu=0.34$, $\Phi\approx2.3\,(d/L)^{2}$. At $L/d=5$ this is about 9 %, and at $L/d=3$ it is about 25 %. Ignoring it overestimates bending stiffness by about the factor $(1+\Phi)$. Guideline: use Timoshenko or solid elements when $L/d$ is below roughly 5 to 10 [Inference: threshold depends on the accuracy required].

#### Node (Joint) Effects

Real struts overlap at nodes, forming a stiff volume where beam theory treats a point. Typical consequences:

- Beam models without node treatment underestimate stiffness for thick struts and for bending-dominated lattices, because the bending length is shorter than the center-to-center length.
- Remedies: rigid end offsets (reduce the flexible length), node-sphere or node-fillet elements, locally increased stiffness, or calibration against a solid-element cell.
- Node stress concentrations are not captured by beam stresses. Submodeling the node with solid elements is common.

#### Strut-Level Stress and Failure Recovery

Beam output (axial force $N$, bending moments $M_y,M_z$, torque $T$) gives the peak stress at the outer fibre of a circular section:

$$\sigma=\frac{N}{A}+\frac{32\sqrt{M_y^{2}+M_z^{2}}}{\pi d^{3}},\qquad\tau=\frac{16\,T}{\pi d^{3}},\qquad\sigma_{eq}=\sqrt{\sigma^{2}+3\tau^{2}}$$

Comparing $\sigma_{eq}$ with the parent yield strength gives an estimate of first yield. It excludes node stress concentration, surface roughness, and defects, so it is non-conservative for fatigue and for brittle fracture.

#### Nonlinear and Stability Analysis

- **Geometric nonlinearity:** co-rotational or total-Lagrangian beam formulations capture large rotations and post-buckling.
- **Strut buckling:** a strut under compression buckles at $P_{cr}=\pi^{2}EI/(KL)^{2}$, with effective-length factor $K$ depending on end restraint. Nodes in a lattice are neither pinned nor fixed, so linear eigenbuckling of the full model gives better results than a hand estimate with an assumed $K$.
- **Lattice-level instability:** buckling can occur with wavelengths longer than one unit cell. A single periodic cell can miss it. Bloch–Floquet analysis (periodic conditions with a phase shift, $\mathbf{u}(\mathbf{x}+\mathbf{a})=\mathbf{u}(\mathbf{x})\,e^{i\mathbf{k}\cdot\mathbf{a}}$ over a range of wave vectors $\mathbf{k}$) or multi-cell supercells find the true critical load (Geymonat, Müller, and Triantafyllidis, 1993).
- **Plasticity:** elastic–perfectly plastic or hardening section models, with plastic hinges at nodes and mid-span. The post-yield response is sensitive to node geometry and defects.
- **Dynamic and crush analysis:** explicit time integration is stable only for $\Delta t\le L_{e}/c_d$ with $c_d=\sqrt{E/\rho_m}$ (the dilatational wave speed approximation for slender beams). For titanium ($c_d\approx5000\ \mathrm{m/s}$), a 0.05 mm element gives $\Delta t\approx10^{-8}\ \mathrm{s}$, so mass scaling and element-length choice drive cost. Commonly used approximations for foam-like plateau stress and densification strain (for example $\varepsilon_D\approx1-1.4\rho_r$) are rough guidelines only.

---

### Continuum (Solid and Voxel) Finite Element Modeling

#### Meshing Strategies

| Approach | Strength | Weakness | Notes |
| --- | --- | --- | --- |
| Quadratic tetrahedra | Conforms to curved struts and TPMS, automatic meshing | Large element counts, mesh-quality issues at thin features | Preferred over linear tets, which are overly stiff in bending |
| Hexahedra (swept or mapped) | Efficient, accurate | Hard to generate for complex lattices | Strut-aligned meshes are used for regular struts |
| Voxel (regular grid) | Direct from implicit functions or CT, trivial meshing | Staircased surfaces, stress noise | Needs fine resolution, and surface stresses are mesh-dependent |
| Smoothed or adaptive voxel (octree) | Fewer elements at the same accuracy | More complex solvers | Common in image-based tools |

Mesh guidance (always confirm by convergence study): for stiffness, a few quadratic elements across the strut diameter often suffice. For peak stresses at nodes and surfaces, finer meshes and local refinement are needed. For voxel meshes, resolutions of at least roughly 4 to 6 voxels across the thinnest feature are commonly used as a starting point [Inference: required resolution depends on the output metric, and stress converges slower than stiffness].

#### Cost and Solvers

A fully resolved block of $10\times10\times10$ cells at $2\times10^{4}$ degrees of freedom per cell has about $2\times10^{7}$ degrees of freedom. Strategy by size:

- **Up to a few million degrees of freedom:** direct sparse solvers are robust.
- **Tens of millions and above:** preconditioned conjugate gradients with algebraic or geometric multigrid, domain decomposition, or matrix-free GPU solvers are typical. Voxel models suit matrix-free methods well, since every element has the same stiffness matrix scaled by material.
- **Contact and plasticity:** nonlinear solves multiply cost by the number of increments and Newton iterations.

#### Material Model Choices

- **Parent material:** use as-built (or as-heat-treated) properties, not wrought data. Additively manufactured metals have process- and orientation-dependent behavior, and thin struts can differ from bulk coupons (for example because of surface roughness and microstructure) [Inference: magnitude depends on alloy, parameters, and heat treatment].
- **Effective diameter:** many lattice stiffness predictions agree with tests only after reducing the geometric strut diameter to an effective load-bearing diameter (see calibration below).
- **Failure and damage:** ductile damage, strain-based failure, and cohesive models at nodes. Predicted post-peak behavior is highly mesh- and model-dependent.

---

### TPMS and Implicit Geometry Simulation

Triply periodic minimal surface (TPMS) lattices are defined by a level-set function. For example, the gyroid is the surface

$$\sin x\cos y+\sin y\cos z+\sin z\cos x=t$$

where $x=2\pi X/L_c$ (and similarly for $y,z$) with $L_c$ the cell length and $t$ the offset constant. Two solid conventions exist:

- **Skeletal (network):** solid where $F(x,y,z)\le t$.
- **Sheet:** solid where $\lvert F(x,y,z)\rvert\le t$. To first order the local thickness measured normal to the surface is

$$\text{thickness}\approx\frac{2t}{\lvert\nabla F\rvert}$$

so thickness varies in space even at constant $t$, and a constant-thickness sheet requires a corrected (distance-based) field.

Simulation notes:

- **Geometry to analysis:** sample the level-set on a voxel grid for FFT or voxel FE, or extract an isosurface mesh (marching cubes or dual contouring) and fill with tetrahedra. Surface smoothing and decimation must preserve volume.
- **Homogenization:** solve the periodic cell problem. TPMS cells have cubic (or higher) symmetry, so a few independent constants describe the tensor.
- **Behavior:** because TPMS surfaces have no sharp nodes, stress concentrations are generally lower than in strut lattices. Reported scaling exponents for sheet TPMS typically lie between those of stretch- and bending-dominated cells and depend on the surface type [Inference: values from the literature vary with the study].
- **Grading:** varying $t$ or $L_c$ in space gives smooth gradients. Homogenization remains valid if the gradient is small compared with the cell size.
- **Manufacturing link:** powder removal and minimum wall thickness limits must be checked on the same geometry used for analysis.

---

### Effective Property Post-Processing

#### Symmetry Reductions

| Symmetry | Independent constants | Examples |
| --- | --- | --- |
| Cubic | 3 ($C_{11},C_{12},C_{44}$) | Simple cubic, BCC, FCC, octet, diamond, gyroid |
| Tetragonal | 6 or 7 | Cells stretched along one axis |
| Orthotropic | 9 | General rectangular cells |
| Transversely isotropic | 5 | Cells with rotational symmetry about the build axis |
| Isotropic | 2 | Stochastic foams (statistically) |

Checks on $\mathbf{C}^{H}$: the numerical entries that should be equal by symmetry should agree to numerical precision, and the matrix should be symmetric.

#### Anisotropy Measures

- **Zener ratio (cubic):** $A=2C_{44}/(C_{11}-C_{12})$. A value of 1 is isotropic, and values far from 1 indicate strong directional dependence.
- **Universal anisotropy index** (Ranganathan and Ostoja-Starzewski, 2008), valid for any symmetry:

$$A^{U}=5\,\frac{G_V}{G_R}+\frac{K_V}{K_R}-6\ \ge0$$

where the Voigt averages are

$$K_V=\frac{C_{11}+C_{22}+C_{33}+2(C_{12}+C_{13}+C_{23})}{9}$$



$$G_V=\frac{C_{11}+C_{22}+C_{33}-(C_{12}+C_{13}+C_{23})+3(C_{44}+C_{55}+C_{66})}{15}$$

and the Reuss averages from the compliance $\mathbf{S}=\mathbf{C}^{-1}$ are

$$K_R=\frac{1}{S_{11}+S_{22}+S_{33}+2(S_{12}+S_{13}+S_{23})}$$



$$G_R=\frac{15}{4(S_{11}+S_{22}+S_{33})-4(S_{12}+S_{13}+S_{23})+3(S_{44}+S_{55}+S_{66})}$$

#### Directional Moduli

For a general tensor, the Young's modulus in direction $\mathbf{n}$ follows from the compliance:

$$\frac{1}{E(\mathbf{n})}=n_in_jn_kn_l\,S_{ijkl}$$

For a cubic material,

$$\frac{1}{E(\mathbf{n})}=S_{11}-2\left(S_{11}-S_{12}-\frac{S_{44}}{2}\right)\left(n_1^{2}n_2^{2}+n_2^{2}n_3^{2}+n_3^{2}n_1^{2}\right)$$

and $E_{100}=\dfrac{(C_{11}-C_{12})(C_{11}+2C_{12})}{C_{11}+C_{12}}$. A mechanism (singular $\mathbf{C}$) means the compliance does not exist, and directional moduli must be taken from limits or from direct directional loading.

Directional moduli are computed for orientation planning: rotating a lattice relative to the build axis or load direction changes which direction is stiff. Rotate the tensor with the Bond transformation or compute it in the rotated frame directly.

---

### Finite-Size, Gradient, and Generalized Continuum Effects

When scale separation is weak, classical homogenization overestimates or underestimates part stiffness, particularly in bending and torsion of thin lattice sections.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<rect width="760" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Apparent Stiffness vs. RVE Size for Three Boundary Conditions (svg_diagram)</text>
<line x1="80" y1="290" x2="700" y2="290" stroke="#333333" stroke-width="2" />
<line x1="80" y1="290" x2="80" y2="55" stroke="#333333" stroke-width="2" />
<line x1="80" y1="165" x2="700" y2="165" stroke="#888888" stroke-width="1" stroke-dasharray="6,4" />
<text x="705" y="169" font-family="Arial, sans-serif" font-size="11" fill="#555555">effective value</text>
<path d="M100 85 C 200 125, 350 150, 690 162" fill="none" stroke="#b03a2e" stroke-width="3" />
<path d="M100 175 C 300 168, 500 166, 690 165" fill="none" stroke="#2e7d32" stroke-width="3" />
<path d="M100 265 C 200 215, 350 180, 690 168" fill="none" stroke="#1f5fa8" stroke-width="3" />
<text x="130" y="82" font-family="Arial, sans-serif" font-size="12" fill="#b03a2e">Kinematic uniform (upper bound)</text>
<text x="360" y="150" font-family="Arial, sans-serif" font-size="12" fill="#2e7d32">Periodic (fastest convergence)</text>
<text x="300" y="215" font-family="Arial, sans-serif" font-size="12" fill="#1f5fa8">Static uniform (lower bound)</text>
<text x="390" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">RVE size, number of unit cells per side →</text>
<text transform="rotate(-90 32 172)" x="32" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Apparent effective stiffness →</text>
<text x="380" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#555555">Conceptual illustration, not computed data. For a perfectly periodic lattice, one cell with periodic BCs is already exact.</text>
</svg>

Remedies and extended models:

- **Higher-order (second-gradient) homogenization:** adds strain-gradient terms with an internal length scale.
- **Micropolar (Cosserat) continuum:** adds independent rotation fields and couple stresses, and has been used for lattices with significant bending in nodes [Inference: parameter identification is difficult and not routine in commercial software].
- **Surface-layer corrections:** model the outer layer of cells explicitly (as beams or solids) and homogenize only the core.
- **Direct modeling of thin lattice sections:** if a lattice region has fewer than about 3 to 5 cells across its thickness, a resolved model is safer than a homogenized one [Inference: guideline].

---

### Multiscale Concurrent Methods

#### FE²

In FE², each integration point of the macro model owns a periodic RVE:

1. The macro solver computes the strain $\bar{\boldsymbol{\varepsilon}}$ at the integration point.
2. The strain is applied to the RVE through periodic boundary conditions.
3. The micro solver returns the averaged stress $\bar{\boldsymbol{\sigma}}$, the consistent tangent (the Schur complement of the RVE stiffness), and history variables.
4. The macro solver assembles equilibrium with those quantities and iterates.

FE² (Feyel, 1999) handles nonlinear and history-dependent behavior (plasticity, damage, large strain). The cost scales with the number of macro points times the micro cost, which is why it is typically combined with parallel computing, reduced-order RVEs, or surrogate models.

#### De-Homogenization

For lattices designed by topology optimization with a microstructure parameter field (relative density and orientation):

1. Optimize at the macro scale with homogenized properties.
2. Reconstruct an explicit periodic lattice that follows the optimized density and orientation fields, by projecting a periodic function through a coordinate mapping that aligns the cell with principal directions (Pantz and Trabelsi, 2008; Groen and Sigmund, 2018).
3. Check the reconstructed model with a resolved analysis, since performance drops with larger cell sizes and defects at singularities and cell-mismatch regions.

#### Surrogate and Data-Driven Property Models

Computing $\mathbf{C}^{H}$ for every candidate cell in an optimization is expensive. Alternatives:

- **Precomputed property tables or libraries:** sweep cell type, relative density, and aspect ratios, then interpolate.
- **Regression surrogates:** Gaussian processes, polynomial response surfaces, or neural networks trained on homogenization results (with the 21 independent components or a symmetry-reduced set as outputs).
- **Physical constraints in surrogates:** enforce symmetry and positive definiteness, and check against Voigt and Hashin–Shtrikman bounds.
- **Extrapolation risk:** surrogates are unreliable outside the sampled design range, and errors near mechanisms (singular tensors) are common.

---

### As-Built Geometry and Calibration

The as-built lattice differs from the CAD lattice. The usual deviations are strut thickening from adhered particles, local thinning, surface roughness, orientation-dependent diameter, and porosity or lack of fusion in struts. A simulation of the CAD geometry will therefore not match tests without a correction.

**Approaches:**

1. **Effective diameter calibration:** adjust the model strut diameter $d_{eff}$ until the predicted stiffness matches the measured value of a representative coupon. For a simple cubic lattice along its axis with cell size $a$, the slender-strut relation gives the closed form

$$d_{eff}=2a\sqrt{\frac{E^{*}}{\pi E_s}}$$

For other topologies, a one-dimensional root-find on the homogenization model gives $d_{eff}$.

2. **Orientation-dependent diameter:** assign different effective diameters to struts of different angles with respect to the build direction, measured by micro-CT.

3. **Image-based models:** segment CT data (global or local thresholding) and use voxel or tetrahedral FE, or FFT homogenization. Include the uncertainty of the threshold, which moves the surface by a fraction of a voxel and changes thin-strut volume significantly.

4. **Surface roughness knock-down:** adhered particles add measured volume but little load-bearing capacity, so CT-based stiffness predictions tend to overestimate the real response [Inference: the effect varies with surface condition and post-processing].

5. **Process-aware material properties:** use properties for the actual alloy, heat treatment, and build orientation.

---

### Verification, Validation, and Uncertainty

| Check | Purpose | Pass criterion (typical) |
| --- | --- | --- |
| Symmetry of $\mathbf{C}^{H}$ | Detect BC or assembly errors | Entries equal within numerical precision |
| Positive semi-definiteness | Detect non-physical results | All eigenvalues $\ge0$ (zero eigenvalues identify mechanisms) |
| Bounds | Detect modelling errors | Directional moduli $\le\rho_rE_s$, bulk modulus $\le K^{HS}$ |
| Cubic or other symmetry | Verify geometry and BCs | Equal entries by symmetry |
| Analytical limits | Verify implementation | Simple cubic: $C_{11}=\rho_rE_s/3$ in the slender, pin-jointed limit |
| Energy consistency | Verify averaging | Strain energy equals $\tfrac12\bar{\boldsymbol{\varepsilon}}^{T}\mathbf{C}\bar{\boldsymbol{\varepsilon}}\,V$ |
| Mesh convergence | Quantify discretization error | Output changes by less than a set tolerance on refinement |
| Boundary-condition gap | Judge RVE size (non-periodic cases) | KUBC and SUBC estimates within a set tolerance |
| Scaling exponent | Check topology classification | Fitted $n$ near the expected 1 or 2 at low density |
| Thermal expansion limit | Check coupled formulations | Effective CTE equals the solid CTE for a single-phase solid |

**Experimental validation.** ISO 13314 provides a compression test method for porous and cellular metals. The standard defines a "quasi-elastic gradient" because platen contact, edge cells, and local yielding reduce the apparent modulus measured in compression, so measured lattice stiffness is usually lower than the true elastic modulus. Compare against simulation with matched boundary conditions (modelling platen contact and finite size), not against the homogenized modulus directly. Ultrasonic or resonance methods can measure elastic constants with less boundary influence.

**Uncertainty.** Common sources are strut diameter, parent modulus, node geometry, CT threshold, and boundary conditions. Propagate them with sensitivity analysis or Monte Carlo sampling. For example, the diameter-sensitivity relation $\Delta E^{*}/E^{*}\approx2n\,\Delta d/d$ gives the first-order propagation of manufacturing scatter.

**Credibility frameworks.** ASME V&V 10 (computational solid mechanics) and, for medical devices, ASME V&V 40 and the FDA guidance on assessing the credibility of computational modeling describe how to scale validation effort with the model's risk and influence. Check current editions before use.

---

### Worked Example

**Example**

This example implements periodic homogenization of a beam-lattice unit cell with a Schur complement of the strut network, and compares simple cubic and BCC cells with and without bending. Each strut is a Timoshenko beam in 3D. Each strut is defined by two node indices and an integer periodic shift, so that struts crossing the cell boundary connect a node to its periodic image. The fluctuation degrees of freedom (three displacements and three rotations per node) are eliminated, which leaves the $6\times6$ effective stiffness. The pin-jointed truss case is the same code with the bending and torsion stiffness set to zero. Parent material is $E_s=110\ \mathrm{GPa}$ and $\nu=0.34$, with cell size $a=1$ mm.

```python
import itertools
import numpy as np

def _bend_block(EI, L, phi):
    c = EI / (L**3 * (1.0 + phi))
    return c * np.array([[ 12,       6*L,          -12,       6*L],
                         [6*L, (4+phi)*L**2,     -6*L, (2-phi)*L**2],
                         [-12,     -6*L,           12,      -6*L],
                         [6*L, (2-phi)*L**2,     -6*L, (4+phi)*L**2]])

def beam_local(E, G, A, I, J, L, kappa):
    k = np.zeros((12, 12))
    k[np.ix_([0, 6], [0, 6])] = (E*A/L) * np.array([[1, -1], [-1, 1]])
    k[np.ix_([3, 9], [3, 9])] = (G*J/L) * np.array([[1, -1], [-1, 1]])
    phi = 12*E*I/(kappa*G*A*L**2)                  # Timoshenko shear parameter
    kb = _bend_block(E*I, L, phi)
    S = np.diag([1, -1, 1, -1])                     # sign change for the xz plane
    k[np.ix_([1, 5, 7, 11], [1, 5, 7, 11])] += kb
    k[np.ix_([2, 4, 8, 10], [2, 4, 8, 10])] += S @ kb @ S
    return k

def lattice_stiffness(nodes, struts, a, E, nu, d, bending=True):
    """Periodic homogenization. struts: (i, j, shift); strut vector = x_j - x_i + shift*a.
    Voigt order: xx, yy, zz, yz, xz, xy (engineering shear strain)."""
    n, V = len(nodes), a**3
    G = E / (2*(1 + nu))
    A = np.pi*d**2/4
    I = np.pi*d**4/64 if bending else 0.0
    J = 2*I
    kappa = 6*(1 + nu)/(7 + 6*nu)
    Kee = np.zeros((6, 6)); Keq = np.zeros((6, 6*n)); Kqq = np.zeros((6*n, 6*n))
    solid = 0.0
    for i, j, s in struts:
        l = nodes[j] - nodes[i] + np.asarray(s)*a
        L = np.linalg.norm(l); ex = l/L
        h = np.array([0, 0, 1.0]) if abs(ex[2]) < 0.9 else np.array([1.0, 0, 0])
        ey = np.cross(h, ex); ey /= np.linalg.norm(ey)
        ez = np.cross(ex, ey)
        T = np.kron(np.eye(4), np.vstack([ex, ey, ez]))      # global -> local
        Kg = T.T @ beam_local(E, G, A, I, J, L, kappa) @ T
        M = np.array([[l[0], 0, 0, 0, l[2]/2, l[1]/2],       # affine end displacement = M @ eps
                      [0, l[1], 0, l[2]/2, 0, l[0]/2],
                      [0, 0, l[2], l[1]/2, l[0]/2, 0]])
        Te = np.zeros((12, 6)); Te[6:9, :] = M
        S = np.zeros((12, 6*n))                              # picks fluctuation DOFs of nodes i, j
        S[0:6, 6*i:6*i+6] = np.eye(6)
        S[6:12, 6*j:6*j+6] = np.eye(6)
        Kee += Te.T @ Kg @ Te
        Keq += Te.T @ Kg @ S
        Kqq += S.T @ Kg @ S
        solid += A*L
    C = (Kee - Keq @ np.linalg.pinv(Kqq, rcond=1e-10) @ Keq.T) / V   # Schur complement
    return C, solid/V

def cubic_constants(C):
    C11, C12, C44 = C[0, 0], C[0, 1], C[3, 3]
    E100 = (C11 - C12)*(C11 + 2*C12)/(C11 + C12)
    return C11, C12, C44, E100

def sc_cell(a):
    return a*np.array([[0, 0, 0.]]), [(0, 0, (1, 0, 0)), (0, 0, (0, 1, 0)), (0, 0, (0, 0, 1))]

def bcc_cell(a):
    nodes = a*np.array([[0, 0, 0.], [.5, .5, .5]])
    return nodes, [(1, 0, s) for s in itertools.product([0, 1], repeat=3)]

a, E, nu, d = 1.0, 110.0, 0.34, 0.2                         # mm, GPa, -, mm
print("symmetry/consistency check:")
for name, cell in (("SC", sc_cell), ("BCC", bcc_cell)):
    nodes, struts = cell(a)
    for bend in (False, True):
        C, rho = lattice_stiffness(nodes, struts, a, E, nu, d, bend)
        c11, c12, c44, e100 = cubic_constants(C)
        print(f"{name:3s} {'beam' if bend else 'truss'}  rho={rho:.4f}  C11={c11:7.3f}  "
              f"C12={c12:7.3f}  C44={c44:7.3f}  E100={e100:7.3f}  E100/Es={e100/E:.5f}  "
              f"asym={np.abs(C-C.T).max():.1e}")

print("\nd/a sweep (beam model)")
res = {"SC": [], "BCC": []}
for dd in (0.05, 0.075, 0.10, 0.15, 0.20):
    row = f"d/a={dd:5.3f}"
    for name, cell in (("SC", sc_cell), ("BCC", bcc_cell)):
        nodes, struts = cell(a)
        C, rho = lattice_stiffness(nodes, struts, a, E, nu, dd, True)
        e100 = cubic_constants(C)[3]
        res[name].append((rho, e100/E))
        row += f" | {name}: rho={rho:.4f} E/Es={e100/E:.5f}"
    print(row)
for name in res:
    r = np.array(res[name])
    p = np.polyfit(np.log(r[:, 0]), np.log(r[:, 1]), 1)
    print(f"{name}: fitted n={p[0]:.2f}, C1={np.exp(p[1]):.3f}")
```

**Output**

```text
symmetry/consistency check:
SC  truss  rho=0.0942  C11=  3.456  C12=  0.000  C44=  0.000  E100=  3.456  E100/Es=0.03142  asym=0.0e+00
SC  beam  rho=0.0942  C11=  3.456  C12=  0.000  C44=  0.048  E100=  3.456  E100/Es=0.03142  asym=0.0e+00
BCC truss  rho=0.2177  C11=  2.660  C12=  2.660  C44=  2.660  E100=  0.000  E100/Es=0.00000  asym=0.0e+00
BCC beam  rho=0.2177  C11=  2.850  C12=  2.565  C44=  2.708  E100=  0.420  E100/Es=0.00382  asym=2.5e-84

d/a sweep (beam model)
d/a=0.050 | SC: rho=0.0059 E/Es=0.00196 | BCC: rho=0.0136 E/Es=0.00002
d/a=0.075 | SC: rho=0.0133 E/Es=0.00442 | BCC: rho=0.0306 E/Es=0.00008
d/a=0.100 | SC: rho=0.0236 E/Es=0.00785 | BCC: rho=0.0544 E/Es=0.00026
d/a=0.150 | SC: rho=0.0530 E/Es=0.01767 | BCC: rho=0.1224 E/Es=0.00128
d/a=0.200 | SC: rho=0.0942 E/Es=0.03142 | BCC: rho=0.2177 E/Es=0.00382
SC: fitted n=1.00, C1=0.333
BCC: fitted n=1.96, C1=0.077
```

**Interpretation**

- **Analytical agreement.** The simple cubic pin-jointed result $C_{11}=3.456$ GPa equals $\rho_rE_s/3=0.0942\times110/3$, and the BCC pin-jointed result $C_{11}=C_{12}=C_{44}=2.660$ GPa equals $\rho_rE_s/9$. These confirm the implementation against the closed-form limits.
- **Mechanisms.** The pin-jointed BCC cell has $C_{11}=C_{12}$, so $E_{100}=0$. The cell is a mechanism along the cubic axes, consistent with the Maxwell count ($b=8<3j+3=9$). The simple cubic truss has $C_{44}=0$, which is the shear mechanism. Rigid joints add bending resistance: $C_{44}=0.048$ GPa for the simple cubic lattice, and $E_{100}=0.42$ GPa (0.38 % of the solid modulus) for BCC.
- **Scaling.** The fitted exponents are $n=1.00$ for the simple cubic lattice (stretch-dominated along its axes) and $n=1.96$ for BCC (bending-dominated), matching the Gibson–Ashby expectation. The prefactor 0.077 applies to this cell, direction, and range of $d/a$, and is not a general constant.
- **Anisotropy.** The BCC beam constants give a Zener ratio of about 19 and a universal anisotropy index of about 20, so the lattice is strongly anisotropic. Orientation relative to the load matters, and an isotropic assumption would be badly wrong.
- **Bounds.** For BCC at $\rho_r=0.2177$, the bulk modulus from the tensor is $K=(C_{11}+2C_{12})/3=2.66$ GPa, below the Hashin–Shtrikman bound of 9.45 GPa. The directional modulus $E_{100}=0.42$ GPa is far below the Voigt bound $\rho_rE_s\approx23.9$ GPa. The isotropic Young's modulus bound (13.4 GPa) is not a valid check for this anisotropic lattice.
- **Limitations.** The model uses slender-strut relative density, which overestimates density at larger $d/a$, and it lacks node-overlap stiffening and surface roughness. For the BCC cell, $d/L\approx0.23$, so the Timoshenko correction is $\Phi\approx0.12$ and the struts are not very slender. A solid-element cell would give somewhat different values, and CT-measured diameters differ from the nominal ones. Validate with tests on printed coupons before using these numbers for design.

---

### Software and Tools

| Category | Examples (capabilities vary by version) |
| --- | --- |
| General FE with periodic BC support | Abaqus (with micromechanics plug-ins or reference-point PBC scripts), ANSYS (Material Designer for periodic RVEs), COMSOL Multiphysics |
| Lattice design with built-in analysis | nTop, Altair Inspire and OptiStruct, Materialise 3-matic, and similar field-based modeling tools |
| Open-source FE | FEniCS/DOLFINx, CalculiX, Code_Aster, MOOSE, deal.II |
| FFT-based solvers | DAMASK spectral solver, research FFT homogenization codes |
| Image-based analysis | Simpleware ScanIP, Avizo, VGSTUDIO MAX, Dragonfly, 3D Slicer, ImageJ/Fiji |
| Scripting for beam lattices | NumPy/SciPy sparse solvers, PETSc for large problems |
| Multiscale (FE²) | Research codes, Digimat, and commercial plug-ins [Unverified: capabilities depend on version and licensing] |

**Standards and guidance (check current editions)**

| Document | Topic |
| --- | --- |
| ISO 13314 | Compression testing of porous and cellular metals |
| ISO/ASTM 52900 | AM terminology |
| ASME V&V 10 | Verification and validation in computational solid mechanics |
| ASME V&V 40 | Credibility of computational models for medical devices |
| FDA guidance on credibility of computational modeling and simulation | Model credibility in medical device submissions |

---

### Common Pitfalls and Best Practices

1. **Do not homogenize thin lattice sections.** With fewer than a handful of cells across the thickness, use a resolved model or surface-layer correction.
2. **Choose the right beam theory.** Use Timoshenko elements, and treat nodes explicitly for stubby struts, otherwise bending-dominated lattices are mispredicted.
3. **Do not treat pin-jointed models as universal.** Pin-jointed BCC and diamond cells have zero stiffness in some directions, and real lattices carry load through joint bending.
4. **Use the as-built geometry.** Calibrate effective diameter, or use CT-based models, before comparing with tests. A 5 % diameter error can produce 10 to 20 % stiffness error.
5. **Check periodicity of the mesh.** Non-matching meshes or incomplete edge and corner constraints give wrong tensors.
6. **Verify the tensor.** Symmetry, positive semi-definiteness, and bounds catch most implementation errors.
7. **Do not infer strength from stiffness.** Strength, fatigue, and buckling depend on local fields. Recover strut loads, submodel nodes, or run resolved models.
8. **Search for longer-wavelength instabilities.** Single-cell buckling analysis can overestimate the critical load, so use Bloch analysis or supercells.
9. **Match the experiment.** Compare simulations with the same boundary conditions and finite size as the test, and account for the quasi-elastic gradient in compression tests.
10. **Quantify uncertainty.** Propagate diameter, modulus, and segmentation uncertainty, and report the results with ranges.
11. **Document the model.** Record element types, mesh sizes, boundary conditions, solver versions, and calibration data so results can be reproduced.

---

**Conclusion**

Homogenization turns a repeating lattice into an equivalent continuum by solving a periodic cell problem under six unit strains and averaging the resulting stress and energy. It is accurate when scale separation holds and the geometry is faithfully represented. Beam models are efficient for slender struts, while solid or voxel models are needed for stubby struts, TPMS, and local stress recovery. Concurrent multiscale methods, de-homogenization, and surrogates extend these ideas to nonlinear and optimized lattice parts. Because as-built geometry differs from CAD and because strength, fatigue, and buckling depend on local fields, simulation must be calibrated and validated with micro-CT and mechanical tests on the actual process chain. All numerical guidelines in this reference are starting points that depend on topology, material, process, and software.

**Related Topics**

- Topology optimization with homogenized microstructures and de-homogenization
- Graded and conformal lattice generation with implicit modeling
- Gibson–Ashby scaling and cellular solid mechanics
- Fatigue and failure prediction for additively manufactured lattices
- Bloch–Floquet analysis and buckling of periodic structures
- Micro-CT segmentation, image-based meshing, and measurement uncertainty
- Surrogate modeling and machine learning for lattice property prediction
- Strain-gradient and micropolar continuum models for architected materials
- Lattice energy absorption and explicit dynamic simulation
- Process simulation and distortion compensation for powder bed fusion lattices
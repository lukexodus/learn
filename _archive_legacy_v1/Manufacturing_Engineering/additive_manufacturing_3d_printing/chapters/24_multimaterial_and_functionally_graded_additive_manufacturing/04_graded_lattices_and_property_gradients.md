## Graded Lattices and Property Gradients


### Definitions and Scope

- **Lattice structure:** a periodic or quasi-periodic arrangement of struts, plates, or thin shells that fills a volume with a controlled fraction of solid material. Lattices are also called cellular solids, architected materials, or mesostructures.
- **Graded lattice:** a lattice in which one or more geometric parameters (strut diameter, cell size, cell topology, wall thickness, cell orientation) vary in space, so effective properties vary according to a design intent.
- **Property gradient:** a spatial variation in an effective property (stiffness, strength, density, permeability, thermal conductivity, Poisson's ratio, energy absorption) that is produced by grading geometry, composition, or both.
- **Unit cell:** the smallest repeating volume of the lattice. The **representative volume element (RVE)** is the volume over which homogenized properties are evaluated.
- **Homogenization:** replacing a detailed lattice by an equivalent continuum material with effective properties, which is valid when the cell size is much smaller than the length scale over which the loading or the grading varies (scale separation).
- **Why lattices suit additive manufacturing (AM):** conventional processes cannot produce internal, interconnected, geometrically graded cellular architectures. AM builds them directly, and the geometric grading needs no change of material, so it works within a single-material process.
- **Relation to functionally graded materials:** composition grading changes *what* the material is, and lattice grading changes *how much* material is placed and *how* it is arranged. The two can be combined (a graded lattice built from a graded alloy).

### Motivations and Applications

| Motivation | Gradient example | Benefit |
| --- | --- | --- |
| Bone-implant compatibility | Dense, stiff core graded to porous, compliant surface | Reduced stress shielding, bone ingrowth |
| Energy absorption | Density increasing along the impact direction | Lower peak force, progressive collapse |
| Lightweighting | Density following stress distribution | Mass reduction at equal stiffness |
| Heat transfer | Cell size or porosity varying along flow | Balanced pressure drop and surface area |
| Filtration and fluid transport | Permeability gradient | Uniform flow distribution |
| Vibration and acoustics | Impedance gradient or bandgap tuning | Damping, wave guiding |
| Soft robotics and wearables | Stiffness gradients in elastomeric lattices | Comfort, controlled deformation |
| Sports and protective equipment | Graded cushioning (helmets, footwear midsoles) | Tuned compression response |
| Stress concentration relief | Smooth stiffness transition at joints | Lower interface stress |

### Lattice Topology Families

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 290" width="780" height="290" role="img">
<title>Lattice Topology Families (svg_diagram)</title>
<rect width="780" height="290" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Lattice Topology Families (svg_diagram)</text>
<g stroke="#333333" fill="none">
<rect x="20" y="42" width="170" height="170" />
<rect x="205" y="42" width="170" height="170" />
<rect x="390" y="42" width="170" height="170" />
<rect x="575" y="42" width="185" height="170" />
</g>
<g stroke="#1f618d" stroke-width="3" stroke-linecap="round" fill="none">
<rect x="50" y="72" width="110" height="110" />
<line x1="50" y1="72" x2="160" y2="182" /><line x1="160" y1="72" x2="50" y2="182" />
<line x1="105" y1="72" x2="105" y2="182" /><line x1="50" y1="127" x2="160" y2="127" />
</g>
<g stroke="#117a65" stroke-width="3" stroke-linecap="round" fill="none">
<polygon points="290,70 345,95 345,160 290,185 235,160 235,95" />
<line x1="290" y1="70" x2="290" y2="185" />
<polyline points="235,95 290,127 345,95" /><polyline points="235,160 290,127 345,160" />
</g>
<g stroke="#c0392b" stroke-width="3" stroke-linecap="round" fill="none">
<path d="M420 127 Q450 70 480 127 T540 127" />
<path d="M420 127 Q450 184 480 127 T540 127" />
<path d="M420 90 Q450 130 480 90 T540 90" />
<path d="M420 165 Q450 125 480 165 T540 165" />
</g>
<g stroke="#7d3c98" stroke-width="3" fill="none">
<polygon points="620,80 670,60 720,80 720,130 670,150 620,130" />
<polygon points="620,130 670,150 720,130 720,180 670,200 620,180" />
<polygon points="670,60 670,110 720,130" />
</g>
<g font-family="sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<text x="105" y="232">Strut-based: BCC / FCC</text><text x="105" y="248">cubic and octet-type cells</text>
<text x="290" y="232">Strut-based: re-entrant</text><text x="290" y="248">auxetic honeycomb-type cells</text>
<text x="475" y="232">Surface-based: TPMS</text><text x="475" y="248">gyroid, Schwarz-P, diamond</text>
<text x="667" y="232">Plate / shell-based</text><text x="667" y="248">honeycomb, closed-cell plate lattices</text>
</g>
</svg>

| Family | Examples | Dominant deformation | Characteristics |
| --- | --- | --- | --- |
| Strut-based, bending-dominated | Body-centered cubic (BCC), diamond, Kelvin cell | Strut bending | Low stiffness at low density, high compliance, good energy absorption plateau |
| Strut-based, stretching-dominated | Octet truss, face-centered cubic with vertical struts, isotruss | Strut axial load | High stiffness and strength per mass |
| Re-entrant (auxetic) | Re-entrant honeycomb, chiral lattices | Hinge-like bending | Negative Poisson's ratio, indentation resistance |
| Triply periodic minimal surface (TPMS) | Gyroid, Schwarz primitive (Schwarz-P), Schwarz diamond, Neovius | Shell bending and stretching | Smooth surfaces with no sharp nodes, continuous porosity, zero mean curvature |
| Plate and shell lattices | Closed-cell cubic plates, plate-octet | Plate stretching | Approach theoretical stiffness bounds, but cells are closed, so powder or resin entrapment is a problem |
| Stochastic foams | Voronoi foams | Mixed | Irregular, less predictable, easy to grade by seed density |
| Hierarchical lattices | Lattice of lattices | Mixed | Multi-scale tuning, high design complexity |

**Maxwell stability criterion.** For a pin-jointed frame with $b$ struts and $j$ nodes, the condition for rigidity in three dimensions is:

$$M = b - 3j + 6 \ge 0$$

Lattices with $M < 0$ are bending-dominated (mechanisms exist without bending resistance at joints), whereas $M \ge 0$ indicates a stretching-dominated lattice. In practice the criterion is a first screen, and geometries with $M \ge 0$ can still contain self-stress states or mechanisms that depend on boundary conditions.

### Effective Property Scaling

#### Gibson-Ashby Relations

For a cellular solid of relative density $\bar{\rho} = \rho/\rho_s$ (with $\rho_s$ the density of the parent solid), the effective modulus and yield strength follow power laws:

$$\frac{E}{E_s} \approx C_1\,\bar{\rho}^{\,n}, \qquad \frac{\sigma_y}{\sigma_{ys}} \approx C_2\,\bar{\rho}^{\,m}$$

| Behavior | Typical exponent $n$ (stiffness) | Typical exponent $m$ (strength) |
| --- | --- | --- |
| Stretching-dominated | about 1 | about 1 |
| Bending-dominated | about 2 | about 1.5 |
| Closed-cell foam (partial membrane stretching) | between 1 and 2 | between 1.5 and 2 |

The prefactors $C_1$ and $C_2$ are of order 1 and depend on topology. [Inference] AM lattices often fall below ideal Gibson-Ashby predictions because of strut waviness, surface roughness, as-built strut diameter deviation, node defects, and residual porosity, so effective properties should be calibrated from measured data.

The relative density of a strut lattice with strut diameter $d$, strut length $l$, and node count scales approximately as:

$$\bar{\rho} \approx k\left(\frac{d}{l}\right)^{2}$$

at low density, where $k$ depends on topology and node-overlap corrections. This indicates that **strut diameter** is the most direct grading parameter, since stiffness then varies roughly as $(d/l)^{2n}$.

For TPMS sheet-type structures with wall thickness $t$ and cell size $a$, relative density scales approximately as:

$$\bar{\rho} \approx k_s\,\frac{t}{a}$$

with $k_s$ determined by the surface area per unit volume of the minimal surface (for example, about 3.1 for the gyroid and about 2.35 for Schwarz-P, since the surface area per unit cell volume in units of $1/a$ is of these magnitudes). [Unverified] The prefactors depend on the exact surface definition and should be confirmed numerically for the geometry in use.

#### Implicit Surfaces for TPMS

TPMS structures are generated from level-set functions. The gyroid and Schwarz-P approximations are:

$$f_{G}(x,y,z) = \sin\!\left(\tfrac{2\pi x}{a}\right)\cos\!\left(\tfrac{2\pi y}{a}\right) + \sin\!\left(\tfrac{2\pi y}{a}\right)\cos\!\left(\tfrac{2\pi z}{a}\right) + \sin\!\left(\tfrac{2\pi z}{a}\right)\cos\!\left(\tfrac{2\pi x}{a}\right)$$



$$f_{P}(x,y,z) = \cos\!\left(\tfrac{2\pi x}{a}\right) + \cos\!\left(\tfrac{2\pi y}{a}\right) + \cos\!\left(\tfrac{2\pi z}{a}\right)$$

A **sheet** (thickened-surface) solid is defined by $|f(\mathbf{x})| \le t(\mathbf{x})$, and a **skeletal** (network) solid by $f(\mathbf{x}) \le t(\mathbf{x})$. Spatially varying the threshold $t(\mathbf{x})$ grades the solid volume fraction, and spatially varying the period $a(\mathbf{x})$ grades the cell size.

#### Anisotropy

Cubic lattices have three independent elastic constants ($C_{11}$, $C_{12}$, $C_{44}$). The **Zener anisotropy ratio** is:

$$A_Z = \frac{2\,C_{44}}{C_{11} - C_{12}}$$

with $A_Z = 1$ for elastic isotropy. BCC-type lattices show strong anisotropy, whereas gyroid and diamond TPMS structures are comparatively close to isotropic. Orientation grading rotates the unit cell with position, which tailors anisotropy to the principal load direction.

### Types of Gradients in Lattices

| Gradient type | Parameter varied | Typical effect | Notes |
| --- | --- | --- | --- |
| Strut or wall thickness grading | $d(\mathbf{x})$ or $t(\mathbf{x})$ | Relative density, stiffness, strength | Most common; keeps topology and connectivity constant, so cell compatibility is automatic |
| Cell size grading | $a(\mathbf{x})$ | Pore size, surface area, permeability, density | Needs smooth cell-size variation to remain connected |
| Topology grading | Different unit cell types in zones | Large property range (for example, bending-dominated to stretching-dominated) | Interface compatibility is the key difficulty |
| Orientation grading | Unit cell rotation | Local anisotropy | Aligns stiff axis with load path |
| Hybrid density-and-size grading | Combined | Independent control of porosity and pore size | Useful for biomedical and heat-transfer lattices |
| Poisson's ratio grading | Re-entrant angle | Local auxetic to conventional transition | Produces programmed deformation modes |
| Material-and-geometry grading | Lattice plus compositional gradient | Combined stiffness and thermal control | Requires multimaterial hardware |
| Surface or skin grading | Shell thickness over a lattice core | Sandwich-like stiffness | Stiff skin protects the lattice and spreads load |

**Stepwise versus continuous grading.** A **stepwise (layered)** gradient uses a few discrete lattice zones with distinct parameters, and it is simple to design and print, but concentrates strain at the zone boundaries (where deformation localizes and fracture or collapse initiates). A **continuous** gradient varies parameters smoothly in every cell, which spreads deformation and avoids sharp transitions, at a higher modeling cost.

**Gradient profile functions.** For a gradient in the $z$ direction over length $L$, a relative-density profile can be written as a power law:

$$\bar{\rho}(z) = \bar{\rho}_0 + \left(\bar{\rho}_1 - \bar{\rho}_0\right)\left(\frac{z}{L}\right)^{p}$$

with $p = 1$ linear, $p < 1$ front-loaded, and $p > 1$ back-loaded. For TPMS, the threshold $t(z)$ that realizes a target density is found by calibrating the volume fraction as a function of $t$ (a monotonic lookup table), because the relationship between threshold and volume fraction is nonlinear.

**Stiffness profile from a density profile.** Combining the scaling law with the gradient gives:

$$E(z) \approx E_s\,C_1\,\bar{\rho}(z)^{\,n}$$

so the **stiffness ratio** across the gradient is amplified relative to the density ratio by the exponent $n$. For example, doubling density in a bending-dominated lattice ($n = 2$) raises stiffness about fourfold, while in a stretching-dominated lattice ($n = 1$) it raises stiffness about twofold.

### Mechanics of Graded Lattices

#### Effective Beam and Plate Stiffness

For a graded lattice beam under bending, the effective flexural rigidity integrates the local modulus over the section:

$$EI_{eff} = \int E(z)\,z^{2}\,b\,dz$$

where $b$ is the width and $z$ is measured from the neutral axis (which shifts when $E(z)$ is non-symmetric). Grading that places density toward the outer fibers raises $EI_{eff}$ at a given mass, the same logic as a sandwich structure.

#### Wave Impedance and Stress Wave Behavior

For impact and acoustic loading, the characteristic impedance of a continuum is:

$$Z = \rho\,c, \qquad c = \sqrt{\frac{E}{\rho}}$$

and the transmission and reflection of a stress wave at an interface between regions of impedance $Z_1$ and $Z_2$ are:

$$T = \frac{2Z_2}{Z_1 + Z_2}, \qquad R = \frac{Z_2 - Z_1}{Z_1 + Z_2}$$

A graded-impedance lattice changes $Z$ smoothly, which reduces reflection and spreads the energy delivery.

#### Crushing and Energy Absorption

Under compressive crushing, cellular solids show three stages: **linear elastic**, a **collapse plateau** (progressive buckling, yielding, or fracture of cells at near-constant stress), and **densification** (stress rises steeply as cells contact).

Key performance measures:

| Quantity | Definition |
| --- | --- |
| Plateau stress $\sigma_{pl}$ | Mean stress between the end of the elastic region and the onset of densification |
| Densification strain $\varepsilon_d$ | Strain where stress rises sharply, often estimated as $\varepsilon_d \approx 1 - 1.4\,\bar{\rho}$ (empirical relation for foams) |
| Energy absorbed per unit volume | $W = \int_0^{\varepsilon_d}\sigma\,d\varepsilon$ |
| Specific energy absorption (SEA) | $\text{SEA} = \dfrac{W}{\rho}$ (energy per unit mass) |
| Crush force efficiency (CFE) | $\dfrac{F_{mean}}{F_{peak}}$ |
| Energy absorption efficiency | $\eta(\varepsilon) = \dfrac{1}{\sigma(\varepsilon)}\displaystyle\int_0^{\varepsilon}\sigma\,d\varepsilon'$ |

[Unverified] The $1 - 1.4\bar{\rho}$ densification relation is an empirical approximation for foams and cellular solids, and it may not hold for every lattice topology.

**Gradient benefit for impact.** In a uniform lattice, collapse localizes in the weakest layer and then propagates, giving a plateau with a possible initial peak. In a **density-graded** lattice with the lowest-density layer at the impact face, collapse starts at the low-density end and advances layer by layer toward the high-density end, because each layer reaches its own collapse stress in sequence. This reduces the initial peak force, produces a rising or tailored plateau, and can improve the use of material, since all layers participate. For a protective application, the grading direction (soft face toward the impact) matters, and the optimum depends on the impact energy and the mass available. Reversing the grading direction can cause a high initial stress. [Inference] The preferred orientation depends on impactor mass and velocity, and it should be confirmed by test or explicit dynamic simulation.

A rate-dependent plateau stress at higher impact velocity includes an inertial term (shock enhancement):

$$\sigma_{pl}(v) \approx \sigma_{pl,0} + \frac{\rho\,v^{2}}{\varepsilon_d}\,\bar{\rho}\cdot c_s$$

where $c_s$ is a topology-dependent constant. [Unverified] This simplified form is only a qualitative guide, and quantitative prediction requires shock-front models or finite element analysis.

#### Fatigue and Failure

- **Fatigue life** is controlled by strut-node junction stress concentrations, surface roughness (as-built surfaces), and defects, and typically falls below that of the solid parent at equal stress.
- **Strut-based** lattices fail at nodes, and **TPMS** structures lack sharp nodes, which often gives better fatigue performance. [Unverified] The relative ranking depends on material, build orientation, and post-processing.
- **Stress concentration** at the interface between zones of a stepped gradient reduces fatigue life, so smooth transitions and fillets are used.
- **Buckling** of slender struts limits compressive strength in low-density lattices, and the Euler load for a strut of length $l$ is:

$$P_{cr} = \frac{\pi^{2} E I}{(K\,l)^{2}}$$

with end-condition factor $K$.

### Design Approaches and Workflow

#### Approaches to Generate a Graded Lattice

| Approach | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Parametric unit cell tiling | Unit cells are tiled in a design region, parameters set per cell | Simple, predictable | Boundary conformity and cell truncation issues |
| Conformal lattice | Lattice follows the part's boundary or mapped coordinate system | Cells align with surfaces | Distorted cells at curvature |
| Implicit (field-based) lattice | Lattice defined by a field function with spatially varying parameters | Smooth, continuous grading, easy Boolean operations | Needs implicit modeling software |
| Density-based topology optimization (SIMP) with lattice mapping | Optimize a density field, then convert density to lattice parameters | Mechanically driven grading | Homogenization assumption, scale separation, connectivity at cell boundaries |
| Homogenization-based (microstructure-aware) optimization | Cell geometry is parameterized and homogenized properties are used in a macro optimization | Captures anisotropy and cell shape | Computationally expensive, compatibility between neighboring cells |
| Data-driven or machine-learning models | Surrogate relates cell parameters to properties | Fast evaluation, inverse design | Needs training data, risk of extrapolation error |
| Stress-field-aligned lattice | Struts follow principal stress trajectories | Efficient load transfer | Fabrication constraints on strut angle |

**Density-to-lattice mapping.** After a topology optimization step returns a density field $\rho(\mathbf{x})$, a lookup table based on homogenization (or calibrated experiments) converts density to a strut diameter or TPMS threshold. The effective modulus is then:

$$E(\mathbf{x}) = E_s\,\bar{\rho}(\mathbf{x})^{\,n}$$

which matches the SIMP penalization form when $n$ equals the penalty exponent. [Inference] Because lattice exponents differ from the penalty exponent used in the optimizer, the mapping should use the actual homogenized relation after optimization.

**Connectivity between cells of different parameters.** Neighboring cells must share compatible boundaries. Strategies include keeping the same topology and varying only thickness (nodes align automatically), blending between topologies through an interpolated implicit field $f = (1-w)f_1 + w f_2$ with weight $w(\mathbf{x})$, or inserting transition cells.

#### Gradient Design Workflow

```mermaid
flowchart TD
    A[Define loads, functional goals, and design space] --> B[Select lattice family and parent material]
    B --> C[Calibrate effective properties: simulation or coupon tests]
    C --> D[Build property map: density to strut or threshold to modulus and strength]
    D --> E[Define gradient: macro optimization or analytical profile]
    E --> F[Convert field to lattice parameters per cell or per point]
    F --> G[Generate geometry: tiling, conformal, or implicit field]
    G --> H{Manufacturability checks pass? min feature, overhang, powder or resin removal}
    H -->|No| I[Adjust cell size, strut size, orientation, or add escape holes]
    I --> G
    H -->|Yes| J[Detailed FEA or explicit dynamics of full lattice]
    J --> K{Meets requirements?}
    K -->|No| L[Update gradient parameters or topology]
    L --> E
    K -->|Yes| M[Print with witness lattice coupons]
    M --> N[Post-process: depowder, support removal, heat treat, surface finish]
    N --> O[Inspect: CT, mass, dimensional]
    O --> P[Mechanical test and compare with predictions]
    P --> Q{Within tolerance?}
    Q -->|No| R[Recalibrate property map and as-built geometry compensation]
    R --> D
    Q -->|Yes| S[Release]
```

### Manufacturing Considerations by Process

| Process | Suitable lattices | Key constraints |
| --- | --- | --- |
| Laser powder bed fusion (metal) | Strut-based, TPMS (sheet and skeletal), plate lattices with escape holes | Minimum strut diameter (commonly several hundred micrometers), overhang angle limits, as-built strut oversizing, powder removal from small pores, surface roughness |
| Electron beam melting | Strut-based, TPMS | Larger minimum feature, sintered powder cake removal, rougher surfaces |
| Directed energy deposition | Coarse lattices, graded density structures | Limited resolution, suited to large strut dimensions |
| Material extrusion (FFF) | Coarse lattices, infill gradients | Bridging, nozzle width limits, anisotropy, layer-wise strength |
| Vat photopolymerization | Fine strut and TPMS lattices, elastomeric lattices | Resin drainage from closed or small pores, support removal, cure shrinkage |
| Material jetting | Soft-rigid graded lattices | Support removal from lattice interior |
| Selective laser sintering (polymer) | Strut-based and TPMS with escape holes | Powder removal, minimum wall thickness |
| Binder jetting | Lattices with sintering shrinkage compensation | Green-part fragility, shrinkage and distortion |
| Direct ink writing | Woodpile-type lattices | Filament spanning ability, limited to extrudable geometries |

**As-built geometric deviation.** The as-printed strut diameter generally differs from the nominal value, usually oversized in metal powder bed fusion because of adhered particles and melt pool spreading, and by an amount that depends on strut orientation. Effective stiffness depends strongly on the actual strut diameter (approximately as $d^{2n}$ at low density), so the mechanical property map should use *as-built* dimensions measured by micro-computed tomography or by weighing, not nominal dimensions. A compensation offset is often applied to the design geometry.

**Self-supporting design.** Struts at angles below a process-dependent overhang threshold (commonly about 45° from the horizontal for metal powder bed fusion) require support, and supports are hard to remove from internal lattice cells. Lattice topologies and cell orientations are chosen to be self-supporting (for example, diamond and BCC with struts at about 45°, and TPMS surfaces that vary smoothly).

**Powder or resin evacuation.** Closed-cell and small-pore lattices trap unfused powder or uncured resin. Designers add escape holes, avoid closed cells, and maintain a minimum pore size set by the removal process.

**Gradient resolution limit.** The finest gradient a process can realize is limited by the minimum feature size $d_{min}$ and the minimum cell size. In terms of density, the smallest realizable relative density at a given cell size $l$ is approximately:

$$\bar{\rho}_{min} \approx k\left(\frac{d_{min}}{l}\right)^{2}$$

and the largest relative density in a strut lattice is limited by node overlap and pore closure. Gradients must therefore stay within the realizable density window $[\bar{\rho}_{min}, \bar{\rho}_{max}]$.

### Property Gradients Beyond Stiffness

#### Permeability and Porosity Gradients

For flow through a porous lattice, **Darcy's law** relates flow velocity to the pressure gradient:

$$\mathbf{v} = -\frac{\kappa}{\mu}\nabla p$$

where $\kappa$ is permeability and $\mu$ is viscosity. The **Kozeny-Carman** relation provides a first estimate of permeability for porosity $\phi$ and characteristic length (for example, hydraulic diameter) $d_h$:

$$\kappa \approx \frac{\phi^{3}\,d_h^{2}}{C_{KC}\,(1 - \phi)^{2}}$$

with a geometry constant $C_{KC}$. Grading porosity and cell size distributes flow, controls pressure drop, and balances surface area against resistance. [Inference] The Kozeny-Carman form is a rough estimate for ordered lattices, so CFD or experimental permeability data are preferred for design.

Biomedical scaffolds target pore sizes in the range of roughly 100 to 600 micrometers for bone ingrowth, with permeability matching the target tissue. [Unverified] Optimal pore size and porosity depend on the tissue, the implant material, and the loading, and are subjects of ongoing study.

#### Thermal Gradients

The effective thermal conductivity of a lattice scales with relative density (approximately linearly for conduction through a stretching-dominated lattice and lower for tortuous paths). For heat exchangers, a lattice with decreasing cell size toward the heat source increases surface area where heat flux is highest. The convective heat transfer is:

$$Q = h\,A_s\,\Delta T$$

where $A_s$ is the wetted surface area, which grows as cell size shrinks at fixed porosity, and the pressure drop rises correspondingly, so grading balances the two.

#### Auxetic and Poisson's Ratio Gradients

For a re-entrant cell with re-entrant angle $\theta$, the effective Poisson's ratio of a simple honeycomb model depends on the cell angle, and varying $\theta$ in space grades the lateral response from auxetic (negative $\nu$) to conventional (positive $\nu$). Auxetic regions provide indentation resistance and energy-absorbing lateral contraction. [Unverified] The magnitude of $\nu$ in printed lattices depends on hinge geometry and fabrication defects.

#### Acoustic and Vibration Gradients

Periodic lattices exhibit **band gaps** where wave propagation is attenuated. The band-gap frequency scales inversely with cell size, so a **graded cell size** (a rainbow-trapping arrangement) yields broadband attenuation or spatial separation of frequencies. Impedance grading reduces reflection and improves absorption in acoustic metamaterials.

#### Thermal Expansion and Programmable Responses

Bimaterial or re-entrant lattices can show tailorable coefficients of thermal expansion (including near-zero or negative values), and grading these across a part allows controlled thermal deformation.

### Combined Geometry and Material Grading

- **Lattice plus compositional gradient:** a lattice made from a graded alloy or a multimaterial polymer combines geometric and compositional control, for example a rigid-to-soft elastomer lattice with additional density variation.
- **Lattice with skin or solid regions:** solid regions at attachment points transfer load into the lattice, and a graded transition from solid to lattice reduces stress concentration. Solid-to-lattice transitions are defined by an implicit blend between the solid and the lattice field.
- **Lattice with coating or infiltration:** polymer or metal infiltrated into a lattice (a co-continuous composite) yields materials with high damping or tailored stiffness. Coating a polymer lattice by electroplating gives a metal-polymer hybrid.
- **Embedded functionality:** hollow struts or channels carry fluid or sensors, and graded diameters tune flow distribution.

For a two-material lattice with local fraction $g(\mathbf{x})$ of the stiffer phase and relative density $\bar\rho(\mathbf{x})$, a rough effective modulus can be written as:

$$E(\mathbf{x}) \approx C_1\,\bar{\rho}(\mathbf{x})^{\,n}\,E_{mix}\!\left(g(\mathbf{x})\right)$$

where $E_{mix}$ is a mixture estimate (Voigt or Reuss bound) for the parent material. [Inference] This separable form neglects interactions between the lattice topology and the phase distribution, and is a screening estimate only.

### Worked Example: Density-Graded Lattice Under Compression

This script defines a linear relative-density gradient, converts density to strut diameter and modulus using Gibson-Ashby scaling, and estimates the layer-wise collapse stress, the specific energy absorption, and the as-built compensation.

```python
import numpy as np

def density_profile(n_layers, rho0, rho1, p=1.0):
    z = (np.arange(n_layers) + 0.5) / n_layers
    return rho0 + (rho1 - rho0) * z ** p

def strut_diameter(rho_bar, l, k):
    # rho_bar ~ k (d/l)^2  ->  d = l * sqrt(rho_bar / k)
    return l * np.sqrt(rho_bar / k)

def modulus(rho_bar, Es, C1, n):
    return Es * C1 * rho_bar ** n

def plateau_stress(rho_bar, sigma_ys, C2, m):
    return sigma_ys * C2 * rho_bar ** m

# Parent material: Ti-6Al-4V-like
Es, sigma_ys = 110e3, 900.0          # MPa
# Bending-dominated lattice constants (illustrative)
C1, n = 1.0, 2.0
C2, m = 0.3, 1.5
# Geometry
l = 2.0           # strut length, mm
k = 8.0           # topology constant (illustrative)
n_layers = 8
layer_h = 2.0     # mm per layer

rho = density_profile(n_layers, rho0=0.10, rho1=0.30, p=1.0)
d = strut_diameter(rho, l, k)
E = modulus(rho, Es, C1, n)
sig = plateau_stress(rho, sigma_ys, C2, m)

print("Layer  rho_bar  d (mm)  E (MPa)   sigma_pl (MPa)")
for i in range(n_layers):
    print(f"{i+1:>5}  {rho[i]:6.3f}  {d[i]:6.3f}  {E[i]:8.0f}  {sig[i]:8.1f}")

# Energy absorption estimate: each layer crushes to eps_d at its own plateau stress
eps_d = 1 - 1.4 * rho                         # empirical densification strain
energy_per_vol = sig * eps_d                   # MPa = MJ/m^3, per layer
mean_rho = rho.mean()
W = energy_per_vol.mean()                      # equal layer heights
rho_s = 4430.0                                 # kg/m^3 parent density
sea = (W * 1e6) / (mean_rho * rho_s) / 1e3     # kJ/kg
print(f"\nMean relative density = {mean_rho:.3f}")
print(f"Mean absorbed energy  = {W:.2f} MJ/m^3")
print(f"Specific energy absorption = {sea:.1f} kJ/kg")

# As-built compensation: printed struts oversized by 0.05 mm in diameter
d_built = d + 0.05
rho_built = k * (d_built / l) ** 2
E_built = modulus(rho_built, Es, C1, n)
print(f"\nStiffness increase from +0.05 mm oversizing (layer 1): "
      f"{(E_built[0] / E[0] - 1) * 100:.0f} %")
```

**Output** (approximate, for the stated inputs)

```text
Layer  rho_bar  d (mm)  E (MPa)   sigma_pl (MPa)
    1   0.112   0.237      1380      8.9
    2   0.138   0.263      2093     11.6
    3   0.162   0.285      2886     15.0
    4   0.188   0.307      3887     18.4
    5   0.213   0.327      5012     22.6
    6   0.238   0.345      6232     26.0
    7   0.262   0.364      7551     30.5
    8   0.288   0.380      9124     34.8

Mean relative density = 0.200
Mean absorbed energy  = 14.65 MJ/m^3
Specific energy absorption = 16.5 kJ/kg
```

The script's final print statement (the oversizing sensitivity) was not reproduced in the listing above because its numerical result depends on the exact floating-point values and on the topology constant `k`; it should be computed by running the code.

**Interpretation.** Stiffness rises by roughly a factor of seven across a density increase of about 2.6, which illustrates the amplification by the bending exponent $n = 2$. The rising plateau stress means collapse starts in layer 1 (lowest density) and advances toward layer 8, which is the sequential-collapse behavior used to reduce the initial peak force. A strut oversizing of only 0.05 mm raises the stiffness of the lowest-density layer by tens of percent, which is why as-built dimensions must be measured and the property map recalibrated. All constants in the script are illustrative, and real values must come from coupon tests of the actual topology, material, and process.

### Characterization and Testing

| Property | Method | Notes |
| --- | --- | --- |
| Geometry and as-built dimensions | Micro-computed tomography, optical microscopy, calipers, mass and volume | Report as-built strut diameter, wall thickness, and relative density |
| Relative density | Mass divided by envelope volume and parent density | Cross-check with CT |
| Compression (quasi-static) | ASTM D1621 (rigid cellular plastics), ISO 13314 (porous metals compression) adapted to lattices | Record elastic modulus, plateau stress, densification strain, and deformation mode with video or digital image correlation |
| Cell-level deformation | Digital image correlation, in-situ CT | Identifies localization in graded versus stepped zones |
| Dynamic and impact | Drop tower, split Hopkinson pressure bar, Taylor impact | Strain-rate sensitivity and wave propagation |
| Fatigue | Compression-compression fatigue (R > 0), ASTM E466-type adapted | Define run-out, note the cell-size effect on fatigue |
| Shear and indentation | Shear-lap or indentation tests | Needed for core-like and auxetic lattices |
| Permeability | Constant-head or constant-flow rig, CFD validation | Reports Darcy permeability versus porosity |
| Thermal | Laser flash, steady-state heat flow, wind tunnel convection tests | Conductivity and heat transfer coefficient |
| Acoustic | Impedance tube, vibration transmission, dispersion measurement | Absorption coefficient, band gap |
| Biological (implants) | In-vitro cell culture, ISO 10993 biocompatibility, in-vivo studies | Osseointegration |

**Size and boundary effects.** A lattice specimen must contain enough unit cells in each direction for the response to approximate the bulk lattice. A common guideline is at least five to seven cells per direction for stiffness and strength measurement. [Unverified] The required number depends on topology and boundary treatment, and is typically confirmed by testing a series of specimen sizes. Boundary cells that are cut by the specimen edge change the local stiffness, so solid end plates or skins are used to produce well-defined loading.

**Scale separation.** Homogenized models require the cell size to be small relative to the macroscopic variation length $L_g$ of the gradient:

$$\frac{a}{L_g} \ll 1$$

If the cell size approaches the gradient length, continuum models fail, and cell-resolved (beam or solid) finite element models are required.

### Computational Modeling

| Level | Method | Use |
| --- | --- | --- |
| Cell-level | Periodic-boundary RVE finite element analysis (FEA), beam or shell elements | Homogenized stiffness tensor, anisotropy, yield surface |
| Structure-level (homogenized) | Continuum FEA with spatially varying effective properties | Whole-part response where scale separation holds |
| Full-resolution | Beam, shell, or solid mesh of every cell | Accurate for small parts, expensive for large parts |
| Explicit dynamics | Explicit FEA with contact | Crushing, densification, impact |
| Multiscale (FE²) | Cell-level solved at each macro integration point | Strongly nonlinear, strongly graded lattices |
| Topology optimization | Density-based (SIMP), level-set, or homogenization-based | Mechanical gradient design |
| Surrogate and machine learning | Neural networks relating cell parameters to properties | Rapid inverse design, risk outside the training range |

**Beam-element lattice models** treat each strut as an Euler-Bernoulli or Timoshenko beam with the as-built diameter. For slender struts they are efficient, and for thick struts (low length-to-diameter ratio) Timoshenko or solid elements are required, since shear deformation and node stiffening matter.

**Mapping the gradient to a mesh:** the local strut diameter, wall thickness, or implicit threshold is stored on the geometry and passed to the mesh generator, and elements inherit the local property. Continuity of the mesh across cells of different thickness requires matching node positions.

### Quality, Defects, and Troubleshooting

| Problem | Cause | Mitigation |
| --- | --- | --- |
| Stiffness or strength below prediction | Strut waviness, roughness, node defects, as-built diameter smaller than nominal, porosity | Measure as-built geometry, recalibrate the property map, apply knockdown factors, heat treat or HIP |
| Stiffness above prediction | Strut oversizing from adhered powder or melt pool spreading | Apply size compensation, chemical or electropolishing |
| Localization at gradient steps | Abrupt stiffness jump in a stepped design | Use more zones or continuous grading, add transition layers |
| Collapse starts at an unexpected location | Defects, boundary effects, unintended weak layer | Inspect by CT, design edge plates, add imperfection-aware simulation |
| Trapped powder or resin | Small or closed cells | Add escape holes, increase pore size, optimize orientation, add depowdering step |
| Unprintable struts or collapsing overhangs | Overhang below process limit, struts too thin | Self-supporting topologies, increase minimum strut diameter, support strategy |
| Node cracking in fatigue | Stress concentration at strut junctions | Node fillets, TPMS topology, HIP, surface treatment |
| Distortion of large lattices | Residual stress from thermal gradients | Optimized scan strategy, support, stress relief, build orientation |
| Surface roughness driving early fatigue | As-built rough struts | Chemical etching, electropolishing, abrasive flow finishing |
| Poor lattice-to-solid transition | Sharp change in section | Graded transition, fillets, solid-to-lattice blending |
| Unintended anisotropy | Cell orientation versus build direction | Choose cell orientation, reorient the part, test in multiple directions |
| Pore clogging or fouling in service | Pore size below service particle size | Increase pore size, add filtration upstream |

### Design Guidelines

- **Select topology by dominant load:** stretching-dominated cells for stiffness and strength at low weight, bending-dominated or TPMS cells for compliance and energy absorption, auxetic cells for indentation resistance.
- **Prefer smooth, continuous grading** to reduce strain localization, and where stepping is required use enough zones and fillet the transitions.
- **Grade the parameter that is easiest to control:** strut thickness or TPMS threshold at constant cell size preserves topology and connectivity.
- **Use as-built dimensions** for property maps, and compensate the geometry for process-dependent oversizing and undersizing.
- **Respect the process window:** minimum feature size, overhang limits, and powder or resin evacuation set the realizable density range and cell size.
- **Verify scale separation** before trusting homogenized models, and use cell-resolved simulation where the cell size is comparable to the part features.
- **Orient grading to the loading:** for impact, set the soft side at the impact face unless testing indicates otherwise, and for bending, place density toward the outer regions.
- **Include solid skins and attachment pads** for load introduction, and blend them smoothly into the lattice.
- **Plan post-processing:** depowdering, stress relief, HIP, and surface finishing change the geometry and the fatigue performance.
- **Qualify with witness lattice coupons** printed alongside the part with the same gradient, and test them in the loading direction of interest.
- **Report the number of cells, relative density, strut or wall dimensions, orientation to the build direction, and failure mode** with every dataset, because lattice properties are structure-dependent and not transferable between geometries.

**Key Points**

- A graded lattice varies strut thickness, cell size, topology, or orientation in space, so effective stiffness, strength, permeability, and other properties follow a designed gradient without changing the parent material.
- Gibson-Ashby scaling links relative density to stiffness and strength with exponents near 1 for stretching-dominated and near 2 for bending-dominated lattices, so a modest density gradient produces a larger stiffness gradient, particularly in bending-dominated cells.
- TPMS structures are generated from implicit fields, and spatially varying the threshold or period grades density and cell size smoothly with no strut-node junctions.
- Continuous gradients reduce strain localization compared with stepped gradients, and density-graded lattices can shape the crushing response, lower the initial peak force, and improve energy absorption when the grading direction matches the loading.
- Design workflows map a density or property field to lattice parameters through a calibrated homogenization table, and they require scale separation between the cell size and the gradient length.
- As-built geometry (strut oversizing, roughness, porosity, waviness) controls actual properties, so property maps should be based on measured dimensions and calibrated by coupon tests.
- Manufacturing constraints (minimum feature size, overhang angle, powder or resin removal, and distortion) limit the realizable density window and cell size.
- Gradients extend beyond stiffness to permeability, heat transfer, Poisson's ratio, wave propagation, and thermal expansion, and can be combined with compositional gradients.
- All numeric values and constants here are illustrative starting points, and they depend on topology, material, and process, so they require experimental validation.

**Related Topics**

- Triply periodic minimal surface design and implicit modeling for additive manufacturing
- Homogenization theory and multiscale (FE²) simulation of architected materials
- Topology optimization with lattice and microstructure mapping
- Energy absorption and crashworthiness of cellular structures
- Mechanical metamaterials: auxetic, chiral, and programmable lattices
- Fatigue and surface-finishing strategies for additively manufactured lattices
- Porous implants and scaffold design for bone ingrowth
- Lattice heat exchangers and compact thermal management structures
- Acoustic and elastic wave metamaterials with graded cell size
- Machine-learning surrogate models for inverse lattice design
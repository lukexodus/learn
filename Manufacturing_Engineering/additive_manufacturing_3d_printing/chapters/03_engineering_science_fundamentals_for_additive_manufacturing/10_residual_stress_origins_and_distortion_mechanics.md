## Residual Stress Origins and Distortion Mechanics


### Overview

Residual stress is the self-equilibrated stress that remains in a body after all external loads and thermal gradients have been removed. In Additive Manufacturing (AM), particularly metal Powder Bed Fusion (PBF-LB/M, PBF-EB/M) and Directed Energy Deposition (DED), residual stresses arise because material is deposited layer by layer under extreme, localized, and cyclic thermal loading. When these stresses exceed the local yield strength, they cause plastic deformation; when they are released by removing the part from the baseplate or by removing supports, they cause macroscopic distortion, cracking, delamination, or build failure (recoater collision).

**Key Points**

- Residual stress is a *self-equilibrating* field: the integral of stress over any cross-section, and the associated moments, must vanish in the absence of external loads.
- The dominant source in metal AM is **non-uniform plastic deformation caused by steep thermal gradients** during rapid heating and cooling.
- Distortion is the geometric manifestation of residual stress relief; stress that cannot be relieved remains locked in the part and affects fatigue, fracture, stress-corrosion cracking, and dimensional stability.
- Typical magnitudes in as-built metal PBF parts can approach a substantial fraction of the material yield strength, and locally reach or exceed it. [Inference] Exact values depend on material, scan strategy, preheating, geometry, and measurement method, and vary widely between studies.

---

### Classification of Residual Stresses

Residual stresses are classified by the length scale over which they equilibrate:

| Type | Length scale | Origin | Relevance in AM |
| --- | --- | --- | --- |
| Type I (macro) | Part or component scale (mm to m) | Thermal gradients, constraint by baseplate, geometry | Drives distortion, cracking, delamination |
| Type II (micro) | Grain scale (µm to tens of µm) | Elastic/thermal anisotropy between grains, phase differences | Affects local yielding, microcracking |
| Type III (sub-micro) | Atomic scale (nm) | Dislocations, point defects, solute clusters | Affects hardening, recovery, recrystallization behavior |

Macro (Type I) stresses dominate distortion behavior and are the principal focus of process-scale modeling and mitigation.

---

### Thermomechanical Fundamentals

#### Thermal Strain and Constitutive Decomposition

The total strain increment in a thermo-elasto-plastic material is decomposed as:

$$d\varepsilon_{total} = d\varepsilon_{e} + d\varepsilon_{p} + d\varepsilon_{th} + d\varepsilon_{tr} + d\varepsilon_{cr}$$

where the terms are elastic, plastic, thermal, transformation (solid-state phase change), and creep strains. The thermal strain for an isotropic material is:

$$\varepsilon_{th} = \alpha(T)\,(T - T_{ref})$$

with coefficient of thermal expansion $\alpha(T)$ and reference temperature $T_{ref}$. The elastic stress follows Hooke's law:

$$\boldsymbol{\sigma} = \mathbf{C}(T) : \left(\boldsymbol{\varepsilon}_{total} - \boldsymbol{\varepsilon}_{p} - \boldsymbol{\varepsilon}_{th} - \boldsymbol{\varepsilon}_{tr}\right)$$

where $\mathbf{C}(T)$ is the temperature-dependent elastic stiffness tensor.

#### Yield Criterion

Plastic flow typically follows von Mises yielding with a temperature-dependent yield strength $\sigma_y(T)$:

$$\sigma_{vm} = \sqrt{\tfrac{3}{2}\,\mathbf{s}:\mathbf{s}} \le \sigma_y(T)$$

where $\mathbf{s}$ is the deviatoric stress tensor. Since $\sigma_y$ drops sharply with temperature, material near the melt pool yields in compression during heating, and then develops tensile residual stress on cooling.

---

### Origins of Residual Stress in AM

#### 1. Temperature Gradient Mechanism (TGM)

The TGM is the canonical explanation for residual stress in laser-based PBF and DED (Mercelis and Kruth).

1. The laser rapidly heats the top surface. The heated zone tries to expand but is restrained by the cooler underlying material.
2. The restrained expansion produces **compressive** stress in the heated zone, which exceeds the hot yield strength and causes **compressive plastic strain**.
3. On cooling, the plastically compressed zone tries to contract to a length shorter than its original. The surrounding material resists this contraction.
4. The zone ends up in **tensile** residual stress at the top surface, balanced by compression underneath.

```mermaid
flowchart TD
    A["Laser heats surface layer"] --> B["Expansion restrained by cold substrate"]
    B --> C["Compressive stress exceeds hot yield strength"]
    C --> D["Compressive plastic strain accumulates"]
    D --> E["Cooling and contraction"]
    E --> F["Contraction restrained by surrounding material"]
    F --> G["Tensile residual stress at top, compression below"]
    G --> H["Bending moment and distortion when released"]
```

A simplified first-order estimate of the residual stress in a fully constrained, yielded region is bounded by the yield strength at room temperature:

$$\sigma_{res} \lesssim \sigma_y(T_{room})$$

and the thermal strain mismatch scale is:

$$\Delta\varepsilon \approx \alpha\,\Delta T$$

For example, a constrained temperature drop $\Delta T = 1000$ K with $\alpha = 1.6\times10^{-5}\,\mathrm{K^{-1}}$ gives $\Delta\varepsilon \approx 0.016$, which is far above typical elastic strain limits (around 0.002 to 0.005), confirming that plastic accommodation is unavoidable.

#### 2. Cool-Down Phase Mechanism (CDM)

Dominant when the melt pool is sufficiently large relative to the layer, as in DED or at high energy input. Each newly solidified layer contracts on cooling while attached to the already-cooled, stiffer material below. The upper layer shrinks and is held in tension by the substrate; the substrate is correspondingly put in compression. CDM primarily produces tensile stress in the newly added layers and is cumulative with height.

#### 3. Constraint from Baseplate and Supports

The baseplate is thick and cooler, and is rigidly clamped. Contraction of the solidified part against this constraint produces:

- High tensile stresses at the part-baseplate interface.
- Out-of-plane bending when the part is cut off or supports are removed.
- Risk of delamination and support fracture.

#### 4. Layer-by-Layer Accumulation and Thermal Cycling

Each new layer reheats underlying layers through conduction, generating repeated heating and cooling cycles. The consequences are:

- **In-situ stress relaxation** at high temperature (intrinsic heat treatment), which can reduce stress in lower layers.
- **Cyclic plasticity** that can redistribute or ratchet stress.
- Cumulative stress gradients through the build height. [Inference] The resulting profile is typically a tensile near-surface region with compression in the interior, but the profile is build-specific.

#### 5. Solid-State Phase Transformations

Volumetric changes accompany transformations such as martensitic or bainitic formation in steels and the $\beta \rightarrow \alpha'$ transformation in Ti-6Al-4V. Transformation strain $\varepsilon_{tr}$ and transformation plasticity modify the stress state. Martensite formation in low-carbon and tool steels expands the lattice, which can partially offset thermal contraction stresses and reduce tensile residual stress in the transformed region. [Inference] Net effect depends on transformation temperature relative to the cooling history and on constraint conditions.

#### 6. Compositional and Microstructural Gradients

- Chemical segregation and microsegregation cause local variation in $\alpha$, yield strength, and transformation temperature.
- Crystallographic texture produces anisotropic stiffness and thermal expansion, creating Type II stresses.
- Multi-material builds introduce coefficient of thermal expansion mismatch at interfaces:

$$\sigma_{mismatch} \approx \frac{E\,(\alpha_1 - \alpha_2)\,\Delta T}{1-\nu}$$

where $E$ is Young's modulus and $\nu$ is Poisson's ratio (biaxial constraint form).

#### 7. Process-Induced Sources

- **Rapid solidification shrinkage** in the melt pool (typical solidification shrinkage of a few percent by volume for many metals).
- **Keyhole and pore formation**, which create local stress concentrations.
- **Polymer PBF and material extrusion:** crystallization shrinkage in semi-crystalline polymers, and differential cooling between layers in FFF/FDM, produce warping analogous to metal residual stress distortion.

---

### Stress Evolution Through the Build

```mermaid
flowchart LR
    S1["Build start<br/>Part fixed to baseplate"] --> S2["Layer deposition<br/>Local TGM plasticity"]
    S2 --> S3["Thermal cycling<br/>Reheating of prior layers"]
    S3 --> S4["Build complete<br/>Cool to room temperature"]
    S4 --> S5["Stress-relief heat treatment<br/>while on baseplate"]
    S5 --> S6["Removal from baseplate<br/>EDM wire cut"]
    S6 --> S7["Elastic springback<br/>Final distortion"]
```

**Key Points**

- Stress state is established during the build, but **distortion is largely revealed at release** (baseplate cut-off, support removal).
- Stress-relief heat treatment *before* part removal is standard practice for many metal PBF parts because it reduces the magnitude of springback upon release.

---

### Distortion Mechanics

#### Distortion as Stress Release

When constraints are removed, the stored elastic strain energy redistributes until equilibrium is restored. The deformation is governed by equilibrium of the released stress field:

$$\nabla\cdot\boldsymbol{\sigma}=0 \quad \text{in } \Omega,\qquad \boldsymbol{\sigma}\cdot\mathbf{n}=0 \quad \text{on free surfaces}$$

The resulting displacement field $\mathbf{u}$ satisfies the compatibility and elasticity equations using the **inherent strain** as the eigenstrain source.

#### Bending Distortion of a Layered Section

A widely used engineering estimate for cantilever-type distortion after baseplate removal uses beam theory. For a part with a residual stress distribution $\sigma(z)$ through thickness $h$, the equilibrium requirements are:

$$\int_{0}^{h}\sigma(z)\,dz = 0,\qquad \int_{0}^{h}\sigma(z)\,z\,dz = 0$$

If the released section has a net bending moment, the resulting curvature is:

$$\kappa = \frac{M}{E I}$$

where $M$ is the released moment per unit width, $E$ the modulus, and $I$ the second moment of area of the section. For a thin strip that is stress-relieved by a moment $M = \int \sigma(z)\,z\,dz$, the tip deflection of a cantilever of length $L$ is:

$$\delta \approx \frac{\kappa L^2}{2}$$

**Example: Cantilever Bracket Release**

A 2 mm thick, 50 mm long Ti-6Al-4V cantilever retains a through-thickness stress gradient with a released moment of $M = 0.02$ N (per unit width, N·mm/mm). Using $E \approx 110$ GPa and a unit-width cross-section with $I = h^3/12 = 8/12 = 0.667\ \mathrm{mm^3}$:

$$\kappa = \frac{M}{EI} = \frac{0.02\ \mathrm{N}}{(1.1\times10^{5}\ \mathrm{N/mm^2})(0.667\ \mathrm{mm^3})} \approx 2.7\times10^{-7}\ \mathrm{mm^{-1}}$$



$$\delta \approx \frac{\kappa L^2}{2} = \frac{(2.7\times10^{-7})(2500)}{2} \approx 3.4\times10^{-4}\ \mathrm{mm}$$

**Output (illustrative, hypothetical input values):** a tip deflection of about 0.3 µm, which is negligible. The example demonstrates how strongly the result scales with $M$; realistic as-built moments are far larger, and real parts show deflections of tenths of a millimeter or more. [Unverified] The input moment here is chosen for arithmetic demonstration and does not represent a measured stress state.

#### Distortion Modes

| Mode | Description | Typical cause |
| --- | --- | --- |
| Bending / warping | Curvature of plates and thin sections, often upward at edges | Top-layer tension, bottom-layer compression |
| Shrinkage | Overall contraction in-plane | Thermal and solidification contraction |
| Twisting | Rotation about build axis | Asymmetric geometry or scan strategy |
| Delamination | Layer separation at interfaces | Tensile stress exceeding interlayer bond strength |
| Support failure | Fracture or tearing of supports | High stress at support-part interface |
| Cracking | Hot cracking, cold cracking, strain-age cracking | Tensile stress plus susceptible microstructure (high-γ′ Ni alloys, some Al alloys) |
| Recoater collision | Part edges curl above powder layer | Upward warping exceeding layer thickness |

#### Geometric Sensitivity

- **Large flat surfaces** accumulate high in-plane stress and curl at edges.
- **Sharp corners and abrupt section changes** concentrate stress.
- **Thin-walled, high-aspect-ratio** features deflect easily because of low bending stiffness.
- **Overhangs**: poor heat conduction (heat accumulates in powder-supported regions) produces dross and distortion, not only stress.

---

### Inherent Strain Method

The **inherent strain method** is the most widely used engineering approach for fast prediction of AM distortion at part scale, avoiding the computational cost of full transient thermomechanical simulation.

**Concept:** Residual stress originates from the locked-in non-elastic strain $\boldsymbol{\varepsilon}^{*}$ (sum of plastic, thermal, and transformation components left after cooling). If $\boldsymbol{\varepsilon}^{*}$ is known or calibrated, the residual stress and distortion follow from a single **linear elastic** analysis:

$$\boldsymbol{\sigma} = \mathbf{C} : \left(\boldsymbol{\varepsilon}_{total} - \boldsymbol{\varepsilon}^{*}\right)$$

with the total strain satisfying compatibility and the equilibrium condition above.

**Workflow**

1. **Calibrate** the inherent strain tensor from a small-scale detailed thermomechanical simulation or from experiment (e.g., deflection of a comb or cantilever specimen after cutting).
2. **Apply** the inherent strain to each layer (or each group of lumped layers) of the finite element mesh.
3. **Solve** a linear elastic problem, activating layers sequentially or in lumped steps.
4. **Release** the baseplate constraint and compute springback.
5. **Compensate** the geometry by applying the negative of the predicted displacement to the CAD/STL (pre-deformation).

```mermaid
flowchart TD
    A["Calibration coupon<br/>(detailed thermo-mechanical sim or measurement)"] --> B["Extract inherent strain tensor"]
    B --> C["Apply to part FE mesh<br/>layer-lumped activation"]
    C --> D["Linear elastic solve<br/>baseplate constrained"]
    D --> E["Remove baseplate / supports"]
    E --> F["Predicted distortion field"]
    F --> G["Invert displacement<br/>compensated geometry"]
    G --> H["Rebuild and verify"]
```

**Example: Inherent Strain Setup (Pseudocode)**

```python
import numpy as np

# Illustrative inherent strain (Voigt order: xx, yy, zz, yz, xz, xy)
# Values are hypothetical; in practice calibrated per material, parameter set, and machine.
eps_star = np.array([-0.0035, -0.0035, -0.0010, 0.0, 0.0, 0.0])

def layer_groups(n_layers, group_size):
    """Lump layers for computational efficiency."""
    return [range(i, min(i + group_size, n_layers))
            for i in range(0, n_layers, group_size)]

def activate_and_solve(mesh, layers, eps_star, solver):
    """Sequentially activate element groups and apply inherent strain as eigenstrain."""
    state = solver.init(mesh, fixed_nodes=mesh.baseplate_nodes)
    for grp in layers:
        elems = mesh.elements_in_layers(grp)
        state = solver.activate(state, elems, eigenstrain=eps_star)
        state = solver.solve_linear_elastic(state)
    return state

# After building: release baseplate and recompute equilibrium
# state_released = solver.release_constraints(state, mesh.baseplate_nodes)
# u = state_released.displacement   # distortion field
# mesh_comp = mesh.translate_nodes(-u)   # compensated geometry
```

**Accuracy and limitations**

- [Inference] The method captures first-order distortion trends well when inherent strain is calibrated for the specific material, scan strategy, and machine, but it does not capture local thermal history effects, transformation path dependence, or temperature-dependent creep.
- Inherent strain is typically **anisotropic** (in-plane greater than out-of-plane) and depends on scan strategy, layer thickness, and island size.
- Results are sensitive to layer-lumping: more aggressive lumping reduces cost but smooths the stress gradients.

---

### Full Thermo-Mechanical Modeling

For higher fidelity, a sequentially coupled or fully coupled transient simulation is used.

**Governing heat equation:**

$$\rho c_p \frac{\partial T}{\partial t} = \nabla\cdot(k\nabla T) + Q_{laser} - Q_{loss}$$

with density $\rho$, specific heat $c_p$, conductivity $k$, volumetric heat source $Q_{laser}$ (e.g., Goldak double-ellipsoid), and loss terms $Q_{loss}$ (radiation, convection, evaporation).

The Goldak double-ellipsoid source distribution (front and rear quadrants) is:

$$q(x,y,z)=\frac{6\sqrt{3}\,f_{f,r}\,P\,\eta}{a\,b\,c_{f,r}\,\pi\sqrt{\pi}}\exp\left(-\frac{3x^2}{c_{f,r}^2}-\frac{3y^2}{a^2}-\frac{3z^2}{b^2}\right)$$

where $P$ is laser power, $\eta$ is absorptivity, $a,b$ are the width and depth semi-axes, $c_{f,r}$ are front and rear lengths, and $f_f + f_r = 2$.

**Modeling scale hierarchy**

| Scale | Resolution | Method | Purpose |
| --- | --- | --- | --- |
| Micro (melt pool) | µm | CFD / thermal-fluid (e.g., with Marangoni flow) | Pool geometry, porosity, local thermal history |
| Meso (track/layer) | 10 to 100 µm | Thermo-mechanical FEM | Calibrate inherent strain, scan-strategy effects |
| Macro (part) | mm to cm | Inherent strain or lumped-layer thermo-mechanical FEM | Distortion, support design, compensation |

**Key modeling considerations**

- Temperature-dependent properties ($E$, $\sigma_y$, $\alpha$, $k$, $c_p$) must be supplied across the full range from room temperature to beyond melting.
- Element birth and death (or quiet-element) activation represents layer addition.
- Material state: powder to liquid to solid; the powder's effective thermal conductivity is much lower than solid.
- Mesh resolution near the heat source must resolve steep gradients or be handled with adaptive or hybrid strategies. [Inference] Coarse meshes can under-predict peak stress and therefore distortion.

---

### Factors Influencing Residual Stress and Distortion

| Factor | Effect on residual stress | Mechanism |
| --- | --- | --- |
| Laser power / scan speed (energy density) | Higher energy density typically raises thermal gradients and melt pool size | Larger heated volume and gradients; trend depends on regime |
| Scan vector length | Longer vectors commonly increase accumulated stress along the scan direction | Longer thermal contraction paths |
| Scan rotation between layers | Rotation (e.g., 67° increments) tends to average out directional stress | Breaks uniaxial stress accumulation |
| Island / checkerboard scanning | Shorter vectors reduce stress accumulation | Smaller contracting domains |
| Baseplate preheating | Lowers thermal gradient and cooling rate; reduces stress | Reduced $\Delta T$ between melt and substrate |
| Layer thickness | Thicker layers enlarge gradient and reduce reheating averaging | Thermal history changes |
| Part orientation | Affects section area per layer, support requirements, and stress anisotropy | Geometry-dependent constraint |
| Support design | Stiffer, denser supports increase restraint; weak supports reduce restraint but may fail | Constraint balance |
| Material | Low $\alpha$, high conductivity, and lower yield strength reduce stress | Material properties |
| Build chamber temperature (especially PBF-EB/M) | High-temperature process (hundreds of °C, often above 600 °C for Ti alloys in EB) yields far lower residual stress | In-situ stress relief |

[Inference] The directional trends in this table are widely reported but are not universal; the magnitude and sometimes the sign of an effect can depend on the material, machine, and parameter window.

#### Comparison of AM Processes

| Process | Relative residual stress level | Notes |
| --- | --- | --- |
| PBF-LB/M | High | Steep gradients, fast cooling, rigid baseplate |
| PBF-EB/M | Lower | Elevated powder bed temperature provides in-situ annealing |
| DED (laser/arc) | Medium to high, cumulative with height | Large heat input; substrate constraint and cool-down mechanism dominant |
| WAAM | High distortion potential | High heat input, large deposits |
| Binder Jetting (after sintering) | Low residual stress, but sintering distortion dominates | Distortion from gravity and differential shrinkage, not thermal gradients |
| Polymer PBF / FFF | Warping from crystallization and differential shrinkage | Bed temperature and chamber control critical |

---

### Measurement Techniques

| Method | Type | Depth | Notes |
| --- | --- | --- | --- |
| X-ray diffraction (XRD, $\sin^2\psi$) | Non-destructive (surface) | ~10 µm | Standard surface measurement; electropolishing for depth profiling is destructive |
| Neutron diffraction | Non-destructive (bulk) | cm-scale | Deep penetration; requires large-scale facility |
| Synchrotron X-ray diffraction | Non-destructive (bulk, high resolution) | mm-scale | High spatial resolution and in-situ capability |
| Hole drilling | Semi-destructive | ~1 to 2 mm | Standardized (ASTM E837); relies on strain gauge rosette |
| Contour method | Destructive | Full cross-section | Wire EDM cut; measures the normal stress map on the cut plane |
| Layer removal / curvature | Destructive | Layer-wise | Simple, distortion-based |
| Bridge curvature method (BCM) | Destructive (coupon-based) | Part-scale proxy | Common AM-specific comparative test |
| Cantilever (comb) deflection | Destructive release | Part-scale proxy | Quantifies stress via tip deflection after cutting |
| In-situ monitoring (DIC, thermography, strain gauges on baseplate) | In-situ | Surface | Used for build-time stress and warping tracking |

**Bragg-law basis for diffraction strain:**

$$\varepsilon_{hkl}=\frac{d_{hkl}-d_{0,hkl}}{d_{0,hkl}}$$

where $d_{hkl}$ is the measured lattice spacing and $d_{0,hkl}$ the stress-free reference. Stress follows from the diffraction elastic constants. [Inference] Accurate $d_0$ determination is a significant uncertainty source in AM parts, because composition and microstructure vary spatially.

---

### Mitigation and Control Strategies

```mermaid
flowchart TD
    M["Residual Stress and Distortion Control"] --> P["Process-level"]
    M --> G["Geometry-level"]
    M --> T["Thermal and post-processing"]
    M --> C["Compensation and simulation"]
    P --> P1["Baseplate preheat"]
    P --> P2["Scan strategy: island, rotation, contour"]
    P --> P3["Reduced energy density"]
    G --> G1["Orientation"]
    G --> G2["Support design"]
    G --> G3["Uniform sections, fillets"]
    T --> T1["Stress relief on baseplate"]
    T --> T2["HIP"]
    T --> T3["Mechanical: shot peening, LSP"]
    C --> C1["Inherent strain simulation"]
    C --> C2["Pre-deformed geometry"]
```

#### Process-Level

- **Baseplate and chamber preheating** to reduce thermal gradients.
- **Scan strategy**: shorter vectors (island or checkerboard), layer-to-layer rotation, contour-first or alternating strategies.
- **Reduced layer thickness and optimized energy density** within the defect-free process window.
- **Re-melting or post-heat scanning** passes that reduce gradients. [Unverified] Effects of remelting on residual stress are reported to be mixed and depend on parameters.

#### Geometry and Support Design

- Orient parts to minimize large cross-sections per layer and avoid long thin walls parallel to the recoater direction.
- Use **anchoring supports** at high-stress regions and lighter or perforated supports elsewhere to balance constraint and removability.
- Add **fillets and gradual section transitions**; avoid sharp inside corners.
- Include **sacrificial stress-relief features** or tabs removed after stress relief.

#### Thermal Post-Processing

- **Stress-relief anneal** (before baseplate removal): temperature and time are alloy-specific. Typical examples (illustrative, verify against material datasheets): Ti-6Al-4V approx. 600 to 800 °C for 1 to 4 h in vacuum or inert atmosphere; 316L approx. 650 to 900 °C; 17-4PH and maraging steels combined with aging cycles; Inconel 718 and 625 with homogenization/solution treatments.
- **Hot Isostatic Pressing (HIP):** reduces porosity and relaxes stress, typically at elevated temperature and pressure.
- [Unverified] Specific temperatures and dwell times listed above are commonly cited ranges and must be validated for the specific alloy, part geometry, and specification.

The fractional relaxation during thermal exposure can be approximated using a creep/recovery relation of the Larson-Miller type:

$$P_{LM}=T\,(C+\log_{10} t)$$

where $T$ is absolute temperature, $t$ is time in hours, and $C$ is a material constant (commonly around 20 for many metals). Equal $P_{LM}$ values imply comparable thermal exposure effects. [Inference] The Larson-Miller parameter is a creep-rupture correlation and is used here only as an approximate scaling for relaxation; it is not a validated predictor of stress relief for every alloy.

#### Mechanical Post-Processing

- **Shot peening, laser shock peening, ultrasonic impact treatment:** introduce beneficial **compressive** surface stress that improves fatigue life, though they do not remove bulk tensile stress.
- **Machining and support removal**: performed after stress relief whenever possible to avoid distortion on release.

#### Pre-Deformation (Compensation)

1. Simulate the build and release to obtain the displacement field $\mathbf{u}$.
2. Offset nodal positions by $-\mathbf{u}$ (often with a relaxation factor less than one to ensure convergence).
3. Re-simulate the compensated geometry and iterate until the final shape is within tolerance.
4. Verify with a physical build and 3D scan.

**Compensation update rule:**

$$\mathbf{x}_{comp}^{(k+1)} = \mathbf{x}_{comp}^{(k)} - \lambda\,\left(\mathbf{x}_{final}^{(k)}-\mathbf{x}_{target}\right)$$

where $\lambda\in(0,1]$ is a relaxation factor.

---

### Consequences for Part Performance

- **Fatigue:** tensile surface residual stress reduces fatigue strength by elevating the effective mean stress; compressive stress improves it.
- **Fracture and crack growth:** residual stress adds to the applied stress intensity factor, $K_{total}=K_{applied}+K_{res}$.
- **Stress-corrosion cracking and hydrogen embrittlement:** tensile residual stress is a driving force.
- **Dimensional stability:** slow relaxation during service or machining yields creep-like distortion.
- **Machining distortion:** material removal unbalances the self-equilibrated stress field, causing the part to deform.

---

### Worked Example: Estimating Constrained Thermal Stress

**Problem:** A fully constrained 316L layer cools from an effective stress-free temperature of $T_s = 1100$ K to room temperature $T_0=300$ K. Given $E = 190$ GPa, $\alpha = 1.6\times10^{-5}\,\mathrm{K^{-1}}$, $\nu = 0.3$, and a room-temperature yield strength $\sigma_y = 500$ MPa, estimate the upper-bound biaxial thermal stress and compare it with yield.

**Solution**

Thermal strain mismatch:

$$\varepsilon_{th}=\alpha\,\Delta T = (1.6\times10^{-5})(800)=0.0128$$

Biaxial elastic stress for an in-plane fully constrained thin layer:

$$\sigma=\frac{E\,\varepsilon_{th}}{1-\nu}=\frac{(190\times10^{3}\ \mathrm{MPa})(0.0128)}{0.7}\approx 3474\ \mathrm{MPa}$$

**Output:** the purely elastic estimate (about 3.5 GPa) is roughly seven times the room-temperature yield strength, so the layer cannot sustain this stress elastically. Plastic yielding will cap the stress near the yield level (with hardening and temperature effects shifting the actual value).

**Conclusion of example:** The residual tensile stress in constrained AM layers is bounded by the material's yield strength, which is why residual stress in as-built metal parts frequently approaches yield. This supports the use of yield strength as the first-order upper bound. [Inference] Real stress is typically below the bound because of partial relaxation at elevated temperature during subsequent thermal cycling.

---

### Quick Reference: Diagnosing Distortion Symptoms

| Symptom | Likely origin | Typical remedy |
| --- | --- | --- |
| Edges of large plate curl upward during build | TGM and CDM in top layers with insufficient anchoring | Stronger supports, preheat, island scan strategy |
| Part bows after baseplate cut | Bending moment from stress gradient released | Stress relief before cutting; compensation |
| Cracks at support-part junction | High tensile stress plus brittle microstructure | Reduce constraint, adjust support geometry, preheat |
| Recoater jams on part edges | Upward warping beyond layer height | Reorient, add supports, modify scan strategy |
| Thin wall deflects after machining | Unbalanced residual stress released | Stress relieve before final machining |
| Dimensional drift during service | Stress relaxation or creep | Higher-temperature stabilization heat treatment |

---

### Conclusion

Residual stress in additive manufacturing is a direct consequence of localized, rapidly cycled thermal loading acting against constraint: the temperature gradient mechanism produces compressive plastic strain during heating and tensile residual stress on cooling, while the cool-down mechanism, baseplate constraint, phase transformations, and material mismatches add to the accumulated stress state. Distortion is the elastic response when that stress field is released. Predictive control relies on inherent strain simulation for part-scale compensation, detailed thermo-mechanical models for calibration, and process-level mitigation through preheating, scan strategy, geometry and support design, and stress-relief heat treatment before part removal.

### Related Topics

- Thermal history, cooling rates, and melt pool dynamics in PBF and DED
- Scan strategy design and its effect on microstructure and stress anisotropy
- Support structure design, topology, and removal strategies
- Finite element modeling of AM: element activation, lumped-layer methods, and inherent strain calibration
- Stress-relief and post-build heat treatment schedules by alloy (Ti-6Al-4V, 316L, IN718, AlSi10Mg)
- Residual stress measurement: XRD, neutron diffraction, contour method, and hole drilling
- Hot Isostatic Pressing and its role in porosity closure and stress relief
- Fatigue and fracture behavior of AM parts with residual stress
- Distortion compensation workflows and build-preparation software
- Warping and shrinkage in polymer PBF and material extrusion
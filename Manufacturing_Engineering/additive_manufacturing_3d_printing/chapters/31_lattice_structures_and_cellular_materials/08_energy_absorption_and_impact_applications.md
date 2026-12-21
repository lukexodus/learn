## Energy Absorption and Impact Applications


### Overview

An **energy absorber** converts the kinetic energy of an impact into other forms (plastic work, fracture, viscous or hysteretic dissipation, or temporarily stored elastic energy) while limiting the force or deceleration transmitted to the protected object. **Lattice structures** are periodic arrangements of struts, plates, or thin shells with a controlled **relative density** $\rho^*=\rho_{lattice}/\rho_{solid}$ (the solid volume fraction). Their architecture sets the shape of the force-displacement curve. Additive manufacturing (AM) makes it practical to fabricate these architectures, grade them spatially, and fit them to complex geometries such as helmets, footwear, and crash structures.

An ideal impact absorber has a **flat, long force plateau**: it stops the object over the available stroke at the lowest constant force, with no initial peak and no early force spike from bottoming out.

**Key Points**

- Energy absorbed per unit volume is the area under the stress-strain curve, $W=\int\sigma\,d\varepsilon$. The design goal is a high, flat plateau that ends in a late, sharp densification.
- **Bending-dominated** lattices (e.g., BCC, re-entrant, honeycomb in-plane) tend to give long, stable plateaus. **Stretching-dominated** lattices (e.g., octet) are stiffer and stronger, but often show a high initial peak followed by softening or abrupt collapse.
- Energy absorption can be **irreversible** (plasticity, fracture; single use), **reversible** (elastic buckling, snap-through, superelasticity; reusable), or **dissipative** (viscoelastic hysteresis; reusable and rate-dependent).
- Impact velocity matters. At higher speeds, inertia stabilizes the deformation and can raise the crush stress through shock-like compaction fronts.
- AM-specific effects (strut thickening, surface roughness, residual stress, as-built brittleness, anisotropy) can shift the measured plateau stress and the failure mode significantly relative to the CAD model. Always calibrate with test coupons.

---

### Fundamentals of Energy Absorption

#### The Three-Regime Response

A cellular absorber loaded in compression typically passes through three regimes:

1. **Linear elastic (and initial peak):** The struts bend or stretch elastically until the first instability (buckling, plastic hinge, or fracture) occurs, producing an initial peak stress.
2. **Plateau:** Progressive collapse (layer-by-layer, shear banding, or distributed buckling) proceeds at a nearly constant stress, and most of the energy is absorbed here.
3. **Densification:** Cell walls contact each other and the structure behaves like a compacted solid, so stress rises steeply. The strain at which this begins is the **densification strain** $\varepsilon_d$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 390" width="580" height="390" role="img" aria-label="Stress-strain response of a lattice energy absorber">
<title>Energy absorber stress–strain response (svg_diagram)</title>
<text x="290" y="22" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">Energy absorber stress–strain response (svg_diagram)</text>
<polygon points="70,310 110,120 140,190 380,190 380,310" fill="currentColor" fill-opacity="0.12" stroke="none" />
<line x1="70" y1="310" x2="540" y2="310" stroke="currentColor" stroke-width="2" />
<line x1="70" y1="310" x2="70" y2="50" stroke="currentColor" stroke-width="2" />
<line x1="70" y1="120" x2="380" y2="120" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="380" y1="120" x2="380" y2="340" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="140" y1="310" x2="140" y2="340" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" />
<polyline points="70,310 110,120 140,190 380,190 410,178 435,130 455,60" fill="none" stroke="currentColor" stroke-width="3" stroke-linejoin="round" />
<text x="70" y="40" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Stress σ</text>
<text x="305" y="378" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Strain ε</text>
<text x="14" y="124" font-size="13" font-family="sans-serif" fill="currentColor">σ<tspan dy="4" font-size="10">peak</tspan></text>
<text x="22" y="194" font-size="13" font-family="sans-serif" fill="currentColor">σ<tspan dy="4" font-size="10">pl</tspan></text>
<text x="118" y="104" font-size="12" font-family="sans-serif" fill="currentColor">Initial peak</text>
<text x="200" y="112" font-size="12" font-family="sans-serif" fill="currentColor">Ideal absorber: constant stress = σpeak</text>
<text x="225" y="258" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Absorbed energy W = ∫σ dε</text>
<text x="380" y="328" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">εd (onset of densification)</text>
<text x="110" y="354" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Elastic + peak</text>
<text x="260" y="354" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Plateau</text>
<text x="460" y="354" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Densification</text>
<text x="468" y="92" font-size="12" font-family="sans-serif" fill="currentColor">Bottoming out</text>
</svg>

#### Core Quantities

Energy absorbed per unit volume up to strain $\varepsilon$:

$$W(\varepsilon)=\int_0^{\varepsilon}\sigma(\varepsilon')\,d\varepsilon'$$

For a force-displacement record $F(\delta)$ measured on a specimen of mass $m$, the **specific energy absorption** is:

$$SEA=\frac{\int_0^{\delta}F\,d\delta'}{m}\quad[\text{J/kg}]$$

The **mean crush force** over stroke $\delta$ and the **crush force efficiency** are:

$$F_{mean}=\frac{1}{\delta}\int_0^{\delta}F\,d\delta',\qquad CFE=\frac{F_{mean}}{F_{peak}}$$

A $CFE$ near $1$ means a flat, ideal response. Low values indicate a large initial peak that transmits unnecessary load.

**Energy absorption efficiency** (Maiti–Ashby–Gibson method) compares the real absorber to an ideal one that holds the current stress constant:

$$\eta(\varepsilon)=\frac{1}{\sigma(\varepsilon)}\int_0^{\varepsilon}\sigma(\varepsilon')\,d\varepsilon'$$

The onset of densification is commonly defined at the strain where efficiency is maximal:

$$\left.\frac{d\eta}{d\varepsilon}\right|_{\varepsilon=\varepsilon_d}=0$$

#### Key Performance Metrics

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Peak force / stress | Maximum value before $\varepsilon_d$ | Sets the maximum load transmitted to the protected object |
| Mean plateau stress $\sigma_{pl}$ | $W(\varepsilon_d)/\varepsilon_d$ | Determines the force level and deceleration |
| Densification strain $\varepsilon_d$ | Strain at maximum $\eta$ | Usable stroke fraction |
| Volumetric energy density | $W(\varepsilon_d)$ [J/m³ or MJ/m³] | Space efficiency |
| SEA | Energy per unit mass [J/kg] | Weight efficiency |
| CFE | $F_{mean}/F_{peak}$ | Flatness of the response |
| Stroke efficiency | Usable stroke / initial height | Packaging efficiency |
| Dissipation ratio $\phi$ | Hysteresis loop area / loading energy | Share of energy dissipated rather than returned |
| Residual deformation | Permanent strain after unloading | Reusability |

For reusable or damped absorbers, the dissipation ratio is:

$$\phi=\frac{W_{loss}}{W_{in}}=\frac{\oint\sigma\,d\varepsilon}{\int_{loading}\sigma\,d\varepsilon}$$

#### Scaling Laws for Plateau Stress and Densification

The Gibson–Ashby relations describe how the plateau stress scales with relative density $\rho^*$ and the yield strength $\sigma_{ys}$ of the solid. They are idealized, and printed lattices usually need empirical calibration.

- **Bending-dominated, plastic hinge collapse (open-cell):**

$$\frac{\sigma_{pl}}{\sigma_{ys}}\approx C\,(\rho^*)^{3/2},\qquad C\approx 0.3$$

- **Stretching-dominated, strut yielding:** $\sigma_{pl}\propto\rho^*\sigma_{ys}$. For the ideal pin-jointed octet truss loaded along a cubic axis, $\sigma_Y\approx\rho^*\sigma_{ys}/(3\sqrt{2})$ and $E\approx\rho^*E_s/9$ (published idealized analytical values; real printed lattices are lower because of nodal effects and defects).
- **Densification strain for foams (empirical):** $\varepsilon_d\approx 1-1.4\rho^*$. For lattices, node volume and strut contact geometry cause measured $\varepsilon_d$ to deviate, so measure it directly.
- **Elastic strut buckling** limits slender stretching-dominated struts. For a circular strut of diameter $d$ and length $L$ with end-condition factor $K$:

$$P_{cr}=\frac{\pi^2E_sI}{(KL)^2},\qquad I=\frac{\pi d^4}{64}$$

If the buckling load is below the yield load, collapse is governed by buckling and tends to be sudden and sensitive to imperfections.

The energy absorbed up to densification is approximately:

$$W\approx\sigma_{pl}\,\varepsilon_d$$



---

### Impact Dynamics and Rate Effects

#### Single-Degree-of-Freedom Model

An impactor of mass $m$ and initial speed $v_0$ striking an absorber with force-displacement response $F(\delta)$ obeys:

$$m\ddot{\delta}=-F(\delta,\dot{\delta})$$

Energy balance up to the maximum stroke $\delta_{max}$ (gravity work neglected for short strokes):

$$\tfrac{1}{2}mv_0^2=\int_0^{\delta_{max}}F\,d\delta$$

For a constant-force (ideal) absorber the deceleration and stroke are:

$$a=\frac{F}{m},\qquad s=\frac{mv_0^2}{2F}$$

Sizing an absorber of cross-section $A$ and thickness $t$ for kinetic energy $E_k$, with usable strain $\varepsilon_{use}=SF\cdot\varepsilon_d$ (safety factor $SF<1$ to avoid bottoming out):

$$t_{min}=\frac{E_k}{A\,\sigma_{pl}\,\varepsilon_{use}}$$

**Cushion curve relation (packaging and drop tests).** With static stress $\sigma_{st}=mg/A$, the peak deceleration in units of $g$ is:

$$G_m=\frac{\sigma_{peak}}{\sigma_{st}}$$

An absorber works best when the static stress sits where $G_m$ is lowest on its cushion curve for the drop height. Too soft and it bottoms out. Too stiff and it transmits excess load.

#### Velocity Regimes

| Regime | Indicative speed | Typical behavior |
| --- | --- | --- |
| Quasi-static | below about 1 m/s | Deformation localizes in the weakest layer or a shear band; rate effects small for metals |
| Low-velocity impact | about 1 to 20 m/s (sports, falls, vehicle low-speed crash) | Strain-rate sensitivity of the solid material and inertial stabilization begin to matter |
| Intermediate to high velocity | about 20 to 100 m/s | Transition to progressive compaction fronts |
| High velocity (blast, ballistic) | above about 100 m/s | Shock-like densification front; stress enhancement by inertia |

[Inference] These boundaries are approximate and depend on lattice density, topology, and material.

#### Shock-Front (RPPL) Enhancement

In a rigid-perfectly-plastic-locking (RPPL) idealization, a compaction front travels through the lattice, and the stress at the impacted face exceeds the quasi-static plateau stress $\sigma_0$:

$$\sigma_d\approx\sigma_0+\frac{\bar{\rho}\,v^2}{\varepsilon_d}$$

where $\bar{\rho}$ is the lattice (not solid) density. For example, with $\bar{\rho}=150$ kg/m³, $v=100$ m/s, and $\varepsilon_d=0.6$, the inertial term is $150\cdot10^4/0.6=2.5$ MPa, which may exceed the quasi-static plateau stress itself. Because the enhancement scales with $v^2$, a lattice tuned for a drop test may transmit much higher force in a high-speed event.

#### Material Rate and Temperature Sensitivity

- **Metals:** Mild strain-rate hardening in Ti-6Al-4V and aluminum alloys; stronger in some steels. Adiabatic heating can matter at high rates.
- **Elastomers and thermoplastics (TPU, PA12, photopolymers):** Strongly viscoelastic. Stiffness, hysteresis, and recovery vary with rate and temperature, and repeated impacts can cause self-heating.
- **Brittle polymers and ceramics:** Fracture-governed, with rate-dependent crack propagation.

---

### Deformation Mechanisms and Failure Modes

| Mode | Description | Effect on energy absorption |
| --- | --- | --- |
| Layer-by-layer collapse | Weakest cell layer crushes, then densifies, then the next layer starts | Wavy plateau, high energy absorption (desirable) |
| Diagonal shear band | Collapse along an inclined band | Early localization, lower energy absorption, lateral instability |
| Uniform (homogeneous) collapse | Distributed buckling across cells | Smooth plateau, typical of well-graded or high-rate response |
| Elastic buckling | Slender struts buckle and recover | Reusable, lower dissipation, high rebound |
| Plastic hinge formation | Local yielding at nodes or mid-strut | Stable plateau, irreversible |
| Strut or node fracture | Brittle failure, often in as-built metals or rigid polymers | Sudden load drops, scattered debris, low energy absorption |
| Snap-through (multistable cells) | Beams jump between stable states | Recoverable energy dissipation, negative-slope force segments |
| Interface delamination | Debonding in multi-material designs | Premature failure |
| Bottoming out | Complete densification before energy is absorbed | Sharp force spike transmitted to the protected object |

#### Bending vs. Stretching Dominance

The **Maxwell criterion** for a pin-jointed 3D frame with $b$ struts and $j$ joints, $M=b-3j+6$, indicates whether a lattice is rigid under stretching ($M\ge0$ is necessary for stretching-dominated behavior, not sufficient) or has mechanisms that make it bending-dominated ($M<0$).

| Property | Bending-dominated | Stretching-dominated |
| --- | --- | --- |
| Stiffness scaling | $\propto(\rho^*)^2$ (3D) | $\propto\rho^*$ |
| Strength scaling | $\propto(\rho^*)^{3/2}$ | $\propto\rho^*$ |
| Post-yield behavior | Flat or slowly hardening plateau | Often softening after the peak |
| Typical energy absorption | Stable, long plateau | Higher peak, risk of abrupt collapse |
| Example topologies | BCC, re-entrant honeycomb, Kelvin, diamond | Octet, FCC with vertical struts, isotruss |

Hybrid designs (e.g., BCC with vertical reinforcement struts, or octet cells with graded strut diameter) adjust the trade-off between peak force and plateau stress.

---

### Lattice Architectures for Energy Absorption

| Architecture | Type | Reported behavior (qualitative) | AM considerations |
| --- | --- | --- | --- |
| **BCC / body-centered cubic** | Strut, bending-dominated | Stable plateau, low plateau stress for given density | Inclined struts need support or orientation care in LPBF |
| **BCC with vertical struts (BCCZ)** | Strut, hybrid | Higher strength and plateau, tunable | Good compromise for AM |
| **Octet truss / FCC** | Strut, stretching-dominated | High specific strength; large initial peak, possible abrupt collapse | Many node intersections; powder removal harder |
| **Diamond / Kelvin / rhombic dodecahedron** | Strut, bending-dominated | Foam-like response | Foam-like geometry suited to AM |
| **Hexagonal honeycomb** | 2D extruded | Strong out-of-plane (axial) energy absorption, weaker in-plane | Print with extrusion axis along Z in FFF, SLS, and DLP |
| **Re-entrant (auxetic) honeycomb** | 2D extruded, negative Poisson's ratio | Material flows toward the impact site, improving indentation resistance | Very compliant; best in elastomers |
| **TPMS skeletal** (gyroid, diamond, Schwarz-P) | Smooth surface-based | Smooth curvature avoids sharp stress concentrations; good plateau | Smooth geometry suits LPBF, SLS, and DLP |
| **TPMS sheet-based** | Smooth sheet | Often reported with higher specific energy absorption than skeletal forms at equal density [Inference: depends on topology and density] | Enclosed channels need powder or resin drainage |
| **Plate lattices** | Closed or semi-closed plates | High stiffness and strength, approaching theoretical bounds | Limited to processes that handle trapped powder or resin |
| **Stochastic / Voronoi foams** | Irregular struts | Smooth, isotropic response; imperfection-insensitive | Scripted generation; weaker design control |
| **Hierarchical / nested lattices** | Multi-scale | Staged collapse | Extremely fine features |
| **Multistable / negative-stiffness** | Curved beams, snap-through | Recoverable energy dissipation | Elastomers or tough polymers; cycle life must be characterized |

#### Graded and Multi-Material Designs

- **Density grading:** Varying strut diameter, cell size, or both across the thickness makes the weakest layer crush first, then the next. A density gradient from soft (impact face) to stiff (protected side) produces a progressive, staged plateau that can handle a wider energy range than a uniform lattice.
- **Gradient direction:** Lower density at the impact face reduces the initial peak and lets small impacts be absorbed by the soft layer alone. Higher density at the rear prevents bottoming out under severe impacts. Verify this against the application, because reverse gradients can change the collapse sequence.
- **Multi-material:** Soft lattice cores with stiff skins distribute load. Stiff-soft interfaces must be designed to avoid delamination.
- **Crush initiators:** Local weakening (tapered strut ends, pre-buckled struts, a thinned first layer, chamfers on tube walls) triggers progressive collapse at lower force and reduces $F_{peak}$.

#### Lattice-Filled Thin-Walled Structures

Lattice cores inside thin-walled tubes or crash boxes combine the progressive folding of the tube with the energy absorption of the lattice. The lattice can raise the mean crush force and stabilize folding. [Inference] Whether the combination is more mass-efficient than a thicker empty tube depends on tube geometry and lattice density.

---

### Materials and AM Processes

| Process | Typical materials | Energy-absorption character | Notes |
| --- | --- | --- | --- |
| **LPBF** | Ti-6Al-4V, AlSi10Mg, 316L, Inconel 718, NiTi | Plastic collapse; as-built parts can be brittle | Heat treatment, stress relief, or HIP improves ductility; strut thickening and roughness shift $\rho^*$ |
| **EBM** | Ti-6Al-4V, CoCr | Similar to LPBF, often with lower residual stress | Coarser features and rougher surfaces |
| **SLS / MJF** | PA12, PA11, TPU | Tough polymer lattices; TPU for recoverable absorption | Powder removal in closed cells is hard |
| **DLP / SLA / continuous liquid interface processes** | Elastomeric polyurethane, silicone, rigid resins | Fine, uniform struts and good elastomer lattices | Post-cure; humidity and UV aging effects |
| **PolyJet / material jetting** | Rubber-like and rigid photopolymers | Multi-material gradients | Creep and aging; mostly prototyping |
| **FFF/FDM** | TPU, PETG, PLA, nylon | Accessible for research and prototypes; PLA tends to fracture, TPU to recover | Interlayer anisotropy; thin-wall fidelity limited |
| **DIW** | Silicones, composites | Soft, stimulus-responsive lattices | Resolution and rheology limits |
| **Fiber-reinforced AM** | Carbon-fiber nylon, continuous fiber | Higher stiffness and strength | Brittle failure modes often dominate |
| **Micro and nanoscale (2PP, PμSL)** | Polymers, ceramics, hollow-strut nanolattices | Recoverable behavior reported at micro and nano scale | Not scalable to bulk protective structures |

#### Material Selection Guidance

- **Elastomers (TPU, polyurethane and silicone resins):** Repeated impacts, comfort, and recovery (helmet liners, footwear, wearables). Rate and temperature dependence must be characterized.
- **Aluminum alloys (e.g., AlSi10Mg):** Lightweight crash and sandwich cores. As-built ductility may be limited, so heat treatment is typically considered.
- **Titanium alloys (e.g., Ti-6Al-4V):** High strength-to-weight energy absorbers and aerospace parts. Post-processing (stress relief, HIP) is commonly used to reduce brittle failure.
- **Stainless steel and nickel alloys:** Higher density and temperature capability.
- **NiTi:** Superelastic lattices can recover large strains and absorb energy through reversible phase transformation. Transformation temperatures are sensitive to process parameters.
- **Polyamides (PA12, PA11):** Tough and cost-effective for mid-range energy levels, with limited recovery at large strain.

#### AM-Induced Deviations That Affect Energy Absorption

| Effect | Consequence | Mitigation |
| --- | --- | --- |
| Strut thickening (adhered powder, resin over-cure) | Higher $\rho^*$, higher plateau stress | Calibrate against coupons; use CT-measured geometry |
| Surface roughness | Crack initiation, early fracture in metals | Chemical etching, electropolishing, HIP |
| Residual stress | Warping, premature failure | Stress-relief heat treatment |
| Layer-wise anisotropy | Direction-dependent collapse | Choose orientation by load path |
| Porosity and lack-of-fusion defects | Scatter in peak load and fracture strain | Parameter qualification, HIP, CT inspection |
| Under-cure or over-cure of resin | Altered stiffness and recovery | Follow validated cure schedule |
| Thermal and humidity aging (polymers) | Drift in stiffness and damping | Condition specimens and test at service conditions |

---

### Design for Additive Manufacturing (DfAM) Rules for Absorbers

1. **Match the unit-cell orientation to the load.** Print the lattice so that struts are not at overhang angles that require supports (commonly struts steeper than about 45° from the build plate in metal powder bed fusion), or use self-supporting cell variants.
2. **Keep struts above the process minimum.** A strut or wall thickness of at least 2 to 3 times the reliable minimum feature size is a conservative starting rule of thumb [Inference].
3. **Control slenderness.** Very slender struts buckle elastically and collapse suddenly. Increasing strut diameter relative to length favors plastic hinge formation and a stable plateau.
4. **Fillet nodes.** A fillet radius on the order of the strut diameter reduces stress concentration and node fracture [Inference: starting point].
5. **Add drain paths** for unfused powder or uncured resin in closed-cell or sheet-based topologies.
6. **Grade smoothly where a smooth plateau is wanted; grade in steps where staged collapse is wanted.** Intentional layered density steps create stepped plateaus.
7. **Add crush initiators** (tapered or pre-buckled struts, a thinned first layer) to reduce the initial peak.
8. **Avoid stiff solid skins directly on the impact face** unless load spreading is required, because they raise the initial peak. A compliant or perforated skin can be a compromise.
9. **Use conformal lattices** for curved protection (helmets, shin guards, custom orthoses), mapping unit cells to the surface so that struts align with the surface normal.
10. **Plan multi-impact behavior.** For elastomeric absorbers, design for recovery time between impacts and thermal buildup.
11. **Compensate for as-built geometry.** Measure strut diameters by CT or microscopy and update the model before finalizing the design.
12. **Check the stroke budget.** The thickness must accommodate $\varepsilon_{use}<\varepsilon_d$ with margin.

#### Typical Software and Tools

Lattice generation and field-driven grading are available in tools such as nTop, Materialise 3-matic, Autodesk Netfabb, Altair Inspire, Siemens NX, and manufacturer design engines for continuous liquid interface processes; scripted generation in Python or OpenSCAD works for research. Explicit finite element solvers (LS-DYNA, Abaqus/Explicit, Ansys Explicit Dynamics) are standard for impact simulation.

---

### Modeling and Simulation

#### Modeling Choices

| Choice | Guidance |
| --- | --- |
| **Beam elements** | Efficient for large lattices with slender struts; misses node stiffening and strut-contact detail |
| **Shell elements** | Suitable for sheet-based TPMS and plate lattices |
| **Solid elements** | Required for thick nodes, fillets, and fracture; computationally expensive |
| **Homogenized crushable-foam models** | Efficient for full-product simulations (e.g., helmet impact); require calibration to lattice test data |
| **Material models** | Elasto-plastic with rate dependence (e.g., Johnson–Cook) and damage for metals; hyperelastic with viscoelasticity (e.g., Ogden with Prony series) for TPU and elastomers |
| **Contact** | General self-contact with friction is essential, because struts touch each other during densification |
| **Imperfections** | Seed the first buckling mode or perturb strut diameters; without imperfections the simulated peak may be unrealistic |
| **Mass scaling** | Use cautiously; added mass changes inertial effects in dynamic events |

#### Calibration Workflow

1. Print and CT-scan coupons to obtain as-built strut diameters and defects.
2. Run quasi-static and dynamic compression tests.
3. Fit material parameters (yield, hardening, damage, viscoelastic constants) to single-strut or small-cell tests.
4. Validate the full model against a different test (e.g., drop test) before using it predictively.

[Inference] Predictions of the initial peak and of the post-peak collapse sequence are typically less reliable than predictions of mean plateau stress.

#### Optimization and Data-Driven Design

- **Parametric sweeps and surrogate models** (Kriging, neural networks) map cell parameters to $\sigma_{pl}$, $\varepsilon_d$, and $F_{peak}$.
- **Multi-objective optimization** (e.g., genetic algorithms such as NSGA-II) maximizes SEA while minimizing peak force and mass.
- **Topology optimization** for energy absorption is difficult because of large deformation, contact, and instability. Practical approaches use equivalent static loads, surrogate-based optimization, or parametric grading rather than pure density-based topology optimization.
- **Bio-inspired designs** (trabecular bone, pomelo peel, woodpecker beak, nacre, mantis shrimp) provide gradient and hierarchical concepts.

---

### Design and Qualification Workflow

```mermaid
flowchart TD
    A["Define impact scenario: mass, velocity, energy, direction, repeats"] --> B["Set limits: peak force or deceleration, stroke, mass, temperature"]
    B --> C["Choose cell topology and base material"]
    C --> D["Size plateau stress and thickness from energy balance"]
    D --> E["Explicit FE or reduced-order model with grading"]
    E --> F{"Peak and stroke within limits?"}
    F -- "No" --> G["Adjust density grading, cell size, crush initiators"]
    G --> D
    F -- "Yes" --> H["Select AM process and run DfAM checks"]
    H --> I["Print, post-process, CT-inspect"]
    I --> J["Quasi-static, drop-tower, and repeated-impact tests"]
    J --> K{"Meets requirements and model correlation?"}
    K -- "No" --> L["Calibrate model with as-built geometry and rate data"]
    L --> E
    K -- "Yes" --> M["Qualification: standards, batch repeatability, aging"]
```

---

### Testing and Standards

#### Quasi-Static Compression

- ISO 13314 covers compression testing of porous and cellular metals and is widely used as a reference for metallic lattices. ASTM D1621 and ISO 844 address rigid cellular plastics, and ASTM D3574 flexible foams. [Inference] These standards were written for foams, so lattice specimens often need documented adaptations (specimen size, platen lubrication, and number of cells).
- Use at least about 5 cells per direction where possible so that boundary effects do not dominate [Inference: depends on the topology].
- Lubricate platens to limit friction-induced barreling.
- Record force, displacement, and full-field images (DIC) to identify collapse modes.

#### Dynamic and Impact Testing

- **Drop tower:** Instrumented impactor with load cell and accelerometer; measures peak force, deceleration, stroke, and rebound.
- **Cushion curve testing:** ASTM D1596 describes the dynamic shock cushioning characteristics of packaging materials and is a basis for generating peak deceleration versus static stress curves.
- **Split-Hopkinson pressure bar (SHPB):** High-rate response. Low-impedance lattices often need polymer or hollow bars to obtain adequate signal.
- **High-speed imaging with DIC:** Collapse sequence and shock-front tracking.
- **Repeated-impact tests:** Peak deceleration versus impact number, residual deformation, and temperature rise.
- **Conditioning:** Test at the extremes of the service temperature and humidity range for polymers.

#### Application Standards (Examples)

| Application | Standard or metric | Note |
| --- | --- | --- |
| Bicycle helmets | EN 1078 and CPSC 16 CFR 1203 | Peak headform acceleration limits (about 250 g and 300 g, respectively) |
| Football helmets | NOCSAE standards | Severity-index-based criteria |
| Head injury | HIC (Head Injury Criterion) | Combines acceleration magnitude and duration |
| Packaging | ASTM D1596, ASTM D4169 (shipping container performance testing) | Cushion curves and distribution-cycle testing |

The head injury criterion for acceleration $a(t)$ in units of $g$ over a window $[t_1,t_2]$ (time in seconds, typically limited to 15 ms for HIC15) is:

$$HIC=\max_{t_1,t_2}\left\{(t_2-t_1)\left[\frac{1}{t_2-t_1}\int_{t_1}^{t_2}a(t)\,dt\right]^{2.5}\right\}$$

Always confirm the current version and edition of any standard before qualification.

---

### Practical Examples

#### Example 1: Sizing a Lattice Absorber from an Energy Balance

A 10 kg mass strikes at 5 m/s onto a 0.01 m² absorber. The target plateau stress is 0.5 MPa, the densification strain is assumed to be 0.7, and a safety factor of 0.8 is applied to usable strain. The lattice is AlSi10Mg ($\sigma_{ys}=250$ MPa, $\rho_{solid}=2670$ kg/m³) and is assumed to follow the bending-dominated scaling $\sigma_{pl}=0.3\,\sigma_{ys}(\rho^*)^{3/2}$.

```python
G = 9.80665

def size_absorber(mass, v0, area, sigma_pl, eps_d, safety, sigma_ys, rho_solid):
    ke = 0.5 * mass * v0**2                      # kinetic energy (J)
    force = sigma_pl * area                      # constant plateau force (N)
    decel_g = force / mass / G                   # mean deceleration (g)
    eps_use = safety * eps_d                     # usable strain
    stroke = ke / force                          # required stroke (m)
    thickness = stroke / eps_use                 # absorber thickness (m)
    volume = area * thickness                    # absorber volume (m^3)
    rho_rel = (sigma_pl / (0.3 * sigma_ys)) ** (2.0 / 3.0)   # required relative density
    mass_abs = rho_rel * rho_solid * volume      # absorber mass (kg)
    sea = ke / mass_abs                          # specific energy absorption (J/kg)
    return dict(ke=ke, force=force, decel_g=decel_g, stroke=stroke,
                thickness=thickness, volume=volume, rho_rel=rho_rel,
                mass_abs=mass_abs, sea=sea)

r = size_absorber(mass=10.0, v0=5.0, area=0.01, sigma_pl=0.5e6,
                  eps_d=0.7, safety=0.8, sigma_ys=250e6, rho_solid=2670.0)

print(f"Kinetic energy:      {r['ke']:.1f} J")
print(f"Mean crush force:    {r['force']:.0f} N")
print(f"Mean deceleration:   {r['decel_g']:.1f} g")
print(f"Required stroke:     {r['stroke']*1e3:.1f} mm")
print(f"Absorber thickness:  {r['thickness']*1e3:.1f} mm")
print(f"Absorber volume:     {r['volume']*1e6:.1f} cm^3")
print(f"Required rho*:       {r['rho_rel']:.4f}")
print(f"Absorber mass:       {r['mass_abs']*1e3:.1f} g")
print(f"SEA:                 {r['sea']/1e3:.2f} kJ/kg")
```

**Output**



```
Kinetic energy:      125.0 J
Mean crush force:    5000 N
Mean deceleration:   51.0 g
Required stroke:     25.0 mm
Absorber thickness:  44.6 mm
Absorber volume:     446.4 cm^3
Required rho*:       0.0354
Absorber mass:       42.2 g
SEA:                 2.96 kJ/kg
```

**Key Points**

- The sizing assumes an ideal flat plateau with no initial peak. A real lattice with a peak 1.5 to 2 times the plateau would transmit proportionally higher peak force, so verify against the allowable limit.
- A required $\rho^*\approx0.035$ implies very slender struts. Check that the strut diameter is manufacturable and that elastic buckling does not replace the assumed plastic hinge collapse. Behavior varies with geometry and process.
- If the allowable force were lowered, the required stroke (and thickness) would increase in inverse proportion, since $s=E_k/F$.

#### Example 2: Extracting Energy-Absorption Metrics from a Stress-Strain Curve

The script uses a piecewise-linear stress-strain curve (initial peak, plateau, densification) and computes the efficiency-based densification strain, absorbed energy, CFE, and SEA.

```python
import numpy as np

eps_pts = np.array([0.00, 0.02, 0.05, 0.60, 0.70, 0.80])
sig_pts = np.array([0.0, 2.0, 1.0, 1.0, 5.0, 20.0])   # MPa
rho_lattice = 150.0                                    # kg/m^3

eps = np.linspace(0.0, 0.80, 801)
sig = np.interp(eps, eps_pts, sig_pts)

# cumulative energy per unit volume: MPa x strain = MJ/m^3
W = np.concatenate(([0.0], np.cumsum(0.5 * (sig[1:] + sig[:-1]) * np.diff(eps))))

eta = np.zeros_like(sig)
mask = sig > 0
eta[mask] = W[mask] / sig[mask]

i_d = int(np.argmax(eta))
eps_d = eps[i_d]
W_d = W[i_d]
sigma_mean = W_d / eps_d
sigma_peak = sig[: i_d + 1].max()
cfe = sigma_mean / sigma_peak
sea = W_d * 1e6 / rho_lattice   # J/kg

print(f"densification strain (max efficiency): {eps_d:.3f}")
print(f"peak efficiency:                       {eta[i_d]:.3f}")
print(f"energy to densification:               {W_d:.3f} MJ/m^3")
print(f"mean plateau stress:                   {sigma_mean:.3f} MPa")
print(f"initial peak stress:                   {sigma_peak:.3f} MPa")
print(f"force (stress) efficiency CFE:         {cfe:.2f}")
print(f"SEA:                                   {sea/1e3:.2f} kJ/kg")
```

**Output**



```
densification strain (max efficiency): 0.600
peak efficiency:                       0.615
energy to densification:               0.615 MJ/m^3
mean plateau stress:                   1.025 MPa
initial peak stress:                   2.000 MPa
force (stress) efficiency CFE:         0.51
SEA:                                   4.10 kJ/kg
```

**Key Points**

- The initial peak of 2.0 MPa is twice the plateau of 1.0 MPa, so the CFE is only about 0.51. Reducing the peak with crush initiators or a graded first layer would raise it without changing absorbed energy much.
- With measured (noisy) data, smooth the curve before locating the maximum of $\eta$, and report the smoothing method.
- The same approach applies to force-displacement data by replacing stress with force and strain with displacement.

#### Example 3: Generating a Density-Graded BCC Lattice

The script builds a $4\times4\times4$ BCC lattice (5 mm cells) in which strut diameter increases layer by layer along $Z$, then reports the relative density of each layer. Layer 0 is the softest and should face the impact.

```python
import numpy as np

a = 5.0                            # cell size (mm)
n = 4                              # cells per side
d_layers = [0.6, 0.7, 0.8, 0.9]    # strut diameter per Z layer (mm)

corners = np.array([[i, j, k] for i in (0, 1) for j in (0, 1) for k in (0, 1)], dtype=float)

struts = []   # (start, end, diameter, layer)
for kz in range(n):
    for ix in range(n):
        for iy in range(n):
            origin = np.array([ix, iy, kz], dtype=float) * a
            center = origin + 0.5 * a
            for c in corners:
                struts.append((center, origin + c * a, d_layers[kz], kz))

vol_layer = np.zeros(n)
for p0, p1, d, kz in struts:
    L = np.linalg.norm(p1 - p0)
    vol_layer[kz] += np.pi * d**2 / 4.0 * L

layer_volume = (n * a) ** 2 * a    # bounding volume of one layer (mm^3)

print(f"struts: {len(struts)}")
for kz in range(n):
    print(f"layer {kz}: d={d_layers[kz]:.2f} mm, rho*={vol_layer[kz] / layer_volume:.4f}")
print(f"overall rho* (no node correction): {vol_layer.sum() / (layer_volume * n):.4f}")
print(f"solid strut volume: {vol_layer.sum():.1f} mm^3")
```

**Output**



```
struts: 512
layer 0: d=0.60 mm, rho*=0.0784
layer 1: d=0.70 mm, rho*=0.1066
layer 2: d=0.80 mm, rho*=0.1393
layer 3: d=0.90 mm, rho*=0.1763
overall rho* (no node correction): 0.1251
solid strut volume: 1001.2 mm^3
```

**Key Points**

- The relative density ranges from about 0.078 to 0.176 across the thickness, so the plateau stress of each layer differs substantially and the layers collapse in sequence from the weakest.
- The volume sum ignores overlap at the nodes, so the true solid volume and $\rho^*$ are somewhat lower than the script reports. Use the CAD or CT volume for final mass and density.
- Export the strut list as cylinders with spherical node caps, or convert it to an implicit model, to create a printable mesh. Add node fillets for fatigue and fracture resistance.

---

### Applications

#### Protective Headgear

Expanded polystyrene (EPS) foam is the traditional liner. It crushes once and is permanently damaged. 3D-printed lattice liners offer tunable density gradients, multi-impact capability (with elastomers), integrated ventilation, and custom fit from head scans. Test setups use instrumented headforms dropped onto flat, hemispherical, and kerbstone anvils, measuring peak linear acceleration and, in advanced test setups, rotational kinematics from oblique impacts. Commercial helmets with lattice liners made by continuous liquid interface or similar elastomer processes have been reported, for example in American football and cycling. [Inference] Performance versus conventional liners depends on the test protocol and the specific design.

#### Footwear, Orthotics, and Wearables

Midsoles and insoles need both cushioning (dissipation) and energy return (resilience). Elastomeric lattices let designers vary stiffness regionally to match plantar pressure maps, tuning the loading and unloading hysteresis. Low dissipation ratio $\phi$ means high energy return. High $\phi$ means more cushioning and damping.

#### Automotive and Motorsport

Crash boxes, bumper absorbers, and interior padding rely on a flat plateau and high CFE. AM is typically used for prototypes, motorsport components, and low-volume or customized parts. Lattice-filled tubes and graded cores can tune the force-displacement response. Mass production economics favor conventional processes for high volumes.

#### Aerospace and Space

- **Seat and cargo energy attenuators:** Load-limiting absorbers that cap the force transmitted to occupants or payloads.
- **Landing systems:** Crushable honeycomb cartridges have precedent in lander gear (the Apollo Lunar Module used crushable aluminum honeycomb in its landing struts). AM lattices can offer graded or reusable alternatives.
- **Impact-tolerant leading edges and panels:** Lattice cores in sandwich panels.
- **Launch and separation shock isolation:** Lattice mounts and dampers.

#### Defense and Blast Mitigation

Lattice sandwich cores and graded absorbers can reduce transmitted impulse by progressive core compaction. The impulse, standoff geometry, and fluid-structure interaction dominate the response, so performance claims should come from validated dynamic testing, not from quasi-static data.

#### Packaging and Industrial Protection

Custom lattice inserts protect fragile items. Cushion curves link static stress, drop height, and peak deceleration to select the lattice density. Multi-use packaging benefits from elastomeric lattices that recover between shocks.

#### Robotics, Prosthetics, and Sports Equipment

Compliant robot feet, bumpers, prosthetic sockets and liners, saddles, shin guards, and padding use tuned lattices to reduce peak loads and to match local body pressure.

#### Vibration and Low-Energy Damping

Lattices with viscoelastic constituents provide broadband damping and isolation. In this regime the loss factor and frequency response matter more than crush energy, and the same architecture may need different tuning.

---

### Advanced Concepts

#### Reusable and Recoverable Absorbers

- **Elastic buckling lattices:** Elastomer lattices undergo large reversible buckling and recover. Dissipation is limited, so rebound can be high.
- **Multistable and snap-through absorbers:** Bistable beams dissipate energy during snap-through (through viscoelasticity or friction) and can be reset or can recover on their own, depending on the design.
- **Superelastic NiTi lattices:** Reversible phase transformation dissipates energy with large recoverable strains.
- **Shape-memory polymers:** A crushed lattice can recover its shape on heating, enabling reusable one-shot absorbers.
- **Fluid-filled or shear-thickening-fluid-infused lattices:** Add rate-dependent stiffening. [Inference] Sealing, leakage, and long-term stability are practical concerns.

#### Auxetic Absorbers

A negative Poisson's ratio causes material to flow toward the loaded region. This can increase indentation resistance and local densification beneath a striker. The effect is design- and strain-dependent, and auxetic lattices tend to be bending-dominated, with a lower plateau stress for a given density than stretching-dominated lattices.

#### Hierarchical and Bio-Inspired Designs

Multi-scale lattices stage energy absorption across length scales. Fine-scale features require high-resolution processes, and only a limited set of such designs has been validated at component scale.

---

### Limitations and Challenges

- **Initial peak force:** Many lattices, especially stretching-dominated, exhibit a peak well above the plateau. Without crush initiators or grading, the peak may exceed allowable limits.
- **Rate sensitivity:** Quasi-static data can under-predict dynamic loads, especially at high velocities.
- **Variability:** As-built geometry differs between machines, builds, and positions, which scatters strength and collapse mode.
- **Fracture of as-built metals and rigid polymers:** Brittle failure releases less energy than ductile collapse and can generate debris.
- **Fatigue and repeated impact:** Elastomeric lattices heat up and lose stiffness; metal lattices accumulate damage.
- **Qualification:** Standards for AM lattice absorbers are still limited, so qualification is often application-specific. [Inference]
- **Scaling and cost:** Large absorbers may exceed build volumes or economic thresholds, especially compared to mass-produced foam or honeycomb.
- **Simulation cost and reliability:** Full-resolution contact-rich models are expensive, and peak prediction is sensitive to imperfections.

---

### Common Pitfalls

1. Designing from CAD geometry and ignoring as-built strut thickening, which raises $\rho^*$ and plateau stress.
2. Sizing the absorber to $\varepsilon_d$ with no safety factor, so it bottoms out in the worst case.
3. Using quasi-static plateau stress for a high-speed event without checking inertial enhancement.
4. Reporting only SEA and ignoring peak force or deceleration. High SEA with a high peak can still be unsafe.
5. Testing too few cells, so boundary effects dominate the result.
6. Neglecting platen friction and misalignment, which change the collapse mode.
7. Selecting a brittle as-built material for a mechanism that needs ductile collapse.
8. Forgetting drain paths for powder or resin in sheet-based or closed-cell topologies.
9. Evaluating a reusable absorber after a single impact only, when multi-impact behavior is the requirement.
10. Validating the simulation on the same test used for calibration.

---

**Conclusion**

Lattice energy absorbers turn architecture into a controllable force-displacement curve. The design objective is a long, flat plateau at the allowable force, with an initial peak minimized and a densification strain used with margin. Bending-dominated topologies, density grading, crush initiators, and well-chosen base materials (elastomers for reusability, ductile metals for high-energy single-use absorption) provide the main levers. AM enables these designs but also introduces geometric deviations, roughness, and as-built material behavior that must be measured and fed back into models. A reliable workflow combines energy-balance sizing, explicit simulation calibrated to as-built geometry, rate-aware testing (quasi-static, drop-tower, and repeated-impact), and application-specific qualification.

**Related Topics**

- Gibson–Ashby scaling laws and Maxwell stability criteria for cellular solids
- Triply periodic minimal surface (TPMS) lattices and sheet-based architectures
- Graded and functionally graded lattice design
- Mechanical metamaterials, auxetics, and multistable lattices
- Split-Hopkinson pressure bar testing for cellular materials
- Explicit finite element modeling of lattice crush and impact
- Helmet liner design and head-injury criteria (HIC, rotational metrics)
- Thin-walled crash structures and lattice-filled tubes
- Sandwich panels with lattice cores for blast and impact
- 4D printing and shape-memory lattices for reusable absorbers
- Machine-learning surrogate models and multi-objective optimization for lattice design
- Fatigue and fracture of AM lattice structures
- Micro-CT-based as-built geometry reconstruction and model calibration
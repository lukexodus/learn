## Thermal Management with Lattices and Heat Exchangers


### Overview

**Thermal management** is the control of heat generation, transport, storage, and rejection so that components stay within allowable temperature, gradient, and reliability limits. **Lattice structures** are periodic arrangements of struts, walls, or surfaces with a controlled relative density $\rho^*=\rho_{lattice}/\rho_{solid}$ (the solid volume fraction). Their porosity is $\varepsilon=1-\rho^*$. In heat-transfer hardware, lattices serve as:

- **Extended surfaces:** very large wetted area per unit volume.
- **Flow mixers:** tortuous paths that disrupt thermal boundary layers.
- **Conduction networks:** continuous solid paths that carry heat from a source to the fluid.
- **Heat-exchanger cores:** triply periodic minimal surface (TPMS) sheets that separate two fluids while maximizing interface area.
- **Wicks and thermal-storage enhancers:** capillary structures and conductive matrices for phase-change materials.

Additive manufacturing (AM) is the enabling technology. It builds internal labyrinths, graded cell sizes, conformal channels, integrated headers, and thin-walled TPMS cores as one monolithic part with no brazed or welded joints between flow passages and fins.

**Key Points**

- Lattices raise heat transfer through large surface area per volume ($S_v$, typically hundreds to thousands of m²/m³), but they also raise pressure drop. The design problem is always a **heat-transfer-versus-pumping-power** trade-off.
- Heat flows through the solid **and** the fluid, and the two are usually not in local thermal equilibrium. A **local thermal non-equilibrium (LTNE)** model is often required.
- Solid conductivity drives performance. A topology that is excellent in aluminum or copper may perform poorly in stainless steel or nickel alloys, because most of the heat must travel through thin struts or walls.
- As-built AM geometry (strut thickening, roughness, trapped powder, distorted thin walls) shifts both $h$ and $\Delta P$ significantly relative to CAD. Calibrate with coupons and measured data.
- Reported performance gains depend heavily on the baseline, the Reynolds-number range, and the metric. [Inference] Always compare candidates at equal pumping power, equal pressure drop, or equal volume.

---

### Heat Transfer Fundamentals for Cellular Media

#### Governing Modes

| Mode | Governing relation | Role in lattices |
| --- | --- | --- |
| Conduction | $q=-k\nabla T$ | Heat travels through struts or walls to the fluid interface |
| Convection | $q=hA\,\Delta T$ | Dominant transfer step at the solid-fluid interface |
| Radiation | $q=\sigma\epsilon_r A(T_s^4-T_{surr}^4)$ | Relevant at high temperature, in gas flow, or in vacuum (space radiators) |
| Phase change | $q=\dot{m}h_{fg}$ | Boiling, condensation, melting/solidification in wicks and PCM composites |

#### Lattice Descriptors

| Quantity | Definition | Use |
| --- | --- | --- |
| Relative density $\rho^*$ | Solid volume fraction | Mass, conduction path, wall thickness |
| Porosity $\varepsilon$ | $1-\rho^*$ | Flow area and storage volume |
| Specific surface area $S_v$ | Wetted area per total volume (m²/m³) | Convective area density |
| Hydraulic diameter $D_h$ | $D_h=4\varepsilon/S_v$ | Characteristic length for $Re$ and $Nu$ |
| Permeability $K$ | Darcy coefficient (m²) | Pressure-drop prediction |
| Tortuosity $\tau$ | Flow path length over straight distance | Friction and mixing |
| Interstitial velocity $u$ | $u=u_D/\varepsilon$ | Local flow speed; $u_D$ is the superficial (Darcy) velocity |

Dimensionless groups:

$$Re=\frac{\rho u D_h}{\mu},\qquad Pr=\frac{\mu c_p}{k_f},\qquad Nu=\frac{hD_h}{k_f}$$



$$f_D=\frac{\Delta P}{(L/D_h)\,\tfrac{1}{2}\rho u^2},\qquad j=\frac{Nu}{Re\,Pr^{1/3}}$$

where $f_D$ is the Darcy friction factor and $j$ is the Colburn factor.

**Baseline values for fully developed laminar duct flow** (smooth, constant property):

| Cross-section | $Nu$ (constant wall T) | $Nu$ (constant heat flux) | $f_D\,Re$ |
| --- | --- | --- | --- |
| Circular | 3.66 | 4.36 | 64 |
| Square | 2.98 | 3.61 | 56.9 |
| Parallel plates | 7.54 | 8.23 | 96 |

For turbulent flow in smooth tubes (Gnielinski, valid for roughly $3000<Re<5\times10^{6}$):

$$Nu=\frac{(f/8)(Re-1000)Pr}{1+12.7\sqrt{f/8}\,(Pr^{2/3}-1)},\qquad f=(0.79\ln Re-1.64)^{-2}$$

Lattice passages are rarely in either fully developed regime. [Inference] Mixing and repeated boundary-layer restarts often give $Nu$ well above these laminar values at moderate $Re$, while $f_D$ is also higher than for straight channels.

#### Effective Solid Conductivity

For a lattice with a void phase, the effective conductivity of the solid skeleton is bounded:

$$k_{eff}\le k_s\,\rho^* \quad\text{(parallel / Voigt bound)}$$



$$k_{eff}\le k_s\,\frac{2\rho^*}{3-\rho^*} \quad\text{(Hashin–Shtrikman upper bound, 3D isotropic)}$$

The Hashin–Shtrikman bound is tighter and applies to isotropic microstructures. Real lattices fall below the bound. Stretching-dominated, strut-aligned architectures (octet, FCC) approach it along strut directions. Bending-dominated or sparsely connected architectures conduct less. For a fluid-filled lattice, the stagnant (no-flow) effective conductivity combines both phases, and a common first-order estimate is the parallel model:

$$k_{eff,0}\approx(1-\varepsilon)k_{s,eff}+\varepsilon k_f$$

[Inference] This parallel estimate is an upper estimate, and for measured lattices the series-parallel combination or a measured value is more reliable.

#### Fin Efficiency of Struts

Treating a cylindrical strut of diameter $d$ and length $L$ as a pin fin with an adiabatic tip:

$$m=\sqrt{\frac{4h}{k_s d}},\qquad \eta_f=\frac{\tanh(mL)}{mL}$$

The overall surface efficiency with fin area $A_f$ and total area $A$ is:

$$\eta_o=1-\frac{A_f}{A}\left(1-\eta_f\right)$$

A low $\eta_f$ means the strut tips are not contributing to heat transfer. This is common for gas-side lattices ($h$ of tens of W/m²K) in low-conductivity alloys, and it is why high-conductivity base materials and short, thick struts are favored for heat exchangers.

For a two-fluid exchanger with a wall of thickness $t_w$ and conductivity $k_w$:

$$\frac{1}{UA}=\frac{1}{\eta_{o,h}h_hA_h}+\frac{t_w}{k_wA_w}+\frac{1}{\eta_{o,c}h_cA_c}$$

#### Local Thermal Non-Equilibrium (LTNE) Model

When fluid and solid temperatures differ locally, a homogenized two-equation model is used:

$$\varepsilon\rho_fc_f\frac{\partial T_f}{\partial t}+\rho_fc_f\,\mathbf{u}_D\cdot\nabla T_f=\nabla\cdot\left(k_{f,eff}\nabla T_f\right)+h_{sf}a_{sf}\left(T_s-T_f\right)$$



$$(1-\varepsilon)\rho_sc_s\frac{\partial T_s}{\partial t}=\nabla\cdot\left(k_{s,eff}\nabla T_s\right)-h_{sf}a_{sf}\left(T_s-T_f\right)$$

where $h_{sf}$ is the interstitial heat-transfer coefficient and $a_{sf}$ is the specific interfacial area ($S_v$). The single-equation local thermal equilibrium (LTE) model is acceptable only when $h_{sf}a_{sf}$ is large relative to conduction and convection (very fine lattices at low flow). It over-predicts performance when the solid is much hotter than the fluid.

#### Pressure Drop: Darcy–Forchheimer

For flow through a lattice treated as a porous medium:

$$-\frac{dP}{dx}=\frac{\mu}{K}u_D+\frac{\rho C_F}{\sqrt{K}}u_D^2$$

The first term is viscous (Darcy) and the second is form (inertial) drag. $K$ and $C_F$ are topology-specific and are typically extracted from unit-cell CFD with periodic boundary conditions or from flow-bench tests.

Pumping power for volumetric flow rate $\dot{V}$:

$$P_{pump}=\Delta P\,\dot{V}=\frac{\Delta P\,\dot{m}}{\rho}$$

#### Heat-Exchanger Rating: $\varepsilon$–NTU and LMTD

$$C_{min}=\min(\dot{m}c_p)_h,(\dot{m}c_p)_c,\qquad NTU=\frac{UA}{C_{min}},\qquad C_r=\frac{C_{min}}{C_{max}}$$



$$Q=\varepsilon_{HX}\,C_{min}\left(T_{h,in}-T_{c,in}\right)$$

For a counterflow exchanger:

$$\varepsilon_{HX}=\frac{1-\exp\left[-NTU(1-C_r)\right]}{1-C_r\exp\left[-NTU(1-C_r)\right]}\quad(C_r<1),\qquad \varepsilon_{HX}=\frac{NTU}{1+NTU}\quad(C_r=1)$$

For test data, with $\Delta T_1$ and $\Delta T_2$ being the terminal temperature differences:

$$Q=UA\,\Delta T_{lm},\qquad \Delta T_{lm}=\frac{\Delta T_1-\Delta T_2}{\ln(\Delta T_1/\Delta T_2)}$$

#### Thermal-Hydraulic Performance Metrics

| Metric | Definition | Meaning |
| --- | --- | --- |
| Effectiveness $\varepsilon_{HX}$ | $Q/Q_{max}$ | How close the exchanger is to the thermodynamic limit |
| Volumetric power density | $Q/V$ (kW/L) | Compactness |
| Gravimetric power density | $Q/m$ (kW/kg) | Weight efficiency |
| Colburn $j/f$ | Ratio of heat to friction | Area-goodness comparison |
| Performance evaluation criterion (PEC) | $\dfrac{Nu/Nu_0}{(f/f_0)^{1/3}}$ | Heat-transfer gain at equal pumping power; $>1$ means the lattice beats the baseline |
| Thermal resistance $R_{th}$ | $(T_{max}-T_{in})/Q$ | Heat-sink and cold-plate figure of merit |
| Pumping-power ratio | $P_{pump}/Q$ | Parasitic cost of cooling |

---

### Lattice Architectures for Thermal Applications

| Architecture | Class | Thermal characteristics | AM considerations |
| --- | --- | --- | --- |
| **BCC, FCC, octet, Kelvin, diamond** | Strut-based | Good conduction along struts; moderate mixing; open-cell flow | Inclined struts need orientation or support planning; node thickening |
| **Pin-fin / staggered pillar arrays** | Strut-based | Well characterized correlations; strong boundary-layer restarts | Vertical pins print support-free in many processes |
| **Honeycomb / microchannel arrays** | Prismatic | Low $\Delta P$, predictable laminar flow | Channels aligned with build direction are self-supporting |
| **Skeletal TPMS** (solid network) | Smooth, strut-like | Smooth curvature, continuous conduction network, lower stress concentration | Fine channels need powder or resin removal |
| **Sheet TPMS** | Smooth, wall-like | Divides volume into two interpenetrating labyrinths; natural two-fluid exchanger | Long, narrow, tortuous passages; hard powder evacuation |
| **Voronoi / stochastic foam** | Irregular | Isotropic, strong mixing | High $\Delta P$; harder to reproduce and qualify |
| **Graded lattices** | Variable density or cell size | Place more surface where the heat flux is high | Smooth gradients avoid abrupt flow resistance steps |
| **Hierarchical / vascular networks** | Branching | Low-resistance distribution and collection | Very fine terminal features |

#### TPMS Level-Set Functions

With dimensionless coordinates $x=2\pi X/L$, $y=2\pi Y/L$, $z=2\pi Z/L$ and a unit-cell size $L$, the common TPMS approximations are:

$$\text{Gyroid: }\phi=\sin x\cos y+\sin y\cos z+\sin z\cos x$$



$$\text{Schwarz-P: }\phi=\cos x+\cos y+\cos z$$



$$\text{Schwarz-D: }\phi=\sin x\sin y\sin z+\sin x\cos y\cos z+\cos x\sin y\cos z+\cos x\cos y\sin z$$



$$\text{IWP: }\phi=2(\cos x\cos y+\cos y\cos z+\cos z\cos x)-(\cos 2x+\cos 2y+\cos 2z)$$



$$\text{Neovius: }\phi=3(\cos x+\cos y+\cos z)+4\cos x\cos y\cos z$$

- **Skeletal (solid-network) form:** $\phi\ge c$ (or $\phi\le c$). One side is solid, the other is a single connected void.
- **Sheet form:** $|\phi|\le c$ (or $\phi^2\le c^2$). The solid is a wall of thickness controlled by $c$, and the void splits into two separate labyrinths. This is the natural geometry for a two-fluid heat exchanger.
- **Grading:** make $c$, $L$, or both functions of position, $c(\mathbf{x})$ and $L(\mathbf{x})$, to tune local surface area, wall thickness, and flow resistance.

The zero-level surface of the gyroid is a minimal surface (zero mean curvature). For $c\ne0$ the offset surfaces are approximations rather than exact minimal surfaces, which is acceptable for engineering use.

[Inference] Several studies report that sheet-TPMS cores (gyroid, Schwarz-D, Schwarz-P) deliver higher heat transfer per unit pressure drop and higher compactness than straight-channel or plate-fin baselines in some regimes, with the best topology depending on $Re$, wall thickness, and the metric used. Treat rankings as case-specific.

#### Why TPMS Cores Suit Heat Exchangers

- **Large, continuous interface:** For a gyroid sheet, the midsurface area per unit volume is about $3.09/L$, so a 6 mm cell has roughly 500 m²/m³ of wetted area per fluid side.
- **No sharp internal corners:** smooth, continuous surfaces reduce stress concentrations and local stagnation.
- **Mixing:** continuous curvature changes the flow direction without the abrupt separation of pin fins. [Inference] Transition to turbulent-like mixing is often reported at lower $Re$ than in straight channels.
- **Self-supporting:** many sheet-TPMS orientations avoid sacrificial supports, but overhang angles still depend on the build direction.
- **Mechanical stiffness:** the wall acts as a distributed, pressure-bearing membrane network. [Inference] Burst and fatigue behavior must be validated experimentally.

---

### Heat Exchanger and Cooling Configurations

#### Core Concept

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="Counterflow lattice heat exchanger core">
<title>Counterflow lattice heat-exchanger core (svg_diagram)</title>
<text x="320" y="26" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">Counterflow lattice heat-exchanger core (svg_diagram)</text>
<rect x="120" y="90" width="400" height="220" fill="none" stroke="currentColor" stroke-width="3" />
<path d="M120 150 C 170 120, 220 180, 270 150 S 370 120, 420 150 S 480 170, 520 150" fill="none" stroke="currentColor" stroke-width="2.5" />
<path d="M120 200 C 170 170, 220 230, 270 200 S 370 170, 420 200 S 480 220, 520 200" fill="none" stroke="currentColor" stroke-width="2.5" />
<path d="M120 250 C 170 220, 220 280, 270 250 S 370 220, 420 250 S 480 270, 520 250" fill="none" stroke="currentColor" stroke-width="2.5" />
<line x1="40" y1="125" x2="118" y2="125" stroke="currentColor" stroke-width="3" />
<polygon points="118,125 104,118 104,132" fill="currentColor" />
<line x1="522" y1="125" x2="600" y2="125" stroke="currentColor" stroke-width="3" />
<polygon points="600,125 586,118 586,132" fill="currentColor" />
<line x1="600" y1="275" x2="522" y2="275" stroke="currentColor" stroke-width="3" stroke-dasharray="8,5" />
<polygon points="522,275 536,268 536,282" fill="currentColor" />
<line x1="118" y1="275" x2="40" y2="275" stroke="currentColor" stroke-width="3" stroke-dasharray="8,5" />
<polygon points="40,275 54,268 54,282" fill="currentColor" />
<text x="40" y="112" font-size="13" font-family="sans-serif" fill="currentColor">Hot inlet</text>
<text x="535" y="112" font-size="13" font-family="sans-serif" fill="currentColor">Hot outlet</text>
<text x="535" y="300" font-size="13" font-family="sans-serif" fill="currentColor">Cold inlet</text>
<text x="40" y="300" font-size="13" font-family="sans-serif" fill="currentColor">Cold outlet</text>
<text x="320" y="338" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Solid line: hot stream. Dashed line: cold stream.</text>
<text x="320" y="358" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Thin TPMS wall (thickness t) separates the two labyrinths and maximizes interface area.</text>
<text x="320" y="378" text-anchor="middle" font-size="13" font-family="sans-serif" fill="currentColor">Headers and manifolds are printed integrally with the core.</text>
</svg>

#### Common Configurations

| Hardware | Role of the lattice | Typical fluids | Notes |
| --- | --- | --- | --- |
| **TPMS liquid-liquid or gas-liquid exchanger** | Two interpenetrating labyrinths with a shared wall | Water-glycol, oil, fuel, refrigerant, air | Uniform distribution depends on headers |
| **Lattice-filled cold plate** | Lattice replaces straight fins or microchannels over a heat source | Water-glycol, dielectric coolants | Spreads heat in 3D; good for non-uniform heat flux maps |
| **Air-cooled lattice heat sink** | Lattice or pin-fin array in a duct | Air | Low $h$, so fin efficiency and flow bypass dominate |
| **Plate-fin with lattice fins** | Lattice fins replace louvered or offset strip fins | Gas-liquid | Tunable local density |
| **Recuperators and regenerators** | Compact gas-gas core | Hot exhaust and compressed air | High temperature favors nickel alloys, but their low conductivity limits fin efficiency |
| **Heat pipes and vapor chambers** | Printed wick structures | Water, ammonia, methanol (working fluid depends on material compatibility) | Capillary and permeability trade-off |
| **PCM thermal-storage composites** | Conductive metallic matrix inside a phase-change material | Paraffins, salt hydrates | Raises effective conductivity but displaces storage volume |
| **Conformal-cooling tooling** | Lattice-supported channels following the part surface | Water, oil | Used in injection molds and dies; improves cycle time and uniformity |
| **Regeneratively cooled structures** | Integrated channels and lattices in walls of chambers and nozzles | Propellants | Requires high-conductivity, high-temperature alloys |
| **Thermal metamaterials** | Anisotropic or spatially varying conduction | Solid conduction | Heat steering, concentrating, or spreading |

#### Flow Distribution and Headers

A good core can be wasted by a poor header. Maldistribution (uneven flow across the core) lowers effectiveness and creates hot spots.

- Keep inlet-to-core area ratios gradual and avoid abrupt expansions.
- Use guide vanes, tapered manifolds, or a pressure-drop-matching zone at the core inlet.
- Make the core pressure drop large relative to the header pressure variation, which promotes uniform flow.
- Print header geometry with the core so that no leak path forms at a joint.
- Verify with CFD and flow-bench testing, since small as-built deviations can produce large maldistribution.

#### Clogging, Fouling, and Filtration

Narrow, tortuous passages are prone to blockage from particles, residual powder, corrosion products, or scale. Include inlet filtration sized below the smallest passage dimension, specify clean-room-style flushing at commissioning, and choose fluids with controlled chemistry.

---

### Materials for Thermal Lattices

| Material | Approx. thermal conductivity (W/m·K) | Typical AM process | Notes |
| --- | --- | --- | --- |
| Pure copper | About 300 to 390 | LPBF (often green or blue laser), EBM, binder jetting | Highest conductivity; high laser reflectivity makes LPBF demanding; density and oxygen content affect $k$ [Inference] |
| CuCrZr | About 250 to 330 after aging | LPBF | Higher strength than pure copper; conductivity depends on heat treatment |
| GRCop-family copper alloys | About 300 or higher [Inference] | LPBF | Developed for high-heat-flux, high-temperature applications |
| AlSi10Mg | About 100 to 180 depending on heat treatment | LPBF | Light, common for heat exchangers; as-built conductivity is lower than after stress relief |
| Other Al alloys | Varies | LPBF | Printability varies by alloy |
| Ti-6Al-4V | About 6 to 7 | LPBF, EBM | Poor conductor; used for strength, corrosion resistance, or biocompatibility |
| 316L stainless steel | About 13 to 16 | LPBF, binder jetting | Corrosion resistant; conduction-limited fins |
| Inconel 718 / 625 | About 10 to 12 | LPBF, DED | High temperature; conduction-limited fins |
| Silicon carbide, alumina | Alumina about 25 to 30; SiC about 100 to 270 depending on grade | Binder jetting, stereolithography, sintering | Corrosion and temperature resistance; brittle |
| Polymers (PA12, photopolymers) | About 0.2 to 0.5 | SLS, MJF, SLA/DLP | Low-conductivity insulation or low-temperature fluid handling |
| Thermally conductive composites | Varies widely | FFF, DIW | Filler loading and orientation set properties |

[Inference] The conductivity values above are indicative ranges from commonly reported data. As-built conductivity varies with density, oxygen content, grain structure, heat treatment, and orientation, so measure it on witness coupons from the same build.

**Selection guidance**

- **Heat exchangers with high-conductivity walls:** copper alloys or aluminum.
- **Corrosive or high-temperature fluids:** nickel alloys, stainless steel, or ceramics, with a thin-wall, short-path design to offset low conductivity.
- **Weight-sensitive hardware:** aluminum alloys, with a heat treatment that balances conductivity and strength.
- **Galvanic and fluid compatibility:** copper-aluminum couples, dissimilar manifold materials, and some coolants can cause corrosion. Check compatibility before selecting materials and coolants.
- **Thermal expansion:** mismatched expansion between the core and the attached structure produces thermal stress during start-up and shutdown.

---

### AM Processes and Design for Additive Manufacturing (DfAM)

| Process | Strengths | Limitations for thermal lattices |
| --- | --- | --- |
| **LPBF** | Fine features, wide alloy range, dense parts | Powder trapped in narrow labyrinths; support removal; roughness; residual stress |
| **EBM** | Lower residual stress, pure copper capability | Coarser features and rougher surfaces |
| **Binder jetting** | Support-free, copper and ceramics, lower cost per part | Sintering shrinkage and distortion; lower density unless densified |
| **DED** | Large parts, repair | Poor fine-feature resolution |
| **SLA / DLP** | Fine polymer prototypes of flow geometry | Limited temperature and conductivity; resin removal |
| **SLS / MJF** | Support-free polymer cores | Powder removal in closed passages |
| **Ceramic AM** | High temperature, corrosion resistance | Debinding and sintering shrinkage; brittleness |

#### DfAM Rules for Lattice Heat-Transfer Hardware

1. **Plan powder (or resin) removal first.** Every labyrinth needs an inlet and outlet, and large cores benefit from additional drain ports that are closed or plugged afterward. If a passage cannot be cleaned, it cannot be used.
2. **Keep passages above a reliable minimum size.** [Inference] Hydraulic diameters below about 0.5 to 1 mm are difficult to clean and inspect in LPBF, and the as-built passage is smaller than the CAD value because of powder adhesion and stair-stepping.
3. **Choose wall thickness for strength and printability.** Very thin walls (about 0.2 to 0.4 mm in LPBF [Inference]) can reduce conduction resistance, but they risk porosity, leaks, and distortion. Validate by pressure and leak testing.
4. **Orient to minimize overhangs.** Surfaces steeper than about 45° from the build plate usually print without supports in metal powder bed fusion. Choose the build orientation so that TPMS walls and struts remain self-supporting where possible.
5. **Account for roughness.** As-built internal surfaces have an arithmetic roughness $R_a$ on the order of 5 to 20 μm in many LPBF processes [Inference]. Roughness often increases $h$ but also increases friction and fouling risk. Surface treatments (chemical etching, electrochemical polishing, abrasive flow) reduce roughness but also remove material and change the wall thickness.
6. **Smooth gradients.** Vary cell size and wall thickness gradually. Abrupt steps cause flow separation and local hot spots.
7. **Integrate headers, manifolds, and fittings** into the build, and reinforce them for the pressure rating.
8. **Add fillets** where struts meet walls or plates to reduce stress concentrations and improve heat spreading.
9. **Design for thermal stress.** Use compliant transitions or flexible features between hot and cold regions to relieve differential expansion.
10. **Include inspection access.** CT scanning, borescope paths, and witness coupons make verification possible.
11. **Compensate as-built geometry.** Measure strut or wall thickness by CT or microscopy and update $\rho^*$, $S_v$, and $D_h$ in the model.
12. **Post-process deliberately.** Stress relief, HIP (hot isostatic pressing), and machining of sealing surfaces change properties and tolerances.

**Common AM-Induced Effects**

| Effect | Thermal consequence | Mitigation |
| --- | --- | --- |
| Wall thickening or thinning | Shifts $S_v$, $D_h$, $\Delta P$, and $UA$ | CT-based calibration |
| Residual powder | Blocks passages; adds mass and contamination | Dedicated cleaning protocols, flow verification |
| Surface roughness | Higher $\Delta P$, altered $h$, fouling | Surface finishing, measured friction factors |
| Porosity or lack of fusion | Leakage, reduced conductivity | Process qualification, HIP, leak testing |
| Residual stress and distortion | Warped headers, crack initiation | Stress relief, support strategy |
| Anisotropic conductivity | Direction-dependent heat paths | Orientation and measured coupons |

---

### Modeling and Simulation

#### Modeling Hierarchy

| Level | Method | Typical use |
| --- | --- | --- |
| 1 | Analytical $\varepsilon$–NTU, correlations, fin models | Concept sizing and sensitivity |
| 2 | Homogenized porous-media model (Darcy–Forchheimer plus LTE or LTNE) | Full-device simulation, system integration |
| 3 | Unit-cell CFD with periodic boundary conditions | Extract $K$, $C_F$, $h_{sf}$, $Nu$, and $f$ versus $Re$ |
| 4 | Full conjugate heat transfer (CHT) CFD | Final design, flow distribution, hot-spot prediction |
| 5 | Thermo-mechanical FE | Thermal stress, pressure stress, fatigue |
| 6 | Surrogates and machine learning | Design-space exploration, inverse design |

#### Unit-Cell Protocol for Closure Data

1. Build a periodic unit cell (or a few cells, to capture entrance effects) from as-built or nominal geometry.
2. Impose periodic velocity and a driving pressure gradient (or a mass flow); for thermal periodicity, use a scaled temperature or a constant heat-flux condition.
3. Solve across a range of $Re$ in the laminar and transitional regimes.
4. Compute $\Delta P/L$ to fit $K$ and $C_F$, and compute $h_{sf}$ from the heat balance and interface temperatures.
5. Feed these closures into the homogenized LTNE model for the full device.

#### Numerical Practice

- **Turbulence:** Use laminar solvers where $Re$ is low. For transitional lattice flow, transition-sensitive RANS (e.g., $k$–$\omega$ SST variants) or scale-resolving methods may be needed. [Inference] RANS models can mispredict separation and mixing in tortuous passages.
- **Mesh:** Resolve thin walls with several cells across the thickness in the solid. In the fluid, use inflation layers at walls and a mesh-independence study.
- **Conjugate coupling:** Solve fluid and solid together, with the solid's measured conductivity.
- **Temperature-dependent properties:** Essential for oils, refrigerants, and large temperature spans.
- **Validation:** Compare against measured $\Delta P$, outlet temperatures, and where possible full-field surface temperatures.
- **Uncertainty:** Report mesh, turbulence-model, and as-built geometry uncertainty.

#### Optimization and Data-Driven Design

- **Parametric sweeps:** vary cell size, wall thickness, and grading functions.
- **Topology optimization for conjugate heat transfer:** density-based methods with Brinkman penalization optimize the solid-fluid layout. Computational cost is high, and the results often need smoothing and a manufacturability filter.
- **Multi-objective optimization:** minimize $\Delta P$ and mass while maximizing $Q$ (for example with genetic algorithms).
- **Surrogates:** Gaussian-process, neural-network, or reduced-order models map geometry parameters to $Nu$, $f$, and $K$.
- **Inverse design:** generative models propose geometries for target performance. [Inference] These models are reliable only within the training range and must be checked for printability.

---

### Design and Qualification Workflow

```mermaid
flowchart TD
    A["Define duty: heat load, fluids, temperatures, flow rates, allowable pressure drop, envelope, mass"] --> B["Select material and AM process"]
    B --> C["Choose architecture: TPMS sheet, pin-fin, strut lattice, graded"]
    C --> D["Size with epsilon-NTU and correlations"]
    D --> E["Unit-cell CFD: extract K, C_F, Nu, f"]
    E --> F["Full-device homogenized or CHT simulation with headers"]
    F --> G{"Meets Q, pressure drop, mass, hot-spot limits?"}
    G -- "No" --> H["Adjust cell size, wall thickness, grading, header design"]
    H --> D
    G -- "Yes" --> I["DfAM check: powder removal, overhangs, wall thickness, pressure rating"]
    I --> J["Print, stress relieve, clean, finish surfaces"]
    J --> K["CT inspection, leak and proof-pressure tests"]
    K --> L["Thermal-hydraulic test: Q, pressure drop, effectiveness, flow distribution"]
    L --> M{"Matches model?"}
    M -- "No" --> N["Calibrate with as-built geometry and measured k, roughness"]
    N --> F
    M -- "Yes" --> O["Qualify: thermal cycling, vibration, fouling, burst, batch repeatability"]
```

---

### Characterization and Testing

#### Material and Geometry

- **Thermal diffusivity:** laser flash method (ASTM E1461).
- **Specific heat:** differential scanning calorimetry (ASTM E1269).
- **Conductivity:** $k=\alpha\rho c_p$, using measured density, or steady-state comparative methods (e.g., ASTM E1225 for guarded comparative longitudinal heat flow).
- **Geometry:** micro-CT for wall thickness, passage size, internal defects, and trapped powder; optical or electron microscopy for roughness.
- **Density and porosity:** Archimedes method and CT.

#### Thermal-Hydraulic Performance

- **Flow bench:** measure $\Delta P$ versus flow rate to extract $K$, $C_F$, and $f_D$.
- **Heat-exchanger test loop:** measure inlet and outlet temperatures and flow rates on both sides, then compute $Q$ from each side, check the **energy balance** (agreement within a few percent is a typical acceptance target [Inference]), and compute $UA$, $\varepsilon_{HX}$, and $NTU$. Test-method guidance exists in standards such as ASME PTC 12.5 for single-phase heat exchangers. Confirm the current edition and applicability.
- **Wilson-plot method:** isolate one side's convective coefficient by varying that side's flow while holding the other side constant. Fit $1/UA$ versus $Re^{-n}$.
- **Infrared thermography and thermocouples:** surface temperature maps and local hot spots. Account for emissivity and thermocouple placement error.
- **Flow visualization:** PIV in transparent, refractive-index-matched models for maldistribution and mixing.
- **Uncertainty analysis:** propagate measurement uncertainty into $Nu$ and $f$. Low-$\Delta T$ tests amplify temperature-measurement error.

#### Structural and Reliability Testing

- **Proof and burst pressure,** helium leak testing for thin walls.
- **Thermal cycling and thermal shock** for fatigue at headers and wall joints.
- **Vibration and shock** per the application.
- **Corrosion, erosion, and fouling** with representative coolant and contaminants.
- **Pressure-equipment regulations** (such as the ASME Boiler and Pressure Vessel Code and the European Pressure Equipment Directive) may apply, and qualification of AM parts is typically case-specific. [Inference]

---

### Practical Examples

#### Example 1: Rating a Sheet-TPMS Counterflow Core with $\varepsilon$–NTU

A gyroid-sheet aluminum core (80 mm × 80 mm cross-section, 150 mm flow length, 6 mm cells, 0.4 mm wall) carries water on both sides at 0.10 kg/s. The hot inlet is 80 °C and the cold inlet is 20 °C. The Nusselt number and friction constant are assumptions that should be replaced by measured or CFD values.

```python
import numpy as np

def eps_counterflow(ntu, cr):
    if abs(1.0 - cr) < 1e-9:
        return ntu / (1.0 + ntu)
    e = np.exp(-ntu * (1.0 - cr))
    return (1.0 - e) / (1.0 - cr * e)

# ---- Core geometry (sheet-TPMS counterflow core, both fluids water) ----
W, H, Lf = 0.08, 0.08, 0.15          # width, height, flow length (m)
V = W * H * Lf                       # core volume (m^3)
cell = 6.0e-3                        # TPMS cell size (m)
t_wall = 0.4e-3                      # wall thickness (m)
a_mid = 3.09 / cell                  # midsurface area per unit volume (1/m), gyroid approx.
k_wall = 150.0                       # wall conductivity (W/m.K), as-built AlSi10Mg assumption

A_ht = a_mid * V                     # wetted area per fluid side (m^2)
rho_rel = a_mid * t_wall             # relative density of the wall
eps_side = (1.0 - rho_rel) / 2.0     # void fraction available to each fluid
Dh = 4.0 * eps_side / a_mid          # hydraulic diameter per side (m)

# ---- Fluid properties (water near 50 C) ----
rho, mu, kf, cp = 988.0, 5.5e-4, 0.64, 4180.0
mdot_h = mdot_c = 0.10               # kg/s
T_hi, T_ci = 80.0, 20.0              # inlet temperatures (C)

# ---- Assumed thermal-hydraulic closures (replace with measured/CFD values) ----
Nu = 5.0                             # assumed laminar-regime Nusselt number
fRe = 120.0                          # assumed Darcy friction constant f*Re for the tortuous passage

h = Nu * kf / Dh
R_tot = 1.0 / (h * A_ht) + t_wall / (k_wall * A_ht) + 1.0 / (h * A_ht)
UA = 1.0 / R_tot

C = mdot_h * cp
Cr = 1.0
NTU = UA / C
eff = eps_counterflow(NTU, Cr)
Q = eff * C * (T_hi - T_ci)
T_ho = T_hi - Q / C
T_co = T_ci + Q / C

A_front_side = W * H * eps_side
u = mdot_h / (rho * A_front_side)
Re = rho * u * Dh / mu
f = fRe / Re
dP = f * (Lf / Dh) * 0.5 * rho * u**2
P_pump = dP * mdot_h / rho

print(f"Wall relative density rho*: {rho_rel:.3f}")
print(f"Wetted area per side:       {A_ht:.3f} m^2")
print(f"Hydraulic diameter:         {Dh*1e3:.2f} mm")
print(f"h:                          {h:.0f} W/m^2K")
print(f"UA:                         {UA:.1f} W/K")
print(f"NTU:                        {NTU:.3f}")
print(f"Effectiveness:              {eff:.3f}")
print(f"Heat duty:                  {Q/1e3:.2f} kW")
print(f"Outlets (hot/cold):         {T_ho:.1f} / {T_co:.1f} C")
print(f"Re (Dh):                    {Re:.0f}")
print(f"Pressure drop per side:     {dP:.1f} Pa")
print(f"Pumping power per side:     {P_pump*1e3:.2f} mW")
```

**Output**



```
Wall relative density rho*: 0.206
Wetted area per side:       0.494 m^2
Hydraulic diameter:         3.08 mm
h:                          1038 W/m^2K
UA:                         256.2 W/K
NTU:                        0.613
Effectiveness:              0.380
Heat duty:                  9.53 kW
Outlets (hot/cold):         57.2 / 42.8 C
Re (Dh):                    221
Pressure drop per side:     20.7 Pa
Pumping power per side:     2.10 mW
```

**Key Points**

- Wall conduction is negligible here (about $5\times10^{-6}$ K/W against about $2\times10^{-3}$ K/W per convective side), so $UA$ is controlled by the two convective resistances. Thinning the wall barely helps, while raising $h$ or area does.
- The very low pressure drop shows the core is far from its pumping limit. Smaller cells, a longer path, or a higher flow rate would raise $UA$ at the cost of $\Delta P$.
- $C_r=1$ (balanced flows) gives $\varepsilon_{HX}=NTU/(1+NTU)$. Effectiveness rises slowly at high NTU, so doubling area does not double duty.
- The assumed $Nu=5$ and $f_D Re=120$ are placeholders. Behavior varies with geometry, roughness, and flow regime.

#### Example 2: Estimating Gyroid-Sheet Density and Surface Area

The script samples the gyroid level-set function on a voxel grid, computes the sheet solid fraction for $|\phi|\le c$, and estimates the interface area from $\int\delta(\phi-c)|\nabla\phi|\,dV$. A smoothed Dirac delta avoids the staircase bias of counting voxel faces.

```python
import numpy as np

N = 128                                    # voxels per cell edge
g = (np.arange(N) + 0.5) / N * 2.0 * np.pi # one full period, cell-centred
x, y, z = np.meshgrid(g, g, g, indexing="ij")

phi = np.sin(x) * np.cos(y) + np.sin(y) * np.cos(z) + np.sin(z) * np.cos(x)
gx = np.cos(x) * np.cos(y) - np.sin(z) * np.sin(x)
gy = -np.sin(x) * np.sin(y) + np.cos(y) * np.cos(z)
gz = -np.sin(y) * np.sin(z) + np.cos(z) * np.cos(x)
gmag = np.sqrt(gx**2 + gy**2 + gz**2)      # |grad phi| per radian of cell phase

def delta(s, eps=0.06):
    """Smoothed Dirac delta used to integrate area = int delta(phi - c) |grad phi| dV."""
    return np.exp(-(s / eps) ** 2) / (eps * np.sqrt(np.pi))

def sheet_stats(c):
    """Sheet gyroid |phi| <= c. Returns solid fraction rho* and two-sided area
    per volume expressed as S_v*L (dimensionless; divide by cell size L for 1/m)."""
    rho = np.mean(np.abs(phi) <= c)
    s_pos = np.mean(delta(phi - c) * gmag) * 2.0 * np.pi   # one bounding surface
    s_neg = np.mean(delta(phi + c) * gmag) * 2.0 * np.pi   # the other (equal by symmetry)
    return rho, s_pos + s_neg

print(f"{'c':>5} {'rho*':>7} {'S_v*L':>8} {'t/L (approx)':>13}")
for c in (0.1, 0.2, 0.3, 0.4, 0.5, 0.6):
    rho, s2 = sheet_stats(c)
    print(f"{c:5.2f} {rho:7.3f} {s2:8.3f} {2.0 * rho / s2:13.4f}")

L = 6.0e-3
rho, s2 = sheet_stats(0.4)
print(f"\nFor L = 6 mm and c = 0.4:")
print(f"  rho*                 = {rho:.3f}")
print(f"  two-sided S_v        = {s2 / L:.0f} m^2/m^3")
print(f"  wall thickness       = {2.0 * rho / s2 * L * 1e3:.2f} mm")
print(f"  midsurface area/vol  = {s2 / 2.0 / L:.0f} m^2/m^3")
```

**Output**



```
    c    rho*  S_v*L  t/L (approx)
 0.10   0.064    6.170        0.0207
 0.20   0.129    6.136        0.0419
 0.30   0.193    6.078        0.0634
 0.40   0.258    5.996        0.0860
 0.50   0.323    5.887        0.1097
 0.60   0.390    5.748        0.1356

For L = 6 mm and c = 0.4:
  rho*                 = 0.258
  two-sided S_v        = 999 m^2/m^3
  wall thickness       = 0.52 mm
  midsurface area/vol  = 500 m^2/m^3
```

**Key Points**

- As $c\to0$, $S_vL\to6.17$, which is twice the gyroid midsurface area per unit volume (about $3.09/L$) and confirms the area estimate used in Example 1.
- Wall thickness scales with $L$ at fixed $c$, so $t/L$ is a convenient scale-free design variable. Halving $L$ halves $t$ and doubles $S_v$ at the same $\rho^*$.
- The relation $t\approx2\rho^*/S_v$ is an approximation that holds for thin walls. For final design use CAD or CT volume and area.
- Grid resolution and the delta width $\epsilon$ introduce small errors, so check convergence by changing $N$ and the delta width.

#### Example 3: Extracting a Nusselt Correlation with a Wilson Plot and Scoring with PEC

The script generates synthetic exchanger data with a hidden correlation and 1.5% scatter, recovers the coefficient and exponent with a modified Wilson plot, and then scores the lattice against a smooth laminar channel at equal pumping power. The data are illustrative, not measurements.

```python
import numpy as np

rng = np.random.default_rng(42)

# ---------- Synthetic "measured" data for a lattice core (illustrative only) ----------
Pr, kf, Dh, A = 5.0, 0.60, 2.5e-3, 0.40          # Prandtl, W/m.K, m, m^2 (cold-side wetted area)
Re = np.array([150, 250, 400, 650, 1000, 1500, 2200, 3200], dtype=float)
Nu_true = 0.12 * Re**0.65 * Pr**(1/3)             # hidden "truth" used to generate data
h_true = Nu_true * kf / Dh
R_other = 2.0e-3                                  # hot-side + wall resistance (K/W), held fixed
UA = 1.0 / (1.0 / (h_true * A) + R_other)
UA_meas = UA * (1.0 + 0.015 * rng.standard_normal(Re.size))   # 1.5 % measurement scatter

# ---------- Modified Wilson plot: 1/UA = a / Re^n + b ----------
y = 1.0 / UA_meas
best = None
for n in np.arange(0.3, 1.001, 0.005):
    X = np.column_stack([Re**(-n), np.ones_like(Re)])
    coef, res, *_ = np.linalg.lstsq(X, y, rcond=None)
    sse = float(np.sum((X @ coef - y) ** 2))
    if best is None or sse < best[0]:
        best = (sse, n, coef)
sse, n_fit, (a_fit, b_fit) = best

# a = 1 / (A * C * k/Dh * Pr^(1/3))  ->  C = 1 / (a * A * (k/Dh) * Pr^(1/3))
C_fit = 1.0 / (a_fit * A * (kf / Dh) * Pr ** (1/3))
print(f"Fitted exponent n:        {n_fit:.3f}  (true 0.650)")
print(f"Fitted coefficient C:     {C_fit:.4f}  (true 0.1200)")
print(f"Fitted other resistance:  {b_fit*1e3:.3f} K/kW  (true 2.000)")

# ---------- Thermal-hydraulic comparison against a smooth-channel baseline ----------
# Baseline: laminar straight channel, Nu0 = 3.66, f0*Re = 64 (circular, Darcy)
def pec(Nu, f, Nu0, f0):
    return (Nu / Nu0) / (f / f0) ** (1.0 / 3.0)

Re_c = 600.0
Nu_lat = C_fit * Re_c**n_fit * Pr ** (1/3)
f_lat = 8.0 * Re_c ** -0.5                        # illustrative lattice friction correlation
Nu0, f0 = 3.66, 64.0 / Re_c
print(f"\nAt Re = {Re_c:.0f}: Nu_lattice = {Nu_lat:.1f}, f_lattice = {f_lat:.3f}")
print(f"Nu/Nu0 = {Nu_lat/Nu0:.2f}, f/f0 = {f_lat/f0:.2f}")
print(f"PEC (constant pumping power) = {pec(Nu_lat, f_lat, Nu0, f0):.2f}")
```

**Output**



```
Fitted exponent n:        0.645  (true 0.650)
Fitted coefficient C:     0.1247  (true 0.1200)
Fitted other resistance:  2.019 K/kW  (true 2.000)

At Re = 600: Nu_lattice = 13.2, f_lattice = 0.327
Nu/Nu0 = 3.61, f/f0 = 3.06
PEC (constant pumping power) = 2.48
```

**Key Points**

- The Wilson method recovers the exponent within about 1% and the coefficient within about 4% despite 1.5% scatter. The coefficient is more sensitive to noise than the exponent, so more points and repeat runs tighten the estimate.
- The method assumes the other-side and wall resistances stay constant while the varied side's flow changes. Keep the fixed-side flow and temperatures steady, and watch property variation with temperature.
- A PEC above 1 means the lattice transfers more heat than the baseline at equal pumping power. Here the lattice gains 3.6× in $Nu$ but pays 3.1× in friction, for a net PEC of about 2.5.
- Comparing at equal $Re$ alone is misleading. Always pair $Nu$ with $f$, and verify at the actual operating point.

---

### Applications

| Domain | Use | Rationale |
| --- | --- | --- |
| **Aerospace** | Fuel-oil and environmental-control heat exchangers, avionics cold plates | Weight and volume savings; integrated headers; mounting features printed with the core |
| **Space propulsion and power** | Regeneratively cooled chambers, radiators, thermal buses | High heat flux, complex internal geometry |
| **Power generation** | Recuperators for gas turbines and microturbines, supercritical CO₂ components | Compact gas-gas cores at high temperature |
| **Automotive and motorsport** | Intercoolers, oil coolers, battery and inverter cold plates | Packaging into awkward volumes; custom flow paths |
| **Electronics and data centers** | Direct-to-chip cold plates, high-flux heat sinks | Tailored heat-flux maps, low $R_{th}$ |
| **Tooling** | Conformal-cooling inserts for molds and dies | Faster, more uniform cooling and shorter cycle times |
| **Energy storage** | PCM composites, thermal batteries | Enhanced charge and discharge rates |
| **Chemical and process** | Compact reactors, heat-integrated exchangers | High area density, multiple fluids |
| **Medical and wearable** | Cooling or warming interfaces, thermal insulation | Biocompatible materials, custom fit |
| **Building and HVAC** | Compact heat-recovery cores | [Inference] Cost is the main barrier to adoption |

---

### Advanced Concepts

#### Two-Phase Heat Transfer in Lattices

Lattices and porous structures can increase boiling nucleation-site density, promote liquid rewetting through capillary action, and raise critical heat flux in some configurations. Challenges include flow instability, vapor locking in narrow passages, dry-out, and pressure-drop growth with vapor quality. Heat-pipe and vapor-chamber wicks use the capillary-pressure relation:

$$\Delta P_{cap}=\frac{2\sigma\cos\theta}{r_{eff}}$$

Wick design balances a small effective pore radius $r_{eff}$ (high capillary pumping) against high permeability $K$ (low liquid flow resistance). The ratio $K/r_{eff}$ is a widely used wick capillary-performance indicator. [Inference] The best AM wick geometry depends on working fluid, orientation relative to gravity, and operating temperature.

#### Phase-Change Material (PCM) Composites

A metal lattice embedded in a PCM raises the effective conductivity and shortens melting and solidification times, but displaces storage material. Higher lattice density improves charging rate and reduces energy-storage capacity per volume. A graded lattice can place more conductive material where the heat enters. Natural convection in the melt can be suppressed in fine lattices, which changes melt-front behavior. [Inference]

#### Thermal Metamaterials

Anisotropic or spatially varying lattices can steer heat flux, concentrate it, or spread it uniformly, and they can tune effective thermal expansion by combining materials with mismatched expansion. These designs are mostly at the research or niche-application stage.

#### Radiative and High-Temperature Lattices

Ceramic or refractory lattices can serve as volumetric absorbers, radiant burners, or insulation layers, where radiation inside the lattice contributes strongly to the effective conductivity. [Inference] The radiative contribution is approximately proportional to $T^3$ and dominates at high temperature.

#### Multifunctional Structures

A single printed lattice can carry load, conduct or reject heat, damp vibration, and embed sensors. Optimization for several functions at once involves trade-offs, because the best stiffness-per-weight topology is rarely the best heat exchanger.

#### Bio-Inspired and Hierarchical Networks

Branching, leaf-venation, or vascular networks reduce distribution pressure drop by matching channel size to flow. Fine terminal features limit manufacturability at larger scales. [Inference]

---

### Limitations and Challenges

- **Pressure-drop penalty:** Dense, tortuous lattices can require pumping power that offsets thermal gains.
- **Conductivity limits:** Titanium, stainless steel, and nickel alloys make poor fins and walls.
- **Cleanability and inspection:** Trapped powder is difficult to detect and remove in long, narrow labyrinths.
- **As-built variability:** Wall thickness, roughness, and defects scatter between builds, machines, and positions on the plate.
- **Thermal and mechanical fatigue:** Thin walls and header joints see cyclic thermal stress and pressure.
- **Qualification:** Standards and codes for AM heat exchangers are still evolving, so qualification is often application-specific. [Inference]
- **Scale and cost:** Build volume limits, print time, and post-processing can make large cores expensive compared with brazed plate-fin or tube exchangers.
- **Correlation availability:** Reliable $Nu$ and $f$ correlations exist for few lattice topologies. Many require unit-cell CFD or testing.

---

### Common Pitfalls

1. Using CAD geometry for performance prediction without correcting for as-built wall thickness and passage size.
2. Comparing a lattice to a baseline at equal $Re$ instead of equal pumping power, equal $\Delta P$, or equal volume.
3. Choosing a low-conductivity alloy and not checking fin efficiency or wall conduction resistance.
4. Ignoring header design and flow maldistribution.
5. Using single-equation LTE models when the solid and fluid temperatures differ substantially.
6. Treating a laminar correlation as valid across transition or turbulent regimes.
7. Forgetting drain and cleaning paths, leaving powder in the passages.
8. Relying on as-built metal conductivity from handbook values instead of measured coupon data.
9. Neglecting thermal stress between the printed core and attached hardware.
10. Validating a model against the same data used for calibration.
11. Reporting heat transfer without the matching pressure drop and flow rate.

---

**Conclusion**

Lattices turn internal geometry into controllable thermal performance. Large specific surface area, repeated boundary-layer disruption, and tailorable conduction paths allow compact, lightweight heat exchangers, cold plates, and thermal-storage structures. The central design problem is to improve heat transfer per unit of pumping power while keeping the part printable, cleanable, and structurally sound. Reliable results come from combining a high-conductivity material, a topology matched to the fluid and flow regime, process-aware DfAM (especially powder removal and wall-thickness control), calibrated simulation based on as-built geometry, and thermal-hydraulic testing that reports heat transfer and pressure drop together.

**Related Topics**

- Triply periodic minimal surface (TPMS) lattice design and implicit modeling
- Conjugate heat transfer CFD and porous-media modeling (LTNE, Darcy–Forchheimer)
- Topology optimization for heat transfer and fluid flow
- Additive manufacturing of copper and high-conductivity alloys
- Graded and functionally graded lattice structures
- Heat pipes, vapor chambers, and printed wick structures
- Phase-change material thermal storage with metal lattices
- Conformal cooling channels for tooling
- Powder removal, internal surface finishing, and CT inspection of internal channels
- Thermal-stress and fatigue analysis of AM heat exchangers
- Thermal metamaterials and tunable thermal expansion
- Machine-learning surrogates for lattice heat-exchanger design
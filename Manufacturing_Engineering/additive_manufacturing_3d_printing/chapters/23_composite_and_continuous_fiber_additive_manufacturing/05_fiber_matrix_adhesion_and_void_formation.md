## Fiber Matrix Adhesion and Void Formation


### Overview

Continuous fiber additive manufacturing places continuous fiber tows (carbon, glass, aramid, basalt, natural fibers) inside a polymer matrix, layer by layer. Common routes include:

- **Co-extrusion**: a Fused Filament Fabrication (FFF) style nozzle deposits matrix while a second path or nozzle lays down fiber.
- **In-nozzle impregnation**: dry fiber is wetted by molten polymer inside the print head.
- **Towpreg or pre-impregnated filament extrusion**: fiber arrives already coated with polymer.
- **Thermoset deposition**: fiber is wetted with liquid resin and cured by UV or heat during or after placement.

Two microstructural features dominate the mechanical quality of the printed part:

1. **Fiber–matrix adhesion** is the strength and toughness of the interface and interphase, which transfers load between fiber and matrix.
2. **Void content** is the fraction of the part volume occupied by unfilled gaps, which act as stress concentrators and moisture paths and reduce the load-bearing cross-section.

These two features are coupled. Poor wetting causes both weak adhesion and dry-spot voids. Voids at the interface act as pre-existing debonds. Process settings that improve wetting (higher temperature, pressure, dwell time) also change degradation, residual stress, and fiber damage risk.

**Key Points**

- Three interface types matter in printed continuous fiber composites: the fiber–matrix interface (micro-scale), the bead–bead interface within a layer, and the layer–layer (interlayer) interface.
- Adhesion is governed by wetting thermodynamics, sizing/coupling chemistry, interdiffusion (thermoplastics), mechanical interlocking, and residual stress.
- Voids come from incomplete impregnation, air entrapment, volatiles and moisture, geometric gaps between beads, shrinkage, and insufficient consolidation pressure.
- Printed continuous fiber parts commonly show far higher void content than autoclave-consolidated laminates. Reported values range from a few percent to well above 10%, depending on system and settings, so behavior varies by machine and material.
- Void content is typically measured by density, matrix digestion or burn-off, microscopy image analysis, or micro-computed tomography (micro-CT).
- Mitigation combines feedstock quality (dry, well-impregnated, well-sized fiber), nozzle design, tuned thermal and compaction conditions, toolpath design, and optional post-consolidation.

### Interfaces in Printed Continuous Fiber Composites

The printed structure contains a hierarchy of interfaces, each with its own failure mode:

| Interface | Length scale | Governing physics | Typical failure mode |
| --- | --- | --- | --- |
| Fiber–matrix (interphase) | 0.01–1 µm thick | Surface energy, sizing chemistry, residual stress | Fiber debonding, pull-out, transverse cracking |
| Intra-tow (tow impregnation) | 5–100 µm | Porous media flow, capillarity | Dry spots, micro-voids |
| Bead–bead (in-plane) | 0.1–1 mm | Squeeze flow, intimate contact, healing | Lateral gaps, weak weld lines |
| Layer–layer (interlayer) | 0.1–0.5 mm | Thermal history, autohesion (chain interdiffusion) | Delamination |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 350" width="640" height="350" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="350" fill="#fafafa" stroke="#999" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#222">Printed Beads: Interfaces and Void Types (svg_diagram)</text>
<text x="20" y="46" font-size="11" fill="#555">Schematic cross-section, not to scale</text>
<rect x="60" y="180" width="200" height="60" rx="30" fill="#bcd7ee" stroke="#4a7fb0" stroke-width="2" />
<rect x="260" y="180" width="200" height="60" rx="30" fill="#bcd7ee" stroke="#4a7fb0" stroke-width="2" />
<rect x="160" y="120" width="200" height="60" rx="30" fill="#bcd7ee" stroke="#4a7fb0" stroke-width="2" />
<rect x="95" y="190" width="110" height="40" fill="url(#fib)" />
<rect x="300" y="190" width="110" height="40" fill="url(#fib)" />
<rect x="205" y="130" width="110" height="40" fill="url(#fib)" />
<ellipse cx="150" cy="210" rx="26" ry="9" fill="#ffffff" fill-opacity="0.9" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4 3" />
<path d="M230 180 A30 30 0 0 1 260 210 A30 30 0 0 1 290 180 Z" fill="#ffffff" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4 3" />
<path d="M230 240 A30 30 0 0 0 260 210 A30 30 0 0 0 290 240 Z" fill="#ffffff" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="433" y1="214" x2="410" y2="214" stroke="#222" stroke-width="1.5" />
<circle cx="150" cy="210" r="8" fill="#fff" stroke="#222" /><text x="150" y="214" font-size="11" font-weight="bold" text-anchor="middle" fill="#222">1</text>
<circle cx="260" cy="190" r="7" fill="#fff" stroke="#222" /><text x="260" y="194" font-size="11" font-weight="bold" text-anchor="middle" fill="#222">2</text>
<circle cx="260" cy="230" r="7" fill="#fff" stroke="#222" /><text x="260" y="234" font-size="11" font-weight="bold" text-anchor="middle" fill="#222">2</text>
<circle cx="441" cy="214" r="8" fill="#fff" stroke="#222" /><text x="441" y="218" font-size="11" font-weight="bold" text-anchor="middle" fill="#222">3</text>
<circle cx="210" cy="180" r="7" fill="#fff" stroke="#222" /><text x="210" y="184" font-size="11" font-weight="bold" text-anchor="middle" fill="#222">4</text>
<text x="20" y="272" font-size="12" fill="#222">1 Intra-tow void (dry spot, incomplete impregnation)</text>
<text x="20" y="292" font-size="12" fill="#222">2 Inter-bead / interlayer gap void (bead-shape geometry)</text>
<text x="20" y="312" font-size="12" fill="#222">3 Fiber-matrix interface / interphase (sizing layer)</text>
<text x="20" y="332" font-size="12" fill="#222">4 Bead-to-bead (interlayer) weld interface</text>
</svg>

### Fiber–Matrix Adhesion

#### Adhesion Mechanisms

| Mechanism | Description | Relevance in printed composites |
| --- | --- | --- |
| Adsorption and wetting | Van der Waals, dispersion, and acid–base interactions after the melt wets the fiber | Prerequisite for every other mechanism, and strongly affected by short contact times in printing |
| Chemical bonding | Covalent or strong polar bonds via sizing, silane, or reactive groups | Highest bond energy per unit area, and requires chemistry matched to the matrix |
| Interdiffusion | Chain interpenetration between a thermoplastic sizing and the matrix | Depends on time above the glass transition (amorphous) or melting point (semicrystalline) |
| Mechanical interlocking | Anchoring on fiber surface roughness or striations | Modest contribution for smooth fibers, larger for treated or nanostructured surfaces |
| Friction from residual stress | Matrix shrinkage clamps the fiber, giving frictional shear $\tau_{fr} = \mu\sigma_N$ | Important in debonded pull-out, and sensitive to cooling history |
| Electrostatic | Attraction between charged surfaces | Generally minor |

#### Wetting and Surface Energetics

Spontaneous wetting is described by Young's equation for a liquid drop on a solid:

$$\gamma_{SV} = \gamma_{SL} + \gamma_{LV}\cos\theta$$

where $\gamma_{SV}$, $\gamma_{SL}$, and $\gamma_{LV}$ are the solid–vapor, solid–liquid, and liquid–vapor interfacial energies and $\theta$ is the contact angle. The thermodynamic work of adhesion (Young–Dupré) is:

$$W_a = \gamma_{LV}\,(1+\cos\theta)$$

The spreading coefficient $S = \gamma_{SV} - \gamma_{SL} - \gamma_{LV}$ indicates spontaneous spreading when $S \geq 0$. When surface energies are split into dispersive (d) and polar (p) parts, the Owens–Wendt relation estimates the solid's surface energy components from contact angles of probe liquids:

$$\gamma_L(1+\cos\theta) = 2\left(\sqrt{\gamma_S^d\gamma_L^d} + \sqrt{\gamma_S^p\gamma_L^p}\right)$$

Thermodynamic $W_a$ is only a lower bound on practical fracture energy. Measured interfacial fracture energy is typically much larger because of plastic deformation, crack-front deflection, and friction.

#### Interphase, Sizing, and Coupling Agents

The **interphase** is the three-dimensional region around each fiber whose composition and properties differ from both bulk fiber and bulk matrix. Commercial fibers arrive with a **sizing** (a thin polymer film, often about 0.5–2 wt% of the fiber) that does three jobs:

- It protects fibers from abrasion during handling and spooling.
- It binds filaments into a tow.
- It tailors surface chemistry for a class of matrices.

Sizing chemistry is therefore a first-order selection parameter. A sizing designed for an epoxy matrix may be mismatched with a thermoplastic matrix, and sizings can degrade or volatilize at high processing temperatures, which can itself create voids and weaken adhesion.

Glass and basalt fibers use **silane coupling agents** whose hydrolyzable end bonds to the glass surface (Si–O–Si) and whose organofunctional end is chosen to react or entangle with the matrix (for example aminosilanes for polyamides).

#### Material Pair Considerations

| Fiber / matrix pair | Adhesion considerations |
| --- | --- |
| Carbon / polyamide (nylon) | Polar amide groups can interact with oxidized carbon surfaces and epoxy- or polyamide-compatible sizing. Moisture uptake in the matrix is the main void and hydrolysis risk |
| Carbon / PLA | Adhesion is often modest without tailored sizing or surface treatment, and results vary widely with fiber type |
| Carbon / PEEK, PEKK, PEI | Requires sizing that survives high processing temperatures, and crystallinity and cooling rate strongly affect interface and interlayer bonds |
| Glass / polyamide | Aminosilane sizing is typical, and moisture exposure can degrade the interface over time |
| Glass / polypropylene | Maleic-anhydride-grafted PP is commonly used as a compatibilizer |
| Aramid / thermoplastics | Smooth, chemically inert surfaces and fibrillation make wetting and transverse adhesion difficult |
| Natural fibers / PLA or PP | Hydrophilic fibers conflict with hydrophobic matrices, and absorbed moisture generates voids, so alkali or silane treatment and thorough drying are used |
| UHMWPE / thermoplastics | Very inert surface, usually requires plasma or similar activation |

#### Transcrystallinity and Residual Stress

In semicrystalline matrices, carbon and some other fibers can nucleate a **transcrystalline layer**, an oriented crystalline region growing perpendicular to the fiber surface. This alters local modulus, toughness, and interfacial shear strength, and the effect depends on the fiber/matrix pair and cooling rate.

Residual stress arises from the mismatch in coefficient of thermal expansion (CTE) between fiber and matrix. Carbon fiber has a near-zero or slightly negative axial CTE while polymers have values on the order of tens of $10^{-6}\,\text{K}^{-1}$. As the printed bead cools, the matrix contracts onto the fiber. This can raise frictional load transfer but also drives interfacial and interlayer cracking and warpage when stresses exceed local strength.

#### Surface Treatment Methods

| Method | Principle | Caution |
| --- | --- | --- |
| Sizing / resizing | Apply a polymer film compatible with the target matrix | Must withstand print temperature, and desizing steps risk fiber damage |
| Electrochemical oxidation | Adds oxygen functional groups and roughness to carbon fiber | Usually already applied by the fiber manufacturer |
| Plasma treatment | Introduces polar groups and activates inert surfaces | Effects can fade with storage time (hydrophobic recovery) |
| Silane coupling | Chemical bridge between glass or basalt and matrix | Requires correct silane–matrix pairing and controlled hydrolysis |
| Nanoparticle or CNT grafting | Increases surface area and mechanical interlocking | Adds cost and process complexity |
| Matrix modification | Reactive compatibilizers, grafted polymers, lower-viscosity grades | May lower matrix toughness or heat resistance |

#### Micromechanics of Load Transfer

Stress transfers from matrix to fiber through interfacial shear stress. Assuming a constant interfacial shear strength $\tau$ along an embedded fiber of diameter $d_f$, force equilibrium gives the fiber stress gradient:

$$\frac{d\sigma_f}{dx} = \frac{4\tau}{d_f}$$

The **critical fiber length**, the shortest length over which the fiber can be loaded to its tensile strength $\sigma_f$, follows:

$$l_c = \frac{\sigma_f\,d_f}{2\tau}$$

Higher interfacial shear strength (IFSS) means a shorter $l_c$ and more efficient reinforcement. For continuous fibers the practical consequence is that adhesion controls transverse strength, compressive strength (fiber microbuckling resistance), shear properties, and how a crack propagates.

The He–Hutchinson criterion states that a crack approaching an interface is deflected along it, rather than penetrating the fiber, when the ratio of interface to fiber fracture energy is below a threshold of roughly 0.25 for matched elastic properties. This leads to the classic trade-off: very strong adhesion gives high transverse and shear performance but brittle failure, while very weak adhesion gives high pull-out toughness but poor off-axis and compression performance. Optimal adhesion is application-dependent.

### Impregnation Physics

Wetting a fiber tow is flow through a porous medium. Darcy's law relates superficial velocity $v$ to the pressure gradient:

$$v = -\frac{K}{\eta}\nabla P$$

where $K$ is the permeability of the fiber bed and $\eta$ is melt viscosity. For a one-dimensional flow front advancing under a constant driving pressure $\Delta P$ into a bed of porosity $\phi = 1 - V_f$ (with $V_f$ the fiber volume fraction), the front position $x$ evolves as:

$$x^2 = \frac{2K\,\Delta P}{\phi\,\eta}\,t$$

so the time to impregnate a flow path of length $h$ is:

$$t_{imp} = \frac{\phi\,\eta\,h^2}{2K\,\Delta P}$$

The effective driving pressure is the applied pressure plus capillary pressure, $\Delta P_{eff} = \Delta P + P_c$, where $P_c$ is positive for a wetting melt. Capillary penetration in a tube of radius $r$ follows the Washburn relation, which is a useful guide to the role of surface tension and contact angle:

$$l^2 = \frac{r\,\gamma\cos\theta}{2\eta}\,t$$

The permeability of aligned fibers is anisotropic. For flow transverse to the fibers, Gebart's model gives:

$$K_{\perp} = C_1\left(\sqrt{\frac{V_{f,max}}{V_f}} - 1\right)^{5/2} r_f^2$$

where $r_f$ is the fiber radius and $C_1$ and $V_{f,max}$ depend on the packing arrangement (for hexagonal packing $C_1 = \frac{16}{9\pi\sqrt{6}}$ and $V_{f,max} = \frac{\pi}{2\sqrt{3}}$). Key consequences:

- $t_{imp} \propto h^2$, so spreading the tow into a thin ribbon dramatically shortens impregnation time.
- $t_{imp} \propto \eta$, so higher temperature (lower viscosity) helps, within the limits of matrix degradation.
- $K$ falls sharply as $V_f$ approaches $V_{f,max}$, so tightly compacted tows are the hardest to wet.

The **capillary number** compares viscous and surface-tension forces at the flow front:

$$Ca = \frac{\eta\,v}{\gamma}$$

In dual-scale flow (channels between tows plus micro-flow within tows), a high $Ca$ makes flow in the inter-tow channels outrun flow into the tows, so voids tend to form inside tows. A low $Ca$ makes capillary flow into tows dominate, so voids tend to form between tows. Liquid composite molding literature reports an optimum $Ca$ that minimizes total void content, on the order of $10^{-3}$ to $10^{-2}$ [Inference: applying this directly to printing nozzles is an extrapolation, and the optimum is system-specific].

#### Impregnation Architectures

| Architecture | Description | Void and adhesion implications |
| --- | --- | --- |
| Pre-impregnated filament or towpreg | Fiber is impregnated off-line, then extruded or fused | Impregnation quality is set at feedstock manufacture, and feedstock porosity transfers into the part |
| In-nozzle impregnation | Dry fiber meets molten polymer inside a heated chamber | Short residence time limits wetting, and nozzle geometry and pressure are critical |
| Co-extrusion of separate fiber and matrix | Pre-coated or dry fiber placed alongside a matrix bead | Fiber–matrix wetting occurs largely at the deposition point, and relies on matrix flow and compaction |
| Liquid thermoset with in-situ cure | Fiber passes through resin, then is cured by UV or heat | Resin viscosity, cure shrinkage, and entrapped air control void content |

### Void Formation

#### Void Taxonomy

| Void type | Location | Typical cause |
| --- | --- | --- |
| Intra-tow micro-void or dry spot | Within fiber bundles | Incomplete impregnation, short residence time, high viscosity |
| Inter-bead gap (in-plane) | Between adjacent beads of one layer | Bead cross-section geometry, raster spacing |
| Interlayer void | Between stacked layers | Bead geometry, low compaction, uneven layer height |
| Interface void or microdebond | At fiber surface | Poor wetting, contamination, sizing off-gassing |
| Volatile-induced bubble | Within the matrix | Moisture, solvent, or degradation products |
| Feedstock porosity | Inherited from filament or towpreg | Manufacturing defects in the feedstock |
| Corner and turn void | At tight path radii | Fiber bridging, fiber tension, bead starvation |
| Shrinkage or cavitation void | Within thick resin-rich zones | Crystallization or cure shrinkage under constraint |

#### Formation Mechanisms

1. **Incomplete impregnation.** The available time $t$ at the nozzle or nip is shorter than $t_{imp}$, so the core of the tow remains dry.
2. **Mechanical air entrapment.** Air in the tow, in the nozzle, or between beads is trapped as the matrix advances faster than it can escape, especially at high $Ca$.
3. **Volatile and moisture evolution.** Dissolved gases or absorbed water come out of solution when melt pressure is low relative to the gas pressure. A bubble persists or grows when the internal gas pressure exceeds the surrounding melt pressure plus the Laplace pressure:

$$p_g \geq p_l + \frac{2\gamma}{r}$$

For $\gamma \approx 0.03\,\text{N/m}$ and $r = 1\,\mu\text{m}$, $2\gamma/r \approx 60\,\text{kPa}$, which is small compared with typical processing pressures, so small bubbles are easily sustained once nucleated. The saturation vapor pressure of water at 250 °C is roughly 4 MPa, far above typical in-nozzle melt pressures, so moisture absorbed in hygroscopic matrices such as polyamides tends to form bubbles unless the feedstock is dried (behavior depends on actual moisture content and pressure history).

4. **Geometric gaps.** Rounded bead cross-sections cannot tile a plane without leaving interstitial gaps, so some porosity is geometric even for perfect material (see below).

5. **Insufficient intimate contact and healing.** Surfaces never fully conform, or contact lasts too short a time above the critical temperature for chain interdiffusion.

6. **Shrinkage and residual stress.** Crystallization or thermal contraction opens microcracks or voids at constrained interfaces.

7. **Fiber misplacement.** Slack, twisting, or excessive tension produces waviness, fiber bridging at corners, and matrix-starved or matrix-rich regions.

#### Geometric Void Model for Beads

Model each bead as a rectangle of width $w$ and height $h$ (layer height) with semicircular ends of radius $h/2$. The bead area is:

$$A_b = h(w-h) + \frac{\pi h^2}{4} = hw - h^2\left(1-\frac{\pi}{4}\right)$$

If beads are placed with raster spacing equal to $w$ and layers stacked at pitch $h$ with no squish or overlap, the unit cell area is $wh$, and the geometric void fraction is:

$$\phi_v = 1 - \frac{A_b}{wh} = \frac{h}{w}\left(1-\frac{\pi}{4}\right)$$

| Layer height / bead width $h/w$ | Geometric void fraction |
| --- | --- |
| 0.10 | 2.15% |
| 0.125 | 2.68% |
| 0.20 | 4.29% |
| 0.30 | 6.44% |
| 0.50 | 10.73% |

This is an idealized lower-bound estimate: real beads squish and spread under compaction, which reduces geometric voids, while intra-tow and volatile voids add to the total. The key takeaway is that thinner layers relative to bead width reduce geometric porosity, and that overlapping raster spacing and compaction pressure are used to close the gaps.

#### Interlayer Bonding: Intimate Contact and Healing

Bond strength between deposited thermoplastic surfaces is commonly modeled as the product of two processes:

$$\frac{\sigma_{bond}}{\sigma_\infty} \approx D_{ic}\,D_h$$

where $D_{ic}$ is the **degree of intimate contact** (fraction of the interface in molecular contact), $D_h$ is the **degree of healing** (fraction of full chain interdiffusion), and $\sigma_\infty$ is the strength of fully bonded bulk material.

**Intimate contact.** Surface asperities flatten by squeeze flow, which depends on pressure, viscosity, and time. A Lee–Springer-type form for rectangular asperities is:

$$D_{ic} = \frac{1}{1+w_0/b_0}\left[1 + 5\left(1+\frac{w_0}{b_0}\right)\left(\frac{b_0}{a_0}\right)^2\int_0^t\frac{P_{app}}{\eta}\,dt\right]^{1/5}$$

where $a_0$ and $b_0$ are asperity height and width, $w_0$ is the spacing between asperities, and $P_{app}$ is the applied pressure [Inference: constants and exact form vary between published variants and must be calibrated for printing]. The qualitative result is that $D_{ic}$ grows with $\int P_{app}/\eta\,dt$, so higher pressure, lower viscosity, and longer time all help.

**Healing.** Based on reptation theory, healing under isothermal conditions scales as:

$$D_h = \left(\frac{t}{t_w}\right)^{1/4}, \quad t \leq t_w$$

where $t_w$ is the welding time needed for full healing. The welding time depends strongly on temperature, often modeled with an Arrhenius shift:

$$t_w(T) = t_{w,0}\exp\left[\frac{E_a}{R}\left(\frac{1}{T}-\frac{1}{T_0}\right)\right]$$

For the non-isothermal conditions of printing, the interface temperature changes continuously, so the healing integral is:

$$D_h = \left[\int_0^t\frac{d\tau}{t_w(T(\tau))}\right]^{1/4}$$

Healing only proceeds while the interface is above the glass transition temperature (amorphous polymers) or above the crystallization or melting range (semicrystalline polymers). Rapid cooling after deposition therefore directly limits interlayer bonding, and the time above the critical temperature is usually obtained from thermal simulation or infrared measurement.

#### Process Parameter Effects

| Parameter | Effect on impregnation and adhesion | Effect on voids |
| --- | --- | --- |
| Melt temperature ↑ | Lower viscosity, faster wetting, longer healing | Fewer wetting voids, but risk of degradation, volatiles, and sizing breakdown |
| Print speed ↑ | Shorter residence and contact time | More intra-tow and interlayer voids, weaker bonding |
| Compaction force / nozzle gap ↓ | Higher $D_{ic}$, better wetting | Fewer gap voids, but too much force distorts fibers and squeezes out matrix |
| Fiber tension | Slack causes waviness, excess causes pull-out at turns | Voids at corners and fiber-starved zones |
| Chamber or bed temperature ↑ | Slower cooling, longer healing, lower residual stress | Fewer interlayer voids and microcracks |
| Part cooling airflow ↑ | Faster cooling shortens healing time | Weaker interlayer bonds |
| Layer height / raster overlap | Alters bead tiling | Direct control over geometric void fraction |
| Feedstock moisture ↑ | Hydrolysis and interface degradation | Bubble nucleation and foaming |
| Nozzle impregnation length and geometry | More time and pressure for wetting | Fewer dry spots at fixed speed |

#### Thermoset and UV-Cured Systems

For liquid-resin deposition, voids arise mainly from air entrained during fiber wetting and resin transfer, dissolved gases released during cure, and cure shrinkage. Resin viscosity, fiber speed through the resin, and cure kinetics set the balance between wetting time and the onset of gelation. Incomplete cure at layer interfaces or in shadowed regions leaves weak bonds, so cure depth and layer overlap must be matched to the resin's photo-response or thermal cure profile.

### Effects on Properties

Voids reduce properties dominated by the matrix and the interface far more than fiber-dominated properties. A commonly cited empirical result for continuous fiber laminates (Judd and Wright) is that interlaminar shear strength drops by roughly 7% per 1% void content over the first few percent of voids. Exact sensitivity varies with void shape, location, and material.

Simple property models:

- **Longitudinal modulus** with voids, using the rule of mixtures with the constraint $V_f + V_m + V_v = 1$:

$$E_L \approx E_f V_f + E_m V_m$$

- **Matrix-dominated strength** with void content, using an exponential empirical form:

$$\sigma(V_v) = \sigma_0\,e^{-b\,V_v}$$

where $\sigma_0$ is the void-free strength and $b$ is a fitted material and test-dependent constant.

| Property | Sensitivity to voids | Sensitivity to adhesion |
| --- | --- | --- |
| Longitudinal tensile modulus | Low | Low |
| Longitudinal tensile strength | Moderate | Moderate (affects fiber load sharing) |
| Transverse tensile strength | High | High |
| Compressive strength | High | High (fiber microbuckling resistance) |
| Interlaminar shear strength | Very high | Very high |
| Fatigue life | Very high | High |
| Moisture uptake and durability | High (voids as ingress paths) | High (interface hydrolysis) |

### Characterization and Measurement

#### Void Content from Density

The theoretical composite density from constituent weight fractions $w_f$ and $w_m$ is:

$$\rho_{th} = \left(\frac{w_f}{\rho_f} + \frac{w_m}{\rho_m}\right)^{-1}$$

and the void content is:

$$V_v = \left(1 - \frac{\rho_{exp}}{\rho_{th}}\right)\times 100\%$$

where $\rho_{exp}$ is the measured density, for example by Archimedes displacement.

#### Methods

| Method | Measures | Notes |
| --- | --- | --- |
| Archimedes density plus constituent content | Total void volume fraction | Requires accurate fiber and matrix densities and weight fractions |
| Matrix digestion or burn-off | Fiber and matrix weight fractions | Input for density-based void calculation |
| Optical microscopy of polished sections | Void area fraction, size, location | 2D, and sampling and polishing artifacts affect results |
| Micro-CT | 3D void distribution and morphology | Voxel size near 1–5 µm is needed to resolve intra-tow voids against 5–7 µm fibers |
| Ultrasonic C-scan | Attenuation related to void content | Requires calibration against destructive measurements |
| Single-fiber pull-out / microdroplet | Interfacial shear strength (IFSS) | $\tau_{IFSS} = F_{max}/(\pi d_f l_e)$ with embedded length $l_e$ |
| Single-fiber fragmentation | Interfacial shear strength via critical length | Uses $l_c = \sigma_f d_f/(2\tau)$ |
| Short-beam shear | Apparent interlaminar shear strength | Index property, not a pure material property |
| Transverse tension / 90° flexure | Matrix and interface dominated strength | Sensitive to voids and weak adhesion |
| Double cantilever beam / end-notched flexure | Mode I and Mode II interlaminar fracture energy | Quantifies interlayer toughness |
| Fractography (SEM) | Debonding versus matrix failure, fiber surface residue | Clean fibers imply weak adhesion, matrix-coated fibers imply strong adhesion |
| Contact angle / XPS / AFM | Surface energy, chemistry, topography | Used for fiber and sizing characterization |

Commonly referenced standards include ASTM D2734 (void content), ASTM D3171 (constituent content), ASTM D792 (density by displacement), ASTM D2344 and ISO 14130 (short-beam shear), ASTM D5528 (Mode I interlaminar fracture), ASTM D7905 (Mode II interlaminar fracture), and ASTM D3039 (tensile). Check the current edition and its applicability to printed specimens before use.

### Worked Examples

**Example 1: Void Content from Density**

A printed carbon fiber / nylon specimen has a fiber weight fraction $w_f = 0.40$ (from matrix digestion), fiber density $\rho_f = 1.78\,\text{g/cm}^3$, matrix density $\rho_m = 1.14\,\text{g/cm}^3$, and a measured composite density $\rho_{exp} = 1.25\,\text{g/cm}^3$.

Theoretical density:

$$\rho_{th} = \left(\frac{0.40}{1.78} + \frac{0.60}{1.14}\right)^{-1} = (0.2247 + 0.5263)^{-1} \approx 1.3315\,\text{g/cm}^3$$

Void content:

$$V_v = \left(1 - \frac{1.25}{1.3315}\right)\times 100\% \approx 6.1\%$$

The fiber volume fraction of the actual specimen is $V_f = w_f\,\rho_{exp}/\rho_f = 0.40 \times 1.25/1.78 \approx 0.281$.

**Example 2: Impregnation Time, Permeability, and Capillary Number**

The script estimates whether a heated nozzle gives a tow enough time to be wetted. Input values are illustrative assumptions, not measured material data.

```python
import numpy as np

def theoretical_density(wf, rho_f, rho_m):
    return 1.0 / (wf / rho_f + (1.0 - wf) / rho_m)

def void_content(rho_exp, wf, rho_f, rho_m):
    return (1.0 - rho_exp / theoretical_density(wf, rho_f, rho_m)) * 100.0

def gebart_transverse(Vf, rf, packing="hex"):
    if packing == "hex":
        C1 = 16.0 / (9.0 * np.pi * np.sqrt(6.0))
        Vmax = np.pi / (2.0 * np.sqrt(3.0))
    else:  # quadratic packing
        C1 = 16.0 / (9.0 * np.pi * np.sqrt(2.0))
        Vmax = np.pi / 4.0
    return C1 * (np.sqrt(Vmax / Vf) - 1.0) ** 2.5 * rf ** 2

def impregnation_time(h, K, dP, eta, Vf):
    phi = 1.0 - Vf
    return phi * eta * h ** 2 / (2.0 * K * dP)

def front_velocity(x, K, dP, eta, Vf):
    phi = 1.0 - Vf
    return K * dP / (phi * eta * x)

# Part 1: void content from density
wf, rho_f, rho_m, rho_exp = 0.40, 1.78, 1.14, 1.25
print(f"rho_th = {theoretical_density(wf, rho_f, rho_m):.4f} g/cm3")
print(f"Void content = {void_content(rho_exp, wf, rho_f, rho_m):.2f} %")

# Part 2: impregnation (assumed values)
rf = 3.5e-6      # fiber radius, m
Vf = 0.50        # local fiber fraction inside the tow
eta = 200.0      # melt viscosity, Pa.s
dP = 5.0e5       # driving pressure, Pa
gamma = 0.03     # melt surface tension, N/m

K = gebart_transverse(Vf, rf, "hex")
print(f"Gebart K (hex, Vf=0.50) = {K:.2e} m^2")

for h in (100e-6, 50e-6, 25e-6):
    t = impregnation_time(h, K, dP, eta, Vf)
    print(f"Impregnation path {h*1e6:>3.0f} um: t = {t:.2f} s")

# Part 3: residence time and capillary number
L_heated, v_print = 10e-3, 10e-3   # m, m/s
print(f"Nozzle residence time = {L_heated / v_print:.2f} s")

v_front = front_velocity(50e-6, K, dP, eta, Vf)
print(f"Front capillary number Ca = {eta * v_front / gamma:.3f}")
```

**Output**



```
rho_th = 1.3315 g/cm3
Void content = 6.12 %
Gebart K (hex, Vf=0.50) = 2.00e-13 m^2
Impregnation path 100 um: t = 4.99 s
Impregnation path  50 um: t = 1.25 s
Impregnation path  25 um: t = 0.31 s
Nozzle residence time = 1.00 s
Front capillary number Ca = 0.134
```

Interpretation: a 100 µm flow path needs about 5 s but the tow spends about 1 s in the heated zone, so the tow core would stay dry. Spreading the tow to a 25 µm path (impregnation time scales with $h^2$) brings the time to about 0.3 s, below the residence time. The front capillary number is well above the $10^{-3}$–$10^{-2}$ range, so flow is viscous-dominated and intra-tow voids are the expected defect [Inference: this is an extrapolation of liquid composite molding void theory to printing]. Actual behavior varies with nozzle geometry and material.

**Example 3: Interlayer Bond Estimate**

Assume (illustrative values) a welding time $t_w = 2\,\text{s}$ at the interface temperature, a contact time above the critical temperature $t = 0.5\,\text{s}$, and a degree of intimate contact $D_{ic} = 0.9$.

$$D_h = \left(\frac{0.5}{2}\right)^{1/4} = 0.25^{0.25} \approx 0.707$$



$$\frac{\sigma_{bond}}{\sigma_\infty} \approx 0.9 \times 0.707 \approx 0.64$$

Raising chamber temperature so that the contact time reaches 2 s gives $D_h = 1$ and a bond ratio of about 0.9, now limited by $D_{ic}$, which compaction pressure then needs to improve.

### Mitigation and Design Guidelines

**Feedstock**

- Dry hygroscopic matrices and fibers (polyamides, natural fibers) according to the manufacturer's recommendations before printing, and keep them in dry storage during printing.
- Select sizing chemistry compatible with the matrix and the print temperature.
- Prefer well-impregnated feedstock with documented void content, since feedstock porosity transfers into the part.

**Hardware**

- Provide an impregnation chamber with adequate length and pressure build-up, and use tow-spreading features to reduce the flow path $h$.
- Use a heated compaction element (nozzle tip, roller, or flat foot) so that pressure acts while the matrix is still molten.
- Control fiber tension to avoid slack and over-tension.

**Process Settings**

- Raise melt and chamber temperatures within the degradation limits of matrix and sizing to lower viscosity and extend healing time.
- Reduce print speed in the heated zone or increase heated length so that residence time exceeds $t_{imp}$.
- Reduce layer height relative to bead width and use controlled raster overlap to lower geometric porosity.
- Limit part cooling airflow in critical layers to extend the time above the critical temperature.

**Toolpath Design**

- Avoid tight turns that cause fiber bridging, fiber breakage, or matrix starvation.
- Use contour or perimeter fiber paths with sufficient overlap to limit edge porosity.
- Plan cut and restart locations to avoid local fiber-starved or dry regions.

**Post-Processing**

- Hot-press or compression-mold printed preforms to collapse voids and improve consolidation, noting that dimensional change and fiber movement must be controlled.
- Consider autoclave or vacuum-bag consolidation for high-performance parts, and annealing to relieve residual stress and adjust crystallinity.

**Monitoring**

- Use infrared thermography to track interface temperature, force or displacement sensing at the compaction element, laser profilometry for bead geometry, and acoustic or ultrasonic methods for void detection.
- Calibrate nondestructive signals against density or micro-CT measurements on sample coupons.

```mermaid
flowchart LR
    subgraph Inputs
        I1["Melt viscosity and temperature"]
        I2["Compaction pressure"]
        I3["Residence and contact time"]
        I4["Fiber sizing and matrix chemistry"]
        I5["Moisture and volatiles"]
        I6["Bead geometry and raster spacing"]
    end
    subgraph Mechanisms
        M1["Incomplete wetting of tow"]
        M2["Air entrapment"]
        M3["Vapor bubble nucleation"]
        M4["Geometric gaps between beads"]
        M5["Insufficient intimate contact and healing"]
        M6["Weak interphase"]
    end
    subgraph Defects
        D1["Intra-tow voids"]
        D2["Inter-bead and interlayer voids"]
        D3["Fiber-matrix debonding"]
        D4["Interlayer delamination"]
    end
    subgraph Consequences
        C1["Reduced ILSS and transverse strength"]
        C2["Fatigue and creep sensitivity"]
        C3["Moisture ingress and property scatter"]
    end
    I1 --> M1
    I3 --> M1
    I2 --> M2
    I3 --> M2
    I5 --> M3
    I6 --> M4
    I2 --> M5
    I3 --> M5
    I4 --> M6
    I1 --> M5
    M1 --> D1
    M2 --> D1
    M3 --> D2
    M4 --> D2
    M5 --> D4
    M6 --> D3
    D1 --> C1
    D2 --> C1
    D3 --> C1
    D4 --> C1
    D1 --> C2
    D3 --> C2
    D2 --> C3
    D3 --> C3
```

### Troubleshooting Guide

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Clean, matrix-free fibers on fracture surface | Weak interface, sizing mismatch | Change sizing or fiber, apply surface treatment, use compatibilized matrix |
| Bubbling, popping, or foaming at nozzle | Moisture or volatiles | Dry feedstock, reduce temperature, check for matrix degradation |
| Dry-looking tow cores in cross-sections | Incomplete impregnation | Reduce speed, raise temperature, spread tow, lengthen impregnation zone, increase pressure |
| Periodic triangular voids in CT slices | Bead geometry gaps | Reduce layer height relative to width, add raster overlap, increase compaction |
| Delamination under bending or shear | Low healing or intimate contact | Raise chamber temperature, reduce cooling airflow, increase compaction, lower speed |
| Voids and fiber waviness at corners | Fiber bridging, tension imbalance | Increase turn radius, tune tension, adjust corner speed |
| Matrix-starved or resin-rich regions | Fiber and matrix feed rate mismatch | Recalibrate feed ratios and extrusion multipliers |
| High scatter between specimens | Variable moisture or thermal history | Standardize drying, chamber conditions, and print order |

**Conclusion**

Fiber–matrix adhesion and void content jointly determine whether a printed continuous fiber part reaches the performance its fibers promise. Adhesion depends on wetting thermodynamics, sizing and coupling chemistry, interdiffusion, and residual stress, while void content depends on impregnation kinetics, volatiles, bead geometry, and the pressure, temperature, and time available for consolidation. Quantitative tools such as Darcy-based impregnation time, geometric void models, and intimate-contact and healing models let engineers predict where a process falls short, while density, microscopy, micro-CT, and interface mechanical tests verify the result. The most reliable path to low void content and strong interfaces combines dry, well-sized, well-impregnated feedstock, a nozzle with adequate impregnation length, thermal and compaction conditions tuned for healing, and toolpaths that avoid defect-prone geometry, with post-consolidation where required.

**Related Topics**

- Fiber volume fraction control and fiber placement accuracy
- In-nozzle impregnation nozzle design and flow modeling
- Towpreg and continuous fiber filament manufacturing quality
- Interlayer bonding and thermal history modeling in extrusion printing
- Residual stress, warpage, and crystallinity development in fiber-reinforced printed parts
- Micro-CT analysis workflows for void quantification
- In-situ process monitoring for composite additive manufacturing
- Post-print consolidation and annealing of printed composites
- Moisture and environmental durability of printed composites
- Fiber path planning and corner strategies for continuous fiber toolpaths
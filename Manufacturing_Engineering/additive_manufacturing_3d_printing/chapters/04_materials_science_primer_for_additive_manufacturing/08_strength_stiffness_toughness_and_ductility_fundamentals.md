## Strength, Stiffness, Toughness and Ductility Fundamentals


### Scope and Motivation

Every additively manufactured (AM) part is ultimately judged by how it carries load: how much it deflects (stiffness), when it yields or breaks (strength), how much it can deform before failing (ductility), and how much energy it absorbs before fracture (toughness). These four properties are related but distinct, and optimizing one often compromises another. Metals, polymers, ceramics, and composites all show these behaviors, but with different physical origins.

AM adds complications that conventional handbook values do not capture: anisotropy from build orientation, porosity and lack-of-fusion defects, rough as-built surfaces, residual stress, layer interfaces, and non-equilibrium microstructures. Consequently, AM design allowables must be measured on printed, post-processed specimens rather than copied from wrought or molded data.

**Key Points**

- **Stiffness** is resistance to elastic deformation and is governed mainly by atomic bonding (Young's modulus $E$), so it is relatively insensitive to microstructure in metals but strongly sensitive to porosity, texture, and fiber content.
- **Strength** is resistance to permanent deformation (yield strength) or fracture (ultimate strength), and it is highly microstructure-sensitive through grain size, dislocation density, solutes, and precipitates.
- **Ductility** is the capacity for plastic strain before fracture, commonly quantified by elongation at break and reduction of area.
- **Toughness** has two common meanings: the area under the stress-strain curve (tensile toughness, energy per volume) and fracture toughness ($K_{Ic}$, resistance to crack propagation in the presence of a flaw).
- Strength and ductility usually trade off, and AM microstructures often shift this balance (high strength with reduced ductility as built, recovered by heat treatment or hot isostatic pressing).
- AM parts are commonly anisotropic, with the build direction (Z) often showing lower ductility and fatigue performance than in-plane directions.

### Fundamentals Refresher

**Stress and strain.** Engineering stress and strain are defined from the original geometry:

$$\sigma_{eng} = \frac{F}{A_0}, \qquad \varepsilon_{eng} = \frac{L - L_0}{L_0}$$

where $F$ is load, $A_0$ is initial cross-sectional area, $L_0$ is initial gauge length, and $L$ is current length.

True stress and true strain account for the changing geometry during deformation:

$$\sigma_{true} = \sigma_{eng}(1 + \varepsilon_{eng}), \qquad \varepsilon_{true} = \ln(1 + \varepsilon_{eng})$$

These conversions are valid only up to the onset of necking, after which deformation is non-uniform.

**Elastic regime.** Below the yield point, deformation is recoverable and follows Hooke's law:

$$\sigma = E\,\varepsilon, \qquad \tau = G\,\gamma$$

where $E$ is Young's modulus, $G$ is shear modulus, and $\gamma$ is shear strain. For isotropic materials the moduli are linked by Poisson's ratio $\nu$:

$$G = \frac{E}{2(1 + \nu)}, \qquad K = \frac{E}{3(1 - 2\nu)}$$

where $K$ is bulk modulus. Poisson's ratio is defined as $\nu = -\varepsilon_{transverse}/\varepsilon_{axial}$.

**Plastic regime.** Beyond yield, deformation is permanent. In crystalline metals it occurs by dislocation glide, in amorphous and semicrystalline polymers by chain slippage, shear banding, and crazing, and in most ceramics it is negligible at room temperature because of limited dislocation mobility.

### Stress-Strain Curve Anatomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 440" font-family="Arial, sans-serif" font-size="11">
<title>(svg_diagram) Engineering Stress-Strain Curve of a Ductile Metal (schematic)</title>
<text x="340" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">(svg_diagram) Engineering Stress-Strain Curve of a Ductile Metal (schematic)</text>
<line x1="80" y1="380" x2="640" y2="380" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="380" x2="80" y2="50" stroke="currentColor" stroke-width="1.5" />
<path d="M 80 380 L 150 200 C 160 175, 170 172, 185 172 C 230 170, 260 120, 330 92 C 380 80, 420 82, 450 100 C 480 125, 500 180, 520 260" fill="none" stroke="#1f4e79" stroke-width="2.5" />
<circle cx="150" cy="200" r="4" fill="#990000" />
<circle cx="185" cy="172" r="4" fill="#b45f06" />
<circle cx="380" cy="82" r="4" fill="#38761d" />
<circle cx="520" cy="260" r="4" fill="#000000" />
<line x1="520" y1="260" x2="520" y2="380" stroke="#555" stroke-dasharray="4,3" />
<line x1="520" y1="260" x2="548" y2="380" stroke="#555" stroke-dasharray="4,3" />
<line x1="80" y1="82" x2="380" y2="82" stroke="#555" stroke-dasharray="4,3" />
<line x1="380" y1="82" x2="380" y2="380" stroke="#555" stroke-dasharray="4,3" />
<text x="110" y="250" fill="#1f4e79" transform="rotate(-62 110 250)">Elastic (slope = E)</text>
<text x="130" y="190" fill="#990000" text-anchor="end">Yield</text>
<text x="215" y="160" fill="#b45f06">Strain hardening</text>
<text x="392" y="72" fill="#38761d">Ultimate tensile strength</text>
<text x="452" y="232" fill="#222">Necking</text>
<text x="530" y="250" fill="#000">Fracture</text>
<text x="440" y="398" fill="#555" text-anchor="middle">Elastic recovery on unloading (parallel to E)</text>
<text x="360" y="425" text-anchor="middle" fill="currentColor">Engineering strain</text>
<text x="25" y="215" text-anchor="middle" fill="currentColor" transform="rotate(-90 25 215)">Engineering stress</text>
<text x="60" y="86" fill="currentColor" text-anchor="end">UTS</text>
</svg>

**Note:** The curve is schematic and not drawn to a material-specific scale.

**Characteristic points**

| Feature | Definition | Typical use |
| --- | --- | --- |
| Proportional limit | End of linear stress-strain behavior | Theoretical onset of nonlinearity |
| Elastic limit | Maximum stress without permanent strain | Rarely measured directly |
| Yield strength ($\sigma_y$) | Stress at 0.2% offset strain (offset method) or upper/lower yield point | Design criterion for metals |
| Ultimate tensile strength (UTS, $\sigma_{UTS}$) | Maximum engineering stress | Upper bound on load capacity |
| Uniform elongation | Strain at UTS | Indicator of strain-hardening capacity |
| Elongation at break | Total plastic strain at fracture | Ductility metric |
| Reduction of area | $(A_0 - A_f)/A_0 \times 100\%$ | Ductility metric, sensitive to local necking |
| Fracture strength | Engineering stress at rupture | Usually below UTS for ductile metals |

### Stiffness

**Atomic origin.** Stiffness reflects the curvature of the interatomic potential near equilibrium spacing $r_0$. The force between atoms is $F = -dU/dr$, and the stiffness is the second derivative:

$$S_0 = \left.\frac{d^2U}{dr^2}\right|_{r_0}, \qquad E \approx \frac{S_0}{r_0}$$

Strong, short bonds (covalent and ionic) give high modulus. Metallic bonding gives intermediate values, and van der Waals and entangled chains give low values in polymers.

**Typical values** (approximate room-temperature ranges; processing and texture shift them):

| Material class | Examples | Young's modulus $E$ |
| --- | --- | --- |
| Polymers (thermoplastic) | PLA, ABS, PA12 | about 1.5 to 3.5 GPa |
| High-performance polymers | PEEK, PEKK, PEI | about 3 to 4 GPa (neat) |
| Aluminum alloys | AlSi10Mg, 6061 | about 68 to 72 GPa |
| Titanium alloys | Ti-6Al-4V | about 105 to 120 GPa |
| Steels and stainless | 316L, 17-4 PH, maraging | about 190 to 210 GPa |
| Nickel superalloys | IN718, IN625 | about 195 to 210 GPa |
| Ceramics | Al$_2$O$_3$ | about 370 to 400 GPa |
| Ceramics | ZrO$_2$ (3Y-TZP) | about 200 to 210 GPa |
| Carbon fiber composite (unidirectional, along fibers) | Carbon/epoxy | about 100 to 180 GPa |

**Anisotropic elasticity.** For cubic crystals, the directional modulus depends on the crystal direction with direction cosines $l, m, n$:

$$\frac{1}{E_{hkl}} = S_{11} - 2\left(S_{11} - S_{12} - \frac{S_{44}}{2}\right)\left(l^2m^2 + m^2n^2 + n^2l^2\right)$$

where $S_{ij}$ are the compliance constants. The Zener anisotropy ratio $A = 2C_{44}/(C_{11} - C_{12})$ measures how far the crystal departs from isotropy ($A = 1$ is isotropic). In AM, strong crystallographic texture (for example a $\langle 100 \rangle$ fiber texture along the build direction) makes the printed part's modulus direction-dependent, particularly in nickel, stainless steel, and copper where $A$ is well above 1.

**Effect of porosity.** Voids reduce the effective modulus. Commonly used empirical forms include

$$E \approx E_0(1 - 1.9\,\phi + 0.9\,\phi^2) \qquad \text{and} \qquad E \approx E_0(1 - \phi)^n$$

where $\phi$ is pore volume fraction and $n$ is typically 2 to 3 (empirical). For lattice and cellular AM structures, the Gibson-Ashby scaling applies:

$$\frac{E^*}{E_s} \approx C_1\left(\frac{\rho^*}{\rho_s}\right)^n$$

with $n \approx 1$ for stretching-dominated lattices and $n \approx 2$ for bending-dominated lattices, and $C_1$ near 1 (geometry-dependent). This is the basis for tuning the apparent stiffness of implants (to reduce stress shielding) using lattice density.

**Composite stiffness.** Rule-of-mixtures bounds bracket the stiffness of a two-phase composite with fiber volume fraction $V_f$:

$$E_{upper} = V_fE_f + (1 - V_f)E_m, \qquad \frac{1}{E_{lower}} = \frac{V_f}{E_f} + \frac{1 - V_f}{E_m}$$

**Temperature and rate effects.** Metal modulus decreases slowly with temperature. Polymer modulus drops sharply near the glass transition temperature $T_g$ and is strongly time-dependent (viscoelastic), so a modulus quoted at one test rate does not apply at another.

**Stiffness versus structural rigidity.** Part deflection depends on modulus *and* geometry. For a beam in bending, the flexural rigidity is $EI$, where $I$ is the second moment of area. AM enables topology-optimized geometries that raise $I$ for a given mass, achieving high structural stiffness without changing material modulus.

### Strength

**Yield criteria for multiaxial stress.** Real AM parts see combined loads, so uniaxial yield strength is applied through an equivalent stress.

- **von Mises (distortion energy), suitable for ductile metals:**



  $$\sigma_{vM} = \sqrt{\tfrac{1}{2}\left[(\sigma_1 - \sigma_2)^2 + (\sigma_2 - \sigma_3)^2 + (\sigma_3 - \sigma_1)^2\right]}$$

  Yielding is predicted when $\sigma_{vM} \geq \sigma_y$.
- **Tresca (maximum shear):** yielding when $\sigma_1 - \sigma_3 \geq \sigma_y$, which is more conservative.
- **Rankine or Mohr-Coulomb type criteria:** more appropriate for brittle materials and pressure-sensitive polymers and ceramics.

**Dislocation-based strengthening in metals.** Yield strength rises whenever obstacles impede dislocation glide. A common additive summary is

$$\sigma_y = \sigma_0 + \Delta\sigma_{ss} + \Delta\sigma_{HP} + \Delta\sigma_\rho + \Delta\sigma_{p}$$

where $\sigma_0$ is lattice friction, and the terms are solid solution, grain boundary, dislocation, and precipitate or particle contributions. Linear addition can overestimate, and quadrature or mixed sums are also used.

| Mechanism | Expression | Notes |
| --- | --- | --- |
| Grain boundary (Hall-Petch) | $\Delta\sigma_{HP} = k_y\,d^{-1/2}$ | $d$ is grain size; $k_y$ is a material constant |
| Dislocation (Taylor) | $\Delta\sigma_\rho = M\alpha G b\sqrt{\rho}$ | $M$ Taylor factor, $\alpha \approx 0.2$ to $0.3$, $G$ shear modulus, $b$ Burgers vector, $\rho$ dislocation density |
| Solid solution | $\Delta\sigma_{ss} \propto C^{1/2}$ or $C^{2/3}$ | Depends on solute misfit and model (Fleischer, Labusch) |
| Precipitation (shearable) | $\Delta\sigma_p \propto \sqrt{f\,r}$ | Coherency, order, modulus mismatch |
| Precipitation (non-shearable, Orowan) | $\Delta\sigma_{Or} \approx \dfrac{0.4\,M\,G\,b}{\pi\sqrt{1-\nu}}\dfrac{\ln(2\bar{r}/b)}{\lambda}$ | $\lambda$ is interparticle spacing |

**Why AM metals can be strong as built.** Rapid solidification produces very fine cellular substructure, high dislocation density in cell walls, extended solid solubility, and fine oxides or precipitates. These boost $\Delta\sigma_\rho$, $\Delta\sigma_{ss}$, and $\Delta\sigma_{p}$. As-built laser powder bed fusion (LPBF) 316L commonly shows yield strength exceeding typical wrought annealed values while retaining useful ductility. [Inference: the magnitude depends on scan strategy, powder chemistry, and build orientation.]

**Strength of polymers.** Yield in glassy polymers is pressure- and rate-dependent. Semicrystalline polymers neck and draw. In material extrusion parts, the effective strength depends strongly on raster orientation and interlayer bonding. Strength in the build direction is frequently a fraction of in-plane strength. [Inference: the fraction varies widely with nozzle temperature, cooling, and material.]

**Strength of ceramics.** Ceramics fail by brittle fracture from pre-existing flaws, so strength is a statistical property, described by the Weibull distribution:

$$P_f = 1 - \exp\left[-\frac{V}{V_0}\left(\frac{\sigma - \sigma_u}{\sigma_0}\right)^m\right]$$

where $P_f$ is failure probability, $V$ is stressed volume, $m$ is the Weibull modulus (higher means more consistent), $\sigma_0$ is a scale parameter, and $\sigma_u$ is a threshold stress (often taken as zero). Larger stressed volumes fail at lower stress. Compressive strength of ceramics is typically 10 times or more the tensile strength.

**Strength-to-weight metrics.** Specific strength $\sigma_y/\rho$ and specific stiffness $E/\rho$ justify lightweight AM design. Lattice structures can reach high specific stiffness when loaded in a stretching-dominated mode.

**Ashby performance indices (examples).** For a light, stiff beam of fixed section shape, the merit index is $E^{1/2}/\rho$. For a light, strong beam it is $\sigma_y^{2/3}/\rho$. For a light, stiff tie it is $E/\rho$.

### Ductility

**Definition and metrics.** Ductility is the ability to undergo plastic deformation before fracture, quantified by percent elongation, $\%EL = (L_f - L_0)/L_0 \times 100$, and percent reduction of area, $\%RA$. Total elongation includes uniform and post-necking parts, and the post-necking part depends on gauge length, so standards fix the gauge length (for example $5.65\sqrt{A_0}$ or 50 mm).

**Work hardening and necking.** Strain hardening is often described by the Hollomon relation:

$$\sigma_{true} = K\,\varepsilon_{true}^{\,n}$$

where $K$ is the strength coefficient and $n$ is the strain-hardening exponent. The Considère criterion predicts the onset of necking (maximum load):

$$\frac{d\sigma_{true}}{d\varepsilon_{true}} = \sigma_{true}$$

For Hollomon hardening, this gives $\varepsilon_{uniform} = n$. A higher $n$ therefore delays necking and increases uniform elongation.

**Why AM metals can have reduced ductility.**

- **Defects:** Lack-of-fusion voids and gas pores nucleate voids and cause early fracture, especially with loading perpendicular to layers.
- **Anisotropic microstructure:** Columnar grains and texture produce direction-dependent strain hardening.
- **Brittle phases:** Laves phase in IN718, martensite ($\alpha'$) in Ti-6Al-4V, and grain boundary carbides reduce ductility.
- **Residual stress and surface roughness:** Rough surfaces act as crack initiation sites.
- **Low strain hardening in fine-celled structures:** When the initial dislocation density is already high, less capacity remains for further storage. [Inference: this trade-off is alloy-specific and not universal.]

**Restoring ductility.** Stress relief, solution annealing, and hot isostatic pressing (HIP) close pores, recrystallize or recover the structure, and decompose brittle phases (for example $\alpha'$ to $\alpha + \beta$ in Ti-6Al-4V). These treatments usually trade some strength for elongation.

**Polymer ductility.** Elongation at break in thermoplastics ranges from a few percent (brittle, filled, or poorly fused parts) to hundreds of percent (neat PA, TPU). Fillers and fibers generally raise stiffness and strength while lowering elongation. Moisture uptake in polyamides plasticizes the matrix, lowering modulus and raising ductility.

**Ductile-to-brittle transition.** BCC metals and some polymers become brittle below a transition temperature because yield strength rises steeply with falling temperature while fracture stress does not. FCC metals (austenitic stainless steel, aluminum, nickel) generally do not show this transition, which is one reason AM 316L and IN718 are favored in cryogenic service. [Inference: HCP titanium shows intermediate behavior depending on interstitial content.]

**Strength-ductility trade-off.** Most strengthening mechanisms reduce ductility because they restrict dislocation mobility. Microstructure design that combines strength and ductility includes heterogeneous (bimodal, hierarchical) grain structures, transformation-induced plasticity (TRIP), twinning-induced plasticity (TWIP), and nanoprecipitate strengthening with preserved hardening capacity. Some AM alloys (316L, CoCrMo, high-entropy alloys) achieve simultaneous high strength and ductility through cellular substructures, nano-twins, and heterogeneous microstructure. [Unverified: the degree to which these are reproducible across machines and powder lots remains under study.]

### Toughness

**Tensile toughness (energy per volume).** The area under the stress-strain curve up to fracture:

$$U_T = \int_0^{\varepsilon_f}\sigma\,d\varepsilon$$

Approximate forms are $U_T \approx \sigma_y\,\varepsilon_f$ for highly ductile materials and $U_T \approx \tfrac{2}{3}\sigma_{UTS}\,\varepsilon_f$ for moderately ductile ones. High toughness needs both strength *and* ductility. Resilience, the elastic energy absorbed up to yield, is

$$U_R = \frac{\sigma_y^2}{2E}$$

**Impact toughness.** Charpy and Izod tests measure energy absorbed by a notched specimen under high-rate loading (ISO 179, ISO 180, ASTM D256 for polymers; ASTM E23 and ISO 148-1 for metals). Results are sensitive to notch geometry, temperature, and strain rate, and they do not give a material constant for design. AM specimens show orientation dependence, because notch plane and crack path relative to layers change energy absorbed.

**Fracture toughness (linear elastic fracture mechanics, LEFM).** For a crack of length $a$ under remote stress $\sigma$, the stress intensity factor is

$$K_I = Y\,\sigma\sqrt{\pi a}$$

where $Y$ is a geometry factor (about 1.12 for a shallow edge crack, 1.0 for a central through-crack in an infinite plate). Fracture occurs when $K_I$ reaches the critical value $K_{Ic}$ (plane-strain fracture toughness). Rearranging gives the critical flaw size:

$$a_c = \frac{1}{\pi}\left(\frac{K_{Ic}}{Y\,\sigma}\right)^2$$

Validity of a plane-strain $K_{Ic}$ measurement (ASTM E399) requires specimen thickness $B$ and crack length $a$ of at least

$$B,\; a \;\geq\; 2.5\left(\frac{K_{Ic}}{\sigma_y}\right)^2$$

**Griffith energy balance (brittle solids).** The fracture stress for an elliptical or sharp crack in an ideally brittle solid is

$$\sigma_f = \sqrt{\frac{2E\gamma_s}{\pi a}}$$

where $\gamma_s$ is surface energy. For materials with plasticity, $\gamma_s$ is replaced by $\gamma_s + \gamma_p$, and the plastic work term usually dominates, which is why ductile metals are tough.

**Relationship between $K$ and energy release rate $G$.**

$$G = \frac{K_I^2}{E'}, \qquad E' = \begin{cases}E & \text{plane stress}\\ E/(1 - \nu^2) & \text{plane strain}\end{cases}$$

**Plastic zone size (Irwin).** The plastic zone radius ahead of a crack tip is approximately

$$r_p \approx \frac{1}{2\pi}\left(\frac{K_I}{\sigma_y}\right)^2 \;\text{(plane stress)}, \qquad r_p \approx \frac{1}{6\pi}\left(\frac{K_I}{\sigma_y}\right)^2 \;\text{(plane strain)}$$

LEFM is valid only when $r_p$ is small relative to crack length and specimen dimensions.

**Elastic-plastic fracture mechanics (EPFM).** For tough, ductile metals where LEFM does not apply, use the J-integral (ASTM E1820) and crack tip opening displacement (CTOD). A J-R curve (resistance curve) gives crack growth resistance versus crack extension and yields $J_{Ic}$, from which an equivalent $K_{Jc}$ is computed as

$$K_{Jc} = \sqrt{\frac{E\,J_{Ic}}{1 - \nu^2}}$$

**Typical fracture toughness values** (approximate and processing-dependent):

| Material | $K_{Ic}$ (MPa·m$^{1/2}$) |
| --- | --- |
| Alumina | about 3 to 5 |
| 3Y-TZP zirconia | about 5 to 10 |
| Silicon nitride | about 5 to 8 |
| Epoxy and PLA | about 0.5 to 2 |
| Aluminum alloys | about 25 to 45 |
| Ti-6Al-4V | about 50 to 90 |
| Structural and stainless steels | about 50 to 200 |
| Nickel superalloys | about 50 to 100+ |

[Inference: published AM values spread widely with build direction, defect content, and heat treatment, so these ranges should be treated as indicative only.]

**Toughening mechanisms.**

- **Metals:** crack-tip blunting by plasticity, void nucleation and coalescence absorbing energy, crack deflection at grain or phase boundaries, and transformation toughening in TRIP steels.
- **Polymers:** crazing and shear yielding, rubber-particle cavitation in toughened blends, and chain pullout.
- **Ceramics:** transformation toughening (t-ZrO$_2$ to m-ZrO$_2$), crack deflection, bridging, and microcracking.
- **Composites:** fiber pullout, debonding, and bridging, plus delamination energy dissipation.

**AM-specific toughness effects.** Planar defects aligned perpendicular to load, such as lack-of-fusion between layers, act as pre-cracks, so effective $K_{Ic}$ can be markedly lower than for wrought material in the crack-divider orientation. Columnar grains can either deflect or guide cracks depending on orientation. [Inference: the same alloy can show both lower and higher toughness than wrought depending on orientation and heat treatment.]

### Property Relationships and Trade-offs

```mermaid
flowchart TD
    A["Atomic bonding"] --> B["Stiffness E, G"]
    C["Microstructure: grains, dislocations, phases, pores"] --> D["Yield and ultimate strength"]
    C --> E["Strain hardening n"]
    E --> F["Uniform elongation, ductility"]
    D --> G["Tensile toughness: area under curve"]
    F --> G
    C --> H["Crack resistance: K_Ic, J, R-curve"]
    I["AM defects: lack of fusion, pores, roughness"] --> H
    I --> F
    J["Anisotropy: texture, layers, raster direction"] --> B
    J --> D
    J --> F
    K["Post-processing: HIP, heat treatment, machining"] --> C
    K --> I
    B --> L["Part deflection and design"]
    D --> L
    G --> L
    H --> L
```

**Comparison of the four properties**

| Property | What it measures | Main controlling factors | Typical test |
| --- | --- | --- | --- |
| Stiffness | Elastic resistance to deformation | Bonding, porosity, texture, fiber content | Tensile or ultrasonic modulus measurement |
| Strength | Stress to cause yielding or fracture | Grain size, dislocations, solutes, precipitates | Tensile, compression, flexure |
| Ductility | Plastic strain to failure | Strain hardening, defects, phase stability | Tensile elongation, reduction of area |
| Toughness | Energy to fracture, or crack resistance | Combination of strength and ductility, flaw population | Charpy, $K_{Ic}$, $J_{Ic}$, tensile toughness |

**Key distinctions**

- A material can be stiff but brittle (alumina), or compliant but tough (polyurethane elastomer).
- Stiffness is largely intrinsic; strength, ductility, and toughness are extrinsic (microstructure- and defect-sensitive).
- High strength does not guarantee high toughness, and high-strength AM alloys are often more notch-sensitive.
- Fracture toughness governs the tolerable flaw size, which connects directly to AM inspection and defect acceptance criteria.

### Anisotropy and Defects in AM

**Build orientation notation.** ISO/ASTM 52900 labels orientation with the axes: X (along the machine's long direction or along the recoater width), Y, and Z (build direction). Specimens are named by the axis of their long dimension first, for example "Z" (vertical) and "XY" (horizontal).

**Typical trends** (material- and process-dependent):

| Orientation | Metal PBF (as built) | Material extrusion polymer |
| --- | --- | --- |
| Horizontal (in-plane) | Higher yield strength, good ductility | Highest strength (loading along rasters) |
| Vertical (Z) | Slightly lower yield, often lower ductility and fatigue life | Lowest strength (loading across layers) |
| 45° | Intermediate | Intermediate |

[Inference: differences in metals are usually within about 10% for strength but can be larger for elongation, and in extrusion polymers the through-layer strength often falls well below in-plane values.]

**Defect types and effects**

| Defect | Origin | Impact |
| --- | --- | --- |
| Lack-of-fusion porosity | Insufficient energy, poor overlap | Planar, strongly reduces ductility, toughness, and fatigue |
| Gas porosity | Entrapped gas, keyhole collapse | Spherical, milder than lack-of-fusion but reduces ductility |
| Surface roughness | Partially melted particles, stair-stepping | Crack initiation, reduces fatigue strength |
| Residual stress | Thermal gradients | Distortion, cracking, altered effective strength |
| Inclusions and oxides | Contamination, oxide films | Crack initiation sites |
| Interlayer voids (polymers) | Incomplete raster fusion | Reduced transverse and Z strength |

**Stress concentration.** Notches, pores, and sharp lattice nodes raise local stress. For an elliptical hole with semi-axes $a$ (perpendicular to load) and $b$ (parallel to load):

$$K_t = 1 + \frac{2a}{b}$$

which gives $K_t = 3$ for a circular hole. Sharp, planar defects aligned perpendicular to loading have very high $K_t$, explaining their dominance in failure. The effective fatigue notch factor $K_f = 1 + q(K_t - 1)$ uses the notch sensitivity $q$ between 0 and 1.

**Mitigation.** Optimized process windows, contour passes, HIP, surface machining or chemical polishing, design for orientation (align principal loads with strongest direction), and non-destructive inspection (computed tomography) all reduce the impact of defects. [Inference: HIP does not close surface-connected pores and may leave residual argon-filled porosity that can re-expand on later heat treatment.]

### Time, Rate, and Temperature Effects

**Strain rate sensitivity.** Flow stress often follows

$$\sigma = C\,\dot{\varepsilon}^{\,m}$$

where $m$ is the strain-rate sensitivity exponent. Polymers have high $m$, and most room-temperature metals have low $m$ (near 0.01). High-$m$ materials resist localized necking, which boosts ductility.

**Creep.** Under sustained load at elevated temperature, steady-state creep follows the Norton power law:

$$\dot{\varepsilon}_{ss} = A\,\sigma^{\,n}\exp\left(-\frac{Q_c}{R_gT}\right)$$

where $n$ is the stress exponent and $Q_c$ is the activation energy. Columnar grains oriented along the load direction can improve creep resistance, while grain boundaries transverse to load encourage cavitation.

**Viscoelasticity in polymers.** Stress relaxation and creep modulus depend on time, for example a simple Maxwell element gives $\sigma(t) = \sigma_0\exp(-t/\tau)$ with relaxation time $\tau = \eta/E$. Design should use isochronous stress-strain curves or creep modulus at the expected loading time and temperature.

**Fatigue.** Cyclic loading failure is governed by initiation at defects and propagation described by the Paris law:

$$\frac{da}{dN} = C\,(\Delta K)^m$$

where $\Delta K = K_{max} - K_{min}$. In AM metals, fatigue life is typically dominated by surface roughness and subsurface defects, more than by bulk strength. The Basquin relation for high-cycle fatigue is $\sigma_a = \sigma_f'(2N_f)^b$. [Inference: HIP plus machining often recovers fatigue performance comparable to wrought material for well-optimized builds.]

**Temperature effects on strength.** Yield strength typically falls with temperature, with a characteristic drop above roughly $0.4\,T_m$ (homologous temperature) for metals as thermally activated processes (climb, diffusion) take over.

### Testing Standards and Measurement

| Property | Metals | Polymers | Ceramics |
| --- | --- | --- | --- |
| Tensile (strength, modulus, elongation) | ASTM E8/E8M, ISO 6892-1 | ASTM D638, ISO 527 | ASTM C1273 (advanced ceramics) |
| Compression | ASTM E9 | ASTM D695, ISO 604 | ASTM C1424 |
| Flexure | ASTM E290 | ASTM D790, ISO 178 | ASTM C1161, ISO 14704 |
| Impact | ASTM E23, ISO 148-1 | ASTM D256, ISO 179, ISO 180 | (specialized) |
| Fracture toughness | ASTM E399, E1820 | ASTM D5045, ISO 13586 | ASTM C1421 |
| Hardness | ASTM E18 (Rockwell), E92 (Vickers) | ASTM D2240 (Shore) | ASTM C1327 |
| AM-specific | ASTM F3122 (metal AM mechanical properties), ISO/ASTM 52903 and 52904 (PBF metal process and properties guidance), ASTM F3184 (316L via PBF) | ASTM D638 with AM orientation labeling, ISO/ASTM 52921 (coordinate systems) | Application-dependent |

[Unverified: standard numbers and titles are revised periodically, so confirm the current edition before use.]

**Measurement best practices**

- Measure modulus with an extensometer; crosshead displacement includes machine compliance and overestimates strain.
- Report the orientation, post-processing state, surface condition (as-built versus machined), and test rate for every AM specimen.
- Use enough specimens for statistics (brittle and defect-sensitive materials need more, with Weibull analysis for ceramics).
- Distinguish "as-built machined" from "as-built rough" specimens, because surface roughness alters elongation and fatigue.
- Use digital image correlation (DIC) to map non-uniform strain and locate necking onset.
- Dynamic modulus from ultrasonic or resonance methods avoids plasticity effects and is useful for porosity screening.

**Hardness relationship.** Vickers hardness relates approximately to yield strength for many metals:

$$\sigma_y \approx \frac{HV}{3}\;\;(\text{in MPa, with } HV \text{ in kgf/mm}^2 \text{ and factor about } 9.81/3)$$

More precisely, $\sigma_y \approx 3.27\,HV/3 \approx HV \times 3.3$ MPa for materials with modest strain hardening, hence values are rough screening estimates. [Inference: this correlation weakens for materials with strong strain hardening or anisotropy.]

### Design Considerations

**Safety factors and allowables.** Because of variability, AM design uses statistically derived allowables (for example A-basis and B-basis values from standard statistical procedures) built from process-qualified data, not single-test results.

**Design rules**

- Orient the part so principal tensile loads align with the strongest build direction, and avoid loading layer interfaces in tension.
- Avoid sharp internal corners and abrupt section changes; add fillets to lower $K_t$.
- Specify post-processing (stress relief, HIP, machining of critical surfaces) in drawings.
- For lattice structures, choose stretching-dominated topologies when stiffness and strength are priorities, and bending-dominated ones when energy absorption is the goal.
- Consider damage tolerance: use $K_{Ic}$ and inspectable flaw size rather than relying on strength alone.

**Energy absorption in lattices.** The energy absorbed per unit volume up to densification strain $\varepsilon_D$ is

$$W = \int_0^{\varepsilon_D}\sigma\,d\varepsilon \approx \sigma_{pl}\,\varepsilon_D$$

where $\sigma_{pl}$ is the plateau stress. Bending-dominated lattices give a long plateau and good energy absorption, while stretching-dominated lattices are stiff and strong but can fail in a brittle, softening manner.

### Worked Example

**Example**

Evaluate a tensile test and a fracture assessment for an LPBF Ti-6Al-4V bracket. All values are assumed and illustrative, not measured data.

**Given**

- Specimen: round bar, initial diameter $d_0 = 6.0$ mm, gauge length $L_0 = 30$ mm.
- Elastic data: load of 11.3 kN produces a 0.2 mm extension at the linear-elastic point over the gauge length.
- Yield load (0.2% offset): 26.0 kN. Maximum load: 30.0 kN. Fracture diameter: 4.4 mm. Final gauge length: 33.0 mm.
- Fracture toughness (assumed, vertical orientation after stress relief): $K_{Ic} = 55$ MPa·m$^{1/2}$.
- Bracket operating stress: $\sigma = 400$ MPa, edge crack with $Y = 1.12$.

**Step 1: initial area**

$$A_0 = \frac{\pi d_0^2}{4} = \frac{\pi \times 6.0^2}{4} = 28.27 \text{ mm}^2$$

**Step 2: modulus from the elastic region**

$$\sigma = \frac{11300}{28.27} = 399.7 \text{ MPa}, \qquad \varepsilon = \frac{0.2}{30} = 0.00667$$



$$E = \frac{\sigma}{\varepsilon} = \frac{399.7}{0.00667} \approx 59.9 \text{ GPa}$$

This value is well below the expected 105 to 120 GPa for Ti-6Al-4V, which indicates that extension measured without an extensometer includes machine compliance. A correctly measured extensometer value should be used. [Inference: this illustrates why crosshead-based modulus values are unreliable.] For the remaining steps, the standard handbook modulus $E = 110$ GPa is used.

**Step 3: yield and ultimate strength**

$$\sigma_y = \frac{26000}{28.27} \approx 920 \text{ MPa}, \qquad \sigma_{UTS} = \frac{30000}{28.27} \approx 1061 \text{ MPa}$$

**Step 4: ductility metrics**

$$\%EL = \frac{33.0 - 30.0}{30.0} \times 100 = 10.0\%$$



$$A_f = \frac{\pi \times 4.4^2}{4} = 15.21 \text{ mm}^2, \qquad \%RA = \frac{28.27 - 15.21}{28.27} \times 100 \approx 46.2\%$$

**Step 5: approximate tensile toughness.** Using the moderately ductile approximation with $\sigma_{UTS} = 1061$ MPa and a total engineering strain at fracture $\varepsilon_f = 0.10$:

$$U_T \approx \tfrac{2}{3}\,\sigma_{UTS}\,\varepsilon_f = 0.667 \times 1061 \times 0.10 \approx 70.7 \text{ MJ/m}^3$$

Resilience for comparison:

$$U_R = \frac{\sigma_y^2}{2E} = \frac{920^2}{2 \times 110000} = \frac{846400}{220000} \approx 3.85 \text{ MJ/m}^3$$

**Step 6: critical flaw size**

$$a_c = \frac{1}{\pi}\left(\frac{K_{Ic}}{Y\sigma}\right)^2 = \frac{1}{\pi}\left(\frac{55}{1.12 \times 400}\right)^2 = \frac{1}{\pi}(0.1228)^2 = 4.80 \times 10^{-3} \text{ m}$$

The critical edge-crack size is about 4.8 mm.

**Step 7: check LEFM validity.** The plane-strain size requirement is

$$B,\,a \geq 2.5\left(\frac{K_{Ic}}{\sigma_y}\right)^2 = 2.5\left(\frac{55}{920}\right)^2 = 2.5 \times 0.003574 = 8.9 \times 10^{-3} \text{ m}$$

which is about 8.9 mm. The critical flaw (4.8 mm) is smaller than this size requirement, so the plane-strain LEFM assumption is marginal for this geometry, and an elastic-plastic assessment (J-integral) or a larger validity check should be used before relying on the 4.8 mm value. Also note that the operating stress is 43% of yield here, so plastic zone effects at the crack tip are small, which partly supports the LEFM estimate. [Inference: the conservative decision is to adopt a much smaller allowable flaw with a safety factor, for example one based on the inspection resolution.]

**Output**

| Quantity | Value |
| --- | --- |
| Yield strength (0.2% offset) | about 920 MPa |
| Ultimate tensile strength | about 1061 MPa |
| Elongation at break | 10.0% |
| Reduction of area | about 46% |
| Tensile toughness (approximate) | about 71 MJ/m$^3$ |
| Resilience | about 3.9 MJ/m$^3$ |
| Critical edge-crack size at 400 MPa | about 4.8 mm (LEFM validity marginal) |

**Conclusion**

Stiffness, strength, ductility, and toughness describe four different aspects of mechanical response. Stiffness follows from atomic bonding and is changed mainly by porosity, texture, and composite architecture, whereas strength, ductility, and toughness depend on microstructure and defects and therefore shift with AM process parameters, build orientation, and post-processing. Practical evaluation combines tensile testing (for $E$, $\sigma_y$, $\sigma_{UTS}$, elongation), fracture mechanics (for $K_{Ic}$, $J_{Ic}$, and tolerable flaw size), and orientation-specific data on the finished, post-processed part. Good AM design balances these properties by controlling defects, choosing orientation, specifying heat treatment or HIP, and designing geometry to reduce stress concentrations.

**Related Topics**

- Fatigue and fracture mechanics of AM parts
- Residual stress generation, measurement, and relief
- Hardness testing and instrumented indentation
- Microstructure-property relationships in AM metals
- Porosity, lack-of-fusion defects, and non-destructive inspection
- Lattice and cellular structure mechanics (Gibson-Ashby scaling)
- Viscoelasticity and creep of printed polymers
- Statistical treatment of AM mechanical data (Weibull analysis, A-basis and B-basis allowables)
- Qualification and certification standards for AM parts
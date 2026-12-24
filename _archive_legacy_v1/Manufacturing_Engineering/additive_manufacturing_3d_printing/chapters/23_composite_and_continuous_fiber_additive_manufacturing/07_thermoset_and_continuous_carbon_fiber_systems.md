## Thermoset and Continuous Carbon Fiber Systems


### Overview

Thermoset continuous carbon fiber additive manufacturing (AM) places continuous carbon fiber tows into a liquid or partially cured thermosetting resin and then cures the resin so the deposited material becomes a crosslinked, infusible network. This contrasts with thermoplastic continuous fiber printing, where a polymer melt is deposited and solidifies on cooling. Because a thermoset starts as a low-viscosity liquid, it wets dense carbon tows easily and bonds chemically to the fiber surface. The price is that the process is governed by **cure kinetics** (reaction rate, gelation, vitrification, exotherm) rather than only by heat transfer.

Representative system classes are:

- **Robotic in-situ impregnation and cure.** Continuous Composites' CF3D process uses dry continuous fiber with UV snap-cure thermoset resins, and the end effector wets, consolidates, and cures the material as it is deposited. A related patent describes a robot-assisted printhead with a fiber feeding module, a resin coating module, and an in-situ curing module. [compositesworld](https://www.compositesworld.com/news/potential-news)[uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12636829)
- **Pre-impregnated (towpreg) deposition with in-situ heating.** One reported approach deposits partially cured prepreg and cures it with dielectric-barrier-discharge-assisted Joule heating, using the conductive carbon fiber itself as the heating element. [mrs](https://mrs.org/meetings-events/presentation/2024_mrs_spring_meeting/2024_mrs_spring_meeting-4003865)
- **Microwave-assisted deposition.** A patented configuration passes resin-coated fiber tow through a microwave resonance cavity to cure it in situ, with a temperature sensor monitoring the extrudate. [uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12076926)
- **Self-propagating (frontal) cure.** Patent filings describe printing non-photocurable thermosets and continuous fiber composites with in-situ polymerization that sustains and propagates itself after an initial exothermic trigger. [uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12496766)
- **Hybrid thermoplastic/thermoset routes.** In some commercial systems, carbon fiber is impregnated with thermoset resin and cured off-line, and the resulting stiff composite filament is co-extruded inside a thermoplastic matrix [Unverified: exact architecture varies by vendor].

**Key Points**

- Thermoset resins give very low impregnation times and strong chemical bonding to sized carbon fiber, which supports high fiber volume fraction and good interface quality.
- Cure state is quantified by the **degree of cure** $\alpha$ (0 to 1). Gelation fixes the shape. Vitrification slows the reaction to a diffusion-limited crawl unless the temperature exceeds the glass transition temperature $T_g$.
- Carbon fiber is opaque to UV and visible light, so light-cured systems have limited cure depth through a tow and need thin spread tapes, dual-cure resins, or internal heating (Joule, induction, microwave).
- Because carbon fiber is electrically and thermally conductive, it can serve as a susceptor for heating and sensing, but it also drains heat from self-propagating cure fronts.
- Layer-to-layer bonding is covalent when the lower layer still has reactive groups at deposition, so the degree of cure at deposition is a central process variable.
- Cure shrinkage, exotherm, and the mismatch between carbon fiber's near-zero or negative axial thermal expansion and the matrix's positive expansion drive residual stress and warpage.
- Defects are mainly entrapped air, volatiles, resin starvation or excess, fiber waviness, and incomplete cure in shadowed regions.

### Why Thermosets for Continuous Fiber AM

| Attribute | Thermoset systems | Thermoplastic systems |
| --- | --- | --- |
| Resin viscosity during impregnation | Typically 0.1–10 Pa·s (formulation and temperature dependent) | Typically 100 to several hundred Pa·s at melt temperature |
| Impregnation of dense tows | Fast, so dry fiber can be wetted in situ | Slow, so pre-impregnated filament or long heated zones are common |
| Fiber–matrix bonding | Covalent bonding with epoxy-compatible sizing is common | Depends on sizing compatibility and interdiffusion |
| Fiber volume fraction | Can be high with metered resin and compaction | Limited by melt flow and feedstock quality |
| Layer bonding | Co-cure: reactive groups on the lower layer link to the new layer | Autohesion (chain interdiffusion) while above $T_g$ or $T_m$ |
| Heat resistance and creep | High $T_g$ and low creep after full cure | Limited by $T_g$ or $T_m$ and softens near them |
| Reprocessing and recycling | Cannot be remelted, so recycling is harder | Remeltable and weldable |
| Process control | Cure kinetics, exotherm, pot life, shelf life | Melt temperature, cooling rate, crystallinity |
| Throughput | Needs snap cure or in-situ heating to avoid ovens | Solidifies quickly on cooling |
| Residual stress | Cure shrinkage plus thermal contraction | Thermal contraction and crystallization shrinkage |
| Handling and safety | Uncured resin sensitizers, UV, volatiles | Moisture drying, fumes at high melt temperature |

### Continuous Carbon Fiber Feedstock

#### Fiber Types and Properties

Most carbon fiber used in AM is polyacrylonitrile (PAN)-based, supplied as tows containing thousands of filaments of roughly 5–8 µm diameter. Typical grades (ranges are approximate and grade-specific):

| Grade | Tensile modulus | Tensile strength | Notes |
| --- | --- | --- | --- |
| Standard modulus | ~230 GPa | ~3.5–5 GPa | Most common in printing |
| Intermediate modulus | ~280–300 GPa | ~5–6+ GPa | Higher cost, higher strain capability |
| High modulus | ~350–450 GPa | ~3–5 GPa | Stiffer, lower strain to failure |
| Pitch-based ultra-high modulus | >500 GPa | Lower strength | Very high thermal conductivity, brittle |

Other properties relevant to printing:

- **Density** is about 1.75–1.95 g/cm³ for PAN-based fibers.
- **Axial thermal expansion** is near zero or slightly negative, roughly $-0.5$ to $-1.5\times10^{-6}\,\text{K}^{-1}$, while transverse expansion is positive and much larger.
- **Electrical resistivity** of standard PAN fiber is on the order of $1.5$–$2\times10^{-5}\,\Omega\cdot\text{m}$, which makes the tow a usable resistive heating element.
- **Optical behavior:** carbon fiber absorbs UV and visible light strongly, so light cannot penetrate through a tow.

#### Tow Size and Sizing

Tow size (1k, 3k, 6k, 12k, 24k and larger; "k" = thousand filaments) trades throughput against wettability and cure uniformity. Large tows are harder to wet and cure through, so printing systems usually use small tows or spread tapes. Linear density is expressed in tex (grams per kilometer). The fiber cross-section area follows:

$$A_f = \frac{\text{tex}}{\rho_f}\times10^{-3}\ \text{mm}^2\quad(\rho_f\ \text{in g/cm}^3)$$

For example, a 200 tex tow at $\rho_f = 1.76\ \text{g/cm}^3$ has $A_f \approx 0.1136\ \text{mm}^2$.

Carbon fiber arrives with a thin polymer **sizing** (typically a fraction of a percent to about 1–2 wt%) for handling and chemical compatibility. Epoxy-compatible sizing suits epoxy resins and many thermosets, while acrylate or vinyl ester systems may need different sizing chemistry for good adhesion. Sizing selection is a first-order interface decision.

### Thermoset Resin Chemistries

| Chemistry | Cure mechanism | Typical $T_g$ range (formulation dependent) | Relevance to printing |
| --- | --- | --- | --- |
| Epoxy–amine | Step-growth, thermal | ~80–220 °C | Aerospace standard, excellent fiber adhesion, slow cure so needs heating or dual cure |
| Epoxy–anhydride | Step-growth, thermal | ~120–200 °C | Latent, long pot life, high-temperature cure |
| Cationic epoxy | Photo-initiated cationic chain growth | ~80–150 °C | Cure continues after light stops ("dark cure"), moisture sensitive |
| Acrylate / methacrylate | UV radical chain growth | ~40–150 °C | Snap cure in seconds, oxygen inhibition, high shrinkage, lower toughness |
| Vinyl ester / unsaturated polyester | Radical (peroxide or UV) | ~90–150 °C | Low cost, styrene emissions |
| Epoxy–acrylate hybrid (dual cure) | UV gelation then thermal completion | ~100–200 °C | Shape fixation by light, full properties after post-cure |
| Dicyclopentadiene (DCPD) via ring-opening metathesis | Catalyst-initiated, can be frontal | ~150–170 °C | Self-propagating cure, energy efficient, catalyst cost |
| Cyanate ester | Thermal trimerization | ~250–290 °C | High temperature, low moisture uptake, high cure temperature |
| Bismaleimide | Thermal | ~250–300 °C and above | High-temperature structures, brittle |
| Benzoxazine / phenolic | Thermal | Varies | Fire resistance, phenolic condensation releases volatiles that cause voids |

### Cure Science

#### Degree of Cure and Kinetics

The **degree of cure** is the fraction of reactive groups consumed. Using differential scanning calorimetry (DSC), it is $\alpha = H(t)/\Delta H_T$, where $H(t)$ is the heat released so far and $\Delta H_T$ is the total heat of reaction. For a partially cured sample, $\alpha = 1 - \Delta H_{res}/\Delta H_T$, where $\Delta H_{res}$ is the residual exotherm measured in a scan.

A common autocatalytic kinetic model (Kamal–Sourour) for epoxy-type systems is:

$$\frac{d\alpha}{dt} = (k_1 + k_2\alpha^m)(1-\alpha)^n,\qquad k_i = A_i\exp\left(-\frac{E_i}{RT}\right)$$

where $k_i$ follow Arrhenius behavior and $m$, $n$ are reaction orders fitted to DSC data. Near vitrification the rate becomes diffusion controlled and the model is corrected with a diffusion factor [formulation-specific].

For UV radical systems, the steady-state polymerization rate under bimolecular termination is:

$$R_p = k_p[M]\left(\frac{\phi I_a}{k_t}\right)^{1/2}$$

where $k_p$ and $k_t$ are propagation and termination rate constants, $[M]$ is monomer concentration, $I_a$ is the absorbed light intensity, and $\phi$ is the initiation quantum yield. Oxygen inhibits radical cure, so exposed surfaces can stay tacky.

#### Gelation and Vitrification

**Gelation** is the point at which a continuous network forms, the resin stops flowing, and the shape is fixed. For an ideal stoichiometric step-growth system with monomer functionalities $f$ and $g$ (Flory–Stockmayer):

$$\alpha_{gel} = \frac{1}{\sqrt{(f-1)(g-1)}}$$

For an epoxy–amine system with amine functionality $f = 4$ and epoxide functionality $g = 2$, $\alpha_{gel} = 1/\sqrt{3} \approx 0.577$. Real systems differ because of unequal reactivity and cyclization. Multifunctional acrylates (chain growth) can gel at much lower conversion, depending on formulation.

**Vitrification** occurs when the growing $T_g$ reaches the cure temperature, after which the reaction becomes diffusion limited. The DiBenedetto relation links $T_g$ to conversion:

$$\frac{T_g - T_{g0}}{T_{g\infty} - T_{g0}} = \frac{\lambda\alpha}{1-(1-\lambda)\alpha}$$

where $T_{g0}$ is the glass transition of the uncured resin, $T_{g\infty}$ is that of the fully cured network, and $\lambda$ is a fitting parameter. Full conversion requires post-cure above $T_{g\infty}$.

#### Rheology During Cure

Viscosity depends on temperature and conversion. A common form (Castro–Macosko) is:

$$\eta(T,\alpha) = \eta_0\exp\left(\frac{E_\eta}{RT}\right)\left(\frac{\alpha_g}{\alpha_g-\alpha}\right)^{A+B\alpha}$$

which diverges as $\alpha \to \alpha_g$. In printing, low viscosity favors impregnation, but the resin must gel quickly enough after deposition to prevent sagging, flow-off, and loss of fiber position.

#### Exotherm

Thermoset cure releases heat. The adiabatic temperature rise of a composite with fiber mass fraction $w_f$ and resin mass fraction $w_r = 1-w_f$ is:

$$\Delta T_{ad} = \frac{w_r\,\Delta H_r}{w_r c_{p,r} + w_f c_{p,f}}$$

where $\Delta H_r$ is the resin heat of reaction per unit mass and $c_p$ are specific heats. Fibers act as thermal ballast and conductors, so printed beads in practice lose much of the heat to the substrate and ambient and rarely approach the adiabatic value. Thick deposits and large resin-rich regions retain heat and can overheat or degrade [behavior varies with geometry and heat loss].

### In-Situ Cure Strategies

Conventional composite cure uses an oven or autoclave after layup. Printing aims to cure while depositing so that parts can be made without tooling or ovens. The patent literature notes that high-performance thermoset printing is generally a two-step process of printing and then curing in an oven or autoclave, and that existing printing methods are effective mainly with photocurable polymers. In-situ strategies address this: [justia](https://patents.justia.com/patent/20230173744)

| Strategy | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| UV or visible LED | Photo-initiated radical or cationic cure | Snap cure in seconds, compact hardware | Carbon fiber blocks light, so limited depth, oxygen inhibition for radical systems |
| Dual cure (light then heat) | Light gels the resin, thermal cycle completes it | Shape fixation plus full properties | Post-cure step and shrinkage during post-cure |
| Hot gas, IR, or laser heating | Surface and bulk heating | Works for thermally cured resins | Slow for thick sections, can heat adjacent layers |
| Joule heating | Current through the conductive carbon tow | Heats from within, resin-agnostic | Requires electrical contact, current control, uniform tow conduction |
| Induction heating | Eddy currents in carbon fiber (susceptor) | Non-contact, internal heating | Coil geometry, field uniformity |
| Microwave | Absorption in carbon fiber and resin | Rapid volumetric heating | Arcing risk with conductive fiber, cavity design, field control |
| Dielectric barrier discharge with Joule heating | Plasma applicator induces heating in conductive fiber | Resin-agnostic for many commercial thermosets | Emerging technique, limited published data |
| Frontal polymerization | Local trigger launches a self-propagating exothermic front | Energy efficient, no oven | Needs exothermic, latent chemistry, conductive fiber can quench fronts |

#### UV Cure Depth and Fiber Shadowing

Light intensity decays through an absorbing medium following Beer–Lambert behavior, $I(z) = I_0\,e^{-\mu z}$, where $\mu$ is the attenuation coefficient. For a neat photocurable resin, the Jacobs working curve gives the cure depth:

$$C_d = D_p\ln\left(\frac{E_0}{E_c}\right)$$

where $D_p$ is the penetration depth, $E_0$ is the surface exposure dose, and $E_c$ is the critical dose for gelation. Carbon fiber has a very large $\mu$, so the effective cure depth through a tow is only the thickness of resin around the surface fibers. This is why photocured carbon systems rely on thin tapes, multiple exposure angles, dual-cure chemistries that complete reaction thermally, or internal heating.

#### Frontal Polymerization

In frontal polymerization, a local stimulus (heat, light, or electrical) starts an exothermic reaction, and the released heat triggers the adjacent resin so a reaction front travels through the material. A front can only sustain itself if the exotherm and reaction chemistry produce enough heat to overcome losses, so conductive carbon fiber, which carries heat away, can slow or quench the front in composites. Front speeds of common systems are typically millimeters to centimeters per minute [Unverified: exact values depend on chemistry and architecture]. Control relies on resin latency (long pot life at rest), catalyst or initiator loading, and thermal management.

### System Architecture

A thermoset continuous fiber print head must handle a dry or pre-impregnated tow, a resin supply, compaction, and a cure source while a motion platform positions the tool. Continuous Composites describes its CF3D process as a motion platform driven by proprietary toolpath software that controls an end effector depositing snap-curing resin impregnated in situ into dry fiber. Its reported controls include fiber tension, creel torque, alignment, impregnation, feed distances, cut positions, compaction, and UV dose, and it has demonstrated embedding fiber optic filaments and nichrome wires for cure monitoring and structural health monitoring. [tctmagazine](https://www.tctmagazine.com/continuous-composites-continuous-fiber-3d-printing-demo-facility/)[compositesworld](https://www.compositesworld.com/news/potential-news)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 345" width="640" height="345" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="345" fill="#fafafa" stroke="#999" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#222">In-Situ Impregnation and Cure End Effector (svg_diagram)</text>
<circle cx="60" cy="110" r="32" fill="#d5d5d5" stroke="#555" stroke-width="2" />
<circle cx="60" cy="110" r="10" fill="#888" />
<text x="60" y="165" font-size="11" text-anchor="middle" fill="#222">1 Dry tow spool</text>
<circle cx="125" cy="100" r="6" fill="#888" stroke="#444" />
<circle cx="160" cy="120" r="6" fill="#888" stroke="#444" />
<text x="142" y="150" font-size="11" text-anchor="middle" fill="#222">Tension / spreader</text>
<polyline points="92,110 205,110" fill="none" stroke="#222" stroke-width="3" />
<rect x="205" y="80" width="120" height="60" rx="8" fill="#f5cba7" stroke="#b9770e" stroke-width="2" />
<text x="265" y="107" font-size="12" text-anchor="middle" fill="#222">2 Resin</text>
<text x="265" y="124" font-size="12" text-anchor="middle" fill="#222">in-situ wetting</text>
<line x1="265" y1="48" x2="265" y2="78" stroke="#222" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="265" y="42" font-size="11" text-anchor="middle" fill="#222">Resin metering</text>
<rect x="345" y="70" width="120" height="110" rx="10" fill="#ececec" stroke="#777" stroke-width="2" />
<text x="405" y="88" font-size="11" text-anchor="middle" fill="#222">End effector</text>
<polyline points="325,110 345,110 405,150 405,185" fill="none" stroke="#222" stroke-width="3" />
<circle cx="405" cy="205" r="20" fill="#bbb" stroke="#555" stroke-width="2" />
<text x="432" y="209" font-size="11" fill="#222">3 Compaction roller</text>
<rect x="300" y="150" width="60" height="22" fill="#8e44ad" stroke="#5b2c6f" />
<text x="330" y="144" font-size="11" text-anchor="middle" fill="#222">4 Cure source</text>
<line x1="315" y1="172" x2="315" y2="222" stroke="#8e44ad" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="330" y1="172" x2="330" y2="222" stroke="#8e44ad" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="345" y1="172" x2="345" y2="222" stroke="#8e44ad" stroke-width="1.5" stroke-dasharray="4 3" />
<rect x="200" y="241" width="380" height="18" fill="#999" stroke="#666" />
<rect x="230" y="225" width="155" height="16" fill="#2b2b2b" />
<rect x="385" y="225" width="40" height="16" fill="#f5cba7" stroke="#b9770e" />
<text x="305" y="271" font-size="11" text-anchor="middle" fill="#222">cured bead</text>
<text x="405" y="271" font-size="11" text-anchor="middle" fill="#222">uncured</text>
<line x1="480" y1="232" x2="580" y2="232" stroke="#222" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="530" y="224" font-size="11" text-anchor="middle" fill="#222">Print direction</text>
<text x="20" y="295" font-size="11" fill="#222">1 Dry carbon tow fed under controlled tension and spread into a thin tape</text>
<text x="20" y="312" font-size="11" fill="#222">2 Low-viscosity resin metered onto and into the tow</text>
<text x="20" y="329" font-size="11" fill="#222">3-4 Roller consolidates the tape, then the cure source gels or cures the resin</text>
</svg>

```mermaid
flowchart TD
    A["Toolpath and fiber orientation plan"] --> B["Dry or towpreg tow feed under tension control"]
    B --> C["Tow spreading into thin tape"]
    C --> D["Resin metering and in-situ impregnation"]
    D --> E["Compaction onto substrate or previous layer"]
    E --> F{"In-situ cure method"}
    F -->|"Light"| G["UV or visible LED snap cure"]
    F -->|"Internal heating"| H["Joule, induction, or microwave"]
    F -->|"Self-propagating"| I["Frontal polymerization trigger"]
    G --> J["Gelled bead holds shape"]
    H --> J
    I --> J
    J --> K{"Full properties reached?"}
    K -->|"No"| L["Post-cure: thermal or additional exposure"]
    K -->|"Yes"| M["Cut and restart fiber, next path"]
    L --> M
    M --> N["Monitoring: tension, temperature, cure, geometry"]
    N --> A
```

### Impregnation and Fiber Volume Fraction

In-situ impregnation is flow of resin through the porous fiber bed, described by Darcy's law (velocity proportional to permeability times pressure gradient divided by viscosity). For a one-dimensional flow front under constant driving pressure $\Delta P$ into a bed of porosity $\phi = 1-V_f$ (where $V_f$ is the local fiber volume fraction), the time to wet a flow path of length $h$ is:

$$t_{imp} = \frac{\phi\,\eta\,h^2}{2K\,\Delta P}$$

where $K$ is the transverse permeability. Gebart's model for transverse flow through aligned fibers (hexagonal packing) gives:

$$K_{\perp} = C_1\left(\sqrt{\frac{V_{f,max}}{V_f}}-1\right)^{5/2}r_f^2,\qquad C_1 = \frac{16}{9\pi\sqrt{6}},\quad V_{f,max} = \frac{\pi}{2\sqrt{3}}$$

Because viscosity is two to three orders of magnitude lower for a thermoset than for a thermoplastic melt, impregnation time falls by the same factor. Spreading the tow into a thin tape reduces $h$ and cuts time by the square of the path-length ratio.

The fiber volume fraction of a printed bead is set by tow cross-section area relative to bead cross-section area:

$$V_f = \frac{A_f}{A_{bead}}$$

For a bead modeled as a rectangle of width $w$ and height $h_l$ with semicircular ends, $A_{bead} = h_lw - h_l^2(1-\pi/4)$. Resin delivery must be metered to match: too little resin starves the tow and leaves dry fibers, too much dilutes the fiber fraction and pools. Compaction squeezes out excess resin and air.

### Layer-to-Layer Bonding and Co-Cure

Thermoset layers bond covalently when reactive groups remain at the interface at the moment the next layer is deposited. This leads to a design window for the degree of cure at deposition:

- Too uncured: the bead slumps, fibers move, and shape control is lost.
- Too cured: few reactive groups remain, so layer bonding relies mainly on mechanical interlocking and secondary bonds, which gives weak interlaminar strength (a threshold that depends on chemistry and is usually found by testing).

A practical approach is to cure each layer to just beyond gelation (for shape) and complete the network later. Dual-cure resins implement this directly: light cure gives a gelled "green" structure, and a thermal post-cure above the final $T_g$ finishes crosslinking across layers. The interlayer shear strength measured on short-beam specimens is the standard check on bond quality.

Wetting the previous layer also matters. Contamination, partially vitrified surfaces, or oxygen-inhibited tacky layers (for radical cures) can all alter bonding.

### Voids and Defects

| Defect | Typical cause | Mitigation |
| --- | --- | --- |
| Entrapped air in tow | Air carried into the impregnation zone, fast fiber speed | Slow feed, degas resin, spread tow, compaction pressure |
| Dry fibers or dry cores | Insufficient resin, short wetting time, large tow | Raise resin delivery, reduce tow thickness, lower viscosity |
| Resin-rich pockets | Excess resin, low compaction | Meter resin, increase compaction |
| Volatile-induced voids | Moisture, solvent, or condensation by-products (such as in phenolics), boiling of low-boiling monomer under exotherm | Dry fiber and resin, avoid overheating, use addition-cure chemistries |
| Cure-shadowed regions | Light blocked by carbon fiber | Thin layers, dual-cure, internal heating |
| Fiber waviness and wrinkles | Tight steering radius, low tension | Larger radii, controlled tension |
| Shrinkage cracks and microcracks | Cure shrinkage, thermal mismatch | Staged cure, tougher resin, post-cure ramp |

Void content in aerospace laminates is usually held to a few percent or below, and printed parts should be assessed with density, microscopy, or micro-computed tomography because in-situ cure leaves no consolidation step to remove entrapped air later.

### Residual Stress, Shrinkage, and Warpage

Cure shrinkage is typically a few volume percent for epoxies and larger for many acrylate and vinyl ester systems, and it develops mostly after gelation, when the network can no longer flow. A first-order estimate of matrix stress from combined cure and thermal effects under full constraint is:

$$\sigma_{res} \approx E_m\left(\epsilon_{ch} + \alpha_m\Delta T\right)$$

where $\epsilon_{ch}$ is chemical shrinkage strain after gelation, $\alpha_m$ is the matrix thermal expansion, and $\Delta T$ is the cooldown from the stress-free (gel or cure) temperature. Because carbon fiber's axial expansion is near zero, the fiber restrains the matrix along the fiber direction, so the laminate shrinks differently in different directions and unsymmetric stacks can warp. Printed parts cured layer by layer also accumulate gradients. Mitigation includes symmetric fiber layups, staged or lower-temperature cure with a controlled post-cure ramp, resin toughening, and reducing the cure temperature to limit the thermal contraction term.

### Mechanical Performance Estimation

For a unidirectional printed layer, the longitudinal modulus follows the rule of mixtures:

$$E_1 = V_fE_f + (1-V_f)E_m$$

and longitudinal tensile strength is approximately $\sigma_{1u}\approx\eta_\sigma V_f\sigma_{fu}$, where $\eta_\sigma$ is an efficiency factor below 1 that accounts for waviness, voids, and fiber damage (values of roughly 0.6–0.9 are plausible for good laminates [Inference]). Transverse, shear, and compressive properties are matrix- and interface-dominated, so they are much more sensitive to voids and cure state. Ideal rule-of-mixtures values are upper bounds, and printed parts should be characterized on coupons (tensile ASTM D3039, short-beam shear ASTM D2344, flexure) before design allowables are used [behavior varies by system and settings].

### Toolpath and Motion Planning

- **Multi-axis and non-planar deposition.** Robotic systems can orient the end effector normal to the surface and print over curved or free-space paths. The patented robot-assisted architecture combines a robotic arm with feeding, coating, and curing modules in one printhead. [uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12636829)
- **Fiber steering limits.** Tight curvature causes inner-edge wrinkling, tow slippage, and outer-edge tension. The minimum steering radius depends on tape width, compaction, and tack, and is usually found empirically.
- **Fiber cutting and restart.** Continuous fiber must be cut and re-fed, so path planning minimizes cut counts and plans restarts away from load paths.
- **Load-path alignment.** Fibers follow principal stress trajectories, with overlap and spacing planned to hit target fiber volume fraction.
- **Cure timing.** The exposure dose and dwell must match print speed. Slow motion over-cures and heats the previous layers, fast motion under-cures.

### Process Monitoring and Quality Control

| Technique | Measures | Use |
| --- | --- | --- |
| Differential scanning calorimetry | Degree of cure, $T_g$ | Characterize cure state of sampled coupons |
| Dynamic mechanical analysis | $T_g$ and modulus vs temperature | Verify network and post-cure |
| FTIR spectroscopy | Consumption of reactive groups (for example epoxide or acrylate C=C) | Cure monitoring in resins and sections |
| Rheometry | Viscosity and gel time | Pot life and process window |
| Infrared thermography | Surface temperature and exotherm | In-process cure and heat distribution |
| Dielectric or embedded sensing | Cure state through resin ion mobility | Local cure tracking, embedded fiber optic filaments and wires have been demonstrated for cure monitoring and structural health monitoring |
| Micro-CT, microscopy, ultrasonic C-scan | Voids, fiber waviness, geometry | Final inspection |
| Short-beam shear, flexure, tensile | Interlaminar and bulk properties | Qualification [compositesworld](https://www.compositesworld.com/news/potential-news) |

### Safety and Handling

- Uncured epoxy hardeners and acrylates are skin and respiratory sensitizers, so use gloves, ventilation, and contact controls.
- UV and high-intensity LED sources require shielding and eye protection.
- Carbon fiber debris is electrically conductive and can cause shorts in electronics, and cut fibers are skin and respiratory irritants.
- Resin shelf life and pot life are limited, and many systems need cold storage, so track lot and exposure time.
- Handle uncured resin waste and contaminated wipes as chemical waste according to local rules.
- Joule, induction, and microwave heating introduce electrical and electromagnetic hazards that need interlocks and field containment.

### Worked Examples

**Example 1: Cure State of an Epoxy–Amine System**

Assume an illustrative epoxy–amine resin with $T_{g0} = -20\,°\text{C}$, $T_{g\infty} = 180\,°\text{C}$, and DiBenedetto parameter $\lambda = 0.6$.

- Gel point (stoichiometric $f=4$, $g=2$): $\alpha_{gel} = 1/\sqrt{3} \approx 0.577$, giving $T_g \approx 70.1\,°\text{C}$ at gelation.
- At $\alpha = 0.80$: $T_g = -20 + 200\times\frac{0.6\times0.8}{1-0.4\times0.8} = -20 + 141.2 \approx 121.2\,°\text{C}$.
- At $\alpha = 0.95$: $T_g \approx 163.9\,°\text{C}$.
- At a cure temperature of 120 °C, the resin vitrifies when $T_g(\alpha) = 120\,°\text{C}$, which gives $\alpha = \frac{r}{\lambda + r(1-\lambda)}$ with $r = (120+20)/200 = 0.7$, so $\alpha_{vit}\approx0.795$. Further reaction slows sharply, and reaching full cure needs a post-cure above 180 °C.

**Example 2: Exotherm, Joule Heating, Impregnation, and Stiffness (Python)**

The script uses illustrative assumed values, not measured data.

```python
import numpy as np

# 1. Cure state: DiBenedetto Tg versus conversion
Tg0, Tginf, lam = -20.0, 180.0, 0.6  # deg C, deg C, fitting parameter

def tg(alpha):
    return Tg0 + (Tginf - Tg0) * lam * alpha / (1.0 - (1.0 - lam) * alpha)

def alpha_vit(T):
    r = (T - Tg0) / (Tginf - Tg0)
    return r / (lam + r * (1.0 - lam))

alpha_gel = 1.0 / np.sqrt((4 - 1) * (2 - 1))  # amine f=4, epoxide g=2
print(f"alpha_gel = {alpha_gel:.3f}")
for a in (alpha_gel, 0.80, 0.95):
    print(f"alpha = {a:.3f}: Tg = {tg(a):.1f} C")
print(f"Vitrification at 120 C: alpha = {alpha_vit(120.0):.3f}")

# 2. Adiabatic temperature rise
dH, cp_r, cp_f = 450.0, 1.6, 0.71  # J/g, J/(g.K), J/(g.K)
for wf in (0.0, 0.6):
    wr = 1.0 - wf
    dT = wr * dH / (wr * cp_r + wf * cp_f)
    print(f"w_f = {wf:.1f}: adiabatic rise = {dT:.0f} K")

# 3. Ideal Joule heating of a 3k tow
rho_e = 1.7e-5            # ohm.m (assumed)
rf, n_fil = 3.5e-6, 3000  # fiber radius (m), filaments per tow
rho_f = 1760.0            # kg/m^3
A = n_fil * np.pi * rf ** 2
R_per_m = rho_e / A
L, v, wf, cp, dT_heat = 0.05, 0.010, 0.60, 1.066, 125.0  # m, m/s, -, J/(g.K), K
lin_f = rho_f * A * 1000.0     # fiber g/m
lin_comp = lin_f / wf          # composite g/m
P = lin_comp * v * cp * dT_heat
R = R_per_m * L
I = np.sqrt(P / R)
print(f"Tow resistance = {R_per_m:.0f} ohm/m")
print(f"Ideal heating power = {P:.2f} W")
print(f"Required current = {I:.3f} A, voltage = {I * R:.2f} V")

# 4. Impregnation time: thermoset resin versus thermoplastic melt
C1 = 16.0 / (9.0 * np.pi * np.sqrt(6.0))
Vmax = np.pi / (2.0 * np.sqrt(3.0))
Vf_tow = 0.5
K = C1 * (np.sqrt(Vmax / Vf_tow) - 1.0) ** 2.5 * rf ** 2
h, dP = 100e-6, 1.0e5
for name, eta in (("thermoset resin", 1.0), ("thermoplastic melt", 200.0)):
    t = (1.0 - Vf_tow) * eta * h ** 2 / (2.0 * K * dP)
    print(f"{name}: eta = {eta:g} Pa.s, t_imp = {t:.2f} s")

# 5. Fiber volume fraction and ideal longitudinal modulus
tex, rho_f_g = 200.0, 1.76
A_f = tex / rho_f_g * 1e-3                 # mm^2
w_b, h_l = 1.0, 0.25                       # bead width and height, mm
A_b = h_l * w_b - h_l ** 2 * (1.0 - np.pi / 4.0)
Vf = A_f / A_b
E1 = Vf * 230.0 + (1.0 - Vf) * 3.0
print(f"A_f = {A_f:.4f} mm^2, A_bead = {A_b:.4f} mm^2, Vf = {Vf:.3f}")
print(f"Ideal E1 = {E1:.1f} GPa")
```

**Output**



```
alpha_gel = 0.577
alpha = 0.577: Tg = 70.1 C
alpha = 0.800: Tg = 121.2 C
alpha = 0.950: Tg = 163.9 C
Vitrification at 120 C: alpha = 0.795
w_f = 0.0: adiabatic rise = 281 K
w_f = 0.6: adiabatic rise = 169 K
Tow resistance = 147 ohm/m
Ideal heating power = 0.45 W
Required current = 0.248 A, voltage = 1.82 V
thermoset resin: eta = 1 Pa.s, t_imp = 0.12 s
thermoplastic melt: eta = 200 Pa.s, t_imp = 24.95 s
A_f = 0.1136 mm^2, A_bead = 0.2366 mm^2, Vf = 0.480
Ideal E1 = 112.0 GPa
```

Interpretation:

- Fibers cut the adiabatic exotherm from about 281 K (neat resin) to about 169 K, which shows their thermal-ballast effect.
- The ideal Joule heating power is under 1 W because the calculation ignores convection, conduction into the substrate, and contact resistance, so real systems need substantially more power [Inference].
- A low-viscosity resin wets the tow roughly 200 times faster than a 200 Pa·s melt under the same driving pressure and flow path.
- The 48% fiber fraction and 112 GPa longitudinal modulus are ideal values. Voids, waviness, and incomplete cure reduce them.

### Design and Process Guidelines

- Select resin by required $T_g$, cure mechanism, shelf life, and compatibility with the fiber's sizing, and verify adhesion with microdroplet or single-fiber tests.
- Use thin spread tapes or small tows when light cure is the main mechanism, because carbon blocks light.
- Prefer dual-cure resins when high final $T_g$ and interlayer strength are required, and plan a post-cure schedule that ramps above $T_{g\infty}$.
- Match cure source dose to print speed, and verify cure state of sampled beads with DSC or DMA.
- Control resin metering and compaction to hold target fiber volume fraction and minimize voids.
- Use symmetric layups and staged cure to limit warpage.
- Limit steering radius to the empirically established minimum for the tape, and minimize fiber cuts.
- Add monitoring (temperature, tension, cure sensing) and qualify parts with coupon tests on the same machine and settings.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Tacky or soft surface after cure | Oxygen inhibition, low dose, shadowing | Inert atmosphere or higher dose, add dual cure |
| Dry, hairy fiber at fracture | Insufficient resin or poor wetting | Increase resin flow, spread tow, reduce speed |
| Bead sagging or fiber displacement | Cure too slow after deposition | Increase dose or heating, adjust viscosity |
| Weak layer bonding | Over-cured previous layer, contamination | Lower pre-cure at deposition, use dual cure |
| Bubbles or foaming | Volatiles, overheating | Dry materials, reduce exotherm, avoid volatile chemistry |
| Warpage or cracking | Cure shrinkage, thermal mismatch | Symmetric layup, staged post-cure, tougher resin |
| Front stops in frontal cure | Heat loss to conductive fiber or substrate | Increase exotherm, adjust fiber fraction, preheat |
| Variable fiber fraction | Resin metering drift, tension changes | Recalibrate delivery, control tension |

**Conclusion**

Thermoset continuous carbon fiber systems exploit liquid-resin chemistry to wet dense fiber tows quickly, bond them covalently, and reach high fiber volume fractions and heat resistance. The central challenge is controlling cure in place: gelation must fix the shape while reactive groups remain for interlayer bonding, vitrification must be managed with temperature, exotherm must be balanced against heat loss through the fiber, and the cure source must reach through an opaque carbon tow. Approaches such as UV snap cure, dual cure, Joule or microwave heating of the fiber, and frontal polymerization each address that challenge in different ways. Success depends on matched chemistry and sizing, accurate resin metering, appropriate toolpath planning, and verification of cure state and void content on printed coupons.

**Related Topics**

- Thermoplastic continuous fiber co-extrusion and in-nozzle impregnation
- Cure kinetics modeling and DSC characterization of printing resins
- Dual-cure and photocurable resin design for composite printing
- Frontal polymerization chemistry and thermal management
- Joule, induction, and microwave heating of carbon fiber
- Robotic multi-axis and non-planar toolpath planning for composites
- Void formation and fiber–matrix adhesion in printed composites
- Laminate theory and failure analysis for printed composites
- In-process cure monitoring with embedded sensors
- Post-cure schedules, residual stress, and warpage control
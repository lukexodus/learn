## Surface Tension, Wetting and Capillarity


### Overview

Surface tension, wetting, and capillarity describe the behavior of liquid interfaces and their interaction with solids and gases. In additive manufacturing (AM), these phenomena govern how a melt pool spreads on a substrate or powder bed, whether a molten track stays continuous or breaks into droplets (balling), how liquid infiltrates powder in binder jetting, how resin flows in vat photopolymerization, how a jetted droplet spreads, how an extruded polymer road coalesces with its neighbors, and how particles sinter. They also determine keyhole stability, spatter, surface roughness, and the capillary-driven shape of overhangs and downward-facing surfaces.

This reference covers the thermodynamic definition of surface and interfacial tension, the Young–Laplace equation, contact angle and wetting regimes, contact angle hysteresis, Young–Dupré adhesion, Wenzel and Cassie–Baxter models, capillary rise and capillary pressure in porous media, Washburn infiltration, Marangoni effects, capillary instabilities, sintering by viscous and solid-state mechanisms, droplet impact and spreading, dimensionless numbers, measurement methods, and process-specific implications in metal, polymer, ceramic, and photopolymer AM. Numerical values are typical order-of-magnitude figures that vary with material, temperature, purity, atmosphere, and measurement method.

**Key Points**

- Surface tension $\gamma$ is the reversible work per unit area needed to create new surface (J/m²), equivalent to a force per unit length (N/m). Liquid metals have $\gamma$ on the order of 1 to 2 N/m, roughly 20 to 30 times that of common organic liquids.
- The Young–Laplace equation links the pressure jump across a curved interface to its curvature: $\Delta p = \gamma\,(1/R_1 + 1/R_2)$. This drives droplet formation, pore closure, and capillary flow.
- Wetting is quantified by the contact angle $\theta_c$: values below 90° indicate wetting and above 90° non-wetting. Good wetting of the previous layer and substrate is required for continuous metal tracks, and oxide films commonly degrade it.
- In reactive and oxide-covered metals, the measured contact angle depends on oxygen partial pressure, surface chemistry, and time, so "intrinsic" wetting values are rarely achieved in practice.
- Capillary forces dominate over gravity at scales below the capillary length, $\ell_c = \sqrt{\gamma/(\rho g)}$, which is about 4 to 7 mm for liquid metals; all melt pools in powder bed processes are well within this regime.
- Capillary instability (Plateau–Rayleigh) limits stable track length-to-width ratio and explains balling and humping.
- Capillary-driven viscous flow drives coalescence in polymer powder sintering and, together with surface diffusion and grain-boundary mechanisms, drives solid-state sintering of metals and ceramics.
- Temperature and composition gradients create surface tension gradients that drive Marangoni flow, which is the dominant convective mechanism in many metal melt pools.

### Thermodynamic Foundations

**Surface Free Energy and Surface Tension**

Creating additional interface area $dA$ at constant temperature, pressure, and composition requires reversible work:

$$\delta W = \gamma\,dA, \qquad \gamma = \left(\frac{\partial G}{\partial A}\right)_{T,P,n_i}$$

For a liquid, surface tension and surface free energy per unit area are numerically equal. For solids, the two differ because the surface can be stretched elastically (the Shuttleworth relation), which matters for crystalline surfaces but is usually neglected in simple AM models.

**Molecular Origin**

Molecules at an interface have fewer neighbors than those in the bulk, so they are in a higher-energy state. Liquids minimize interface area to reduce this excess energy. Stronger cohesive bonding (metallic bonds) produces higher surface tension than weaker bonding (van der Waals forces in organic liquids).

**Representative Surface Tension Values**

| Liquid | Approx. $\gamma$ (N/m) | Temperature | Comment |
| --- | --- | --- | --- |
| Water | ~0.072 | 20 °C | Reference liquid |
| Acrylate photopolymer resin | ~0.03–0.04 | ~25 °C | Formulation dependent [Inference] |
| Molten thermoplastics (PA12, PLA, ABS) | ~0.02–0.04 | Above $T_m$ or $T_g$ | Decreases with temperature |
| Molten aluminum (pure) | ~0.85–0.95 | ~700 °C | Strongly affected by oxide film |
| Molten copper | ~1.3 | ~1100 °C | Sensitive to dissolved oxygen |
| Molten iron | ~1.8–1.9 | ~1550 °C | Strongly reduced by oxygen and sulfur |
| Molten nickel | ~1.7–1.8 | ~1500 °C |  |
| Molten titanium | ~1.5 | ~1670 °C | Highly reactive with oxygen |
| Molten 316L stainless steel | ~1.6–1.9 | Near liquidus | Composition dependent |

[Unverified] Liquid-metal surface tension data vary by several percent to tens of percent among sources due to impurities (especially oxygen and sulfur), measurement technique, and atmosphere. Values are indicative.

**Temperature Dependence**

For most pure liquids, $\gamma$ decreases approximately linearly with temperature:

$$\gamma(T) = \gamma_m + \frac{d\gamma}{dT}\,(T - T_m)$$

The Eötvös rule for non-associated liquids gives a related estimate:

$$\gamma\,V_m^{2/3} = k_E\,(T_c - T - 6\ \text{K})$$

where $V_m$ is molar volume, $T_c$ is the critical temperature, and $k_E \approx 2.1\times10^{-7}$ J/(K·mol^{2/3}). [Inference] The rule is approximate and works best for simple non-polar liquids; liquid metals follow it only roughly.

**Composition Dependence and Surface Activity**

Solutes that lower surface tension segregate to the surface. The Gibbs adsorption isotherm relates surface excess $\Gamma_i$ to the composition dependence of $\gamma$:

$$\Gamma_i = -\frac{1}{R_g T}\frac{\partial \gamma}{\partial \ln a_i}$$

Oxygen, sulfur, selenium, and tellurium are strongly surface active in liquid iron, nickel, and copper, reducing $\gamma$ and in some ranges reversing the sign of $d\gamma/dT$ (producing inward Marangoni flow). In AM, oxygen pickup from powder oxide layers and residual chamber atmosphere therefore changes melt pool flow, wetting, and stability.

### Capillary Pressure: The Young–Laplace Equation

**General Form**

The pressure difference across a curved interface with principal radii of curvature $R_1$ and $R_2$ is:

$$\Delta p = p_{in} - p_{out} = \gamma\left(\frac{1}{R_1} + \frac{1}{R_2}\right) = 2\gamma H$$

where $H$ is the mean curvature. For a sphere of radius $R$, $\Delta p = 2\gamma/R$; for a long cylinder of radius $R$, $\Delta p = \gamma/R$; for a soap film with two surfaces, $\Delta p = 4\gamma/R$.

**Consequences**

- **Smaller droplets have higher internal pressure.** A liquid metal droplet of radius 25 µm and $\gamma = 1.8$ N/m has $\Delta p = 2\times1.8/(25\times10^{-6}) = 1.44\times10^{5}$ Pa, about 1.4 atm.
- **Flow toward regions of lower pressure (larger radius).** This drives coalescence of small particles into larger neighbors and the smoothing of surface features.
- **Pores and bubbles.** A gas pore of radius $r_p$ in a liquid experiences a collapsing capillary pressure $2\gamma/r_p$. Trapped gas pressure resists collapse, so the equilibrium pore size depends on gas content.
- **Keyhole collapse.** Surface tension pressure acts to close the vapor depression, opposing recoil pressure. Pore pinch-off follows when a narrow, deep cavity becomes unstable.

**Capillary Length**

$$\ell_c = \sqrt{\frac{\gamma}{\rho\,g}}$$

For liquid steel ($\gamma \approx 1.8$ N/m, $\rho \approx 7000$ kg/m³), $\ell_c \approx 5$ mm. Features below this scale are shaped mainly by capillarity rather than gravity.

**Bond Number**

$$Bo = \frac{\rho g L^2}{\gamma} = \left(\frac{L}{\ell_c}\right)^2$$

For a 100 µm melt pool in steel, $Bo \approx 4\times10^{-4}$, indicating negligible gravity. In WAAM with centimeter-scale pools, $Bo$ approaches order unity and gravity is significant.

### Wetting and Contact Angle

**Young's Equation**

For a liquid drop on an ideal, smooth, chemically homogeneous, rigid solid surface at equilibrium, the force balance along the solid surface at the three-phase contact line gives:

$$\gamma_{sv} = \gamma_{sl} + \gamma_{lv}\cos\theta_c$$



$$\cos\theta_c = \frac{\gamma_{sv} - \gamma_{sl}}{\gamma_{lv}}$$

where $\gamma_{sv}$, $\gamma_{sl}$, and $\gamma_{lv}$ are the solid–vapor, solid–liquid, and liquid–vapor interfacial tensions.

**Wetting Regimes**

| Contact Angle | Regime | Meaning |
| --- | --- | --- |
| $\theta_c = 0$ | Complete (total) wetting | Liquid spreads to a film |
| $0 < \theta_c < 90°$ | Partial wetting, wetting | Liquid spreads partially; capillary rise in pores |
| $90° < \theta_c < 180°$ | Partial wetting, non-wetting | Liquid beads up; capillary depression in pores |
| $\theta_c = 180°$ | Complete non-wetting | Liquid sits on a vapor film (not observed on ordinary solids) |

**Spreading Coefficient**

$$S = \gamma_{sv} - \gamma_{sl} - \gamma_{lv}$$

Complete wetting occurs when $S \ge 0$. For $S < 0$, partial wetting with finite $\theta_c$ results.

**Work of Adhesion and Cohesion (Young–Dupré)**

$$W_a = \gamma_{sv} + \gamma_{lv} - \gamma_{sl} = \gamma_{lv}\left(1 + \cos\theta_c\right)$$



$$W_c = 2\gamma_{lv}$$

Comparing $W_a$ and $W_c$ indicates whether the liquid prefers to adhere to the solid (high $W_a$, small $\theta_c$) or cohere to itself.

**Contact Angle Hysteresis**

Real surfaces show a range of stable contact angles between the **advancing** angle $\theta_A$ (as the contact line advances) and the **receding** angle $\theta_R$ (as it retreats), with $\theta_A > \theta_R$. Hysteresis arises from surface roughness, chemical heterogeneity, adsorbed films, and oxide layers. The contact angle hysteresis $\Delta\theta = \theta_A - \theta_R$ determines whether a droplet pins on a surface and whether a melt track can retract or remain pinned at its edge, which influences track edge shape and balling tendency.

**Line Tension**

At very small scales (nanometers), the three-phase contact line carries a line tension $\tau_l$ that modifies the contact angle. This term is usually negligible at AM scales. [Inference] For drops larger than about a micrometer, line tension effects are far below the uncertainty of macroscopic contact angle measurement.

**Rough Surface Models**

**Wenzel model** (liquid fills roughness grooves, homogeneous wetting):

$$\cos\theta^* = r_W\cos\theta_c, \qquad r_W = \frac{\text{actual area}}{\text{projected area}} \ge 1$$

Roughness amplifies the intrinsic wetting tendency: hydrophilic surfaces ($\theta_c < 90°$) become more wetting, and non-wetting surfaces become more non-wetting.

**Cassie–Baxter model** (liquid rests on a composite of solid and trapped gas):

$$\cos\theta^* = f_s\left(\cos\theta_c + 1\right) - 1$$

where $f_s$ is the solid area fraction in contact with the liquid. This model describes superhydrophobic behavior and is relevant when a liquid bridges over pores or powder voids rather than infiltrating them.

**Implications for Powder Beds**

A powder bed is a rough, porous surface. Whether liquid metal infiltrates the pore network or bridges across it depends on the contact angle, pore size, and pressure balance. Good wetting ($\theta_c < 90°$) gives capillary suction into the powder beneath the pool, pulling in adjacent particles. Poor wetting ($\theta_c > 90°$) repels the powder and produces balling.

### Wetting of Metals: Oxides and Reactive Wetting

**Non-Reactive versus Reactive Wetting**

- **Non-reactive wetting:** The liquid spreads on the solid with no chemical reaction at the interface. The equilibrium contact angle is set by the three interfacial tensions and is reached on timescales controlled by viscous dissipation at the contact line.
- **Reactive wetting:** An interfacial reaction (dissolution, intermetallic formation, or oxide reduction) changes interfacial energy during spreading and often drives complete wetting. Spreading kinetics are controlled by the reaction rate and diffusion, not viscosity.

**Role of Oxide Films**

Native oxide films (Al₂O₃ on aluminum alloys, TiO₂ and Cr₂O₃-rich films on Ti and stainless steels, and oxides on powder surfaces) have much lower surface energies and different wetting behavior than the underlying metal. Key consequences:

- Oxide films on aluminum are refractory (melting point above 2000 °C) and remain solid when the metal melts, so the melt is contained in a skin that restrains spreading and traps oxide fragments in the track.
- Oxygen in the atmosphere or powder surface oxides leads to oxide islands on the melt pool surface, which can be entrained by Marangoni flow and appear as inclusions or as layers on the track surface.
- Oxide films can be disrupted by melt pool flow, vapor recoil, and alloying additions (for example, Mg in aluminum alloys acts as a getter by reducing oxide). [Inference] The effectiveness of such reactive additions in LPBF depends on oxygen concentrations and thermal conditions.
- Higher oxygen levels reduce wetting to underlying solid metal in many systems, increasing balling risk, while very low oxygen levels favor good wetting. [Inference] The relationship is system-specific and non-monotonic in some alloys.

**Contact Angle of Liquid Metals on Metallic Substrates**

Liquid metals on clean solids of the same composition approach $\theta_c \to 0$ because $\gamma_{sl}$ is small and the metal is wetting itself (the solid and liquid are chemically identical). In AM, the previous layer is nearly identical in composition to the melt, so wetting is usually good when the surface is clean. Real surfaces are covered by thin oxide layers, which leads to partial wetting.

### Capillary Flow in Porous Media

**Capillary Pressure in a Cylindrical Pore (Young–Laplace for a Tube)**

For a cylindrical pore of radius $r_{pore}$ with liquid contact angle $\theta_c$:

$$P_c = \frac{2\gamma\cos\theta_c}{r_{pore}}$$

Positive $P_c$ (wetting liquid) draws liquid into the pore; negative $P_c$ (non-wetting liquid) resists infiltration and requires applied pressure.

**Jurin's Law (Capillary Rise)**

The equilibrium height of capillary rise in a vertical tube is:

$$h = \frac{2\gamma\cos\theta_c}{\rho g r_{pore}}$$

**Washburn Equation (Dynamics of Infiltration)**

For a liquid of viscosity $\eta$ penetrating a horizontal capillary of radius $r_{pore}$ under capillary pressure alone (Poiseuille flow):

$$l^2 = \frac{\gamma\,r_{pore}\cos\theta_c}{2\eta}\,t$$

The penetration distance $l$ grows with $\sqrt{t}$. For a porous medium, an effective pore radius and a tortuosity factor $\tau_{tort}$ are introduced:

$$l^2 = \frac{\gamma\,r_{eff}\cos\theta_c}{2\eta\,\tau_{tort}^2}\,t$$

[Inference] The effective radius and tortuosity are fitted parameters, and real powder beds deviate from the ideal Washburn behavior because of pore-size distributions and dynamic contact angle effects.

**Darcy Flow with Capillary Driving Force**

In a saturated or partially saturated porous medium, Darcy's law with a capillary pressure gradient is:

$$\mathbf{u} = -\frac{K_p}{\eta}\left(\nabla p - \rho\mathbf{g}\right)$$

where $K_p$ is permeability, which for a packed bed of spheres is approximated by the Kozeny–Carman equation:

$$K_p = \frac{d_p^2\,\varepsilon_p^3}{180\,(1 - \varepsilon_p)^2}$$

with particle diameter $d_p$ and porosity $\varepsilon_p$. The capillary pressure in a packed bed is often estimated from the Leverett J-function, which relates capillary pressure to saturation and normalizes by $\sqrt{K_p/\varepsilon_p}$.

**AM Applications of Capillary Infiltration**

| Process | Capillary Role |
| --- | --- |
| Binder jetting | Binder droplet spreads and penetrates the powder bed; penetration depth, lateral spreading, and saturation set feature resolution and green strength |
| Metal binder jetting (sintered parts) | Liquid-phase sintering and infiltration of porous parts with lower-melting metal (for example, bronze infiltration of steel skeletons) |
| Melt pool in powder bed | Capillary suction of molten metal into adjacent powder; wetting of powder particles and denudation interplay |
| Ceramic slurry-based AM (stereolithography, direct ink writing) | Capillary forces in drying and debinding; drying stresses from meniscus retreat |
| Resin infiltration of porous printed structures (for example, sand molds, gypsum) | Sealing and strengthening by capillary uptake |
| Vat photopolymerization | Resin recoating, wicking into narrow channels, and peel dynamics |

### Dynamic Wetting and Spreading

**Viscous Spreading and Tanner's Law**

For a small, completely wetting drop spreading on a solid, the drop radius grows as a power law:

$$R(t) \propto t^{1/10}$$

which is Tanner's law (for viscous-dominated spreading of a wetting drop in the small-angle regime). The dynamic contact angle follows the Cox–Voinov relation:

$$\theta_d^3 = \theta_e^3 + 9\,Ca\,\ln\left(\frac{L_{macro}}{L_{micro}}\right), \qquad Ca = \frac{\eta\,U}{\gamma}$$

where $U$ is contact line speed, $\theta_e$ is the equilibrium angle, and $L_{macro}/L_{micro}$ is the ratio of macroscopic to microscopic length scales.

**Inertial Spreading**

At high velocities and low viscosity (liquid metals), early spreading is inertial rather than viscous, with the radius growing approximately as $t^{1/2}$. [Inference] For liquid metals on clean substrates, the transition from inertial to viscous regimes occurs on very short timescales (microseconds) compared with typical melt pool lifetimes, so the equilibrium or quasi-static contact angle is often a reasonable approximation for track shape.

**Molecular Kinetic Theory**

An alternative model views contact line motion as thermally activated jumps of adsorbed molecules with activation energy $E_a$ and jump length $\lambda_{mk}$, yielding:

$$U = 2 \kappa_0 \lambda_{mk} \sinh\left[\frac{\gamma\,\lambda_{mk}^2\,(\cos\theta_e - \cos\theta_d)}{2 k_B T}\right]$$

where $\kappa_0$ is the equilibrium jump frequency. [Inference] This form is used to fit dynamic contact angle data for polymers and oxides where viscous dissipation alone does not capture the observed behavior.

### Marangoni Effects

Surface tension gradients induce tangential stress:

$$\tau_M = \nabla_s \gamma = \frac{\partial\gamma}{\partial T}\nabla_s T + \sum_i\frac{\partial\gamma}{\partial c_i}\nabla_s c_i$$

The flow runs toward regions of higher surface tension. For $d\gamma/dT < 0$, the flow is outward from the hot center of a melt pool; for $d\gamma/dT > 0$ (in the presence of surface-active elements in certain temperature ranges), the flow is inward and downward.

The **Marangoni number** is:

$$Ma = \frac{\left|d\gamma/dT\right|\Delta T\,L}{\eta\,\alpha_d}$$

**Solutal Marangoni and Evaporation**

Selective evaporation of volatile alloying elements (Mg, Zn, Al, Mn, Cr in some conditions) changes surface composition and therefore surface tension. In Ti-6Al-4V and Mg-containing aluminum alloys, evaporative depletion at the hot surface creates compositional gradients that add to thermal Marangoni stresses.

**Marangoni in Polymer and Resin Processes**

- **Vat photopolymerization:** Local conversion changes composition and temperature, which alters surface tension; this can cause flow and surface defects in thin films. [Inference] Magnitudes are small compared with viscous resistance in typical resins.
- **Material jetting and inkjet:** Evaporation of solvent at droplet edges produces a solutal Marangoni flow that can counteract the coffee-ring effect. [Inference] The balance depends on the ink formulation and drying conditions.
- **Direct ink writing:** Solvent evaporation and temperature differences can produce surface-tension-driven flow at the filament surface.

### Capillary Instabilities

**Plateau–Rayleigh Instability**

A long liquid cylinder of radius $r_c$ is unstable to axisymmetric perturbations with wavelength $\lambda_{pert} > 2\pi r_c$, because breaking into droplets lowers surface area. For an inviscid cylinder, the fastest-growing wavelength is:

$$\lambda_{max} \approx 9.02\,r_c$$

For a viscous cylinder the fastest-growing wavelength is larger and depends on the viscosity ratio with the surrounding medium. The growth timescale for an inviscid jet is approximately:

$$\tau_{PR} \approx 2.9\sqrt{\frac{\rho\,r_c^3}{\gamma}}$$

[Inference] For a steel track of radius 50 µm, $\tau_{PR}$ is on the order of tens of microseconds, comparable to melt pool lifetimes in LPBF, which is why capillary instability is an active failure mechanism in laser scanning.

**Application to Laser Tracks**

A molten track lying on a substrate is partially constrained. The stability criterion depends on the contact angle and the length-to-width ratio of the liquid. For a free cylinder, a commonly cited criterion for stability is:

$$\frac{L_{pool}}{w_{pool}} < \pi$$

For a track on a wetting substrate, the critical ratio increases as contact angle decreases, and complete wetting can stabilize tracks. Elongated melt pools at high scan speed approach instability, leading to balling, in which the track collapses into a line of spherical beads.

**Balling Regimes in LPBF**

| Mechanism | Condition | Outcome |
| --- | --- | --- |
| Plateau–Rayleigh breakup | High speed, narrow elongated pool, poor wetting | Regular bead spacing along track |
| Low-energy balling | Insufficient melting of the substrate; liquid does not wet previous layer | Isolated spheres sitting on the surface |
| Oxide-induced balling | Oxide film prevents wetting of the underlying metal | Irregular balls, often with oxide skin |
| Denudation-induced discontinuities | Powder starvation near the track | Partial tracks, lack of fusion |

**Humping**

At high scan speeds and high power, a strong rearward melt flow and a narrow liquid channel produce periodic humps (beads) in the track. The mechanism combines Marangoni flow, recoil pressure, and capillary instability. [Inference] Humping is documented in welding and high-speed DED and LPBF, and it is typically avoided by reducing speed or power or by beam shaping.

**Rayleigh–Taylor and Kelvin–Helmholtz Instabilities**

- **Rayleigh–Taylor:** Occurs when a heavier fluid sits above a lighter one (for example, dense liquid metal overhanging a low-density powder region or vapor). Surface tension stabilizes wavelengths below $\lambda_{RT} = 2\pi\ell_c$, which is large compared with melt pool size. [Inference] The instability is therefore suppressed at LPBF scales but can arise in larger pools.
- **Kelvin–Helmholtz:** Arises at interfaces with relative tangential velocity, such as the vapor jet shearing over the melt surface. It contributes to surface ripples and spatter formation. [Inference] The contribution relative to recoil-pressure-driven instabilities depends on conditions.

### Sintering and Capillary-Driven Coalescence

**Viscous Sintering (Frenkel Model)**

For two equal spheres of radius $r_p$ coalescing by viscous flow, the neck radius $x$ grows according to:

$$\left(\frac{x}{r_p}\right)^2 = \frac{3\gamma}{2\eta\,r_p}\,t$$

valid for small neck ratios. The characteristic sintering time is:

$$t_{sint} \sim \frac{\eta\,r_p}{\gamma}$$

For molten polyamide with $\eta \sim 10^3$ Pa·s, $\gamma \sim 0.03$ N/m, and $r_p = 30$ µm, $t_{sint} \sim 10^3\times30\times10^{-6}/0.03 = 1$ s. This order-of-magnitude estimate illustrates why polymer powder coalescence competes with cooling and crystallization during laser sintering. [Inference] Real values depend strongly on temperature, molecular weight, and crystallization.

**Extensions**

- **Pokluda et al.:** Account for a time-dependent particle radius during coalescence, valid to larger neck ratios.
- **Mazur–Hopper and viscoelastic models:** Include elastic effects that slow coalescence relative to Newtonian predictions.

**Solid-State Sintering**

For metals and ceramics below the melting point, capillary driving forces (the reduction of surface and grain-boundary energy) drive neck growth by several mass transport mechanisms: surface diffusion, lattice diffusion, grain-boundary diffusion, evaporation–condensation, and viscous or plastic flow. The general neck growth law (Kuczynski) is:

$$\left(\frac{x}{r_p}\right)^n = \frac{B(T)}{r_p^m}\,t$$

where $n$ and $m$ depend on the dominant mechanism (for example, $n = 5$ and $m = 4$ for volume diffusion in some analyses, and $n = 6$, $m = 4$ for surface diffusion [Inference]). The driving stress at a sintering neck is the Laplace-type sintering stress:

$$\sigma_s \approx \frac{2\gamma_{sv}}{r_p}\cdot\text{(geometry factor)}$$

Sintering is central to binder jetting, material extrusion of metal or ceramic filaments (bound metal deposition), and post-processing of green parts.

**Liquid-Phase Sintering**

When a liquid phase wets the solid grains ($\theta_c < 60°$ in many analyses), capillary pressure pulls grains together, enabling rearrangement, solution–reprecipitation, and densification. Dihedral angle $\phi_d$ controls liquid penetration along grain boundaries:

$$\gamma_{gb} = 2\gamma_{sl}\cos\left(\frac{\phi_d}{2}\right)$$

Complete grain-boundary wetting occurs when $\phi_d = 0$, which can cause embrittlement or hot cracking in melt-based AM when low-melting films form along boundaries.

### Droplet Impact and Jetting

**Dimensionless Groups**

| Number | Definition | Meaning |
| --- | --- | --- |
| Weber | $We = \dfrac{\rho U^2 D}{\gamma}$ | Inertia vs. surface tension |
| Reynolds | $Re = \dfrac{\rho U D}{\eta}$ | Inertia vs. viscosity |
| Ohnesorge | $Oh = \dfrac{\eta}{\sqrt{\rho\gamma D}} = \dfrac{\sqrt{We}}{Re}$ | Viscous vs. inertial and surface tension |
| Capillary | $Ca = \dfrac{\eta U}{\gamma}$ | Viscous vs. surface tension |
| Z number | $Z = 1/Oh$ | Printability indicator for inkjet |

**Printability Window**

Stable drop-on-demand jetting requires viscous forces that damp satellite formation without preventing ejection. A commonly cited window is approximately $1 < Z < 10$ (some sources cite $2 < Z < 14$). [Inference] Limits are empirical and depend on the print head and waveform.

**Impact and Spreading**

Upon impact of a droplet on a solid, the maximum spreading factor $\beta_{max} = D_{max}/D_0$ is estimated from energy balance. A widely used scaling for viscous-dominated impact is:

$$\beta_{max} \sim Re^{1/5}$$

and for capillary-dominated impact:

$$\beta_{max} \sim We^{1/2}$$

with correlations that interpolate between regimes. After impact, the droplet recoils or freezes depending on contact angle and thermal conditions. In metal droplet deposition (for example, droplet-based metal printing), substrate temperature and oxide films strongly affect wetting, bonding, and final splat shape.

### Polymer Extrusion and Interface Coalescence

**Road-to-Road Coalescence in Material Extrusion**

After deposition, adjacent polymer roads contact and form a neck driven by surface tension, resisted by viscosity, in a process analogous to Frenkel sintering. Neck growth and interfacial contact area are coupled to the temperature history: viscosity rises rapidly as the road cools toward the glass transition or crystallization, freezing the neck. Polymer interdiffusion (reptation) across the interface then determines bond strength in the regions where contact is achieved.

**Bead Shape and Surface Roughness**

The road cross-section after deposition is shaped by the extrusion pressure, nozzle squeeze, surface tension, and gravity. Surface tension rounds the free surface, producing the characteristic "stair-step" profile on layer edges, and the radius of curvature at the road edge influences surface roughness.

**Sagging in Overhangs and Bridging**

Viscous sag under gravity competes with cooling. The balance of gravity, surface tension, and viscosity sets the sag of unsupported filaments:

$$\delta_{sag} \propto \frac{\rho g L_b^4}{E_{eff} d_f^2}\text{ (solid beam)}\ ; \quad \text{viscous: } \frac{d\delta}{dt} \propto \frac{\rho g L_b^4}{\eta\, d_f^2}$$

[Inference] The proportionalities indicate that sag increases strongly with bridge length $L_b$ and decreases with filament diameter and viscosity; the constants depend on boundary conditions.

### Vat Photopolymerization and Resin Capillarity

- **Meniscus and recoating:** In top-down systems, resin spreading after a layer is recoated is governed by viscosity and surface tension; wetting of the previously cured layer influences layer uniformity and trapped bubbles.
- **Wicking into small features:** Resin flow into narrow channels and lattice struts is driven by capillary pressure, with Washburn-type kinetics and resistance by viscosity.
- **Peel and suction:** In bottom-up systems, the meniscus around a cured layer and the flow of resin into the gap beneath a rising part influence peel forces. [Inference] The contribution of capillary forces to total peel force is often secondary to viscous and adhesive forces but becomes significant for small gaps.
- **Drainage of uncured resin:** After printing, capillary retention of resin in small channels and lattices complicates cleaning; low-surface-tension solvents (for example, isopropanol or other wash solvents) wet and flow more readily than water.
- **Ceramic and metal-loaded slurries:** Capillary forces during drying and debinding can cause cracking or distortion when menisci recede within pore networks.

### Measurement and Characterization

| Technique | Measures | Notes |
| --- | --- | --- |
| Sessile drop goniometry | Static, advancing, and receding contact angle | Common for polymers, resins, and solids at or near room temperature |
| Sessile drop at high temperature (for example, in a furnace with controlled atmosphere) | Contact angle and $\gamma$ of liquid metals | Sensitive to oxygen partial pressure and substrate oxide |
| Pendant drop | Surface tension from drop shape (Young–Laplace fit) | Used for liquids; adapted to high temperature with special cells |
| Maximum bubble pressure | Dynamic surface tension | Useful for surfactant solutions and some melts |
| Du Noüy ring and Wilhelmy plate | Surface tension by force measurement | Used for liquids near room temperature and some polymer melts |
| Electromagnetic levitation and oscillating drop | Surface tension of molten metals (from oscillation frequency) | Containerless; avoids crucible contamination |
| Tensiometry with powder (Washburn method) | Effective contact angle of powders with test liquids | Measures liquid uptake rate into a packed powder column |
| Owens–Wendt / Wu methods | Surface free energy of solids from contact angles of multiple liquids | Splits into dispersive and polar components |
| Atomic force microscopy | Adhesion and capillary forces at nanoscale | Research use |
| Synchrotron X-ray imaging | Melt pool and keyhole shape under laser | Indirect evidence of wetting and capillary behavior |
| Cross-sectional metallography | Track shape and contact angle of solidified tracks | Post-mortem; includes solidification effects |

**Rayleigh Oscillation Method for Surface Tension**

For a levitated droplet of mass $m_d$, the surface tension is obtained from the oscillation frequency $\omega_R$:

$$\gamma = \frac{3\,m_d\,\omega_R^2}{8\pi}$$

with corrections for gravity, rotation, and translation (for example, the Cummings–Blackburn correction). [Inference] This method is widely used for liquid metals because it avoids container contamination.

**Surface Free Energy of Solids**

The Owens–Wendt approach uses:

$$\gamma_{lv}\left(1 + \cos\theta_c\right) = 2\left(\sqrt{\gamma_{sv}^{d}\gamma_{lv}^{d}} + \sqrt{\gamma_{sv}^{p}\gamma_{lv}^{p}}\right)$$

where superscripts $d$ and $p$ denote dispersive and polar components. Contact angles measured with at least two liquids of known components give $\gamma_{sv}^d$ and $\gamma_{sv}^p$.

### Modeling and Simulation

| Approach | Captures | Notes |
| --- | --- | --- |
| Continuum surface force (CSF) in VOF or level-set CFD | Surface tension as a volumetric force concentrated near the interface | Standard for melt pool and droplet simulation; spurious currents can arise at small scales |
| Continuum surface stress and sharp interface methods | Improved accuracy for surface tension and Marangoni stress | More complex implementations |
| Contact angle boundary condition | Static or dynamic contact angle at the wall | Dynamic models (Cox–Voinov, molecular kinetic) improve realism |
| Lattice Boltzmann (Shan–Chen, free-energy) | Wetting and multiphase flow in complex geometries | Parameter calibration needed |
| Smoothed-particle hydrodynamics | Large interface deformation, spatter | Surface tension and wetting treatment vary in accuracy |
| Phase-field (Cahn–Hilliard, Allen–Cahn) | Interface evolution, wetting, sintering | Computationally demanding; interface width affects results |
| Molecular dynamics | Surface tension, line tension, contact line dynamics | Nanometer scale |
| Pore-network and Darcy models | Infiltration and imbibition in powder beds | Require pore-size distribution and saturation functions |
| Sintering models (kinetic Monte Carlo, phase field, finite element) | Neck growth and densification | Material-parameter intensive |

**Numerical Practices**

- Resolve the interface with at least several grid cells and ensure the capillary time-step constraint is satisfied:

$$\Delta t \le \sqrt{\frac{\rho\,(\Delta x)^3}{2\pi\gamma}}$$

- Curvature-estimation errors produce parasitic (spurious) currents whose magnitude scales with $\gamma/\eta$; height-function curvature estimation and balanced-force discretization reduce them.
- Apply dynamic contact angle models when contact line speed is large (high $Ca$), and static values when speeds are small.

**Example**

A minimal Python script that evaluates capillary pressure, capillary length, Bond number, Washburn infiltration depth, Plateau–Rayleigh timescale, and Frenkel coalescence time for illustrative properties. All values are illustrative and approximate.

```python
import numpy as np

# ---------- Liquid metal (316L-like) ----------
gamma_m = 1.8        # N/m
rho_m   = 7000.0     # kg/m^3
g       = 9.81

l_c = np.sqrt(gamma_m / (rho_m * g))
print(f"Capillary length (steel): {l_c*1e3:.2f} mm")

# Laplace pressure for a particle/droplet
for r in [10e-6, 25e-6, 50e-6]:
    dp = 2 * gamma_m / r
    print(f"r = {r*1e6:4.0f} um  Laplace pressure = {dp/1e5:6.2f} bar")

# Bond number for a melt pool
L = 100e-6
Bo = rho_m * g * L**2 / gamma_m
print(f"Bond number (100 um pool): {Bo:.2e}")

# Plateau-Rayleigh timescale for a track of radius rc
rc = 50e-6
tau_PR = 2.9 * np.sqrt(rho_m * rc**3 / gamma_m)
lam_max = 9.02 * rc
print(f"PR timescale = {tau_PR*1e6:.1f} us, most unstable wavelength = {lam_max*1e6:.0f} um")

# ---------- Washburn infiltration (binder into powder) ----------
gamma_b = 0.035      # N/m (binder)
eta_b   = 5e-3       # Pa.s
theta   = np.deg2rad(40.0)
r_eff   = 10e-6      # m, effective pore radius
tort    = 1.5
for t in [0.01, 0.1, 1.0]:
    l = np.sqrt(gamma_b * r_eff * np.cos(theta) * t / (2 * eta_b * tort**2))
    print(f"Washburn depth at t = {t:5.2f} s: {l*1e6:7.1f} um")

# ---------- Frenkel coalescence time for polymer powder ----------
gamma_p = 0.03       # N/m
eta_p   = 1.0e3      # Pa.s
r_p     = 30e-6
t_sint  = eta_p * r_p / gamma_p
print(f"Frenkel characteristic time = {t_sint:.2f} s")
for t in [0.1, 0.5, 1.0]:
    ratio = np.sqrt(3 * gamma_p * t / (2 * eta_p * r_p))
    print(f"t = {t:4.1f} s  neck ratio x/r = {min(ratio, 1.0):.2f}")
```

**Output**

```text
Capillary length (steel): <value> mm
r =   10 um  Laplace pressure = <value> bar
r =   25 um  Laplace pressure = <value> bar
r =   50 um  Laplace pressure = <value> bar
Bond number (100 um pool): <value>
PR timescale = <value> us, most unstable wavelength = <value> um
Washburn depth at t =  0.01 s: <value> um
Washburn depth at t =  0.10 s: <value> um
Washburn depth at t =  1.00 s: <value> um
Frenkel characteristic time = <value> s
t =  0.1 s  neck ratio x/r = <value>
t =  0.5 s  neck ratio x/r = <value>
t =  1.0 s  neck ratio x/r = <value>
```

The printed values follow from the inputs. The Frenkel expression is valid only for small neck ratios, and the script caps the ratio at 1.0 to avoid non-physical values. The Washburn depth is an idealization that assumes a constant effective pore radius and a constant contact angle.

### Diagram: Contact Angle and Wetting Regimes

The following raw SVG illustrates sessile drops at different contact angles with the Young force balance.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" role="img" aria-label="Contact angle regimes and Young force balance">
<title>Contact Angle and Wetting Regimes (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111">Contact Angle and Wetting Regimes (svg_diagram)</text>
<rect x="20" y="230" width="230" height="30" fill="#9ca3af" stroke="#374151" />
<path d="M 50 230 Q 135 205 220 230 Z" fill="#93c5fd" stroke="#1d4ed8" stroke-width="2" />
<text x="135" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Wetting: θ &lt; 90°</text>
<text x="135" y="306" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Good track continuity</text>
<rect x="275" y="230" width="230" height="30" fill="#9ca3af" stroke="#374151" />
<path d="M 340 230 Q 390 155 440 230 Z" fill="#93c5fd" stroke="#1d4ed8" stroke-width="2" />
<text x="390" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Neutral: θ ≈ 90°</text>
<text x="390" y="306" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Marginal wetting</text>
<rect x="530" y="230" width="230" height="30" fill="#9ca3af" stroke="#374151" />
<circle cx="645" cy="192" r="40" fill="#93c5fd" stroke="#1d4ed8" stroke-width="2" />
<text x="645" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Non-wetting: θ &gt; 90°</text>
<text x="645" y="306" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Balling tendency</text>
<line x1="275" y1="120" x2="215" y2="120" stroke="#b91c1c" stroke-width="2" marker-end="url(#wa)" />
<text x="85" y="100" font-family="sans-serif" font-size="11" fill="#111">Young: γsv = γsl + γlv cos θ</text>
<text x="85" y="116" font-family="sans-serif" font-size="11" fill="#111">cos θ = (γsv − γsl) / γlv</text>

<text x="390" y="345" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Laplace pressure: Δp = γ (1/R1 + 1/R2) | Capillary length: ℓc = √(γ / ρg)</text>

<text x="390" y="385" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555">Schematic only; not to scale</text>

</svg>

### Capillarity–Process Workflow

```mermaid
flowchart TD
    A[Material: composition, oxygen, oxide films, surface chemistry] --> B[Interfacial tensions: gamma_lv, gamma_sl, gamma_sv]
    T[Temperature field and composition gradients] --> B
    B --> C[Contact angle theta_c via Young equation]
    B --> D[Surface tension gradient: Marangoni stress]
    C --> E{Wetting?}
    E -- theta below 90 --> F[Continuous tracks, powder capillary uptake]
    E -- theta above 90 --> G[Balling, poor adhesion]
    B --> H[Laplace pressure: curvature driven flow]
    H --> I[Pore closure, particle coalescence, sintering]
    H --> J[Keyhole collapse and pore pinch-off]
    D --> K[Melt pool circulation and shape]
    F --> L{Length-to-width ratio}
    L -- Below critical --> M[Stable track]
    L -- Above critical --> N[Plateau-Rayleigh breakup, humping]
    G --> O[Defects: lack of fusion, rough surface]
    N --> O
    J --> O
    K --> M
```

### Defects and Failure Modes Related to Surface Tension and Wetting

| Symptom | Capillary or Wetting Cause | Mitigation |
| --- | --- | --- |
| Balling in LPBF | Plateau–Rayleigh instability, poor wetting from oxide films or high oxygen | Reduce scan speed, control oxygen, raise energy density to ensure substrate remelting, optimize powder cleanliness |
| Discontinuous or irregular tracks | Non-wetting contact angle, oxide islands, denudation | Improve atmosphere control, adjust layer thickness and hatch spacing, use remelting |
| Humping at high speed | Strong rearward flow and capillary instability of narrow liquid channel | Lower speed or power, beam shaping, parameter tuning |
| Keyhole porosity | Surface-tension-driven collapse of deep vapor cavity | Reduce power density, modulate power, use beam shaping |
| Rough top surface and edge attachment | Partially melted particles wetted onto track edges, Marangoni redistribution | Contour scans, remelting, optimized particle size distribution |
| Lack of fusion between tracks or layers | Poor wetting of previous layer or oxide film barrier | Increase energy input, remove oxide with inert atmosphere and appropriate parameters |
| Oxide inclusions | Oxide films entrained by Marangoni flow | Lower oxygen, use getter-active alloying where appropriate, control powder storage |
| Binder bleeding and loss of resolution (binder jetting) | Excess capillary spreading of binder in powder | Adjust binder viscosity and surface tension, powder wettability, droplet volume |
| Weak inter-road bonds (extrusion) | Inadequate neck growth before viscosity freeze | Raise temperature, slow cooling, optimize speed |
| Satellite droplets or failed jetting | $Z$ number outside printable window | Adjust fluid viscosity, surface tension, waveform |
| Coffee-ring deposits (inks, slurries) | Evaporation-driven outward flow at droplet edge | Add co-solvents to induce Marangoni flow, modify evaporation |
| Cracking during drying/debinding | Capillary stress from meniscus recession in pores | Controlled drying, lower surface tension solvents, staged debinding |
| Dross on downward-facing surfaces | Gravity and capillary suction of melt into powder below | Reduce downskin energy, add supports |

### Design and Process Considerations

1. **Control oxygen and surface chemistry.** Low and stable oxygen levels in the chamber, dry and oxide-minimized powder, and clean substrates promote wetting and reduce balling and inclusions.
2. **Maintain a melt pool geometry that is stable against capillary breakup.** Keep the pool length-to-width ratio moderate by selecting power and speed combinations inside the stable processing window.
3. **Ensure substrate remelting.** Sufficient penetration into the previous layer produces a wettable clean surface and robust bonding.
4. **Characterize powder feedstock.** Powder oxide content, particle size distribution, and surface contaminants alter effective contact angle and infiltration behavior.
5. **Manage liquid properties in jetting and binder processes.** Tune viscosity, surface tension, and solvent content to satisfy printability windows and control spreading and penetration.
6. **Control thermal histories in polymer processes.** The time available for capillary-driven coalescence is bounded by cooling and crystallization, so bed temperature and scan or deposition speed set neck growth.
7. **Exploit capillarity deliberately.** Infiltration, liquid-phase sintering, capillary wicking of resin, and Marangoni flow tailoring are process tools, not only nuisances.
8. **Account for scale.** Below the capillary length, gravity is secondary; at large pool scales in WAAM and large-format extrusion, gravity and capillarity must be considered together.
9. **Validate with measurement.** Use sessile drop tests, powder tensiometry, track cross-sections, and in-situ imaging to calibrate contact angle and surface tension inputs to simulations.

### Worked Example: Stability of a Laser Track and Capillary Pressure in a Pore

**Part A: Plateau–Rayleigh screening for a track**

A LPBF track in 316L has width $w = 120$ µm and a melt pool length $L_{pool} = 500$ µm. Treating the pool as a cylinder with a diameter equal to the width gives $L_{pool}/w = 500/120 \approx 4.2$. Since this exceeds $\pi \approx 3.14$, a free-cylinder criterion would predict instability. However, the track is embedded in the substrate and partially constrained (effective contact angle well below 180°), so the free-cylinder limit is conservative. [Inference] In practice, stability depends on wetting, and the same ratio on a well-wetted, remelted substrate may remain stable, whereas on an oxide-covered surface with poor wetting it can produce balling. The ratio therefore acts as a screening indicator that flags risk at high scan speed, where pool length increases.

**Part B: Laplace pressure in a spherical gas pore**

A spherical gas pore of radius $r_p = 10$ µm in molten steel with $\gamma = 1.8$ N/m experiences a capillary pressure:

$$\Delta p = \frac{2\gamma}{r_p} = \frac{2\times1.8}{10\times10^{-6}} = 3.6\times10^{5}\ \text{Pa} = 3.6\ \text{bar}$$

For the pore to be in equilibrium, the gas pressure inside must exceed the liquid pressure by this amount. A pore of radius 1 µm requires a gas pressure excess of 36 bar, so small pores are strongly driven to collapse or dissolve unless they contain substantial trapped gas or are frozen in place by solidification. [Inference] This explains why small gas pores formed at low pressures tend to shrink during the pool lifetime if gas solubility allows, while large keyhole pores persist because they contain vapor and gas at higher pressure and are trapped by rapid solidification.

**Part C: Capillary length at different scales**

For steel, $\ell_c = \sqrt{1.8/(7000\times9.81)} \approx 5.1$ mm. A 100 µm pool has $L/\ell_c \approx 0.02$, and $Bo = (L/\ell_c)^2 \approx 4\times10^{-4}$, so capillary forces dominate by more than three orders of magnitude over gravity. For a 10 mm WAAM pool, $Bo \approx 4$, so gravity dominates and the pool sags and flattens.

### Practical Workflow for Wetting and Surface Tension Characterization

1. Define the material system (powder lot, substrate, atmosphere, oxygen level) and record surface preparation.
2. Measure room-temperature contact angles of test liquids on printed and polished surfaces to derive surface free energy components for polymer, resin, and binder systems.
3. For metals, use sessile-drop or levitation methods with controlled atmosphere and oxygen monitoring to obtain $\gamma$ and $\theta_c$ at relevant temperatures where feasible.
4. Perform powder Washburn tests to obtain effective contact angles of powder–liquid pairs for binder jetting and infiltration.
5. Print single-track and multi-track coupons across a power–speed map, and examine cross-sections and top surfaces for balling, humping, and contact angle of solidified tracks.
6. Use in-situ imaging (high-speed camera or synchrotron X-ray where available) to correlate track stability with wetting and pool geometry.
7. Calibrate model inputs (surface tension, its temperature coefficient, contact angle, oxygen-dependent parameters) and validate simulations against measured track geometry.
8. Establish control limits for oxygen, powder oxide content, and recoating quality, and monitor them as part of quality control.

**Conclusion**

Surface tension, wetting, and capillarity control the shape, stability, and continuity of liquid regions in nearly every AM process. Surface tension sets the Laplace pressure that smooths surfaces, closes pores, and drives coalescence. The contact angle, set by the balance of interfacial tensions and strongly modified by oxides and adsorbed species, determines whether liquid metal spreads into a continuous track, infiltrates powder, or balls up. Temperature- and composition-dependent surface tension produces Marangoni flow, which reshapes melt pools, while capillary instabilities limit stable track geometry and explain balling and humping. In polymer, ceramic, and binder-based processes, capillary-driven viscous flow, infiltration, and sintering govern coalescence, resolution, and densification. Quantitative values vary with alloy, purity, atmosphere, and measurement method, so surface tension and contact angle data should be validated for each material system and process condition.

**Related Topics**

- Melt Pool Physics and Marangoni Convection
- Laser Matter Interaction and Absorptivity
- Polymer Melt Flow and Rheology
- Solidification and Crystallization Kinetics
- Sintering Mechanisms and Densification Kinetics
- Binder Jetting Process Physics and Binder–Powder Interaction
- Keyhole Dynamics and Porosity Formation
- Powder Spreading, Denudation, and Spatter
- Inkjet Fluid Dynamics and Printability Windows
- Atmosphere Control and Oxygen Management in Metal AM
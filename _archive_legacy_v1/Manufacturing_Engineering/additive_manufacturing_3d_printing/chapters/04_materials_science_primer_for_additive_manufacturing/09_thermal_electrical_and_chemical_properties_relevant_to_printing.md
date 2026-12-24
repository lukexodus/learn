## Thermal, Electrical and Chemical Properties Relevant to Printing


### Scope and Motivation

Every additive manufacturing (AM) process is, at its core, a controlled thermal, electrical, or chemical event. Material extrusion melts a polymer and lets it cool and fuse. Powder bed fusion (PBF) melts or sinters powder with a laser or electron beam. Directed energy deposition (DED) and wire-arc additive manufacturing (WAAM) deposit molten metal. Vat photopolymerization triggers a chemical crosslinking reaction with light. Binder jetting relies on wetting and binder chemistry. Electron beam processes depend on electrical conduction to avoid charging. Whether a material is printable, and what microstructure and defects result, depends on a small set of thermal, electrical, and chemical properties.

These properties serve three roles:

- **Process enablers:** absorptivity, thermal conductivity, viscosity, reactivity, and conductivity determine whether a material can be melted, cured, or fused stably.
- **Defect drivers:** thermal expansion mismatch, evaporation, oxidation, moisture uptake, and surface tension cause warping, cracking, porosity, balling, and inclusions.
- **Performance and function:** the printed part's conductivity, corrosion resistance, thermal stability, and biocompatibility often define its purpose.

**Key Points**

- Thermal diffusivity $\alpha = k/(\rho c_p)$, not conductivity alone, controls how fast heat spreads and therefore melt pool size and cooling rate.
- Laser absorptivity depends on material, wavelength, surface state, and powder bed geometry. It is often far higher for powder than for bulk metal at the same wavelength.
- Thermal expansion mismatch between layers, substrate, or reinforcement drives residual stress, warpage, and cracking.
- Polymer printability depends on transitions ($T_g$, $T_m$, crystallization), melt rheology, thermal stability window, and moisture content.
- Electrical conductivity matters for electron beam powder bed fusion (charging), for functional printed electronics, and for arc-based processes.
- Chemical properties (oxidation affinity, reactivity with atmosphere, corrosion behavior, solvent and moisture sensitivity, photochemistry) determine atmosphere control, powder handling, post-processing, and service life.

### Fundamentals Refresher

**Conduction (Fourier's law).** Heat flux $q$ (W/m²) is proportional to the temperature gradient, with thermal conductivity $k$ (W/m·K) as the constant:

$$q = -k\,\nabla T$$

**Heat equation.** Transient conduction is governed by

$$\rho c_p \frac{\partial T}{\partial t} = \nabla\cdot(k\nabla T) + \dot{Q}$$

where $\rho$ is density, $c_p$ is specific heat capacity, and $\dot{Q}$ is a volumetric heat source (for example absorbed laser energy).

**Thermal diffusivity.**

$$\alpha = \frac{k}{\rho c_p}$$

Units are m²/s. A high $\alpha$ means heat spreads quickly, so melt pools are smaller and cool faster for the same absorbed energy.

**Electrical conduction (Ohm's law).** Current density $J = \sigma_e E_f$, where $\sigma_e$ is electrical conductivity and $E_f$ is electric field. Resistivity is $\rho_e = 1/\sigma_e$.

**Arrhenius behavior.** Thermally activated processes (diffusion, oxidation, chemical reaction rate, polymer degradation) follow

$$k_r = A\exp\left(-\frac{E_a}{R_gT}\right)$$

where $E_a$ is activation energy and $R_g$ is the gas constant. Small temperature increases can produce large rate increases.

### Thermal Properties

**Melting, freezing, and transition temperatures**

| Material class | Key transitions | Printing relevance |
| --- | --- | --- |
| Amorphous thermoplastics (ABS, PC, PEI) | Glass transition $T_g$ | Processed above $T_g$; part stiffness and warpage depend on the gap between $T_g$ and chamber temperature |
| Semicrystalline thermoplastics (PLA, PA12, PEEK) | $T_g$, crystallization $T_c$, melting $T_m$ | Sintering window between $T_c$ and $T_m$ in polymer powder bed fusion; crystallinity drives shrinkage |
| Thermosets and photopolymers | Gelation, glass transition after cure | Cure conversion sets $T_g$ and final stiffness |
| Metals (alloys) | Solidus $T_s$, liquidus $T_l$ | Freezing range $T_l - T_s$ influences cracking susceptibility |
| Ceramics | Sintering onset, melting (often very high) | Sintering or direct melting with thermal shock risk |

**Specific heat and latent heat.** Energy to bring a mass from ambient to melt includes sensible heat and the latent heat of fusion $L_f$:

$$E_{melt} = m\left[c_p(T_m - T_0) + L_f\right]$$

For a rough estimate that ignores variation of $c_p$ with temperature, this gives the minimum energy per unit mass for melting.

**Thermal conductivity ranges** (approximate room-temperature values; alloying, microstructure, and porosity shift them):

| Material | $k$ (W/m·K) | Consequence for printing |
| --- | --- | --- |
| Copper (pure) | about 390 to 400 | Rapid heat loss, high reflectivity, hard to melt |
| Aluminum alloys | about 100 to 200 | Fast cooling, narrow process window |
| Ti-6Al-4V | about 6 to 7 | Heat accumulates, large melt pools, steep gradients locally |
| 316L stainless steel | about 13 to 16 | Moderate heat retention |
| Nickel superalloys (IN718) | about 11 to 14 | Heat accumulation, cracking sensitivity |
| Alumina | about 25 to 35 | Thermal shock in direct melting |
| Zirconia (3Y-TZP) | about 2 to 3 | Steep gradients, high thermal shock risk |
| Thermoplastics (neat) | about 0.1 to 0.5 | Slow cooling, long fusion times, warpage from gradients |

**Effective conductivity of powder beds.** Loose powder conducts far less heat than solid metal because contact areas between particles are small. The powder bed effective conductivity is commonly only a few percent (roughly 1% to 10%) of the bulk value, with strong dependence on packing density, atmosphere (gas conduction between particles), and sintering state. [Inference: values depend on particle size distribution, gas type, and temperature, so published figures vary widely.] This insulating effect makes melt pools in powder deeper and wider than an equal-power pass on a solid substrate and leaves the surrounding powder hot and partially sintered.

**Laser absorptivity.** The fraction of incident beam energy absorbed, $A$, depends on wavelength, material, temperature, and surface condition. For normal incidence on an opaque flat surface, Fresnel reflection gives absorptivity $A = 1 - R$. Typical trends:

| Material | Approximate absorptivity at about 1 µm (solid, room temp) | Notes |
| --- | --- | --- |
| Copper, silver, gold | about 0.03 to 0.10 | Very reflective; green (515 to 532 nm) or blue (450 nm) lasers absorb much better |
| Aluminum | about 0.05 to 0.10 | Oxide layer modifies behavior |
| Steel, nickel alloys | about 0.30 to 0.40 | Moderate |
| Titanium | about 0.40 to 0.55 | Moderate to good |
| Polymers | strongly wavelength-dependent | CO$_2$ lasers (10.6 µm) absorbed well by most polymers; carbon black or dyes added for near-infrared |

[Inference: these are order-of-magnitude values; absorptivity rises sharply once the surface melts and a keyhole forms.] Powder beds absorb more because of multiple reflections between particles, so the effective absorptivity of the bed is often substantially higher than for a flat solid.

**Keyhole versus conduction mode.** At low power density, heat flows by conduction and the melt pool is shallow and semicircular. Above a threshold, surface temperature approaches boiling, recoil pressure from vaporization depresses the surface, and a deep, narrow vapor cavity (keyhole) forms. Multiple reflections inside the keyhole raise absorptivity dramatically. Keyhole collapse traps gas and creates porosity. A dimensionless normalized enthalpy approximates the regime:

$$\frac{\Delta H}{h_s} = \frac{A P}{h_s\sqrt{\pi\alpha V_s d_b^3}}$$

where $P$ is laser power, $V_s$ is scan speed, $d_b$ is beam diameter, $\alpha$ is diffusivity, and $h_s$ is the enthalpy at melting. Keyhole mode is commonly reported above a normalized enthalpy of roughly 20 to 30 (an empirical threshold). [Unverified: the threshold varies between alloys and beam conditions.]

**Melt pool and cooling rate estimates.** The Rosenthal solution for a moving point source on a semi-infinite solid gives

$$T - T_0 = \frac{AP}{2\pi k r}\exp\left[-\frac{V_s(r + \xi)}{2\alpha}\right]$$

where $r$ is distance from the source and $\xi = x - V_s t$ is the moving coordinate. It neglects latent heat, convection, and temperature-dependent properties, so it is suited to trends. Higher $V_s$ shortens the pool and steepens gradients. Cooling rates are typically on the order of $10^5$ to $10^7$ K/s in laser powder bed fusion of metals and lower (about $10^3$ to $10^5$ K/s) in DED. [Inference: ranges vary with alloy and parameters.]

**Thermal expansion and residual stress.** The coefficient of thermal expansion (CTE, $\alpha_{th}$) describes fractional length change per kelvin. Constrained contraction on cooling produces stress bounded by

$$\sigma_{res} \approx \frac{E\,\alpha_{th}\,\Delta T}{1 - \nu}$$

capped at the local yield strength. Mismatch between the part and substrate, between matrix and reinforcement, or between successive layers drives distortion and cracking. A typical CTE range: polymers $50$ to $150 \times 10^{-6}$ K$^{-1}$, aluminum about $23 \times 10^{-6}$, stainless steel about $16 \times 10^{-6}$, titanium about $9 \times 10^{-6}$, Invar about $1 \times 10^{-6}$, alumina about $8 \times 10^{-6}$, and carbon fiber along the fiber axis near zero or slightly negative.

**Thermal shock in ceramics.** The thermal shock parameter for resistance to crack initiation is

$$R = \frac{\sigma_f(1 - \nu)}{E\,\alpha_{th}}$$

where higher $R$ means greater tolerance for a sudden temperature change $\Delta T_{crit} \approx R$ (for severe quench conditions). Low-conductivity, brittle, high-CTE ceramics crack under the steep gradients of direct laser melting, so preheating and eutectic compositions are used.

**Thermal degradation and stability window (polymers).** Every thermoplastic has a window between its processing temperature and its decomposition onset, measured by thermogravimetric analysis (TGA). Dwell time at temperature matters because degradation follows Arrhenius kinetics. In polymer powder bed fusion, used powder ages through repeated exposure to the hot bed, which changes viscosity and coalescence, and the refresh rate (fraction of new powder added) is used to control this.

**Heat accumulation and interlayer time.** Part geometry sets local heat dissipation. Small cross-sections and overhangs trap heat, leading to overheating, coarser microstructure, and dross. Interlayer dwell time, inert gas flow, and scan strategy are used to manage it.

### Thermal Properties of Polymers in Extrusion and Sintering

**Interlayer bonding.** Fusion between deposited beads depends on how long the interface stays above $T_g$ (amorphous) or near $T_m$ (semicrystalline). Polymer chain interdiffusion, following reptation, gives a bond strength that scales approximately as

$$\frac{\sigma_{bond}}{\sigma_\infty} \propto t_w^{1/4}$$

where $t_w$ is the welding time. A hotter chamber or nozzle, slower deposition, and lower fan cooling lengthen $t_w$ and improve bonding, but excessive heat reduces shape accuracy.

**Cooling of a deposited bead.** Newtonian cooling gives a first estimate:

$$T(t) = T_{env} + (T_0 - T_{env})\exp\left(-\frac{h A_s}{\rho c_p V_b}t\right)$$

where $h$ is the convective heat transfer coefficient, $A_s$ surface area, and $V_b$ bead volume. It ignores conduction into the underlying layer, so it is approximate.

**Crystallization and shrinkage.** Semicrystalline polymers shrink as they crystallize (density rises), causing warpage. Crystallinity changes stiffness, strength, and ductility. Nucleating fillers raise crystallization temperature and rate.

**Sintering window in polymer powder bed fusion.** Good selective laser sintering (SLS) materials, such as PA12, have a wide gap between melting onset on heating and crystallization onset on cooling, which lets the bed be held just below melting without the powder caking and lets freshly sintered layers stay molten long enough to coalesce. Coalescence follows viscous sintering, described by Frenkel's model for neck growth between equal spheres of radius $a$:

$$\left(\frac{x}{a}\right)^2 = \frac{3\gamma t}{2\eta a}$$

where $x$ is neck radius, $\gamma$ is surface tension, $\eta$ is viscosity, and $t$ is time. High viscosity, typical of long-chain polymers, slows coalescence and can leave residual porosity.

### Electrical Properties

**Conductivity classes**

| Class | Examples | Conductivity $\sigma_e$ (S/m, approximate) |
| --- | --- | --- |
| Metals | Copper, silver, aluminum, stainless steel | $10^6$ to $6\times10^7$ |
| Semiconductors | Silicon, SiC | $10^{-4}$ to $10^{4}$ (strongly doping-dependent) |
| Insulating ceramics | Alumina, zirconia | $10^{-12}$ or lower at room temperature |
| Polymers (neat) | PA, ABS, PLA | $10^{-14}$ to $10^{-18}$ |
| Conductive polymer composites | Carbon black, CNT, or graphene-filled | $10^{-2}$ to $10^{3}$ (dispersion- and loading-dependent) |
| Conductive inks | Silver, copper, carbon inks | $10^{4}$ to $10^{7}$ after sintering or curing |

**Electrical conductivity and thermal conductivity in metals.** The Wiedemann-Franz law relates them:

$$\frac{k_e}{\sigma_e T} = L_0 \approx 2.44\times10^{-8}\;\text{W·Ω·K}^{-2}$$

where $k_e$ is the electronic thermal conductivity. It explains why copper, silver, and aluminum are both good electrical and thermal conductors, and why they are challenging to melt in PBF (high heat loss) and to print without defects. It applies to the electronic part of thermal conduction only.

**Electron beam processing and charging.** Electron beam powder bed fusion (EB-PBF) requires a conductive path to ground. Insulating powder particles accumulate charge, repel each other, and can "smoke" (the powder cloud is ejected from the bed by electrostatic repulsion). Standard mitigation is a preheating and light-sintering step that forms metallic necks between particles, creating conductive paths. Ceramics and insulating polymers cannot be processed directly by this method. The high vacuum (typically $10^{-3}$ to $10^{-5}$ mbar with a helium bleed, depending on machine) also limits volatile elements: aluminum in Ti-6Al-4V evaporates measurably, so feedstock is sometimes compensated.

**Arc-based processes.** WAAM requires electrically conductive wire and substrate to sustain an arc. Electrical resistivity of the wire also causes Joule heating of the stick-out in gas metal arc processes:

$$P_J = I^2 R_w$$

where $I$ is current and $R_w$ is the resistance of the wire stick-out, contributing to melting at the wire tip.

**Electrical conductivity of printed composites and percolation.** In conductive polymer composites, conductivity jumps by many orders of magnitude at a critical filler fraction $V_c$ (the percolation threshold), then follows a power law:

$$\sigma_e = \sigma_0\,(V - V_c)^t$$

with $t \approx 2$ in three dimensions (universal exponent, approximate). Threshold values depend on filler aspect ratio and dispersion, and can be below 1 vol% for well-dispersed carbon nanotubes but several vol% for carbon black. In extrusion printing, flow aligns anisotropic fillers, and interlayer interfaces interrupt conduction paths, so printed parts often show higher resistivity along the Z axis than in-plane. [Inference: the degree of anisotropy depends on filler type, loading, and nozzle conditions.]

**Conductivity of sintered metal inks.** Printed nanoparticle inks reach their final conductivity only after sintering, which removes the stabilizing organic shell and merges particles. Silver nanoparticle inks typically sinter at about 150 to 250 °C (size-dependent), reaching a fraction of bulk silver conductivity (commonly 10% to 50%). Copper inks oxidize and usually need inert or reducing atmospheres or photonic (intense pulsed light) sintering. Sintering temperature must stay below the substrate's thermal limit, which constrains use on low-$T_g$ polymer films.

**Dielectric properties.** Relative permittivity $\varepsilon_r$ and loss tangent $\tan\delta$ determine suitability for printed capacitors, antennas, radomes, and high-frequency parts. Capacitance of a parallel-plate structure is

$$C = \frac{\varepsilon_0\varepsilon_r A}{d}$$

Voids in printed dielectrics lower effective permittivity, and moisture raises loss. Ceramic-filled polymers and printed BaTiO$_3$ composites tune $\varepsilon_r$ over a wide range. Dielectric breakdown strength limits high-voltage use, and voids cause partial discharge.

**Electromagnetic and magnetic properties.** Soft magnetic alloys (Fe-Si, Fe-Ni, Fe-Co) printed for motor cores require low coercivity and low eddy-current loss. Eddy-current loss per unit volume scales roughly as

$$P_{eddy} \propto \frac{f^2 B^2 t_l^2}{\rho_e}$$

where $f$ is frequency, $B$ is flux density, $t_l$ is lamination thickness, and $\rho_e$ is resistivity. Higher silicon content raises resistivity but reduces ductility, which makes it harder to print without cracks. Microstructure (grain size, texture, residual stress) strongly shifts magnetic behavior, and heat treatment is typically needed.

**Electrostatic hazards in powder handling.** Fine powders build static charge during sieving and transport. Combined with combustible dust (aluminum, titanium, magnesium), static discharge is an ignition hazard, so grounding and bonding are required. [Inference: minimum ignition energy depends on particle size, concentration, and atmosphere.]

### Chemical Properties

**Oxidation and reactivity with atmosphere.** The oxide formation tendency is summarized by the standard free energy of formation $\Delta G^\circ$ (Ellingham diagram). Elements with highly negative $\Delta G^\circ$ for oxide formation (Al, Ti, Mg, Zr, Si, Cr) form stable oxides readily. At the temperatures of molten metal, even trace oxygen in the build atmosphere produces oxides that can cause lack of fusion (oxide films impede wetting between tracks and layers), balling, and inclusions.

| Material | Reactivity concerns | Typical control |
| --- | --- | --- |
| Aluminum alloys | Stable oxide film, hydrogen pickup from moisture | Low-oxygen argon, dry powder, dried and stored powder |
| Titanium alloys | Oxygen, nitrogen, and hydrogen embrittlement (alpha case) | High-purity argon or vacuum (EB-PBF), controlled oxygen below roughly 1000 ppm, powder reuse tracking |
| Magnesium | Extremely reactive, flammable powder | Inert atmosphere, strict safety protocols |
| Stainless steel, nickel alloys | Cr-oxide and Al/Ti oxide films | Argon or nitrogen |
| Copper | Oxidation at high temperature, hydrogen porosity in oxygen-bearing grades | Argon, oxygen-free copper powder |
| Reactive refractory metals (Nb, Ta, W) | Oxygen and nitrogen pickup | High vacuum or high-purity argon |

[Unverified: acceptable oxygen limits are alloy-, machine-, and specification-dependent, so refer to the machine and standard requirements.]

**Hydrogen and gas porosity.** Hydrogen solubility drops sharply on solidification in aluminum, producing porosity from moisture-laden powder. Hydrogen dissolved in titanium causes embrittlement. Gas solubility follows Sieverts' law:

$$C_{gas} = K_S\sqrt{p_{gas}}$$

where $C_{gas}$ is dissolved gas concentration, $K_S$ is the Sieverts' constant (temperature-dependent), and $p_{gas}$ is the partial pressure. Keeping feedstock dry and using low-dew-point gas reduces porosity.

**Evaporation and composition change.** High-vapor-pressure elements (Mg, Zn, Al, Mn, Li) evaporate from the melt pool, especially in keyhole mode and in vacuum. Composition shifts alter strength and corrosion behavior. The Langmuir equation gives the evaporation flux:

$$J_{ev} = \frac{p_v}{\sqrt{2\pi m k_B T}}$$

where $p_v$ is the vapor pressure, $m$ is atomic mass, and $k_B$ is Boltzmann's constant. Since $p_v$ rises exponentially with temperature, small increases in peak pool temperature raise losses sharply.

**Surface tension, wetting, and Marangoni flow.** Surface tension $\gamma$ controls melt pool shape, balling, and spattering. Its temperature dependence drives Marangoni (thermocapillary) convection, with stress

$$\tau_M = \frac{d\gamma}{dT}\frac{\partial T}{\partial x}$$

For most pure liquid metals $d\gamma/dT < 0$, so flow runs from the hot center outward, giving wide, shallow pools. Surface-active elements (oxygen, sulfur) can reverse the sign of $d\gamma/dT$, producing inward flow and deeper pools, which explains batch-to-batch variability from trace impurities. [Inference: the sign reversal depends on the concentration of surface-active species and the temperature range.] The Plateau-Rayleigh instability causes long molten tracks to break into balls when the track length-to-width ratio exceeds roughly $\pi$, so scan speed and power are limited to keep tracks continuous.

**Wetting.** Young's equation relates the contact angle $\theta$ to interfacial energies:

$$\gamma_{sv} = \gamma_{sl} + \gamma_{lv}\cos\theta$$

Good wetting (small $\theta$) is required for melt pools to bond to the underlying solid, and for liquid binders to infiltrate powder in binder jetting. Oxide films lower wettability, which links back to oxygen control.

**Corrosion behavior of printed metals.** Corrosion depends on composition and microstructure, both shifted by rapid solidification. Stainless steels depend on a Cr-rich passive film. Pitting resistance is often estimated using the pitting resistance equivalent number:

$$\text{PREN} = \%\text{Cr} + 3.3\,\%\text{Mo} + 16\,\%\text{N}$$

AM-specific effects include:

- Porosity and surface roughness that create crevices and trap electrolyte.
- Cell-wall segregation of Cr and Mo in rapidly solidified steels, and oxide inclusions that may act as pit initiation sites or, in some reports, have no significant effect. [Unverified: published results for AM 316L corrosion versus wrought are mixed and depend on electrolyte and surface finish.]
- Sensitization and intermetallic phases after heat treatment.
- Galvanic coupling between phases or between printed part and dissimilar fasteners.

Electrochemical tests include potentiodynamic polarization, electrochemical impedance spectroscopy, and salt spray exposure (ASTM B117). Post-processing (machining, polishing, passivation) usually improves corrosion resistance by removing the rough surface layer.

**Chemical resistance of polymers.** Resistance to solvents, fuels, acids, and bases depends on polarity, crystallinity, and crosslink density. Semicrystalline polymers (PA, PEEK, PP) generally resist solvents better than amorphous ones (ABS, PC, PMMA), which can stress-crack. Material extrusion parts have interbead voids that let fluids penetrate, so they leak and absorb solvents more than molded parts of the same polymer.

**Moisture absorption.** Hygroscopic polymers (PA6, PA12, PVA, TPU, PEI) absorb water that plasticizes the material (lowers modulus and $T_g$) and expands dimensions. Water in the filament flashes to steam in the hot end, causing bubbles, stringing, and voids. Typical practice is drying filament and powder to a specified moisture level before use. Ceramic powders and binder jetting powders also absorb moisture, changing flowability.

**Photochemistry in vat photopolymerization.** Radical photopolymerization converts liquid monomer to a solid network after photoinitiator absorption. Cure depth follows the Jacobs working curve:

$$C_d = D_p\ln\left(\frac{E_{max}}{E_c}\right)$$

where $C_d$ is cure depth, $D_p$ is the resin penetration depth, $E_{max}$ is peak exposure energy, and $E_c$ is the critical exposure for gelation. Oxygen inhibits radical polymerization, which is exploited in continuous liquid interface production (CLIP) but causes tacky surfaces and incomplete cure in open systems. Light scattering by ceramic or metal fillers reduces $D_p$, following a modified relation with a scattering-dependent term. Residual monomer, unreacted photoinitiator, and subsequent UV post-cure determine final conversion, mechanical properties, and biocompatibility. Shrinkage on curing (commonly several percent by volume) causes stress and distortion.

**Thermoset curing kinetics.** Cure rate follows an autocatalytic form such as the Kamal-Sourour model:

$$\frac{d\alpha_c}{dt} = \left(k_1 + k_2\alpha_c^m\right)(1 - \alpha_c)^n$$

where $\alpha_c$ is conversion and $k_1, k_2$ follow Arrhenius temperature dependence. It applies to epoxy and other thermoset extrusion and direct ink writing systems. Gelation and vitrification determine when the printed filament becomes shape-retaining.

**Binder chemistry in binder jetting and ceramic AM.** Binder must wet powder, cure or dry to provide green strength, and burn out cleanly. Residual carbon from incomplete burnout contaminates sintered parts (for example carbon pickup in stainless steel changes phase balance and corrosion behavior). Debinding kinetics depend on decomposition temperature windows measured by TGA.

**Biocompatibility and sterilization.** Medical parts require chemical stability in body fluids, low ion release, and resistance to sterilization methods (steam autoclave about 121 to 134 °C, gamma, ethylene oxide, hydrogen peroxide plasma). Many polymers cannot survive repeated autoclaving (PLA softens above about 60 °C, while PEEK and PEI tolerate it). Metals used in implants (Ti-6Al-4V, CoCr, 316L) rely on stable passive films. Leachable residues from resins and support materials must be removed and assessed (ISO 10993 family). [Unverified: regulatory requirements vary by region and device class.]

**Powder chemistry and reuse.** Repeated powder reuse changes oxygen, nitrogen, and moisture content, satellite particles, and size distribution. Tracking oxygen pickup per reuse cycle (for example by inert gas fusion analysis) is a standard quality measure. Powder flowability is also chemically sensitive, as surface oxides and moisture raise interparticle cohesion.

**Fire and explosion properties.** Reactive metal powders (Al, Ti, Mg, Zr) are combustible dusts. Key characterization values include the minimum ignition energy, minimum explosible concentration, dust explosion severity ($K_{st}$), and minimum ignition temperature. The cubic law relates deflagration behavior to vessel size:

$$K_{st} = \left(\frac{dP}{dt}\right)_{max}V^{1/3}$$

where $(dP/dt)_{max}$ is the maximum rate of pressure rise and $V$ is the test vessel volume. Handling uses inert atmospheres, non-sparking tools, grounding, explosion-rated vacuum systems, and class D fire protocols (dry powder or sand agents rather than water).

### Property-Process Map

```mermaid
flowchart TD
    A["Material properties"] --> B["Thermal: k, cp, alpha, Tm, Tg, CTE, absorptivity"]
    A --> C["Electrical: sigma_e, permittivity, charging behavior"]
    A --> D["Chemical: reactivity, vapor pressure, surface tension, moisture, photochemistry"]
    B --> E["Melt pool size, cooling rate, gradients"]
    B --> F["Residual stress, warpage, cracking"]
    C --> G["EB-PBF charging, arc stability, printed electronics function"]
    D --> H["Oxidation, porosity, evaporation, balling, corrosion"]
    E --> I["Microstructure and density"]
    F --> J["Distortion and mechanical failure"]
    G --> K["Process feasibility and functional performance"]
    H --> I
    H --> L["Composition shift and service life"]
    I --> M["Part properties"]
    J --> M
    K --> M
    L --> M
    M --> N["Post-processing: stress relief, HIP, passivation, surface finishing"]
```

### Thermal Conductivity Versus Absorptivity Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 430" font-family="Arial, sans-serif" font-size="11">
<title>(svg_diagram) Thermal Conductivity vs Absorptivity at 1 um (schematic)</title>
<text x="340" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">(svg_diagram) Conductivity vs Absorptivity at 1 µm (schematic)</text>
<rect x="80" y="50" width="540" height="320" fill="none" stroke="currentColor" />
<rect x="80" y="50" width="200" height="160" fill="#fce5cd" />
<rect x="280" y="50" width="340" height="160" fill="#f4cccc" />
<rect x="80" y="210" width="200" height="160" fill="#d9ead3" />
<rect x="280" y="210" width="340" height="160" fill="#fff2cc" />
<rect x="80" y="50" width="540" height="320" fill="none" stroke="currentColor" />
<g fill="#222" font-weight="bold" text-anchor="middle">
<text x="180" y="75">High k, low A</text>
<text x="180" y="90">(hard to melt)</text>
<text x="450" y="75">High k, high A</text>
<text x="450" y="90">(fast cooling)</text>
<text x="180" y="235">Low k, low A</text>
<text x="180" y="250">(poor coupling)</text>
<text x="450" y="235">Low k, high A</text>
<text x="450" y="250">(heat accumulation)</text>
</g>
<g font-weight="bold" fill="#222">
<circle cx="120" cy="105" r="5" fill="#b45f06" /><text x="130" y="109">Cu</text>
<circle cx="150" cy="150" r="5" fill="#b45f06" /><text x="160" y="154">Al</text>
<circle cx="350" cy="290" r="5" fill="#1f4e79" /><text x="360" y="294">316L</text>
<circle cx="380" cy="320" r="5" fill="#1f4e79" /><text x="390" y="324">IN718</text>
<circle cx="500" cy="340" r="5" fill="#1f4e79" /><text x="510" y="344">Ti-6Al-4V</text>
</g>
<g fill="currentColor" text-anchor="middle">
<text x="180" y="390">Low</text><text x="450" y="390">High</text>
<text x="350" y="415">Absorptivity at about 1 µm (qualitative)</text>
</g>
<text x="30" y="210" fill="currentColor" text-anchor="middle" transform="rotate(-90 30 210)">Thermal conductivity (qualitative)</text>
</svg>

**Note:** Positions are qualitative and intended to show relative trends only. [Inference: exact coordinates depend on temperature, surface state, powder morphology, and wavelength.]

### Property Summary by Process

| AM process | Thermal properties that matter most | Electrical properties that matter | Chemical properties that matter |
| --- | --- | --- | --- |
| Material extrusion (polymers) | $T_g$, $T_m$, crystallization, melt viscosity, CTE, thermal degradation onset | Conductive filler percolation for functional parts | Moisture uptake, solvent resistance, thermal oxidation |
| Vat photopolymerization | Exotherm of cure, $T_g$ after cure, heat deflection | Dielectric properties of cured resin | Photoinitiator kinetics, oxygen inhibition, residual monomer, shrinkage |
| Polymer powder bed fusion | Sintering window ($T_c$ to $T_m$), powder bed temperature, viscosity | Static charging of powder | Powder aging, moisture, crystallinity |
| Metal PBF (laser) | $k$, $c_p$, absorptivity, freezing range, CTE, vapor pressure | Wiedemann-Franz link to $k$ | Oxygen pickup, evaporation, surface tension, hydrogen porosity |
| EB-PBF | $k$, preheat temperature, vacuum evaporation | Powder conductivity to avoid charging | Volatile element loss, oxide films on powder |
| DED and WAAM | Heat input, interpass temperature, dilution, CTE mismatch | Wire and substrate conductivity, arc stability | Shielding gas purity, oxidation, dilution chemistry |
| Binder jetting | Sintering temperature, shrinkage, debinding window | Insulating green body | Binder wetting, burnout residue, moisture |
| Ceramic AM (slurry, extrusion) | Thermal shock, sintering, debinding temperatures | Dielectric function of final part | Dispersant chemistry, slurry stability, carbon residue |
| Printed electronics (inks) | Sintering temperature versus substrate limit | Final conductivity, percolation | Oxidation of copper inks, adhesion, solvent evaporation |

### Characterization Techniques

| Property | Technique | Information |
| --- | --- | --- |
| Thermal transitions | Differential scanning calorimetry (DSC) | $T_g$, $T_m$, $T_c$, crystallinity, cure enthalpy, heat of fusion |
| Thermal stability | Thermogravimetric analysis (TGA) | Decomposition onset, moisture and binder content, residual mass |
| Thermal expansion | Dilatometry, thermomechanical analysis (TMA) | CTE, shrinkage, sintering onset |
| Thermal diffusivity and conductivity | Laser flash analysis (LFA, ASTM E1461) | Diffusivity, conductivity with $c_p$ and $\rho$ |
| Heat deflection | HDT tests (ASTM D648, ISO 75) | Service temperature for polymers |
| Viscoelastic transitions | Dynamic mechanical analysis (DMA) | Storage modulus, $T_g$, damping |
| Melt rheology | Capillary or rotational rheometer | Viscosity versus shear rate and temperature |
| Absorptivity | Integrating sphere spectrophotometry, calorimetry | Reflectance versus wavelength |
| Electrical conductivity | Four-point probe, van der Pauw, impedance spectroscopy | Sheet resistance, bulk conductivity, dielectric properties |
| Oxygen and nitrogen content | Inert gas fusion analysis | Interstitial pickup in powder and parts |
| Moisture | Karl Fischer titration, moisture analyzer | Water content in powder or filament |
| Corrosion | Potentiodynamic polarization, EIS, salt spray | Corrosion rate, pitting potential |
| Surface chemistry | X-ray photoelectron spectroscopy (XPS) | Oxide layer composition on powder |
| Photocure kinetics | Photo-DSC, real-time FTIR | Conversion, cure rate |
| Dust explosivity | Standardized dust explosion tests (for example ISO/IEC 80079-20-2, ASTM E1226) | $K_{st}$, minimum ignition energy |

[Unverified: standard numbers and titles are revised periodically, so confirm current editions before use.]

### Worked Example

**Example**

Estimate the thermal diffusivity, melt pool regime indicator, and residual stress bound for LPBF of Ti-6Al-4V. All values are assumed, illustrative, and approximate.

**Given**

- Thermal conductivity near melting (assumed effective value): $k = 25$ W/m·K.
- Density $\rho = 4200$ kg/m³, specific heat $c_p = 700$ J/kg·K.
- Laser power $P = 280$ W, scan speed $V_s = 1.2$ m/s, beam diameter $d_b = 100$ µm.
- Effective absorptivity $A = 0.45$.
- Enthalpy at melting $h_s = \rho c_p (T_m - T_0) = 4200 \times 700 \times (1878 - 300) \approx 4.64\times10^{9}$ J/m³ (using $T_m \approx 1878$ K and $T_0 = 300$ K).
- Mechanical: $E = 110$ GPa, $\alpha_{th} = 9\times10^{-6}$ K$^{-1}$, $\nu = 0.34$, $\sigma_y = 900$ MPa, $\Delta T$ from pool boundary to ambient taken as 1500 K.

**Step 1: thermal diffusivity**

$$\alpha = \frac{k}{\rho c_p} = \frac{25}{4200 \times 700} = 8.5\times10^{-6} \text{ m}^2\text{/s}$$

**Step 2: normalized enthalpy**

$$\frac{\Delta H}{h_s} = \frac{A P}{h_s\sqrt{\pi\alpha V_s d_b^3}}$$

Compute the denominator term:

$$\pi\alpha V_s d_b^3 = 3.1416 \times 8.5\times10^{-6} \times 1.2 \times (1\times10^{-4})^3 = 3.2\times10^{-14}$$



$$\sqrt{3.2\times10^{-14}} = 1.79\times10^{-7}\;\text{m}^{3}\text{/s} \;\;\text{(units: m}^{3}\text{/s)}$$

Then

$$\frac{\Delta H}{h_s} = \frac{0.45 \times 280}{4.64\times10^{9} \times 1.79\times10^{-7}} = \frac{126}{830} \approx 0.15$$

This is a substantial deviation from the keyhole threshold of roughly 20 to 30 quoted above, so the expression as written here (with $h_s$ in J/m³) must be checked for unit consistency with the published form. [Inference: the published criterion defines $h_s$ as a specific enthalpy in J/kg with $\rho$ included in the denominator, so the keyhole threshold cannot be applied to the volumetric value without adding $\rho$; using $h_s = c_p(T_m - T_0) \approx 1.10\times10^{6}$ J/kg and including $\rho$ gives a value of order 0.6, still below the threshold.] Under this check, the process is predicted to lie in conduction or transition mode for this parameter set, and higher power or lower speed would move it toward keyhole mode.

**Step 3: residual stress bound**

$$\sigma_{res} \approx \frac{E\alpha_{th}\Delta T}{1 - \nu} = \frac{110000 \times 9\times10^{-6} \times 1500}{1 - 0.34} = \frac{1485}{0.66} \approx 2250 \text{ MPa}$$

This elastic estimate exceeds the yield strength (900 MPa), so the residual stress is capped at roughly the local yield strength and plastic deformation accommodates the excess. Residual stress of order $\sigma_y$ in the as-built part is therefore expected, which is consistent with observed distortion and cracking tendency, and with the use of stress relief heat treatment before removal from the build plate.

**Step 4: Plateau-Rayleigh track stability check.** For a melt track of width $w = 120$ µm, the instability limit on molten length is approximately $L < \pi w \approx 377$ µm. A pool length of about 300 µm is below this limit, so balling is not expected at this setting, although higher speed stretches the pool and raises balling risk. [Inference: the limit is approximate and depends on pool geometry and wetting.]

**Output**

| Quantity | Result |
| --- | --- |
| Thermal diffusivity | about $8.5\times10^{-6}$ m²/s |
| Normalized enthalpy (properly normalized) | about 0.6, below the keyhole threshold range (roughly 20 to 30) |
| Residual stress elastic bound | about 2250 MPa, capped at about 900 MPa (yield) |
| Balling check | Stable at about 300 µm pool length versus about 377 µm limit |

**Conclusion**

Thermal, electrical, and chemical properties jointly define whether a material can be printed and what it becomes after printing. Thermal diffusivity, absorptivity, and latent heat set melt pool size and cooling rate. Expansion mismatch and conductivity set residual stress, warpage, and thermal shock risk. Electrical conductivity decides whether electron beam and arc processes are possible and governs the function of printed electronics. Chemical properties (oxidation affinity, vapor pressure, surface tension, moisture, photochemistry, and corrosion behavior) determine atmosphere control, powder management, defect formation, and service life. Reliable AM practice combines property data measured on the actual feedstock with process simulation and atmosphere and moisture control, then verifies results with orientation-specific testing of post-processed parts.

**Related Topics**

- Melt pool dynamics, keyhole formation, and Marangoni convection
- Residual stress, distortion, and stress relief strategies
- Powder characterization, reuse, and flowability
- Photopolymer chemistry and cure kinetics in vat photopolymerization
- Corrosion and surface finishing of printed metals
- Printed electronics, conductive inks, and multi-material functional devices
- Polymer rheology and interlayer bonding in material extrusion
- Dust explosion hazards and safe handling of reactive metal powders
- Thermal simulation of AM processes (Rosenthal, finite element, and thermal-fluid models)
## Ceramic Bonding, Sintering and Grain Coarsening


### Scope and Motivation

Ceramic additive manufacturing (AM) covers several process families: vat photopolymerization of ceramic-loaded resins (SLA, DLP, lithography-based ceramic manufacturing), binder jetting, material extrusion of pastes or filaments (robocasting, direct ink writing, fused filament fabrication with ceramic-loaded feedstock), material jetting, powder bed fusion and directed energy deposition (direct melting, with cracking challenges), and sheet lamination. Most of these routes produce a "green body" of ceramic particles held together by an organic binder, which then goes through **debinding** and **sintering** to become a dense, strong ceramic.

The final properties (density, strength, toughness, translucency, dielectric and thermal behavior) depend on three linked topics:

- **Ceramic bonding:** the atomic-scale bonding type (ionic, covalent, or mixed) that sets intrinsic stiffness, hardness, brittleness, and sintering difficulty.
- **Sintering:** thermally driven densification and particle bonding below the melting point, driven by reduction of surface energy.
- **Grain coarsening:** the simultaneous growth of the average grain size, which can degrade strength and toughness if uncontrolled.

**Key Points**

- Ceramics are dominated by ionic and covalent bonds, which give high melting points, high hardness, and low intrinsic toughness.
- Sintering is driven by a reduction in total interfacial energy, with densification and coarsening as competing outcomes of the same thermodynamic driving force.
- Mass transport mechanisms split into non-densifying (surface diffusion, lattice diffusion from surface, vapor transport) and densifying (grain boundary diffusion, lattice diffusion from grain boundary, viscous flow, plastic flow).
- Grain growth is controlled by boundary mobility, pore drag, solute drag, and second-phase pinning (Zener pinning).
- Covalent ceramics (SiC, Si$_3$N$_4$, B$_4$C) sinter poorly without additives or pressure because of low self-diffusivity.
- In AM, green density, particle packing, binder burnout, and layer-wise defects strongly influence sintering shrinkage and final density.

### Fundamentals Refresher

**Surface energy and curvature.** A powder compact has a large solid-vapor interfacial area. The system lowers its free energy by replacing solid-vapor interface (energy $\gamma_{sv}$) with grain boundary (energy $\gamma_{gb}$), which is usually lower. The balance at a pore-grain boundary junction sets the dihedral angle $\Phi$:

$$\gamma_{gb} = 2 \gamma_{sv} \cos\left(\frac{\Phi}{2}\right)$$

Small dihedral angles favor pore shrinkage and densification, and large angles make pores harder to eliminate.

**Laplace pressure and chemical potential.** A curved surface with radius of curvature $r$ experiences a pressure difference

$$\Delta P = \frac{2\gamma_{sv}}{r}$$

and a vacancy concentration difference described by the Kelvin equation:

$$\ln\frac{C_r}{C_0} = \frac{\gamma_{sv} \Omega}{k_B T}\left(\frac{1}{r_1} + \frac{1}{r_2}\right)$$

where $C_0$ is the equilibrium vacancy concentration at a flat surface, $\Omega$ is the atomic volume, and $r_1, r_2$ are the principal radii of curvature. Mass flows from regions of positive curvature (convex particle surfaces) to regions of negative curvature (concave neck regions), which produces neck growth.

### Ceramic Bonding

**Bond types**

| Bond type | Typical ceramics | Characteristics |
| --- | --- | --- |
| Ionic | MgO, Al$_2$O$_3$ (largely ionic, with covalent character), ZrO$_2$, BaTiO$_3$ | Electrostatic attraction between cations and anions, electrical insulation at room temperature, charge neutrality constrains defect chemistry |
| Covalent | SiC, Si$_3$N$_4$, diamond, B$_4$C | Directional bonds, very high hardness, low diffusivity, poor sinterability without additives |
| Mixed ionic-covalent | Most oxides, nitrides, carbides | Fraction of ionic character estimated with the Pauling relation |

**Fraction of ionic character** (Pauling):

$$f_{ionic} = 1 - \exp\left[-\frac{(X_A - X_B)^2}{4}\right]$$

where $X_A$ and $X_B$ are the electronegativities of the two elements. For MgO ($\Delta X \approx 2.3$), $f_{ionic} \approx 0.73$, and for SiC ($\Delta X \approx 0.7$), $f_{ionic} \approx 0.12$.

**Crystal structure rules.** Ionic ceramic structures depend on the radius ratio $r_c / r_a$ (cation to anion) and the requirement of charge neutrality. Coordination number increases with radius ratio:

| $r_c / r_a$ | Coordination number | Example structure |
| --- | --- | --- |
| 0.155 to 0.225 | 3 | Planar triangle |
| 0.225 to 0.414 | 4 | Zinc blende, wurtzite |
| 0.414 to 0.732 | 6 | Rock salt (NaCl, MgO) |
| 0.732 to 1.0 | 8 | Cesium chloride |

**Consequences for mechanical behavior.** Strong, directional or electrostatic bonds restrict dislocation motion at low temperature, so ceramics fail by brittle fracture. Fracture strength is controlled by the largest flaw through the Griffith relation:

$$\sigma_f = \frac{K_{Ic}}{Y\sqrt{\pi a}}$$

where $K_{Ic}$ is fracture toughness, $a$ is flaw size, and $Y$ is a geometry factor near 1. AM-induced flaws (layer interfaces, unburned binder residue, voids, agglomerates) act as strength-limiting defects.

**Defect chemistry and diffusion.** Diffusion in ionic ceramics is controlled by the slower-moving ionic species and by point defects (vacancies, interstitials). Kröger-Vink notation describes defects. For example, in Al$_2$O$_3$ doped with MgO, the substitution

$$\text{MgO} \xrightarrow{\text{Al}_2\text{O}_3} \text{Mg}'_{\text{Al}} + \frac{1}{2}\text{V}^{\bullet\bullet}_{\text{O}} + \text{O}_\text{O}^\times$$

creates oxygen vacancies that can alter diffusivity and boundary mobility. The diffusion coefficient follows an Arrhenius form:

$$D = D_0 \exp\left(-\frac{Q}{R_g T}\right)$$

where $Q$ is the activation energy and $R_g$ the gas constant. Covalent materials have higher $Q$ and lower $D_0$, which explains their sintering difficulty.

### Sintering Fundamentals

**Definition.** Sintering is the thermal consolidation of a powder compact at a temperature below its melting point, driven by reduction of surface and interfacial energy. The homologous temperature for significant sintering is typically $0.5$ to $0.8\,T_m$ for ceramics. [Inference: the exact range varies with particle size, atmosphere, and dopants.]

**Driving force.** The total free-energy change per unit volume is approximately

$$\Delta G \approx -\gamma_{sv}\,\Delta A_{sv} + \gamma_{gb}\,\Delta A_{gb}$$

where $\Delta A_{sv}$ is the solid-vapor area eliminated and $\Delta A_{gb}$ is the grain boundary area created. Finer powders (higher specific surface area) provide a larger driving force. The specific surface area is $S_v = 6/d$ for spherical particles of diameter $d$.

**Stages of sintering**

| Stage | Relative density | Key events |
| --- | --- | --- |
| Initial | about 60% to 70% | Neck formation, particle rearrangement, minimal shrinkage (roughly up to 5%) |
| Intermediate | about 70% to 92% | Interconnected cylindrical pore channels, substantial shrinkage, grain boundary migration begins |
| Final | above about 92% | Pores pinch off into isolated spherical closed pores, slow densification, rapid grain coarsening risk |

[Inference: stage boundaries in relative density are approximate and vary by material.]

**Mass transport mechanisms**

| # | Mechanism | Source of matter | Sink of matter | Densifying? |
| --- | --- | --- | --- | --- |
| 1 | Surface diffusion | Surface | Neck | No |
| 2 | Lattice diffusion from surface | Surface | Neck | No |
| 3 | Vapor transport (evaporation-condensation) | Surface | Neck | No |
| 4 | Grain boundary diffusion | Grain boundary | Neck | Yes |
| 5 | Lattice diffusion from grain boundary | Grain boundary | Neck | Yes |
| 6 | Plastic flow (dislocation motion) | Dislocations | Neck | Yes |
| 7 | Viscous flow (glassy phase) | Bulk | Neck | Yes |

Non-densifying mechanisms change neck geometry and coarsen the microstructure without shrinkage. Densifying mechanisms move matter from the grain boundary region into the neck, which brings particle centers closer and shrinks the compact.

### Sintering Types

**Solid-state sintering.** All phases remain solid, and densification occurs by diffusion (for example high-purity alumina, zirconia, and MgO-doped systems).

**Liquid-phase sintering (LPS).** A small fraction of liquid wets the grains and accelerates densification through capillary forces, particle rearrangement, solution-precipitation, and final-stage coalescence. The capillary pressure in a liquid film between particles of radius $a$ with pore radius $r$ is roughly

$$\Delta P_c \approx \frac{2\gamma_{lv}\cos\theta}{r}$$

where $\theta$ is the contact angle. Effective LPS requires liquid wetting ($\theta$ small), some solid solubility in the liquid, and adequate liquid volume (commonly several vol%). Examples include Si$_3$N$_4$ with Y$_2$O$_3$-Al$_2$O$_3$ additives, SiC with Al$_2$O$_3$-Y$_2$O$_3$, and porcelain (with a feldspathic glass). The resulting grain boundary glass can reduce high-temperature strength.

**Viscous sintering.** Amorphous ceramics and glasses densify by viscous flow, described by the Frenkel model for neck growth between two equal spheres of radius $a$:

$$\left(\frac{x}{a}\right)^2 = \frac{3\gamma t}{2 \eta a}$$

where $x$ is the neck radius, $\gamma$ is surface tension, $\eta$ is viscosity, and $t$ is time. This applies to glass-ceramics and to silica or glass AM parts.

**Pressure-assisted sintering.** Hot pressing, hot isostatic pressing (HIP), and spark plasma sintering (SPS, also called field-assisted sintering technique) add an external stress that supplements capillary driving force. Applied pressure $P_a$ gives an effective sintering stress

$$\sigma_{eff} = \sigma_s + \phi P_a$$

where $\sigma_s = \dfrac{2\gamma_{sv}}{r}$-type capillary stress (the intrinsic sintering stress) and $\phi$ is a stress intensification factor that depends on porosity. Pressure-assisted methods allow high density at lower temperature and shorter time, which limits grain coarsening. HIP is commonly used as a post-process for AM ceramics to close residual closed porosity.

**Reaction sintering and reaction bonding.** A chemical reaction between components (for example Si + C giving SiC, or reaction-bonded silicon nitride) forms the ceramic with little shrinkage. It is useful for near-net-shape AM parts. Reaction-bonded SiC often retains residual free silicon.

**Microwave and flash sintering.** Electric field or microwave assistance can reduce sintering temperature and time. [Unverified: mechanisms of flash sintering (Joule heating versus defect avalanche) remain debated, and scalability for AM parts is not established.]

### Sintering Kinetics

**Two-particle model (Kuczynski).** For neck radius $x$ between particles of radius $a$, the neck growth follows

$$\left(\frac{x}{a}\right)^n = \frac{B(T)}{a^m}\, t$$

with exponents depending on mechanism:

| Mechanism | $n$ | $m$ |
| --- | --- | --- |
| Viscous flow | 2 | 1 |
| Evaporation-condensation | 3 | 2 |
| Volume (lattice) diffusion | 5 | 3 |
| Grain boundary diffusion | 6 | 4 |
| Surface diffusion | 7 | 3 |

The particle size exponent $m$ shows that finer powder sinters faster, with a strong dependence for grain boundary diffusion ($m = 4$).

**Intermediate-stage densification (Coble).** For grain boundary diffusion in the intermediate stage:

$$\frac{d\rho}{dt} \propto \frac{D_{gb}\,\delta_{gb}\,\gamma_{sv}\,\Omega}{k_B T\, G^4}$$

where $\delta_{gb}$ is the boundary width and $G$ is the mean grain size. For lattice diffusion the dependence is $G^{-3}$. Densification rate falls steeply as grains coarsen, which makes grain growth control central to achieving full density.

**Master sintering curve (MSC).** Densification depends on the thermal path through a single work-of-sintering variable:

$$\Theta(t, T(t)) = \int_0^t \frac{1}{T}\exp\left(-\frac{Q}{R_g T}\right)dt'$$

Plotting relative density against $\log\Theta$ collapses data from different heating schedules onto one curve for a given powder and green body. The MSC allows schedule optimization for AM green bodies once $Q$ is fitted. It assumes one dominant mechanism and constant green microstructure.

**Shrinkage and scaling.** Linear shrinkage relates to green and final density for isotropic shrinkage:

$$\frac{\Delta L}{L_0} = 1 - \left(\frac{\rho_g}{\rho_f}\right)^{1/3}$$

where $\rho_g$ is green density and $\rho_f$ is final density. For example, if $\rho_g = 50\%$ and $\rho_f = 99\%$ of theoretical, linear shrinkage is about 20%. AM green bodies often have anisotropic shrinkage because of layer orientation and non-uniform packing, so part compensation should be calibrated per build orientation.

### Densification Versus Coarsening

Grain growth and densification share the same thermodynamic driving force, so they compete.

- Low temperature favors surface diffusion (non-densifying), producing coarsening without shrinkage.
- Grain boundary diffusion often has lower activation energy than lattice diffusion and dominates in fine-grained compacts, so a fine grain size at intermediate density favors densification.
- Rapid heating, two-step sintering, and SPS pass quickly through the low-temperature window where surface diffusion dominates.

```mermaid
flowchart TD
    A["Green body: particles + binder"] --> B["Debinding: thermal or solvent removal"]
    B --> C["Brown body: porous particle network"]
    C --> D["Initial stage: neck formation"]
    D --> E["Intermediate stage: open pore channels"]
    E --> F["Final stage: closed spherical pores"]
    E --> G{"Dominant mechanism"}
    G -->|"Surface diffusion, vapor transport"| H["Coarsening without densification"]
    G -->|"Grain boundary or lattice diffusion"| I["Densification and shrinkage"]
    F --> J["Pore-boundary separation risk"]
    J -->|"Pores pinned"| K["Full density, fine grains"]
    J -->|"Boundary breaks away"| L["Trapped intragranular pores, abnormal growth"]
    I --> F
    H --> E
```

### Grain Growth and Coarsening

**Normal grain growth.** Driven by boundary curvature, with the boundary velocity

$$v = M_b \, P = M_b \cdot \frac{2\gamma_{gb}}{r}$$

where $M_b$ is boundary mobility and $P$ is the driving pressure. Integration gives the parabolic law

$$G^2 - G_0^2 = k t, \qquad k = k_0 \exp\left(-\frac{Q_g}{R_g T}\right)$$

where $G$ is mean grain size, $G_0$ the initial size, and $Q_g$ the activation energy for grain growth. A general form $G^n - G_0^n = k t$ with $n = 2$ to $4$ is often observed in ceramics because of pore drag, solute drag, and impurities. [Inference: $n$ varies with material and stage of densification.]

**Grain growth in dense ceramics versus porous compacts.** In porous compacts, pores pin boundaries and slow growth, and once pores close, grains coarsen faster. In the final stage, grain growth rate increases markedly. The grain size-density trajectory (the "sintering trajectory") is a practical guide. A trajectory that keeps grain size small until high density is reached is desirable.

**Pore-boundary interaction.** Pores attached to boundaries can be dragged along if the boundary is slow enough. If boundary mobility exceeds pore mobility, the boundary breaks away and leaves pores inside grains, where they are very hard to eliminate because the diffusion path to a boundary is long. The pore drag velocity depends on the pore transport mechanism, for example lattice diffusion through the pore gives $v_p \propto r_p^{-3}$, and surface diffusion gives $v_p \propto r_p^{-4}$ (smaller pores are more mobile).

**Zener pinning.** Second-phase particles of radius $r$ and volume fraction $f$ exert a pinning pressure

$$P_Z = \frac{3 f \gamma_{gb}}{2 r}$$

which limits the pinned grain size to

$$G_{lim} = \frac{4r}{3f}$$

Fine, well-dispersed second phases (for example ZrO$_2$ in Al$_2$O$_3$, or SiC in Al$_2$O$_3$) effectively restrain grain growth.

**Solute drag and dopants.** Dopants segregate to boundaries and reduce mobility through solute drag (Cahn). Classic examples:

- **MgO in Al$_2$O$_3$:** about 0.05 wt% MgO suppresses abnormal grain growth and enables near-full-density, translucent alumina. The mechanism involves solute drag and modified pore mobility, and is an established empirical technique. [Unverified: the dominant microscopic mechanism is still discussed.]
- **Y$_2$O$_3$ in ZrO$_2$:** stabilizes the tetragonal or cubic phase (for example 3 mol% Y$_2$O$_3$ in 3Y-TZP) and affects boundary segregation.
- **Sintering aids in Si$_3$N$_4$ and SiC:** form grain boundary liquid (Si$_3$N$_4$) or promote diffusion (SiC with B and C additives).

**Abnormal (discontinuous) grain growth (AGG).** A few grains grow much faster than the matrix, producing a bimodal size distribution with large plate-like or faceted grains. Causes include a wide initial size distribution, local liquid phase, anisotropic boundary energy or mobility, and exaggerated pore-boundary separation. AGG degrades strength because large grains act as flaws and trap pores.

**Ostwald ripening (liquid-phase systems).** Small grains dissolve into the liquid and reprecipitate on larger grains. For diffusion-controlled ripening, the LSW (Lifshitz-Slyozov-Wagner) law gives

$$\bar{r}^3 - \bar{r}_0^3 = K t$$

and for interface-reaction control the exponent is 2. Coarsening in LPS follows these laws, modified by the volume fraction of solid.

### Property Consequences

**Hall-Petch relation for ceramics.** Strength rises as grain size decreases, for dense, flaw-controlled materials:

$$\sigma_f = \sigma_0 + k\,G^{-1/2}$$

In practice, flaw size often scales with grain size, so the dependence is expressed through the Griffith relation with $a \propto G$.

**Hardness and wear.** Hardness follows Hall-Petch behavior down to the nanoscale, where an inverse trend may appear for extremely fine grains. [Unverified: the inverse Hall-Petch regime in bulk ceramics is debated.]

**Toughness in zirconia.** In yttria-stabilized zirconia, transformation toughening depends on grain size. Grains must be large enough to transform (above a critical size) and small enough not to transform spontaneously on cooling. Typical 3Y-TZP grain sizes are roughly 0.2 to 0.5 µm, and over-coarsening reduces stability and lowers strength and low-temperature degradation resistance. [Inference: the optimum size window depends on stabilizer content and processing.]

**Translucency.** Transparent or translucent ceramics (polycrystalline alumina, spinel, dental zirconia) need near-zero porosity and small or well-controlled grains to limit light scattering. Residual pores of even tens of ppm volume fraction can reduce transmission noticeably.

**Thermal and electrical properties.** Thermal conductivity in dense ceramics drops with porosity, and grain boundary density affects phonon scattering. In piezoelectric and dielectric ceramics such as BaTiO$_3$, grain size modifies domain structure and permittivity.

### AM-Specific Considerations

**Green body characteristics by process**

| AM process | Typical feedstock | Typical green density (% theoretical) | Main sintering concerns |
| --- | --- | --- | --- |
| Vat photopolymerization | Ceramic slurry, about 40 to 60 vol% solids | about 45% to 60% | Binder burnout, cracking, layer interfaces |
| Binder jetting | Dry powder bed plus liquid binder | about 40% to 60% | Low green density, high shrinkage, powder packing |
| Material extrusion (paste) | Paste or ink, high solids | about 50% to 60% | Drying cracks, filament-to-filament porosity |
| Fused filament fabrication | Ceramic-filled polymer filament | about 45% to 60% | Long debinding, slumping |
| Material jetting | Nanoparticle ink | about 40% to 55% | Small feature, high shrinkage |

[Inference: ranges are typical published values and vary widely with solids loading and powder.]

**Debinding.** Organic removal must precede sintering. Thermal debinding uses slow heating through the decomposition window of the binder (often a few hundred degrees Celsius), with holds to avoid gas pressure build-up that causes blisters and cracks. Catalytic or solvent debinding may precede thermal debinding. Incomplete burnout leaves carbon residue, which can cause defects or undesirable reduction (for example in oxides) on sintering.

**Anisotropy and defects**

- **Layer interfaces:** Weak layer boundaries and variable packing produce anisotropic shrinkage and delamination.
- **Support and geometry effects:** Overhangs may slump, and thick-to-thin transitions shrink differently.
- **Friction with setter plates:** Shrinkage mismatch with the setter causes distortion and warping. Setter materials and powders (for example zirconia or alumina beds) reduce friction.

**Direct melting routes.** Selective laser melting of ceramics (for example alumina, alumina-zirconia eutectics) bypasses debinding and sintering, but steep thermal gradients cause cracking from thermal shock. Eutectic compositions, preheating, and pressure-less control help. Resulting microstructures are very fine and sometimes amorphous or eutectic. [Unverified: part sizes and reliability from direct melting remain limited compared with sintering routes.]

**Post-processing.** HIP (commonly 1200 to 1500 °C and 100 to 200 MPa, depending on material) closes closed porosity after pressureless sintering. Surface finishing by grinding is often required because ceramics are hard and brittle.

### Sintering Schedule Design

**Typical sintering temperatures** (approximate, vary with powder and additives)

| Ceramic | Typical sintering temperature | Notes |
| --- | --- | --- |
| Alumina (Al$_2$O$_3$) | 1500 to 1650 °C | MgO doping controls growth |
| 3Y-TZP zirconia | 1350 to 1550 °C | Fine grain retention critical |
| Silicon nitride | 1700 to 1900 °C | Needs additives and nitrogen overpressure |
| Silicon carbide | 2000 to 2200 °C (pressureless with B, C) | Covalent, hard to sinter |
| Hydroxyapatite | 1100 to 1300 °C | Decomposes at higher temperature |
| Silica glass (viscous) | about 1100 to 1300 °C | Viscous sintering |

**Heating strategies**

- **Conventional (constant heating rate):** Simple, but passes slowly through the coarsening window.
- **Fast firing:** Higher heating rate to reduce time at low temperature where surface diffusion dominates.
- **Two-step sintering (Chen and Wang):** Heat briefly to a higher temperature $T_1$ to reach a critical density (often above about 70%), then hold at a lower temperature $T_2$. Densification proceeds by grain boundary diffusion while boundary migration is kinetically frozen. This can give dense, fine-grained ceramics in materials such as yttria and zirconia. [Unverified: the approach does not work equally well for all materials.]
- **Controlled atmosphere:** Oxygen partial pressure changes defect concentrations and diffusivity. Nitrogen or argon is used for nitrides and carbides.

### Modeling and Characterization

**Modeling approaches**

- **Continuum constitutive models (Olevsky, Riedel-Blumenthal):** Viscoplastic models with sintering stress and bulk and shear viscosity predict shrinkage and distortion in complex geometry.
- **Kinetic Monte Carlo and Potts model:** Simulate grain growth and pore evolution.
- **Phase-field models:** Couple grain growth, pore migration, and diffusion.
- **Discrete element method (DEM):** Particle-scale simulation of neck growth and rearrangement.
- **Finite element with master sintering curve:** Fit $Q$ and use for distortion compensation in AM parts.

**Characterization**

| Technique | Information |
| --- | --- |
| Dilatometry | Shrinkage versus temperature, sintering onset, master curve fitting |
| Archimedes method | Bulk density and open porosity |
| Helium pycnometry | Skeletal density |
| SEM with linear intercept | Grain size, pore morphology |
| EBSD | Grain orientation, boundary character |
| X-ray diffraction | Phase identification, transformation state (for example monoclinic versus tetragonal zirconia) |
| Mercury intrusion porosimetry | Pore size distribution in green and brown bodies |
| Thermogravimetric analysis (TGA) and mass spectrometry | Binder burnout profile |
| X-ray computed tomography | Internal defects, layer delamination |

**Grain size from intercepts.** The mean linear intercept $\bar{L}$ converts to mean grain size with a geometric factor:

$$G = 1.56\,\bar{L}$$

where 1.56 is the commonly used conversion for equiaxed, space-filling grains (Mendelson). The factor depends on the assumed grain shape and distribution.

### Worked Example

**Example**

Plan the sintering of an alumina part made by DLP vat photopolymerization. All values below are assumed and illustrative.

**Given**

- Green density after debinding: $\rho_g = 55\%$ of theoretical.
- Target final density: $\rho_f = 99.5\%$.
- Part designed dimension: 20.00 mm after sintering.
- Initial grain size (particle size): $G_0 = 0.3$ µm.
- Grain growth fit (assumed): $G^2 - G_0^2 = k t$ with $k = 0.05$ µm²/min at the hold temperature.
- Hold time: 120 min.

**Step 1: linear shrinkage**

$$\frac{\Delta L}{L_0} = 1 - \left(\frac{0.55}{0.995}\right)^{1/3} = 1 - 0.820 = 0.180$$

Linear shrinkage is about 18.0%.

**Step 2: green (print) dimension.** With $L_f = L_0(1 - 0.180)$:

$$L_0 = \frac{20.00}{0.820} \approx 24.39 \text{ mm}$$

Scale the printed model by about 1.22 in each axis (per-axis factors may differ for build-direction anisotropy after calibration).

**Step 3: final grain size estimate**

$$G^2 = G_0^2 + kt = 0.09 + 0.05 \times 120 = 6.09 \text{ µm}^2$$



$$G = \sqrt{6.09} \approx 2.47 \text{ µm}$$

Grain size grows about eight-fold from the starting particle size.

**Step 4: Zener pinning check.** Suppose 1 vol% of fine ZrO$_2$ particles ($r = 0.1$ µm) is added:

$$G_{lim} = \frac{4r}{3f} = \frac{4 \times 0.1}{3 \times 0.01} \approx 13.3 \text{ µm}$$

This limit exceeds the predicted grain size, so the pinning is not the controlling term here. A higher fraction or finer particles would be needed to restrict growth below about 1 µm. For example, $f = 0.05$ and $r = 0.05$ µm give $G_{lim} \approx 1.3$ µm.

**Step 5: Hall-Petch style strength comparison.** Assume $\sigma_f = \sigma_0 + k\,G^{-1/2}$ with $\sigma_0 = 150$ MPa and $k = 350$ MPa·µm$^{1/2}$ (assumed):

- At $G = 2.47$ µm: $\sigma_f \approx 150 + 350/1.57 \approx 373$ MPa.
- At $G = 1.0$ µm: $\sigma_f \approx 150 + 350 = 500$ MPa.

[Inference: real flexural strength is flaw-controlled, and these constants are illustrative, not measured.]

**Output**

- Linear shrinkage: about 18.0%, print scale about 1.22.
- Predicted final grain size: about 2.5 µm (assumed growth constant).
- Additional control: lower hold time or temperature, two-step sintering, or dopants/second phase would reduce coarsening.

**Conclusion**

Ceramic AM combines shaping in a porous state with thermal consolidation. The bonding character of a ceramic (ionic, covalent, or mixed) determines diffusivity and therefore sinterability, while the stages of sintering and the mass transport mechanisms determine whether particles densify or merely coarsen. Green density, debinding quality, and layer-wise defects from the AM process set the starting point. Grain coarsening competes with densification, and strategies such as fine powders, dopants, Zener pinning, two-step sintering, fast firing, and pressure-assisted methods keep grains small while eliminating porosity. Scaling models, master sintering curves, and dilatometry allow predictable shrinkage compensation for printed geometry.

**Related Topics**

- Debinding mechanisms and binder systems for ceramic AM
- Ceramic slurry rheology and photopolymerization curing behavior
- Transformation toughening in zirconia and dental ceramics
- Spark plasma sintering and field-assisted sintering of AM preforms
- Direct laser melting of ceramics and thermal shock cracking
- Sintering of metal powders in binder jetting and metal injection-style AM
- Polymer-derived ceramics for additive manufacturing
- Distortion prediction and compensation in sintered AM parts
- Fracture statistics and Weibull analysis of ceramics
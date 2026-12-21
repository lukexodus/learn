## Cold Spray Additive Manufacturing


### Overview

**Cold Spray Additive Manufacturing (CSAM)** builds or repairs metal components by accelerating solid powder particles to supersonic velocity in a heated gas jet and impacting them on a substrate. The particles bond through severe plastic deformation on impact rather than through melting. Because the feedstock stays below its melting point, CSAM is a **solid-state** deposition process.

Cold spray is commonly grouped with Directed Energy Deposition (DED), because material is delivered through a nozzle and deposited along a robot- or CNC-controlled toolpath. The energy source is kinetic energy (supplied by a compressed, heated gas) rather than a laser, electron beam, or arc. Formal classification varies between publications, and some sources treat cold spray as a separate category from fusion-based DED. [Inference: the grouping depends on the classification scheme used.]

**Key Points**

- **No melting**: feedstock is typically heated to well below its melting point, so there is little oxidation, no solidification defects (hot cracking, solidification porosity), no large heat-affected zone, and no phase transformations from the process itself.
- **High deposition rates**: typically a few kg/h, and higher for large-scale systems. [Unverified: figures depend heavily on material, gas, and equipment.]
- **Very large builds**: because there is no vacuum chamber and no melt pool to protect, parts and repairs can be performed in open air, with an enclosure for noise and powder containment.
- **Material flexibility**: ductile metals (aluminum, copper, nickel, titanium, tantalum, stainless steels) and composite blends (metal-ceramic) can be deposited, and dissimilar metals can be combined without intermetallic formation from melting.
- **Limitations**: it favors ductile materials, deposits are rough and have limited geometric resolution, as-sprayed deposits have limited ductility, and the equipment uses high-pressure gas (and often helium, which is costly).
- **Major applications**: dimensional restoration and repair, corrosion protection, thermal and electrical conduction layers, large near-net-shape preforms, and coatings that transition into bulk builds.

### Bonding Mechanism

#### Adiabatic shear instability

When a particle strikes the substrate at sufficiently high velocity, deformation is concentrated in a thin interfacial layer. Strain rates in this layer reach about $10^{9}\ \mathrm{s^{-1}}$. [Inference: reported values vary by simulation and material.] Heating from plastic work occurs faster than heat can be conducted away, so the layer experiences **adiabatic shear instability (ASI)**: thermal softening overtakes strain hardening, and the material flows in a viscous, jet-like manner. This causes:

- Disruption and ejection of the surface oxide films from the contact zone, exposing clean metal surfaces.
- Intimate metal-to-metal contact under high pressure.
- **Metallurgical bonding** (including localized interfacial mixing) at part of the interface, plus **mechanical interlocking** from the deformed morphology.

Not all particles bond when below the critical velocity. Instead, they rebound or erode the surface.

#### Critical velocity and deposition window

The **critical velocity** $v_{cr}$ is the particle impact velocity above which bonding (and therefore deposition) occurs. It depends on particle material, size, temperature, oxide state, and substrate. An empirical estimate widely used in the literature is:

$$v_{cr} = \sqrt{\frac{4F_1\,\sigma_{TS}\left(1 - \dfrac{T_i - T_R}{T_m - T_R}\right)}{\rho} + F_2\, c_p\,(T_m - T_i)}$$

where $\sigma_{TS}$ is ultimate tensile strength, $\rho$ is density, $c_p$ is specific heat, $T_m$ is melting temperature, $T_i$ is particle impact temperature, $T_R$ is a reference temperature (293 K), and $F_1$, $F_2$ are fitting constants (commonly cited as 1.2 and 0.3). [Inference: this is an empirical correlation fitted to measured data, and should be used for ranking and rough estimates rather than design values.]

Deposition behavior is then described by a **deposition window** bounded on both sides:

- **Lower bound**: $v_{cr}$. Below this, particles rebound.
- **Upper bound**: the **erosion velocity** $v_{er}$. Far above it, impacts erode the substrate and deposit instead of building material.

Deposition efficiency (DE) is the fraction of sprayed powder mass that is retained in the deposit:

$$DE = \frac{m_{deposited}}{m_{sprayed}}$$

DE rises sharply once the particle-velocity distribution exceeds $v_{cr}$. Because a real powder has a distribution of particle sizes and velocities, DE increases gradually rather than in a step.

#### Effect of spray angle

Bonding depends mainly on the velocity component normal to the surface. For a spray angle $\theta$ measured from the surface plane (90° is normal impact):

$$v_n = v_p \sin\theta$$

Deposition efficiency therefore falls at oblique angles, and shadowing behind raised features limits how well complex surfaces can be coated. [Inference: tangential velocity also contributes to shear, so the pure-normal model is an approximation.]

### Gas Dynamics

#### De Laval nozzle

A **de Laval (converging-diverging) nozzle** accelerates the gas to supersonic speed. The converging section accelerates the flow to Mach 1 at the throat, and the diverging section continues the expansion to supersonic Mach numbers. For isentropic flow of an ideal gas, the exit Mach number is set by the area ratio:

$$\frac{A}{A^*} = \frac{1}{M}\left[\frac{2}{\gamma+1}\left(1 + \frac{\gamma-1}{2}M^2\right)\right]^{\frac{\gamma+1}{2(\gamma-1)}}$$

where $A$ is local cross-sectional area, $A^*$ is throat area, $M$ is Mach number, and $\gamma$ is the specific heat ratio.

Static temperature and pressure follow from the stagnation values $T_0$ and $p_0$:

$$T = \frac{T_0}{1 + \frac{\gamma-1}{2}M^2}, \qquad p = \frac{p_0}{\left(1 + \frac{\gamma-1}{2}M^2\right)^{\gamma/(\gamma-1)}}$$

The gas velocity is:

$$v_g = M\sqrt{\gamma R_s T}$$

where $R_s$ is the specific gas constant. At the same Mach number and stagnation temperature, a lighter gas such as helium reaches a far higher velocity than nitrogen, because its speed of sound is much higher. This is why helium is used for hard-to-deposit materials, at the cost of gas expense.

| Property | Nitrogen | Helium |
| --- | --- | --- |
| Specific heat ratio $\gamma$ | 1.40 | 1.67 |
| Specific gas constant $R_s$ (J/kg·K) | 296.8 | 2077 |
| Speed of sound at 300 K (m/s) | ~353 | ~1019 |
| Relative cost | Low | High |
| Typical use | Al, Cu, Zn, Ni, steels with moderate heating | Ti alloys, high-strength or hard materials, and highest quality deposits |

Helium-nitrogen mixtures are used to trade off cost and performance.

#### Particle acceleration

A particle in the gas stream is accelerated by aerodynamic drag. Neglecting other forces, for a spherical particle of diameter $d_p$ and density $\rho_p$:

$$m_p \frac{dv_p}{dt} = \frac{1}{2} C_D\, \rho_g\, A_p\,(v_g - v_p)\lvert v_g - v_p\rvert$$

which for a sphere reduces to:

$$\frac{dv_p}{dt} = \frac{3 C_D\, \rho_g}{4\, d_p\, \rho_p}\,(v_g - v_p)\lvert v_g - v_p\rvert$$

Important consequences:

- **Smaller particles accelerate faster** (acceleration scales as $1/d_p$), but they are also affected more strongly by the **bow shock** that forms ahead of the substrate, which decelerates fine particles before impact. Very fine powders (a few µm) therefore tend to fall below $v_{cr}$ at the surface.
- **Denser particles accelerate more slowly** (scales as $1/\rho_p$), so heavy metals such as tantalum and tungsten reach lower velocities than aluminum under the same gas conditions.
- **Longer diverging sections** and higher gas density both increase particle velocity, at the cost of higher gas consumption and greater risk of clogging.
- **Particle heating**: the hot gas also heats the particles, but heating is limited by the short residence time, and the particle temperature at impact is typically well below the gas stagnation temperature. [Inference: particle temperature depends on size, nozzle length, and standoff.]

#### Standoff and the bow shock

When the supersonic jet meets the substrate, a **bow shock** forms across the jet. Gas decelerates and heats across the shock, and then flows radially outward along the surface. Particles pass through this region and lose some velocity. The standoff distance (nozzle exit to substrate) is therefore an optimized parameter: too short can cause overheating of the substrate and nozzle, and too long allows particles to decelerate in the free jet.

The schematic below shows a typical high-pressure system.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" role="img" font-family="sans-serif">
<title>High-Pressure Cold Spray System Layout (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">High-Pressure Cold Spray System (svg_diagram)</text>

<rect x="20" y="70" width="90" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="65" y="96" text-anchor="middle" font-size="12" fill="currentColor">Gas supply</text>
<text x="65" y="112" text-anchor="middle" font-size="11" fill="currentColor">N2 / He / mix</text>

<line x1="110" y1="100" x2="150" y2="100" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="100" x2="150" y2="200" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="100" x2="190" y2="100" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="200" x2="190" y2="200" stroke="currentColor" stroke-width="2" />

<rect x="190" y="70" width="100" height="60" fill="orange" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="240" y="96" text-anchor="middle" font-size="12" fill="currentColor">Gas heater</text>
<text x="240" y="112" text-anchor="middle" font-size="11" fill="currentColor">up to ~1000 C</text>

<rect x="190" y="170" width="100" height="60" fill="none" stroke="currentColor" stroke-width="2" />
<text x="240" y="196" text-anchor="middle" font-size="12" fill="currentColor">Powder feeder</text>
<text x="240" y="212" text-anchor="middle" font-size="11" fill="currentColor">carrier gas</text>

<line x1="290" y1="100" x2="360" y2="100" stroke="currentColor" stroke-width="2" />
<line x1="290" y1="200" x2="330" y2="200" stroke="currentColor" stroke-width="2" />
<line x1="330" y1="200" x2="330" y2="125" stroke="currentColor" stroke-width="2" />
<line x1="330" y1="125" x2="360" y2="125" stroke="currentColor" stroke-width="2" />

<path d="M360 85 L450 105 L450 120 L360 140 Z" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M450 105 L610 80 L610 145 L450 120 Z" fill="none" stroke="currentColor" stroke-width="2" />
<text x="405" y="75" text-anchor="middle" font-size="11" fill="currentColor">Converging</text>
<text x="530" y="68" text-anchor="middle" font-size="11" fill="currentColor">Diverging</text>
<text x="450" y="160" text-anchor="middle" font-size="11" fill="currentColor">Throat</text>
<text x="360" y="155" text-anchor="middle" font-size="11" fill="currentColor">Prechamber</text>

<path d="M610 100 L690 108 L690 118 L610 125 Z" fill="orange" fill-opacity="0.3" stroke="orange" stroke-width="1" />
<text x="650" y="150" text-anchor="middle" font-size="11" fill="currentColor">Supersonic jet</text>
<text x="650" y="164" text-anchor="middle" font-size="11" fill="currentColor">+ particles</text>

<rect x="690" y="80" width="40" height="70" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="680" y="85" width="10" height="60" fill="gray" fill-opacity="0.5" stroke="currentColor" stroke-width="1" />
<text x="710" y="170" text-anchor="middle" font-size="11" fill="currentColor">Substrate</text>
<text x="680" y="190" text-anchor="middle" font-size="11" fill="currentColor">Deposit</text>

<rect x="440" y="250" width="180" height="50" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="530" y="272" text-anchor="middle" font-size="12" fill="currentColor">Robot / CNC manipulator</text>
<text x="530" y="289" text-anchor="middle" font-size="11" fill="currentColor">holds nozzle or substrate</text>
<line x1="530" y1="250" x2="530" y2="150" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />

<rect x="20" y="270" width="260" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="292" text-anchor="middle" font-size="12" fill="currentColor">Process control</text>
<text x="150" y="309" text-anchor="middle" font-size="11" fill="currentColor">pressure, temperature, feed rate, path</text>
</svg>

### System Types

| Feature | High-pressure cold spray (HPCS) | Low-pressure cold spray (LPCS) |
| --- | --- | --- |
| Gas pressure | Roughly 2 to 7 MPa | Roughly 0.5 to 1.0 MPa |
| Gas | Nitrogen, helium, or mix | Compressed air or nitrogen |
| Gas temperature | Up to roughly 1000 °C (equipment-dependent) | Typically up to a few hundred °C |
| Powder injection | Upstream of the nozzle throat, in the high-pressure section | Downstream of the throat, in the diverging section |
| Particle velocity | Higher | Lower |
| Materials | Wide range, including Ti, Ni, steels | Mainly soft, ductile metals and blends with ceramic particles |
| Equipment | Larger, higher cost, high-pressure safety requirements | Compact, portable, lower cost |
| Typical use | Structural builds, repair of high-value parts | Field repair, coatings, small-scale deposits |

[Inference: the numeric ranges above are indicative and vary by manufacturer and generation of equipment.]

In **LPCS**, ceramic particles (for example alumina) are often blended with the metal powder, which helps clean and activate the surface and raises deposition efficiency. The ceramic fraction then remains partly in the deposit as a reinforcing phase.

### Equipment Subsystems

| Subsystem | Role |
| --- | --- |
| Gas supply | Bottled, bulk, or generated gas. For helium, **gas recovery and recycling** systems are used to reduce operating cost |
| Gas heater | Resistive heater that raises gas stagnation temperature to increase gas velocity and soften particles |
| Powder feeder | Meters powder into the gas stream, with carrier gas, controlling feed rate and uniformity |
| Nozzle | Converging-diverging nozzle, typically with a long diverging section. Materials include stainless steel, tungsten carbide, and polymers. Wear and clogging resistance are critical |
| Manipulator | Six-axis robot, CNC gantry, or positioner for substrate rotation, which produces toolpaths |
| Enclosure and extraction | Acoustic and powder containment, with filtration of overspray |
| Monitoring | Gas pressure and temperature, powder feed, and in-flight particle diagnostics |
| Control software | Toolpath generation, parameter schedules, and synchronization of spray on/off with motion |

#### Nozzle clogging

Clogging occurs when particles adhere to the nozzle wall, typically near the throat or in the diverging section, and gradually restrict the flow. It is more frequent with low-melting-point or sticky powders (for example aluminum, tin, and some polymers in composites) and at high gas temperatures. Mitigations include:

- Lower gas temperature or reduced preheat in the converging section.
- Nozzle materials and coatings with low adhesion (polymer or ceramic-lined liners).
- Active cooling of the nozzle throat region.
- Proper powder size distribution and flowability, with dry powder.

### Process Parameters

The values below are indicative ranges from common practice. They depend on equipment and material, and should be treated as a starting point for development. [Unverified: exact windows are specific to each machine and powder.]

| Parameter | Typical range | Effect |
| --- | --- | --- |
| Gas type | N2, He, N2-He mix, air (LPCS) | Sets achievable gas and particle velocity |
| Gas pressure | ~0.5 to 7 MPa | Higher pressure increases gas density, particle velocity, and DE |
| Gas temperature | ~100 to 1000 °C | Higher temperature increases gas velocity and thermal softening of particles |
| Particle size | ~5 to 50 µm | Governs acceleration, bow-shock sensitivity, flowability, and DE |
| Powder feed rate | ~10 to several hundred g/min | Affects deposition rate and can cause particle shielding at excess |
| Standoff distance | ~10 to 40 mm | Affects particle velocity and temperature at impact |
| Traverse speed | ~10 to 1000 mm/s | Controls layer thickness per pass and heat transfer |
| Step-over (raster pitch) | Fraction of spot width | Controls overlap and surface uniformity |
| Spray angle | 90° ideally, with limited deviation | Governs normal velocity and DE |
| Substrate preheat | Ambient to several hundred °C | Influences bonding at the first layers and residual stress |

**Interaction of parameters**

- Increasing gas pressure and temperature increases particle velocity, which raises DE and deposit density.
- Slower traverse speed raises thickness per pass, but increases local heating and peening of the previously deposited layer.
- The particle size distribution should be controlled, since very fine and very coarse particles both reduce DE.
- Heated particles are softer and bond at lower velocities, so a lower velocity can be traded for higher temperature up to the point where oxidation or clogging becomes a problem.

### Materials

| Material class | Examples | Notes |
| --- | --- | --- |
| Aluminum alloys | Pure Al, Al 6061, 7075 | Easily deposited with nitrogen, and widely used for repair. Higher-strength alloys need more gas energy |
| Copper and alloys | Cu, bronzes | Dense, high-conductivity deposits. Often used for thermal and electrical applications |
| Titanium alloys | CP-Ti, Ti-6Al-4V | Commonly requires helium or high temperatures for dense deposits. Oxygen pickup and hardness need monitoring |
| Nickel alloys | Ni, Inconel 625, 718 | Possible with helium or high-pressure nitrogen, with high strength and corrosion resistance |
| Steels | Stainless 316L, low-alloy | Feasible with high-pressure systems. Higher strength raises the critical velocity |
| Refractory metals | Ta, Nb | Deposit well due to high ductility, but high density limits particle velocity |
| Magnesium | Mg, AZ91 | Used in repair of magnesium aerospace parts, with safety precautions for powder |
| Composites | Al-Al2O3, Cu-W, metal-ceramic blends | Ceramic particles can be incorporated, but do not bond to each other by themselves |

Hard, brittle, or low-ductility materials (high-strength ceramics, some intermetallics, and some tool steels) do not deform enough to bond, so they are deposited as reinforcement in a ductile matrix rather than alone.

### Microstructure and Properties

**Key Points**

- **Retained feedstock microstructure**: no melting means no cast structure. Particles retain their starting phases and chemistry, which is useful for materials that are hard to fuse.
- **Severe deformation**: particles are flattened into pancake-like splats with strongly work-hardened interiors. Grain refinement and ultrafine grains appear near particle interfaces, particularly at the shear zone.
- **Work hardening**: as-sprayed deposits are significantly harder than the annealed bulk material, with reduced ductility.
- **Residual stress**: the peening effect of successive impacts typically yields **compressive** residual stresses in the deposit, which is beneficial for fatigue. Thick deposits can accumulate stress, however, and cause cracking or delamination.
- **Porosity and interparticle bonding**: deposits typically have low porosity under optimal conditions. Incompletely bonded particle boundaries still reduce ductility and tensile strength compared with wrought material.
- **Low oxygen content**: low process temperatures keep oxide content low, which benefits conductivity and corrosion performance. [Inference: oxide at particle surfaces still contributes to boundary quality.]
- **Properties vs parameters**: cohesive strength, hardness, conductivity, and corrosion behavior depend strongly on the gas type and temperature used.

#### Post-processing

| Method | Purpose |
| --- | --- |
| Stress-relief or annealing heat treatment | Recovers ductility, relieves residual stress, and promotes interparticle diffusion and bonding |
| Hot isostatic pressing (HIP) | Closes remaining porosity and improves interparticle bonding |
| Friction stir processing | Locally consolidates the deposit and refines the microstructure |
| Laser remelting or laser surface treatment | Densifies the surface, but introduces melting, so loses part of the solid-state advantage |
| Machining and grinding | Achieves final dimensions, since as-sprayed surfaces are rough and have limited accuracy |

Heat treatment must be selected to avoid undesired phase changes in the substrate or growth of detrimental interfacial phases between dissimilar materials.

### Process Planning for Additive Builds

CSAM builds are produced by depositing material in passes along a toolpath, with each pass producing a rounded, roughly Gaussian-shaped bead cross-section. Stacked and overlapped passes form walls, blocks, and surface buildup.

#### Deposit profile model

The deposition profile of a single pass is commonly approximated by a Gaussian distribution of thickness across the spray footprint:

$$h(y) = h_{max}\exp\left(-\frac{y^2}{2\sigma^2}\right)$$

where $y$ is the lateral distance from the nozzle centerline, $h_{max}$ is the peak thickness, and $\sigma$ is the standard deviation, related to nozzle size, standoff, and powder jet divergence. The deposit thickness at the centerline per pass is approximately proportional to powder feed rate and DE, and inversely proportional to traverse speed:

$$h_{max} \propto \frac{\dot{m}_{p}\, DE}{v_t}$$

For overlapping parallel passes with step-over $s$, a uniform surface requires $s$ to be chosen relative to $\sigma$. A common rule of thumb is a step-over of about $1.5\sigma$ to $2\sigma$ for adequate uniformity. [Inference: the optimal value depends on the acceptable surface roughness and should be validated experimentally.]

#### Planning considerations

- **Nozzle orientation**: keep the nozzle normal to the local surface to maximize normal impact velocity and DE. Robot kinematics and nozzle size limit access to internal features.
- **Shadowing and geometric limits**: steep walls, sharp internal corners, and narrow grooves are hard to build. Sidewalls tend to slope, and **edge profiles** are rounded, so deposition is typically oversized and machined back.
- **Layer height control**: height per pass is adjusted via traverse speed and feed rate, and closed-loop correction may be used with a profile measurement.
- **Standoff maintenance**: as the deposit grows, standoff must be held constant by raising the nozzle.
- **Masks and fixtures**: masks define deposit boundaries for repair patches or selective coatings, and substrate rotation supports axisymmetric parts such as shafts and tubes.
- **Hybrid manufacturing**: deposition is combined with machining, so that CNC finishing produces final tolerances, or the part is built as a preform with near-net-shape tolerances.
- **Thermal management**: the process does not melt material, but the hot gas still heats the substrate. Thin sections are sensitive to heat input and distortion.

```mermaid
flowchart TD
    A[Part geometry / damage scan] --> B[Surface preparation<br/>degrease, grit blast, machine groove]
    B --> C[Material and parameter selection<br/>gas, pressure, temperature, powder]
    C --> D[Toolpath planning<br/>nozzle orientation, step-over, standoff]
    D --> E[Cold spray deposition]
    E --> F{In-process monitoring}
    F -->|Standoff or thickness drift| G[Adjust nozzle height<br/>or traverse speed]
    G --> E
    F -->|Parameters stable| H[Continue passes]
    H --> E
    E --> I[Heat treatment / HIP<br/>optional]
    I --> J[Machining and finishing]
    J --> K[Inspection<br/>NDT, hardness, adhesion]
```

### Applications

- **Repair and restoration**: dimensional restoration of worn, corroded, or damaged components (for example aerospace housings and gearbox parts, particularly magnesium and aluminum alloys), because there is no distortion from melting.
- **Corrosion and wear protection**: aluminum, zinc, and composite coatings on steel components, and nickel- or cobalt-based coatings for wear.
- **Thermal and electrical management**: copper deposits for heat spreaders, heat exchangers, and electrical contacts, including on ceramic or polymer surfaces with suitable bond layers.
- **Near-net-shape parts and preforms**: freestanding deposits, tubes, and billets, produced on a mandrel or substrate and then removed or machined.
- **Dissimilar material joining and cladding**: aluminum on steel, copper on aluminum, and similar combinations with minimal intermetallic growth.
- **Nuclear and oil and gas**: copper and tantalum cladding for containers and components, and local repairs of pipelines and tooling. [Unverified: specific commercial adoption varies by industry and region.]

### Defects and Mitigation

| Defect | Cause | Mitigation |
| --- | --- | --- |
| Low deposition efficiency | Particle velocity below $v_{cr}$, oxidized or oversized powder, high-strength material | Raise gas pressure and temperature, switch to helium or a mix, refine the powder |
| Porosity | Insufficient velocity, shadowing, poor particle packing, oblique angle | Optimize parameters, keep the nozzle normal, use HIP |
| Weak interparticle bonding | Low particle temperature or velocity, surface oxide | Increase gas temperature, use annealing or HIP, use clean powder |
| Poor substrate adhesion | Contaminated or smooth substrate, insufficient first-layer velocity | Grit blast and clean the substrate, preheat, and use a bond layer |
| Delamination and cracking | Accumulated residual stress, thick deposits, mismatch of thermal expansion | Limit thickness per pass, use interpass cooling or heat treatment, graded interlayers |
| Nozzle clogging | Particle adhesion at the nozzle wall | Lower temperature, polymer or cooled nozzles, better powder |
| Substrate erosion | Particle velocity above erosion limit or hard particles | Reduce velocity, add softer particles, and use an interlayer |
| Rough, wavy surface | Gaussian bead profile, coarse powder, large step-over | Reduce step-over, use finer powder, and plan for machining allowance |
| Oxygen or hydrogen pickup in reactive metals | Impurities in the gas or powder (for example titanium) | Use high-purity gas, store powder dry, check powder lots |
| Powder feed instability | Poor flowability, humidity, agglomeration | Dry and sieve powder, calibrate feeder, use consistent lots |

### Monitoring and Quality Control

- **In-flight particle diagnostics**: laser-based time-of-flight and imaging systems measure particle velocity and temperature distribution, which is the most direct indicator of whether particles exceed $v_{cr}$.
- **Gas measurements**: stagnation pressure and temperature, and gas flow rate, logged continuously, with pressure drops indicating nozzle wear or clogging.
- **Powder feed monitoring**: mass flow or weight-loss sensors, and checks on powder moisture and size distribution by lot.
- **Thermal imaging**: surface temperature of the substrate and deposit, for thermal management.
- **Profile measurement**: laser scanners to measure deposit height and surface profile between passes.
- **Post-process testing**: density by metallography or Archimedes method, hardness, adhesion or cohesion testing (for example pull-off per applicable standards), tensile and fatigue testing, electrical conductivity, and non-destructive evaluation, with test selection depending on part criticality.
- **Standards**: terminology follows ISO/ASTM 52900, and cold spray practice references include ASTM B964 (flowability of metal powders) and ASTM C633 (adhesion of thermal spray coatings), and specific cold spray additive standards that continue to develop. [Unverified: check currently published editions and any sector-specific qualification requirements.]

### Comparison with Other Directed Energy Deposition Processes

| Aspect | Cold spray | Laser DED (powder) | Arc-based wire DED | Electron beam wire DED |
| --- | --- | --- | --- | --- |
| Energy source | Kinetic (gas jet) | Laser | Electric arc | Electron beam |
| Feedstock state | Solid powder, no melting | Melted | Melted | Melted |
| Heat input to part | Low | High, localized | High | High |
| Typical deposition rate | Medium to high | Low to medium | High | High |
| Atmosphere | Open air with enclosure | Inert gas | Inert gas | Vacuum |
| Oxidation | Very low | Controlled | Controlled | Very low |
| Residual stress | Compressive (peening) typical | Tensile | Tensile | Tensile |
| Geometric accuracy | Lower, needs machining | Moderate to high | Lower | Lower |
| Materials | Ductile metals and composites | Wide, including high-strength alloys | Weldable wire alloys | Weldable wire alloys, reactive metals |
| Typical use | Repair, coating, preforms | Repair, cladding, complex shapes | Large structural parts | Large aerospace parts |

### Safety

- **High-pressure gas**: pressure vessels, regulators, hoses, and fittings must be rated for the working pressure, with relief devices and inspection. A ruptured hose or fitting can release a high-energy gas jet.
- **Noise**: the supersonic jet produces high noise levels, so hearing protection and an acoustic enclosure are required.
- **Powder hazards**: fine metal powders present inhalation hazards and, for reactive or fine powders (aluminum, magnesium, titanium), fire and explosion risk. Use dust extraction, grounding, appropriate extinguishing agents (Class D), and good housekeeping.
- **Asphyxiation**: inert gases such as nitrogen and helium displace oxygen in confined spaces, so ventilation and oxygen monitoring are needed in enclosures.
- **Hot surfaces and gas**: heaters, hoses, and nozzles operate at high temperature.
- **Jet impact and ejected particles**: the high-velocity jet and rebounding particles can cause injury, so the process should be run in an enclosed cell with interlocks, and operators should wear eye and face protection.

### Example

**Example**: estimate gas exit conditions, particle velocity, and critical velocity for a copper deposit sprayed with nitrogen.

Assumptions: nitrogen ($\gamma = 1.4$, $R_s = 296.8\ \mathrm{J/(kg\cdot K)}$), stagnation conditions $p_0 = 3\ \mathrm{MPa}$ and $T_0 = 773\ \mathrm{K}$ (500 °C), nozzle exit Mach number 3, diverging length 150 mm, a Mach number that increases linearly with distance along the diverging section, constant particle drag coefficient $C_D = 0.8$, copper particle diameter 25 µm, and density 8960 kg/m³. For the critical velocity: $\sigma_{TS} = 210\ \mathrm{MPa}$, $c_p = 385\ \mathrm{J/(kg\cdot K)}$, $T_m = 1356\ \mathrm{K}$, and an assumed impact temperature $T_i = 400\ \mathrm{K}$. The linear Mach profile and the constant $C_D$ are simplifications chosen for illustration.

```python
import math

# Gas: nitrogen, de Laval nozzle with assumed linear Mach profile in diverging section
gamma, R = 1.4, 296.8
p0, T0 = 3.0e6, 773.0          # stagnation pressure (Pa) and temperature (K)
M_e, L = 3.0, 0.150            # exit Mach number, diverging length (m)
Cd = 0.8                       # assumed constant drag coefficient
d_p, rho_p = 25e-6, 8960.0     # copper particle: diameter (m), density (kg/m^3)

def gas(M):
    f = 1 + 0.5*(gamma-1)*M**2
    T = T0/f
    p = p0/f**(gamma/(gamma-1))
    return T, p, p/(R*T), M*math.sqrt(gamma*R*T)   # T, p, rho, velocity

def area_ratio(M):
    return (1/M)*((2/(gamma+1))*(1+0.5*(gamma-1)*M**2))**((gamma+1)/(2*(gamma-1)))

# Particle integration (explicit time stepping)
dt, x, vp = 1e-7, 0.0, 0.0
while x < L:
    _, _, rho, vg = gas(1 + (M_e-1)*x/L)
    vp += 3*Cd*rho/(4*d_p*rho_p)*(vg-vp)*abs(vg-vp)*dt
    x += vp*dt

# Critical velocity (empirical, Schmidt-type)
F1, F2 = 1.2, 0.3
sigma, rho_c, cp, Tm, Ti, Tr = 210e6, 8960.0, 385.0, 1356.0, 400.0, 293.0
vcr = math.sqrt(4*F1*sigma*(1-(Ti-Tr)/(Tm-Tr))/rho_c + F2*cp*(Tm-Ti))

T_e, p_e, rho_e, v_e = gas(M_e)
print(f"Area ratio A_e/A*:  {area_ratio(M_e):.3f}")
print(f"Exit T:             {T_e:.1f} K")
print(f"Exit p:             {p_e/1e3:.1f} kPa")
print(f"Gas exit velocity:  {v_e:.0f} m/s")
print(f"Particle velocity:  {vp:.0f} m/s (ratio {vp/v_e:.2f})")
print(f"Critical velocity:  {vcr:.0f} m/s")
print(f"vp / vcr:           {vp/vcr:.2f}")
```

**Output**



```
Area ratio A_e/A*:  4.235
Exit T:             276.1 K
Exit p:             81.7 kPa
Gas exit velocity:  1016 m/s
Particle velocity:  591 m/s (ratio 0.58)
Critical velocity:  460 m/s
vp / vcr:           1.28
```

The particle reaches about 58% of the local gas velocity, because a 25 µm copper particle is dense and accelerates slowly over a 150 mm nozzle. The velocity ratio of about 1.28 suggests the particle is comfortably above the model critical velocity, so deposition should occur. The result ignores the bow shock at the substrate, particle heating, and the real nozzle contour, all of which change the impact velocity, and the model critical velocity is empirical. Measured deposition behavior will therefore differ, and the in-flight velocity should be verified with a particle diagnostic system.

**Conclusion**

Cold spray additive manufacturing offers a solid-state, high-rate route to build, repair, and coat metal components with very low oxidation, no melt-related defects, and typically compressive residual stress. Success depends on keeping particle impact velocity within the deposition window (above $v_{cr}$ and below the erosion limit), which is governed by gas type, pressure, temperature, nozzle design, particle size, and standoff. Its main limitations are lower geometric resolution, the need for ductile feedstock, as-sprayed deposits with limited ductility, and the cost of helium. Post-processing with heat treatment, HIP, and machining is often needed for structural parts.

**Related Topics**

- Critical velocity modeling and finite element simulation of particle impact
- Nozzle design, supersonic gas dynamics, and bow shock effects
- Low-pressure versus high-pressure cold spray systems
- Helium recovery and gas-saving strategies
- Metal-matrix composite and graded-material cold spray deposits
- Cold spray repair qualification for aerospace components
- Toolpath planning and robotic kinematics for cold spray
- Post-process heat treatment, HIP, and friction stir processing of cold spray deposits
- In-flight particle diagnostics and closed-loop process control
- Laser-assisted cold spray and other hybrid solid-state processes
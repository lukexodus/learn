## Laser Powder Bed Fusion Principles


### Scope and Terminology

**Laser Powder Bed Fusion (L-PBF)** builds metal parts layer by layer. A thin layer of metal powder (typically 20-60 µm) is spread over a build plate, and a focused laser beam selectively melts the cross-section of the part. The plate then lowers by one layer thickness, fresh powder is spread, and the cycle repeats until the part is complete. Each melt track solidifies within roughly a millisecond, so the process is a sequence of micro-welds in a controlled inert atmosphere.

The standardized term in ISO/ASTM 52900 is **laser-based powder bed fusion of metals (PBF-LB/M)**. Common synonyms and trade names include Selective Laser Melting (SLM), Direct Metal Laser Sintering (DMLS), Laser Beam Melting (LBM), and LaserCUSING. Despite the "sintering" in DMLS, modern machines fully melt the powder.

| Aspect | L-PBF (PBF-LB/M) | Electron beam PBF (PBF-EB/M) |
| --- | --- | --- |
| Energy source | Fiber laser, about 1070 nm | Electron beam, magnetically deflected |
| Atmosphere | Argon or nitrogen at near-ambient pressure | High vacuum with a small helium partial pressure |
| Bed temperature | Room temperature to about 200 °C typical (special systems higher) | Often 600-1000 °C depending on alloy |
| Typical layer thickness | 20-60 µm | 50-200 µm |
| Typical powder size | 15-45 µm or 20-63 µm | 45-106 µm |
| Residual stress | Higher | Lower |
| Surface finish | Smoother | Rougher |

**Key Points**

- L-PBF is a localized melting-and-rapid-solidification process. Melt pools are about 100 µm wide, last about a millisecond, and cool at roughly $10^5$-$10^7$ K/s.
- Part quality is governed by the interplay of laser power, scan speed, hatch spacing, layer thickness, powder quality, gas flow, scan strategy, and thermal management.
- Unlike polymer powder bed fusion, where the surrounding unfused powder supports overhangs, metal L-PBF needs support structures. They resist distortion from residual stress and conduct heat into the build plate.
- Typical defects are lack of fusion, keyhole porosity, balling, cracking, distortion, and spatter-related inclusions. Each has an identifiable cause in the process window.
- Quantitative values in this reference are representative. Behavior varies with machine, alloy, powder lot, and parameter set, and should be confirmed through qualification.

---

### Process Overview

#### End-to-End Workflow

```mermaid
flowchart TD
    A["Build planning: orientation, supports, nesting"] --> B["Slicing and scan-path generation"]
    B --> C["Machine preparation: plate leveling, powder loading, inert purge"]
    C --> D["Lower build plate by one layer thickness"]
    D --> E["Dose and recoat powder layer"]
    E --> F["Laser scans contours and hatch vectors"]
    F --> G["Gas flow removes fume and spatter"]
    G --> H{"More layers?"}
    H -->|Yes| D
    H -->|No| I["Controlled cool-down in inert atmosphere"]
    I --> J["Depowdering and powder recovery"]
    J --> K["Stress relief while attached to plate"]
    K --> L["Part removal and support removal"]
    L --> M["HIP, heat treatment, machining, surface finishing"]
    M --> N["Inspection and qualification"]
```

#### Machine Schematic

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 470" width="680" height="470" role="img">
<title>L-PBF Machine Schematic (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">L-PBF Machine Schematic (svg_diagram)</text>
<rect x="30" y="48" width="110" height="38" rx="4" fill="#ff922b" fill-opacity="0.35" stroke="#d9480f" stroke-width="1.5" />
<text x="85" y="71" text-anchor="middle" font-size="12" fill="currentColor">Fiber laser</text>
<line x1="140" y1="67" x2="338" y2="67" stroke="#d9480f" stroke-width="2.5" marker-end="url(#lpbfBeam)" />
<rect x="340" y="48" width="70" height="38" rx="4" fill="#4c6ef5" fill-opacity="0.3" stroke="#364fc7" stroke-width="1.5" />
<text x="375" y="64" text-anchor="middle" font-size="11" fill="currentColor">Galvo</text>
<text x="375" y="78" text-anchor="middle" font-size="11" fill="currentColor">scanner</text>
<line x1="375" y1="86" x2="375" y2="108" stroke="#d9480f" stroke-width="2.5" />
<ellipse cx="375" cy="118" rx="34" ry="8" fill="#74c0fc" fill-opacity="0.5" stroke="#1c7ed6" stroke-width="1.5" />
<text x="418" y="122" font-size="11" fill="currentColor">f-theta lens</text>
<line x1="375" y1="126" x2="375" y2="224" stroke="#d9480f" stroke-width="2.5" marker-end="url(#lpbfBeam)" />
<line x1="375" y1="126" x2="325" y2="224" stroke="#d9480f" stroke-width="1" stroke-dasharray="4 3" />
<line x1="375" y1="126" x2="425" y2="224" stroke="#d9480f" stroke-width="1" stroke-dasharray="4 3" />
<text x="330" y="176" text-anchor="end" font-size="11" fill="currentColor">Scanned laser beam</text>
<rect x="50" y="140" width="590" height="300" fill="none" stroke="#868e96" stroke-width="2" stroke-dasharray="6 4" />
<text x="60" y="158" font-size="11" fill="currentColor">Inert chamber (Ar or N2, low O2)</text>
<rect x="345" y="137" width="60" height="6" fill="#74c0fc" fill-opacity="0.6" stroke="#1c7ed6" />
<text x="338" y="156" text-anchor="end" font-size="10" fill="currentColor">Window</text>
<line x1="64" y1="205" x2="628" y2="205" stroke="#1c7ed6" stroke-width="2" marker-end="url(#lpbfGas)" />
<text x="66" y="196" font-size="11" fill="currentColor">Gas inlet</text>
<text x="628" y="196" text-anchor="end" font-size="11" fill="currentColor">Gas outlet to filter</text>
<line x1="50" y1="230" x2="640" y2="230" stroke="#868e96" stroke-width="1.5" />
<rect x="90" y="230" width="120" height="120" fill="#fcc419" fill-opacity="0.35" stroke="#868e96" />
<line x1="150" y1="398" x2="150" y2="354" stroke="#868e96" stroke-width="2.5" marker-end="url(#lpbfMove)" />
<text x="150" y="414" text-anchor="middle" font-size="11" fill="currentColor">Powder dispenser</text>
<text x="150" y="428" text-anchor="middle" font-size="10" fill="currentColor">(supply piston)</text>
<rect x="241" y="212" width="8" height="18" fill="#2b8a3e" />
<line x1="256" y1="222" x2="300" y2="222" stroke="#868e96" stroke-width="2" marker-end="url(#lpbfMove)" />
<text x="250" y="252" text-anchor="middle" font-size="11" fill="currentColor">Recoater</text>
<rect x="290" y="230" width="170" height="130" fill="#fcc419" fill-opacity="0.35" stroke="#868e96" />
<rect x="345" y="236" width="60" height="124" fill="#4c6ef5" fill-opacity="0.6" stroke="#364fc7" />
<text x="375" y="304" text-anchor="middle" font-size="12" fill="currentColor">Part</text>
<text x="310" y="300" text-anchor="middle" font-size="10" fill="currentColor">Powder</text>
<rect x="290" y="360" width="170" height="10" fill="#495057" />
<line x1="375" y1="372" x2="375" y2="408" stroke="#868e96" stroke-width="2.5" marker-end="url(#lpbfMove)" />
<text x="375" y="424" text-anchor="middle" font-size="11" fill="currentColor">Build plate on z-axis piston</text>
<rect x="520" y="230" width="90" height="130" fill="#fcc419" fill-opacity="0.35" stroke="#868e96" />
<text x="565" y="380" text-anchor="middle" font-size="11" fill="currentColor">Overflow</text>
<text x="565" y="394" text-anchor="middle" font-size="11" fill="currentColor">bin</text>

<text x="340" y="462" text-anchor="middle" font-size="11" fill="currentColor">Layer cycle: lower plate by t, raise supply piston, recoat, scan cross-section, repeat</text>

</svg>

---

### Machine Architecture

| Subsystem | Function | Typical characteristics (vary by machine) |
| --- | --- | --- |
| Laser source | Delivers energy | Ytterbium fiber laser, 1060-1080 nm, continuous wave or modulated; 200-1000 W per laser; large-format systems carry 4 to 12 or more lasers |
| Beam delivery | Shapes and steers the beam | Beam expander, two-axis galvanometer scanner, f-theta (flat-field) lens, optional dynamic focus; scan speeds up to several m/s |
| Spot size | Sets intensity and track width | About 50-100 µm (D4σ) for standard machines; smaller for fine features, larger for high-productivity modes |
| Build chamber | Holds atmosphere and bed | Argon (reactive alloys: Ti, Al, Ni) or nitrogen (some steels); oxygen typically held below about 0.1 vol % |
| Recoater | Spreads each powder layer | Steel or ceramic blade, soft silicone or rubber blade, carbon-fiber brush, or roller |
| Powder handling | Dosing and recovery | Supply piston or hopper dosing, overflow collection, sieving station, sometimes closed-loop handling |
| Build platform | Anchors part, conducts heat | Steel or alloy plate; heated to about 80-200 °C in standard systems, higher on specialized equipment |
| Gas flow system | Removes fume and spatter | Laminar cross-flow over the bed, recirculating filter loop; flow speeds of order 1-3 m/s [Unverified; machine-specific] |
| Filtration | Captures fine particulate | Pre-filters and fine filters; reactive-metal filter residue needs controlled passivation |
| Controls and monitoring | Process execution and observation | Power monitoring, oxygen sensors, bed cameras, optional melt pool sensors |

#### Beam Intensity

A Gaussian beam of power $P$ and $1/e^2$ radius $w$ has intensity profile

$$I(r)=\frac{2P}{\pi w^2}\exp\left(-\frac{2r^2}{w^2}\right),\qquad I_0=\frac{2P}{\pi w^2}$$

**Example:** $P=200$ W and $w=40$ µm give $I_0\approx8\times10^{6}$ W/cm². These intensities are enough to melt metal rapidly and, at slow scan speeds, to vaporize it. Some machines offer shaped profiles (top-hat, ring, or adjustable-mode beams) that lower peak intensity for a given power, reduce spatter, and permit higher-power operation.

#### Atmosphere and Gas Flow

- The inert gas prevents oxidation and nitriding of the melt, which matters most for titanium, aluminum, and nickel superalloys.
- Cross-flow carries away the **plume** (metal vapor and condensate) and **spatter** (ejected droplets). If plume remains over the scan path, it scatters and absorbs the beam and redeposits condensate, which causes inconsistent melting.
- Gas velocity is a tradeoff. Too little leaves residue on the bed. Too much entrains powder from the bed surface and creates local depletion.
- Parts near the gas outlet side commonly see more spatter fallout. Positioning, scan direction relative to gas flow, and part spacing all influence this.

---

### Laser–Material Interaction

#### Absorptivity

Only a fraction $A$ of the incident laser power is absorbed. Absorptivity depends on wavelength, temperature, surface state, angle of incidence, and whether the material is solid or powder. Approximate values at about 1 µm for flat solid metal at room temperature [Unverified; sources vary]:

| Metal | Approximate absorptivity (solid, ~1 µm) | Remarks |
| --- | --- | --- |
| Stainless steel / iron alloys | 0.3-0.4 | Standard, forgiving |
| Titanium alloys | 0.3-0.5 | Reactive; gas purity critical |
| Nickel alloys | 0.3-0.4 | Good laser coupling |
| Aluminum alloys | 0.05-0.15 | High reflectivity and thermal conductivity; needs higher power |
| Copper alloys | 0.03-0.10 | Very low IR absorption; green or blue lasers raise it substantially |
| Tungsten | 0.4-0.5 | High melting point challenge |

Powder beds absorb more than flat surfaces because of **multiple reflections** between particles, which trap light in the interparticle voids. Effective absorptivity of a powder bed for steels is often reported in the range of about 0.5-0.7, and it increases in keyhole mode because the keyhole acts as a cavity that traps light. Absorptivity also increases as the surface heats and oxidizes.

#### Heat Conduction Model

A moving point heat source on a semi-infinite body (the Rosenthal solution) gives a first-order picture of the temperature field:

$$T-T_0=\frac{A\,P}{2\pi k R}\exp\left[-\frac{v\,(R+\xi)}{2\alpha}\right]$$

where $T_0$ is the initial temperature, $k$ the thermal conductivity, $\alpha=k/(\rho c_p)$ the thermal diffusivity, $v$ the scan speed, $\xi=x-vt$ the coordinate along the scan direction relative to the beam, and $R=\sqrt{\xi^2+y^2+z^2}$ the distance from the source. The dimensionless **Péclet number**

$$Pe=\frac{v\,r_b}{\alpha}$$

with beam radius $r_b$ compares advection to conduction. At typical L-PBF speeds $Pe$ is of order 1-10, so melt pools are elongated and trail behind the beam.

Limitations: the point-source model assumes constant material properties, no convection, no latent heat, and a singular source, so it generally underpredicts melt pool size and misses keyholing. It is useful for trends and scaling, not design.

#### Conduction Mode vs. Keyhole Mode

| Feature | Conduction mode | Keyhole mode |
| --- | --- | --- |
| Power density | Lower | Higher; surface temperature approaches boiling |
| Melt pool shape | Shallow, wide, near semicircular | Deep, narrow, with a vapor depression |
| Absorptivity | Lower | Higher, due to cavity trapping |
| Stability | Stable | Depression can collapse, trapping gas |
| Typical outcome | Dense when overlap is adequate | Efficient fusion but risk of keyhole porosity |

A widely used dimensionless indicator is the **normalized enthalpy** (after King et al.), the ratio of the deposited specific enthalpy to the enthalpy at melting:

$$\frac{\Delta H}{h_s}=\frac{A\,P}{\rho\,h_s\sqrt{\pi\,\alpha\,v\,\sigma^{3}}}$$

with density $\rho$, beam radius $\sigma$, and specific enthalpy at melting $h_s$ (here taken as $c_p(T_m-T_0)+L_f$, where $T_m$ is the melting temperature and $L_f$ the latent heat of fusion). In the original work, values around $\pi$ marked the onset of melting and values above roughly 30 were associated with keyhole-mode melting [Unverified; the thresholds depend on how $h_s$, $\sigma$, and $A$ are defined, and on material].

#### Melt Pool Characteristics

| Quantity | Typical order of magnitude |
| --- | --- |
| Width | 80-200 µm |
| Depth | 30-150 µm (deeper in keyhole mode) |
| Length | 200-600 µm |
| Lifetime at a point | about 0.1-1 ms |
| Peak temperature | Above liquidus; near boiling point in keyhole mode |
| Thermal gradient $G$ | $10^6$-$10^7$ K/m |
| Cooling rate | $10^5$-$10^7$ K/s |
| Solidification velocity | about 0.1-1 m/s |

---

### Process Parameters and Energy Density

#### Primary Parameters

| Parameter | Symbol | Typical range (standard machines) | Main influence |
| --- | --- | --- | --- |
| Laser power | $P$ | 100-500 W (up to about 1 kW on some systems) | Melt pool depth and width, spatter |
| Scan speed | $v$ | 400-2000 mm/s | Melt pool length, build rate, balling |
| Hatch spacing | $h$ | 0.06-0.20 mm | Track overlap, lack of fusion |
| Layer thickness | $t$ | 20-60 µm (15-120 µm possible) | Build rate, resolution, powder requirements |
| Spot diameter | $D$ | 50-100 µm | Intensity, track width |
| Scan rotation between layers |  | 67°, 90°, or 45° commonly | Anisotropy, stress, density |
| Stripe or island width |  | 3-10 mm | Residual stress, defects at borders |
| Plate preheat |  | Room temperature to about 200 °C (higher on special systems) | Residual stress, cracking |
| Oxygen level |  | Below about 0.1 vol % typical | Oxidation, spatter |

#### Energy Density Metrics

$$E_l=\frac{P}{v},\qquad E_a=\frac{P}{v\,h},\qquad E_v=\frac{P}{v\,h\,t}$$

with linear ($E_l$, J/mm), areal ($E_a$, J/mm²), and volumetric ($E_v$, J/mm³) forms. The **volumetric build rate** per laser is

$$\dot V=v\,h\,t$$

**Example:** For 316L with $P=200$ W, $v=800$ mm/s, $h=0.11$ mm, and $t=0.03$ mm:

$$E_v=\frac{200}{800\times0.11\times0.03}\approx75.8\ \text{J/mm}^3,\qquad \dot V=2.64\ \text{mm}^3/\text{s}\approx9.5\ \text{cm}^3/\text{h}$$

**Caveat on $E_v$:** Volumetric energy density is a convenient comparison number, but it conflates parameters that act through different mechanisms. The same $E_v$ reached with high power and high speed can yield a keyhole pool, while low power and low speed can yield a stable conduction pool. $E_v$ ignores spot size, absorptivity, powder properties, and gas flow. Process windows should be mapped in power-speed space (and in hatch-layer space) rather than reduced to a single number.

#### Illustrative Parameter Classes by Alloy

| Alloy | Power (W) | Speed (mm/s) | Layer (µm) | Notes |
| --- | --- | --- | --- | --- |
| 316L stainless | 150-300 | 600-1100 | 20-50 | Forgiving; excellent starter alloy |
| Ti-6Al-4V | 150-400 | 800-1300 | 30-60 | Argon only; strict oxygen control |
| Inconel 718 | 200-400 | 700-1100 | 30-50 | Crack-sensitive; microsegregation |
| AlSi10Mg | 250-400 | 1000-1700 | 30-60 | High reflectivity; plate preheat common |
| Maraging 18Ni300 | 200-350 | 800-1200 | 30-50 | Good density; age hardening after build |
| CuCrZr / pure Cu | 400-1000 or green laser | 300-1000 | 20-50 | Very low IR absorption, high conductivity |

All values above are representative classes, not recommendations. Parameters depend on machine optics, powder size distribution, and target properties.

---

### Powder Bed Formation

#### Layer Thickness and Powder Size

The layer thickness must exceed the largest particles that can pass beneath the recoater, or particles drag, streak, and damage the layer. As a general guideline, the upper powder size cut (for example D90 or the sieve mesh) is kept at or below roughly 1-1.5× the layer thickness [Inference]. A 15-45 µm powder supports 30-40 µm layers, and 20-63 µm powder supports 40-60 µm layers. Fines (below about 10 µm) improve packing but worsen flowability through cohesion and increase oxygen content and fire risk.

#### Effective Powder Layer Thickness

A spread powder layer is not fully dense. With powder bed relative density $\phi$ (typically about 0.5-0.6 for gas-atomized spherical powder), a melted region shrinks. In steady state, each layer must add a solid thickness equal to $t$ (the plate step), so the local powder thickness over previously melted material is greater than nominal:

$$t_{eff}\approx\frac{t}{\phi}$$

**Example:** $t=30$ µm and $\phi=0.55$ give $t_{eff}\approx54.5$ µm. The laser must therefore melt about 55 µm of loose powder plus remelt part of the layer below. This is idealized (it assumes full densification and uniform spreading) but it explains why melt pool depth must substantially exceed the nominal layer thickness.

#### Powder Specifications

| Property | Typical specification or test | Why it matters |
| --- | --- | --- |
| Particle size distribution | Laser diffraction (ISO 13320), sieve analysis | Layer quality, packing, flowability |
| Morphology | SEM; sphericity, satellites | Spreadability |
| Flowability | Hall flow (ASTM B213), rotating drum, avalanche tests | Recoating uniformity |
| Apparent and tap density | ASTM B212, B527 | Bed density; Hausner ratio $H_R=\rho_{tap}/\rho_{app}$ (below about 1.25 generally indicates good flow) |
| Chemistry | ICP, inert gas fusion (O, N, H) | Meeting alloy specifications; oxygen pickup in reused Ti powder |
| Internal porosity | Metallography, CT | Argon-filled pores in gas-atomized powder transfer into the part |
| Moisture | Drying, Karl Fischer | Spatter, oxidation, flow |

Common production methods are inert gas atomization (including vacuum induction melting gas atomization, VIGA, and electrode induction melting gas atomization, EIGA), plasma atomization, and the plasma rotating electrode process (PREP). Atomization route affects satellites, hollow particles, and oxygen content.

#### Recoating

- **Hard blades** (steel, ceramic) give a precise layer but can crash into distorted or raised features.
- **Soft blades** (silicone, rubber, carbon-fiber brush) tolerate minor interference but wear and can leave streaks.
- **Rollers** can compact the bed but can also drag fines and tend to need more powder supply.
- Recoater interference arises from warping, super-elevated edges, or spatter on the bed. Orienting long, thin features at an angle to the recoater travel direction reduces peak contact forces.

#### Powder Reuse

Unmelted powder is recovered, sieved (commonly with 53-63 µm mesh for 15-45 µm powder), and reused or blended with virgin powder. Reuse changes oxygen content (notably in titanium), particle size distribution, morphology (spatter particles, agglomerates), and flowability. Reuse limits should be set by monitoring chemistry and properties against the applicable material specification, not by a fixed number of cycles.

---

### Scan Strategies

Scan strategy determines how the laser path covers each layer. It affects density, residual stress, anisotropy, surface quality, and spatter.

| Element | Description | Effect |
| --- | --- | --- |
| Hatch (fill) | Parallel vectors filling the interior | Core density and stress |
| Contour (border) | One or more passes along the part outline | Surface roughness, dimensional accuracy |
| Up-skin | Layers whose top surface is exposed | Smoother top surfaces; reduced porosity near surface |
| Down-skin | Layers over powder or unsupported regions | Lower energy reduces dross and sagging |
| Bidirectional / meander | Alternating vector direction | Higher productivity, more heat accumulation |
| Stripes | Strips of width 5-10 mm | Limits vector length, reduces stress |
| Island / checkerboard | Square islands scanned in random or sequenced order | Reduces stress accumulation; seams at borders need overlap |
| Layer rotation | Hatch direction rotated each layer, commonly 67° | Averages anisotropy, avoids repeated vector alignment |
| Scan order | Sequence of islands or parts | Manages heat accumulation and spatter |
| Inter-scan delays | Pauses between vectors or layers | Control interlayer temperature |
| Scan direction vs. gas flow | Scanning toward or away from the gas inlet | Spatter redeposition on unscanned areas |

Practical rules:

- Use different parameter sets for core, contour, up-skin, and down-skin regions.
- Where thin features are present, heat accumulation locally raises melt pool size, so power or speed must be adjusted by geometry.
- Overlap stripes or islands slightly to avoid lack of fusion at seams.

---

### Melt Pool Physics and Solidification

#### Fluid Flow and Instabilities

- **Marangoni convection:** Surface tension gradients along the melt surface drive flow with shear stress $\tau=\frac{\partial\gamma}{\partial T}\nabla_sT$. For many pure metals $\partial\gamma/\partial T<0$, so flow runs outward from the hot center, producing a wide, shallow pool. Surface-active elements such as oxygen and sulfur can reverse the sign and give inward flow and deeper pools. This is one reason that small chemistry differences between powder lots change melt pool shape.
- **Recoil pressure:** Evaporation exerts a reaction pressure on the melt surface that depresses it and forms the keyhole. A common form is

$$p_r\approx0.54\,p_0\exp\left[\frac{L_v\,(T_s-T_b)}{R\,T_s\,T_b}\right]$$

where $p_0$ is ambient pressure, $L_v$ the molar latent heat of vaporization, $T_s$ the surface temperature, $T_b$ the boiling temperature, and $R$ the gas constant. The exponential dependence on temperature explains why a small increase in power or decrease in speed can abruptly change the melt mode.

- **Plume and spatter:** Vapor jets entrain gas and nearby powder particles, creating a denuded zone beside each track and ejecting liquid and solid spatter. Spatter that lands on the bed can cause local lack of fusion or inclusions.
- **Balling and Rayleigh–Plateau instability:** A long, narrow liquid track breaks into spheres when its length-to-diameter ratio exceeds about $\pi$:

$$\frac{L}{D_{track}}>\pi$$

High scan speeds elongate the pool and promote balling, which produces rough tracks and disrupts the next layer. Humping (periodic bulges in the track) is a related high-speed phenomenon.

#### Solidification

Solidification morphology is governed by the local thermal gradient $G$ and solidification velocity $V_s$. The cooling rate is

$$\dot T=G\,V_s$$

and the solidification velocity at the trailing edge relates to scan speed through the angle $\theta$ between the scan direction and the normal to the solidification front:

$$V_s=v\cos\theta$$

- The ratio $G/V_s$ controls the morphology (planar, cellular, columnar dendritic, equiaxed) and the product $G\,V_s$ controls the scale.
- Cellular spacing scales approximately as $\lambda=a\,\dot T^{-n}$ with exponent $n$ near $1/3$ in many alloys and a fitted constant $a$ [empirical; material-dependent].
- Growth is **epitaxial**, continuing from the grains of the underlying layer or substrate, typically along ⟨100⟩ directions aligned with the maximum thermal gradient. This yields columnar grains that span many layers, often with crystallographic texture.
- Rapid cooling creates supersaturated solid solutions, fine cellular substructures, high dislocation density, and non-equilibrium phases.

| Alloy | Typical as-built microstructure |
| --- | --- |
| 316L | Austenite with sub-micron cellular substructure, dislocation networks, columnar grains |
| 17-4 PH | Martensite or retained austenite depending on atmosphere (nitrogen tends to promote more retained austenite than argon) |
| Ti-6Al-4V | Fine acicular α′ martensite within prior-β columnar grains |
| Inconel 718 | γ matrix with interdendritic segregation and Laves phase; needs homogenization and aging |
| AlSi10Mg | Fine Al cells surrounded by a eutectic Si network |
| Maraging steel | Martensitic with low carbon; hardens on aging |

Repeated reheating by later layers acts as an intrinsic heat treatment, so microstructure and hardness vary with build height and geometry.

---

### Thermal History and Residual Stress

Steep gradients create residual stress. In the **temperature gradient mechanism**, the hot surface layer expands but is constrained by cooler material below, so it yields in compression. On cooling it shrinks, and because it is attached to the substrate, it ends in tension at the top. An upper bound for the constrained thermal stress is

$$\sigma_{res}\le\min\left(\sigma_y(T),\ \frac{E\,\alpha_{th}\,\Delta T}{1-\nu}\right)$$

with elastic modulus $E$, thermal expansion coefficient $\alpha_{th}$, temperature change $\Delta T$, Poisson ratio $\nu$, and temperature-dependent yield strength $\sigma_y(T)$. In practice the yield term governs, so as-built residual stresses can approach the material's yield strength in some regions.

Consequences:

- **Distortion and warping** after the part is cut from the plate, because the stress equilibrates.
- **Plate delamination** and support fracture during the build.
- **Cracking** in crack-sensitive alloys.
- **Recoater collisions** from edge curl.
- **Reduced fatigue life** in the as-built state.

Mitigation:

- Plate preheating and smaller temperature gradients.
- Island or stripe scan strategies and layer rotation.
- Strong support structures with good thermal conductivity into the plate.
- Part orientation that avoids large flat areas parallel to the plate and long unsupported spans.
- **Stress relief heat treatment while the part is still attached to the plate**, before wire EDM or saw cutting.
- Simulation (inherent strain or thermo-mechanical models) to pre-compensate geometry.

Measurement methods include the contour method, X-ray and neutron diffraction, hole drilling, and bridge or cantilever distortion tests.

---

### Supports and Build Orientation

#### Why Metal L-PBF Needs Supports

Supports serve three functions:

1. **Anchoring** the part against distortion caused by residual stress.
2. **Heat conduction** into the build plate (important for overhangs that would otherwise overheat and sag).
3. **Mechanical support** for overhangs and low-angle surfaces.

A widely used rule is that surfaces inclined less than about 45° from the build plate (measured from the horizontal) need support, although the limit depends on alloy, parameters, and the quality required, and values from about 30° to 45° are used. Down-skin surfaces tend to have higher roughness and dross even when self-supporting.

#### Support Types

| Type | Characteristics |
| --- | --- |
| Block / solid | Strong anchoring, high material use, harder to remove |
| Cone / pin | Small contact area, easy to remove |
| Lattice / gyroid | Less material, good conduction, thinner structures |
| Tree | Minimal contact points for organic shapes |
| Thin wall / fin | Efficient heat paths; cut or machined off |

Supports are usually removed by wire EDM, machining, or manual breaking, then surfaces are finished.

#### Orientation Tradeoffs

| Factor | Effect |
| --- | --- |
| Build height | More layers means longer build time |
| Support volume | Affects material use, removal time, and surface finish under overhangs |
| Surface quality | Up-skin is smoother than vertical walls, which are smoother than down-skin |
| Anisotropy | Properties differ between XY and Z loading (see below) |
| Distortion | Orientation controls the cross-section per layer and stress buildup |
| Recoater interference | Avoid long thin edges parallel to recoater motion |
| Fatigue | Critical surfaces should avoid down-skin and support contact |

Typical design limits (illustrative, machine- and alloy-dependent): minimum self-supporting wall thickness about 0.3-0.5 mm, small unsupported holes limited to about 6-8 mm diameter, and small vertical holes under about 0.5 mm unreliable.

---

### Microstructure and Mechanical Properties

#### Representative Properties

Typical tensile properties vary with alloy, orientation, heat treatment, and surface finish. The following are approximate ranges for dense, well-processed material:

| Alloy / condition | Yield strength (MPa) | Ultimate strength (MPa) | Elongation (%) |
| --- | --- | --- | --- |
| 316L, as-built | 450-600 | 600-700 | 30-50 |
| Ti-6Al-4V, as-built | 950-1100 | 1050-1250 | 5-10 |
| Ti-6Al-4V, stress-relieved or HIPed | 850-1000 | 950-1100 | 10-18 |
| Inconel 718, as-built | 600-850 | 900-1100 | 20-30 |
| Inconel 718, solution + age | 1050-1250 | 1250-1450 | 12-20 |
| AlSi10Mg, as-built | 200-280 | 350-470 | 3-8 |
| AlSi10Mg, stress-relieved (~300 °C) | 150-250 | 280-380 | 8-15 |
| 18Ni300 maraging, aged | 1800-2000 | 1900-2100 | 3-8 |

These are illustrative only. Specification requirements are defined in material standards and by qualification.

#### Anisotropy

Columnar grains, crystallographic texture, and aligned defects (flat lack-of-fusion voids between layers) make properties orientation-dependent. Typically:

- Z-direction (build direction) specimens show lower ductility and sometimes lower strength where interlayer defects are present.
- Modulus is much less sensitive to orientation than ductility.
- Heat treatment and HIP reduce but do not always eliminate anisotropy, since grain structure may persist.

#### Surface and Fatigue

As-built surfaces are rough: roughly Ra 5-15 µm on side walls (illustrative), worse on down-skin. Partially fused particles, balling, and stair-stepping act as notches. Fatigue life of as-built parts is typically well below machined parts of the same material. Machining or polishing of critical surfaces and HIP for internal pores are standard routes to improving fatigue performance. HIP closes internal pores but does not close pores that are open to the surface.

---

### Defects and Their Causes

```mermaid
flowchart LR
    A["Laser power, speed, hatch, layer"] --> B["Melt pool size and stability"]
    P["Powder quality and bed density"] --> B
    G["Gas flow and atmosphere"] --> B
    B --> C{"Regime"}
    C -->|Too little energy| D["Lack of fusion, balling"]
    C -->|Balanced| E["Dense track, good overlap"]
    C -->|Too much energy| F["Keyhole pores, overheating, rough surface"]
    B --> H["Thermal gradients and cooling rate"]
    H --> I["Grain structure, phases, residual stress"]
    I --> J["Cracking, distortion, anisotropy"]
```

| Defect | Mechanism | Typical signature | Mitigation |
| --- | --- | --- | --- |
| Lack of fusion | Insufficient melt overlap or depth; spatter shadowing | Irregular voids, often with unmelted particles, aligned in layer planes | Raise energy, reduce hatch spacing, verify layer thickness, improve gas flow |
| Keyhole porosity | Collapse of a deep vapor depression traps gas | Round, deep pores at track bottoms or turnaround points | Reduce power or increase speed, ramp power at vector ends |
| Gas porosity | Gas trapped in powder particles or dissolved gas | Small spherical pores | Quality powder, dry powder, avoid hollow particles |
| Balling and humping | Rayleigh–Plateau-type instability at high speed | Rough, discontinuous tracks | Reduce speed, adjust power, improve wetting |
| Hot cracking (solidification or liquation) | Tensile strain acting on a semi-solid interdendritic film | Intergranular cracks in crack-sensitive alloys | Alloy modification, lower stress, preheating, tuned parameters |
| Strain-age cracking | Precipitation during heat treatment in constrained structure | Cracks after heat treatment (Ni superalloys) | Optimize heat-treatment sequence, stress relieve first |
| Delamination and support failure | Residual stress exceeds interlayer or support strength | Layer separation, plate detachment | Stronger supports, preheat, scan strategy |
| Warping | Residual stress release | Distortion after cutting | Stress relief on plate, orientation, compensation |
| Spatter-related defects | Ejected droplets land on bed | Local inclusions, lack of fusion | Gas flow, scan direction, cleaning |
| Dross on down-skin | Melt sinks into loose powder | Rough overhanging surfaces | Reduced down-skin energy, supports, orientation |
| Composition drift | Preferential evaporation of volatile elements (for example Mg, Zn, Al) | Lowered alloy content in the part | Parameter control, powder chemistry margins |
| Oxide and nitride inclusions | Oxygen pickup, poor gas purity | Brittle oxide films, reduced ductility | Lower oxygen, powder handling controls |
| Cross-contamination | Powders mixed between alloys | Unexpected phases, property loss | Dedicated hardware, cleaning procedures |
| Recoater streaks | Blade damage or particle drag | Linear surface features, uneven layers | Blade replacement, powder sieving |

---

### Process Window Development

A process window is the region of parameter space where the process reliably produces dense, defect-free material. A standard development sequence:

1. **Single tracks** on a plate or powder layer across a power-speed matrix. Inspect width, continuity, and cross-section depth.
2. **Single-layer pads or small multi-track coupons** to assess hatch overlap.
3. **Density cubes** (small blocks of varying parameters) measured by Archimedes, optical metallography, or micro-CT. Targets are often above 99.5% to 99.9% relative density, depending on application.
4. **Mechanical coupons** (tensile, fatigue, impact) in multiple orientations.
5. **Geometry-specific tuning**: thin walls, overhangs, small holes, contours, up-skin, down-skin.
6. **Reproducibility testing** across locations on the plate and across builds.
7. **Qualification** per the applicable standard and customer requirements.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>Power-Speed Process Map (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Power-Speed Process Map (svg_diagram)</text>
<polygon points="80,50 560,50 560,80 80,257" fill="#ff922b" fill-opacity="0.30" stroke="none" />
<polygon points="80,257 560,80 560,150 80,306" fill="#51cf66" fill-opacity="0.35" stroke="none" />
<polygon points="80,306 560,150 560,320 80,320" fill="#fa5252" fill-opacity="0.25" stroke="none" />
<line x1="80" y1="257" x2="560" y2="80" stroke="#868e96" stroke-width="1.5" />
<line x1="80" y1="306" x2="560" y2="150" stroke="#868e96" stroke-width="1.5" />
<line x1="80" y1="320" x2="400" y2="60" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="408" y="68" font-size="11" fill="currentColor">Constant Ev line (dashed)</text>
<line x1="80" y1="50" x2="80" y2="320" stroke="#868e96" stroke-width="2" />
<line x1="80" y1="320" x2="580" y2="320" stroke="#868e96" stroke-width="2" />

<text x="130" y="110" font-size="13" fill="currentColor">Keyhole porosity / overheating</text>

<text x="330" y="196" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Process window</text>

<text x="350" y="292" text-anchor="middle" font-size="13" fill="currentColor">Lack of fusion / unmelted powder</text>

<text x="330" y="352" text-anchor="middle" font-size="13" fill="currentColor">Scan speed v (low to high)</text>

<text x="30" y="185" text-anchor="middle" font-size="13" fill="currentColor" transform="rotate(-90 30 185)">Laser power P (low to high)</text>

<text x="320" y="380" text-anchor="middle" font-size="11" fill="currentColor">Qualitative map; boundaries depend on alloy, spot size, layer thickness, powder, and machine</text>

</svg>

The dashed constant-$E_v$ line passes through all three regimes. This is why a single energy density value does not define a safe parameter set.

#### Geometric Lack-of-Fusion Criterion

A simplified criterion (after Tang et al.) states that adjacent tracks and layers fully overlap when

$$\left(\frac{h}{W}\right)^2+\left(\frac{t}{D}\right)^2\le1$$

where $h$ is hatch spacing, $W$ the melt pool width, $t$ the layer thickness, and $D$ the melt pool depth. It is a geometric screening tool that depends on measured melt pool dimensions, and it ignores dynamic effects such as spatter and keyhole instability. A more conservative check substitutes the effective powder thickness $t_{eff}$ for $t$.

---

### Quantitative Screening Example

The script below computes energy density, build rate, normalized enthalpy, peak beam intensity, effective powder layer thickness, the lack-of-fusion index, a residual-stress upper bound, and build time. All inputs are illustrative assumptions (room-temperature properties are used for simplicity).

**Example**

```python
import math

def screen(name, P, v, h, t, rho, cp, k, Tm, Lf, A, D_um, T0=300.0):
    Ev = P / (v * h * t)                          # J/mm^3
    rate = v * h * t * 3.6                        # cm^3/h per laser
    alpha = k / (rho * cp)                        # m^2/s
    sigma = D_um * 1e-6 / 2                       # beam radius, m
    hs = cp * (Tm - T0) + Lf                      # J/kg
    dH = A * P / (rho * math.sqrt(math.pi * alpha * (v / 1000) * sigma ** 3))
    print(f"{name:<6} Ev={Ev:6.1f} J/mm3  rate={rate:5.1f} cm3/h  dH/hs={dH / hs:5.1f}")

# Name, P (W), v (mm/s), h (mm), t (mm), rho, cp, k, Tm (K), Lf (J/kg), A, spot (um)
screen("316L", 200, 800, 0.11, 0.03, 7900, 500, 20, 1700, 2.6e5, 0.40, 80)
screen("Ti64", 280, 1200, 0.14, 0.03, 4430, 610, 7, 1930, 2.9e5, 0.35, 80)

# Peak Gaussian intensity, w = 40 um (4e-3 cm)
I0 = 2 * 200 / (math.pi * (40e-4) ** 2)
print(f"Peak intensity (P=200 W, w=40 um) = {I0:.2e} W/cm2")

# Effective powder layer thickness in steady state
phi, t_nom = 0.55, 30.0
print(f"Steady-state powder layer thickness = {t_nom / phi:.1f} um "
      f"(nominal {t_nom:.0f} um, bed packing {phi})")

# Geometric lack-of-fusion check (316L, assumed measured melt pool)
W, D, t_um = 130.0, 80.0, 30.0
for hs_um in (110.0, 160.0):
    idx = (hs_um / W) ** 2 + (t_um / D) ** 2
    verdict = "OK" if idx <= 1 else "lack-of-fusion risk"
    print(f"h={hs_um:.0f} um -> index={idx:.3f} -> {verdict}")
h_max = W * math.sqrt(1 - (t_um / D) ** 2)
print(f"Max hatch spacing = {h_max:.1f} um")

# Residual stress upper bound (fully constrained thermal strain)
E, a_th, nu, dT, sy = 190e3, 16e-6, 0.30, 1000.0, 500.0   # MPa, 1/K, -, K, MPa
sig = E * a_th * dT / (1 - nu)
print(f"Fully constrained thermal stress = {sig:.0f} MPa -> bounded by yield (~{sy:.0f} MPa)")

# Build time: 50 mm tall, 5000 mm^2 layer area, 316L parameters
height, area, t_mm = 50.0, 5000.0, 0.03
v_s, h_s, t_recoat = 800.0, 0.11, 8.0
layers = math.ceil(height / t_mm)
t_scan = area / (h_s * v_s)                       # s per layer, one laser
for n in (1, 4):
    T = layers * (t_scan / n + t_recoat) / 3600
    print(f"{n} laser(s): {layers} layers, {T:.1f} h")
```

**Output**

```plaintext
316L   Ev=  75.8 J/mm3  rate=  9.5 cm3/h  dH/hs= 11.7
Ti64   Ev=  55.6 J/mm3  rate= 18.1 cm3/h  dH/hs= 21.8
Peak intensity (P=200 W, w=40 um) = 7.96e+06 W/cm2
Steady-state powder layer thickness = 54.5 um (nominal 30 um, bed packing 0.55)
h=110 um -> index=0.857 -> OK
h=160 um -> index=1.655 -> lack-of-fusion risk
Max hatch spacing = 120.5 um
Fully constrained thermal stress = 4343 MPa -> bounded by yield (~500 MPa)
1 laser(s): 1667 layers, 30.0 h
4 laser(s): 1667 layers, 10.3 h
```

Interpretation:

- Both parameter sets sit between melting onset and the roughly 30 threshold for keyhole mode, so they are consistent with conduction or transition-mode melting [Inference, given the threshold uncertainty noted earlier].
- Widening the hatch spacing from 110 µm to 160 µm pushes the same melt pool past full overlap, so lack of fusion is predicted. The maximum hatch spacing for the assumed melt pool is about 120 µm.
- The unconstrained thermal stress estimate is far above any realistic yield strength, so actual residual stress is yield-limited, which is why stress relief is standard practice.
- The four-laser case assumes ideal scaling with no overlap-zone penalty or load imbalance. Real gains are lower, and recoating time (8 s per layer here) becomes a larger fraction of the layer time as lasers are added.

#### Build Time and Throughput

$$T_{build}\approx N_L\left(t_{recoat}+\frac{A_{layer}}{n_L\,h\,v}\right),\qquad N_L=\frac{H}{t}$$

with number of layers $N_L$, part height $H$, recoating time $t_{recoat}$, layer scan area $A_{layer}$, and number of lasers $n_L$. Because $T_{build}$ scales with $H$ rather than with the number of parts, filling the plate in XY increases throughput per build, while taller builds increase time linearly. Typical effective rates for standard machines are on the order of 5-30 cm³/h per laser, and thick-layer, high-power configurations can be several times higher [Unverified; machine-specific].

---

### In-Situ Monitoring and Control

| Technique | What it measures | Typical use |
| --- | --- | --- |
| Layerwise optical imaging | Powder bed and fused layer images | Detect recoater streaks, short feeds, super-elevation |
| Coaxial melt pool photodiodes | Emission intensity through the scan optics | Detect power and focus drift, spatter, overheating |
| High-speed or thermal cameras | Melt pool size, shape, and temperature field | Research, process development |
| Off-axis infrared or thermal imaging | Layer thermal history | Heat accumulation and hot-spot detection |
| Acoustic emission | Sound from melting | Research; keyhole and defect detection |
| Laser power and focus monitors | Actual delivered power and spot | Machine calibration and drift |
| Oxygen and gas flow sensors | Atmosphere and flow stability | Protect against oxidation and flow loss |
| Plume or spatter imaging | Ejecta statistics | Gas-flow tuning, quality indices |

Monitoring data are typically used for flagging suspect layers or parts, supporting qualification arguments, and statistical process control. Closed-loop correction of defects in real time exists in limited forms and remains a developing area. Correlating monitoring signals with defects requires validation against destructive or CT data for each machine and alloy.

---

### Post-Processing Chain

| Step | Purpose | Typical notes |
| --- | --- | --- |
| Cool-down in chamber | Avoid oxidation and thermal shock | Duration depends on build mass and alloy |
| Depowdering | Remove loose powder | Compressed gas, vibration, ultrasonic; internal channels need access |
| Stress relief | Reduce residual stress before removal | Done on the plate; temperature and atmosphere are alloy-specific (for example, vacuum or inert atmosphere for titanium) |
| Part removal | Separate from plate | Wire EDM or band saw |
| Support removal | Free the part surface | Manual, machining, or EDM |
| Hot isostatic pressing (HIP) | Close internal porosity | Commonly high temperature at about 100 MPa for hours; Ti-6Al-4V often near 900-920 °C [Unverified; follow applicable specification] |
| Solution and aging, other heat treatments | Develop target microstructure | Alloy-specific, per standards such as ASTM F3301 and material specifications |
| Machining | Achieve tolerances and critical surfaces | Allowance for distortion and stock |
| Surface finishing | Reduce roughness | Bead blasting, tumbling, abrasive flow, chemical or electrochemical polishing |
| Non-destructive testing | Verify integrity | CT, ultrasonic, dye penetrant, dimensional metrology |

---

### Safety Considerations

Fine metal powders, inert gas, and high-power lasers create hazards that must be controlled by facility design, procedures, and training.

- **Combustible metal dust:** Fine powders of reactive metals (titanium, aluminum, magnesium, and others) can form explosible clouds and burn at very high temperatures. A **combustible dust** is any finely divided solid that can burn or explode when dispersed in air. Minimum ignition energies for fine reactive metal dusts can be very low, so electrostatic ignition control (bonding, grounding) is essential. Metal fires require extinguishing agents rated for combustible metals (Class D); water or ordinary extinguishers can worsen some metal fires.
- **Filter and residue handling:** Process filters collect fine, reactive particulate. They often require controlled passivation and approved disposal procedures.
- **Inert gas asphyxiation:** Argon is heavier than air and nitrogen displaces oxygen. Oxygen monitoring, ventilation, and procedures for entering enclosed spaces are required.
- **Laser radiation:** The enclosure and interlocks keep the machine at a low laser class in normal operation. Maintenance and interlock bypass create exposure risk and must be controlled.
- **Health:** Inhalation of metal powders (nickel, cobalt, chromium, beryllium-containing alloys) and skin contact need respiratory protection, gloves, and exposure monitoring.
- **Hot parts and powder:** Parts and powder remain hot after the build and need cool-down before handling.

Relevant references include ISO/ASTM 52931 (environmental, health, and safety general principles), ISO/ASTM 52938-1 (safety requirements for laser-based PBF machines for metals), and combustible-metal standards such as NFPA 484/NFPA 660 where adopted. Verify current editions and local regulations.

---

### Standards and Specifications

| Area | Examples (verify current editions) |
| --- | --- |
| Terminology and general | ISO/ASTM 52900 (terminology), ISO/ASTM 52910 (design guidance), ISO/ASTM 52920 (qualification principles) |
| Process and machine | ISO/ASTM 52904 (process practice for critical applications), ISO/ASTM 52941 (acceptance tests for laser metal PBF machines, aerospace) |
| Feedstock | ISO/ASTM 52907 (metal powder characterization), ASTM F3049 (powder characterization guide), ASTM B213, B212, B527 |
| Material specifications | ASTM F3184 (316L), ASTM F3055 (Inconel 718), ASTM F2924 and F3001 (Ti-6Al-4V and ELI), ASTM F3302 (titanium alloys), ASTM F3318 (AlSi10Mg) |
| Post-processing | ASTM F3301 (thermal post-processing of PBF metal parts) |
| Testing | ASTM F3122 (mechanical property evaluation guide), ASTM E8/E8M (tension), ASTM E466 (fatigue) |
| Safety | ISO/ASTM 52931, ISO/ASTM 52938-1 |

---

### Common Pitfalls

- Using volumetric energy density alone to compare parameter sets across machines or alloys.
- Reusing powder without monitoring oxygen, nitrogen, size distribution, and flowability.
- Ignoring gas-flow effects: parts placed in the spatter plume or scanned toward the gas inlet show more defects.
- Designing without regard for support and heat paths, which leads to distortion or failed overhangs.
- Removing parts from the plate before stress relief.
- Treating as-built density as sufficient for fatigue-critical parts without addressing surface condition and subsurface defects.
- Assuming that parameters qualified on a small cube transfer to thin walls, lattices, or large cross-sections.
- Neglecting laser and optics maintenance: power drift, focus shift, and contaminated windows change melt pool conditions silently.
- Cross-contaminating alloys through shared sieves, vacuum equipment, or recoater parts.
- Underestimating the safety demands of fine reactive powders and inert-gas systems.

---

**Conclusion**

Laser Powder Bed Fusion builds dense metal parts by repeatedly spreading thin powder layers and melting selected regions with a focused fiber laser in an inert atmosphere. Part quality depends on laser absorption, melt pool mode (conduction versus keyhole), track and layer overlap, powder bed formation, scan strategy, gas flow, and the thermal history that determines microstructure and residual stress. Defects such as lack of fusion, keyhole porosity, balling, cracking, and distortion all map to identifiable deviations from the process window, and mastering the process means mapping that window in power-speed-hatch-layer space, controlling powder and atmosphere, and designing supports and orientation around thermal behavior. Post-processing (stress relief, HIP, heat treatment, machining, and finishing) and rigorous safety practice complete the production chain. All numerical values in this reference are representative and must be confirmed through machine- and material-specific qualification.

**Related Topics**

- Metal powder feedstock production and characterization
- Melt pool modeling and simulation (finite element, computational fluid dynamics)
- Residual stress prediction and distortion compensation
- Alloy design and printability (crack susceptibility, Scheil analysis)
- Scan strategy optimization and multi-laser stitching
- In-situ monitoring, machine learning, and closed-loop control
- Support generation and design for L-PBF
- Heat treatment and HIP of additively manufactured metals
- Surface finishing and fatigue of L-PBF parts
- Qualification, certification, and statistical process control
- Electron beam powder bed fusion
- Metal powder handling and reactive dust safety
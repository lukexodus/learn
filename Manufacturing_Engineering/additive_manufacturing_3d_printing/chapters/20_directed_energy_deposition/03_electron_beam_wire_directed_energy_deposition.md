## Electron Beam Wire Directed Energy Deposition


### Overview

Electron Beam Wire Directed Energy Deposition (EB wire DED) is an additive manufacturing process in which a focused, magnetically steered electron beam melts a continuously fed metal wire together with a thin layer of the substrate or previous deposit. The process runs in a vacuum chamber. The molten pool solidifies behind the moving beam into a track, and tracks are stacked into layers and then into near-net-shape parts. ISO/ASTM 52900 places it in the Directed Energy Deposition category, defined as processes in which focused thermal energy fuses materials by melting them as they are deposited.

Common names include Electron Beam Additive Manufacturing (EBAM, a Sciaky trade name), Electron Beam Freeform Fabrication (EBF3, a NASA Langley program name), wire-fed electron beam DED, and EB-DED. Naming varies by vendor and institution.

Three neighboring processes are often confused with it:

- **Laser wire DED:** a laser, not an electron beam, melts the wire, usually under inert gas shielding.
- **Wire Arc Additive Manufacturing (WAAM):** an electric arc melts the wire, usually under shielding gas or in a local chamber.
- **Electron Beam Powder Bed Fusion (EB-PBF):** an electron beam in vacuum selectively melts a pre-spread powder layer, producing finer features at much smaller build sizes.

**Key Points**

- The feedstock is standard wire, so material utilization is very high, often close to 100 percent, and no metal powder is handled.
- Vacuum gives an inherently clean atmosphere, which suits reactive and refractory alloys such as titanium, tantalum, niobium, and zirconium. Oxygen and nitrogen pickup is limited by residual gas and wire surface condition rather than by shielding gas coverage.
- Electron beam power coupling is high and largely independent of surface reflectivity, unlike near-infrared laser coupling on aluminum and copper [Unverified: coupling depends on beam voltage, angle, and material].
- Beam power is high (several kW to tens of kW), and electromagnetic deflection coils can move the beam at very high speed. This lets one beam be shaped into an oscillating or multi-spot pattern that preheats the substrate, melts the wire, and widens the pool without moving mechanical parts.
- Deposition rates are high for a beam-based process, often a few kg/h up to roughly ten kg/h or more on large systems [Unverified: machine-dependent]. Resolution is coarse, on the order of centimeter-wide tracks, and as-built surfaces need machining.
- Vacuum removes convective cooling and shielding gas, so heat accumulation is governed by conduction and radiation.
- Volatile alloying elements evaporate from the pool under vacuum, shifting the deposit chemistry.
- The process generates X-rays (bremsstrahlung) when electrons strike metal, so the chamber needs radiation shielding and interlocks.
- Build volume is limited by the vacuum chamber, and capital and operating costs are high. The process therefore targets large, high-value parts where buy-to-fly savings justify the cost.

### Process Principle

An electron gun accelerates electrons through a high voltage and forms them into a beam. Focus and deflection coils shape and steer the beam onto the workpiece, where the electrons' kinetic energy converts to heat in a micrometer-scale surface layer. The resulting pool is fed by a wire entering at an angle, with the tip near the leading edge of the pool. The wire melts into the pool, and as the beam and workpiece move relative to each other, the trailing edge solidifies into a track.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="100%" role="img" aria-label="Electron beam wire DED system inside a vacuum chamber (svg_diagram)">
<title>Electron beam wire DED system in a vacuum chamber (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Electron beam wire DED in a vacuum chamber (svg_diagram)</text>
<rect x="40" y="40" width="620" height="340" rx="6" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="8 4" />
<text x="52" y="60" font-size="12" fill="currentColor">Vacuum chamber (X-ray shielded walls)</text>
<rect x="28" y="190" width="12" height="40" fill="#7F7F7F" fill-opacity="0.4" stroke="currentColor" />
<text x="48" y="214" font-size="11" fill="currentColor">To vacuum pumps</text>
<rect x="310" y="66" width="80" height="44" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" stroke-width="1.5" />
<rect x="332" y="110" width="36" height="70" fill="none" stroke="currentColor" />
<rect x="318" y="116" width="64" height="14" fill="#3B7DD8" fill-opacity="0.45" stroke="currentColor" />
<rect x="318" y="140" width="64" height="14" fill="#3B7DD8" fill-opacity="0.45" stroke="currentColor" />
<polygon points="342,180 358,180 350,297" fill="#D9534F" fill-opacity="0.5" />
<text x="402" y="92" font-size="12" fill="currentColor">Electron gun (cathode, grid, anode)</text>
<line x1="400" y1="89" x2="391" y2="89" stroke="currentColor" />
<text x="402" y="127" font-size="12" fill="currentColor">Focus coil</text>
<line x1="400" y1="124" x2="383" y2="123" stroke="currentColor" />
<text x="402" y="151" font-size="12" fill="currentColor">Deflection coil</text>
<line x1="400" y1="148" x2="383" y2="147" stroke="currentColor" />
<text x="300" y="232" text-anchor="end" font-size="12" fill="currentColor">Electron beam</text>
<line x1="303" y1="229" x2="343" y2="229" stroke="currentColor" />
<rect x="548" y="104" width="44" height="18" fill="#7F7F7F" fill-opacity="0.4" stroke="currentColor" />
<text x="500" y="96" font-size="12" fill="currentColor">Wire feeder and nozzle</text>
<line x1="570" y1="122" x2="436" y2="232" stroke="#7F7F7F" stroke-width="6" stroke-linecap="round" />
<line x1="436" y1="232" x2="358" y2="296" stroke="#E6A23C" stroke-width="3" />
<text x="480" y="244" font-size="12" fill="currentColor">Filler wire</text>
<line x1="478" y1="241" x2="432" y2="241" stroke="currentColor" />
<rect x="100" y="300" width="520" height="50" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" />
<text x="116" y="330" font-size="12" fill="currentColor">Substrate on motion table</text>
<rect x="130" y="284" width="200" height="16" rx="8" fill="#4F81BD" fill-opacity="0.55" stroke="currentColor" />
<text x="130" y="276" font-size="12" fill="currentColor">Deposited layers</text>
<ellipse cx="352" cy="297" rx="34" ry="11" fill="#D9534F" fill-opacity="0.7" stroke="currentColor" />
<ellipse cx="352" cy="308" rx="62" ry="22" fill="none" stroke="currentColor" stroke-dasharray="5 4" />
<text x="420" y="290" font-size="12" fill="currentColor">Melt pool</text>
<line x1="418" y1="287" x2="386" y2="294" stroke="currentColor" />
<line x1="470" y1="270" x2="560" y2="270" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="515" y="262" text-anchor="middle" font-size="12" fill="currentColor">Relative travel direction</text>
<text x="380" y="368" font-size="11" fill="currentColor">Dashed oval: heat-affected zone</text>
</svg>

```mermaid
flowchart TD
    A["CAD model or damaged-part scan"] --> B["Process planning: slicing, toolpath, wire-to-travel ratio, beam program"]
    B --> C["Load substrate, fixture, and wire; ground the workpiece and demagnetize fixtures"]
    C --> D["Pump down: gun and chamber vacuum"]
    D --> E["Beam on: conditioning, preheat pass, pool formation"]
    E --> F["Deposition: synchronized wire feed, beam deflection, and motion"]
    F --> G["Monitoring: pool video, height, temperature, beam current"]
    G -->|"Closed-loop correction"| F
    F -->|"Build complete"| H["Beam off, wire retract, controlled cool-down in vacuum"]
    H --> I["Vent, remove part, stress relief and heat treatment"]
    I --> J["Machining, finishing, inspection, qualification"]
```

### System Architecture

#### Electron Gun and Column

| Component | Function | Notes |
| --- | --- | --- |
| Cathode (emitter) | Thermionic source of electrons | Tungsten or tantalum filament or ribbon, or a lanthanum hexaboride (LaB$_6$) emitter; emission current rises steeply with temperature |
| Control electrode (grid, Wehnelt) | Controls beam current | Bias voltage on the grid throttles emission without changing accelerating voltage |
| Anode | Accelerates electrons | Held at ground or at a high potential difference from the cathode |
| Focus coil (magnetic lens) | Sets beam focus and spot size | Focus current changes the spot at the work plane |
| Deflection coils | Steer and shape the beam | Allow oscillation, rastering, and multi-spot patterns at kHz-class rates [Unverified: depends on amplifier bandwidth] |
| Alignment coils | Center the beam in the column | Reduces beam clipping and asymmetry |
| High-voltage supply | Provides accelerating voltage | Many EB welding and DED guns operate in the 30 to 150 kV range; 60 kV is common in wire DED [Unverified] |

Beam power is the product of accelerating voltage and beam current:

$$P_b = U_a I_b$$

For example, 60 kV and 150 mA give 9 kW. Large wire DED systems are reported at tens of kW [Unverified: confirm specifications for a given machine].

#### Vacuum System

- **Gun vacuum:** the gun region needs a high-vacuum or better environment to protect the cathode and avoid high-voltage breakdown, often differentially pumped from the work chamber [Unverified].
- **Work chamber:** pressures from roughly $10^{-3}$ to $10^{-1}$ Pa are commonly reported for EB wire DED [Unverified]. Lower pressure reduces oxidation and beam scattering but needs longer pump-down. Higher pressure increases scattering and gun-arcing risk.
- **Pumping train:** roughing pumps (rotary vane or dry scroll) bring the chamber down to a few Pa. Turbomolecular or diffusion pumps, often with cryopumps for water vapor, reach high vacuum.
- **Gas load:** a hot metal part and wire spools outgas water, hydrogen, and hydrocarbons, so pump-down and bake-out are part of the process cycle.
- **Residual gas monitoring:** vacuum gauges plus, on some systems, residual gas analyzers verify that oxygen and water partial pressures are low enough for reactive alloys.

#### Chamber and Shielding

The chamber is a large steel enclosure with viewports, feedthroughs, and radiation shielding. Metal-walled chambers of several meters in length have been reported for large EB DED systems [Unverified]. Components inside the chamber are exposed to radiated heat and metal vapor, so shielding plates protect optics, the gun column, and sensors, and windows are protected with sacrificial covers.

#### Wire Delivery

- **Spool location:** wire spools can be mounted inside the chamber. This avoids vacuum feedthroughs for moving wire, but the spools outgas and need cleaning and drying beforehand.
- **Wire diameter:** commonly about 1.6 to 3.2 mm, heavier than typical laser wire DED, to match the high power and large pool [Unverified: system-dependent].
- **Feeder and guide:** motor-driven feed rollers with an encoder maintain wire speed, and the guide tip sets position relative to the pool. Feed speed is synchronized with travel speed so that the wire-to-travel ratio is held constant through accelerations.
- **Multiple wires:** two or more wires may be fed at independent rates, supporting alloy blending or graded composition.
- **Electrical grounding:** wire, feeder, and workpiece must be grounded or at a known potential. Isolated metal accumulates charge from the beam, deflects it, and can discharge.

#### Beam Manipulation

The electromagnetic deflection coils can move the focal spot much faster than any mechanical axis, so one beam can act as a time-shared set of heat sources. Typical programmed patterns include a static spot, circular oscillation, line rastering, and multi-spot dwell patterns that allocate beam time to the wire tip, the leading pool edge, and the trailing pool or preheat zones.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240" width="100%" role="img" aria-label="Beam deflection patterns for electron beam wire DED, top view (svg_diagram)">
<title>Beam deflection patterns, top view (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Beam deflection patterns, top view (svg_diagram)</text>
<g transform="translate(20,40)">
<rect x="0" y="0" width="200" height="150" fill="#7F7F7F" fill-opacity="0.2" stroke="currentColor" />
<rect x="5" y="65" width="62" height="20" rx="10" fill="#4F81BD" fill-opacity="0.55" stroke="currentColor" />
<ellipse cx="90" cy="75" rx="26" ry="16" fill="#D9534F" fill-opacity="0.6" stroke="currentColor" />
<circle cx="90" cy="75" r="4" fill="#B22222" />
<line x1="190" y1="25" x2="115" y2="69" stroke="#7F7F7F" stroke-width="5" stroke-linecap="round" />
<line x1="20" y1="132" x2="75" y2="132" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead2)" />
<text x="100" y="128" font-size="11" fill="currentColor">Travel</text>
<text x="100" y="170" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Static focused spot</text>
<text x="100" y="188" text-anchor="middle" font-size="11" fill="currentColor">Narrow pool, high peak intensity</text>
</g>
<g transform="translate(240,40)">
<rect x="0" y="0" width="200" height="150" fill="#7F7F7F" fill-opacity="0.2" stroke="currentColor" />
<rect x="5" y="47" width="70" height="56" rx="28" fill="#4F81BD" fill-opacity="0.55" stroke="currentColor" />
<ellipse cx="90" cy="75" rx="44" ry="30" fill="#D9534F" fill-opacity="0.6" stroke="currentColor" />
<circle cx="90" cy="75" r="22" fill="none" stroke="#B22222" stroke-dasharray="4 3" />
<circle cx="112" cy="75" r="3" fill="#B22222" />
<circle cx="105.6" cy="90.6" r="3" fill="#B22222" />
<circle cx="90" cy="97" r="3" fill="#B22222" />
<circle cx="74.4" cy="90.6" r="3" fill="#B22222" />
<circle cx="68" cy="75" r="3" fill="#B22222" />
<circle cx="74.4" cy="59.4" r="3" fill="#B22222" />
<circle cx="90" cy="53" r="3" fill="#B22222" />
<circle cx="105.6" cy="59.4" r="3" fill="#B22222" />
<line x1="190" y1="25" x2="136" y2="62" stroke="#7F7F7F" stroke-width="5" stroke-linecap="round" />
<line x1="20" y1="132" x2="75" y2="132" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead2)" />
<text x="100" y="128" font-size="11" fill="currentColor">Travel</text>
<text x="100" y="170" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Circular oscillation</text>
<text x="100" y="188" text-anchor="middle" font-size="11" fill="currentColor">Wider, rounder pool</text>
</g>
<g transform="translate(460,40)">
<rect x="0" y="0" width="200" height="150" fill="#7F7F7F" fill-opacity="0.2" stroke="currentColor" />
<rect x="5" y="42" width="70" height="66" rx="30" fill="#4F81BD" fill-opacity="0.55" stroke="currentColor" />
<ellipse cx="90" cy="75" rx="40" ry="34" fill="#D9534F" fill-opacity="0.6" stroke="currentColor" />
<polyline points="62,56 118,56 62,66 118,66 62,76 118,76 62,86 118,86 62,94" fill="none" stroke="#B22222" stroke-width="1.5" />
<line x1="190" y1="25" x2="131" y2="68" stroke="#7F7F7F" stroke-width="5" stroke-linecap="round" />
<line x1="20" y1="132" x2="75" y2="132" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead2)" />
<text x="100" y="128" font-size="11" fill="currentColor">Travel</text>
<text x="100" y="170" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Line raster</text>
<text x="100" y="188" text-anchor="middle" font-size="11" fill="currentColor">Wide pool, more uniform heating</text>
</g>
</svg>

The pool shapes shown are schematic. Actual pool size depends on power, oscillation amplitude and frequency, travel speed, and wire feed rate.

#### Motion Systems

- **Moving table or gantry:** in several large systems the workpiece moves under a stationary gun, and the gun may also tilt, so the build volume is set by table travel and chamber size [Unverified: configuration varies].
- **Positioners:** tilt-rotate tables keep the deposition direction near the local surface normal, which helps with overhangs and curved preforms.
- **No robot arm in-chamber for most systems:** the beam source is fixed to the chamber, so freeform motion comes from the table, with the beam steered electromagnetically over a limited field.

#### Monitoring and Control

| Sensor | Measures | Use |
| --- | --- | --- |
| Video camera through shielded viewport | Pool shape, wire tip position | Operator observation, closed-loop width control |
| Pyrometer or infrared camera | Surface and interlayer temperature | Dwell control, power modulation |
| Laser line scanner or height probe | Layer height and profile | Z-increment correction, wire feed adjustment |
| Beam current and voltage monitors | Beam power stability | Detecting gun drift or arcing |
| Wire feed monitoring | Motor current, wire speed | Detecting stubbing and feed faults |
| Vacuum gauges and gas analyzers | Chamber pressure and composition | Verifying vacuum quality |
| Backscattered-electron or X-ray signals | Beam position and process events | Research and advanced control [Unverified: maturity varies] |

### Process Physics

#### Electron-Matter Interaction and Power Coupling

Electrons penetrate a short distance into the metal, losing energy through collisions, and a fraction are backscattered. The approximate electron range can be estimated with the Kanaya-Okayama formula:

$$R_{KO} = \frac{0.0276\,A\,E^{1.67}}{Z^{0.89}\,\rho}\ \mu\text{m}$$

where $E$ is the electron energy in keV, $A$ is atomic mass in g/mol, $Z$ is atomic number, and $\rho$ is density in g/cm$^3$. For 60 keV electrons in titanium the range is only about 18 micrometers. The beam therefore acts effectively as a surface heat source, and heat then conducts into the metal and the wire. Pool depth and shape are set by conduction, convection in the melt, and vapor recoil, not by electron penetration [Inference: deep-penetration "keyhole" behavior in EB welding occurs at much higher power density than typical DED].

Power coupling is the fraction of beam power that becomes heat in the workpiece:

$$P_{abs} = \eta_a P_b$$

Typical $\eta_a$ values for metals under EB welding conditions are high (roughly 0.8 to 0.95), though backscattering reduces coupling for high-atomic-number materials and at grazing incidence [Unverified: depends on voltage, angle, and material]. Coupling is largely independent of surface reflectivity, which is the practical reason EB processing handles aluminum and copper alloys better than a near-infrared laser does.

The mean power density at the work plane is:

$$q = \frac{4P_b}{\pi d_b^2}$$

where $d_b$ is the effective spot diameter. Focused EB welding spots reach very high power densities. DED typically uses defocused, oscillated, or rastered beams to make a wide, shallow pool [Unverified].

#### Effects of Vacuum on the Process

| Effect | Mechanism | Consequence |
| --- | --- | --- |
| No convective cooling | No surrounding gas | Hot parts cool by radiation and conduction only, so heat accumulation builds faster |
| Evaporation of volatile elements | No gas back-pressure | Depletion of elements such as aluminum, magnesium, zinc, and manganese from the pool |
| Reduced oxidation | Low oxygen partial pressure | Clean surfaces and metallurgical bonding, especially for reactive alloys |
| Hydrogen removal | Low hydrogen partial pressure | Reduced hydrogen content in some alloys [Inference: depends on alloy and starting hydrogen level] |
| Outgassing | Water and hydrocarbons desorb from hot surfaces | Pressure bursts, gun arcing, contamination if wire or parts are unclean |
| Metal vapor condensation | Vapor travels line of sight | Coating of shields, windows, and gun apertures |
| Beam scattering | Collisions with residual gas | Increases with pressure and working distance [Unverified: negligible at high vacuum] |

The evaporation flux of an element $i$ from the pool surface can be estimated with the Langmuir equation:

$$J_i = \alpha_v\,x_i\gamma_i\,p_i^{0}(T)\sqrt{\frac{M_i}{2\pi R_g T}}$$

where $J_i$ is the mass flux (kg m$^{-2}$ s$^{-1}$), $\alpha_v$ is the evaporation coefficient, $x_i$ is the mole fraction of element $i$ in the melt, $\gamma_i$ is its activity coefficient, $p_i^0(T)$ is the pure-element vapor pressure, $M_i$ is molar mass, $R_g$ is the gas constant, and $T$ is the surface temperature. Because vapor pressure rises exponentially with temperature, hot spots in the pool dominate losses. Wire chemistry is therefore sometimes adjusted upward in volatile elements to compensate, a practice that must be qualified for each alloy and process window [Unverified: application-specific].

#### Mass Balance and Track Geometry

The wire is a solid feedstock of known diameter $d_w$, so deposited volume is set by wire feed speed $v_w$ and travel speed $v$:

$$A_w = \frac{\pi d_w^2}{4}, \qquad A_{track} = \eta_m A_w \frac{v_w}{v} = \eta_m A_w R_f$$

where $\eta_m$ is the material utilization (close to 1 for wire, slightly lower with evaporation loss) and $R_f = v_w/v$ is the wire-to-travel ratio, the main geometric control variable. Approximating a single track as a parabolic cap of width $w$ and height $h$ gives:

$$h \approx \frac{3A_{track}}{2w}$$

The volume and mass deposition rates are:

$$\dot V = A_w v_w, \qquad \dot m = \rho A_w v_w$$

For a layer made of overlapping parallel tracks with center spacing $s$, the layer height is approximately $\Delta z \approx A_{track}/s$. A commonly used equal-area overlap model for parabolic tracks gives $s \approx \tfrac{2}{3}w$, and practical overlap is tuned experimentally [Inference].

#### Energy Balance

The minimum power to heat the wire from $T_0$ to melting and melt it is:

$$P_{melt} = \dot m\left[\bar c_p(T_m - T_0) + L_f\right]$$

where $\bar c_p$ is mean specific heat, $T_m$ is melting temperature, and $L_f$ is latent heat of fusion. Actual absorbed beam power is several times $P_{melt}$, because heat also forms and sustains the pool, melts substrate, conducts into the part and fixtures, is lost by radiation, and is spent on evaporation. The linear energy and specific energy are:

$$E_l = \frac{P_b}{v}, \qquad E_m = \frac{P_b}{\dot m}$$

The heat flux radiated from a hot surface in vacuum, with surface emissivity $\varepsilon$ and surrounding wall temperature $T_w$, is:

$$q_{rad} = \varepsilon\,\sigma\left(T^4 - T_w^4\right)$$

where $\sigma$ is the Stefan-Boltzmann constant. Radiation is the only surface cooling path in vacuum, so interlayer temperature is managed with dwell time, beam power reduction, or alternating deposition locations.

#### Wire Transfer Modes

Stable deposition requires the wire tip to stay in contact with the pool so that metal flows continuously into it. Three behaviors are commonly distinguished:

| Mode | Description | Typical cause | Result |
| --- | --- | --- | --- |
| Stubbing | The wire tip reaches solid, unmelted metal ahead of the pool and pushes against it | Too little heat for the feed speed, or the tip positioned ahead of the pool | Wire buckles or deflects, track is interrupted |
| Continuous liquid bridge | The tip stays in the pool and metal flows into it continuously | Balanced power, feed speed, and tip position | Smooth, repeatable tracks (target mode) |
| Droplet (globular) transfer | The tip melts above the pool and droplets fall intermittently | Too much heat on the wire, low feed speed, tip too far above the pool | Irregular beads, spatter, poor dimensional control |

```mermaid
flowchart TD
    A["Observe wire-pool interaction"] --> B{"Wire tip behavior"}
    B -->|"Hits unmelted solid ahead of pool"| C["Stubbing"]
    B -->|"Stays inside pool"| D["Continuous bridge: stable"]
    B -->|"Melts above pool, droplets fall"| E["Droplet transfer"]
    C --> C1["Raise beam power or reduce wire feed speed"]
    C --> C2["Move tip into leading edge of pool"]
    C --> C3["Add beam dwell on the wire tip or leading pool edge"]
    E --> E1["Raise wire feed speed or reduce beam time on the wire"]
    E --> E2["Lower tip toward pool surface"]
    D --> D1["Hold parameters, monitor height and temperature"]
```

Beam deflection offers an extra control: the beam can be programmed to dwell on the wire tip, the leading edge of the pool, or a preheat zone ahead of the pool, adjusting how heat splits between wire and substrate without changing overall power.

#### Thermal Field, Heat Accumulation, and Microstructure

Heat conducts from the pool into the substrate and previous layers. Large pools and slow cooling in vacuum lead to cooling rates generally lower than in laser-based DED, producing coarser microstructures and wider heat-affected zones [Inference: depends on power, travel speed, and part size]. As the part grows, interlayer temperature rises and the pool and track widen unless corrected by dwell times, power reduction, or deposit-location alternation.

Two local quantities set solidification morphology and scale: the thermal gradient $G$ at the liquidus and the solidification front velocity $R$. The ratio $G/R$ governs morphology (planar, cellular, columnar dendritic, equiaxed), and the product $G\cdot R$ is the cooling rate that governs scale. Primary dendrite arm spacing scales approximately as:

$$\lambda_1 \propto G^{-1/2}R^{-1/4}$$

[Inference: exponents are alloy- and model-dependent]. In titanium alloys, typical results include large columnar prior-beta grains growing across many layers, layer banding from reheating by subsequent layers, and direction-dependent properties.

#### Electromagnetic Effects

The beam is a stream of charged particles, so magnetic and electric fields deflect it. Common sources include residual magnetism in steel fixtures or substrates, ferromagnetic components near the beam path, and currents flowing through the workpiece, wire, and fixtures. Practical measures include demagnetizing parts, using non-magnetic fixtures, grounding wire and workpiece through low-resistance paths, and applying beam-position compensation.

### Process Parameters

| Parameter | Typical range | Primary effect |
| --- | --- | --- |
| Accelerating voltage | About 30 to 150 kV, commonly 60 kV | Beam penetration, X-ray emission, focusing behavior |
| Beam current | About tens of mA to several hundred mA | Beam power, pool size |
| Beam power | About 1 to 40 kW or more | Wire melting capacity, pool size, evaporation |
| Effective spot diameter (with oscillation) | About 2 to 10 mm | Pool width, power density |
| Deflection frequency | Hundreds of Hz to tens of kHz | Pattern uniformity, pool shape |
| Wire diameter | About 1.6 to 3.2 mm | Deposition rate, track size |
| Wire feed speed | About 0.5 to 10 m/min | Deposition rate, track area |
| Travel speed | About 2 to 20 mm/s | Heat input, track area, cooling rate |
| Wire-to-travel ratio $R_f$ | Often about 3 to 15 | Track cross-section area |
| Track width | About 5 to 20 mm | Resolution, overlap strategy |
| Layer height | About 1.5 to 5 mm | Build rate, surface waviness, stability |
| Overlap | About 30 to 50 percent of track width | Layer flatness, void risk |
| Chamber pressure | About $10^{-3}$ to $10^{-1}$ Pa | Oxidation, scattering, outgassing |
| Interlayer temperature or dwell | Seconds to minutes, or a target temperature | Heat accumulation, microstructure |
| Substrate preheat | Alloy-dependent, often hundreds of °C | Residual stress, wetting |

[Unverified: representative literature and vendor ranges that vary widely with machine, gun, and alloy. Use as screening values and confirm with trials.]

**Process window regimes**

| Regime | Typical cause | Observed result |
| --- | --- | --- |
| Insufficient energy | Low beam power or high wire speed | Stubbing, poor fusion, lack of fusion |
| Optimal window | Balanced power, wire speed, travel speed, tip position | Continuous bridge, dense, uniform tracks |
| Excess energy | High power or low speed | Droplet transfer, large pool, evaporation, sagging, distortion |
| Excess wire | High wire speed at fixed power | Tall narrow beads, voids, wire buckling |

### Feedstock and Materials

| Alloy family | Common wire examples | EB wire DED notes |
| --- | --- | --- |
| Titanium alloys | Ti-6Al-4V (ERTi-5), commercially pure titanium | Dominant application; vacuum prevents alpha case; aluminum loss to evaporation; columnar prior-beta grains |
| Refractory metals | Tantalum, niobium alloys, molybdenum alloys | Vacuum suits high melting point and oxidation sensitivity; limited wire availability; EB reaches the required temperatures [Unverified: maturity varies] |
| Zirconium and hafnium alloys | Zircaloy-type wires | Reactive alloys benefit from vacuum [Unverified: nuclear-grade qualification is demanding] |
| Nickel alloys | IN625, IN718 | IN625 deposits readily; IN718 shows segregation and Laves phase and needs heat treatment |
| Stainless steels | 304, 316L, 17-4PH | Workable; volatile elements such as manganese can evaporate; heat accumulation common in large builds |
| Aluminum alloys | 2219, 2319, other wires | Good coupling regardless of reflectivity; magnesium, zinc, and lithium evaporate; hydrogen porosity risk from wire surface contamination |
| Copper alloys | Oxygen-free copper, bronzes | High reflectivity does not limit electron absorption; high conductivity requires high power and preheat |
| Tool steels and hardfacing alloys | H13-type wire, cobalt-base wires | Cold cracking risk; preheat and tempering strategies |
| Dissimilar and graded builds | Two wires fed at controlled ratios | Compositional gradients; brittle intermetallics possible in some pairings |

**Feedstock considerations**

- **Surface condition:** drawing lubricants, oxide films, and moisture outgas in vacuum, causing pressure spikes, spatter, and porosity. Clean, dry wire stored in sealed packaging is standard practice.
- **Spool preparation:** in-chamber spools may need baking or extended pump-down to reduce outgassing.
- **Chemistry control:** evaporation loss means that deposit chemistry differs from wire chemistry for volatile elements, so chemistry verification of deposits is part of qualification.
- **Dimensional tolerance:** diameter variation changes volume fed per unit length.
- **Alloy availability:** only drawable alloys are available as wire, so some high-strength nickel superalloys and brittle intermetallics are limited compared with powder.
- **Cost:** wire is typically cheaper per kilogram than atomized powder, and nearly all of it ends up in the part.

### Toolpath and Build Strategy

- **Slicing:** planar layers are standard, with layer height set by wire feed and travel speed. Non-planar slicing is used on curved preforms.
- **Beam-on sequencing:** the beam is brought up first to form a pool, then the wire advances. Starting the wire early causes stubbing.
- **End sequence:** the wire stops and retracts slightly before the beam ramps down, to avoid freezing the wire into the solidifying pool.
- **Preheat passes:** a defocused or rastered beam can preheat the substrate or the previous layer before wire deposition. This improves wetting and reduces thermal gradients.
- **Contour and infill:** perimeter tracks define the outer shape and infill tracks fill the interior. Alternating raster direction between layers improves uniformity.
- **Walls:** a single-track wall has a width set by track width. Wider walls use beam oscillation, multiple tracks with overlap, or weaving.
- **Corners and turns:** deceleration changes heat input per unit length, so beam power or oscillation amplitude is modulated with speed. Wire feed is synchronized to travel speed so the cross-section stays consistent.
- **Start and stop points:** staggered between layers to avoid stacked humps.
- **Height control:** the Z-increment must match actual layer growth. Mismatch changes the working distance, beam focus, and wire tip position. Height sensing with adaptive correction keeps the process stable.
- **Overhangs:** limited to small angles from the build direction. Larger overhangs use part tilting, support structures, or hybrid machining.
- **Heat management:** dwell times, alternating deposition locations, and temperature-triggered pauses limit accumulation. Cooling in vacuum is slow, so this scheduling matters more than in gas-shielded processes.
- **Preform strategy:** deposits are often built onto a forged or machined plate that becomes part of the final component, so the substrate must be metallurgically compatible with the wire.

**Repair workflow**

1. Inspect and 3D scan the damaged component, checking that it fits within the vacuum chamber.
2. Define the repair volume and machine away damaged material, leaving smooth transitions.
3. Select a compatible wire, usually the base alloy or a matched composition.
4. Clean the component thoroughly, since contamination outgasses in vacuum.
5. Deposit with a small excess allowance, using preheat passes where needed.
6. Stress relieve or heat treat as the alloy and application require.
7. Machine to final dimensions and inspect.

### Defects and Mitigations

| Defect or symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Stubbing | Insufficient heat for feed speed, tip ahead of pool | Raise power, reduce feed speed, reposition tip, add beam dwell on the tip |
| Droplet transfer and spatter | Excess heat on wire, tip above pool | Lower tip, reduce beam time on wire, raise feed speed |
| Lack of fusion | Low energy, tall narrow beads, inadequate overlap | Raise power or lower speed, adjust overlap and $R_f$, preheat |
| Porosity | Wire surface contamination, moisture, hydrocarbons, hydrogen in aluminum | Clean and dry wire, longer pump-down, bake spools |
| Chemistry drift | Evaporation of volatile elements | Lower pool temperature, reduce beam intensity peaks, adjust wire composition [Unverified: process-specific] |
| Solidification or liquation cracking | Wide freezing range, restraint, segregation | Preheat, change wire composition, lower heat input, revise path |
| Strain-age cracking | Precipitation-hardening nickel alloys during heat treatment | Controlled heating schedules [Unverified: alloy-specific] |
| Cold cracking | Hard martensitic structures in tool steels | Preheat, interpass temperature control, tempering |
| Gun arcing or beam instability | Contamination, outgassing, high-voltage breakdown | Clean gun, improve vacuum, use arc-recovery power supplies, shield from vapor |
| Beam drift or deflection | Residual magnetism, charging, poor grounding | Demagnetize fixtures, improve grounding, use non-magnetic tooling |
| Geometry drift (wall widening, sagging) | Heat accumulation, Z-increment mismatch | Dwell times, power reduction, height feedback |
| Humps and craters at start and stop | Transient pool and wire conditions | Ramp beam and feed, stagger start points |
| Wire buckling or feed instability | Friction, long unsupported span, stubbing | Short free length, low-friction guide, feed monitoring |
| Vapor coating on shields and windows | Evaporation and spatter | Sacrificial covers, scheduled cleaning |
| Distortion and warping | Residual stress in large parts | Balanced deposition sequence, preheat, stiff substrate |

### Residual Stress and Distortion

Local heating and constrained cooling leave tensile residual stress near the top of the deposit. For fully constrained thermal contraction, the elastic upper bound is:

$$\sigma \approx E\alpha\Delta T$$

where $E$ is Young's modulus, $\alpha$ is the coefficient of thermal expansion, and $\Delta T$ is the temperature drop. Real stress cannot exceed local yield strength, which falls with temperature, so this expression is only an upper bound for illustration. Large EB-built parts are prone to distortion because of their size and the thick deposits.

**Mitigation**

- Preheat the substrate and hold a controlled interpass temperature, which the electron beam can do with defocused or rastered passes.
- Alternate deposition zones and directions so that stresses balance.
- Use thick, stiff substrates and keep the part clamped until stress relief.
- Apply stress relief heat treatment before cutting the part from the base plate.
- Use a symmetric build sequence on plates, depositing on both sides when the geometry allows [Unverified: geometry-dependent].

### Post-Processing

- **Cool-down and venting:** parts cool in vacuum, and venting while hot can oxidize surfaces, so parts are cooled below a threshold set by the alloy before venting.
- **Stress relief:** typically performed before removing the part from the base plate and before machining that would release stress.
- **Hot isostatic pressing (HIP):** closes internal porosity and lack-of-fusion voids not connected to the surface.
- **Heat treatment:** annealing, solution and aging, or tempering as alloy and application require. Schedules must be validated on the as-deposited microstructure, which differs from wrought material.
- **Machining:** as-built surfaces are wavy and tracks are wide, so machining allowances of several millimeters per surface are typical [Unverified: depends on part size and process stability].
- **Surface finishing:** polishing, peening, or chemical treatments on functional surfaces.
- **Inspection:** dimensional scanning, dye-penetrant, radiography, ultrasonic testing, and metallography. CT of very large parts is limited by size.

### Applications

| Application | Description | Why EB wire DED fits |
| --- | --- | --- |
| Large titanium aerospace structures | Frames, bulkheads, wing and fuselage fittings | Vacuum suits titanium, high deposition rate, large envelopes, lower buy-to-fly ratio than forging |
| Space and in-space manufacturing research | Structural elements fabricated in microgravity or on orbit | Wire feedstock is compact and safe; EB suits vacuum environments [Unverified: demonstrations are experimental] |
| Feature addition to forgings and plates | Ribs, bosses, and flanges built onto preforms | Reduces machining waste |
| Repair and remanufacturing | Large tools, dies, and components | Adds only the missing material |
| Refractory and reactive alloy parts | Tantalum, niobium, zirconium components | Vacuum atmosphere and high melting capability |
| Nuclear, fusion, and energy components | Large components in specialized alloys | Material cleanliness, large sizes [Unverified: qualification-heavy] |
| Graded and dissimilar structures | Composition varied along the build | Dual-wire feeding allows compositional change |
| Cladding and overlays | Wear- and corrosion-resistant layers | Metallurgical bond, controlled dilution |

The key economic metric is the **buy-to-fly ratio**:

$$BTF = \frac{m_{feedstock}}{m_{final}}$$

where $m_{feedstock}$ is the mass of raw material purchased and $m_{final}$ is the mass of the finished part. A large forged titanium part may need a billet many times heavier than the final component, while a near-net-shape deposit may need only slightly more than the final mass, plus the preform [Unverified: ratios vary widely by part geometry]. This difference drives interest in EB wire DED for expensive alloys.

### Process Comparison

| Criterion | EB wire DED | Laser wire DED | WAAM | Laser powder DED | EB-PBF |
| --- | --- | --- | --- | --- | --- |
| Feedstock | Wire | Wire | Wire | Powder | Powder |
| Heat source | Electron beam | Laser | Electric arc | Laser | Electron beam |
| Atmosphere | Vacuum | Inert gas or chamber | Shielding gas or chamber | Inert gas or chamber | Vacuum with helium bleed |
| Material utilization | Very high | Very high | Very high | Moderate | High with powder recycling |
| Deposition rate | High | Moderate | High | Moderate | Low to moderate |
| Feature resolution | Coarse (centimeter-scale tracks) | Millimeter scale | Coarse | Millimeter scale | Fine |
| As-built surface | Wavy, needs machining | Wavy | Roughest | Rough | Rough but finer |
| Reflective alloy handling (Al, Cu) | Good coupling | Difficult at near-infrared | Workable | Difficult at near-infrared | Workable |
| Reactive alloy handling | Excellent | Needs inert chamber | Needs inert chamber | Needs inert chamber | Excellent |
| Volatile element loss | Significant | Low | Low | Low | Moderate |
| Build size | Large, limited by vacuum chamber | Large | Very large | Large | Small |
| Capital cost | High | Moderate to high | Lower | High | High |
| X-ray hazard | Yes | No | No | No | Yes |

Rankings are generalizations and vary by machine, alloy, and parameters.

### Qualification and Standards

| Standard or guide | Scope |
| --- | --- |
| ISO/ASTM 52900 | General additive manufacturing terminology and process categories |
| ASTM F3187 | Guide for directed energy deposition of metals |
| AWS D20.1 | Specification for fabrication of metal components using additive manufacturing |
| NASA-STD-6030 | Additive manufacturing requirements for spaceflight systems |
| AWS A5 filler metal specifications (e.g., A5.16 titanium, A5.14 nickel) | Wire chemistry and classification |
| ISO 14744 series | Acceptance inspection of electron beam welding machines, relevant to gun and power-supply characterization |

[Unverified: confirm current editions and applicability for your industry and customer.]

Typical qualification covers frozen parameter sets, wire lot and chemistry traceability, vacuum and gun performance records, machine calibration, witness coupons built with parts, mechanical testing in several orientations, chemistry checks (including volatile elements, oxygen, nitrogen, and hydrogen), microstructure and porosity evaluation, and nondestructive testing of finished parts.

### Safety

- **Ionizing radiation:** electrons striking metal produce X-rays (bremsstrahlung). Chamber walls, viewports (leaded glass), and door interlocks provide shielding, and radiation surveys verify it. Follow the applicable regulatory framework for radiation-producing equipment.
- **High voltage:** the gun and its supply operate at tens of kV or higher, with lethal energy storage in capacitors. Follow lockout and discharge procedures, and keep interlocks active.
- **Vacuum hazards:** large chambers carry implosion and door-force risks. Vent only through designed paths, and keep viewports rated.
- **Metal vapor and dust:** vapor condenses on chamber surfaces as fine particles. Titanium and aluminum fines can burn, so clean with approved methods and keep Class D extinguishing media available. Wear respiratory protection when opening chambers after runs.
- **Cryogenic and cooling systems:** gun and column are water cooled, and cryopumps contain compressed gases and low-temperature surfaces.
- **Wire handling:** cut wire ends are sharp, and feeders have pinch points.
- **Hot parts:** parts remain hot for long periods in vacuum, so allow cooling before venting and handling.
- **Asphyxiation risk:** venting gases such as argon or nitrogen can displace oxygen in enclosed spaces, so use oxygen monitoring where appropriate.

### Worked Calculation

The script estimates beam power, power density, electron range, wire track geometry, deposition rate, melt power, energy per kilogram, radiative flux, and buy-to-fly ratio for a representative Ti-6Al-4V EB wire DED setup. It is an illustrative first-order sketch. Real behavior varies with machine, gun, wire, and vacuum conditions.

**Example**

```python
import math

SIGMA = 5.670374e-8  # Stefan-Boltzmann constant, W/(m^2 K^4)


def beam_metrics(voltage_kv, current_a, eff_diameter_mm):
    power_w = voltage_kv * 1000.0 * current_a
    area_mm2 = math.pi * eff_diameter_mm ** 2 / 4.0
    return power_w, power_w / area_mm2


def kanaya_okayama_um(energy_kev, atomic_mass, z, density_g_cm3):
    return 0.0276 * atomic_mass * energy_kev ** 1.67 / (z ** 0.89 * density_g_cm3)


def wire_track(d_wire_mm, wire_speed_mm_s, travel_mm_s, width_mm, density_g_cm3):
    wire_area = math.pi * d_wire_mm ** 2 / 4.0               # mm^2
    ratio = wire_speed_mm_s / travel_mm_s                    # wire-to-travel ratio
    area = wire_area * ratio                                 # mm^2
    height = 3.0 * area / (2.0 * width_mm)                   # mm, parabolic cap
    vol_cm3_h = wire_area * wire_speed_mm_s * 3.6            # 1 mm^3/s = 3.6 cm^3/h
    mass_g_h = vol_cm3_h * density_g_cm3
    return wire_area, ratio, area, height, vol_cm3_h, mass_g_h


def melt_power_w(mass_g_h, cp_j_kg_k, t_melt_c, t0_c, latent_j_kg):
    mdot_kg_s = mass_g_h / 3600.0 / 1000.0
    return mdot_kg_s * (cp_j_kg_k * (t_melt_c - t0_c) + latent_j_kg)


def radiative_flux_w_m2(emissivity, t_surface_k, t_wall_k):
    return emissivity * SIGMA * (t_surface_k ** 4 - t_wall_k ** 4)


if __name__ == "__main__":
    U_KV, I_A, D_BEAM = 60.0, 0.150, 4.0          # kV, A, effective spot (mm)
    D_W, V_W, V, W = 2.0, 50.0, 8.0, 10.0         # wire mm, wire mm/s, travel mm/s, track width mm
    RHO = 4.43                                    # g/cm^3, Ti-6Al-4V
    ETA_A = 0.85                                  # assumed beam power coupling

    p_beam, q = beam_metrics(U_KV, I_A, D_BEAM)
    r_ko = kanaya_okayama_um(U_KV, atomic_mass=47.87, z=22, density_g_cm3=RHO)
    a_w, ratio, area, h, vol_h, mass_h = wire_track(D_W, V_W, V, W, RHO)
    p_melt = melt_power_w(mass_h, 700.0, 1650.0, 25.0, 290000.0)
    p_abs = ETA_A * p_beam

    print(f"Beam power:               {p_beam:.0f} W")
    print(f"Mean power density:       {q:.0f} W/mm^2 (effective {D_BEAM:.1f} mm spot)")
    print(f"Electron range (Ti):      {r_ko:.1f} um")
    print(f"Wire cross-section:       {a_w:.3f} mm^2")
    print(f"Wire-to-travel ratio:     {ratio:.2f}")
    print(f"Track area:               {area:.3f} mm^2")
    print(f"Track height (parabolic): {h:.3f} mm")
    print(f"Volume deposition rate:   {vol_h:.2f} cm^3/h")
    print(f"Mass deposition rate:     {mass_h:.1f} g/h")
    print(f"Min. melt power (wire):   {p_melt:.0f} W")
    print(f"Absorbed beam power:      {p_abs:.0f} W")
    print(f"Wire-melting fraction:    {100.0 * p_melt / p_abs:.1f} %")
    print(f"Linear energy (beam):     {p_beam / V:.0f} J/mm")
    print(f"Specific energy:          {p_beam / 1000.0 / (mass_h / 1000.0):.2f} kWh/kg")
    print(f"Time to deposit 20 kg:    {20000.0 / mass_h:.2f} h")
    q_rad = radiative_flux_w_m2(0.3, 1200.0, 300.0)
    print(f"Radiative flux at 1200 K: {q_rad / 1000.0:.1f} kW/m^2")

    final_kg, deposit_kg, forging_kg = 15.0, 22.0, 150.0
    print(f"Buy-to-fly ratio:         {deposit_kg / final_kg:.2f} (forging route: {forging_kg / final_kg:.2f})")
```

**Output** (illustrative; the last digit may differ slightly by platform)

```plaintext
Beam power:               9000 W
Mean power density:       716 W/mm^2 (effective 4.0 mm spot)
Electron range (Ti):      17.8 um
Wire cross-section:       3.142 mm^2
Wire-to-travel ratio:     6.25
Track area:               19.635 mm^2
Track height (parabolic): 2.945 mm
Volume deposition rate:   565.49 cm^3/h
Mass deposition rate:     2505.1 g/h
Min. melt power (wire):   993 W
Absorbed beam power:      7650 W
Wire-melting fraction:    13.0 %
Linear energy (beam):     1125 J/mm
Specific energy:          3.59 kWh/kg
Time to deposit 20 kg:    7.98 h
Radiative flux at 1200 K: 35.1 kW/m^2
Buy-to-fly ratio:         1.47 (forging route: 10.00)
```

**Practical notes**

- The wire-melting fraction (about 13 percent) shows that most absorbed beam power goes into forming and maintaining the pool, heating the substrate, and compensating for losses. It is not wasted in a simple sense, but it is why heat accumulation is a central issue in large builds.
- The electron range of about 18 micrometers confirms that the beam acts as a surface heat source. Pool depth is controlled by conduction and fluid flow.
- The coupling (0.85), emissivity (0.3), track width (10 mm), thermophysical values, and part masses are assumed. Calibrate against measured tracks and real parts.
- The deposition time ignores travel moves, dwell times, preheat passes, pump-down, and cool-down, which add substantially to real cycle time.
- The parabolic height estimate describes a single isolated track. Stacked layers need the overlap-based layer height $A_{track}/s$ and sensor feedback.

### Parameter Influence Map

```mermaid
flowchart LR
    U["Accelerating voltage"] --> PB["Beam power"]
    I["Beam current"] --> PB
    PB --> HI["Heat input and pool size"]
    DEF["Deflection pattern and focus"] --> HI
    V["Travel speed"] --> HI
    V --> RF["Wire-to-travel ratio"]
    WF["Wire feed speed"] --> RF
    RF --> AT["Track cross-section area"]
    HI --> TR["Wire transfer stability"]
    WF --> TR
    TP["Wire tip position and angle"] --> TR
    AT --> GEO["Track height and width"]
    HI --> GEO
    HI --> EV["Pool temperature and evaporation"]
    EV --> CH["Deposit chemistry"]
    HI --> TG["Thermal gradient and solidification rate"]
    TG --> MS["Microstructure and anisotropy"]
    VAC["Vacuum quality and wire cleanliness"] --> PO["Porosity and contamination"]
    TR --> Q["Bond quality and defects"]
    GEO --> Q
    MS --> Q
    CH --> Q
    PO --> Q
```

**Conclusion**

Electron Beam Wire DED builds large metal parts by feeding wire into a pool melted by a magnetically steered electron beam in vacuum. Its strengths are very high material utilization, a clean environment for titanium and other reactive and refractory alloys, efficient power coupling on reflective alloys, high deposition rates, and flexible beam shaping through electromagnetic deflection. Its limits are coarse resolution and wavy as-built surfaces, vacuum chamber size and cost, evaporation of volatile alloying elements, slow radiative cooling that makes heat accumulation and distortion central concerns, and the need for X-ray shielding and high-voltage safety systems. Reliable results rely on a stable wire-pool interaction, controlled interlayer temperature, clean wire and vacuum conditions, post-build stress relief and heat treatment, machining, and thorough qualification.

**Related Topics**

- Laser wire DED and hot wire laser cladding
- Wire Arc Additive Manufacturing (WAAM)
- Laser powder DED and powder catchment efficiency
- Electron Beam Powder Bed Fusion (EB-PBF)
- Electron gun design, beam optics, and deflection control
- Vacuum system design and outgassing management
- Evaporation of alloying elements under vacuum
- Interlayer temperature control and heat accumulation
- Residual stress measurement and distortion prediction
- Titanium alloy microstructure, prior-beta grains, and heat treatment
- Buy-to-fly analysis and hybrid forging-plus-deposition design
- Radiation safety for electron beam equipment
- Qualification and nondestructive testing of DED parts
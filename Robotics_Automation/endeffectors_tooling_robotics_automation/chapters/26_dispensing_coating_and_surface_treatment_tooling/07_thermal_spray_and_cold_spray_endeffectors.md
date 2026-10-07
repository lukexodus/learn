## Thermal Spray and Cold Spray End-Effectors


### Overview

**Thermal spray** is a family of coating processes in which feedstock material (powder, wire, or rod) is heated to a molten or semi-molten state, accelerated in a gas stream, and propelled against a prepared substrate, where the particles flatten into thin lamellae called **splats** and build a layered coating. **Cold spray** (cold gas dynamic spraying) is a related solid-state process: powder particles are accelerated to high velocity in a supersonic gas jet at temperatures well below the particle melting point, and bond to the substrate through severe plastic deformation on impact.

In a robotic cell, the **end-effector** is the spray gun or torch together with its mounting, utility connections (gases, powder feed, cooling water, electrical power), shielding, sensors, and any auxiliary devices such as cooling jets or pyrometers. The robot supplies path, standoff distance, traverse speed, and spray angle, which together control coating thickness, microstructure, and property uniformity.

**Key Points**

- Coating quality depends on particle temperature, particle velocity, standoff distance, spray angle, and substrate temperature.
- Thermal spray relies on melting plus impact; cold spray relies on kinetic energy and plastic deformation, with little or no melting.
- Torches and guns are heavy, hot, and loud, and carry stiff utility lines, which strongly shape the robot, dress pack, and cell design.
- Spray angle should stay close to normal to the surface; deviation from normal degrades deposition efficiency and density.
- Constant standoff and constant traverse speed are the dominant path requirements.
- The processes involve high temperatures, high pressures, fine metal powders, noise, and intense light, so safety engineering is central.

### Process Families

```mermaid
flowchart TD
    A[Thermal and Cold Spray] --> B[Flame-Based]
    A --> C[Electric-Arc / Plasma]
    A --> D[Kinetic / Solid-State]
    B --> B1[Flame spray: powder or wire]
    B --> B2[HVOF: high-velocity oxygen fuel]
    B --> B3[HVAF: high-velocity air fuel]
    B --> B4[Detonation gun]
    C --> C1[Atmospheric plasma spray APS]
    C --> C2[Vacuum / low-pressure plasma spray]
    C --> C3[Suspension / solution precursor plasma]
    C --> C4[Twin-wire arc spray]
    D --> D1[High-pressure cold spray]
    D --> D2[Low-pressure cold spray]
```

| Process | Heat source | Typical particle behavior | Typical coating character | Typical uses |
| --- | --- | --- | --- | --- |
| Flame spray | Oxy-fuel flame | Molten, lower velocity | Porous, lower bond strength | Low-cost repair, corrosion protection |
| HVOF | Combustion of fuel and oxygen at high pressure in a chamber | Hot, very high velocity | Dense, hard, low oxide | Wear and corrosion coatings (carbides, alloys) |
| HVAF | Combustion with air | Cooler, very high velocity | Very dense, low oxidation | Carbide and alloy coatings |
| Atmospheric plasma spray (APS) | Plasma arc, ionized gas | Fully molten, very high temperature | Ceramics, thermal barrier coatings | Turbines, biomedical, insulation |
| Twin-wire arc spray | Electric arc between two wires | Molten droplets atomized by air | High deposition rate, coarser | Large-area corrosion protection |
| Cold spray | Compressed gas, preheated | Solid, supersonic | Dense, low oxidation, high compressive stress | Repair, additive build-up, aluminum, copper |

[Inference] Property descriptions are general characterizations; actual coating properties depend strongly on feedstock, parameters, and equipment.

### Fundamentals of Particle Heating and Acceleration

#### Thermal Spray: Heat and Momentum Transfer

Particles in the jet gain heat and velocity from the gas. For a spherical particle of diameter $d_p$, density $\rho_p$, and velocity $v_p$ in a gas of velocity $v_g$ and density $\rho_g$, a first-order momentum equation is:

$$m_p\,\frac{dv_p}{dt} = \tfrac{1}{2}\,C_D\,\rho_g\,A_p\,(v_g - v_p)\,|v_g - v_p|$$

where $m_p$ is particle mass, $A_p = \pi d_p^2/4$ is the projected area, and $C_D$ is the drag coefficient. Smaller particles accelerate faster and heat faster; larger particles may remain unmelted at the core.

Heat transfer to a particle is commonly modeled with a convective term:

$$\frac{dT_p}{dt} = \frac{h\,\pi d_p^2\,(T_g - T_p)}{m_p\,c_p}$$

where $h$ is the heat transfer coefficient and $c_p$ is the particle specific heat. [Inference] Real models also include radiation, evaporation, rarefaction effects, and temperature-dependent properties, and numerical modeling is commonly used rather than closed-form solutions.

#### Splat Formation

A molten droplet impacting a substrate spreads into a lamella. The degree of flattening is often characterized by the flattening ratio $\xi = D_{splat}/d_p$, which increases with impact velocity and particle superheat. Good bonding requires sufficient substrate temperature and cleanliness; coating build-up arises from many overlapping splats, with pores and oxide inclusions between them.

#### Cold Spray: Critical Velocity

In cold spray, particles bond only above a **critical velocity** $v_{cr}$ that depends on material properties and particle temperature. Below $v_{cr}$ particles rebound or cause erosion; above it, adiabatic shear instability at the interface produces metallurgical and mechanical bonding. A commonly used empirical form for critical velocity is:

$$v_{cr} = \sqrt{\frac{4 F_1\,\sigma_{TS}\,(1 - T_r/T_m)}{\rho_p} + F_2\,c_p\,(T_m - T_i)}$$

where $\sigma_{TS}$ is the tensile strength, $\rho_p$ is density, $c_p$ is specific heat, $T_m$ is melting temperature, $T_i$ is particle impact temperature, $T_r$ is a reference temperature, and $F_1$ and $F_2$ are empirical constants. [Inference] The constants and the accuracy of this relation vary by source and material; critical velocities are generally determined experimentally. Typical critical velocities for common metals are on the order of a few hundred meters per second, ranging roughly from about 300 to over 800 m/s depending on material.

Gas velocity in the supersonic nozzle follows from compressible flow. For isentropic expansion, the exit velocity is approximately:

$$v_{exit} = \sqrt{\frac{2\gamma}{\gamma - 1}\,R\,T_0\left[1 - \left(\frac{p_e}{p_0}\right)^{\frac{\gamma-1}{\gamma}}\right]}$$

where $\gamma$ is the specific heat ratio, $R$ is the specific gas constant, $T_0$ and $p_0$ are stagnation temperature and pressure, and $p_e$ is the exit pressure.

**Example**

Helium has $R \approx 2077\ \text{J/(kg·K)}$ and $\gamma \approx 1.66$. With $T_0 = 600\ \text{K}$ and $p_e/p_0 = 0.02$:

$$\frac{2\gamma}{\gamma-1} = \frac{3.32}{0.66} \approx 5.03$$



$$\left(0.02\right)^{0.66/1.66} = 0.02^{0.398} \approx 0.211$$



$$v_{exit} \approx \sqrt{5.03 \cdot 2077 \cdot 600 \cdot (1 - 0.211)} \approx \sqrt{4.95\times10^{6}} \approx 2\,225\ \text{m/s}$$

[Inference] This is an ideal gas exit velocity; particle velocity is substantially lower because of drag and finite acceleration length. Helium gives higher velocities than nitrogen at equal temperature, but at higher gas cost.

### Spray Gun and Torch Architectures

#### Plasma Torch

A DC plasma torch strikes an arc between a cathode and an anode nozzle in a flowing gas (argon, nitrogen, hydrogen, or helium). The gas ionizes to form a plasma jet at temperatures that can exceed 10 000 K near the core. Powder is injected radially or axially into the jet. Key elements: cathode, anode nozzle, gas injector, powder injector, water cooling, and power supply.

#### HVOF/HVAF Gun

Fuel (kerosene, hydrogen, propylene, or other) and oxygen (or air for HVAF) burn in a combustion chamber, and the products expand through a converging-diverging or barrel nozzle. Powder is injected axially or radially and accelerates along the barrel. Water cooling of the gun body and nozzle is typical.

#### Wire Arc Gun

Two wires are fed to a point where an arc melts the tips, and compressed air atomizes the molten metal and propels it to the substrate. Compact, high deposition rate, and relatively simple, but coating quality is generally coarser than plasma or HVOF.

#### Cold Spray Gun

A heated high-pressure gas (nitrogen, helium, or air) passes through a converging-diverging (de Laval) nozzle. Powder is fed into the gas either upstream of the throat (high-pressure systems) or downstream in the diverging section (low-pressure systems). Gas heaters raise the gas temperature to promote particle softening without melting the particles. Nozzle throat sizes are small and prone to clogging with certain powders.

#### Comparison of Gun Characteristics

| Attribute | Plasma torch | HVOF gun | Wire arc gun | Cold spray gun |
| --- | --- | --- | --- | --- |
| Heat source | DC arc plasma | Combustion | Electric arc | Preheated gas |
| Feedstock | Powder (also suspension) | Powder | Wire | Powder |
| Utility needs | Electric power, process gases, cooling water | Fuel, oxygen, cooling water | Electric power, compressed air | High-pressure gas, gas heater, power |
| Weight and bulk | Moderate | Moderate to heavy | Low to moderate | Moderate to heavy with long nozzle |
| Noise | High | Very high | High | High (supersonic jet) |
| Tolerance to angle | Moderate | Moderate | Moderate | Low; needs near-normal impact |
| Typical standoff | Roughly 80 to 150 mm | Roughly 150 to 300 mm | Roughly 100 to 200 mm | Roughly 10 to 50 mm |

[Inference] Standoff ranges and other figures are representative; they vary by equipment and application and should follow the manufacturer's guidance.

### End-Effector Architecture

```mermaid
flowchart LR
    R[Robot Wrist Flange] --> M[Mount: isolation and heat shield]
    M --> G[Spray Gun or Torch]
    UT[Utility Dress Pack: gas, powder, water, power] --> G
    PF[Powder Feeder] --> UT
    GC[Gas / Fuel Control Console] --> UT
    CW[Cooling Water Unit] --> UT
    PS[Power Supply] --> UT
    G --> J[Jet / Plume]
    J --> S[Substrate]
    SN[Sensors: pyrometer, camera, particle diagnostics] --> CTL[Process Controller]
    CTL --> GC
    CTL --> PF
    CTL --> R
```

An integrated thermal or cold spray end-effector typically includes:

1. **Spray gun or torch:** the process-specific heart of the system.
2. **Mounting interface:** a robot flange adapter with thermal insulation and, where needed, electrical isolation (especially for plasma and arc processes).
3. **Heat shielding and cooling:** shields, air knives, and cooling jets to protect the robot wrist and cables from radiant heat and overspray.
4. **Utility dress pack:** hoses and cables for powder-carrier gas, process gases, fuel, cooling water supply and return, electrical power, and signal lines.
5. **Powder or wire feed interface:** powder hose from the feeder (kept short and smooth for stable flow) or a wire drive near the gun.
6. **Auxiliary cooling:** compressed air or CO₂ jets on the substrate to control temperature during spraying.
7. **Sensors:** pyrometers, cameras, particle in-flight diagnostics, and standoff or proximity sensing.
8. **Tool changer or quick-release:** for gun swaps, nozzle change, and maintenance.

#### Mass, Moment, and Reach

Torches with water-cooled bodies and attached hoses can carry significant mass and generate moments on the wrist. The combined weight, center of gravity, and cable reaction forces must stay within the robot's payload and moment ratings. Hose stiffness and the mass of fluid in cooling lines add to dynamic loading and can disturb path accuracy.

#### Dress Pack and Cable Management

Because powder lines, gas lines, and cooling hoses are stiff and wear-prone, dress-pack design is critical:

- Maintain minimum bend radii, especially for powder hoses, where sharp bends cause powder accumulation and surging.
- Route lines through hollow-wrist robot arms where available, or along the arm with strain relief and slack for full wrist travel.
- Use abrasion-resistant sleeving and heat-resistant materials, since hot overspray and radiant heat degrade standard cable jackets.
- Keep powder hoses short and with minimal elevation changes to stabilize feed rate.

#### Thermal and Overspray Protection

| Hazard to the robot | Protection |
| --- | --- |
| Radiant heat and hot gas | Reflective heat shields, ceramic insulation, standoff mounting, wrist cooling air |
| Overspray accumulation | Protective jackets or covers, air purging, regular cleaning |
| Noise and vibration | Robust mounting, vibration-tolerant sensors |
| Electrical interference (plasma, arc) | Shielded cabling, grounding, isolation, filtering |
| Cold spray gas jets and particle rebound | Guarding, erosion-resistant covers on exposed surfaces |

### Process Parameters

#### Thermal Spray

| Parameter | Influence |
| --- | --- |
| Power (plasma) or fuel/oxygen flow (HVOF) | Particle temperature and velocity; excess causes vaporization and oxidation, insufficient gives unmelted particles |
| Primary and secondary gas flows | Plasma enthalpy and jet length |
| Powder feed rate and carrier gas | Particle trajectory in the jet, deposition efficiency, coating thickness per pass |
| Standoff distance | Particle temperature and velocity at impact; too long cools particles, too short overheats the substrate |
| Traverse speed | Deposit thickness per pass and substrate heating |
| Step-over (raster pitch) | Coating uniformity; overlap sets thickness build |
| Spray angle | Deposit density and efficiency; deviations from normal degrade quality |
| Substrate temperature | Splat adhesion, residual stress, distortion |
| Feedstock particle size distribution | Melting behavior and flowability |

#### Cold Spray

| Parameter | Influence |
| --- | --- |
| Gas type (nitrogen, helium, air) | Achievable particle velocity, cost |
| Gas pressure | Gas density and drag on particles; higher pressure raises velocity and deposition efficiency |
| Gas temperature | Particle softening and velocity; too high may cause nozzle clogging and unwanted oxidation |
| Powder feed rate | Deposition rate and nozzle fouling |
| Standoff distance | Particle velocity and deposition efficiency |
| Traverse speed | Thickness per pass and deposit characteristics |
| Spray angle | Strong effect; bonding generally degrades as angle departs from normal |
| Particle size and shape | Velocity and critical velocity behavior |

#### Coating Thickness Build

The thickness added per pass is approximately:

$$t_{pass} \approx \frac{\dot{m}_p\,\eta_d}{\rho_c\,w_s\,v_t}$$

where $\dot{m}_p$ is powder feed rate, $\eta_d$ is deposition efficiency, $\rho_c$ is the coating density, $w_s$ is the effective spray width (footprint), and $v_t$ is traverse speed.

**Example**

For $\dot{m}_p = 40\ \text{g/min} = 6.67\times10^{-4}\ \text{kg/s}$, $\eta_d = 0.6$, $\rho_c = 7\,500\ \text{kg/m}^3$, $w_s = 10\ \text{mm} = 0.01\ \text{m}$, and $v_t = 300\ \text{mm/s} = 0.3\ \text{m/s}$:

$$t_{pass} \approx \frac{6.67\times10^{-4}\cdot 0.6}{7500 \cdot 0.01 \cdot 0.3} = \frac{4.0\times10^{-4}}{22.5} \approx 1.8\times10^{-5}\ \text{m} = 18\ \mu\text{m}$$

A target of 200 µm would require about 11 passes. [Inference] This uniform-footprint model ignores the Gaussian-like deposition profile and overlap effects, so measured thickness per pass should be used to refine parameters.

#### Step-Over and Overlap

For a Gaussian deposition profile with standard deviation $\sigma$, a common choice of step-over $s$ for uniform thickness is on the order of $s \approx 1.5\,\sigma$ to $2\,\sigma$ (often cited as roughly equal to the full width at half maximum divided by about 1 to 1.5). [Inference] The optimum depends on the measured profile shape; many practitioners calibrate by spraying test strips and measuring thickness distribution.

### Robot Path Planning and Control

- **Constant standoff:** the gun-to-surface distance should be held within tight tolerance (often a few millimeters, process dependent), since particle conditions at impact change with distance.
- **Constant speed:** the tool-point speed along the path must stay constant in the spray region, especially at turns. Acceleration and deceleration zones should be placed outside the part, with the spray turned on and off at constant speed.
- **Normal incidence:** keep the gun axis within a small angle of the local surface normal; many processes recommend staying within roughly 15 to 20 degrees of normal and, for cold spray and HVOF on critical parts, closer. [Inference] Allowable angle varies by process and coating specification.
- **Raster and contour strategies:** raster scans for flat and gently curved surfaces; contour-following or spiral paths for cylinders, with the part on a rotating positioner.
- **Positioner coordination:** rotating turntables and manipulators let the robot maintain normal spraying on cylindrical and complex parts, with synchronized speed.
- **Offline programming:** CAD-based path generation with deposition simulation helps predict thickness, then paths are refined with test coupons.
- **Corner and edge handling:** at edges, thickness builds up from overlapping passes or tapering, so speed or on-off timing near edges is adjusted.
- **On/off timing:** spray should be fully stable before reaching the part, so ramp-up and ramp-down occur off-part.

**Example**

A simplified robot program flow for HVOF coating of a shaft on a rotating positioner:



```
1. Verify gas, fuel, cooling water, and powder feed readiness; confirm interlocks
2. Rotate shaft to programmed surface speed
3. Move gun to approach pose at specified standoff and normal to the surface
4. Ignite gun and stabilize flame; start powder feed in the off-part zone
5. Traverse along shaft axis at programmed speed and step-over per rotation
6. Monitor substrate temperature with pyrometer; pause or add cooling if above limit
7. Stop powder feed after leaving the part end, then extinguish gun
8. Retract robot and record process data (parameters, time, temperature)
```

### Substrate Preparation and Pretreatment

Adhesion depends heavily on surface condition.

| Step | Purpose |
| --- | --- |
| Degreasing and cleaning | Remove oils and contaminants |
| Grit blasting (e.g., alumina) | Create roughness and activate the surface for mechanical bonding |
| Masking | Protect areas that must remain uncoated, using high-temperature masks or shields |
| Preheating | Remove moisture and reduce thermal shock, within limits |
| Bond coat (some systems) | Improve adhesion and accommodate thermal expansion mismatch |
| Time between blasting and spraying | Minimize oxidation and recontamination of the prepared surface |

Cold spray often tolerates less aggressive surface preparation than thermal spray, but cleanliness still matters. [Inference] Requirements vary by substrate and coating and should follow the specification for the application.

### Sensing and Process Monitoring

| Signal | Purpose |
| --- | --- |
| In-flight particle diagnostics (temperature, velocity, size) | Direct measure of particle state; detects drift |
| Pyrometer or thermal camera on substrate | Controls heating and distortion |
| Gas pressure, flow, and temperature | Confirms stable process conditions |
| Powder feed rate | Detects clogging or surging |
| Plasma voltage and current, or combustion chamber pressure | Gun health and wear indicator |
| Cooling water flow and temperature | Prevents overheating of gun components |
| Standoff and angle measurement | Verifies path accuracy |
| Acoustic or optical emission | Process stability indicators |
| Coating thickness measurement | Verifies the result |

Electrode, nozzle, and barrel wear change the jet characteristics over time. Monitoring voltage in plasma torches, chamber pressure in HVOF, and pressure drop in cold spray nozzles provides indirect wear indication. [Inference] Using these signals for predictive maintenance requires process-specific validation.

### Coating Quality Metrics

| Metric | Method | Relevance |
| --- | --- | --- |
| Thickness and uniformity | Magnetic or eddy-current gauges, ultrasonic, metallography | Specification compliance |
| Porosity | Metallographic image analysis | Barrier and wear performance |
| Bond strength | Tensile adhesion test | Coating integrity |
| Hardness | Microhardness (Vickers) | Wear resistance |
| Oxide content | Metallography, chemical analysis | Cold spray and HVOF aim for low oxide |
| Residual stress | X-ray diffraction, curvature measurement | Cracking, distortion |
| Deposition efficiency | Mass gain versus powder delivered | Cost control |
| Microstructure | Cross-section examination | Process qualification |

### Safety Considerations

Thermal and cold spray processes combine high temperatures, high pressure, noise, light, and fine metallic dust.

- **Noise:** thermal spray, especially plasma and HVOF, can produce very high noise levels; use acoustic enclosures and hearing protection.
- **Radiation and light:** intense ultraviolet and visible radiation from plasma and arc can damage eyes and skin; use filtered viewing windows and shielding.
- **Fume and dust:** fine metal and ceramic particles and fume can be toxic and hazardous to inhale; use enclosed booths with high-capacity filtered extraction, and respiratory protection as required.
- **Combustible dust and reactive metals:** fine aluminum, titanium, magnesium, and some other powders can ignite or explode; require appropriate extraction design, grounding, and housekeeping according to applicable standards. Powder handling should avoid dust clouds and ignition sources.
- **Fuel and oxygen gas hazards:** flammable gases and oxygen require leak detection, flashback arrestors, correct materials, and purge procedures.
- **High-pressure gas:** cold spray and plasma systems use high-pressure gas lines, so use rated components, relief devices, and guarded hoses; helium use also requires attention to oxygen displacement in confined spaces.
- **High electrical power and high voltage:** plasma and arc systems need grounding, isolation, interlocks, and lockout/tagout.
- **Hot surfaces and spray:** guns, nozzles, and freshly sprayed parts are hot; use guarding and cooling times.
- **Cooling water systems:** loss of cooling can quickly damage torches; flow interlocks should stop the process on loss of flow.
- **Interlocks and emergency stops:** cell doors, extraction, gas supply, and cooling flow should be interlocked with the process start.
- **Verification:** requirements vary by region, equipment, and material; consult manufacturer documentation and applicable safety standards for the installation.

### Selection Workflow

```mermaid
flowchart TD
    A[Define coating function: wear, corrosion, thermal barrier, repair, or additive build] --> B{Substrate and coating material}
    B -- Ceramic or very high melting point --> C[Atmospheric or suspension plasma spray]
    B -- Dense carbide or hard alloy --> D[HVOF or HVAF]
    B -- Ductile metal, oxidation-sensitive, thick build or repair --> E[Cold spray]
    B -- Large area, high deposition rate, lower quality acceptable --> F[Twin-wire arc spray]
    C --> G[Design end-effector: torch, dress pack, heat shielding]
    D --> G
    E --> G
    F --> G
    G --> H[Plan path: constant standoff, speed, near-normal angle, positioner]
    H --> I[Define pretreatment, masking, and cooling]
    I --> J[Trial coupons: thickness, porosity, adhesion]
    J --> K[Lock parameters, define monitoring and maintenance]
```

### Common Problems and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Poor adhesion or delamination | Inadequate surface preparation, contamination, excessive residual stress, wrong parameters | Improve cleaning and blasting, add bond coat, adjust substrate temperature and thickness per pass |
| High porosity | Particles too cool or slow, wrong standoff, incorrect angle | Increase particle energy, correct standoff, keep gun normal |
| Unmelted particles (thermal spray) | Low power, particles too large, short dwell | Raise power, narrow size distribution, adjust injection |
| Excessive oxidation | Hot, long flight path in air, overheated particles | Shorten standoff, use shrouding or HVAF/cold spray, reduce gas temperature |
| Coating cracking or spalling | High residual stress, thickness too large, thermal mismatch | Reduce thickness per pass, add cooling, preheat, adjust parameters |
| Substrate distortion | Excess heat input | Add cooling jets, reduce power, use cooling pauses, increase traverse speed |
| Uneven thickness | Inconsistent speed, standoff, or powder feed; wrong step-over | Verify path and speed, stabilize feeder, adjust step-over |
| Nozzle clogging (cold spray) | Powder sticking at throat from excessive gas temperature or powder properties | Lower gas temperature, change powder, clean nozzle, use nozzle materials resistant to fouling |
| Low deposition efficiency | Particles below critical velocity or poor angle | Increase gas pressure or temperature, use helium, reduce standoff, keep normal incidence |
| Powder feed surging | Moist or poorly flowing powder, kinked hose, hose too long | Dry powder, shorten hose, remove sharp bends, adjust carrier gas |
| Plasma torch instability | Worn electrode or nozzle, gas flow problems, cooling issues | Replace consumables, verify gas and cooling flows |
| Gun overheating | Low cooling flow, blocked passages | Check flow interlock and water quality, clean passages |
| Dress pack wear or hose failure | Heat, overspray, fatigue from wrist motion | Add protection, reroute, use rated hose, inspect regularly |
| Robot positioning drift | Thermal growth of wrist or tool, hose drag | Add wrist cooling, recalibrate TCP, reduce hose forces |
| Excess edge build-up | Overlapping passes at edges | Adjust path overlap or taper spray at edges |

### Maintenance and Consumables

- **Plasma torches:** electrodes and nozzles are wear parts; replacement intervals depend on operating hours, power, and gas, and wear is often tracked through voltage drift.
- **HVOF/HVAF guns:** nozzles, barrels, injectors, and seals are replaced periodically; barrel wear alters particle velocity.
- **Cold spray nozzles:** erosion and fouling at the throat and in the diverging section change the expansion ratio; periodic inspection and replacement are needed.
- **Powder feeders:** wheels, seals, and hoses need cleaning, and powder must be stored dry.
- **Cooling water:** maintain water quality and filtration to prevent scale and corrosion.
- **Gas systems:** inspect regulators, hoses, and fittings; test leak tightness.
- **Exhaust and filtration:** change filters and clean ducts to control dust and fire risk.
- **Calibration:** verify tool center point, standoff measurement, and feeder rates at defined intervals.

### Applications

- Thermal barrier and abradable coatings on turbine components (plasma spray).
- Wear and corrosion coatings on shafts, rolls, pumps, and landing gear (HVOF and HVAF).
- Hardfacing and repair of worn components, including dimensional restoration (cold spray and wire arc).
- Corrosion protection of steel structures with zinc or aluminum (wire arc and flame spray).
- Biomedical coatings, such as hydroxyapatite on implants (plasma spray).
- Electrical and thermal conduction layers, and electronic coatings (cold spray and plasma spray).
- Additive build-up and component repair with cold spray in aerospace, energy, and defense sectors.

### Conclusion

Thermal spray and cold spray end-effectors deliver coating particles at controlled temperature and velocity onto a substrate, and the robot's role is to hold standoff, angle, and traverse speed precisely along the part. Thermal methods (flame, HVOF, HVAF, plasma, arc) rely on melting to form splat-based coatings, while cold spray relies on supersonic solid-state impact above a critical velocity. Reliable systems integrate the gun or torch with robust mounting, heat and overspray protection, carefully routed utilities, stable powder feed, and monitoring of particle state, substrate temperature, and equipment condition. Because the processes involve extreme temperatures, high-pressure and flammable gases, intense noise and light, and hazardous fine powders, safety design and standards compliance are integral to cell and end-effector development.

**Related Topics**

- Plasma torch design and consumable wear management
- HVOF and HVAF gun combustion and nozzle design
- Cold spray nozzle design (de Laval geometry) and gas selection
- Powder feeder design and feedstock characterization
- In-flight particle diagnostics and process control
- Robot dress packs and protection for harsh environments
- Substrate preparation, masking, and surface activation
- Fume, dust, and combustible powder extraction in spray cells
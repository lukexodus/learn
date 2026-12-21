## Nozzle Design, Shielding Gas and Powder Delivery


### Overview

In powder-fed **Directed Energy Deposition (DED)**, a focused energy source (most often a laser) creates a small melt pool on the workpiece, and metal powder is injected into that pool as the head moves along a toolpath. The **deposition head** is the subsystem that makes this possible. It combines three functions:

1. **Energy delivery**: passes the laser beam (or other source) to the focus.
2. **Powder delivery**: carries powder from a feeder, through hoses and the nozzle, and into the melt pool.
3. **Gas management**: supplies the carrier gas that transports powder, the shielding gas that keeps oxygen and nitrogen away from the hot metal, and sometimes protective or shaping gas for the optics and the powder stream.

The nozzle determines where the powder goes, how much of it is captured, how well the melt pool is protected, and how much the powder cloud interferes with the beam. Most deposit-quality problems (dimensional drift, porosity, oxidation, lack of fusion) trace back to the powder stream or gas atmosphere rather than to the energy source alone.

**Key Points**

- **Catchment efficiency** (fraction of fed powder that ends up in the deposit) is a central performance metric, typically in the range of roughly 20% to 80% depending on nozzle design, powder size, and melt pool size. [Unverified: values vary widely between systems.]
- **Coaxial nozzles** deliver powder symmetrically around the beam, which makes deposition direction-independent. **Side (lateral) nozzles** are simpler but direction-dependent.
- **Powder focus and laser focus must be aligned**. Misalignment changes catchment, pool size, and layer height.
- **Shielding gas** protects the pool from oxidation and nitrogen pickup. For reactive alloys such as titanium, local shielding alone is often insufficient, so an inert-gas chamber or trailing shield is used.
- **Feeder stability** (steady mass flow) directly controls layer height, so feeder selection and calibration are as important as nozzle geometry.
- Gas flow rates that are too high disturb the powder stream and the melt pool, and rates that are too low leave the pool under-shielded.

### Deposition Head Architecture

The schematic below shows a simplified cross-section of a three-channel coaxial head. It is not to scale, and real heads vary widely between manufacturers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" role="img" font-family="sans-serif">
<title>Coaxial Powder-Fed DED Nozzle Cross-Section (svg_diagram)</title>
<text x="380" y="16" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Coaxial Powder-Fed DED Nozzle (svg_diagram)</text>
<text x="380" y="33" text-anchor="middle" font-size="12" fill="currentColor">Laser beam from optics</text>

<polygon points="180,40 200,40 316,262 300,262" fill="gray" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />
<polygon points="580,40 560,40 444,262 460,262" fill="gray" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5" />

<polygon points="220,40 262,40 362,250 340,250" fill="gray" fill-opacity="0.5" stroke="currentColor" stroke-width="1.5" />
<polygon points="540,40 498,40 398,250 420,250" fill="gray" fill-opacity="0.5" stroke="currentColor" stroke-width="1.5" />

<polygon points="292,40 322,40 372,250 366,250" fill="gray" fill-opacity="0.5" stroke="currentColor" stroke-width="1.5" />
<polygon points="468,40 438,40 388,250 394,250" fill="gray" fill-opacity="0.5" stroke="currentColor" stroke-width="1.5" />

<polygon points="326,40 434,40 388,250 380,300 372,250" fill="red" fill-opacity="0.3" stroke="red" stroke-width="1" />

<polygon points="358,250 368,250 384,300 376,300" fill="orange" fill-opacity="0.6" stroke="orange" stroke-width="1" />
<polygon points="402,250 392,250 376,300 384,300" fill="orange" fill-opacity="0.6" stroke="orange" stroke-width="1" />

<ellipse cx="380" cy="312" rx="30" ry="8" fill="red" fill-opacity="0.45" stroke="currentColor" />
<rect x="200" y="318" width="360" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="343" text-anchor="middle" font-size="12" fill="currentColor">Substrate / previous layers</text>

<line x1="175" y1="110" x2="248" y2="110" stroke="currentColor" stroke-width="1" />
<text x="170" y="114" text-anchor="end" font-size="12" fill="currentColor">Outer shielding gas</text>
<line x1="175" y1="170" x2="331" y2="170" stroke="currentColor" stroke-width="1" />
<text x="170" y="174" text-anchor="end" font-size="12" fill="currentColor">Powder + carrier gas</text>
<line x1="595" y1="110" x2="482" y2="110" stroke="currentColor" stroke-width="1" />
<text x="600" y="114" font-size="12" fill="currentColor">Water-cooled nozzle body</text>
<line x1="595" y1="285" x2="392" y2="285" stroke="currentColor" stroke-width="1" />
<text x="600" y="289" font-size="12" fill="currentColor">Powder focus ~ laser focus</text>
<line x1="595" y1="312" x2="412" y2="312" stroke="currentColor" stroke-width="1" />
<text x="600" y="316" font-size="12" fill="currentColor">Melt pool</text>

<line x1="150" y1="262" x2="150" y2="312" stroke="currentColor" stroke-width="1.5" />
<line x1="140" y1="262" x2="160" y2="262" stroke="currentColor" stroke-width="1.5" />
<line x1="140" y1="312" x2="160" y2="312" stroke="currentColor" stroke-width="1.5" />
<text x="140" y="292" text-anchor="end" font-size="12" fill="currentColor">Standoff</text>

<text x="380" y="395" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Schematic only, not to scale</text>

</svg>

#### Nozzle configurations

| Configuration | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Single side (lateral) nozzle | One powder tube inclined to the beam axis | Simple, low cost, easy to retrofit, good for hardfacing and cladding | Strong direction dependence, since powder arrives from one side, so the head must rotate or the geometry is limited to one travel direction |
| Multiple discrete off-axis nozzles (typically 2 to 4) | Several powder tubes arranged around the beam | Reduces direction dependence, flexible aiming, easy to repair | Alignment of every stream to the focus is critical, and intersecting streams can interact |
| Coaxial continuous (annular) nozzle | Powder flows through a conical annular gap around the beam | Direction-independent, symmetric powder cloud, well suited for complex multi-axis paths | Higher cost, sensitive to annulus contamination and clogging, and a tight tolerance on the cone is needed for uniform flow |
| Coaxial multi-port nozzle | Several discrete powder ports on a circle around the beam | Near-symmetric with simpler machining than a continuous cone | Some residual angular non-uniformity |
| Multi-hopper or multi-material nozzle | Separate channels for different powders | Compositional grading and in-situ alloying | Mixing must be controlled, and feeder synchronization is required |
| Wire-fed head (lateral or coaxial) | Wire enters the pool instead of powder | High material efficiency, near 100% | A different feedstock system, with precise wire-to-beam positioning |

#### Coaxial nozzle design features

- **Conical powder channel**: powder exits at a convergence half-angle chosen so the streams intersect near the laser focus. The channel exit width, the cone angle, and the surface finish of the channel walls all shape the stream.
- **Inner gas channel (optional)**: a gas (typically argon) flowing along the beam path, which protects the lens from spatter and fumes and narrows the powder stream.
- **Outer shielding channel**: a ring of gas surrounding the powder stream, which forms a shield over the pool.
- **Cooling**: water-cooled copper or stainless steel bodies manage reflected and scattered laser heat. Poor cooling causes powder to melt and stick inside the nozzle.
- **Standoff distance**: the distance from the nozzle tip to the work surface (typically on the order of 8 to 20 mm). A larger standoff gives more room for large parts and reduces spatter on the nozzle but widens the powder stream. [Unverified: standoff is system-specific.]
- **Alignment adjustment**: fine mechanical adjustment of the nozzle and the focal position, so the powder focus and laser focus coincide.
- **Additively manufactured nozzles**: internal conformal cooling and optimized flow paths can be built into nozzle bodies by AM, and this is an active area of design. [Inference: reported benefits vary by design and have not been standardized.]

### Powder Stream Behavior

#### Powder concentration profile

Downstream of the nozzle, the powder stream converges to a minimum diameter (the **powder focus**) and then diverges. The mass concentration across the stream is commonly approximated by a Gaussian profile:

$$C(r,z) = C_0(z)\exp\left(-\frac{2r^2}{r_p(z)^2}\right)$$

where $r$ is radial distance from the stream axis, $z$ is distance along the axis, $C_0(z)$ is the peak concentration at that distance, and $r_p(z)$ is the stream radius at which the concentration falls to $1/e^2$ of the peak. The stream radius is smallest at the powder focus, and the peak concentration is highest there.

#### Powder catchment efficiency

$$\eta_c = \frac{\dot{m}_{deposited}}{\dot{m}_{feed}}$$

Catchment depends on how much of the powder stream cross-section overlaps the melt pool. When the powder stream is wider than the pool, the excess powder bounces off, adheres loosely, or is blown away. Catchment is generally improved by:

- A powder focus diameter close to or smaller than the melt pool diameter.
- Aligning the powder focus onto the surface (or slightly into the pool).
- Using a size distribution that avoids very fine particles that follow the gas and miss the pool.
- A pool large enough to capture the stream, noting that a larger pool means a higher heat input.

Unmelted particles that land beside the pool can be partially fused into the track edge and create surface roughness.

#### Particle motion and the Stokes number

A particle is accelerated by drag from the carrier gas. The **Stokes number** compares particle inertia with the gas flow's ability to turn the particle:

$$St = \frac{\rho_p\, d_p^2\, v}{18\, \mu_g\, D}$$

where $\rho_p$ is particle density, $d_p$ is particle diameter, $v$ is gas velocity, $\mu_g$ is gas dynamic viscosity, and $D$ is the characteristic channel dimension.

- $St \ll 1$: particles follow the gas streamlines closely.
- $St \gg 1$: particles are inertial and move ballistically, largely ignoring the gas flow.

For typical powders (tens of micrometers to about 150 µm) in DED nozzles, $St$ is generally large, so particles travel roughly in straight lines after leaving the channel and are only weakly deflected by the shielding gas. Very fine particles are the exception, and they are more easily deflected. [Inference: the degree of deflection depends on nozzle geometry and gas flow rates.]

The channel flow regime is characterized by the Reynolds number based on hydraulic diameter:

$$Re = \frac{\rho_g\, v\, D_h}{\mu_g}, \qquad D_h = 2(r_o - r_i) \text{ for a thin annulus}$$

Most DED powder channels operate in the laminar or transitional regime, with $Re$ in the hundreds to low thousands. [Inference: higher gas flows or narrow throats can reach turbulence.]

#### Interaction between the powder stream and the laser beam

The powder cloud shadows part of the beam before it reaches the pool, and the powder particles themselves absorb and scatter laser energy. For a cloud of spherical particles of volume fraction $\phi$ and diameter $d_p$, the extinction per unit length in the geometric-optics regime is approximately:

$$\sigma_{ext} \approx \frac{3\,\phi\, Q_{ext}}{2\, d_p}$$

and the transmitted fraction over a path length $L$ follows the Beer-Lambert relation:

$$\frac{I}{I_0} = \exp\left(-\sigma_{ext}\, L\right)$$

where $Q_{ext}$ is the extinction efficiency (about 1 for simple shadowing, up to about 2 in the large-particle limit). This is generally an upper-bound estimate for attenuation, since the powder stream does not fill the whole beam path uniformly. Two opposing effects follow:

- **Attenuation**: less laser power reaches the pool.
- **Powder preheating**: particles crossing the beam absorb energy, so less energy is needed from the pool to melt them. This can raise efficiency, and in extreme cases, particles may begin melting before they reach the pool.

Net effects depend on the powder feed rate, particle size, and beam size. A higher feed rate generally means more attenuation. [Inference: net power coupling depends on the system and has to be measured.]

#### Deposit geometry relationship

For a rectangular-to-parabolic track cross-section, the track area follows from the mass balance:

$$A_b = \frac{\eta_c\, \dot{m}_{feed}}{\rho\, v_t}$$

With a parabolic profile of width $w$ and height $h$, where $A_b \approx \frac{2}{3} w h$:

$$h \approx \frac{3\, \eta_c\, \dot{m}_{feed}}{2\, \rho\, w\, v_t}$$

where $\rho$ is the deposit density, $v_t$ is the travel speed, and $w$ is the track width. This relationship shows that layer height is proportional to the catchment efficiency and the feed rate, so any drift in feed rate or catchment shows up directly as height error.

### Shielding Gas

#### Roles of gas streams

| Gas stream | Function | Typical gas |
| --- | --- | --- |
| Carrier gas | Transports powder from the feeder through hoses to the nozzle | Argon, sometimes helium, nitrogen only if the alloy tolerates it |
| Inner (protective) gas | Protects the optics from fumes and spatter, and may focus the powder stream | Argon or nitrogen, sometimes dry air or inert gas as a cross-jet |
| Shielding (outer) gas | Covers the melt pool and the freshly solidified track | Argon, argon-helium mixes |
| Shaping or focusing gas | Narrows or tightens the powder stream | Argon |
| Trailing shield gas | Protects the track as it cools through oxidizing temperatures | Argon |
| Chamber atmosphere | Provides a low-oxygen environment for the whole build | Argon (some systems use vacuum or purged chambers) |

#### Gas selection

| Gas | Density at ~20 °C (kg/m³) | Thermal conductivity at ~300 K (W/m·K) | Notes |
| --- | --- | --- | --- |
| Argon | ~1.66 | ~0.018 | The default choice. Dense, inert, and a good shield. Low conductivity keeps the plasma plume and the pool warm |
| Helium | ~0.17 | ~0.15 | Light and highly conductive, with high ionization energy, so it suppresses plasma plume formation. It is costly, and being light, needs higher flow rates to maintain a shield |
| Nitrogen | ~1.16 | ~0.026 | Low cost, but reactive with some alloys. It forms nitrides in titanium and can alter phase balance in stainless steels. It is deliberately used in some applications, for example to promote nitrogen in duplex steels. [Unverified: this depends on the alloy and the specification] |
| Argon-helium mixes | Intermediate | Intermediate | Used to balance cost, shielding density, and plume behavior, especially at higher laser power |

Density matters because a heavier gas such as argon settles over the work and resists displacement by air, while helium rises and needs a more enclosed or higher-flow arrangement to protect the pool.

#### Required purity and oxygen control

- Shielding gas purity of 99.99% or better is common, and high-grade argon is typical for reactive alloys. [Unverified: requirements depend on the alloy specification.]
- For titanium, nickel superalloys, and other oxygen-sensitive alloys, oxygen levels in the working atmosphere are often kept in the range of tens to a few hundred ppm, and specifications may be stricter. [Unverified: check the governing specification.]
- Oxygen can be measured with an **oxygen analyzer** (zirconia or electrochemical cell), and moisture with a dew-point sensor. Moisture in the gas or hoses is a source of hydrogen, which causes porosity in aluminum and embrittlement in titanium.
- Gas lines and hoses should be low-permeability and leak-tested, since plastic hoses can let moisture and oxygen diffuse in.

#### Gas flow considerations

- **Entrainment**: a gas jet drags surrounding air into the stream. Excessive shielding flow velocity increases turbulence and entrainment and defeats the purpose of shielding.
- **Laminar flow is preferred** at the nozzle exit. Flow straighteners (porous inserts or mesh) and smooth channel geometry help produce a stable shield.
- **Flow rate trade-off**: too low leaves the pool partly exposed, and too high disturbs the powder stream, the pool, and the cooling rate.
- **Cross-flow and drafts**: moving the head through still air creates relative flow, and room drafts can disrupt a local shield. Enclosures or chambers reduce sensitivity.
- **Oxidation indicators**: surface color (silver to light straw for good titanium, blue or gray for contaminated), increased hardness, and loss of ductility all indicate contamination. [Inference: color alone is not an acceptance criterion.]

#### Local shielding vs chamber

| Approach | Description | Benefits | Limitations |
| --- | --- | --- | --- |
| Nozzle shielding only | Gas from the head covers the pool | Simplest, no enclosure | Marginal for reactive alloys, as the cooling track can oxidize behind the pool |
| Trailing shield | An additional hood follows the head and covers the cooling track | Extends coverage for modest cost | Geometry-limited, and difficult on complex parts |
| Glove box or inert chamber | The entire process sits in a purged enclosure | Best oxygen control, supports titanium and other reactive metals | Cost, limited build volume, and operator access is restricted |
| Flexible or local bag enclosure | A flexible enclosure around the part, purged with argon | Cheaper for large parts, mobile | Hard to reach low oxygen, and bag flexing makes it difficult to maintain |

### Powder Delivery Systems

#### Feeder types

| Feeder type | Principle | Advantages | Limitations |
| --- | --- | --- | --- |
| Rotating disc or wheel (volumetric) | A disc with a groove or holes meters powder volumetrically into the gas stream | Well suited to small flows, good stability for free-flowing powders | Mass flow depends on powder density and packing, so it needs calibration for every powder |
| Screw or auger | A screw advances powder to the outlet | Wide flow range, simple | Pulsation at low flow rates, and shear can damage particles |
| Vibratory | A vibrating tray or tube moves powder to the outlet | Gentle on powder | Flow is sensitive to powder moisture, and stability varies |
| Fluidized bed or pneumatic | Gas fluidizes powder, which is then drawn off | Handles higher flows | More complex, and flow depends on gas conditions |
| Gravimetric (loss-in-weight) | The hopper sits on a load cell and the feeder speed is corrected from measured weight loss | Direct mass flow control, compensates for powder variation | Higher cost, and it is sensitive to vibration and hose forces |

Typical powder feed rates in DED range from a few g/min to tens of g/min per nozzle. [Unverified: depends on the system and the application.]

#### Powder properties that affect delivery

- **Particle size distribution**: DED powders are commonly in the range of about 45 to 150 µm. Narrow distributions give more predictable flow and stream behavior, and very fine particles (below about 20 µm) can clump and flow poorly. [Unverified: exact ranges depend on supplier and system.]
- **Morphology**: spherical, gas-atomized powder flows best. Irregular or satellite-laden powder increases friction and variability.
- **Flowability**: measured with a Hall or Carney flowmeter, and by apparent and tap density. Poor flowability causes bridging and pulsation.
- **Moisture and contamination**: moisture causes agglomeration and introduces hydrogen. Powder should be stored dry, and often vacuum-dried before use.
- **Density and thermal properties**: a denser powder is harder to accelerate and a more conductive one heats differently. Feeders must be calibrated per material.
- **Powder reuse**: powder that is recovered from a DED process may have a changed size distribution, increased oxygen, or contamination, and needs to be sieved and tested. [Inference: reuse limits are specified per application.]

#### Delivery path

```mermaid
flowchart LR
    G[Gas supply<br/>Ar / He] --> R[Regulators and mass flow controllers]
    R --> C1[Carrier gas line]
    R --> S1[Shielding gas line]
    R --> I1[Inner protective gas line]
    H[Powder hopper<br/>dried, sieved powder] --> F[Powder feeder<br/>mass flow control]
    C1 --> F
    F --> SP[Splitter or distributor<br/>multi-nozzle systems]
    SP --> HS[Powder hoses]
    HS --> N[Deposition head nozzle]
    S1 --> N
    I1 --> N
    N --> PS[Powder stream<br/>converges at focus]
    N --> SG[Shield gas envelope]
    PS --> MP[Melt pool on substrate]
    SG --> MP
    L[Laser beam] --> N
    L --> MP
```

The splitter, for multiple nozzles or ports, must divide the flow evenly. Uneven splitting creates asymmetry in the powder cloud and direction-dependent deposits.

#### Hose and line considerations

- Keep hoses short, smooth-bore, and as straight as practical, because sharp bends cause powder to settle or clump, and surging at bends produces flow variation.
- Use anti-static or conductive hoses to avoid static charge buildup that makes powder stick.
- Avoid kinks, and secure hoses to limit movement-induced flow changes as the head moves.
- Clean or replace hoses when changing powders, to avoid cross-contamination.

### Design and Setup Procedure

**Key Points**

- **Calibration**: run each powder at a range of feeder settings and collect powder at the nozzle exit for a timed interval (a catch test), then weigh the result. This gives the real mass flow for that powder and carrier flow.
- **Powder stream characterization**: image the powder stream with a camera and sheet illumination, or collect powder on a target at several heights, to locate the powder focus and measure the stream width.
- **Focus alignment**: set the powder focus to coincide with the beam focus (or the chosen offset), and verify by depositing single tracks at several standoff values to find the best height and catchment.
- **Gas settings**: set carrier flow high enough to move powder without pulsation, and low enough that powder exits with moderate velocity. Set shielding flow for a stable envelope, and verify with an oxygen sensor if reactive alloys are being processed.
- **Parameter tuning**: adjust laser power, travel speed, and feed rate together, because all three set the pool size and the deposited volume.
- **Qualification**: record the powder lot, feeder settings, gas flows, and measured oxygen, and verify with test coupons.

### Defects and Troubleshooting

| Problem | Likely cause | Mitigation |
| --- | --- | --- |
| Layer height drifts | Feeder pulsation, powder moisture, hose partially blocked, catchment changes with standoff | Calibrate and use gravimetric control, dry powder, clean hoses, maintain standoff with height control |
| Oxidation, discoloration | Insufficient shielding, air entrainment, leaks, wet gas | Increase or stabilize shield flow, add trailing shield or chamber, leak-test, check dew point |
| Porosity (gas) | Moisture or contamination in powder or gas, carrier gas trapped in the pool, hollow powder particles | Dry powder, check gas quality, adjust carrier flow, use powder with low internal porosity |
| Lack of fusion | Powder stream missing the pool, low energy density, powder shadowing the beam | Re-align powder focus, raise power or reduce travel speed, lower feed rate |
| Nozzle clogging or pulsing | Moist or fine powder, hose obstruction, powder melting inside the nozzle from reflected heat | Dry and sieve powder, improve cooling, clean the nozzle, check back-reflection |
| Direction-dependent deposits | Side nozzle or uneven splitting between ports | Use a coaxial nozzle, correct alignment, rotate the head |
| Powder waste and rough track edges | Powder stream wider than the pool, high gas velocity | Narrow the stream by adjusting focus and gas, match stream width to pool |
| Lens or window contamination | Fumes and spatter reaching the optics | Maintain inner protective gas or a cross-jet, check window condition regularly |
| Nozzle damage or spatter buildup | Short standoff, excessive pool disturbance, back-spatter | Increase standoff, reduce power or flow, clean routinely |
| Unstable melt pool | Gas jet too strong, turbulent shielding | Reduce flows, use flow straighteners |

```mermaid
flowchart TD
    A[Deposit quality problem] --> B{Height or width inconsistent?}
    B -->|Yes| C[Check feeder calibration<br/>and hose condition]
    C --> D[Verify standoff and<br/>powder focus alignment]
    B -->|No| E{Discoloration or hardness rise?}
    E -->|Yes| F[Check shielding flow, leaks,<br/>oxygen and dew point]
    E -->|No| G{Porosity or lack of fusion?}
    G -->|Yes| H[Check powder moisture,<br/>gas quality, power and feed rate balance]
    G -->|No| I[Inspect nozzle for clogging,<br/>wear and alignment]
```

### Monitoring and Control

- **Powder mass flow**: loss-in-weight feeders and optical or capacitive powder flow sensors detect pulsation and blockages.
- **Gas flow**: mass flow controllers on each gas line, with pressure sensors that detect blocked or leaking lines.
- **Oxygen and moisture**: inline oxygen analyzers and dew-point sensors in the chamber or gas line.
- **Powder stream imaging**: cameras with auxiliary illumination to observe stream shape and stability.
- **Melt pool monitoring**: coaxial cameras and pyrometers to observe pool size and temperature, which respond to catchment changes.
- **Height monitoring**: laser line scanners or cameras to measure the layer height, with feedback to travel speed, feed rate, or laser power.
- **Nozzle condition**: periodic inspection, and use of back-reflection monitors to detect heating problems.

### Safety

- **Powder hazards**: fine metal powder is an inhalation hazard and, for reactive metals (aluminum, titanium, magnesium), a fire and explosion risk. Use extraction with proper filtration, grounding, appropriate extinguishing media (Class D), and good housekeeping.
- **Asphyxiation**: argon and helium displace oxygen in enclosed spaces, so ventilation and oxygen monitoring are essential around chambers and gas storage.
- **Laser radiation**: use appropriate enclosures, interlocks, and eyewear. Reflected and scattered beams from powder and the pool are a hazard.
- **High-pressure gas**: cylinders and regulators must be secured and rated, with leak checks.
- **Hot surfaces and spatter**: nozzles and workpieces are hot, and spatter can reach operators.
- **Powder handling**: wear personal protective equipment, and handle fine powder in controlled areas, with attention to static charge.

### Example

**Example**: estimate gas velocities, flow regime, particle inertia, layer height, and beam transmission for a coaxial argon-shielded nozzle depositing stainless steel 316L powder.

Assumptions: argon at about 20 °C ($\rho_g = 1.66\ \mathrm{kg/m^3}$, $\mu_g = 2.2\times10^{-5}\ \mathrm{Pa\cdot s}$). The powder annulus has inner radius 2 mm and outer radius 3 mm, with 4 L/min carrier flow. The shielding annulus has inner radius 6 mm and outer radius 8 mm, with 15 L/min shield flow. The powder is 316L with $d_p = 100\ \mu\mathrm{m}$ and $\rho_p = 7900\ \mathrm{kg/m^3}$. The feed rate is 10 g/min with an assumed catchment efficiency of 0.5, deposit density of 7.9 g/cm³, track width 2 mm, and travel speed 10 mm/s. For the beam transmission estimate, the powder stream radius is 1 mm, the particle speed is an assumed 3 m/s, the path through the powder cloud is 10 mm, and $Q_{ext} = 1$.

```python
import math

# Gas properties: argon at ~20 C, 1 atm
rho_g, mu_g = 1.66, 2.2e-5          # kg/m^3, Pa.s

def annulus(Q_lpm, ri_mm, ro_mm):
    A = math.pi*(ro_mm**2 - ri_mm**2)*1e-6          # m^2
    Q = Q_lpm*1e-3/60                                # m^3/s
    v = Q/A
    Dh = 2*(ro_mm-ri_mm)*1e-3                        # hydraulic diameter, m
    Re = rho_g*v*Dh/mu_g
    return A*1e6, v, Dh, Re

# Powder (carrier) annulus and shielding annulus
A_p, v_p_gas, Dh_p, Re_p = annulus(4.0, 2.0, 3.0)
A_s, v_s, Dh_s, Re_s = annulus(15.0, 6.0, 8.0)

# Stokes number for 316L particle in the powder channel
rho_p, d_p = 7900.0, 100e-6
St = rho_p*d_p**2*v_p_gas/(18*mu_g*Dh_p)

# Deposit height per pass
mdot_g_min, eta_c = 10.0, 0.5       # g/min, catchment efficiency
rho_d = 7.9e-3                      # g/mm^3
w, vt = 2.0, 10.0                   # track width (mm), travel speed (mm/s)
mdot = mdot_g_min/60                # g/s
A_bead = eta_c*mdot/(rho_d*vt)      # mm^2
h = 3*A_bead/(2*w)                  # parabolic profile, mm

# Powder-cloud transmission estimate (upper-bound style)
r_stream, v_part, L_path, Qext = 1.0e-3, 3.0, 10e-3, 1.0
mdot_kg = mdot_g_min/60/1000
conc = mdot_kg/(v_part*math.pi*r_stream**2)         # kg/m^3 of powder cloud
phi = conc/rho_p                                     # volume fraction
n_sigma = 1.5*phi*Qext/d_p                           # 1/m
T = math.exp(-n_sigma*L_path)

print(f"Powder annulus area:   {A_p:.2f} mm^2")
print(f"Carrier gas velocity:  {v_p_gas:.2f} m/s")
print(f"Reynolds (powder ch.): {Re_p:.0f}")
print(f"Stokes number:         {St:.0f}")
print(f"Shield annulus area:   {A_s:.2f} mm^2")
print(f"Shield gas velocity:   {v_s:.2f} m/s")
print(f"Reynolds (shield ch.): {Re_s:.0f}")
print(f"Bead area:             {A_bead:.3f} mm^2")
print(f"Layer height:          {h:.2f} mm")
print(f"Powder volume fraction:{phi*100:.3f} %")
print(f"Beam transmission:     {T*100:.0f} %")
```

**Output**



```
Powder annulus area:   15.71 mm^2
Carrier gas velocity:  4.24 m/s
Reynolds (powder ch.): 640
Stokes number:         423
Shield annulus area:   87.96 mm^2
Shield gas velocity:   2.84 m/s
Reynolds (shield ch.): 858
Bead area:             1.055 mm^2
Layer height:          0.79 mm
Powder volume fraction:0.224 %
Beam transmission:     71 %
```

Interpretation: both channels are laminar ($Re$ well below the typical transition range of a few thousand). The Stokes number of about 420 confirms that 100 µm steel particles are strongly inertial, so they leave the nozzle on nearly straight paths and are not significantly steered by the shielding gas. The calculated layer height of about 0.8 mm illustrates how directly height depends on feed rate and catchment, since a 10% drop in catchment lowers the height by about 10%. The 71% transmission is an upper-bound style estimate that assumes the full path is filled with uniform powder cloud, so real attenuation is expected to be smaller, and it must be measured. [Inference: the extinction model is a simplification, and the assumed particle speed and path length strongly affect the result.]

**Conclusion**

Nozzle design, shielding gas, and powder delivery together set the quality, accuracy, and efficiency of powder-fed DED. A coaxial nozzle with a well-aligned powder focus gives direction-independent deposition and high catchment. A stable, calibrated feeder keeps mass flow constant, which keeps layer height predictable. Properly selected and monitored shielding gas, backed by a trailing shield or a chamber for reactive alloys, protects the deposit from oxidation and contamination. The most reliable practice is to characterize the powder stream, calibrate the feeder for each powder, verify gas purity and oxygen level, and use monitoring to catch drift before it produces defects.

**Related Topics**

- Powder characterization: size distribution, flowability, and moisture control
- Laser beam shaping and its interaction with the powder stream
- Computational fluid dynamics of powder and gas flow in coaxial nozzles
- Catchment efficiency modeling and optimization
- Inert chamber design and oxygen control
- Wire-fed DED head design and wire-to-beam alignment
- Multi-material nozzles and functionally graded deposition
- Melt pool monitoring and closed-loop layer height control
- Powder reuse, recycling, and qualification
- Additively manufactured nozzle components with conformal cooling
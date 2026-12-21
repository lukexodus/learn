## Recoater Types and Powder Spreading Mechanics


### Overview

In metal powder bed fusion (PBF), the **recoater** is the mechanism that deposits and levels a thin, uniform layer of powder across the build area before each melting step. In laser powder bed fusion (L-PBF, also written PBF-LB/M), a laser melts the powder under inert gas. In electron beam powder bed fusion (EB-PBF, also written PBF-EB/M), an electron beam melts the powder under vacuum.

**Powder spreading** is the physical process by which loose, cohesive, irregular powder is dosed, transported, and compacted into a layer typically 20–100 µm thick. The resulting layer has a given **packing density** (also called powder bed density: the solid volume fraction of the layer), a surface roughness, and a thickness uniformity. These properties determine the thermal conductivity, absorptivity, and melt pool stability of the layer, so they strongly influence porosity, surface finish, and part consistency.

**Key Points**

- A recoater has two jobs: **dosing** (supplying enough powder to cover the plate) and **leveling** (spreading and compacting that powder into a flat layer).
- Common recoater families are rigid blades (steel, ceramic), soft blades (silicone, rubber, polymer), carbon-fiber or metal brushes, and rollers (counter-rotating or co-rotating).
- Powder is dosed by a piston-fed supply platform (dispenser), a hopper-and-feed system, or a moving hopper that drops powder onto the bed.
- Spreading quality depends on powder properties (particle size distribution, shape, flowability, moisture), recoater geometry, speed, and layer thickness.
- A common rule of thumb is that layer thickness should be several times the particle diameter. Spreading becomes unstable when layer thickness approaches the size of the largest particles [typical guidance; machine- and powder-dependent].
- Recoater damage, part curl, and warped plates are the leading causes of recoating faults and build failure.
- Powder bed packing density in L-PBF is typically in the range of roughly 40–60% of solid density [powder- and process-dependent].

### Powder Spreading Functional Sequence

Each layer in PBF follows a repeating cycle:

1. The build platform lowers by one layer thickness $t$.
2. The dispenser supplies a metered amount of powder (by raising a supply piston, or by releasing powder from a hopper).
3. The recoater travels across the build area and spreads the powder.
4. Excess powder is pushed into an overflow bin or recovery chute.
5. The energy source selectively melts the cross-section.
6. The cycle repeats.

```mermaid
flowchart TD
    A["Lower build platform by layer thickness"] --> B["Dose powder: raise supply piston or release from hopper"]
    B --> C["Recoater traverse: spread and level powder"]
    C --> D["Push excess powder to overflow bin"]
    D --> E{"Layer quality acceptable?"}
    E -- "No" --> F["Re-coat or flag defect"]
    F --> C
    E -- "Yes" --> G["Selective melting by laser or electron beam"]
    G --> H{"More layers?"}
    H -- "Yes" --> A
    H -- "No" --> I["End of build"]
```

### Powder Dosing Methods

#### Piston-Fed Supply Platform (Dispenser)

A supply chamber adjacent to the build chamber holds a bed of powder on a movable piston. For each layer the supply piston rises by a set distance, and the recoater pushes the exposed powder across the build plate.

- Powder is delivered in excess, commonly a dose factor of about 1.5–3 times the volume required. The overflow is collected and reused.
- The dose factor is a tuning parameter. A larger factor makes a more consistent layer but consumes more powder cycling.
- Common on many L-PBF platforms.

The supply piston stroke is generally set as

$$h_{supply} = k_d \, t \, \frac{A_{build}}{A_{supply}}$$

where $t$ is the layer thickness, $A_{build}$ and $A_{supply}$ are the build and supply cross-sectional areas, and $k_d$ is the dose factor. Machines with a supply chamber and build chamber of the same area simplify this to $h_{supply} = k_d t$.

**Example**

For $t = 40\ \mu m$, equal areas, and $k_d = 2$, the supply piston rises $80\ \mu m$ per layer. Half of the powder pushed across the build plate is excess and falls into the overflow.

#### Hopper-Fed Dosing

A **hopper** (reservoir) above the bed drops powder either through a slit, a screw (auger) feeder, or a vibrating or tilting mechanism. Some designs carry the hopper on the recoater carriage so the powder is deposited as the carriage moves.

- Reduces the amount of powder held in the supply chamber, which helps with powder-handling and alloy changeovers.
- Allows powder to be deposited from above only where needed on some designs.
- Powder flow into the hopper and out of its slit depends strongly on flowability and humidity.

#### Gravity Drop and Bidirectional Dosing

Some systems drop powder from hoppers at either side of the build area, so the recoater can coat in both directions and halve non-productive travel time. Bidirectional operation requires symmetrical recoater geometry or two blades.

#### EB-PBF Dosing

In EB-PBF, powder is typically supplied from hoppers above the build area. The rake then drags the powder across the start plate.

- Vacuum conditions and the electron beam's charge-sensitive environment make bed cohesion important, so the powder is lightly sintered in situ by beam preheating.
- Vibrating hoppers help release powder uniformly [design-specific].

#### Dosing Comparison

| Dosing method | Typical benefits | Typical drawbacks |
| --- | --- | --- |
| Piston supply chamber | Simple, well-proven, good coverage control | Large powder inventory; alloy changeover is labor-intensive |
| Hopper on carriage | Smaller powder volume; easier changeover | Flow depends strongly on powder condition; possible dosing variation |
| Fixed hoppers (bidirectional) | Faster cycle; reduced non-melt time | Mechanical complexity; powder flow uniformity |
| EB-PBF rake from hoppers | Compatible with vacuum operation | Rake design must handle sintered cake and heat |

### Recoater Types

#### Rigid Blades

A rigid blade is a straight bar, often of tool steel, stainless steel, or ceramic, that skims the powder across the bed at a fixed gap.

- **Advantages:** Precise layer thickness control, low wear (especially ceramic), good compaction by shearing.
- **Disadvantages:** Intolerant of contact. A raised part edge, spatter, or curl can damage the blade or the part, and a damaged blade leaves streaks across all following layers. If a rigid blade strikes a part, a build crash can result.
- **Typical use:** Applications with robust supports and tightly controlled processes, and where long blade life is needed.

#### Soft Blades (Elastomer Blades)

Soft blades are made of silicone, polyurethane, rubber, or similar elastomers.

- **Advantages:** The blade deforms when it meets a high spot, which reduces the chance of a crash. Inexpensive and quick to replace.
- **Disadvantages:** Wear over time, with edge degradation producing grooves in the powder bed. Elastomers can shed particles and can be incompatible with high preheat temperatures, because many polymers degrade at elevated temperature. Elastomers can also deflect with load and thereby change the effective layer thickness [Inference; depends on durometer and geometry].
- **Typical use:** Standard on many L-PBF machines, especially for parts with high recoater-contact risk.

#### Brush Recoaters

Brush recoaters use carbon fiber, stainless steel, or other bristles that sweep over the bed.

- **Advantages:** Flexible, forgiving of surface irregularities and part curl, and able to cope with minor contact. Bristles can make a thin, uniform layer even over uneven topography.
- **Disadvantages:** Less compaction than a rigid blade; bristle wear and fiber shedding contaminate the powder; individual fibers can bend and leave streaks.
- **Typical use:** Machines with high-contact risk, and some high-temperature systems where elastomers would fail.

#### Rollers

Rollers are cylinders that move over the bed, either co-rotating (rolling forward in the direction of travel) or counter-rotating (surface moving opposite to the translation direction).

- **Counter-rotating rollers** tend to fluidize and compact the powder by shear and pressure, and they commonly give the highest packing density of the recoater types. A rotating roller can also pass over small surface defects with less drag.
- **Co-rotating rollers** (rolling in the direction of travel) can cause powder to ride ahead as a bow wave with less shear compaction.
- **Disadvantages:** Greater mechanical complexity (a drive for rotation), possible roller wear or powder adhesion, and the roller diameter and surface finish must be maintained.
- **Typical use:** Used in some commercial and many research systems, and in binder jetting (where roller spreading is the standard approach).

#### Hybrid and Specialized Designs

- **Blade plus roller:** A blade performs the bulk spreading, followed by a compaction roller.
- **Vibrating or ultrasonic blades:** Vibration energy is supplied to the blade or the bed to improve flowability and densification [research and some commercial implementations].
- **Doctor blade with slot-die or hopper:** Combines positive dosing with a leveling edge.
- **Rake (EB-PBF):** A comb- or blade-like rake, commonly metal, drags powder across the plate at high temperature.

#### Recoater Type Comparison

| Type | Compaction | Crash tolerance | Wear/contamination risk | Temperature suitability |
| --- | --- | --- | --- | --- |
| Rigid steel blade | Medium–high | Low | Low wear; may damage parts or blade on contact | High |
| Ceramic blade | Medium–high | Low | Very low wear; brittle | High |
| Soft elastomer blade | Medium | High | Edge wear, particle shedding | Limited by polymer temperature rating |
| Carbon-fiber brush | Low–medium | High | Fiber shedding, wear | Good |
| Counter-rotating roller | High | Medium | Roller wear, powder adhesion | Design-dependent |
| EB-PBF rake | Medium | Medium | Wear at high temperature | Designed for elevated temperature |

This table is a qualitative guide. Actual ranking depends on powder, speed, and machine design.

### Powder Spreading Mechanics

#### Governing Physical Picture

Powder spreading is a **granular flow** problem. The blade or roller moves across a heap of particles, which behave as a combination of solid-like (jammed) and fluid-like (flowing) regions. Important physics includes:

- **Interparticle forces:** Contact (Hertz-type) forces, friction, and cohesive van der Waals forces. For fine powders, cohesion becomes comparable to particle weight.
- **Capillary forces:** Moisture adsorbed on powder produces liquid bridges that raise cohesion and reduce flowability.
- **Electrostatic forces:** Charging during flow can cause clumping or adhesion to the recoater [powder- and humidity-dependent].
- **Mechanical interlocking:** Irregular particles and satellites resist relative motion.
- **Gas–particle interaction:** At atmospheric pressure, gas flow through the bed can matter for very fine powder, while in vacuum it largely vanishes.

#### Cohesion and Bond Number

The **granular Bond number** compares cohesive force with particle weight:

$$Bo_g = \frac{F_{c}}{m g}$$

where $F_c$ is the cohesive force, $m$ is particle mass, and $g$ is gravitational acceleration.

Because particle weight scales with $d^3$ while surface-driven cohesive forces scale roughly with $d$, $Bo_g$ rises sharply as particles shrink. Powders with $Bo_g \gg 1$ tend to agglomerate and spread poorly. This is why very fine fractions (for example below about 10 µm) are limited in PBF powder specifications, even though they could improve packing in principle [qualitative guidance].

#### Layer Thickness and Particle Size

Typical L-PBF powders are in the ≈ 15–63 µm range, with commonly used distributions near 15–45 µm. A common practical guideline is

$$t \gtrsim 2\,d_{90}$$

where $t$ is the layer thickness and $d_{90}$ is the diameter below which 90% of particles (by volume) fall [rule of thumb that varies by source and recoater design].

**Example**

A powder with $d_{90} = 45\ \mu m$ is difficult to spread in 30 µm layers, because the large particles are comparable to or larger than the layer thickness. They are dragged by the recoater, leaving streaks and gaps, or they protrude above the layer. A 60 µm layer is more reliable for this size distribution.

#### Packing Density and Layer Density

The packing fraction of the as-spread layer is

$$\phi = \frac{V_{particles}}{V_{layer}}$$

Typical values for spherical metal powders in PBF are about 0.4–0.6, below random close packing (≈ 0.64 for monodisperse spheres) because the layer is thin, the powder is cohesive, and the recoater compacts it only mildly.

Consequences:

- Low $\phi$ means more shrinkage during melting. A layer of thickness $t$ at packing fraction $\phi$ consolidates to a solid thickness of approximately $\phi\,t$ (neglecting melt-pool and substrate effects), so the part surface drops relative to the powder bed, and the next layer is effectively thicker than nominal [simplified model].
- Higher $\phi$ improves thermal conductivity, reduces shrinkage, and generally reduces porosity.
- Non-uniform $\phi$ produces local lack-of-fusion or keyhole variation.

**Example**

For a 40 µm layer at $\phi = 0.5$, the consolidated solid thickness is about 20 µm. If a part region sits beneath this layer, the recoater will see a surface about 20 µm lower than the surrounding powder, and the next pass will deposit more powder there. This is one reason the effective layer thickness over parts can exceed the nominal value.

#### Powder Flow Characterization

| Metric | What it indicates | Typical test |
| --- | --- | --- |
| Hall or Carney flow rate | Free-flowing behavior | Hall flowmeter (ASTM B213), Carney funnel (ASTM B964) |
| Apparent and tap density | Packing potential | ASTM B212, ASTM B527 |
| Hausner ratio | Cohesiveness: tapped density / apparent density | Calculated; values above about 1.25 suggest poorer flow |
| Angle of repose | Interparticle friction and cohesion | Static or dynamic angle of repose |
| Rheometer dynamic flow energy | Flow response under stress | Powder rheometer (for example FT4-type testers) |
| Particle size distribution | Fine and coarse tails | Laser diffraction (ISO 13320), image analysis |
| Particle morphology | Sphericity, satellites | SEM and image analysis |

Hall flow does not work for some fine or cohesive powders (they may not flow through the funnel at all), so dynamic methods are often used.

The Hausner ratio is

$$H_R = \frac{\rho_{tap}}{\rho_{apparent}}$$

#### Recoater Kinematics and Forces

For a blade moving at speed $v$ across a heap, the powder in front of the blade forms a **powder heap** or bow wave. The main parameters are:

- **Recoater speed $v$:** Typical L-PBF values are of the order of tens to a few hundred mm/s, depending on machine and powder [wide machine-specific range].
- **Gap height or layer thickness $t$:** Set by Z-axis position relative to the blade edge.
- **Blade geometry:** Edge angle, tip radius, and blade length determine how powder is sheared and compacted.
- **Heap size (dose):** The volume of powder in front of the blade.

Qualitative effects:

- **High speed:** More inertia and shear, which can eject or "throw" particles, produce voids behind the blade, and create ripples or streaks. The heap may not feed the gap fast enough. In some studies, spread layer density drops and surface roughness rises with speed [simulation and experimental findings vary by system].
- **Low speed:** Better layer quality in general, but longer build time. Very low speed can produce stick-slip behavior and uneven compaction.
- **Narrow gap relative to particle size:** Particle jamming. Large particles wedge between blade and substrate, creating scratches or dragging particles through the layer.

The dimensionless group sometimes used to describe the regime is the **Froude number** or an inertial number $I$:

$$Fr = \frac{v}{\sqrt{g\,t}}$$

**Example**

For $v = 100\ mm/s = 0.1\ m/s$ and $t = 40\ \mu m = 4\times10^{-5}\ m$, $Fr = 0.1/\sqrt{9.81 \times 4\times10^{-5}} \approx 0.1/0.0198 \approx 5.05$. This shows the translation speed is well above the gravitational velocity scale for a layer this thin, so inertial effects on particle motion should not be neglected. Treat this as a scaling aid and not a design criterion.

#### Particle Jamming and Arching

When the blade gap is a small multiple of particle diameter, particles can form **arches** that bridge the gap and jam. Jammed regions are dragged along, producing streaks.

The tendency can be summarized qualitatively by the ratio of gap to particle diameter, $t / d$. As $t/d$ approaches 1 to 2, jamming becomes probable. This is why the layer thickness guideline above links $t$ to $d_{90}$ and not to the median size.

#### Shear Compaction and Dilation

Granular material under shear can **dilate** or **compact** depending on its initial state. A loosely packed heap compacts when sheared by a blade. A dense heap must dilate to flow. Blades with a shallow leading angle or a flat land ("dwell zone") apply a combination of shear and normal pressure to densify the layer. Counter-rotating rollers amplify shear and normal loading and usually give the densest layers.

#### Interaction with Previously Melted Layers

- The recoater passes over solidified regions and loose powder alternately. The top surface of the part can be slightly above or below the powder level, because of the packing-fraction effect described above.
- **Part curl, super-elevated edges, and spatter** (ejected droplets and particles) can project above the bed, and the recoater makes contact with them. This is the root of many blade-damage events.
- Powder can be dragged away from an edge, trapped in holes, or compacted in channels. Small features and thin walls can be displaced by recoater forces, particularly with a rigid blade.

#### Gas Flow and Spatter in Relation to the Recoater

In L-PBF, a transverse inert gas flow removes spatter and condensate from above the bed. Spatter that lands on the bed is spread or dragged by the recoater. Large spatter particles can exceed the layer thickness and cause scratches.

### Recoater Defects and Diagnosis

| Defect / symptom | Likely causes | Typical mitigation |
| --- | --- | --- |
| Streaks or grooves along recoat direction | Damaged or worn blade; large particle or spatter stuck under the blade; jammed particles | Replace blade; sieve powder; check gap against $d_{90}$; remove debris |
| Short feed (uncovered regions) | Insufficient dose; hopper flow variation; supply piston miscalibration | Increase dose factor; check powder flowability; recalibrate |
| Ripples or waviness | Excessive recoater speed; vibration; stick-slip; electrostatic or cohesive effects | Reduce speed; check mechanics; condition powder |
| Surface "hump" over parts | Part curl or super-elevation; edge swelling from over-melting | Adjust scan strategy and supports; reduce energy near edges |
| Part displaced or blade crash | Rigid blade contact; insufficient anchoring | Use compliant recoater; strengthen supports; reorient parts |
| Low bed density / patchy coverage | Fine, humid, or cohesive powder | Dry powder; adjust PSD; change recoater type or speed |
| Powder agglomerates in layer | Moisture; electrostatics; powder reuse degradation | Dry and sieve powder; control humidity |
| Contamination of powder bed | Blade debris (elastomer, brush bristles) | Inspect and replace consumables on schedule |
| Overhang or lattice collapse | Recoater shear forces on delicate features | Slow recoater; change blade; add supports; rotate parts |

### Layer Thickness Control

#### Nominal and Effective Thickness

The commanded layer thickness $t$ (Z-axis step) is not necessarily the thickness of the powder layer actually deposited above the part. Reasons include:

- **Packing-fraction shrinkage** after melting, as described earlier.
- **Platform deflection and thermal expansion** of the plate.
- **Elastic deflection** of soft blades or brushes.
- **Powder compression** under the blade.

A simplified model for the effective layer thickness over the part after consolidation is

$$t_{eff,n+1} \approx t + (1-\phi)\,t_{eff,n}$$

where $t_{eff,n}$ is the effective thickness of the previously melted layer. Because the sum converges, the steady-state effective thickness is

$$t_{eff,\infty} = \frac{t}{\phi}$$

This is an idealized one-dimensional model that neglects melt-pool depth, remelting of the previous layer, and sidewall effects [Inference; real behavior is more complex].

**Example**

For $t = 40\ \mu m$ and $\phi = 0.5$, the steady-state effective thickness is $40 / 0.5 = 80\ \mu m$ of powder volume that must be melted, producing about 40 µm of solid. Note that after a layer consolidates, the part surface sits about 40 µm below the nominal powder surface level, but the recoater then adds the next layer from that position. In real processes, melt-pool penetration and overlap with the substrate reduce the effect.

#### Calibration Practices

- Calibrate the recoater gap using feeler gauges or machine-provided procedures.
- Check recoater straightness and wear. A blade with 20–50 µm edge irregularities can cause visible layer variation when layer thickness is 30–60 µm.
- Calibrate dose factor by measuring the overflow and bed coverage.
- Compare the powder delivered to powder consumed by the part and supports to monitor consistency.

### Process Parameters and Their Influence

| Parameter | Effect when increased | Practical note |
| --- | --- | --- |
| Recoater speed | Lower density and more defects past a threshold; shorter build time | Optimize per powder and machine |
| Layer thickness | Faster build; lower resolution; easier spreading | Typical L-PBF range 20–100 µm [alloy and machine dependent] |
| Dose factor | More reliable coverage; more powder recirculated | Excess powder collects in overflow |
| Blade tip geometry | Alters shear and compaction | Rounded versus sharp edges behave differently |
| Roller counter-rotation speed | Often increases density to a point | Optimum depends on powder |
| Powder temperature (EB-PBF, hot L-PBF) | Reduces moisture; thermal effects on blade | Check material temperature ratings |
| Relative humidity (L-PBF) | Increases cohesion and agglomeration | Control powder storage and handling |
| Vibration or ultrasonic assist | Can improve flow and density [research and some commercial use] | Needs tuning |

### Recoater Considerations for EB-PBF

- Operation occurs in vacuum with a small helium bleed, so there is little gas drag.
- The bed is held at high temperature, so rakes are made of heat-tolerant metals and cannot rely on elastomers.
- Powder particle sizes are generally larger than in L-PBF, commonly about 45–106 µm, with layer thicknesses of about 50–100 µm [machine- and alloy-dependent].
- The rake may drag semi-sintered powder. Preheat parameters must prevent excessive sintering of the freshly raked layer.
- A charge-sensitive environment makes bed conductivity and sintering essential to avoid smoke events.

### Powder Quality, Reuse and Handling

- **Moisture:** Store powders dry (desiccators or inert-gas storage). Dry powder before use if recommended by the supplier.
- **Sieving:** Remove oversize particles, spatter, and agglomerates before reuse. The sieve mesh is typically chosen relative to the maximum permitted particle size.
- **Blending and lot control:** Maintain traceability and document reuse cycles, because powder evolves with reuse (oxygen pickup, morphology change, PSD shift).
- **Satellites and morphology:** Powders with satellites or irregular shape flow worse than highly spherical gas-atomized powders.
- **Fines accumulation:** Fine fractions can build up with repeated recoating, and may degrade flow.
- **Safety:** Fine metal powders are combustible, and reactive alloys (aluminum, titanium) need strict handling controls. Follow site safety procedures and applicable standards.

### Monitoring and Quality Control

- **Powder bed imaging:** Layerwise cameras detect streaks, short feeds, super-elevated edges, and debris. Image analysis can flag recoater damage before melting.
- **Recoater drive monitoring:** Motor current or torque monitoring can detect unusual drag or contact.
- **Optical tomography and melt pool monitoring** can reveal consequences of poor layer quality indirectly.
- **Scheduled inspection:** Check blade edge condition at defined intervals, and replace consumable blades or brushes according to usage.
- **Layer thickness verification:** Periodic test builds or measurements of the powder bed height.
- **Standards:** Relevant references include ISO/ASTM 52907 (feedstock material characterization) and ISO/ASTM 52904 (metal PBF process practice). Verify current editions and applicability.

### Computational Modeling of Spreading

The discrete element method (DEM) simulates individual particles under contact and cohesive forces and is widely used to study recoating. Typical findings from published DEM and experimental work include [results depend on model assumptions and calibration]:

- Layer density and uniformity degrade as recoater speed rises.
- Wider particle size distributions can help packing but impair flow if fines are excessive.
- Rollers and counter-rotating motion generally yield higher density than blades.
- Cohesion (for example, via a higher surface energy) lowers packing density.

**Example**

The following minimal Python sketch shows how to estimate the scaling of cohesive-to-weight ratio with particle size. It uses a simplified van der Waals-type cohesive force proportional to the particle diameter.

```python
import math

g = 9.81            # m/s^2
rho = 8000.0        # kg/m^3, approximate density of a steel powder
k_cohesion = 1.0e-3 # N/m, assumed effective force-per-diameter scale (illustrative only)

def bond_number(d_um):
    d = d_um * 1e-6
    mass = rho * math.pi * d**3 / 6.0
    weight = mass * g
    f_cohesive = k_cohesion * d   # F_c proportional to d (simplified model)
    return f_cohesive / weight

for d_um in (5, 10, 20, 30, 45, 63):
    print(f"d = {d_um:>2} um   Bo_g ~ {bond_number(d_um):.2f}")
```

**Output**

```text
d =  5 um   Bo_g ~ 3.12e+03
d = 10 um   Bo_g ~ 7.79e+02
d = 20 um   Bo_g ~ 1.95e+02
d = 30 um   Bo_g ~ 8.65e+01
d = 45 um   Bo_g ~ 3.85e+01
d = 63 um   Bo_g ~ 1.96e+01
```

The cohesive coefficient `k_cohesion` is an assumed illustrative value, so the absolute numbers are not predictions for any real powder. The meaningful result is the trend: $Bo_g$ scales as $1/d^2$ under this model, so reducing particle diameter by a factor of 2 raises the cohesion-to-weight ratio by about 4. Real cohesive forces depend on surface chemistry, roughness, humidity, and contact mechanics.

### Illustration: Blade Spreading Cross-Section

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" role="img" aria-label="Side view of a recoater blade spreading powder over a build plate with a supply chamber and overflow bin">
<rect width="800" height="380" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Recoater Blade Powder Spreading (svg_diagram)</text>
<rect x="40" y="170" width="150" height="130" fill="#e6d3a3" stroke="#333333" />
<rect x="40" y="300" width="150" height="14" fill="#8d99ae" stroke="#333333" />
<text x="115" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Supply piston (rises)</text>
<rect x="300" y="190" width="220" height="110" fill="#e6d3a3" stroke="#333333" />
<rect x="300" y="300" width="220" height="14" fill="#8d99ae" stroke="#333333" />
<text x="410" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Build piston (lowers one layer)</text>
<rect x="190" y="170" width="110" height="20" fill="#e6d3a3" stroke="none" />
<rect x="190" y="170" width="110" height="2" fill="#333333" />
<rect x="520" y="170" width="20" height="20" fill="none" />
<rect x="540" y="190" width="150" height="110" fill="#d9d9d9" stroke="#333333" />
<text x="615" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Overflow bin</text>
<rect x="300" y="182" width="220" height="8" fill="#f5ecd2" stroke="#333333" />
<polygon points="215,136 233,136 233,170 215,170" fill="#2f6f4f" />
<path d="M175,170 Q200,142 215,170 Z" fill="#e6d3a3" stroke="#333333" />
<text x="224" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#2f6f4f">Recoater blade</text>
<line x1="240" y1="150" x2="330" y2="150" stroke="#d00000" stroke-width="2" marker-end="url(#arr)" />
<text x="285" y="143" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#d00000">travel v</text>
<line x1="545" y1="182" x2="545" y2="190" stroke="#555555" />
<text x="150" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Powder heap (bow wave)</text>
<line x1="560" y1="178" x2="560" y2="190" stroke="#d00000" stroke-width="1.5" marker-end="url(#arr)" />
<text x="400" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Spread layer (thickness t)</text>
<text x="40" y="360" font-family="Arial, sans-serif" font-size="12" fill="#111111">Excess powder is pushed past the build area into the overflow bin and is later sieved and reused.</text>
</svg>

### Mounting, Maintenance and Replacement of Recoaters

1. **Visual inspection** before every build for nicks, wear, bent bristles, or debris on the blade edge.
2. **Edge geometry check** using a straightedge or backlight method, or a measuring gauge.
3. **Alignment and gap setting** following the OEM procedure, with the plate leveled and cold, and again at operating temperature if the procedure requires it.
4. **Replacement criteria:** Replace on visible damage, repeated streaking, or defined usage hours/builds.
5. **Materials compatibility:** Match blade type with the process temperature and powder. Avoid cross-contaminating alloys with shared brushes or blades.
6. **Cleaning:** Remove powder and spatter from blade holders and guide rails. Static-discharge and solvent-cleaning practices are OEM-specific.
7. **Record keeping:** Log blade type, installation date, builds completed, and any incident of contact.

### Selection Guidelines

| Situation | Typical recoater choice |
| --- | --- |
| General metal L-PBF with moderate risk of curl | Soft blade or brush |
| Production with robust supports and tight process control | Rigid or ceramic blade |
| High-temperature L-PBF builds | Metal, ceramic, or carbon-fiber recoater (avoid elastomer) |
| Fine, cohesive powders; high-density layers desired | Counter-rotating roller or vibration-assisted design |
| Highly crash-prone geometries (thin, tall, curling parts) | Compliant brush or soft blade |
| EB-PBF | Heat-resistant metal rake |

These are general guidelines. Confirm choices against OEM recommendations and qualification data.

**Conclusion**

Recoater selection and powder spreading mechanics set the starting condition for every layer in powder bed fusion. The recoater type (rigid blade, soft blade, brush, roller, or rake) trades compaction and precision against crash tolerance, wear, and temperature compatibility. Powder spreading quality arises from the interaction of dosing strategy, recoater speed and geometry, layer thickness relative to particle size, and powder properties such as size distribution, morphology, moisture, and cohesion. Because layer density and uniformity affect absorptivity, thermal conductivity, and melt stability, spreading faults often show up later as lack-of-fusion porosity, surface streaks, or build crashes. Reliable results come from matching the recoater to the powder and geometry, controlling powder condition, maintaining the blade, and monitoring layers in situ. Specific speeds, thickness ratios, and densities vary by machine, alloy, and powder lot, and should be validated against OEM guidance and qualification testing.

**Related Topics**

- Powder feedstock characterization: particle size distribution, morphology, and flowability
- Powder reuse, aging, sieving, and recovery strategies
- Inert gas flow, spatter generation, and condensate removal
- Layer thickness selection and its effect on resolution and build rate
- Support structure design to resist recoater forces
- In situ monitoring: powder bed imaging and recoater diagnostics
- Discrete element modeling of powder spreading
- Binder jetting powder spreading and roller recoating
- Electron beam PBF powder handling, sintering, and smoke
- Build plate leveling and first-layer calibration
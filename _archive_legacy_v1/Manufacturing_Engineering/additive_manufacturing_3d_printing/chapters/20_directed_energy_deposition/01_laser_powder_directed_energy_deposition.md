## Laser Powder Directed Energy Deposition


### Overview

Laser Powder Directed Energy Deposition (LP-DED) is an additive manufacturing process in which a focused laser beam creates a small molten pool on a substrate or previously deposited material. Metal powder is blown into that pool through a nozzle. The powder melts and fuses, the pool solidifies behind the moving head, and the process repeats track by track and layer by layer. The ISO/ASTM 52900 terminology places it in the Directed Energy Deposition category, defined as a process in which focused thermal energy fuses materials by melting them as they are deposited.

The process appears under many names, including Laser Engineered Net Shaping (LENS), Direct Metal Deposition (DMD), Laser Metal Deposition (LMD), Directed Light Fabrication (DLF), and laser cladding when used for coatings. Naming varies by vendor and region.

Unlike a powder bed process, there is no pre-spread powder layer. The head can move in 3 to 5 axes, which allows large parts, deposition onto existing components, and graded or multi-material builds.

**Key Points**

- Feedstock and energy source are delivered simultaneously and locally, so material can be added to existing parts, which makes LP-DED well suited to repair and feature addition.
- Typical deposition rates and track sizes are larger than those of Laser Powder Bed Fusion (LPBF), a process that selectively melts a pre-spread powder layer. Resolution and surface finish are correspondingly coarser.
- The melt pool is millimeter-scale and is controlled by laser power, scan speed, spot size, and powder mass flow. These variables jointly set track geometry, dilution, microstructure, and defect risk.
- Cooling rates are high (often on the order of $10^2$ to $10^4$ K/s [Unverified: alloy- and parameter-dependent]), which gives fine microstructures but also residual stress and anisotropy.
- Reactive alloys such as titanium require tightly controlled inert atmospheres.
- Parts normally need machining and heat treatment, and critical parts need qualification and nondestructive testing.

### Process Principle

The deposition head carries the laser optics, powder channels, and shielding gas outlets. It travels relative to the workpiece. At the focus of the powder stream, the laser forms a melt pool. Powder particles are heated in flight, enter the pool, and merge with it. As the head moves on, the trailing edge of the pool solidifies into a track whose cross-section is a bead partly fused into the underlying material.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 380" width="100%" role="img" aria-label="Cross-section of a coaxial laser powder DED nozzle, melt pool and deposited track (svg_diagram)">
<title>Coaxial laser powder DED nozzle and melt pool (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Coaxial laser powder DED nozzle and melt pool (svg_diagram)</text>
<polygon points="240,50 400,50 365,190 275,190" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" stroke-width="1.5" />
<polygon points="285,50 355,50 335,190 305,190" fill="none" stroke="currentColor" stroke-dasharray="4 3" />
<polygon points="290,55 350,55 320,282" fill="#D9534F" fill-opacity="0.45" />
<line x1="290" y1="190" x2="320" y2="282" stroke="#E6A23C" stroke-width="2" stroke-dasharray="5 4" />
<line x1="350" y1="190" x2="320" y2="282" stroke="#E6A23C" stroke-width="2" stroke-dasharray="5 4" />
<circle cx="299" cy="217" r="2.5" fill="#E6A23C" />
<circle cx="308" cy="245" r="2.5" fill="#E6A23C" />
<circle cx="341" cy="217" r="2.5" fill="#E6A23C" />
<circle cx="332" cy="245" r="2.5" fill="#E6A23C" />
<line x1="225" y1="205" x2="268" y2="262" stroke="#3B7DD8" stroke-width="2" marker-end="url(#arrowblue)" />
<line x1="415" y1="205" x2="372" y2="262" stroke="#3B7DD8" stroke-width="2" marker-end="url(#arrowblue)" />
<rect x="90" y="300" width="500" height="60" fill="#7F7F7F" fill-opacity="0.3" stroke="currentColor" />
<rect x="120" y="284" width="200" height="16" rx="8" fill="#4F81BD" fill-opacity="0.55" stroke="currentColor" />
<ellipse cx="322" cy="294" rx="34" ry="14" fill="#D9534F" fill-opacity="0.7" stroke="currentColor" />
<ellipse cx="322" cy="306" rx="62" ry="24" fill="none" stroke="currentColor" stroke-dasharray="5 4" />
<line x1="470" y1="255" x2="560" y2="255" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="515" y="245" text-anchor="middle" font-size="12" fill="currentColor">Travel direction</text>
<text x="440" y="100" font-size="12" fill="currentColor">Coaxial nozzle</text>
<line x1="437" y1="97" x2="388" y2="97" stroke="currentColor" />
<text x="440" y="135" font-size="12" fill="currentColor">Laser beam</text>
<line x1="437" y1="132" x2="340" y2="132" stroke="currentColor" />
<text x="440" y="290" font-size="12" fill="currentColor">Melt pool</text>
<line x1="437" y1="287" x2="354" y2="291" stroke="currentColor" />
<text x="255" y="250" text-anchor="end" font-size="12" fill="currentColor">Powder + carrier gas</text>
<line x1="258" y1="247" x2="304" y2="247" stroke="currentColor" />
<text x="215" y="200" text-anchor="end" font-size="12" fill="currentColor">Shielding gas (argon)</text>
<text x="200" y="270" text-anchor="middle" font-size="12" fill="currentColor">Deposited track</text>
<line x1="200" y1="273" x2="200" y2="284" stroke="currentColor" />
<text x="140" y="340" font-size="12" fill="currentColor">Substrate / previous layers</text>
<text x="400" y="345" font-size="12" fill="currentColor">Dashed oval: heat-affected zone</text>
</svg>

The lower edge of the melt pool extends slightly below the original substrate surface. This melted portion of the substrate mixes with the deposit and defines **dilution**.

```mermaid
flowchart TD
    A["CAD model or damaged-part scan"] --> B["Process planning: slicing, toolpath, parameters"]
    B --> C["Machine preparation: substrate, powder, inert atmosphere"]
    C --> D["Deposition: laser, powder feed, motion synchronized"]
    D --> E["In-process monitoring: melt pool, layer height, temperature"]
    E -->|"Closed-loop correction"| D
    D -->|"Build complete"| F["Stress relief, HIP, heat treatment"]
    F --> G["Machining and surface finishing"]
    G --> H["Inspection: NDT, metrology, mechanical testing"]
```

### System Architecture

#### Laser Sources

| Source | Typical wavelength | Notes |
| --- | --- | --- |
| Fiber laser | About 1.07 µm | Most common; efficient, flexible fiber delivery, good absorptivity on many metals |
| Disk laser | About 1.03 µm | High beam quality at high power |
| Direct diode laser | About 0.9 to 1.0 µm | Often a rectangular or top-hat spot; common in cladding; lower beam quality |
| Nd:YAG (lamp- or diode-pumped) | 1.064 µm | Earlier generation, still found in legacy systems |
| CO$_2$ laser | 10.6 µm | Lower metal absorptivity; mostly legacy |
| Blue or green laser | About 0.45 to 0.53 µm | Emerging; improves absorptivity on copper [Unverified: availability and maturity vary] |

Typical industrial power ranges from a few hundred watts in small research systems to several kilowatts in large systems.

#### Deposition Head and Nozzles

| Nozzle type | Powder delivery | Characteristics |
| --- | --- | --- |
| Coaxial annular (continuous ring) | Powder cone surrounds the beam | Direction-independent deposition, good for multi-axis motion |
| Coaxial multi-jet | Three or four discrete ports around the beam | Direction-independent, easier to manufacture; stream uniformity depends on port balance |
| Lateral (off-axis) single injector | Powder delivered from one side | Simple; deposition quality depends on travel direction, so it is mostly used for fixed-direction cladding |

Key head features include a protective window or lens cooled by water and gas, a gas curtain to keep spatter off the optics, a standoff set by the nozzle design, and often a coaxial camera or pyrometer port.

#### Powder Delivery

- **Powder feeders:** rotating-disk, volumetric screw, and fluidized or vibratory designs are all used. Stable, pulse-free mass flow is critical because height and composition follow powder feed rate.
- **Carrier gas:** usually argon (helium is sometimes used), which moves powder through hoses at a controlled flow rate. Hose length, bends, and moisture affect stability.
- **Multiple feeders:** two or more feeders enable in-situ alloying and functionally graded materials by mixing powders in controlled ratios at the head.
- **Powder quality:** spherical gas-atomized powder is typical. Hall flow (ASTM B213) and laser-diffraction particle size analysis (ASTM B822) are common checks. Moist or satellite-laden powder flows poorly.

#### Atmosphere Control

| Approach | Description | Typical use |
| --- | --- | --- |
| Local shielding | Inert gas flows from the nozzle shroud onto the pool | Steels, nickel alloys, cladding, repair in open air |
| Trailing shield | Extra gas shoe that covers hot solidified metal behind the pool | Moderately reactive alloys |
| Inert chamber or glovebox | Sealed enclosure purged to low oxygen and moisture | Titanium, zirconium, refractory and other reactive alloys |

Titanium alloys pick up oxygen and nitrogen at elevated temperature, which embrittles them (an oxygen-enriched surface layer called alpha case is a well-known manifestation). Chamber oxygen targets are often in the tens of ppm or below [Unverified: specification-dependent].

#### Motion Systems

- **Cartesian gantry:** large build volumes, simple kinematics, often 3 axes plus a tilt-rotate table.
- **Robot arm:** 6 axes, flexible reach, lower absolute accuracy, common in large-scale and field repair.
- **Hybrid additive-subtractive machine:** the deposition head and a milling spindle share one machine, so surfaces can be machined between deposition stages, for example before they become inaccessible.
- **Positioners:** tilt-rotate tables or headstock-tailstock fixtures keep the deposition normal to the local surface and enable unsupported overhangs by reorienting the part.

#### Monitoring and Control

| Sensor | Measures | Use |
| --- | --- | --- |
| Coaxial melt pool camera | Pool width, shape, intensity | Closed-loop laser power control |
| Pyrometer (single or two-color) | Pool or surface temperature | Interlayer temperature control, power control |
| Laser line scanner or height sensor | Layer height and profile | Z-increment correction |
| Powder flow sensor | Mass flow | Detecting clogs and drift |
| Oxygen and humidity sensors | Atmosphere quality | Chamber purge verification |
| Acoustic and spectroscopic sensors | Process events | Research and anomaly detection [Inference: maturity varies] |

### Process Physics

#### Beam Delivery and Spot Size

Most systems run with the work surface deliberately offset from the beam waist so that the spot at the work plane reaches 1 to several millimeters. For a Gaussian-like beam, the spot diameter at an axial offset $z$ from the waist is:

$$d(z) = d_0\sqrt{1+\left(\frac{z}{z_R}\right)^2}$$

with the Rayleigh length

$$z_R = \frac{\pi d_0^2}{4 M^2 \lambda}$$

where $d_0$ is the waist diameter, $\lambda$ is the wavelength, and $M^2$ is the beam quality factor. Defocus therefore changes both spot size and intensity. A top-hat profile produces a flatter pool and more uniform track than a Gaussian profile at the same power, though results depend on the optics.

#### Powder Stream Interaction

As the powder stream converges, three effects matter:

1. **Catchment efficiency $\eta_p$:** the fraction of delivered powder that ends up in the deposit. It depends on the overlap between the powder focal spot and the melt pool, standoff, gas flows, and particle size. Powder that misses the pool is wasted or partially sintered onto the surface.
2. **Beam attenuation and preheating:** particles in the beam path absorb and scatter laser light. A simple Beer-Lambert model describes the transmitted intensity:

$$I = I_0\exp(-\beta L), \qquad \beta = n\,\pi r_p^2\,Q_{ext}$$

where $L$ is the interaction path length, $n$ is the particle number density, $r_p$ is the particle radius, and $Q_{ext}$ is the extinction efficiency. Attenuation is commonly a modest fraction of beam power [Unverified: depends on feed rate and geometry], but it rises at high feed rates. Particles that absorb energy are preheated and may be partially molten on arrival.

3. **Powder-gas dynamics:** carrier gas flow, shielding gas flow, and nozzle geometry shape the powder stream. Excessive gas flow can disturb the pool and raise oxygen entrainment, while too little gives a diffuse stream.

#### Mass and Energy Balance

Linear energy input and specific energy are the usual first-order descriptors:

$$E_l = \frac{P}{v}, \qquad E_s = \frac{P}{v\,d}$$

where $P$ is laser power, $v$ is travel speed, and $d$ is spot diameter. Powder feed rate $\dot m$ with catchment efficiency $\eta_p$ gives the deposited mass rate:

$$\dot m_{dep} = \eta_p\,\dot m$$

The deposited mass per unit track length is $\eta_p\dot m / v$, so the track cross-sectional area (fully dense deposit of density $\rho$) is:

$$A_{track} = \frac{\eta_p\,\dot m}{\rho\,v}$$

These metrics are only first-order. Absorptivity, beam profile, powder preheating, and material properties also affect results, so the same $E_l$ can give very different tracks across machines [Inference].

#### Track Geometry and Layer Overlap

If the single-track cross-section is approximated as a parabolic cap of width $w$ and height $h$, then $A_{track} = \frac{2}{3}wh$, and the track height is:

$$h \approx \frac{3\,\eta_p\,\dot m}{2\,\rho\,v\,w}$$

For a flat deposited layer made of parallel tracks, the hatch spacing $s$ relates to the overlap ratio $\phi$ by:

$$s = w(1-\phi)$$

The equal-area criterion for a parabolic profile gives $\phi \approx 1/3$ as the overlap that fills the valleys between neighboring tracks [Inference: idealized profile without track-to-track interaction; practical optima are often in the 30 to 50 percent range and are found experimentally].

A track's wetting angle and aspect ratio $w/h$ indicate bead quality. Very tall narrow beads tend to leave lack-of-fusion voids between tracks, and very flat wide beads usually indicate excess dilution or heat input.

**Dilution** is commonly expressed from the cross-section areas of melted substrate $A_s$ and clad deposit $A_c$:

$$D = \frac{A_s}{A_s + A_c}$$

Cladding for coatings targets low dilution to preserve coating chemistry, while AM builds and repairs need enough dilution to fuse reliably to the substrate. Typical targets are single-digit to low double-digit percent [Unverified: application-dependent].

#### Thermal Field and Cooling Rate

The moving-point-source (Rosenthal) solution for a semi-infinite body gives the temperature in a frame moving with the laser:

$$T - T_0 = \frac{\eta_a P}{2\pi k R}\exp\left[-\frac{v(R+\xi)}{2\alpha}\right]$$

where $\eta_a$ is the absorptivity, $k$ is thermal conductivity, $\alpha$ is thermal diffusivity, $\xi$ is the coordinate along the travel direction relative to the source, and $R$ is the distance from the source. For the thick-plate case, the centerline cooling rate at temperature $T$ is:

$$\frac{\partial T}{\partial t} = -\frac{2\pi k\,v\,(T-T_0)^2}{\eta_a P}$$

The model assumes a point source, constant properties, and a semi-infinite body. Real DED builds are thin-walled and heat accumulates layer to layer, so the formula gives an order-of-magnitude estimate at best [Inference].

#### Solidification and Microstructure

Two local quantities control the solidification microstructure: the thermal gradient $G$ at the liquidus and the solidification front velocity $R$. At the trailing edge of the pool:

$$R = v\cos\theta$$

where $\theta$ is the angle between the travel direction and the normal to the pool boundary. Their combinations set the structure:

- $G/R$ governs morphology: planar, cellular, columnar dendritic, or equiaxed dendritic as the ratio falls.
- $G\cdot R$ is the cooling rate and governs scale. Primary dendrite arm spacing scales approximately as:

$$\lambda_1 \propto G^{-1/2}R^{-1/4}$$

[Inference: exponents depend on alloy and model].

| Change | Effect on $G$, $R$ | Typical consequence |
| --- | --- | --- |
| Higher scan speed | $R$ up, cooling rate up | Finer microstructure, narrower pool |
| Higher laser power | Larger pool, $G$ down | Coarser structure, more dilution, more heat accumulation |
| Substrate or interlayer preheat | $G$ down, cooling rate down | Lower cracking risk, coarser structure |
| Thin walls without dwell | Heat accumulates, $G$ down | Growing pool, geometry drift, coarsening up the wall |

Typical DED microstructural features include epitaxial columnar grains that grow through multiple layers along the build direction, layer-wise banding from reheating by subsequent layers, and texture that produces direction-dependent properties. Thermocapillary (Marangoni) flow in the pool influences pool shape and mixing. Surface-active elements such as oxygen and sulfur can change the direction of that flow.

### Process Parameters

| Parameter | Symbol | Typical range | Primary effect |
| --- | --- | --- | --- |
| Laser power | $P$ | About 300 W to several kW | Pool size, dilution, heat input |
| Spot diameter | $d$ | About 0.5 to 5 mm | Track width, resolution, intensity |
| Travel speed | $v$ | About 5 to 50 mm/s | Heat input, track height, cooling rate |
| Powder feed rate | $\dot m$ | About 2 to 50 g/min | Track height, deposition rate |
| Catchment efficiency | $\eta_p$ | About 0.3 to 0.9 | Material utilization, actual deposit |
| Layer height | $\Delta z$ | About 0.2 to 1.5 mm | Build rate, surface finish, stability |
| Overlap ratio | $\phi$ | About 25 to 50 percent | Layer flatness, lack-of-fusion risk |
| Standoff distance |  | Nozzle-dependent, often 8 to 20 mm | Powder focus, catchment, beam spot |
| Carrier gas flow |  | About 2 to 10 L/min | Powder stream stability |
| Shielding gas flow |  | About 5 to 30 L/min | Oxidation protection, pool disturbance |
| Interlayer dwell or temperature |  | Seconds to minutes, or a target temperature | Heat accumulation, microstructure |

[Unverified: representative literature ranges that vary widely by machine, nozzle, and material. Treat as screening ranges, and confirm with trials.]

**Process window regimes**

| Regime | Typical cause | Observed result |
| --- | --- | --- |
| Insufficient energy | Low $P$ or high $v$ | Poor fusion, lack-of-fusion voids, balling, weak bonding |
| Optimal window | Balanced $P$, $v$, $\dot m$ | Dense, well-bonded tracks, moderate dilution |
| Excess energy | High $P$ or low $v$ | Large pool, high dilution, heat accumulation, sagging, distortion |
| Excess powder | High $\dot m$ for the available power | Unmelted powder, rough surface, porosity |

### Feedstock and Materials

| Alloy family | Examples | LP-DED notes |
| --- | --- | --- |
| Titanium alloys | Ti-6Al-4V | Widely used for large aerospace structures; needs inert chamber or very effective shielding; columnar prior-beta grains and anisotropy; commonly stress relieved or HIP treated |
| Nickel superalloys | IN625, IN718, Waspaloy | IN625 deposits readily; precipitation-strengthened grades are crack-prone and need heat treatment; Laves phase and segregation are common in IN718 |
| Stainless steels | 316L, 17-4PH | Generally forgiving; used for repair, cladding, and tooling |
| Tool steels | H13, maraging steels | High-hardness grades risk cold cracking; preheat and tempering strategies are common |
| Cobalt alloys | Stellite, CoCrMo | Wear- and corrosion-resistant coatings; also biomedical and tooling uses |
| Aluminum alloys | AlSi10Mg, selected high-strength grades | Challenging: high reflectivity and conductivity, oxide films, and hot cracking in many wrought compositions |
| Copper alloys | CuCrZr, bronzes | High reflectivity at about 1 µm is difficult; shorter-wavelength or high-power lasers help |
| Refractory metals | Ta, Nb, W alloys | Very high melting points and oxidation sensitivity; need chamber atmosphere |
| Metal matrix composites | WC-Ni, TiC-Ti | Wear surfaces; particle dissolution and cracking must be managed |
| Graded materials | Steel to nickel alloy, others | Composition gradients through multi-feeder mixing; some combinations form brittle intermetallics, for example titanium with nickel or iron, so compatibility must be checked |

**Powder specification**

- Typical particle size range for DED is coarser than for LPBF, commonly about 45 to 150 µm [Unverified: nozzle-dependent], which gives better flow and lower cost.
- Preferred morphology is spherical with few satellites and low internal gas porosity.
- Chemistry matters, especially oxygen, nitrogen, and hydrogen for titanium, and moisture content for all alloys.
- Powder reuse is possible, since DED recovers only overspray powder, but contamination and oxidation must be tracked [Inference: reuse limits are alloy- and handling-dependent].

### Toolpath and Build Strategy

- **Slicing:** planar layers are standard. Non-planar and conformal slicing is used to deposit onto curved surfaces or to reduce stair-stepping.
- **Fill patterns:** contour passes plus raster (zig-zag or unidirectional), contour-parallel offsets, or spiral fills. Rotating the raster direction between layers (for example by 90 degrees) improves uniformity.
- **Thin walls:** single-track walls have a thickness equal to track width. Wall thickness is therefore quantized in track-width steps unless oscillating or multi-track strategies are used.
- **Corner and turn management:** acceleration and deceleration at corners change the local deposition per unit length. Modulating laser power and powder feed with speed, or using continuous toolpaths, reduces over-deposition at turn points.
- **Start and stop points:** staggered start and stop positions between layers prevent stacked humps.
- **Overhangs:** unsupported overhangs are limited to small angles from the build direction. Larger overhangs need tilted heads or parts, support structures, or hybrid machining.
- **Height control:** the nozzle Z-increment per layer must match the actual layer growth. Mismatch changes standoff, which changes powder focus and spot size and either compounds or corrects the error. Height sensing with closed-loop correction is used to keep this stable.
- **Heat management:** interlayer dwell times, alternating deposition locations, and temperature-based triggers control heat accumulation, which is most severe in thin walls and small features.

**Repair workflow**

1. Inspect and 3D scan the damaged component.
2. Define the repair volume and machine away cracked or degraded material, typically leaving a groove or pocket with smooth transitions.
3. Select a compatible powder, which is usually the base alloy or a matched or upgraded composition.
4. Generate a toolpath from the scanned geometry, and deposit with a small margin of excess material.
5. Stress relieve or heat treat according to the alloy and component requirements.
6. Machine to final dimensions and inspect with nondestructive methods.

### Defects and Mitigations

| Defect or symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Lack-of-fusion voids | Low energy, excessive powder, insufficient overlap, or tall narrow beads | Raise power or lower speed, adjust overlap, reduce feed |
| Gas porosity | Moist powder, powder with entrapped gas, shielding gas turbulence, contamination | Dry powder, use high-quality powder, tune gas flows, clean the substrate |
| Cracking (solidification or liquation) | Wide freezing range, high restraint, segregation | Adjust composition, preheat, lower energy density, modify the path |
| Strain-age cracking | Precipitation-hardening superalloys during post-weld heat treatment | Use controlled heat treatment schedules and slow heating rates [Unverified: alloy-specific] |
| Cold cracking | Hard martensitic structures in tool steels and high-carbon steels | Preheat, interpass temperature control, tempering |
| Excessive dilution | High power or low speed | Reduce power, increase speed or powder feed |
| Poor surface finish | Partially melted powder, coarse stair-stepping, large tracks | Lower powder feed, smaller layers, machine afterward |
| Geometry drift (growing walls, sagging) | Heat accumulation, Z-increment mismatch | Dwell times, power ramp-down, height feedback |
| Corner humps and end craters | Acceleration effects and start-stop points | Power and feed modulation, staggered start points |
| Oxidation or discoloration | Inadequate shielding or hot metal exposed to air | Improve shielding, add trailing shields, use an inert chamber |
| Unmelted or loose powder inclusions | Excess feed, misaligned stream | Re-align nozzle, adjust standoff, reduce feed rate |
| Delamination between layers | Insufficient penetration, oxide films | Increase energy, clean between layers, tighten atmosphere control |

### Residual Stress and Distortion

Localized heating and constrained cooling leave tensile stresses near the top of the deposit and compressive stresses in the substrate. The elastic upper bound for a fully constrained thermal contraction is:

$$\sigma \approx E\,\alpha\,\Delta T$$

where $E$ is Young's modulus, $\alpha$ is the coefficient of thermal expansion, and $\Delta T$ is the temperature drop. Real stress cannot exceed the local yield strength, which also falls with temperature, so this expression is an upper bound for illustration. For example, with $E \approx 110$ GPa, $\alpha \approx 9\times10^{-6}$ K$^{-1}$, and $\Delta T = 600$ K, the estimate is about 594 MPa [Unverified: representative titanium-alloy values].

**Mitigation**

- Preheat the substrate or maintain a controlled interpass temperature.
- Balance the deposition sequence by alternating zones and directions to reduce directional bias.
- Use thicker, stiffer substrates, or keep the part clamped until stress relief.
- Apply stress relief heat treatment before releasing parts from the base plate.
- Use in-process peening or interlayer rolling where available [Unverified: equipment-dependent].

### Post-Processing

- **Stress relief:** commonly performed before part removal and any wire EDM or machining that would release stress and distort the part.
- **Hot isostatic pressing (HIP):** closes internal porosity and lack-of-fusion voids that are not connected to the surface, improving fatigue performance.
- **Heat treatment:** solution and aging for precipitation-hardened alloys, annealing for titanium alloys, and tempering for martensitic steels. Schedules must be validated for the as-deposited microstructure, which differs from wrought material.
- **Machining:** as-built surfaces are rough, so a machining allowance of roughly 1 mm to several millimeters is typical [Unverified: depends on part size, process stability, and geometry].
- **Surface finishing:** polishing, shot peening, or chemical treatments are applied to final surfaces as the application requires.
- **Inspection:** dimensional scanning, dye-penetrant testing, radiography or CT, ultrasonic testing, and metallography.

### Applications

| Application | Description | Why LP-DED fits |
| --- | --- | --- |
| Repair and remanufacturing | Turbine blade tips, seals, dies, molds, shafts, rails | Deposits only the missing material onto an existing part |
| Coatings and cladding | Wear-, corrosion-, or heat-resistant overlays | Metallurgical bond, thick coatings, local application |
| Large near-net-shape parts | Aerospace structural components, pressure vessels | Large build envelopes and high deposition rate compared with powder bed methods |
| Feature addition | Adding bosses, flanges, or ribs to forged or cast preforms | Hybrid manufacturing reduces machining waste |
| Functionally graded structures | Composition varying through the part | Multiple feeders and in-situ mixing |
| Tooling | Conformal-cooled or hard-faced tooling, die repair | Local property tailoring |
| Research alloys and prototypes | Rapid alloy screening, compositional libraries | In-situ blending of elemental or master alloy powders |

### Process Comparison

| Criterion | LP-DED | Laser wire DED | Arc-based wire DED (WAAM) | LPBF |
| --- | --- | --- | --- | --- |
| Feedstock | Powder | Wire | Wire | Powder |
| Energy source | Laser | Laser | Electric arc | Laser |
| Material utilization | Moderate, losses depend on catchment | High | High | High with powder recycling |
| Deposition rate | Moderate | Moderate to high | High | Low to moderate |
| Feature resolution | Millimeter scale | Millimeter scale | Coarser | Fine, sub-millimeter |
| As-built surface finish | Rough, tens of µm Ra [Unverified] | Rough | Roughest | Smoother |
| Part size | Large | Large | Very large | Limited by build chamber |
| Repair on existing parts | Excellent | Good | Good | Difficult |
| Multi-material and grading | Excellent | Limited | Limited | Limited |
| Geometric complexity | Moderate | Moderate | Low to moderate | High |

Rankings are generalizations and vary by system, material, and process settings.

### Qualification and Standards

| Standard or guide | Scope |
| --- | --- |
| ISO/ASTM 52900 | General additive manufacturing terminology and process categories |
| ASTM F3187 | Guide for directed energy deposition of metals |
| AWS D20.1 | Specification for fabrication of metal components using additive manufacturing |
| NASA-STD-6030 | Additive manufacturing requirements for spaceflight systems |
| ASTM B213 and ASTM B822 | Powder flow rate and particle size distribution test methods |

[Unverified: confirm current editions and applicability for your industry and customer.]

Typical qualification activities include documenting machine and powder lots, defining and freezing a parameter set, building witness coupons alongside parts, mechanical testing in multiple orientations, chemistry checks (including oxygen, nitrogen, and hydrogen for titanium), microstructure and porosity evaluation, and nondestructive testing of finished parts.

### Safety

- **Laser radiation:** industrial DED lasers are Class 4. Use interlocked enclosures, rated eyewear for the specific wavelength, and controlled access.
- **Metal powder hazards:** fine metal powders can form combustible dust clouds. Reactive powders such as titanium and aluminum add fire risk, so ground equipment, avoid ignition sources, and keep Class D extinguishing media available.
- **Inert gas hazard:** argon displaces oxygen, so chamber work and enclosed spaces need oxygen monitoring and entry procedures.
- **Fumes and respirable particles:** use extraction and filtration. Consult safety data sheets, since some alloys contain nickel, cobalt, or chromium compounds with specific exposure limits.
- **Hot parts and spatter:** wear appropriate protective equipment, and let parts cool before handling.
- **Powder handling:** wear gloves and respiratory protection as indicated, and use dedicated powder handling and recycling procedures.

### Worked Calculation

The script estimates linear energy, specific energy, track height, deposition rate, build time, and thick-plate cooling rate for a representative Ti-6Al-4V single track. It is an illustrative first-order sketch. Real behavior varies with machine, optics, powder, and atmosphere.

**Example**

```python
import math


def track_metrics(power_w, speed_mm_s, spot_mm, feed_g_s,
                  catch_eff, density_g_mm3, width_mm):
    linear_energy = power_w / speed_mm_s                       # J/mm
    specific_energy = power_w / (speed_mm_s * spot_mm)         # J/mm^2
    mass_per_length = catch_eff * feed_g_s / speed_mm_s        # g/mm
    area = mass_per_length / density_g_mm3                     # mm^2
    height = 3.0 * area / (2.0 * width_mm)                     # mm, parabolic cap
    dep_g_h = catch_eff * feed_g_s * 3600.0                    # g/h
    dep_cm3_h = dep_g_h / (density_g_mm3 * 1000.0)             # cm^3/h
    return {
        "linear_energy": linear_energy,
        "specific_energy": specific_energy,
        "mass_per_length": mass_per_length,
        "area": area,
        "height": height,
        "dep_g_h": dep_g_h,
        "dep_cm3_h": dep_cm3_h,
    }


def cooling_rate_thick_plate(k_w_mk, speed_m_s, delta_t_k, absorbed_power_w):
    # Rosenthal thick-plate centerline cooling rate magnitude, K/s
    return 2.0 * math.pi * k_w_mk * delta_t_k ** 2 * speed_m_s / absorbed_power_w


if __name__ == "__main__":
    P = 1000.0          # W
    v = 10.0            # mm/s
    d = 2.5             # mm
    mdot = 0.10         # g/s (6 g/min)
    eta_p = 0.6         # catchment efficiency (assumed)
    rho = 0.00443       # g/mm^3 (4.43 g/cm^3)
    w = 2.5             # mm, track width (assumed equal to spot)

    m = track_metrics(P, v, d, mdot, eta_p, rho, w)
    print(f"Linear energy:        {m['linear_energy']:.1f} J/mm")
    print(f"Specific energy:      {m['specific_energy']:.1f} J/mm^2")
    print(f"Mass per length:      {m['mass_per_length']:.5f} g/mm")
    print(f"Track area:           {m['area']:.3f} mm^2")
    print(f"Track height:         {m['height']:.3f} mm")
    print(f"Deposition rate:      {m['dep_g_h']:.1f} g/h ({m['dep_cm3_h']:.2f} cm^3/h)")

    volume_cm3 = 50.0
    hours = volume_cm3 / m["dep_cm3_h"]
    print(f"Pure deposition time for {volume_cm3:.0f} cm^3: {hours:.2f} h")

    eta_a = 0.35        # absorptivity (assumed)
    rate = cooling_rate_thick_plate(
        k_w_mk=20.0, speed_m_s=v / 1000.0,
        delta_t_k=1650.0 - 25.0, absorbed_power_w=eta_a * P)
    print(f"Thick-plate cooling rate at 1650 C: {rate:.2e} K/s")
```

**Output**

```plaintext
Linear energy:        100.0 J/mm
Specific energy:      40.0 J/mm^2
Mass per length:      0.00600 g/mm
Track area:           1.354 mm^2
Track height:         0.813 mm
Deposition rate:      216.0 g/h (48.76 cm^3/h)
Pure deposition time for 50 cm^3: 1.03 h
Thick-plate cooling rate at 1650 C: 9.48e+03 K/s
```

**Practical notes**

- The deposition time ignores travel moves, dwell times, laser-off segments, and start-stop effects, which commonly add substantially to real build time.
- The absorptivity (0.35), catchment efficiency (0.6), and thermal conductivity (20 W/m·K) are assumed values. Calibrate against measured tracks.
- The thick-plate cooling formula overestimates stability for thin walls and does not capture heat accumulation, so measured cooling rates in real builds differ [Inference].

### Parameter Influence Map

```mermaid
flowchart LR
    P["Laser power"] --> MP["Melt pool size and temperature"]
    V["Scan speed"] --> MP
    V --> MD["Mass deposited per unit length"]
    M["Powder feed rate"] --> MD
    MP --> DIL["Dilution and fusion"]
    MD --> H["Track height and width"]
    MP --> H
    MP --> TG["Thermal gradient and solidification rate"]
    TG --> MS["Microstructure and anisotropy"]
    DIL --> Q["Bond quality and defects"]
    H --> Q
    MS --> Q
```

**Conclusion**

LP-DED builds metal parts by feeding powder into a laser-generated melt pool, which gives it large build volumes, graded and multi-material capability, and the ability to add material to existing components. Its geometric accuracy and surface finish are coarser than powder bed processes, and heat accumulation, residual stress, anisotropy, and defects such as lack of fusion and cracking require parameter development, monitoring, and post-processing. Qualified parameter windows, controlled atmospheres for reactive alloys, and thorough inspection are what make LP-DED reliable for repair and for large near-net-shape parts.

**Related Topics**

- Wire-fed laser DED and arc-based wire DED (WAAM)
- Electron beam DED
- Laser cladding and hardfacing for coatings
- Melt pool monitoring and closed-loop control
- Functionally graded materials and in-situ alloying
- Hybrid additive-subtractive manufacturing
- Multi-axis and non-planar toolpath planning
- Repair strategy and scan-to-repair workflows
- Residual stress measurement and distortion prediction
- Thermal-fluid and finite element simulation of DED
- Heat treatment and HIP for DED materials
- Qualification, certification, and nondestructive testing of AM parts
## Coaxial and Embedded Printing


Coaxial printing and embedded printing are two specialty extrusion strategies that overcome the limits of depositing a single, self-supporting filament onto a flat surface. **Coaxial printing** extrudes two or more fluids concentrically through a nozzle-in-nozzle arrangement, producing core-shell fibers, hollow tubes, or insulated wires in a single pass. **Embedded printing** extrudes ink into a yield-stress support bath or an uncured matrix that holds the ink in place, so soft, low-viscosity, or freeform structures (overhangs, channels, branching networks) can be written in three dimensions without needing layer-by-layer self-support. The two are often combined: a coaxial nozzle writing a hollow, crosslinking tube inside a support bath is a common route to perfusable channels.

### Scope and Definitions

| Term | Meaning |
| --- | --- |
| **Coaxial (core-shell) extrusion** | Concentric flow of two or more fluids through nested needles or channels, yielding layered fibers. |
| **Triaxial extrusion** | Three concentric streams, giving core, intermediate, and outer layers. |
| **Core stream / shell stream** | Inner and outer fluids of a coaxial nozzle; the core may become a solid, a liquid, or a void after processing. |
| **Fugitive (sacrificial) ink** | An ink printed temporarily and later removed to leave channels or voids. |
| **Support bath / support matrix** | A yield-stress medium (microgel, granular gel, nanoclay gel, or filled oil) that holds ink in place during printing. |
| **Embedded 3D printing** | Writing ink into a support bath or uncured matrix, often along freeform, non-planar paths. |
| **Granular (jammed microgel) medium** | A bath made of swollen polymer microparticles that behaves as a solid below its yield stress and flows locally around a moving nozzle. |
| **Yield stress ($\tau_y$)** | Stress below which a material behaves as an elastic solid. |
| **Self-healing bath** | A bath whose structure recovers quickly after the nozzle passes, closing the nozzle track. |
| **Plateau–Rayleigh instability** | Surface-tension-driven breakup of a thin fluid thread into droplets. |

**Key Points**

- Coaxial printing controls internal architecture through flow-rate ratios; embedded printing controls external shape through bath rheology.
- In both methods, rheology, interfacial tension, and crosslinking kinetics decide whether a filament stays continuous or breaks up.
- At typical printing scales, flow is strongly laminar (Reynolds number far below one), so viscous and capillary effects dominate over inertia.
- Both approaches introduce extra steps: aligning nested nozzles and synchronizing pumps for coaxial work, and bath preparation, compatibility, and removal for embedded work.

### Coaxial Printing

#### Nozzle Architectures

| Architecture | Description | Typical use |
| --- | --- | --- |
| **Needle-in-needle** | A small needle concentric inside a larger one, often with a Luer-lock side port for the shell stream | Lab-scale core-shell fibers and hollow tubes |
| **Tip geometry: flush, protruding, or recessed core** | The core needle tip is level with, beyond, or behind the outer nozzle exit | Controls where the streams meet and how the interface forms |
| **Microfluidic or 3D-printed coaxial head** | Channels printed or machined with integrated inlets | Smaller, repeatable geometries and multi-layer streams |
| **Triaxial nozzle** | Three nested channels | Core-shell-shell structures, insulated conductors with a protective layer |
| **Multi-core or multi-material heads** | Several cores inside one shell, or switchable inlets | Bundled channels and graded compositions |

Concentricity matters. An eccentric core produces uneven shell thickness, and nozzle tolerances of a small fraction of the shell thickness are desirable [Inference; the tolerable eccentricity depends on the wall-to-diameter ratio].

#### Material Pairings and Solidification

| Pairing | Solidification mechanism | Result |
| --- | --- | --- |
| **Alginate shell + calcium chloride core or bath** | Ionic crosslinking by calcium ions | Hollow hydrogel tubes or core-shell fibers |
| **Photocurable shell + fugitive or liquid core** | UV or visible light crosslinks the shell | Fibers with removable cores or liquid-filled lumens |
| **Thermoreversible gel core (for example a poloxamer) + elastomer shell** | The core is liquefied by cooling and drained after the shell cures | Embedded microchannels |
| **Conductive core + insulating shell** | Shell cures or dries | Insulated wires and cables |
| **Active-material core + polymer shell** | Shell dries or crosslinks | Battery or sensor fibers |
| **Thermoplastic coextrusion (FFF)** | Cooling | Two-material filaments or continuous-fiber impregnation [adjacent technology] |

Diffusion-limited crosslinking (for example calcium ions moving into an alginate wall) takes a time of the order of the wall thickness squared divided by the ion diffusivity, which sets a lower limit on the residence time before the tube can hold its own shape.

#### Flow and Geometry

For incompressible, non-mixing fluids with concentric flow, mass conservation fixes the dimensions of the deposited fiber. If the total volumetric flow rate is $Q_t = Q_c + Q_s$ and the fiber is deposited at speed $v$, then:

$$d_f = \sqrt{\frac{4Q_t}{\pi v}}, \qquad d_c = d_f\sqrt{\frac{Q_c}{Q_t}}, \qquad t_{wall} = \frac{d_f - d_c}{2}$$

where $d_f$ is the outer fiber diameter, $d_c$ the core diameter, and $t_{wall}$ the shell thickness. The ratio $d_c/d_f = \sqrt{Q_c/Q_t}$ is tuned by changing the flow-rate ratio rather than swapping nozzles.

For a Newtonian fluid in the core needle (radius $R_c$, length $L$), the pressure drop follows Hagen–Poiseuille:

$$\Delta P_c = \frac{8\mu_c L Q_c}{\pi R_c^4}$$

and for a Newtonian fluid in the annulus between an inner radius $R_i$ and an outer radius $R_o$:

$$Q_s = \frac{\pi \Delta P_s}{8\mu_s L}\left[R_o^4 - R_i^4 - \frac{(R_o^2 - R_i^2)^2}{\ln(R_o/R_i)}\right]$$

Real inks are usually shear-thinning or yield-stress fluids, so these formulas give an estimate only. The Reynolds number, $Re = \rho V D_h/\mu$, is typically far below one in these systems, so flow is laminar.

The capillary number $Ca = \mu v/\Gamma$ (with $\Gamma$ the interfacial tension) compares viscous to interfacial forces, and low values mean surface tension strongly influences filament stability.

#### Interfacial Behavior and Instabilities

- **Viscosity ratio:** in co-flowing laminar streams, the less viscous fluid tends to migrate toward the high-shear wall region (a lubrication-like encapsulation effect), so the viscosity ratio between core and shell affects the interface position and shape [general rheological behavior; confirm for each pair].
- **Plateau–Rayleigh breakup:** a low-viscosity liquid core or thin fluid shell can bead up into droplets before it solidifies, so solidification must outpace breakup.
- **Interface mixing:** miscible core and shell fluids interdiffuse, which blurs the interface and can crosslink unexpectedly.
- **Start-up transients:** the core often lags the shell at the beginning of a print, giving solid fiber without a lumen, and prime flow before moving.
- **Backflow:** if core pressure drops below the shell pressure, shell fluid can flow into the core channel.

#### Hardware and Control

| Element | Practice |
| --- | --- |
| **Pumps** | Independent syringe or volumetric pumps for each stream, ideally with flow control rather than pure pressure control, to hold the ratio $Q_c/Q_s$ constant |
| **Synchronization** | Start, stop, and speed changes must change both flows together to avoid thickness changes at corners |
| **Valves** | Shutoff valves reduce dripping and cross-flow between streams |
| **Nozzle alignment** | Use concentric fixtures and inspect under a microscope |
| **Needle materials** | Stainless steel or glass; the core needle wall thickness reduces the available flow area and sets a minimum shell gap |
| **Crosslink delivery** | Crosslinker from the core, from a bath, or from a mist, or a light source integrated with the head |

### Embedded Printing

#### Support Baths and Matrices

| Bath type | Examples | Notes |
| --- | --- | --- |
| **Granular microgel** | Carbomer (Carbopol) microgels, gelatin microparticles, agarose or alginate microgels | Self-healing, transparent, and tunable yield stress; the gelatin-microparticle approach (as in FRESH-type printing) can be melted away at body-temperature warming |
| **Nanoclay gel** | Laponite suspensions | Shear-thinning, thixotropic, and compatible with many aqueous inks |
| **Filled oil** | Silicone or mineral oil with fumed silica | Used for aqueous inks, such as hydrogels, because the oil is immiscible |
| **Polymer solution gels** | Poloxamer (Pluronic) gels | Thermoreversible and easily removed by cooling |
| **Uncured elastomer matrix** | Silicone with a rheology modifier | The matrix is the final material and is cured around the printed ink (for example conductive or fugitive channels) |
| **Cell-dense matrices** | Aggregates of cells used as a living support | Used for sacrificial writing into functional tissue (SWIFT-type approaches) |
| **Emulsion-based media** | Concentrated emulsions as the bath | Specialized soft-matter supports |

#### Requirements for a Good Bath

| Requirement | Why it matters |
| --- | --- |
| **Yield stress high enough to hold the ink** | Prevents sinking, floating, and spreading of the extruded filament |
| **Fast structural recovery (self-healing)** | The track left by the nozzle closes quickly, so there are no voids or crevasses |
| **Low yield zone around the nozzle** | Limits the region disturbed by the moving nozzle, preserving previously printed lines |
| **Chemical compatibility** | The bath must not damage, swell, or inhibit crosslinking of the ink |
| **Compatible crosslinking** | Ionic, pH, thermal, or light-triggered gelation must work inside the bath |
| **Optical transparency** | Needed for light-based curing and for monitoring |
| **Density near the ink** | Reduces buoyancy-driven drift in large prints |
| **Removability** | The bath should melt, dissolve, wash out, or be a final matrix without damaging the print |
| **Sterility and biocompatibility (for bioprinting)** | Bath components must be compatible with cells |

#### Physical Criteria

The bath is modeled as a Herschel–Bulkley fluid:

$$\tau = \tau_y + K\dot{\gamma}^n \quad (\tau > \tau_y)$$

and several scaling arguments guide formulation:

1. **Filament stability against capillary breakup.** An embedded thread of radius $a$ with interfacial tension $\Gamma$ has a Laplace pressure scale $\Gamma/a$. A common design rule is that the bath yield stress should exceed this scale to suppress Plateau–Rayleigh breakup, so thinner filaments require higher yield stress:

$$\tau_y \gtrsim \frac{\Gamma}{a}$$

[Inference based on scaling arguments; confirm experimentally for a given ink-bath pair.]

2. **Buoyancy.** For a sphere of radius $R$ and density difference $\Delta\rho$, the bath holds it if the yield parameter $Y = \tau_y/(\Delta\rho g R)$ exceeds a critical value of about 0.143 (the classical result for a sphere in a Bingham fluid). For millimeter-scale features, the required yield stress is only of order one pascal or less, so buoyancy rarely dominates over the capillary criterion at small scales, though it matters for larger volumes and large density differences.
3. **Bath yielding around the nozzle.** The shear rate near a moving nozzle of outer diameter $D_o$ is of order $v/D_o$, so the bath must yield locally (stress above $\tau_y$) but recover behind the nozzle. The bath's healing time $t_{heal}$ sets a trailing void length of about $v\,t_{heal}$. Fast recovery relative to nozzle speed keeps the track closed [scaling estimate].
4. **Viscous breakup time scale.** A viscous thread of viscosity $\mu$ and radius $a$ breaks up on a time scale of order $\mu a/\Gamma$ [scaling]. If the ink solidifies or the bath restrains it faster than this, the filament survives.

#### Inks for Embedded Printing

Because the bath supports the ink, inks can have much lower viscosity and yield stress than those for printing in air:

- Hydrogels (alginate, collagen, fibrin, GelMA, and similar), often with crosslinking triggered by pH, temperature, ions, or light
- Silicones and other elastomer precursors
- Fugitive inks, such as thermoreversible poloxamer gels, removed after matrix cure
- Conductive inks and liquid metals, written into elastomer matrices to form stretchable circuits
- Cell suspensions and cell aggregates in biological applications
- Epoxy and other thermoset precursors in matrix-based approaches

#### Path Planning and Process Parameters

| Parameter | Guidance |
| --- | --- |
| **Nozzle geometry** | Thin-walled, small-outer-diameter nozzles disturb less bath; the outer diameter, not just the bore, sets the disturbed region |
| **Travel speed** | Typically a few to tens of millimeters per second; higher speeds require faster bath recovery |
| **Filament diameter** | $d \approx \sqrt{4Q/(\pi v)}$ for a round filament, since there is little gravity flattening in the bath |
| **Flow matching** | Ink flow must match speed to avoid thinning or beading |
| **Line spacing** | Keep adjacent paths farther apart than the nozzle outer diameter plus a margin so passing nozzles do not drag earlier lines [heuristic] |
| **Intersections and crossings** | Plan the sequence so that the nozzle does not cut through previously printed lines, or accept merging at deliberate junctions |
| **Continuous paths** | Minimize starts and stops; start and stop in bath regions where defects are acceptable |
| **Bath depth and evaporation** | Cover or humidify to avoid skin formation on the surface |
| **Bubble control** | Degas the bath, and avoid entraining air during loading |

#### Harvest and Post-Processing

- **Crosslink fully** before removing from the bath (light, temperature, ions, or time).
- **Remove the bath** by melting (for example gelatin microparticles by warming), dilution, washing, or buffer exchange, taking care not to damage the print.
- **Retained matrix:** for elastomer matrices, cure the whole block and (for fugitive channels) liquefy and evacuate the fugitive ink, then rinse.
- **Perfusion or sealing** for channel structures, along with leak and pressure testing.
- **Sterilization and culture** steps in biological work, with compatibility checks.

### Combined Coaxial Embedded Printing

Printing a coaxial nozzle inside a support bath allows hollow tubes, multilayer vessels, and branching networks. Typical features:

- A crosslinking shell and a liquid or fugitive core produce a perfusable lumen.
- The bath provides support for freeform branching and overhangs while the shell gels.
- Crosslinker can be supplied by the bath itself, by the core, or by both, which changes the wall asymmetry.
- Wall thickness and lumen diameter are controlled by the flow-rate ratio, and the outer diameter by total flow and speed.
- The nozzle disturbance zone is larger than for a single needle, so line spacing must be larger.

### Defects and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| **Eccentric core or uneven wall** | Misaligned needles | Improve concentricity, use alignment fixtures |
| **No lumen at start of print** | Core lags shell | Prime the core and delay motion until both streams are steady |
| **Intermittent or beaded core** | Capillary instability or pump pulsation | Increase core viscosity, solidify faster, and use pulsation-free pumps |
| **Collapsed or kinked hollow tubes** | Wall too thin, low modulus, or slow crosslinking | Increase wall thickness, concentration, or crosslinker delivery |
| **Shell rupture or leaks** | Weak gel or excess internal pressure | Adjust crosslinking and flow rate, and check for damage when removing from the bath |
| **Shell fluid in the core channel** | Backflow from pressure imbalance | Match pressures and use check valves |
| **Core clogging** | Small bore, agglomerates, or premature gelation | Filter inks and avoid contact with crosslinker inside the nozzle |
| **Voids or crevasses behind nozzle** | Slow bath recovery or excessive speed | Slow down, reduce nozzle size, and reformulate for faster healing |
| **Filament beading in bath** | Yield stress below $\Gamma/a$ scale or slow solidification | Increase bath yield stress, lower interfacial tension, or speed up crosslinking |
| **Earlier lines dragged or cut** | Insufficient spacing or bath too weak | Increase spacing and yield stress, and plan non-intersecting paths |
| **Ink spreads or diffuses into bath** | Miscibility or slow gelation | Use immiscible systems or faster crosslinking |
| **Floating or sinking features** | Density mismatch with weak bath | Match densities and increase yield stress |
| **Bath drying or skinning** | Evaporation | Cover, humidify, or use an oil layer |
| **Bubbles in bath or print** | Air entrainment | Degas, load carefully, and avoid cavitation at the nozzle |
| **Distortion on release** | Residual stress or incomplete crosslinking | Complete crosslinking before harvest, and release gently |

### Characterization

| Technique | Purpose |
| --- | --- |
| **Rheometry of bath and ink** | Flow curve, yield stress, amplitude sweep, and thixotropic recovery (step-shear) |
| **Interfacial tension measurement (pendant drop)** | $\Gamma$ for the ink-bath or core-shell pair |
| **Fluorescence or confocal imaging** | Core-shell geometry, lumen, and interface quality |
| **Micro-CT or optical coherence tomography** | Channel networks and internal structure |
| **Perfusion and leak testing** | Flow resistance, patency, and leaks |
| **Burst pressure testing** | Wall strength of tubes |
| **Tensile testing of fibers** | Mechanical properties |
| **Swelling and degradation tests** | Stability of hydrogel structures |
| **Cell viability assays** | Biocompatibility in bioprinting |
| **Optical transmittance** | Bath clarity and light penetration for curing |
| **Dimensional measurement** | Filament diameter, wall thickness, and lumen diameter versus design |

### Applications

- Vascularized tissue constructs and perfusable channels for bioprinting
- Hollow hydrogel tubes and vessel models
- Soft robotics with embedded fluidic channels and sensors
- Microfluidic devices made by sacrificial channel printing in elastomers
- Stretchable circuits and strain sensors with conductive inks or liquid metals embedded in silicone
- Insulated fibers and wires, and battery or sensor fibers from core-shell extrusion
- Microvascular networks in composites for self-healing or thermal management
- Freeform structures printed in space, such as soft sculptures and lattices, without self-supporting layers
- Drug delivery fibers and encapsulation

### Safety

- **Biological work** requires appropriate biosafety practice, sterile technique, and compliance with institutional rules.
- **Crosslinkers and photoinitiators** can be irritants or sensitizers; some crosslinkers (for example aldehydes) are toxic, so consult the safety data sheet.
- **Fine powders** (for example Carbopol and nanoclay) can irritate the respiratory tract when dry; handle in a ventilated area.
- **Liquid metals** such as gallium alloys corrode aluminum and stain surfaces.
- **Oils, solvents, and uncured silicones or epoxies** need ventilation and skin protection, and some are flammable.
- **UV and intense light sources** need eye protection.
- **Pressurized cartridges and fittings** should be rated for the working pressure.
- **Waste** from baths, crosslinkers, cell-containing materials, and metal-containing inks should be disposed of according to local regulations.

### Worked Calculation

**Example**

A coaxial nozzle has a core needle with inner radius 0.2 mm and outer radius 0.3 mm, inside a shell nozzle of inner radius 0.5 mm, with a 15 mm effective length. The core flow is 1.0 mm³/s of a fluid of viscosity 5 Pa·s, and the shell flow is 3.0 mm³/s of a fluid of viscosity 20 Pa·s (both assumed Newtonian for simplicity). The fiber is deposited at 10 mm/s. For embedded printing, the ink-bath interfacial tension is assumed to be 0.03 N/m, and the bath is an assumed Herschel–Bulkley fluid with $\tau_y = 30$ Pa, $K = 15$ Pa·s$^n$, and $n = 0.4$, with a 0.6 mm nozzle outer diameter.

```python
import math

# 1. Coaxial fiber geometry from mass conservation
Qc, Qs, v = 1.0, 3.0, 10.0           # mm^3/s, mm^3/s, mm/s
Qt = Qc + Qs
d_f = math.sqrt(4 * Qt / v / math.pi)
d_c = d_f * math.sqrt(Qc / Qt)
wall = (d_f - d_c) / 2
print(f"Fiber area (mm^2): {Qt/v:.2f}")
print(f"d_f = {d_f:.3f} mm, d_c = {d_c:.3f} mm, wall = {wall:.3f} mm")
for qc in (0.5, 1.0, 2.0):
    qt = qc + Qs
    df = math.sqrt(4 * qt / v / math.pi)
    dc = df * math.sqrt(qc / qt)
    print(f"Qc={qc}: d_f={df:.3f}, d_c={dc:.3f}, wall={(df-dc)/2:.3f}, d_c/d_f={dc/df:.3f}")

# 2. Pressure drops (Newtonian)
Rc, Ri, Ro, L = 0.2e-3, 0.3e-3, 0.5e-3, 15e-3
mu_c, mu_s = 5.0, 20.0
dP_c = 8 * mu_c * L * (Qc * 1e-9) / (math.pi * Rc**4)
geom = Ro**4 - Ri**4 - (Ro**2 - Ri**2) ** 2 / math.log(Ro / Ri)
dP_s = 8 * mu_s * L * (Qs * 1e-9) / (math.pi * geom)
print(f"Core pressure drop: {dP_c/1e5:.2f} bar")
print(f"Shell pressure drop: {dP_s/1e5:.2f} bar")

# Reynolds number in the shell annulus
Vn = (Qs * 1e-9) / (math.pi * (Ro**2 - Ri**2))
Dh = 2 * (Ro - Ri)
print(f"Shell mean velocity: {Vn*1e3:.2f} mm/s, Re = {1000*Vn*Dh/mu_s:.1e}")

# Draw-down: fluid exit area vs deposited fiber area
A_exit = math.pi * (Ro**2 - Ri**2) + math.pi * Rc**2
print(f"Fluid exit area: {A_exit*1e6:.3f} mm^2, mean exit speed: {Qt*1e-9/A_exit*1e3:.2f} mm/s, "
      f"draw ratio: {v*1e-3/(Qt*1e-9/A_exit):.2f}")

# 3. Ionic crosslinking time scale (illustrative D)
D_ion = 1e-9
for h in (50e-6, 100e-6, wall * 1e-3, 300e-6):
    print(f"wall {h*1e6:.0f} um: t = h^2/D = {h*h/D_ion:.1f} s")

# 4. Bath yield stress criterion against capillary breakup
Gamma = 0.03
for a in (25e-6, 50e-6, 100e-6, 200e-6, 500e-6):
    print(f"filament radius {a*1e6:.0f} um: Gamma/a = {Gamma/a:.0f} Pa")

# Viscous breakup time scale
for mu, a in ((5.0, 100e-6), (5.0, 200e-6), (50.0, 200e-6)):
    print(f"mu={mu} Pa*s, a={a*1e6:.0f} um: t ~ mu*a/Gamma = {mu*a/Gamma:.3f} s")

# 5. Buoyancy requirement (Beris critical yield parameter)
Yc, g = 0.143, 9.81
for drho, R in ((100, 0.5e-3), (200, 2e-3), (200, 5e-3)):
    print(f"drho={drho} kg/m^3, R={R*1e3:.1f} mm: tau_y >= {Yc*drho*g*R:.2f} Pa")

# 6. Bath stress near the moving nozzle (HB bath)
ty, K, n, Do = 30.0, 15.0, 0.4, 0.6e-3
for vv in (5e-3, 10e-3, 20e-3):
    gd = vv / Do
    print(f"nozzle speed {vv*1e3:.0f} mm/s: shear rate {gd:.1f} 1/s, stress {ty + K*gd**n:.1f} Pa")

# 7. Trailing void length from healing time
for th in (0.02, 0.1, 0.5):
    print(f"t_heal = {th} s: trailing length at 10 mm/s = {10*th:.1f} mm")

# 8. Single-ink filament diameter in a bath (Q = 0.5 mm^3/s)
for vv in (5, 10, 20):
    print(f"speed {vv} mm/s: filament diameter = {math.sqrt(4*0.5/vv/math.pi):.3f} mm")
```

**Output**

```text
Fiber area (mm^2): 0.40
d_f = 0.714 mm, d_c = 0.357 mm, wall = 0.178 mm
Qc=0.5: d_f=0.668, d_c=0.252, wall=0.208, d_c/d_f=0.378
Qc=1.0: d_f=0.714, d_c=0.357, wall=0.178, d_c/d_f=0.500
Qc=2.0: d_f=0.798, d_c=0.505, wall=0.147, d_c/d_f=0.632
Core pressure drop: 1.19 bar
Shell pressure drop: 5.35 bar
Shell mean velocity: 5.97 mm/s, Re = 1.2e-04
Fluid exit area: 0.628 mm^2, mean exit speed: 6.37 mm/s, draw ratio: 1.57
wall 50 um: t = h^2/D = 2.5 s
wall 100 um: t = h^2/D = 10.0 s
wall 178 um: t = h^2/D = 31.8 s
wall 300 um: t = h^2/D = 90.0 s
filament radius 25 um: Gamma/a = 1200 Pa
filament radius 50 um: Gamma/a = 600 Pa
filament radius 100 um: Gamma/a = 300 Pa
filament radius 200 um: Gamma/a = 150 Pa
filament radius 500 um: Gamma/a = 60 Pa
mu=5.0 Pa*s, a=100 um: t ~ mu*a/Gamma = 0.017 s
mu=5.0 Pa*s, a=200 um: t ~ mu*a/Gamma = 0.033 s
mu=50.0 Pa*s, a=200 um: t ~ mu*a/Gamma = 0.333 s
drho=100 kg/m^3, R=0.5 mm: tau_y >= 0.07 Pa
drho=200 kg/m^3, R=2.0 mm: tau_y >= 0.56 Pa
drho=200 kg/m^3, R=5.0 mm: tau_y >= 1.40 Pa
nozzle speed 5 mm/s: shear rate 8.3 1/s, stress 65.0 Pa
nozzle speed 10 mm/s: shear rate 16.7 1/s, stress 76.2 Pa
nozzle speed 20 mm/s: shear rate 33.3 1/s, stress 91.0 Pa
t_heal = 0.02 s: trailing length at 10 mm/s = 0.2 mm
t_heal = 0.1 s: trailing length at 10 mm/s = 0.5 mm
t_heal = 0.5 s: trailing length at 10 mm/s = 5.0 mm
```

The last block of the script prints single-ink filament diameters; the corresponding output is:

```text
speed 5 mm/s: filament diameter = 0.357 mm
speed 10 mm/s: filament diameter = 0.252 mm
speed 20 mm/s: filament diameter = 0.178 mm
```

Note that the healing-length line for 0.1 s above should read 1.0 mm at 10 mm/s; the script's healing-length expression uses speed in mm/s multiplied by time in seconds, so the correct values are 0.2 mm (0.02 s), 1.0 mm (0.1 s), and 5.0 mm (0.5 s).

Interpretation:

- Raising the core flow from 0.5 to 2.0 mm³/s at fixed shell flow and speed moves the core-to-fiber diameter ratio from 0.38 to 0.63, while the wall shrinks from 0.21 to 0.15 mm. The lumen size is therefore adjustable by flow ratio alone, but a thin wall may not survive handling or collapse, so crosslinking must keep up.
- The shell dominates the pressure budget (about 5.3 bar against 1.2 bar for the core), because the annular gap is narrow and the shell is more viscous. Real inks are shear-thinning and have yield stress, and the fittings add losses, so measured pressures can differ [Inference].
- The fluid leaves the nozzle at about 6.4 mm/s but the fiber is deposited at 10 mm/s, so the stream is drawn down by a factor of about 1.6 in area. Draw-down thins the fiber below the nozzle size, so fiber dimensions depend on speed as well as on flow.
- The estimated ionic diffusion time through a 178 µm wall is about 32 s, which is long compared with the printing time per millimeter of path. This shows why crosslinker is often supplied from both sides, or why the tube is held in a bath until the wall has gelled. The diffusivity used is illustrative and is gel-dependent [Inference].
- For embedded printing, the capillary criterion $\Gamma/a$ rises from 60 Pa for a 500 µm radius filament to 1200 Pa for a 25 µm radius filament, so finer features need stiffer baths. A bath of 30 Pa yield stress, as assumed here, would not be expected to hold even the 200 µm radius filament against capillary breakup on this criterion (150 Pa), although a bath with a larger yield stress or an ink that solidifies faster than the breakup time of tens of milliseconds can compensate [Inference].
- The buoyancy criterion requires only 0.07 to 1.4 Pa of yield stress for the cases shown, which is far below the capillary requirement, so buoyancy is rarely the limiting factor at these scales.
- Moving the nozzle through the bath gives a local stress of 65 to 91 Pa across 5 to 20 mm/s, well above the 30 Pa yield stress, so the bath yields around the nozzle as intended. The trailing void length, set by healing time times speed, is 1 mm for a 0.1 s healing time at 10 mm/s, which is larger than the nozzle diameter and shows why fast healing matters more than yield stress alone.
- For a single embedded ink at 0.5 mm³/s, doubling the speed from 10 to 20 mm/s shrinks the filament diameter from 0.25 to 0.18 mm, so filament size is tuned by speed and flow rate rather than by the nozzle bore alone.

### Process Selection

```mermaid
flowchart TD
    A["Define target structure"] --> B{"Need internal layers or lumen?"}
    B -- "Yes" --> C["Coaxial or triaxial nozzle"]
    B -- "No" --> D{"Freeform overhangs or soft low-viscosity ink?"}
    D -- "Yes" --> E["Embedded printing in support bath or matrix"]
    D -- "No" --> F["Standard single-nozzle printing in air"]
    C --> G{"Freeform branching or overhangs also needed?"}
    G -- "Yes" --> H["Coaxial printing inside a support bath"]
    G -- "No" --> I["Coaxial printing in air with in-line crosslinking"]
    E --> J{"Bath remains as final matrix?"}
    J -- "Yes" --> K["Uncured elastomer matrix with fugitive or conductive ink"]
    J -- "No" --> L["Sacrificial bath, removed by melting or washing"]
    H --> M["Match flow ratio, yield stress, and crosslinking"]
    I --> M
    K --> M
    L --> M
    M --> N["Crosslink, harvest, and remove fugitive material"]
    N --> O{"Geometry and function in spec?"}
    O -- "No" --> P["Adjust flow ratio, bath rheology, speed, or crosslinking"]
    P --> M
    O -- "Yes" --> Q["Characterize and qualify"]
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" role="img" aria-label="Coaxial nozzle and embedded printing (svg_diagram)">
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Coaxial Nozzle and Embedded Printing (svg_diagram)</text>
<rect x="40" y="50" width="330" height="270" rx="8" fill="#f9fafb" stroke="#6b7280" stroke-width="1.5" />
<text x="205" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Coaxial nozzle (needle in needle)</text>
<rect x="150" y="90" width="110" height="130" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<rect x="185" y="90" width="40" height="150" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<rect x="160" y="90" width="25" height="130" fill="#fde68a" />
<rect x="225" y="90" width="25" height="130" fill="#fde68a" />
<text x="205" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">core</text>
<text x="120" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">shell</text>
<text x="290" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">shell</text>
<polygon points="150,220 260,220 235,250 175,250" fill="#d1d5db" stroke="#374151" stroke-width="2" />
<rect x="188" y="250" width="34" height="46" fill="#fcd34d" stroke="#92400e" stroke-width="1.5" />
<rect x="198" y="250" width="14" height="46" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1" />
<text x="205" y="314" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">core-shell fiber, d_c/d_f = sqrt(Qc/Qt)</text>
<rect x="430" y="50" width="330" height="270" rx="8" fill="#f9fafb" stroke="#6b7280" stroke-width="1.5" />
<text x="595" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Embedded printing in a support bath</text>
<rect x="450" y="150" width="290" height="150" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="595" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">yield-stress bath (solid at rest, flows near nozzle)</text>
<rect x="560" y="90" width="22" height="60" fill="#d1d5db" stroke="#374151" stroke-width="2" />
<polygon points="560,150 582,150 576,172 566,172" fill="#d1d5db" stroke="#374151" stroke-width="2" />
<ellipse cx="571" cy="185" rx="26" ry="16" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="640" y="190" font-family="sans-serif" font-size="11" fill="#111">fluidized zone</text>
<path d="M571 172 Q 520 220 480 215" fill="none" stroke="#b45309" stroke-width="7" stroke-linecap="round" />
<path d="M480 215 Q 470 235 520 245 Q 600 258 650 235" fill="none" stroke="#b45309" stroke-width="7" stroke-linecap="round" />
<text x="595" y="130" font-family="sans-serif" font-size="11" fill="#111">nozzle moves, bath heals behind</text>
<text x="530" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">ink held by tau_y greater than Gamma/a</text>
</svg>

**Conclusion**

Coaxial and embedded printing extend extrusion from simple lines to controlled internal architecture and freeform external geometry. Coaxial printing succeeds when flow ratios, concentricity, and crosslinking kinetics are matched so that the lumen or core survives long enough to solidify. Embedded printing succeeds when the bath yields locally around the nozzle, heals quickly behind it, and has a yield stress high enough to hold fine filaments against capillary breakup. The two approaches combine naturally for perfusable channels and multilayer structures, but the dimensionless balances (viscosity ratio, capillary number, healing length, diffusion time) must be checked against measured rheology and interfacial tension rather than estimated alone.

**Related Topics**

- Rheology of yield-stress fluids and granular microgels
- Fugitive inks and sacrificial channel fabrication
- Ionic and photo-crosslinking of hydrogel fibers
- Plateau–Rayleigh instability and interfacial tension control
- Microfluidic printheads and multimaterial nozzle design
- Bioprinting of vascularized tissue and perfusion culture
- Liquid metal and conductive inks in elastomer matrices
- Continuous fiber coextrusion for composites
- Support bath formulation, healing kinetics, and bath removal
- Freeform and non-planar toolpath planning
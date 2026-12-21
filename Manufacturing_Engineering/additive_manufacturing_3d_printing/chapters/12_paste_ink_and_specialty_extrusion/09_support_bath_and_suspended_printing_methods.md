## Support Bath and Suspended Printing Methods


Support bath and suspended printing methods deposit ink inside a supporting medium instead of onto a substrate in air. The medium is usually a yield-stress material, such as a jammed microgel, nanoclay gel, filled oil, or fluid gel. It behaves like a solid at rest and flows locally around a moving nozzle. Because the bath carries the weight of the ink and resists surface-tension-driven collapse, very soft, low-viscosity, or slow-curing inks can be written along freeform, non-planar paths, including overhangs, enclosed cavities, and branching networks. After the ink solidifies (by gelation, curing, or other crosslinking), the part is released by melting, dissolving, washing, or diluting the bath, or the bath is kept as the final matrix.

### Scope and Definitions

| Term | Meaning |
| --- | --- |
| **Support bath** | A fluid-like or gel-like medium into which ink is extruded, holding it in place until it solidifies. |
| **Suspended printing** | Printing in which the deposited ink is suspended in a bath, free of gravity-driven layer-by-layer support requirements. |
| **Yield-stress fluid** | A material that behaves as an elastic solid below a critical stress $\tau_y$ and flows above it. |
| **Herschel–Bulkley model** | $\tau = \tau_y + K\dot{\gamma}^n$, a standard model for yield-stress, shear-thinning fluids. |
| **Thixotropy** | Time-dependent, reversible breakdown of structure under shear and recovery at rest. |
| **Jammed microgel (granular gel)** | A dense packing of swollen polymer microparticles that forms a yield-stress medium. |
| **Fluid gel** | A gel sheared during gelation into microgel particles, which then forms a yield-stress suspension. |
| **Fugitive (sacrificial) material** | A material that is printed or used temporarily and removed to leave channels or free-standing structures. |
| **Healing (self-healing) time** | Time for the bath to recover its structure behind the nozzle and close the nozzle track. |
| **Oldroyd number** | The ratio of yield stress to viscous stress, $Od = \tau_y/(K\dot{\gamma}^n)$. |
| **Embedded matrix** | A bath that is cured or retained as part of the final product, as opposed to a sacrificial bath. |

**Key Points**

- The bath must yield around the moving nozzle but recover quickly behind it so the nozzle track closes and the ink is held.
- Bath yield stress, healing time, particle size, transparency, and chemical compatibility are the main design variables.
- Fine, low-viscosity filaments are vulnerable to capillary breakup, so the bath yield stress (or the speed of ink solidification) must be matched to the ink-bath interfacial tension and the filament size.
- Many failures come from the bath: voids behind the nozzle, dragged lines, bubbles, drying, contamination, and difficult release.

### Operating Principle

A support bath works because of its two-state rheology. Away from the nozzle the bath stress is below its yield stress, so the bath is an elastic solid that supports the ink against gravity and surface tension. Near the moving nozzle, stress exceeds the yield stress, and the bath flows locally and lets the nozzle pass. The ink is deposited into the fluidized region and left behind when the bath re-solidifies around it. The ink is held in position until its own crosslinking, gelation, or curing gives it self-supporting strength. The bath then no longer needs to carry the load and can be removed.

### Support Bath Material Classes

| Class | Examples | Mechanism | Typical considerations |
| --- | --- | --- | --- |
| **Jammed microgels (aqueous)** | Carbomer (Carbopol) microgels; alginate, agarose, or hyaluronic acid microgels | Swollen microgel particles pack and jam | Transparent and self-healing; Carbopol is ion-sensitive, because salts can collapse the microgels and lower yield stress |
| **Gelatin microparticle slurry** | Gelatin particles formed by blending or coacervation, as used in FRESH-type printing | Particle packing; thermoreversible solid particles | Can be liquefied around body temperature for gentle release; particle size on the order of tens of micrometers, with smaller particles giving finer resolution [approximate; varies by protocol] |
| **Nanoclay gel** | Laponite dispersions | Disc-shaped nanoparticles form an attractive network | Shear-thinning and rapidly thixotropic; sensitive to ionic strength and aging |
| **Filled oil** | Silicone or mineral oil with hydrophobic fumed silica | Particle network in oil | Suitable for aqueous inks, since oil is immiscible; requires cleaning off the oil afterward |
| **Fluid gels** | Agarose, gellan, or other fluid gels | Gel sheared into microparticles during setting | Thermoreversible options; self-healing properties depend on particle structure |
| **Supramolecular or guest-host gels** | Shear-thinning, self-healing polymer networks (for example guest-host hyaluronic acid) | Reversible physical crosslinks | Tunable healing, often with biological compatibility |
| **Thermoreversible polymer gels** | Poloxamer (Pluronic F127) at high concentration | Micelle packing, gelling on warming and liquefying on cooling | Easily removed by cooling; limited yield stress control |
| **Uncured elastomer matrix** | Silicone with fumed silica or other rheology modifier | Particle network in uncured polymer | Matrix remains as the final material and is cured around a fugitive or conductive ink |
| **Emulsion or foam media** | Concentrated emulsions | Droplet jamming | Specialized, less common |
| **Living or cell-dense matrices** | Aggregates of cells as the support | Cell packing | Sacrificial writing into functional tissue and related approaches |

### Representative Methods

| Method family | Description |
| --- | --- |
| **Gelatin-slurry embedding (FRESH-type)** | Soft ink (for example collagen or alginate) printed into a gelatin microparticle bath; the bath provides pH, ionic, or enzymatic crosslinking triggers and is melted away at about 37 °C |
| **Granular gel printing** | Ink printed into a jammed microgel bath (for example Carbopol), with the ink crosslinked in place and the bath washed away |
| **Nanoclay bath printing** | Aqueous inks printed into Laponite gels, with the bath cleared by dilution or washing |
| **Oil-based matrix printing** | Hydrogel or aqueous inks printed into silica-filled oil |
| **Embedded ink writing in elastomer** | Conductive or fugitive inks written into an uncured silicone matrix that is then cured |
| **Fugitive-ink microvascular printing** | A sacrificial ink (for example Pluronic F127) written into a curing matrix, then liquefied and removed to leave channels |
| **Sacrificial writing into functional tissue** | A fugitive ink written into a dense cellular matrix to form perfusable channels |
| **Liquid-in-liquid interfacial printing** | Ink printed into an immiscible or reactive liquid in which interfacial assembly or gelation fixes the shape |
| **Layer-suspended approaches** | Layer-by-layer printing in a bath that is built up alongside the print |

### Bath Rheology and Design Criteria

#### Constitutive Behavior

The bath is usually described by the Herschel–Bulkley model:

$$\tau = \tau_y + K\dot{\gamma}^n \quad (\tau > \tau_y)$$

where $\tau_y$ is the yield stress, $K$ the consistency index, and $n < 1$ the flow index. Bath yield stresses of a few pascals to a few hundred pascals are commonly reported, with the appropriate value depending on ink, filament size, and interfacial tension [typical order of magnitude].

#### Design Criteria

**1. Local yielding around the nozzle.** The shear rate near a nozzle of outer diameter $D_o$ moving at speed $v$ is of order $v/D_o$. The Oldroyd number compares yield stress to viscous stress at that shear rate:

$$Od = \frac{\tau_y}{K(v/D_o)^n}$$

Large $Od$ means a plug-like, solid-dominated response with a localized yielded region, while small $Od$ means viscous behavior and a larger disturbed zone [scaling interpretation].

**2. Healing behind the nozzle.** A simple structural-kinetics model describes recovery at rest:

$$\frac{d\lambda}{dt} = k(1-\lambda) - b\lambda\dot{\gamma}$$

where $\lambda$ is a structure parameter (0 for fully broken, 1 for fully built) and $k$, $b$ are rate constants for rebuilding and breakdown. At rest ($\dot{\gamma}=0$), $\lambda(t) = 1-(1-\lambda_0)e^{-kt}$, so the time to recover to a level $\lambda_f$ from $\lambda_0$ is $t = \ln[(1-\lambda_0)/(1-\lambda_f)]/k$. The trailing void length behind the nozzle is approximately:

$$\ell_{trail} \approx v\,t_{heal}$$

and should be small compared with the nozzle outer diameter and the spacing between adjacent paths [scaling estimate; real baths show several recovery time scales].

**3. Suppression of capillary breakup.** A thread of radius $a$ and interfacial tension $\Gamma$ against the bath has a Laplace pressure scale $\Gamma/a$. A common design rule is:

$$\tau_y \gtrsim \frac{\Gamma}{a}$$

so that the bath resists the Plateau–Rayleigh instability that would otherwise break the filament into droplets. Finer filaments need stiffer baths, and oil-water systems (higher tension) need stiffer baths than aqueous-aqueous systems (lower tension) [Inference from scaling arguments; verify experimentally]. Rapid ink solidification can also outrun the breakup, since the viscous thread breakup time scales as $\mu a/\Gamma$ [scaling].

**4. Buoyancy and sedimentation.** A sphere of radius $R$ and density difference $\Delta\rho$ stays suspended if the yield parameter exceeds a critical value:

$$Y = \frac{\tau_y}{\Delta\rho\,g\,R} \gtrsim 0.143$$

(the classical result for a sphere in a Bingham fluid). For the millimeter-scale features and small density differences typical of aqueous systems, only about a pascal or less is needed, so buoyancy seldom limits small prints but matters for large volumes and large density differences.

**5. Resolution and particle size.** Bath particles (or gel domains) should be much smaller than the filament to avoid roughness and irregular filaments. A ratio of filament diameter to particle diameter of at least several is a common guideline [heuristic]. Filament diameter for a round filament follows mass conservation:

$$d = \sqrt{\frac{4Q}{\pi v}}$$

with $Q$ the volumetric ink flow and $v$ the nozzle speed.

**6. Jamming of microgel baths.** Swollen microgels jam when their swollen volume fraction reaches roughly the random close packing value of about 0.64. A microgel that swells to a volume $s$ times its dry volume therefore needs a dry-polymer volume fraction of about $0.64/s$ to jam, which is why jammed baths can contain only a few percent polymer [idealization; real microgels deform and compress].

#### Formulation Levers

| Lever | Effect |
| --- | --- |
| **Polymer or particle concentration** | Raises yield stress and storage modulus |
| **Particle size** | Smaller particles give finer resolution but may change healing and yield behavior |
| **Neutralization or pH (Carbopol)** | Sets microgel swelling and yield stress; peak performance is near neutral pH |
| **Ionic strength** | Can collapse charged microgels or alter clay networks |
| **Aging and storage** | Nanoclay networks and some gels evolve over time |
| **Jamming by centrifugation** | Concentrates microparticle baths to a repeatable packing |
| **Temperature** | Controls thermoreversible baths (for example gelatin must stay below its liquefaction temperature during printing) |
| **Additives** | Crosslinkers, buffers, enzymes, or dyes incorporated into the bath |
| **Density** | Adjust to match the ink and avoid floating or sinking |

### Ink–Bath Compatibility and Solidification

| Trigger | How it works in a bath | Considerations |
| --- | --- | --- |
| **Ionic crosslinking** | Ions in the bath (for example calcium) diffuse into an alginate ink | Diffusion-limited, with a time scale $a^2/D$ for a filament of radius $a$; the bath must tolerate the ions |
| **pH change** | A buffered bath neutralizes an acidic collagen ink | Bath buffering capacity and ink volume must be matched |
| **Thermal gelation** | A temperature change gels the ink (or liquefies the bath) | Bath thermal stability must be compatible |
| **Enzymatic crosslinking** | Enzyme in the bath crosslinks the ink (for example thrombin with fibrinogen) | Enzyme stability and mass transfer |
| **Photo-crosslinking** | Light cures the ink in a transparent bath | Bath scattering limits penetration; refractive-index matching helps |
| **Chemical crosslinking** | Reactive species in ink or bath | Bath components must not inhibit the reaction (for example inhibition of some catalysts) |
| **Interfacial assembly** | Ink and bath react at the interface | Fast shell formation; interior may remain liquid |
| **Matrix cure around a fugitive ink** | The bath itself cures | The fugitive ink must be inert to the matrix and removable afterward |

Compatibility checks:

- **Interfacial tension and miscibility:** low tension (for example aqueous ink in an aqueous bath) reduces breakup tendency but allows diffusion and blurring; high tension (oil-water) strengthens the interface but raises the Laplace pressure.
- **Ink viscosity:** much lower than that needed for printing in air, since the bath supports the shape, though extremely low viscosity can wick or diffuse.
- **Chemical stability:** the bath must not swell, dissolve, or deactivate the ink.
- **Contamination:** residual ink and crosslinker accumulate in a reused bath and change its behavior.

### Bath Preparation and Handling

| Step | Practice |
| --- | --- |
| **Gelatin microparticle bath** | Blend gelatin gel in a suitable buffer to form microparticles, wash and centrifuge to remove supernatant, and resuspend to the target packing; keep below the liquefaction temperature |
| **Carbopol bath** | Disperse in water, neutralize with base to the target pH (caustic reagent), mix, and degas; avoid ionic contamination |
| **Laponite bath** | Hydrate under controlled conditions and let it develop, accounting for aging |
| **Oil-silica bath** | Disperse fumed silica in oil by high-shear mixing and degas |
| **Degassing** | Centrifugation or vacuum removes bubbles that would distort the print |
| **Jamming and equilibration** | Allow the bath to rest and recover before printing |
| **Loading the container** | Pour or spatula the bath carefully to avoid air entrapment, and level the surface |
| **Sterility (for bioprinting)** | Use sterile ingredients and aseptic technique; some microgel baths cannot be sterile-filtered |
| **Reuse** | Reuse of a bath requires checking yield stress and contamination, so many protocols use a fresh bath per print |

### Hardware and Setup

| Element | Considerations |
| --- | --- |
| **Container** | Transparent vessel for imaging or photocuring; size matched to the print with room for nozzle travel |
| **Nozzle** | Thin-walled needle, often in the roughly 27 to 34 gauge range (outer diameters of roughly 0.4 to 0.16 mm), or a tapered glass capillary; the outer diameter, not only the bore, sets the disturbed region |
| **Dispensing** | Pressure- or volume-controlled dispensing with low-pulsation flow and a fast shutoff |
| **Calibration** | The bath surface is hard to find by touch probes, so calibrate the nozzle tip position to the container floor and reference points |
| **Temperature control** | Cooled or heated stage, as required by thermoreversible baths and gelation |
| **Evaporation control** | Cover the bath with a thin oil layer or lid, or humidify the chamber, to prevent skin formation |
| **Imaging** | Camera or microscope view for monitoring filament formation, aided by dyes or fluorescence |
| **Light source** | UV or visible light, compatible with bath transparency |
| **Motion system** | Smooth, low-vibration motion, since vibrations disturb the bath |
| **Cleaning** | Nozzle wiping or washing between prints to remove adherent bath |

### Toolpath and Process Parameters

| Parameter | Guidance |
| --- | --- |
| **Travel speed** | Typically a few to tens of millimeters per second; higher speeds raise the viscous stress and the trailing void length |
| **Flow matching** | Flow must match speed so that filament diameter stays constant; $d = \sqrt{4Q/(\pi v)}$ |
| **Path spacing** | Keep adjacent lines farther apart than the nozzle outer diameter plus a margin, so passing nozzles do not drag earlier lines [heuristic] |
| **Continuous paths** | Minimize starts and stops; start and end paths where defects are tolerable |
| **Non-printing travel** | Travel through the bath with flow off and avoid crossing existing filaments |
| **Crossings and junctions** | Plan intentional junction points or avoid intersections |
| **Start and stop control** | Use pre-flow and a pressure-release step to avoid blobs and gaps |
| **Nozzle immersion depth** | Keep immersion no deeper than required to limit drag on the nozzle shaft |
| **Layer strategy** | In freeform printing there are no layers; for stacked prints, plan the order so that earlier features are not disturbed |

**Example: generic G-code sequence for a freeform path** (firmware-dependent; pin numbers and commands are illustrative)

```gcode
; Move to start point above the bath, then into the bath
G0 X10 Y10 Z5 F600
G1 Z-2 F120          ; lower nozzle to the starting depth inside the bath
M42 P5 S255          ; open dispenser valve (example pin 5)
G4 P200              ; pre-flow dwell so ink emerges before motion begins

; Freeform path: a curved, non-planar segment
G1 X20 Y10 Z-2 F300
G1 X30 Y15 Z-6 F300
G1 X40 Y15 Z-10 F300

M42 P5 S0            ; close dispenser valve
G4 P150              ; dwell for pressure relaxation
G1 Z5 F200           ; withdraw slowly to limit the trailing track
```

### Release and Post-Processing

| Bath type | Release method | Notes |
| --- | --- | --- |
| **Gelatin microparticles** | Warm to about 37 °C to liquefy, then rinse | Print must be fully crosslinked and tolerate warming |
| **Carbopol and other microgels** | Dilute and wash, possibly gently flushing | Residual polymer can remain on the surface |
| **Nanoclay** | Dilution and washing | Check residue |
| **Oil-silica** | Wash with a compatible solvent or surfactant, then rinse | Oil residue must be removed |
| **Poloxamer gels** | Cool to liquefy and rinse | Print must remain stable at low temperature |
| **Alginate microgels** | Chelation (for example citrate) or other dissolution | Only if the printed ink is not alginate with the same ion sensitivity |
| **Retained matrix** | Cure the matrix; remove the fugitive ink by liquefying and flushing | Channels need rinsing and leak testing |

Additional steps: complete crosslinking before release, handle fragile parts gently, perfuse channels to check patency, sterilize or culture as required, and assess dimensional change from swelling or shrinkage.

### Defects and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| **Voids or crevasses behind the nozzle** | Slow bath recovery or excessive speed | Slow down, reduce nozzle diameter, and reformulate for faster healing |
| **Filament breaks into droplets** | Bath yield stress below $\Gamma/a$ scale or slow ink solidification | Increase bath yield stress, lower interfacial tension, or accelerate crosslinking |
| **Earlier lines dragged or cut** | Spacing too small or bath too weak | Increase spacing and bath yield stress, and re-plan the path |
| **Filament drifts, floats, or sinks** | Density mismatch with weak bath | Match densities and increase yield stress |
| **Ink spreads or blurs into bath** | Miscibility or slow gelation | Use immiscible systems, faster crosslinking, or a higher-viscosity ink |
| **Filament diameter inconsistent** | Pulsation or flow-speed mismatch | Calibrate flow and use steadier dispensing |
| **Bubbles in bath or print** | Air entrained during loading or at the nozzle | Degas the bath and load carefully |
| **Bath skins or dries** | Evaporation | Cover with oil, a lid, or humidity control |
| **Bath loses yield stress** | Ionic contamination, pH drift, or aging | Control composition and use fresh bath |
| **Poor optical clarity** | Particle scattering | Choose a finer or index-matched bath |
| **Incomplete crosslinking** | Slow diffusion or insufficient trigger | Supply crosslinker from the bath, extend hold time, or use a thinner filament |
| **Part damaged on release** | Weak gel or harsh removal | Strengthen the print and use gentler release steps |
| **Bath residue on part** | Incomplete washing | Extend washing or use a compatible rinse |
| **Cell damage (bioprinting)** | Shear, bath chemistry, or temperature | Optimize flow, bath composition, and temperature control |

### Characterization

| Technique | Purpose |
| --- | --- |
| **Flow sweep rheometry** | Herschel–Bulkley parameters of the bath |
| **Amplitude sweep** | Storage and loss moduli, yield strain, and yield stress |
| **Step-shear (three-interval thixotropy) test** | Recovery kinetics and healing time |
| **Frequency sweep** | Solid-like behavior across time scales |
| **Interfacial tension measurement (pendant drop)** | $\Gamma$ for the ink-bath pair |
| **Particle size analysis (light scattering or microscopy)** | Bath particle size and distribution |
| **Microscopy and fluorescence imaging** | Filament shape, bath structure, and interface |
| **Micro-CT or optical coherence tomography** | Internal channels and geometry |
| **Perfusion and leak testing** | Channel patency and integrity |
| **Swelling tests** | Dimensional stability after release |
| **Cell viability assays** | Biocompatibility of bath and process in bioprinting |
| **Optical transmittance** | Bath clarity for imaging and curing |

### Applications

- Bioprinting of soft tissues, vascular channels, and organ-building blocks, including collagen and other low-viscosity biological inks
- Perfusable microfluidic channels made by fugitive-ink printing in a curing matrix
- Soft robotics with embedded actuators and sensors
- Stretchable electronics with conductive inks or liquid metals embedded in elastomer
- Hollow tubes and complex branching structures that cannot self-support in air
- Freeform soft sculptures and lattices
- Core-shell and multi-material structures in combination with coaxial nozzles
- Research on slow-curing or low-viscosity materials that would collapse if printed in air

### Safety

- **Biological work** requires biosafety practice, sterile technique, and institutional approval.
- **Neutralizing bases** (for example sodium hydroxide for Carbopol) are caustic; use gloves and eye protection.
- **Dry powders** (Carbopol, Laponite, fumed silica) can irritate the respiratory tract; handle with ventilation or a dust mask.
- **Oils and solvents** used for oil baths or washing need ventilation, skin protection, and fire precautions.
- **Crosslinkers, photoinitiators, and enzymes** can be sensitizers or irritants; consult the safety data sheets.
- **UV and intense light** require eye protection.
- **Centrifuges** must be balanced and used according to the manufacturer's instructions.
- **Pressurized dispensing equipment** must be rated for the working pressure.
- **Waste:** dispose of baths, cell-containing material, and chemical waste according to local regulations.

### Worked Calculation

**Example**

A jammed aqueous microgel bath is modeled as a Herschel–Bulkley fluid with $\tau_y = 40$ Pa, $K = 12$ Pa·s$^n$, and $n = 0.45$. The nozzle has an outer diameter of 0.4 mm and delivers 0.3 mm³/s of ink. Printing speeds of 5, 10, and 20 mm/s are considered. The ink-bath interfacial tension is taken as 1, 10, or 30 mN/m for different scenarios. The bath particle size is 25 µm, and a diffusion coefficient of $7\times10^{-10}$ m²/s is assumed for the crosslinking ion. The bath structure recovery is assumed to follow first-order kinetics from $\lambda_0 = 0.2$ to $\lambda_f = 0.9$.

```python
import math

# Bath (Herschel-Bulkley) and nozzle
ty, K, n = 40.0, 12.0, 0.45       # Pa, Pa*s^n, -
Do = 0.4e-3                       # nozzle outer diameter, m

# 1. Filament diameter from flow and speed (Q = 0.3 mm^3/s)
Q = 0.3
for v in (5, 10, 20):
    print(f"speed {v:>2} mm/s -> filament diameter {math.sqrt(4*Q/v/math.pi):.3f} mm")

# 2. Stress and Oldroyd number around the moving nozzle
for v in (5, 10, 20):
    gd = v * 1e-3 / Do
    visc = K * gd**n
    print(f"speed {v:>2} mm/s: shear rate {gd:.1f} 1/s, viscous stress {visc:.1f} Pa, "
          f"total {ty + visc:.1f} Pa, Od = {ty/visc:.2f}")

# 3. Capillary stability criterion (tau_y >= Gamma/a)
a = 100e-6
for G in (0.001, 0.01, 0.03):
    need = G / a
    print(f"Gamma = {G*1e3:.0f} mN/m, a = 100 um: need {need:.0f} Pa, bath {ty:.0f} Pa -> "
          f"{'holds' if ty >= need else 'insufficient'}")
for a_um in (25, 50, 100, 150, 250):
    print(f"a = {a_um:>3} um: Gamma/a = {0.01/(a_um*1e-6):.0f} Pa (10 mN/m), "
          f"{0.03/(a_um*1e-6):.0f} Pa (30 mN/m)")

# 4. Bath healing (structure recovery from 0.2 to 0.9)
for k in (5, 20, 100):
    t90 = math.log((1 - 0.2) / (1 - 0.9)) / k
    print(f"recovery rate {k:>3} 1/s: t90 = {t90:.3f} s, trailing length "
          f"{10*t90:.2f} mm at 10 mm/s, {20*t90:.2f} mm at 20 mm/s")

# 5. Buoyancy requirement (Beris critical yield parameter 0.143)
Yc, g = 0.143, 9.81
for drho, R in ((50, 3e-3), (50, 10e-3), (200, 3e-3)):
    print(f"delta rho = {drho} kg/m^3, R = {R*1e3:.0f} mm: tau_y >= {Yc*drho*g*R:.2f} Pa")

# 6. Diffusion-limited ionic gelation time scale
D = 7e-10
for a_um in (50, 100, 150, 250):
    print(f"filament radius {a_um:>3} um: t = a^2/D = {(a_um*1e-6)**2/D:.1f} s")

# 7. Bath particle size versus filament diameter
dp = 25e-6
for d_um in (100, 200, 400):
    print(f"filament {d_um} um / particle 25 um = {d_um*1e-6/dp:.0f}")

# 8. Dry polymer fraction needed to jam a swollen microgel bath
for swell in (5, 10, 20):
    print(f"swelling ratio {swell:>2}: dry volume fraction for jamming = {0.64/swell:.3f}")
```

**Output**

```text
speed  5 mm/s -> filament diameter 0.276 mm
speed 10 mm/s -> filament diameter 0.195 mm
speed 20 mm/s -> filament diameter 0.138 mm
speed  5 mm/s: shear rate 12.5 1/s, viscous stress 37.4 Pa, total 77.4 Pa, Od = 1.07
speed 10 mm/s: shear rate 25.0 1/s, viscous stress 51.1 Pa, total 91.1 Pa, Od = 0.78
speed 20 mm/s: shear rate 50.0 1/s, viscous stress 69.8 Pa, total 109.8 Pa, Od = 0.57
Gamma = 1 mN/m, a = 100 um: need 10 Pa, bath 40 Pa -> holds
Gamma = 10 mN/m, a = 100 um: need 100 Pa, bath 40 Pa -> insufficient
Gamma = 30 mN/m, a = 100 um: need 300 Pa, bath 40 Pa -> insufficient
a =  25 um: Gamma/a = 400 Pa (10 mN/m), 1200 Pa (30 mN/m)
a =  50 um: Gamma/a = 200 Pa (10 mN/m), 600 Pa (30 mN/m)
a = 100 um: Gamma/a = 100 Pa (10 mN/m), 300 Pa (30 mN/m)
a = 150 um: Gamma/a = 67 Pa (10 mN/m), 200 Pa (30 mN/m)
a = 250 um: Gamma/a = 40 Pa (10 mN/m), 120 Pa (30 mN/m)
recovery rate   5 1/s: t90 = 0.416 s, trailing length 4.16 mm at 10 mm/s, 8.32 mm at 20 mm/s
recovery rate  20 1/s: t90 = 0.104 s, trailing length 1.04 mm at 10 mm/s, 2.08 mm at 20 mm/s
recovery rate 100 1/s: t90 = 0.021 s, trailing length 0.21 mm at 10 mm/s, 0.42 mm at 20 mm/s
delta rho = 50 kg/m^3, R = 3 mm: tau_y >= 0.21 Pa
delta rho = 50 kg/m^3, R = 10 mm: tau_y >= 0.70 Pa
delta rho = 200 kg/m^3, R = 3 mm: tau_y >= 0.84 Pa
filament radius  50 um: t = a^2/D = 3.6 s
filament radius 100 um: t = a^2/D = 14.3 s
filament radius 150 um: t = a^2/D = 32.1 s
filament radius 250 um: t = a^2/D = 89.3 s
filament 100 um / particle 25 um = 4
filament 200 um / particle 25 um = 8
filament 400 um / particle 25 um = 16
swelling ratio  5: dry volume fraction for jamming = 0.128
swelling ratio 10: dry volume fraction for jamming = 0.064
swelling ratio 20: dry volume fraction for jamming = 0.032
```

Interpretation:

- Filament diameter falls from 0.276 to 0.138 mm when speed rises from 5 to 20 mm/s at constant flow, because diameter scales with the inverse square root of speed. Diameter can therefore be tuned by speed as well as flow.
- The stress at the moving nozzle is 77 to 110 Pa, above the 40 Pa yield stress, so the bath yields locally as intended. The Oldroyd number drops from 1.07 to 0.57 as speed doubles twice, so the disturbed region becomes more viscous-dominated at higher speeds, and the bath is likely to be disturbed over a wider zone [Inference from scaling].
- On the capillary criterion, a 40 Pa bath holds a 100 µm radius filament when the interfacial tension is 1 mN/m (need 10 Pa), but not at 10 or 30 mN/m (need 100 and 300 Pa). Aqueous-in-aqueous systems usually have very low interfacial tension, while oil-water systems are in the tens of mN/m, so oil-based or high-tension pairs need a stiffer bath or an ink that solidifies faster than the breakup time of tens of milliseconds [Inference; the interfacial tensions here are assumed illustrative values].
- Recovery rate has a strong effect on the trailing track. At 10 mm/s the trailing length is 4.2 mm for a slow-recovering bath (5 s⁻¹) but only 0.21 mm for a fast one (100 s⁻¹), which is about half the 0.4 mm nozzle diameter. A bath that heals within a few tens of milliseconds is therefore needed for tight line spacing. The first-order recovery is a simplification of real thixotropic behavior [Inference].
- Buoyancy needs only about 0.2 to 0.8 Pa for the cases considered, far less than the 40 Pa bath, so density mismatch is not limiting for these sizes.
- Diffusion-limited gelation takes 14 s for a 100 µm radius filament and 89 s for a 250 µm radius filament. Because time scales with the square of the radius, thicker features need the bath to hold them far longer, which motivates bath-supplied crosslinker and thinner walls.
- A 200 µm filament is eight times the 25 µm particle size, whereas a 100 µm filament is only four times larger and may show surface roughness from the particulate bath [Inference].
- Jammed microgel baths can be very dilute in polymer. At a swelling ratio of 10, only about 6.4 vol% dry polymer is needed to reach random close packing under the idealized assumptions used here.

### Bath Selection

```mermaid
flowchart TD
    A["Define ink and solidification trigger"] --> B{"Ink aqueous or oil-based?"}
    B -- "Aqueous" --> C{"Trigger ionic or pH-based?"}
    B -- "Oil-based or elastomer" --> D["Aqueous gel bath or immiscible matrix"]
    C -- "Ionic" --> E["Gelatin or ion-tolerant microgel bath with crosslinker"]
    C -- "pH or thermal" --> F["Buffered gelatin or microgel bath"]
    C -- "Photo" --> G["Transparent index-matched bath"]
    A --> H{"Bath kept as final matrix?"}
    H -- "Yes" --> I["Curable elastomer matrix with fugitive or conductive ink"]
    H -- "No" --> J["Sacrificial bath with defined release method"]
    E --> K["Check yield stress against Gamma over a"]
    F --> K
    G --> K
    D --> K
    I --> K
    J --> K
    K --> L{"Healing time short enough for line spacing?"}
    L -- "No" --> M["Adjust particle size, concentration, or speed"]
    M --> K
    L -- "Yes" --> N["Print, crosslink, and release"]
    N --> O{"Geometry and function in spec?"}
    O -- "No" --> P["Refine bath rheology, path, and crosslinking"]
    P --> K
    O -- "Yes" --> Q["Characterize and qualify"]
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" role="img" aria-label="Support bath printing cross-section (svg_diagram)">
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Support Bath Printing Cross-Section (svg_diagram)</text>
<rect x="60" y="80" width="480" height="220" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<circle cx="100" cy="120" r="9" fill="#bae6fd" stroke="#0369a1" />
<circle cx="130" cy="150" r="9" fill="#bae6fd" stroke="#0369a1" />
<circle cx="90" cy="190" r="9" fill="#bae6fd" stroke="#0369a1" />
<circle cx="140" cy="230" r="9" fill="#bae6fd" stroke="#0369a1" />
<circle cx="110" cy="270" r="9" fill="#bae6fd" stroke="#0369a1" />
<circle cx="480" cy="130" r="9" fill="#bae6fd" stroke="#0369a1" />
<circle cx="510" cy="180" r="9" fill="#bae6fd" stroke="#0369a1" />
<circle cx="470" cy="230" r="9" fill="#bae6fd" stroke="#0369a1" />
<circle cx="505" cy="270" r="9" fill="#bae6fd" stroke="#0369a1" />
<circle cx="200" cy="270" r="9" fill="#bae6fd" stroke="#0369a1" />
<circle cx="420" cy="270" r="9" fill="#bae6fd" stroke="#0369a1" />
<rect x="300" y="50" width="20" height="90" fill="#d1d5db" stroke="#374151" stroke-width="2" />
<polygon points="300,140 320,140 314,162 306,162" fill="#d1d5db" stroke="#374151" stroke-width="2" />
<ellipse cx="310" cy="175" rx="48" ry="30" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="310" y="42" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Nozzle</text>
<path d="M310 162 Q 260 200 200 205 Q 150 210 140 190" fill="none" stroke="#b45309" stroke-width="8" stroke-linecap="round" />
<path d="M140 190 Q 120 175 150 160" fill="none" stroke="#b45309" stroke-width="8" stroke-linecap="round" />
<text x="370" y="215" font-family="sans-serif" font-size="12" fill="#111">fluidized zone</text>
<text x="370" y="233" font-family="sans-serif" font-size="11" fill="#111">(stress above yield stress)</text>
<text x="300" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">jammed microgel bath, solid at rest</text>
<rect x="580" y="80" width="190" height="220" rx="8" fill="#f3f4f6" stroke="#6b7280" stroke-width="1.5" />
<text x="675" y="106" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Key conditions</text>
<text x="675" y="134" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">tau_y greater than Gamma / a</text>
<text x="675" y="158" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">trailing length = v x t_heal</text>
<text x="675" y="182" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">particle size much smaller</text>
<text x="675" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">than filament diameter</text>
<text x="675" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">crosslink time = a^2 / D</text>
<text x="675" y="246" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">release: melt, wash, or dilute</text>
<text x="675" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">or keep bath as matrix</text>
</svg>

**Conclusion**

Support bath and suspended printing methods trade the simplicity of printing in air for geometric freedom and the ability to use soft, low-viscosity inks. They work when the bath yields locally and heals quickly, when its yield stress and the ink's solidification speed together outpace capillary breakup, and when its particle size, chemistry, and transparency are compatible with the ink and the crosslinking trigger. Because the scaling estimates for yield, healing, breakup, and diffusion are approximate, each bath and ink pair should be validated by rheology, interfacial tension measurement, and test prints before committing to a design.

**Related Topics**

- Rheology of yield-stress fluids and thixotropic recovery
- Jammed microgel synthesis and characterization
- Gelatin microparticle baths and thermoreversible release
- Nanoclay and fumed-silica gel formulation
- Fugitive-ink microvascular network fabrication
- Coaxial nozzles combined with support baths
- Plateau–Rayleigh instability and interfacial tension control
- Photo-crosslinking in scattering media
- Freeform and non-planar toolpath planning
- Bioprinting of vascularized tissue and perfusion culture
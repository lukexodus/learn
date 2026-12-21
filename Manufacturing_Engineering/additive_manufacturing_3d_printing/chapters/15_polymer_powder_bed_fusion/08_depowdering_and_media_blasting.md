## Depowdering and Media Blasting

### Overview

In Polymer Powder Bed Fusion (PBF), a thin layer of polymer powder is spread, selectively fused by a laser or by an infrared-absorbing agent plus a lamp, and the cycle repeats layer by layer. When the build ends, the fused parts are buried in a block of loose, unfused powder called the **part cake**. Two post-processing steps turn that block into usable parts:

- **Depowdering** removes the unfused powder from the part surfaces, cavities, and channels. The powder is recovered for reuse where possible.
- **Media blasting** (also called bead blasting or abrasive blasting) projects small abrasive particles at the parts to remove residual adhered powder, reduce surface roughness, and give a uniform matte or satin finish. It usually follows depowdering and precedes dyeing, smoothing, or coating.

Both steps are labor-intensive, generate fine combustible dust, and affect cost, dimensional accuracy, and surface quality.

**Key Points**

- Depowdering and blasting solve different problems. Depowdering removes loose and lightly sintered powder, while blasting treats the part surface.
- Parts should cool in a controlled way before the cake is opened, since hot parts warp and oxidize in air.
- Powder recovered from depowdering is returned to the powder loop after sieving. Blasting residue (media, abraded polymer, dust) is **not** returned, because it contaminates the powder.
- Media choice (material, size, hardness, shape) and air pressure must match the part material. Soft materials such as TPU need gentler treatment than PA12 or PEEK.
- Fine polymer powders are combustible dusts, so extraction, grounding, and housekeeping are core parts of the process design.
- Numeric ranges below are indicative starting points. Equipment manuals and supplier guidelines are the authoritative references, and settings must be validated on the actual parts.

---

### Terminology and Definitions

| Term | Definition |
| --- | --- |
| Part cake | Block of fused parts and surrounding unfused powder removed from the machine after the build |
| Unpacking | Removing the part cake from the build unit and breaking it open |
| Depowdering | Removing unfused or lightly adhered powder from part surfaces and internal volumes |
| Powder recovery | Collecting removed powder for sieving, blending, and reuse |
| Media blasting | Impinging abrasive particles on a surface using compressed air or a mechanical wheel |
| Blast media | The abrasive particles, such as glass beads, ceramic beads, or plastic granules |
| Standoff distance $L$ | Distance between nozzle tip and part surface |
| Impact angle $\alpha$ | Angle between the particle path and the surface |
| Coverage $\theta$ | Fraction of the surface area hit at least once by media |
| Peening effect | Compaction of the surface by repeated impacts, which closes surface pores and smooths topography |
| Residual powder | Powder still stuck to or trapped in a part after depowdering |
| Sintering window | Gap between the melting onset on heating and the crystallization onset on cooling, measured by Differential Scanning Calorimetry (DSC). The powder bed is held inside this gap during the build |
| Powder aging | Gradual chemical change (for example post-condensation in polyamides) of unfused powder held near its melting point, which raises viscosity and limits reuse |
| Refresh rate | Fraction of virgin powder blended into the used powder before the next build |

---

### Process Chain

```mermaid
flowchart TD
    A[Build complete] --> B[Controlled cool-down in build unit]
    B --> C[Remove part cake]
    C --> D[Bulk powder removal and recovery]
    D --> E[Fine depowdering with brush and air]
    E --> F{Cavities and channels clear}
    F -- No --> G[Vibration, rotation, targeted air, or rework]
    G --> F
    F -- Yes --> H[Media blasting]
    H --> I[Dust removal with clean dry air]
    I --> J{Inspection of residual powder, surface, and dimensions}
    J -- Fail --> E
    J -- Pass --> K[Downstream finishing such as dyeing, smoothing, or coating]
    D --> L[Sieve and blend recovered powder]
    L --> M[Return to powder loop]
```

---

### Cool-Down and Unpacking

#### Why Cooling Comes First

At the end of a build the cake is held near the bed temperature, just below the polymer's melting onset. Loose powder conducts heat poorly, so the cake cools slowly. The slowest-decaying thermal mode of a slab of half-thickness $L$ and thermal diffusivity $\alpha$ has a time constant:

$$\tau = \frac{4L^{2}}{\pi^{2}\alpha}$$

For $L=0.15$ m and $\alpha\approx1.3\times10^{-7}$ m²/s this gives roughly 19 hours. This is an idealized order-of-magnitude estimate [Inference], and active cooling or machine design changes the real value.

| Practice | Consequence |
| --- | --- |
| Slow, controlled cooling inside the powder | More uniform crystallization, lower residual stress and warpage |
| Removing parts while hot | Warpage, distortion under their own weight, oxidation and yellowing at the surface, and burn risk to operators |
| Forced cooling | Shortens cycle time, but fast or non-uniform cooling can leave gradients [Inference] |

Handling temperature limits are machine and material specific. Many operations unpack once the cake surface is warm to the touch or below a defined temperature [Unverified: follow the machine manual].

#### Unpacking Steps

1. Lift or lower the build unit according to the machine procedure. Use handling equipment for heavy cakes, since cake mass can reach tens of kilograms.
2. Remove bulk powder from around the parts with scoops, a vacuum, or an unpacking station. Work from the top downward.
3. Locate parts using the nesting layout and identification tags, so that none are lost in the powder.
4. Collect all removed powder in labeled containers. Unrecorded losses distort the powder mass balance used for refresh decisions.

---

### Illustration: Blasting Cabinet

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 365" width="640" height="365" role="img" aria-labelledby="bcabTitle">
<title id="bcabTitle">Media Blasting Cabinet Schematic (svg_diagram)</title>
<rect x="0" y="0" width="640" height="365" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Media Blasting Cabinet Schematic (svg_diagram)</text>
<rect x="60" y="50" width="380" height="240" fill="#f4f6f7" stroke="#333" stroke-width="2" />
<polygon points="130,290 380,290 295,335 215,335" fill="#d5d8dc" stroke="#333" stroke-width="1.5" />
<text x="255" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Media hopper</text>
<line x1="100" y1="90" x2="172" y2="142" stroke="#555" stroke-width="10" stroke-linecap="round" />
<text x="92" y="76" font-family="Arial, sans-serif" font-size="12" fill="#111">Nozzle</text>
<polygon points="172,142 235,200 305,200" fill="#e67e22" fill-opacity="0.3" stroke="#e67e22" stroke-dasharray="4,3" />
<rect x="230" y="200" width="90" height="40" fill="#2e86c1" fill-opacity="0.8" />
<text x="275" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Part</text>
<rect x="210" y="240" width="130" height="10" fill="#999" />
<text x="275" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Turntable</text>
<line x1="172" y1="142" x2="270" y2="200" stroke="#333" stroke-dasharray="3,3" />
<text x="110" y="180" font-family="Arial, sans-serif" font-size="12" fill="#111">L: standoff distance</text>
<text x="215" y="132" font-family="Arial, sans-serif" font-size="12" fill="#a04000">Impact angle set by nozzle tilt</text>
<path d="M 215 322 L 40 322 L 40 90 L 96 90" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="46" y="210" font-family="Arial, sans-serif" font-size="11" fill="#111" transform="rotate(-90 46 210)">Media plus compressed air feed</text>
<rect x="490" y="100" width="110" height="130" fill="#eaf2f8" stroke="#333" stroke-width="1.5" />
<text x="545" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Dust collector</text>
<text x="545" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">filter, grounded</text>
<line x1="440" y1="150" x2="488" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="465" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Extraction</text>
<text x="545" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">Fines and dust to</text>
<text x="545" y="269" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">collection container</text>
<text x="320" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">Spent media is separated from dust and recirculated. The cabinet is grounded and operates under negative pressure.</text>
</svg>

---

### Depowdering Methods

#### Manual Depowdering

| Tool or technique | Use | Cautions |
| --- | --- | --- |
| Soft brushes | Remove loose powder from surfaces and recesses | Slow for large batches. Use conductive or antistatic brushes |
| Compressed air gun, low pressure | Blow powder from cavities, holes, and fine features | Risk of dust clouds and eye injury. Use filtered, dry, oil-free air and a dust-extracted enclosure |
| Dust-rated vacuum with a crevice tool | Pull powder out of channels and sheltered areas | Use equipment rated for combustible dust |
| Wooden or plastic picks | Dislodge lightly sintered powder | Avoid metal tools that scratch or generate sparks |
| Glove-box or downdraft table | Operator protection and powder capture | Needs regular filter maintenance |

Manual work is flexible and gentle, so it is common for prototypes, delicate parts, and low volumes. Its quality depends on the operator.

#### Semi-Automated and Automated Systems

| Approach | Principle | Typical use |
| --- | --- | --- |
| Blast-cabinet depowdering | Compressed air with or without media in an enclosed cabinet, operator holds the part | Small to medium batches |
| Rotating drum or basket with air jets | Parts tumble while nozzles clean exposed surfaces | Robust parts in batches |
| Rotation plus vibration stations | A fixture rotates and shakes the part so that powder flows out of cavities | Complex internal geometry, especially in metal-adjacent practice and increasingly polymer [Unverified: system availability varies] |
| Robotic or automated depowdering stations | Handler or robot moves parts through programmed nozzle paths | Series production |
| Ultrasonic or wet cleaning | Cavitation or liquid flushing of channels | Fine channels where moisture is acceptable [Unverified: moisture can degrade hygroscopic polymers such as TPU and polyamides, so parts need thorough drying] |
| Dry ice (CO₂) blasting | Pellets sublimate and leave no abrasive residue | Stubborn powder on sensitive surfaces [Unverified: equipment cost and effectiveness vary] |

Commercial systems for polymer PBF post-processing include products from DyeMansion, Solukon, PostProcess Technologies, and AMT, among others [Unverified: product lines and features change with version].

#### Powder Recovery

Removed powder returns to the powder loop in this order: collect, sieve to remove agglomerates and foreign particles, blend with virgin powder at the chosen refresh rate, condition (dry) if humidity exposure occurred, then store in labeled sealed containers. Recovery efficiency is:

$$\eta_{rec} = \frac{m_{recovered}}{m_{charge}-m_{parts}}$$

where $m_{charge}$ is the powder mass loaded for the build and $m_{parts}$ is the mass of the fused parts. Losses to dust extraction, sieve rejects, and spills lower $\eta_{rec}$.

---

### Residual Powder and Difficult Geometries

| Geometry | Problem | Mitigation |
| --- | --- | --- |
| Blind holes and dead-end channels | Powder packs and sinters in place | Design through-holes or exit paths. Use vibration plus air |
| Long thin channels | Powder bridges and clogs | Design larger diameters and short paths. Add multiple openings |
| Hollow bodies | Large powder mass trapped inside | Add escape holes (often quoted around 3–5 mm minimum, larger for big cavities) [Unverified: follow supplier design rules] |
| Lattices and open cells | Powder lodges between struts | Use air jets from several directions, tumbling, or ultrasonic cleaning where acceptable |
| Threads and fine textures | Powder embedded in the surface | Brush, blow out, then blast at low pressure |
| Assemblies printed in place | Powder in clearances can fuse parts together | Respect minimum clearances and flush clearances thoroughly |

Verification options include weighing parts against the expected mass, rattling or shaking parts to listen for trapped powder, inspecting through openings, back-lighting thin sections, and X-ray or computed tomography for critical parts.

For a part with volume $V$ and expected solid density $\rho_p$, the expected mass and residual powder fraction are:

$$m_{exp}=\rho_p V \qquad \phi_{res}=\frac{m_{meas}-m_{exp}}{m_{exp}}$$

This check depends on the part density being well known and constant. Porosity and part-to-part density variation add uncertainty, so it works best as a relative test against a validated reference part [Inference].

---

### Media Blasting Fundamentals

#### Mechanisms

Media blasting changes a surface through several effects at once:

| Effect | Description |
| --- | --- |
| Cleaning | Impacts dislodge powder particles stuck to the part. This is the main reason blasting is used after depowdering |
| Micro-erosion | Peaks of the rough as-built surface are removed or flattened |
| Peening | Plastic deformation closes some surface porosity and compacts the outer layer |
| Texturing | Impact marks form a uniform matte or satin pattern, which hides layer lines and color variation |
| Surface activation | A clean, uniform surface improves later dye uptake, coating adhesion, and bonding [Inference] |

The kinetic energy of a single particle of mass $m$ and velocity $v$ is:

$$E_k = \frac{1}{2}\,m\,v^{2} \qquad m = \rho_m\,\frac{\pi}{6}\,d^{3}$$

where $\rho_m$ is the media density and $d$ the particle diameter. Heavier and larger particles carry more energy at the same velocity. Particle velocity rises with air pressure and depends on nozzle design, media size, and hose length [Inference: roughly increasing with the square root of pressure, but the exact relation is system specific].

Material removal in erosion models of ductile materials scales with impact velocity and depends on impact angle:

$$\dot{V}_e \propto \dot{m}_p\,v^{n}\,g(\alpha)$$

where $\dot{m}_p$ is the media mass flow, $n$ is typically 2 to 3, and $g(\alpha)$ is an angle function [Inference: polymer erosion behavior varies with grade, crystallinity, and temperature]. Ductile materials usually erode most at shallow angles, while brittle materials erode most near normal incidence. Semi-crystalline polymer parts fall between these cases, so test panels are the practical way to find a suitable angle.

#### Coverage Model

If the surface receives a flux $\dot{n}$ of impacts per area per time, and each impact affects an area $A_i$, the covered fraction after time $t$ follows an Avrami-like random-coverage form:

$$\theta(t)=1-\exp\left(-\dot{n}\,A_i\,t\right)$$

The time to reach a target coverage $\theta^{*}$ is:

$$t_{\theta^*}=\frac{-\ln\left(1-\theta^{*}\right)}{\dot{n}\,A_i}$$

Reaching 95 % coverage takes about 3 characteristic times, and 99 % takes about 4.6. Real blasting adds shadowing, rebound, nozzle motion, and operator overlap, so a process efficiency factor is applied in practice.

#### Spot Size

A rough estimate of the spot diameter on the surface is:

$$D_{spot}\approx D_n + 2L\tan\beta$$

where $D_n$ is the nozzle exit diameter, $L$ is the standoff distance, and $\beta$ is the half-angle of jet divergence [Inference]. Doubling the distance increases the spot area but reduces particle flux per unit area and velocity at impact.

---

### Blast Media

| Media | Density (g/cm³, approx.) | Character | Typical use on polymer parts | Notes |
| --- | --- | --- | --- | --- |
| Glass beads | ~2.5 | Spherical, moderate hardness | General finishing of polyamides, uniform satin finish | Common default. Fragments with use [Unverified] |
| Ceramic beads | ~3.8 | Spherical, harder and tougher | More aggressive cleaning, longer media life | Higher cost, higher impact energy |
| Plastic granulate | ~1.1–1.5 | Angular, soft | Gentle cleaning of soft or delicate parts | Lower removal rate |
| Walnut shell or similar organic media | ~1.3 | Angular, soft | Light cleaning and deburring | Variable quality, can absorb moisture |
| Sodium bicarbonate | ~2.2 | Friable, soft | Light cleaning | Water soluble, leaves residue that must be cleaned [Unverified] |
| Steel shot or cut wire | ~7.8 | Dense, hard | Hard parts or peening in dedicated systems | Can embed or mark soft polymers. Check compatibility with the material [Unverified] |
| Aluminum oxide (corundum) | ~3.9 | Angular, very hard | Usually avoided on polymers | Aggressive, embeds in surface, causes contamination [Unverified] |
| Dry ice pellets | ~1.5 | Sublimating | Residue-free cleaning | Cold shock risk for some parts [Inference] |

Typical particle sizes for polymer finishing run from tens to a few hundred micrometres [Unverified: refer to the finishing system's media specification]. Finer media gives a smoother result and lower removal rate, and coarser media removes more and leaves a rougher matte texture. Media should be dry, clean, free of crystalline silica, and replaced when it breaks down or becomes contaminated.

---

### Blasting Equipment and Strategies

| Equipment type | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| Pressure-fed (direct pressure) blasting | Media is fed into the airstream from a pressurized vessel | High and consistent velocity, good control | More complex, higher media velocity needs care on soft parts |
| Suction-fed (siphon) blasting | Air flow draws media into the nozzle by Venturi effect | Simple, low cost, gentle | Lower velocity and throughput |
| Wheel blasting | A rotating wheel throws media centrifugally | Very high throughput for batches | Large equipment, parts must tolerate impact energy |
| Rotating drum or basket blasting | Parts tumble under fixed nozzles | Automated batch processing | Parts can collide, and fragile features may be damaged |
| Robotic or fixture-based blasting | Programmed nozzle path and part rotation | Repeatable, good coverage | Needs part-specific programming |
| Manual cabinet | Operator holds nozzle and part | Flexible | Operator dependent |

Automated polymer blasting systems commonly combine an automated rotation of the part with a fixed nozzle arrangement, and recirculate media through a cleaning stage. The goal is repeatable coverage with minimal operator time.

#### Indicative Parameter Ranges

| Parameter | Typical starting range for polyamide parts | Effect of increasing |
| --- | --- | --- |
| Air pressure | Roughly 2–5 bar [Unverified: nozzle and equipment specific] | More removal, greater impact energy, risk of damage to thin features |
| Standoff distance | Roughly 100–300 mm [Unverified] | Larger spot, lower flux and energy per area |
| Impact angle | Often 45–90° | Near 90° cleans and peens more, shallow angles polish and risk streaks |
| Media size | Fine to medium | Larger media gives rougher finish and faster removal |
| Time or number of passes | Seconds to a few minutes per part | More coverage and removal, more dimensional change |
| Media flow rate | Set by nozzle and feed | Higher flow raises throughput and wear |

Start conservatively, check test pieces for roughness and dimensions, and increase only as needed.

---

### Material-Specific Considerations

| Material | Depowdering and blasting behavior |
| --- | --- |
| PA12 | Robust. Widely processed with glass beads. Typical reference case for finishing settings |
| PA11 | Similar to PA12, with higher ductility, so it tolerates blasting well. Moderate pressure is common |
| TPU | Soft and elastic, so it absorbs impact energy and responds poorly to hard media. Use gentle depowdering, lower pressure, and softer or finer media, or tumbling. Sticky powder adheres to surfaces. Hygroscopic, so avoid wet methods unless drying is complete |
| PP | Low surface energy, waxy feel, strong crystallization shrinkage. Blasting is feasible but surface treatment is needed before painting or bonding. Settings are grade specific [Unverified] |
| PEEK | Hard and strong, tolerates more aggressive blasting. Parts are often valuable, so verify settings on test pieces and keep contamination out of medical-grade work |
| Glass- or carbon-filled grades | Abrasive to equipment, nozzles, and cabinet liners, and filler particles can be exposed or released at the surface. Higher wear on nozzles and media [Inference] |

---

### Dimensional and Surface Effects

#### Dimensional Change

Blasting removes or compacts material, so dimensions change slightly. The change depends on media, pressure, time, and part material, and is typically on the order of micrometres to a few tens of micrometres per surface [Unverified: validate with measurements]. Effects to watch:

- Thin walls and small features lose proportionally more.
- Sharp edges round off.
- Fine text and textures soften.
- Narrow tolerance features such as press-fit holes, snap hooks, and clearance gaps need verification.

If blasting is part of the standard process, include its effect in the dimensional compensation applied at the build preparation stage.

#### Surface Roughness

| State | Typical Ra for polyamide PBF parts (indicative) |
| --- | --- |
| As built, after depowdering | Roughly 10–16 µm |
| After media blasting | Roughly 6–10 µm |
| After tumbling or vibratory finishing | Roughly 4–8 µm |
| After chemical or vapor smoothing | Roughly 1–4 µm |

These ranges depend on powder, machine, layer thickness, orientation, and measurement method [Unverified: use as orientation only]. Surfaces facing downward, upward, or vertical differ in as-built roughness, so blasting results vary across a part. Blasting also reduces visible color variation and improves uniformity before dyeing.

---

### Safety, Dust, and Environment

#### Combustible Dust

Fine polymer powders and the dust created by depowdering and blasting can form explosible clouds. The severity is described by:

$$K_{St}=\left(\frac{dP}{dt}\right)_{max}V^{1/3}$$

where $(dP/dt)_{max}$ is the maximum rate of pressure rise in a standard test vessel of volume $V$. Dust explosion classes St1, St2, and St3 correspond to increasing $K_{St}$. Many polymer dusts fall in the lower classes, and ignition sensitivity is described by the minimum ignition energy (MIE) and minimum ignition temperature [Unverified: values depend on the powder, particle size, and moisture, so use the supplier's safety data sheet and test reports].

Control measures:

- Local exhaust ventilation and enclosed cabinets under negative pressure.
- Grounding and bonding of cabinets, hoses, nozzles, containers, and operators where required, because static discharge can ignite fine dust.
- Dust-rated vacuums and equipment, with explosion protection where the hazard assessment requires it.
- Regular housekeeping to prevent layers of settled dust.
- Compliance with applicable standards and regulations, for example NFPA 652 and NFPA 660 in the United States and ATEX requirements in the European Union.
- Filter maintenance and monitoring of pressure drop.

#### Health and Mechanical Hazards

| Hazard | Control |
| --- | --- |
| Inhalation of fine powder, polymer dust, and media dust | Enclosed process, extraction, and respiratory protection as required by the hazard assessment |
| Eye and skin injury from high-velocity media and compressed air | Enclosed cabinets, interlocks, glasses, and gloves |
| Crystalline silica | Use silica-free media |
| Noise | Hearing protection and acoustic enclosure |
| Hot part cakes | Allow adequate cool-down, use thermal gloves |
| Heavy loads | Lifting aids and ergonomic design of unpacking stations |
| Slippery floors from powder | Prompt cleanup, suitable flooring |
| Ergonomic strain from repetitive manual work | Automation, adjustable stations, task rotation |

#### Environmental and Waste Handling

Spent media, filter dust, and abraded polymer fines are typically waste streams. Dispose of them according to local regulations and the material safety data sheets. Recovered powder from depowdering is a reusable resource, whereas blasting residue is not. Plan separate containers and clear labels so that the two cannot be mixed [Inference: standard good practice, supported by contamination risks].

---

### Contamination Control

| Risk | Cause | Prevention |
| --- | --- | --- |
| Media in recovered powder | Blasting in the same cabinet or area as powder recovery | Separate stations for depowdering and blasting, dedicated tools and vacuums |
| Cross-contamination between polymers | Shared brushes, sieves, cabinets | Dedicated equipment per material, thorough cleaning between materials |
| Oil or water in compressed air | Poor air treatment | Filters, dryers, and separators, with regular checks |
| Embedded media in soft parts | Hard media, high pressure | Softer media, lower pressure, check micrographs on test pieces |
| Static cling of fine powder | Dry air, insulating surfaces | Ionizers, antistatic equipment, controlled humidity |
| Residue on parts before dyeing or coating | Incomplete cleaning | Final dry-air blow-off and inspection, then cleaning as the downstream process requires |

---

### Quality Control

| Check | Method | Purpose |
| --- | --- | --- |
| Visual inspection | Magnification, lighting, borescope | Detect residual powder and surface defects |
| Mass check | Weighing against expected mass | Detect trapped powder |
| Flow-through check | Air or water flow through channels | Verify channel openness |
| Dimensional verification | Calipers, coordinate measuring machine (CMM), 3D scanning | Confirm effect of blasting on tolerances |
| Surface roughness | Contact or optical profilometry | Confirm finish against specification |
| Gloss and color uniformity | Gloss meter, colorimeter | Ensure cosmetic consistency |
| Media wear tracking | Sieving of media, inspect for fragments and contamination | Know when to replace media |
| Computed tomography | Non-destructive internal inspection | Critical parts with internal channels |

Document the depowdering and blasting settings in the process record: equipment, media type and lot, pressure, time, operator or program ID, and inspection result. Control charts on roughness and part mass help detect drift.

---

### Design for Depowdering and Blasting

- Add powder escape holes at the design stage, with sufficient diameter and number, and place them so cavities drain by gravity and by air flow.
- Avoid long, thin, blind channels. Keep internal channels straight and as large as the function allows.
- Maintain wall thickness above the minimum the material and blasting method can tolerate. Walls under about 1 mm need caution [Unverified: depends on material and process].
- Avoid sharp internal corners where powder compacts, and use generous radii.
- Provide handling points such as tabs or flats where parts can be held without damaging functional surfaces.
- Keep tight-tolerance features accessible, so they can be checked after blasting.
- Add emboss or engraved identifiers that survive blasting.

---

### Example

A short Python script estimates impact energy and blasting time with the coverage model, then checks a part for residual powder by mass.

```python
import math

# --- Blasting estimate (illustrative inputs, not a validated parameter set) ---
RHO_MEDIA = 2500.0      # kg/m^3, glass beads
D_MEDIA = 100e-6        # m
V_IMPACT = 60.0         # m/s
MEDIA_FLOW = 0.5 / 60   # kg/s (0.5 kg/min)
SPOT_DIAM = 0.04        # m
IMPACT_AREA_DIAM = 50e-6  # m, affected footprint per impact
PART_AREA = 0.02        # m^2 of surface to treat
EFFICIENCY = 0.30       # lumps shadowing, overlap, rebound
TARGET_COVERAGE = 0.95

def particle_mass(d, rho):
    return rho * math.pi / 6.0 * d**3

def kinetic_energy(m, v):
    return 0.5 * m * v**2

m_p = particle_mass(D_MEDIA, RHO_MEDIA)
e_k = kinetic_energy(m_p, V_IMPACT)
rate = MEDIA_FLOW / m_p                                  # particles per second
a_spot = math.pi * (SPOT_DIAM / 2) ** 2
a_i = math.pi / 4 * IMPACT_AREA_DIAM ** 2
k = rate * a_i / a_spot                                  # coverage rate constant, 1/s
t_dwell = -math.log(1 - TARGET_COVERAGE) / k             # s per spot
t_ideal = PART_AREA / a_spot * t_dwell
t_real = t_ideal / EFFICIENCY
media_used_g = MEDIA_FLOW * t_real * 1000

print(f"Particle mass: {m_p * 1e9:.3f} ug")
print(f"Impact energy: {e_k * 1e6:.3f} uJ")
print(f"Particle rate: {rate:.3e} per second")
print(f"Coverage rate constant: {k:.3f} 1/s")
print(f"Dwell for {TARGET_COVERAGE:.0%} coverage: {t_dwell:.3f} s")
print(f"Ideal blasting time: {t_ideal:.2f} s")
print(f"Estimated time at {EFFICIENCY:.0%} efficiency: {t_real:.1f} s")
print(f"Media consumed: {media_used_g:.0f} g")

# --- Residual powder check by mass ---
def residual_fraction(m_meas_g, rho_part_g_cm3, vol_cm3):
    m_exp = rho_part_g_cm3 * vol_cm3
    return m_exp, (m_meas_g - m_exp) / m_exp

LIMIT = 0.005   # 0.5 % acceptance limit (illustrative)
m_exp, frac = residual_fraction(m_meas_g=86.90, rho_part_g_cm3=1.01, vol_cm3=85.0)
print(f"Expected mass: {m_exp:.2f} g")
print(f"Residual powder fraction: {frac:.2%}")
print(f"Mass threshold at limit: {m_exp * LIMIT:.3f} g")
print("Result:", "PASS" if frac <= LIMIT else "REWORK")
```

**Output**

```text
Particle mass: 1.309 ug
Impact energy: 2.356 uJ
Particle rate: 6.366e+06 per second
Coverage rate constant: 9.947 1/s
Dwell for 95% coverage: 0.301 s
Ideal blasting time: 4.79 s
Estimated time at 30% efficiency: 16.0 s
Media consumed: 133 g
Expected mass: 85.85 g
Residual powder fraction: 1.22%
Mass threshold at limit: 0.429 g
Result: REWORK
```

The model treats impacts as random and independent, and ignores rebound, shadowing, and media breakdown, which the efficiency factor only roughly represents. The mass check assumes a known part density, so it should be calibrated against a validated reference part. All inputs are illustrative.

---

### Troubleshooting

| Observation | Possible cause | Typical response |
| --- | --- | --- |
| Powder remains in holes or channels | Insufficient escape paths, powder compacted by thermal exposure | Redesign openings, add vibration or rotation, use targeted air, consider ultrasonic cleaning where acceptable |
| Patchy or streaky finish after blasting | Uneven coverage, fixed angle, shadowed areas | Rotate parts, use automated fixtures, adjust angle and standoff |
| Dimensional loss on thin features | Pressure too high, excess time, aggressive media | Lower pressure, shorten time, use finer or softer media |
| Surface too rough or too dull | Media too coarse or pressure too high | Use finer media, reduce pressure |
| Embedded media or visible specks | Hard media on soft material, high pressure | Switch to softer media, reduce pressure, verify surface with microscopy |
| Parts remain dusty after blasting | Incomplete final cleaning, static | Blow off with clean dry air, use ionizers, wipe or wash if the downstream process allows |
| Powder clumps and sticks | Moisture, humid compressed air | Dry powder and parts, improve air drying, control humidity |
| Fast media breakdown | Pressure too high, poor media quality | Reduce pressure, replace media more often, check media specification |
| Blast cabinet visibility poor | Dust load, worn window, filter loading | Clean or replace filters and windows, check extraction |
| Recovered powder behaves poorly in the next build | Contamination with media or abraded particles | Separate depowdering from blasting, re-sieve, discard suspect powder |

---

### Economics and Throughput

- Depowdering and finishing labor can be a major part of the cost of small polymer PBF parts, so automation pays back at higher volumes.
- Dense nesting raises build productivity but lengthens depowdering, so the optimal density balances build cost against unpacking effort [Inference].
- Media cost, filter replacement, compressed air consumption, and equipment maintenance add per-part costs.
- Batch uniformity, with similar part sizes and geometries per build, simplifies automated depowdering and blasting.
- Recovered powder is valuable. Reducing losses during unpacking and recovery directly reduces virgin powder demand.

**Conclusion**

Depowdering and media blasting convert a build of fused parts and loose powder into clean, uniformly finished components. Depowdering depends on controlled cool-down, systematic bulk and fine powder removal, and designs with adequate escape paths, and it must keep recovered powder clean so that it can be reused. Media blasting then improves cleanliness and surface uniformity through impact cleaning, micro-erosion, and peening. Results depend on media type, size, pressure, angle, standoff distance, and exposure time, all of which must match the polymer. Dust control, grounding, and contamination separation are essential, because polymer powders are combustible and blasting residue must stay out of the powder loop. Parameter ranges in this reference are indicative, and the validated settings for the specific equipment, material, and geometry are the authoritative values.

**Related Topics**

- Powder aging, refresh rates, and reuse strategies
- Part nesting, packing density, and powder escape design
- Vibratory finishing and tumbling for polymer PBF parts
- Vapor smoothing and chemical surface finishing
- Dyeing and coloring of polyamide PBF parts
- Surface roughness measurement and specification
- Combustible dust management and explosion protection
- Automated depowdering systems and robotic post-processing
- Dry ice blasting and alternative cleaning methods
- Quality control and computed tomography of internal channels
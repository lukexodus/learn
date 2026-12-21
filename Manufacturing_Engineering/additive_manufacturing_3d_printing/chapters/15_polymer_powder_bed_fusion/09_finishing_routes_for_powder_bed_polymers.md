## Finishing Routes for Powder Bed Polymers


### Overview

In Polymer Powder Bed Fusion (PBF), a thin layer of powder (typically 80-120 µm) is spread, selectively fused by a laser or by an infrared-absorbing agent plus a lamp, and the cycle repeats. After the build, parts emerge from the powder cake with a characteristic grainy, matte, slightly porous surface. Particles partially fused to the surface, stair-stepping from layer thickness, and open surface pores all contribute to a roughness that is acceptable for many functional parts but not for cosmetic, hygienic, sealed, or tribological applications.

**Finishing routes** are the post-processing steps that change a part after depowdering to improve appearance, surface texture, sealing, color, wear behavior, adhesion, or dimensional accuracy. A route is usually a sequence of steps (for example: depowdering, media blasting, vapor smoothing, dyeing, coating), and the right sequence depends on material, geometry, volume, and the property being targeted.

**Key Points**

- Finishing methods fall into five families: mechanical (blasting, tumbling, vibratory, machining), chemical and thermal smoothing (vapor, solvent, thermal), coloring (dyeing, pigmenting), coating and sealing (painting, lacquering, metallization, infiltration), and bulk or secondary treatments (annealing, joining, machining, sterilization).
- Each method trades something: smoothing reduces roughness but can change dimensions, coloring can alter surface chemistry, and coatings add thickness. Dimensional compensation and test pieces are part of route design.
- Polyamides (PA12, PA11) are the best-served materials, with the widest range of proven routes. TPU, PP, and PEEK have narrower, grade-specific options.
- Route order matters. Mechanical cleaning generally comes first, chemical smoothing and dyeing next, and coatings last. Reversing steps can trap contaminants or block dye uptake.
- Numeric values (roughness, thickness change, temperatures, times) are indicative. Supplier process sheets and validation on the actual parts are the authoritative references.

---

### Terminology and Definitions

| Term | Definition |
| --- | --- |
| Finishing route | Ordered sequence of post-processing steps applied to a part |
| Depowdering | Removal of unfused powder from the part cake and part surfaces |
| Media blasting | Impinging small abrasive particles on parts to clean and texture surfaces |
| Tumbling and vibratory finishing | Batch smoothing in which parts move relative to loose media in a drum or vibrating bowl |
| Vapor smoothing | Exposure of the surface to solvent vapor that softens and reflows a thin outer layer |
| Dyeing | Diffusion of colorant into the polymer, typically from a heated bath or through a dry process |
| Infiltration or sealing | Filling open surface porosity with a liquid that cures or solidifies |
| Annealing | Holding a part below its melting point to relieve stress and adjust crystallinity |
| Surface roughness $Ra$ | Arithmetic mean deviation of the surface profile from its mean line |
| Peening | Compaction of the outer layer by repeated impacts, which closes some surface pores |
| Sintering window | Gap between the melting onset on heating and the crystallization onset on cooling, measured by Differential Scanning Calorimetry (DSC), within which the powder bed is held |
| Thermal bleed | Heat conducted from fused regions into surrounding powder that sinters a thin extra shell onto parts |

---

### Why As-Built Parts Need Finishing

| Source | Mechanism | Consequence |
| --- | --- | --- |
| Partially fused particles | Powder adjacent to a fused region is heated by thermal bleed and sticks to the surface | Grainy texture, roughness of the order of the particle size |
| Layer stair-stepping | Inclined surfaces show cusps of height up to about $t\cos\alpha$ for layer thickness $t$ and surface inclination $\alpha$ from horizontal | Visible layer lines on sloped surfaces |
| Open porosity | Incomplete coalescence leaves surface-connected voids | Liquid and gas permeation, dirt retention, poor hygiene |
| Residual powder | Trapped or lightly sintered powder | Contamination, mass variation, loose particles |
| Color | Natural or agent-darkened color (white to gray or black depending on process) | Limited cosmetic range |
| Hydrophilicity (polyamides) | Amide groups absorb moisture | Dimensional and property change in humid conditions |

---

### Route Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img" aria-labelledby="frTitle">
<title id="frTitle">Finishing Route Families (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Finishing Route Families (svg_diagram)</text>
<rect x="20" y="150" width="110" height="60" rx="6" fill="#d5d8dc" stroke="#333" />
<text x="75" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Depowdered</text>
<text x="75" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">part</text>
<rect x="190" y="50" width="150" height="50" rx="6" fill="#2e86c1" fill-opacity="0.85" stroke="#1b4f72" />
<text x="265" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Mechanical</text>
<text x="265" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">blast, tumble, vibratory</text>
<rect x="190" y="125" width="150" height="50" rx="6" fill="#27ae60" fill-opacity="0.85" stroke="#1e8449" />
<text x="265" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Chemical / thermal</text>
<text x="265" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">vapor, solvent, thermal</text>
<rect x="190" y="200" width="150" height="50" rx="6" fill="#e67e22" fill-opacity="0.85" stroke="#a04000" />
<text x="265" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Coloring</text>
<text x="265" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">dye bath, dry dye, pigment</text>
<rect x="190" y="275" width="150" height="50" rx="6" fill="#8e44ad" fill-opacity="0.85" stroke="#5b2c6f" />
<text x="265" y="297" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Coating and sealing</text>
<text x="265" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">paint, lacquer, plating</text>
<rect x="420" y="150" width="130" height="60" rx="6" fill="#c0392b" fill-opacity="0.85" stroke="#7b241c" />
<text x="485" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Secondary</text>
<text x="485" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">anneal, machine, join</text>
<rect x="590" y="150" width="90" height="60" rx="6" fill="#d5d8dc" stroke="#333" />
<text x="635" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">Inspection</text>
<text x="635" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111">and release</text>
<line x1="130" y1="180" x2="188" y2="75" stroke="#333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="130" y1="180" x2="188" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="130" y1="180" x2="188" y2="225" stroke="#333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="130" y1="180" x2="188" y2="300" stroke="#333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="340" y1="75" x2="418" y2="170" stroke="#333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="340" y1="150" x2="418" y2="175" stroke="#333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="340" y1="225" x2="418" y2="190" stroke="#333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="340" y1="300" x2="418" y2="195" stroke="#333" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="550" y1="180" x2="588" y2="180" stroke="#333" stroke-width="1.5" marker-end="url(#ar)" />
<text x="350" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">Routes combine families in sequence. Typical order: mechanical, chemical or thermal, coloring, coating, secondary.</text>
</svg>

```mermaid
flowchart TD
    A[Depowdered part] --> B[Media blasting for cleaning and uniform matte]
    B --> C{Need smoother surface or sealing?}
    C -- No --> D{Need color?}
    C -- Yes --> E[Tumbling, vapor smoothing, or infiltration]
    E --> D
    D -- Yes --> F[Dyeing or pigmenting]
    D -- No --> G{Need coating or plating?}
    F --> G
    G -- Yes --> H[Primer, paint, lacquer, or metallization]
    G -- No --> I[Secondary operations: annealing, machining, joining]
    H --> I
    I --> J[Inspection: roughness, dimensions, color, leak test]
    J --> K{Meets specification?}
    K -- No --> L[Rework or scrap, update route]
    K -- Yes --> M[Release]
```

---

### Mechanical Finishing

#### Media Blasting

Media blasting projects abrasive particles (often glass or ceramic beads, or plastic granules) at the part using compressed air or a wheel. It cleans residual powder, removes loosely bonded surface particles, and peens the surface to give a uniform matte or satin finish. It is the near-universal first finishing step.

| Aspect | Notes |
| --- | --- |
| Effects | Cleaning, micro-erosion of peaks, peening, uniform texture |
| Typical outcome | Moderate $Ra$ reduction relative to as-built, often into the upper single-digit micrometres [Unverified: depends on media and settings] |
| Limits | Cannot reach internal channels reliably, rounds sharp edges, and removes small amounts of material from thin features |
| Material notes | PA12 and PA11 tolerate it well. TPU needs gentle settings. PEEK is robust but contamination control matters for medical work |

A first-order estimate of surface improvement can be gained from the kinetic energy per impact, $E_k = \tfrac{1}{2} m v^{2}$ with $m=\rho_m \pi d^{3}/6$, but real outcomes depend on coverage, angle, and media breakdown, so test pieces are the practical guide [Inference].

#### Tumbling and Vibratory Finishing

Parts are placed in a rotating drum or vibrating bowl with loose media (ceramic, plastic, or organic), often with water and a compound. Contact and sliding between media and parts smooth the surface.

| Aspect | Notes |
| --- | --- |
| Strength | Batch processing of many parts at low labor cost, uniform edge rounding |
| Typical outcome | Further $Ra$ reduction, a satin finish, and removal of fine surface particles |
| Limits | Long cycle times (hours), fragile or thin features can break, parts can collide and mark each other, and internal surfaces are only reached if media can enter |
| Wet processing | Wet methods need thorough drying afterward for hygroscopic polymers (polyamides, TPU) before dyeing or coating [Unverified: drying parameters depend on the material and part thickness] |

Material removal in loose-media finishing is often described by an Archard-type wear relation:

$$V_{removed} = k_w \frac{F_N\,s}{H}$$

where $F_N$ is normal force, $s$ is sliding distance, $H$ is hardness, and $k_w$ is a wear coefficient. This is a simplified model for abrasive wear and gives trends only [Inference].

#### Machining and Abrasive Finishing

| Operation | Use | Cautions |
| --- | --- | --- |
| Sanding and polishing | Local smoothing or cosmetic surfaces | Labor intensive, hard to repeat, can open pores or heat the surface |
| Drilling, tapping, reaming | Precision holes and threads | Polymer powder parts are slightly porous and can be brittle in Z. Use sharp tools, low heat, and thread inserts for repeated assembly |
| Milling and turning | Critical flat faces and tight tolerances | Leave machining allowance in the design, clamp gently |
| Laser marking or engraving | Identification and branding | Parameters depend on material and color |

---

### Chemical and Thermal Smoothing

#### Vapor Smoothing

In vapor smoothing, parts are exposed to the vapor of a solvent that dissolves or swells a thin outer layer. Surface tension then pulls the softened layer into a smooth, often glossy skin that seals the surface pores. The solvent is later removed by evaporation or controlled drying.

| Aspect | Notes |
| --- | --- |
| Typical outcome | Very low roughness, a sealed and often watertight surface, easier cleaning, and improved appearance [Unverified: results depend on material, solvent system, and process control] |
| Dimensional effect | A thin layer is redistributed, which can round sharp edges, soften fine details, and change dimensions slightly. Thickness change on the order of micrometres to a few tens of micrometres per surface is typical [Unverified: validate by measurement] |
| Process control | Time, vapor concentration, and temperature determine how deep softening goes. Excess exposure causes sagging, loss of detail, or surface defects |
| Solvent handling | Solvents may be flammable or toxic, so enclosed equipment, ventilation, solvent recovery, and compliance with local regulations are required |
| Applicability | Established for several polyamides and TPU in commercial systems, while PP and PEEK are more difficult because of high chemical resistance [Unverified: system and grade specific] |

Commercial vapor smoothing systems for polymer PBF are offered by suppliers such as DyeMansion (PolyShot Surfacing process, which is a related approach using pressure and heat), AMT (PostPro vapor smoothing), and others [Unverified: product lines change with version].

A simplified diffusion estimate of the softened layer depth $\delta$ uses:

$$\delta \approx \sqrt{D_s\,t}$$

where $D_s$ is the effective solvent diffusivity in the polymer and $t$ is exposure time. This describes trend only, because solvent uptake in semi-crystalline polymers is strongly non-Fickian and depends on crystallinity [Inference].

#### Thermal and Pressure-Based Smoothing

Some systems smooth the surface without liquid solvents. Parts are exposed to a controlled hot environment and shot with a pressure pulse so that the outer layer reflows and closes surface porosity. The result is a smooth, sealed skin with controlled gloss [Unverified: mechanism details are proprietary and vary by supplier].

#### Solvent Dipping and Wiping

Manual or semi-manual application of solvent or a polymer solution to the surface can smooth local regions. It is hard to control, can craze or embrittle the polymer, and carries more safety risk than enclosed processes, so it is usually limited to prototypes.

#### Comparison of Smoothing Methods

| Method | Smoothness | Throughput | Dimensional change | Sealing | Detail retention |
| --- | --- | --- | --- | --- | --- |
| Media blasting | Low to moderate improvement | High | Low | Partial (peening) | Good |
| Tumbling or vibratory | Moderate | High, long cycles | Low to moderate | Partial | Moderate |
| Vapor smoothing | High | Medium | Low to moderate | Good | Moderate, edges soften |
| Thermal and pressure smoothing | High | Medium to high | Low to moderate | Good | Moderate to good |
| Manual sanding and polishing | Variable | Low | Variable | Poor | Variable |

---

### Coloring

#### Natural and Process Colors

Polymer PBF parts are not inherently colorful. Laser-sintered polyamide is off-white to cream, and agent-based fusion typically yields gray to black parts. Cosmetic color therefore comes from post-processing.

#### Dyeing

Dyeing diffuses colorant into the polymer surface. It is the most common coloring route for polyamides because their polar amide groups bind dye molecules.

| Method | Principle | Strengths | Limits |
| --- | --- | --- | --- |
| Immersion (bath) dyeing | Parts are submerged in a heated dye bath (often water-based, at a temperature well below the melting point), and dye diffuses into the surface | Low cost, deep color, batch capable | Long cycle, water exposure, uneven results on varied geometry, not all colors are easy to match |
| Pressure and automated dyeing | Controlled temperature, flow, and pressure in dedicated equipment | Repeatable color, shorter cycles | Equipment cost |
| Pigmented powder or in-process color | Color is built in through the powder or agent | No post-process color step | Limited availability, can influence mechanical properties and processing [Unverified: product specific] |

The depth of dye penetration follows a diffusion trend:

$$x_d \approx \sqrt{D_d\,t}$$

where $D_d$ is the dye diffusivity in the polymer, which rises steeply with temperature in an Arrhenius manner. Warmer baths therefore color faster but also risk part distortion and moisture uptake, so temperature must stay well below the melting range and below levels that cause warpage [Inference].

Color results depend on the starting color of the part. Dye on a white laser-sintered part yields a bright shade, while dye on a gray agent-processed part yields muted or dark shades. Black is the most forgiving and common choice for gray parts. Blasting before dyeing improves uniformity, because a consistent, clean surface takes dye evenly.

| Concern | Notes |
| --- | --- |
| Colorfastness | Dyed polyamide can bleed or rub off if surface dye is not stabilized. Wash and, where offered, sealing steps improve fastness [Unverified: depends on dye and process] |
| Lot consistency | Control bath chemistry, temperature, time, and part load, and log them |
| Compliance | Check applicable regulations for skin contact and food contact. Dyed parts are not automatically compliant [Unverified] |
| Other polymers | TPU, PP, and PEEK generally accept dye poorly, so painting or coating is more usual |

---

### Coating and Sealing

#### Painting and Lacquering

Paint and lacquer systems provide color, gloss, UV resistance, and some sealing. A typical sequence is blast, clean, apply primer or adhesion promoter, apply color coat, then apply clear coat.

| Aspect | Notes |
| --- | --- |
| Surface preparation | Clean, dry, and free of powder and oils. Blasting improves mechanical adhesion by roughening and cleaning |
| Surface energy | Low surface energy materials (especially PP) need plasma, corona, flame, or primer treatment for adhesion |
| Smoothing before paint | Filler primer and light sanding are used to hide layer lines for show-quality finishes |
| Thickness | Coatings add thickness (typically tens of micrometres per layer, which should be compensated in tight-tolerance regions) [Unverified] |
| Moisture | Polyamide parts should be dry before coating, otherwise outgassing causes bubbling |

#### Infiltration and Impregnation

Infiltration fills open surface porosity with a liquid (resin, wax, or sealant) that hardens in place. It increases watertightness and can improve surface smoothness and strength locally, but adds mass and may change dimensions and color [Unverified: product specific].

#### Metallization

Metal layers can be applied by electroless plating, electroplating over a conductive seed, or vacuum deposition (PVD). Metallized polymer parts gain conductivity, EMI shielding, wear resistance, or a metallic appearance.

| Requirement | Why |
| --- | --- |
| Sealed, smooth surface | Pores trap plating chemistry and cause defects, so smoothing or sealing before plating is common |
| Surface activation | A catalytic or conductive seed layer is needed on non-conductive polymers |
| Adhesion testing | Thermal cycling and peel tests verify the bond between metal and polymer |

Metallization of polymer PBF parts is established for polyamides and requires supplier-specific process qualification [Unverified].

#### Functional Coatings

| Coating | Purpose |
| --- | --- |
| Hydrophobic or oleophobic | Reduce moisture uptake and staining |
| Antimicrobial | Hygiene-sensitive applications |
| Conductive or antistatic | Electrostatic discharge protection |
| Low-friction or wear-resistant (for example PTFE-based, DLC on metallized layers) | Sliding surfaces |
| Parylene (vapor-deposited conformal coating) | Thin, pinhole-free barrier [Unverified: availability and suitability vary] |

---

### Secondary Treatments

#### Annealing

Annealing holds a part below its melting point for a defined time and then cools it slowly. It relieves residual stress, can raise crystallinity, and improves dimensional stability. It is especially relevant for PEEK, where crystallinity strongly affects stiffness, strength, and chemical resistance. Schedules are material, geometry, and supplier specific, and annealing also changes dimensions, so parts are measured afterward [Unverified].

Crystallinity affects density through:

$$\frac{1}{\rho} = \frac{X_c}{\rho_c} + \frac{1-X_c}{\rho_a}$$

where $X_c$ is the crystalline mass fraction and $\rho_c$, $\rho_a$ are the crystalline and amorphous densities. Annealing that raises $X_c$ therefore raises density slightly and causes small shrinkage.

#### Conditioning (Moisture Equilibration)

Polyamides absorb water, which acts as a plasticizer, lowering stiffness and strength and raising toughness and elongation. Some applications condition parts to a humidity equilibrium before testing or use so that properties are stable. The time to equilibrium scales with thickness squared:

$$t_{eq} \sim \frac{L^{2}}{D_w}$$

where $L$ is the half-thickness and $D_w$ is the water diffusivity in the polymer. Thick polyamide parts can take weeks to equilibrate [Inference].

#### Joining

| Method | Notes |
| --- | --- |
| Adhesive bonding | Needs clean, activated surfaces. Polyamides bond well with suitable adhesives, while PP requires surface treatment |
| Ultrasonic and vibration welding | Works for compatible semi-crystalline polymers. Joint design matters |
| Solvent welding | Possible for some polyamides but hard to control [Unverified] |
| Heat staking and heat-set inserts | Common for threaded inserts in polyamide |
| Mechanical fasteners | Screws and snap-fits. Threads in printed polymer should be validated for repeated assembly |

#### Sterilization and Cleaning for Medical and Hygienic Use

Medical and food-related parts need cleaning and sterilization routes validated for the material. Common sterilization methods include steam autoclave, ethylene oxide, gamma irradiation, and hydrogen peroxide plasma, and compatibility depends on the polymer. Polyamides absorb moisture and can degrade under repeated steam exposure, while PEEK tolerates steam sterilization well [Unverified: grade and regulatory pathway specific]. Surface sealing before sterilization reduces cleaning difficulty. Parts used in implants or devices require validated processes and regulatory approval of the finished device.

---

### Material-Specific Route Guidance

| Material | Common routes | Cautions |
| --- | --- | --- |
| PA12 | Blasting, tumbling, vapor or thermal smoothing, dyeing, painting, metallization, infiltration | Moisture uptake, dimensional change in smoothing, color depends on base color |
| PA11 | Same families as PA12, with high ductility favoring snap-fit and impact applications | Slightly higher moisture uptake. Verify supplier process data |
| TPU | Gentle blasting or tumbling, vapor or thermal smoothing where qualified, painting with flexible coatings | Soft, so media effects differ. Hygroscopic. Rigid coatings crack under flex, so use elastomer-compatible systems |
| PP | Blasting, flame or plasma activation followed by painting or bonding | Low surface energy makes adhesion difficult. Strong crystallization shrinkage can cause warpage. Dyeing is poor. Chemical smoothing is limited [Unverified: grade specific] |
| PEEK | Light blasting, machining, annealing, sterilization-compatible cleaning | Excellent chemical resistance makes chemical smoothing and dyeing hard. Medical use requires a validated route and contamination control |
| Glass- or carbon-filled grades | Blasting, machining, painting | Filler exposed at the surface, abrasive wear on tools and media, and smoothing effects are weaker [Inference] |

---

### Surface Roughness and Dimensional Impact

#### Indicative Surface Roughness by Route

| State | Typical Ra for polyamide PBF parts (indicative) |
| --- | --- |
| As built after depowdering | Roughly 10-16 µm |
| After media blasting | Roughly 6-10 µm |
| After tumbling or vibratory finishing | Roughly 4-8 µm |
| After vapor or thermal smoothing | Roughly 1-4 µm |
| After filler primer and paint | Variable, can be below 1 µm for show surfaces |

These values depend on powder, machine, layer thickness, orientation, and measurement method [Unverified: orientation only]. Surfaces facing up, down, or sideways have different as-built roughness, so the effect of finishing varies across a part.

#### Cumulative Dimensional Budget

For a surface with $n$ finishing steps, each contributing a thickness change $\Delta_i$ (negative for material removal, positive for coating):

$$\Delta_{total} = \sum_{i=1}^{n}\Delta_i$$

Tolerance-critical features need $|\Delta_{total}|$ within the allowed band, or must be protected (masked, machined last, or compensated in the nominal geometry).

| Step | Typical effect on a surface (indicative) |
| --- | --- |
| Media blasting | Slight loss, micrometres to tens of micrometres [Unverified] |
| Tumbling | Slight loss, edges round |
| Vapor or thermal smoothing | Redistribution with small net change, edges round |
| Dyeing | Small growth from moisture and dye uptake [Inference] |
| Painting and lacquering | Growth of tens of micrometres per coat [Unverified] |
| Plating | Growth of micrometres to tens of micrometres [Unverified] |
| Annealing | Small shrinkage or distortion, geometry dependent |

---

### Route Design Methodology

1. **Define the requirement.** Appearance, roughness target, watertightness, color, wear, adhesion, chemical resistance, regulatory compliance.
2. **Check material compatibility.** Confirm that each candidate step is supported for the polymer and grade.
3. **Order the steps.** Mechanical cleaning first, then smoothing, then coloring, then coating, and finally secondary operations that tolerate the earlier treatments.
4. **Allocate dimensional budget.** Compensate nominal geometry or mask critical features.
5. **Run a pilot batch.** Process test parts with coupons and measure roughness, dimensions, color, and the target functional property.
6. **Define acceptance criteria and inspection.** Include sampling plans and reference parts.
7. **Document and control.** Record equipment, parameters, material lots, and operators or program IDs for traceability.

#### Decision Guide

| Requirement | Suggested route (starting point) |
| --- | --- |
| Functional prototype, no cosmetic needs | Depowdering and light blasting |
| Uniform matte production part | Blasting, optionally followed by tumbling |
| Smooth, sealed, easy-to-clean part | Blasting, then vapor or thermal smoothing |
| Colored consumer part | Blasting, smoothing (optional), then dyeing |
| Show-quality surface | Blasting, filler primer, sanding, paint, clear coat |
| Watertight enclosure | Blasting, then smoothing or infiltration, followed by pressure or leak test |
| Metallic look, conductivity, or EMI shielding | Smoothing or sealing, activation, then plating or PVD |
| High-temperature structural part (PEEK) | Machining of critical faces, annealing, validated cleaning |
| Flexible part (TPU) | Gentle depowdering and blasting, optional smoothing, flexible coating |

---

### Example

A script combines a dimensional budget with a simple cost comparison between finishing routes for a batch of parts.

```python
# Illustrative inputs (not a validated parameter set)

# Dimensional budget for one critical surface, in micrometres (negative = material removed)
route_steps = {
    "blast": -10.0,
    "vapor_smooth": -5.0,
    "dye": +4.0,
    "paint_primer": +25.0,
    "paint_clear": +20.0,
}

def dimensional_change(steps, route):
    return sum(steps[s] for s in route)

route_a = ["blast", "dye"]
route_b = ["blast", "vapor_smooth", "dye"]
route_c = ["blast", "vapor_smooth", "paint_primer", "paint_clear"]

TOL_UM = 30.0   # allowed absolute change for this feature

for name, route in (("A blast+dye", route_a),
                    ("B blast+smooth+dye", route_b),
                    ("C blast+smooth+paint", route_c)):
    d = dimensional_change(route_steps, route)
    status = "OK" if abs(d) <= TOL_UM else "COMPENSATE"
    print(f"Route {name}: net change {d:+.1f} um, tolerance {TOL_UM:.0f} um -> {status}")

# Cost per part for a batch
N_PARTS = 100
labor_rate = 30.0   # USD per hour

route_costs = {
    "A": {"labor_min": 6, "consumables": 0.8, "equipment_hours": 0.10},
    "B": {"labor_min": 9, "consumables": 1.5, "equipment_hours": 0.20},
    "C": {"labor_min": 30, "consumables": 4.5, "equipment_hours": 0.30},
}
equipment_rate = 20.0   # USD per equipment hour

for key, c in route_costs.items():
    per_part = (c["labor_min"] / 60.0) * labor_rate + c["consumables"] + c["equipment_hours"] * equipment_rate
    print(f"Route {key}: cost per part = {per_part:.2f} USD, batch of {N_PARTS} = {per_part * N_PARTS:.0f} USD")
```

**Output**

```text
Route A blast+dye: net change -6.0 um, tolerance 30 um -> OK
Route B blast+smooth+dye: net change -11.0 um, tolerance 30 um -> OK
Route C blast+smooth+paint: net change +30.0 um, tolerance 30 um -> OK
Route A: cost per part = 5.80 USD, batch of 100 = 580 USD
Route B: cost per part = 10.00 USD, batch of 100 = 1000 USD
Route C: cost per part = 24.00 USD, batch of 100 = 2400 USD
```

Route C sits exactly at the tolerance limit in this illustration, so any variation in coating thickness would push it out of tolerance, and the nominal geometry would need compensation or the feature would need masking. All numbers are illustrative.

---

### Quality Control

| Check | Method | Purpose |
| --- | --- | --- |
| Surface roughness | Contact or optical profilometry (ISO 21920 and related) | Verify finish against specification |
| Dimensional verification | Calipers, coordinate measuring machine, 3D scanning | Confirm effect of the route on tolerances |
| Color and gloss | Colorimeter, gloss meter | Consistency between batches |
| Dye fastness | Rub, wash, or solvent tests | Verify colorfastness |
| Coating adhesion | Cross-hatch tape test (ISO 2409 or ASTM D3359), pull-off test | Ensure coating integrity |
| Leak and watertightness test | Pressure decay, water immersion | Sealed parts |
| Residual powder and contamination | Visual inspection, mass check, extractables for medical use | Cleanliness |
| Mechanical test coupons | Tensile and impact per ISO 527 or ASTM D638 | Check whether finishing changed mechanical properties |
| Moisture content | Karl Fischer, loss on drying | Pre-coating and conditioning control |

---

### Troubleshooting

| Observation | Possible cause | Typical response |
| --- | --- | --- |
| Patchy or uneven dye | Uneven surface, residual powder or oils, poor bath circulation | Blast uniformly before dyeing, improve cleaning, control bath temperature and agitation |
| Paint peels or blisters | Poor adhesion, moisture in part, low surface energy | Dry part, apply primer or surface activation, check cleaning |
| Vapor-smoothed part is sticky or shows craze marks | Excess solvent exposure or residual solvent | Reduce exposure time, extend drying, check part conditioning |
| Loss of fine detail | Aggressive blasting, smoothing, or thick coating | Reduce intensity, compensate geometry, protect fine features |
| Parts warp during dyeing or annealing | Temperature too high, uneven support | Lower temperature, support parts, review geometry |
| Plating defects or blisters | Open pores, trapped moisture or chemistry | Seal surface first, dry thoroughly, verify activation |
| Color differs between batches | Different base color, bath variation, powder age | Standardize base material and process, log bath parameters, use reference parts |
| Dimensions out of tolerance after finishing | Cumulative dimensional change not compensated | Apply dimensional budget, adjust nominal geometry, mask or machine last |
| Flexible part cracks in the coating | Rigid coating on elastomer | Use elastomer-compatible coatings |

---

### Safety and Environmental Notes

- Depowdering and blasting generate fine combustible dust. Use enclosed, grounded equipment with extraction and follow applicable standards (for example NFPA 652 and NFPA 660 in the United States or ATEX in the European Union).
- Solvents used in vapor smoothing, cleaning, and coating can be flammable, toxic, or regulated as volatile organic compounds. Use enclosed systems, ventilation, solvent recovery, and personal protective equipment according to the safety data sheet.
- Dye baths, plating chemistry, and coatings produce liquid and solid waste that requires disposal according to local regulations.
- Hot dye baths, annealing ovens, and thermal smoothing equipment present burn risk.
- Chemical and sensitization hazards from dyes, isocyanate-based paints, and plating chemistry require hazard assessments and appropriate handling.

**Conclusion**

Finishing routes turn the grainy, porous, off-white surface of an as-built powder bed polymer part into one that meets cosmetic, functional, and regulatory requirements. Mechanical finishing cleans and uniformizes the surface, chemical and thermal smoothing reduce roughness and seal pores, dyeing and painting provide color, coatings and plating add functional layers, and secondary treatments such as annealing and machining refine properties and tolerances. The order of the steps, the cumulative dimensional budget, and the compatibility of each step with the specific polymer are the main design decisions. Polyamides have the broadest set of proven routes, while TPU, PP, and PEEK need grade-specific choices. Indicative values in this reference are starting points, and validated settings on the actual material, geometry, and equipment are the authoritative values.

**Related Topics**

- Depowdering and media blasting parameters and equipment
- Vapor smoothing and thermal smoothing process control
- Dyeing chemistry and colorfastness for polyamides
- Surface roughness measurement and specification
- Metallization and functional coatings for polymer parts
- Annealing and crystallinity control in PEEK and polyamides
- Design for post-processing in powder bed fusion
- Moisture uptake and conditioning of polyamide parts
- Sterilization and regulatory considerations for medical polymer parts
- Cost modeling of post-processing in additive manufacturing
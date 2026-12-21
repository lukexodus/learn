## ABS and ASA


### Overview

ABS (acrylonitrile butadiene styrene) and ASA (acrylonitrile styrene acrylate) are styrenic thermoplastics that have long been workhorse materials for material extrusion (FFF). Compared with PLA and PETG, they offer higher heat resistance, better impact toughness, easy post-processing (especially chemical smoothing for ABS), and good machinability. Their main drawbacks are warping, the need for a heated and ideally enclosed build volume, and emissions during printing that call for ventilation.

**Key Points**

- Both are amorphous terpolymers made of a rigid styrene-acrylonitrile (SAN) matrix toughened by a dispersed rubbery phase. In ABS the rubber is polybutadiene. In ASA it is an acrylate elastomer.
- The rubber-phase difference explains the main practical contrast: ASA resists UV and weathering far better than ABS, whose unsaturated butadiene double bonds oxidize and yellow outdoors.
- Typical Tg is around 100-105 °C for both, so they hold shape well above the temperatures that soften PLA and PETG.
- Warping is driven by thermal contraction from a high Tg, so bed temperature, enclosure, and draft control dominate success.
- ABS dissolves readily in acetone, enabling vapor smoothing and solvent welding. ASA responds to acetone too, though somewhat less uniformly depending on grade.
- Print in a ventilated space. Styrene and other volatile organic compounds and ultrafine particles are released during heating.

### Polymer Chemistry and Structure

**ABS** is built from three monomers:

- **Acrylonitrile (A):** contributes chemical resistance, rigidity, and thermal stability.
- **Butadiene (B):** forms rubbery particles that absorb impact energy and give toughness.
- **Styrene (S):** contributes processability, gloss, and a rigid, easily molded matrix.

Structurally, ABS is typically a SAN copolymer matrix with polybutadiene rubber particles grafted with SAN so they bond to the matrix. When stress is applied, the rubber particles initiate crazing and shear yielding in the surrounding matrix, dissipating energy. This is the toughening mechanism.

**ASA** replaces polybutadiene with a crosslinked acrylate rubber (commonly butyl acrylate based) grafted with SAN. Acrylate rubber is saturated and lacks the reactive double bonds in butadiene, so it resists photo-oxidation, giving superior color retention and mechanical stability outdoors.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img">
<title>Phase Morphology of ABS vs ASA (svg_diagram)</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Toughened Phase Morphology: ABS vs ASA (svg_diagram)</text>
<rect x="40" y="50" width="300" height="190" fill="#DCE8F5" stroke="#444444" stroke-width="1.5" />
<circle cx="90" cy="100" r="22" fill="#2F7FD0" stroke="#1A5FA8" />
<circle cx="170" cy="140" r="26" fill="#2F7FD0" stroke="#1A5FA8" />
<circle cx="250" cy="95" r="20" fill="#2F7FD0" stroke="#1A5FA8" />
<circle cx="120" cy="200" r="24" fill="#2F7FD0" stroke="#1A5FA8" />
<circle cx="260" cy="195" r="22" fill="#2F7FD0" stroke="#1A5FA8" />
<circle cx="300" cy="140" r="14" fill="#2F7FD0" stroke="#1A5FA8" />
<text x="190" y="262" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">ABS: polybutadiene rubber in SAN matrix</text>
<rect x="380" y="50" width="300" height="190" fill="#F5E8DC" stroke="#444444" stroke-width="1.5" />
<circle cx="430" cy="105" r="22" fill="#E8964C" stroke="#B5651D" />
<circle cx="510" cy="145" r="26" fill="#E8964C" stroke="#B5651D" />
<circle cx="590" cy="100" r="20" fill="#E8964C" stroke="#B5651D" />
<circle cx="460" cy="200" r="24" fill="#E8964C" stroke="#B5651D" />
<circle cx="600" cy="195" r="22" fill="#E8964C" stroke="#B5651D" />
<circle cx="640" cy="145" r="14" fill="#E8964C" stroke="#B5651D" />
<text x="530" y="262" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">ASA: acrylate rubber in SAN matrix</text>
<text x="360" y="288" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">Schematic only; particle size and distribution are grade dependent</text>
</svg>

### Material Properties

| Property | ABS (typical filament) | ASA (typical filament) | Notes |
| --- | --- | --- | --- |
| Density | 1.03-1.08 g/cm³ | 1.05-1.08 g/cm³ | Lighter than PLA and PETG |
| Glass transition (Tg) | ~100-105 °C | ~100-105 °C | Amorphous, no sharp melt |
| Heat deflection (0.45 MPa) | ~85-100 °C | ~85-100 °C | Grade and print dependent |
| Tensile strength (printed, XY) | ~30-45 MPa | ~30-45 MPa | Strongly settings dependent |
| Tensile modulus | ~1.8-2.3 GPa | ~1.8-2.3 GPa | Moderately stiff |
| Impact resistance | High | High | Notched Izod higher than PLA |
| Mold-style shrinkage / warp tendency | High in FFF | High in FFF (similar to or slightly above ABS) | Enclosure strongly recommended |
| UV / weather resistance | Poor | Good to excellent | Key ASA advantage |
| Moisture uptake | Low (~0.2-0.4%) | Low (~0.2-0.4%) | Drying still advised |
| Coefficient of thermal expansion | ~7-10 × 10⁻⁵ K⁻¹ | ~7-10 × 10⁻⁵ K⁻¹ | Drives warping |

Values vary by manufacturer and grade; confirm against the specific technical data sheet (TDS).

### Variants and Blends

- **Standard ABS and ASA:** general-purpose grades with balanced properties.
- **Low-warp or "easy" grades:** modified formulations (often with additional copolymers or tuned rubber content) that reduce shrinkage and cracking.
- **High-flow or high-speed grades:** lower melt viscosity for faster printing.
- **ABS-PC and ASA-PC blends:** raise heat resistance and strength. They often need higher nozzle and bed temperatures.
- **Carbon-fiber or glass-fiber filled:** increase stiffness and reduce warping. They require hardened nozzles because they are abrasive.
- **Flame-retardant grades:** formulated to meet UL94 ratings. Confirm the rating applies to the printed geometry and thickness.
- **ESD-safe grades:** carbon-loaded for static dissipation in electronics handling.
- **Matte or satin ASA:** formulated to hide layer lines and reduce gloss.

### Warping and Thermal Fundamentals

Warping arises because the printed part cools from near-melt temperatures through Tg to ambient. As lower layers shrink and contract, they pull on the layers above and on the bed interface, generating stress that lifts corners.

A first-order estimate of linear contraction:

$$\Delta L = \alpha \cdot L_0 \cdot \Delta T$$

where $\alpha$ is the coefficient of linear thermal expansion, $L_0$ is the original length, and $\Delta T$ is the temperature drop.

**Example:** a 150 mm part, $\alpha = 8.5 \times 10^{-5}\ \text{K}^{-1}$, cooling from about 100 °C to 25 °C ($\Delta T = 75$ K):

$$\Delta L = (8.5 \times 10^{-5})(150)(75) \approx 0.96\ \text{mm}$$

That is about 0.64%. This is a theoretical upper bound. Real dimensional change is smaller because the bed and internal constraints restrain the part, but it is large enough to cause visible corner lift, delamination, and cracking, and it explains why shrinkage compensation is often needed for tight-tolerance parts.

Larger, flatter parts and sharp corners concentrate stress. Cooler ambient air and strong part-cooling fans accelerate temperature gradients between layers and increase the risk of warping and layer splitting.

### Emissions and Safety

Heated ABS and ASA release volatile organic compounds (including styrene, a suspected carcinogen at significant exposure levels per several health agencies) and ultrafine particles. Emission levels vary with temperature, filament formulation, and printer.

**Recommended practices:**

- Print in a ventilated area, ideally with an enclosure vented outdoors or through an appropriate filtration system.
- Use an enclosure with an activated carbon plus HEPA filter as a supplemental measure. Filtration effectiveness varies and is not a substitute for ventilation [Inference].
- Do not sleep or spend long periods in the room while printing.
- Never leave a heated enclosure unattended without appropriate thermal protection. Keep electronics and firmware thermal runaway protection enabled.
- Handle acetone with care. It is highly flammable and its vapors are hazardous in confined spaces.

### Printer and Hardware Considerations

- **Hotend:** An all-metal hotend is strongly preferred. PTFE-lined hotends are limited to roughly 240-260 °C depending on the manufacturer, and ABS/ASA often print at 235-260 °C, so check the rated limit.
- **Nozzle:** Brass is fine for unfilled grades. Use hardened steel or similar for filled variants.
- **Bed:** Capable of 95-110 °C. Many ABS/ASA profiles use 90-110 °C.
- **Enclosure:** Strongly recommended. A stable chamber temperature, commonly about 35-60 °C, reduces warping. Passive heat from the bed is often sufficient, while actively heated chambers give better results on large parts.
- **Extruder:** Direct drive or Bowden both work.
- **Cooling:** Part-cooling fan is used sparingly. Too much cooling causes delamination.
- **Frame and thermal management:** Ensure the extruder motor, heatsink, and electronics are rated for elevated chamber temperature. Heat soak can soften the filament path and cause heat creep and clogs.

### Print Tuning Workflow

```mermaid
flowchart TD
    A[Dry filament 60-80C for 4-6h] --> B[Enclose printer and preheat chamber]
    B --> C[Temperature tower: 230-260C]
    C --> D[Flow calibration: single-wall cube]
    D --> E[Cooling and fan tuning]
    E --> F[Bed adhesion: surface, brim, bed temp]
    F --> G[Warp and shrinkage compensation]
    G --> H{Print quality acceptable?}
    H -->|Corner lift or cracks| F
    H -->|Layer splitting| C
    H -->|Gaps or rough walls| D
    H -->|Yes| I[Save profile]
```

#### Step 1: Drying

ABS and ASA absorb less moisture than PETG or nylon, but wet filament still causes bubbling, popping, rough surfaces, and weaker parts. Dry at roughly 60-80 °C for 4-6 hours, staying below the temperature at which the spool softens (check the filament manufacturer's recommendation). Store with desiccant after drying.

#### Step 2: Temperature

Run a temperature tower from about 230 to 260 °C. Typical results:

- ABS: 230-250 °C
- ASA: 240-260 °C
- ABS/ASA-PC blends: 260-280 °C or higher

Higher temperature improves layer adhesion and reduces delamination but increases stringing, odor, and emissions. Choose the lowest temperature that gives strong layers.

#### Step 3: Bed temperature and chamber

Set the bed to 95-110 °C and preheat the chamber for 10-20 minutes so that the enclosure approaches a stable temperature. A cold enclosure at the start of the print causes initial warping.

#### Step 4: Flow calibration

Print a single-wall cube and measure wall thickness with calipers. Adjust the flow multiplier until the measurement matches the target extrusion width. ABS and ASA commonly land near 0.95-1.00.

#### Step 5: Cooling

- Fan at 0% for the entire print in most cases, or at most 10-30% for overhangs and small features.
- For bridges and steep overhangs, short bursts of 30-50% may help, but expect some loss of layer strength.
- For strong parts, minimize cooling and let layers bond hot.
- For small parts or fine features, reduce speed rather than increasing cooling when possible.

#### Step 6: Retraction and pressure advance

| Drive type | Distance | Speed |
| --- | --- | --- |
| Direct drive | 0.5-1.0 mm | 30-45 mm/s |
| Bowden | 3-6 mm | 30-50 mm/s |

Tune pressure advance (Klipper) or linear advance (Marlin) to sharpen corners and reduce bulging. Values are printer and hotend dependent and must be calibrated.

#### Step 7: Bed adhesion

- **Surface:** Textured or smooth PEI, glass with ABS slurry, or BuildTak-type surfaces. ABS often adheres best with a thin layer of "ABS juice" (ABS dissolved in acetone) on glass or PEI. ASA adheres well to PEI on many printers.
- **Brim:** Wide brims (5-10 mm) help prevent corner lift on large parts.
- **Mouse ears:** Small discs at corners are a useful alternative to a full brim.
- **First-layer settings:** Slow first layer (15-25 mm/s), slightly higher flow, and the first layer at or slightly above print temperature.
- **Cleaning:** Clean the surface with isopropyl alcohol before each print.

#### Step 8: Warp and shrinkage mitigation

- Keep the enclosure closed during printing.
- Avoid drafts and cold air from doors, fans, or vents.
- Reduce large flat areas where possible. Add chamfers, fillets, or rounded corners to reduce stress concentration.
- Orient parts to minimize large contact areas against the bed.
- Use a draft shield or skirt if an enclosure is not available.
- Apply scaling compensation (often 0.4-0.8% in X and Y, grade dependent) for dimensional accuracy, and calibrate with test prints.

### Example Slicer Profile

**Example**

A generic starting point for ABS on a 0.4 mm nozzle, direct drive, in a PrusaSlicer-style key-value format. Treat these values as starting points, not a validated profile.

```ini
# ABS starting profile (generic, 0.4 mm nozzle, direct drive)
filament_type = ABS
filament_diameter = 1.75
filament_density = 1.04
temperature = 245
first_layer_temperature = 250
bed_temperature = 100
first_layer_bed_temperature = 105
extrusion_multiplier = 0.97
min_fan_speed = 0
max_fan_speed = 15
bridge_fan_speed = 40
disable_fan_first_layers = 5
fan_below_layer_time = 10
retract_length = 0.7
retract_speed = 35
retract_lift = 0.0
travel_speed = 200
perimeter_speed = 45
external_perimeter_speed = 35
infill_speed = 60
first_layer_speed = 20
max_volumetric_speed = 12
layer_height = 0.2
first_layer_height = 0.25
brim_width = 6
seam_position = aligned
```

For ASA, raise the nozzle temperature by roughly 5-15 °C (for example 250-255 °C) and keep the bed near 100 °C.

Equivalent Klipper pressure advance setting (value must be calibrated per printer):

```ini
[extruder]
pressure_advance: 0.05
```

**Output**

With dry filament, a preheated enclosure, and a tuned profile, expect:

- Matte-to-satin walls with consistent line width
- Strong layer bonding with no visible splitting
- Flat bottom surfaces with minimal corner lift
- Clean overhangs with small fan assistance
- Dimensional accuracy within roughly ±0.2-0.3 mm on moderate-size parts after shrinkage compensation [Inference]

### ABS vs ASA: Practical Comparison

| Attribute | ABS | ASA |
| --- | --- | --- |
| Outdoor UV and weather resistance | Poor (yellowing, embrittlement) | Good to excellent |
| Typical nozzle temperature | 230-250 °C | 240-260 °C |
| Warping | High | High (comparable to or slightly higher) |
| Odor and emissions | Noticeable (styrene) | Noticeable, sometimes slightly lower perceived odor [Unverified] |
| Acetone smoothing | Excellent | Works, with grade-dependent uniformity |
| Layer adhesion | Good with proper enclosure | Good with proper enclosure |
| Cost | Typically lower | Typically somewhat higher |
| Best use | Indoor functional parts, automotive interior, smoothed prototypes | Outdoor housings, automotive exterior, garden and marine fixtures |

### Mechanical Design Guidance

- **Anisotropy:** Strength is lowest across layer lines (Z). Orient parts so principal loads act along filament paths.
- **Wall count and infill:** Three to four perimeters with 20-40% infill is a typical structural compromise.
- **Fillets and radii:** Add generous internal radii at corners to reduce stress concentration. Sharp corners also promote warping and cracking.
- **Wall thickness:** Keep walls uniform where possible to reduce differential cooling and internal stress.
- **Heat resistance:** Keep sustained service temperatures well below Tg (roughly under 80 °C for load-bearing parts), since creep begins before Tg.
- **Threads and inserts:** Heat-set inserts work well. Tapping printed threads is feasible, but heat-set brass inserts are generally more reliable.
- **Snap fits:** ABS and ASA tolerate snap-fit flexing better than PLA, but repeated cycling still causes fatigue.
- **Outdoors:** Choose ASA for long-term exposure. ABS may be acceptable with a UV-resistant coating.

### Chemical Resistance

- **Good resistance:** water, many dilute acids and bases, aliphatic hydrocarbons in short exposure, and many oils and greases.
- **Poor resistance:** acetone, other ketones, esters, aromatic and chlorinated solvents (which dissolve or craze the material), and some strong oxidizers.
- **Environmental stress cracking:** Contact with certain oils, cleaners, or plasticizers under residual stress can crack parts. Test in the actual service environment.

Verify compatibility for the specific chemical, concentration, temperature, and exposure time.

### Post-Processing

- **Sanding:** Both materials sand well. Progressive grits from 120 up to 800-2000 yield a smooth finish. Wet sanding limits dust and heat.
- **Acetone vapor smoothing:** ABS dissolves in acetone vapor, which melts the surface and removes layer lines to give a glossy finish. Use a sealed container with controlled exposure time and keep acetone away from ignition sources. The process softens features, rounds sharp edges, and can reduce dimensional accuracy. Hazard: acetone vapor is flammable and requires proper ventilation.
- **Acetone brush or dip smoothing:** More aggressive and harder to control than vapor.
- **Solvent welding:** Acetone or MEK-based adhesives can weld parts. ABS bonds very well this way, and ASA bonds comparably.
- **Adhesives:** Cyanoacrylate and two-part epoxy work well.
- **Painting:** Sand lightly, apply a plastic-compatible primer, and paint. ABS and ASA take paint well.
- **Vapor smoothing alternatives:** Specialized solvents such as ethyl acetate or proprietary blends are sometimes used on ASA. Results vary by grade and should be tested [Unverified].
- **Annealing:** Limited benefit for amorphous ABS and ASA. It may relieve some residual stress but risks warping.
- **Machining and drilling:** Both materials machine cleanly with sharp tools and moderate speeds.

### Troubleshooting Guide

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Corner lift or warping | Cold chamber, bed too cool, drafts, large flat areas | Preheat chamber, raise bed temperature, close enclosure, add brim or mouse ears |
| Layer splitting or cracking | Excess cooling, low temperature, drafts | Reduce or disable fan, raise nozzle temperature, stabilize chamber temperature |
| Bubbling or popping | Moisture | Dry filament, store in a dry box |
| Rough or fuzzy surface | Wet filament, excessive temperature | Dry filament, reduce temperature slightly |
| Stringing | High temperature, weak retraction | Lower temperature, tune retraction, dry filament |
| Under-extrusion | Exceeding volumetric flow, partial clog, heat creep | Reduce speed, raise temperature, check heatsink cooling |
| Heat creep or clogs | Overheated chamber, poor heatsink airflow | Increase heatsink cooling, reduce chamber temperature, avoid excessive retraction |
| Weak layer adhesion | Temperature too low, too much cooling | Raise temperature, reduce fan |
| Elephant foot | Bed too hot or first layer too squished | Raise Z offset slightly, reduce first-layer bed temperature, add chamfer |
| Part sticks too strongly | Over-squished first layer, ABS slurry too thick | Reduce slurry, raise Z offset, let bed cool before removal |
| Dimensional inaccuracy | Shrinkage | Apply scaling compensation and calibrate with test prints |
| Sagging overhangs | Insufficient cooling, high temperature | Add brief fan bursts, lower temperature, add supports |
| Yellowing outdoors (ABS) | UV degradation | Use ASA or apply a UV-resistant coating |

Behavior varies with printer, hotend, filament formulation, and environment. Use the values in this reference as starting points and verify them with calibration prints.

### Support Strategies

- **Same-material supports:** ABS and ASA bond readily to themselves. Use a Z-gap of roughly 0.2-0.3 mm and a sparse interface to ease removal.
- **Soluble supports:** HIPS dissolves in limonene and is the traditional partner for ABS on dual-extruder machines because it has similar print temperatures. ASA and ABS are also compatible with some other soluble supports. Confirm compatibility with the manufacturer.
- **Tree or organic supports:** Reduce contact area and material use.
- **Design for support-free printing:** Use 45° overhang limits, chamfers, and bridges where possible.

### Choosing Between ABS, ASA, and Alternatives

| Requirement | Suggested Choice |
| --- | --- |
| Low-cost, indoor functional parts, smoothable finish | ABS |
| Outdoor, UV-exposed parts | ASA |
| Higher heat resistance above ~100 °C | ABS-PC, ASA-PC, polycarbonate, or nylon |
| Easier printing, lower heat resistance acceptable | PETG or PLA |
| High stiffness and dimensional accuracy | PLA or filled engineering materials |
| Flexibility | TPU or TPE |
| Chemical resistance to solvents | Nylon, PP, or PETG, depending on the chemical |

**Conclusion**

ABS and ASA are durable, heat-resistant styrenic polymers well suited to functional parts that need toughness, post-processability, and service temperatures beyond what PLA and PETG tolerate. Success depends on managing thermal gradients through an enclosed, preheated chamber, minimal cooling, a hot bed with a reliable adhesion surface, and adequate ventilation for emissions. ASA is the preferred choice for outdoor use because its acrylate rubber phase resists UV and weathering, while ABS remains a cost-effective option with excellent solvent-smoothing behavior.

**Related Topics**

- Glass transition temperature and creep in amorphous polymers
- Enclosure design, chamber heating, and thermal management
- Acetone vapor smoothing safety and technique
- HIPS as a soluble support for styrenic materials
- ABS-PC and ASA-PC blends and polycarbonate printing
- Filament drying methods and humidity-controlled storage
- Pressure advance and linear advance calibration
- Emissions, ventilation, and filtration for material extrusion
- Heat-set inserts and threaded fastening in printed parts
- Hardened nozzles and filled styrenic filaments
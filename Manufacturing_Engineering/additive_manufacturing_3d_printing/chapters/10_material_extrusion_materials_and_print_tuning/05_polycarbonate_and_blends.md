## Polycarbonate and Blends


### Overview

Polycarbonate (PC) is an amorphous engineering thermoplastic prized for exceptional impact toughness, high heat resistance, dimensional stability and optical clarity. In material extrusion (FFF) it is one of the strongest and most heat-resistant materials accessible on prosumer and industrial machines without moving to PEEK, PEI or PPSU. Pure PC is demanding to print: it needs very high nozzle and bed temperatures, an enclosed and heated chamber, thorough drying and careful adhesion management. Blends (PC-ABS, PC-ASA, PC-PBT, PC-PETG and similar) trade some peak performance for easier processing.

**Key Points**

- PC is an amorphous polymer. It has no sharp melting point and softens above its glass transition temperature (Tg), typically about 140-150 °C for bisphenol-A PC.
- Typical FFF nozzle temperatures for unmodified PC are about 260-310 °C, with bed temperatures of about 100-120 °C and a heated chamber strongly recommended.
- PC is hygroscopic. Absorbed water causes bubbling, hydrolysis at melt temperature, and loss of toughness, so drying and dry storage are mandatory.
- High thermal contraction from a high Tg makes PC prone to warping, corner lift and layer splitting.
- PC-ABS and PC-ASA blends print at lower temperatures, warp less, and keep much of PC's toughness and heat resistance. Heat resistance is lower than pure PC and depends on the blend ratio.
- PC is sensitive to many solvents and to stress. Environmental stress cracking (ESC) from oils, cleaners and solvents is a major design and service concern.
- Standard PC degrades under prolonged UV exposure unless it is stabilized.
- Emissions include volatile organic compounds and, from bisphenol-A based grades at high temperature, potentially bisphenol-A and phenolic degradation products. Print in a ventilated space.

### Polymer Chemistry and Structure

**Polycarbonate** contains carbonate groups (-O-(C=O)-O-) linking aromatic units. The most common commercial grade is based on **bisphenol A (BPA)**, produced by reacting BPA with phosgene (interfacial process) or with diphenyl carbonate (melt transesterification process). The rigid, bulky bisphenol units restrict chain mobility, which is why PC has a high Tg, and the irregular, non-planar structure prevents crystallization, which gives optical clarity and low molding shrinkage.

**Structure-property relationships:**

- **Rigid aromatic backbone:** high Tg, high stiffness and high strength relative to commodity plastics.
- **Carbonate linkage:** gives toughness and polarity, but is susceptible to hydrolysis at high temperature with water present.
- **Amorphous morphology:** transparency, dimensional stability, low crystallization shrinkage, and good creep resistance below Tg.
- **Molecular weight:** higher molecular weight improves toughness and ESC resistance but raises melt viscosity. Filament grades balance this against printability. Lower-viscosity grades print more easily.

```mermaid
flowchart TD
    A["Polycarbonate family for FFF"] --> B["Neat PC (BPA-based)"]
    A --> C["PC blends"]
    A --> D["Modified and filled PC"]
    B --> B1["Transparent and opaque grades"]
    B --> B2["High-flow and standard-flow grades"]
    C --> C1["PC-ABS"]
    C --> C2["PC-ASA"]
    C --> C3["PC-PBT"]
    C --> C4["PC-PETG and PC-PET"]
    C --> C5["PC-PE or PC-TPU toughened blends"]
    D --> D1["Carbon-fiber filled PC"]
    D --> D2["Glass-fiber filled PC"]
    D --> D3["Flame-retardant PC"]
    D --> D4["ESD-safe and UV-stabilized PC"]
```

**Glass transition and heat resistance:** because PC is amorphous, heat resistance is governed by Tg and not by a melting point. A rough rule is that structural load capacity falls off sharply approaching Tg, and creep becomes significant well before it.

### Material Properties

| Property | Neat PC (filament) | PC-ABS blend | PC-ASA blend | Notes |
| --- | --- | --- | --- | --- |
| Density | ~1.19-1.22 g/cm³ | ~1.10-1.15 g/cm³ | ~1.10-1.15 g/cm³ | Denser than ABS, lighter than PETG-filled grades |
| Glass transition (Tg) | ~140-150 °C | ~105-135 °C (ratio dependent) | ~105-135 °C | Blend Tg depends on composition and phase structure |
| Heat deflection (0.45 MPa) | ~125-145 °C | ~100-125 °C | ~100-125 °C | Printed parts typically fall below molded datasheet values |
| Tensile strength (printed, XY) | ~45-70 MPa | ~35-55 MPa | ~35-55 MPa | Strongly settings dependent |
| Tensile modulus | ~2.0-2.4 GPa | ~1.8-2.3 GPa | ~1.8-2.3 GPa | Similar to ABS and PETG, higher than nylon |
| Impact resistance | Very high | High | High | Notched Izod far above PLA, PETG and ABS |
| Warp tendency in FFF | High | Moderate to high | Moderate to high | Enclosure strongly recommended |
| Moisture uptake | ~0.15-0.35% | ~0.2-0.4% | ~0.2-0.4% | Low in percentage but critical for printing |
| UV resistance | Poor unless stabilized | Poor | Fair to good | ASA component improves weathering |
| Coefficient of thermal expansion | ~6.5-7.0 × 10⁻⁵ K⁻¹ | ~7-9 × 10⁻⁵ K⁻¹ | ~7-9 × 10⁻⁵ K⁻¹ | Drives warping |

Values vary by manufacturer and grade; confirm against the specific technical data sheet (TDS). Printed values are lower than injection-molded datasheet values because of voids, interlayer interfaces and anisotropy.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img">
<title>Approximate Glass Transition Temperature by Material (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Approximate Glass Transition Temperature, Tg in °C (svg_diagram)</text>
<line x1="170" y1="60" x2="170" y2="270" stroke="#444444" stroke-width="1.5" />
<line x1="170" y1="270" x2="650" y2="270" stroke="#444444" stroke-width="1.5" />
<line x1="170" y1="270" x2="170" y2="276" stroke="#444444" />
<line x1="290" y1="270" x2="290" y2="276" stroke="#444444" />
<line x1="410" y1="270" x2="410" y2="276" stroke="#444444" />
<line x1="530" y1="270" x2="530" y2="276" stroke="#444444" />
<line x1="650" y1="270" x2="650" y2="276" stroke="#444444" />
<text x="170" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">0</text>
<text x="290" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">40</text>
<text x="410" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">80</text>
<text x="530" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">120</text>
<text x="650" y="292" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">160</text>
<text x="160" y="92" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PETG</text>
<rect x="170" y="75" width="240" height="26" fill="#9AC4F0" />
<text x="418" y="93" font-family="sans-serif" font-size="12" fill="#222222">~80</text>
<text x="160" y="136" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">ABS</text>
<rect x="170" y="119" width="315" height="26" fill="#4C9BE8" />
<text x="493" y="137" font-family="sans-serif" font-size="12" fill="#222222">~105</text>
<text x="160" y="180" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PC-ABS (typ.)</text>
<rect x="170" y="163" width="360" height="26" fill="#2F7FD0" />
<text x="538" y="181" font-family="sans-serif" font-size="12" fill="#222222">~120</text>
<text x="160" y="224" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">Neat PC</text>
<rect x="170" y="207" width="435" height="26" fill="#1A5FA8" />
<text x="613" y="225" font-family="sans-serif" font-size="12" fill="#222222">~145</text>
<text x="400" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">Approximate values; grade, blend ratio and supplier dependent</text>
</svg>

### Variants and Blends

- **Neat PC (transparent and opaque):** highest heat resistance and toughness. Transparent grades are used for light pipes, covers and lenses, but FFF prints are never optically perfect because of layer lines and internal voids.
- **PC-ABS:** the most common blend. ABS lowers processing temperature, reduces warping and cost, and improves layer adhesion in some grades. The blend keeps good impact strength but loses some heat resistance relative to neat PC.
- **PC-ASA:** like PC-ABS with better UV and weathering resistance from the acrylate rubber phase.
- **PC-PBT and PC-PET blends:** improve chemical and fuel resistance, with some loss of clarity and a more complex thermal behavior because the polyester is semicrystalline. [Inference] Exact behavior is grade dependent.
- **PC-PETG:** easier to print than neat PC with improved clarity retention; heat resistance is lower.
- **Carbon-fiber and glass-fiber filled PC:** raise stiffness, lower warping and shrinkage, and raise heat deflection. They are abrasive and need hardened nozzles. Elongation and impact toughness drop and anisotropy rises.
- **Flame-retardant PC and PC-ABS:** formulated for UL94 ratings (such as V-0). Verify that the rating applies to the printed geometry, thickness and orientation, since a datasheet rating for molded bars does not automatically transfer to printed parts.
- **ESD-safe PC:** carbon-loaded for static dissipation in electronics handling.
- **Medical or food-contact grades:** some manufacturers certify specific grades. Certification applies to the filament as supplied and does not automatically cover a printed part (see the food contact section).
- **UV-stabilized PC:** additive packages for outdoor use.

### Moisture and Drying

PC absorbs only a small percentage of water, but at melt temperature even small amounts cause two separate problems:

1. **Steam bubbles** form in the melt, causing popping, hissing, rough or foamy surfaces and silver streaks.
2. **Hydrolysis** cleaves the carbonate linkages, reducing molecular weight. Parts become brittle and weak, and the loss is permanent and cannot be reversed by drying afterward.

**Drying guidance (typical):**

- About 110-120 °C for neat PC for 4-8 hours is a common manufacturer recommendation for pellets. For filament, many manufacturers recommend lower temperatures of about 70-100 °C for 6-12 hours to avoid softening the spool. Follow the TDS and the temperature rating of the spool and dryer.
- PC-ABS and PC-ASA blends are commonly dried at about 70-90 °C for 4-8 hours.
- Use a filament dryer or convection oven with accurate temperature control. Vacuum drying is more effective but not required.
- Print from a sealed, desiccated dry box fed through a short PTFE tube, because dried PC reabsorbs moisture within hours at normal humidity.
- Store with desiccant. Roughly under 15-20% relative humidity is a common target.

**Estimating water mass in a spool:** if moisture content $u$ is defined relative to dry mass, a wet spool of mass $m_{wet}$ contains:

$$m_{water} = m_{wet} \cdot \frac{u}{1+u}$$

**Example**

A 1000 g spool at $u = 0.003$ (0.3%) contains:

$$m_{water} \approx 1000 \cdot \frac{0.003}{1.003} \approx 3.0\ \text{g}$$

That is only about 3 g of water, which is enough to cause visible print defects. The small absolute mass is why weighing is less practical for PC than for nylon and why visual and acoustic symptoms (popping, rough surface) are more useful indicators.

### Thermal Fundamentals

#### Warping and shrinkage

PC contracts as it cools from the melt through Tg to ambient. Because Tg is high, the temperature drop over which stress accumulates is large. A first-order linear contraction estimate is:

$$\Delta L = \alpha \cdot L_0 \cdot \Delta T$$

where $\alpha$ is the coefficient of linear thermal expansion, $L_0$ is the original length and $\Delta T$ is the temperature drop.

**Example**

A 150 mm PC part, $\alpha = 6.8 \times 10^{-5}\ \text{K}^{-1}$, cooling from about 145 °C to 25 °C ($\Delta T = 120$ K):

$$\Delta L = (6.8 \times 10^{-5})(150)(120) \approx 1.22\ \text{mm}$$

That is about 0.82%. This is a theoretical upper bound. The bed and the internal constraints restrain real parts, but it is large enough to cause visible corner lift, layer splitting and cracking, and it is the reason shrinkage compensation is usually needed for tight-tolerance PC parts. A heated chamber reduces the effective temperature gradient between freshly printed and already printed material, lowering internal stress.

#### Volumetric flow

The melt rate limit of the hotend caps print speed. The required volumetric flow is:

$$Q = w \cdot h \cdot v$$

where $Q$ is volumetric flow in mm³/s, $w$ is extrusion width in mm, $h$ is layer height in mm, and $v$ is print speed in mm/s.

**Example**

With $w = 0.45$ mm, $h = 0.2$ mm and $v = 50$ mm/s:

$$Q = 0.45 \times 0.2 \times 50 = 4.5\ \text{mm}^3/\text{s}$$

Neat PC has a relatively high melt viscosity, and many standard hotends print it reliably only at roughly 4-10 mm³/s [Inference, hardware dependent]. Exceeding the melt capacity causes under-extrusion, weak layers and clicking extruders.

### Printer and Hardware Considerations

- **Hotend:** An all-metal hotend rated for at least 300 °C is required for neat PC. PTFE-lined hotends are unsuitable above roughly 240-260 °C because of PTFE degradation and toxic fume release. Blends such as PC-ABS can often be printed near 250-270 °C, but check the rated limit.
- **Nozzle:** Brass is fine for unfilled grades, though copper-alloy plated nozzles and high-conductivity designs can improve heat transfer at high flow. Hardened steel, ruby-tipped or other wear-resistant nozzles are required for fiber-filled grades.
- **Heater cartridge and thermistor:** Verify they are rated for the temperature. Standard thermistors and silicone socks can fail or degrade near 280-300 °C, so check ratings.
- **Bed:** Must reach 100-120 °C. Verify that the heated bed, power supply and surface are rated for continuous use at that temperature.
- **Enclosure:** Strongly recommended for neat PC and useful for blends. A stable chamber temperature (commonly about 40-70 °C, higher with an active chamber heater) reduces warping and layer splitting.
- **Extruder and electronics:** Ensure the extruder motor, heatsink, belts, wiring and electronics are rated for the chamber temperature. Heat soak softens the filament path above the melt zone and causes heat creep and clogs.
- **Extruder drive:** Direct drive with strong grip is preferred. Neat PC filament is relatively stiff and can be brittle when dry.
- **Cooling:** The part-cooling fan is used sparingly, because heavy cooling lowers layer adhesion and increases warping.

### Print Tuning Workflow

```mermaid
flowchart TD
    A["Dry filament 70-100C for 6-12h"] --> B["Load into sealed dry box"]
    B --> C["Enclose printer and preheat chamber"]
    C --> D["Temperature tower: 255-310C by grade"]
    D --> E["Flow calibration: single-wall cube"]
    E --> F["Retraction and pressure advance tuning"]
    F --> G["Cooling: minimal fan"]
    G --> H["Bed adhesion: surface, brim, bed temperature"]
    H --> I["Warp and shrinkage compensation"]
    I --> J{"Print quality acceptable?"}
    J -->|"Bubbles or rough surface"| A
    J -->|"Corner lift or cracks"| H
    J -->|"Layer splitting"| D
    J -->|"Gaps or rough walls"| E
    J -->|"Yes"| K["Save profile"]
```

#### Step 1: Drying and storage

Dry the filament and load it into a sealed dry box before tuning. Tuning on wet filament produces misleading results, because stringing, surface quality and layer strength all depend on moisture. Hydrolysis damage is irreversible, so do not rely on drying after the fact.

#### Step 2: Temperature

Run a temperature tower across the grade's recommended window:

- Neat PC: roughly 260-310 °C
- PC-ABS and PC-ASA: roughly 245-275 °C
- PC-PBT and PC-PET blends: roughly 250-280 °C
- Filled grades: often 10-20 °C higher than the unfilled base

Evaluate layer adhesion (try snapping sections), stringing, surface quality and bridging. Choose the lowest temperature that gives strong layers. Overheating causes discoloration, yellowing, bubbling from thermal decomposition and increased emissions.

#### Step 3: Bed temperature and chamber

Set the bed to roughly 100-120 °C for neat PC and about 90-110 °C for blends. Preheat the chamber for 15-30 minutes so the enclosure approaches a stable temperature before starting. A cold enclosure at the start of the print causes initial warping.

#### Step 4: Flow calibration

Print a single-wall cube and measure wall thickness with calipers. Adjust the flow multiplier until the measurement matches the target line width. Typical values fall near 0.95-1.02. Also check that the volumetric flow stays within the hotend's capability (see the volumetric flow example above).

#### Step 5: Retraction and pressure advance

| Drive type | Distance | Speed |
| --- | --- | --- |
| Direct drive | 0.5-1.2 mm | 25-45 mm/s |
| Bowden | 3-6 mm | 30-50 mm/s |

Use moderate retraction, because excessive retraction can pull softened material into the cool zone and cause clogs. Calibrate pressure advance (Klipper) or linear advance (Marlin) to reduce corner bulging. The value is printer and hotend dependent and must be calibrated.

#### Step 6: Cooling

- Fan at 0% for most of the print and for the first 5 or more layers.
- Up to 10-30% for general printing in a warm chamber if overhangs need it, accepting some loss of layer strength.
- Short bursts of 30-60% for bridges and steep overhangs.
- Prefer reducing speed and adding supports over increasing fan for small features.

#### Step 7: Bed adhesion

PC adheres poorly to many surfaces at the temperatures involved, and warp-induced lift is the most common failure.

- **Surfaces:** PEI sheets (often with a dedicated adhesive), glass with PC-compatible adhesive, and some textured build plates. Behavior varies by surface and grade, so test first.
- **Adhesives:** Dedicated PC adhesives, PVP glue or a thin layer of dissolved PC/ABS slurry work for many users. Apply a thin, even layer.
- **Bed temperature:** about 100-120 °C for neat PC.
- **Brim:** 8-15 mm brims or mouse ears for larger parts.
- **First layer:** slow (15-25 mm/s), well squished, at or slightly above print temperature, with the fan off.
- **Release:** Allow the bed to cool before removing the part. Parts commonly release on their own at lower temperatures, and glass or flexible plates assist release.
- **Safety:** Do not touch or pry hot parts or surfaces.

#### Step 8: Supports

- Same-material supports bond very strongly to PC. Use a larger Z-gap (roughly 0.2-0.3 mm), sparse interface patterns and fewer interface layers.
- Dedicated breakaway or soluble supports are sold for some PC grades. Confirm compatibility with the support manufacturer, since print temperatures and adhesion vary.
- Designing to avoid supports (chamfers, 45° overhang limits, split parts) is usually the most reliable approach.

#### Step 9: Shrinkage compensation

Print a calibration part, measure the final dimensions after the part has cooled to ambient, and apply per-axis scale factors. If the measured linear shrinkage is $S$, scale the model by:

$$k = \frac{1}{1 - S}$$

For $S = 0.006$ (0.6%), $k \approx 1.006$, or about 100.6%. Calibrate with a test print, since shrinkage varies with grade, chamber temperature, orientation and geometry.

### Example Slicer Profile

**Example**

A generic starting point for neat PC on a 0.4 mm nozzle, direct drive, all-metal hotend, in a PrusaSlicer-style key-value format. Treat these values as starting points, not a validated profile.

```ini
# Polycarbonate starting profile (generic, 0.4 mm nozzle, direct drive)
filament_type = PC
filament_diameter = 1.75
filament_density = 1.20
temperature = 275
first_layer_temperature = 280
bed_temperature = 110
first_layer_bed_temperature = 115
extrusion_multiplier = 0.98
min_fan_speed = 0
max_fan_speed = 10
bridge_fan_speed = 40
disable_fan_first_layers = 5
fan_below_layer_time = 5
retract_length = 0.7
retract_speed = 35
retract_lift = 0.0
travel_speed = 180
perimeter_speed = 35
external_perimeter_speed = 25
infill_speed = 45
first_layer_speed = 15
max_volumetric_speed = 7
layer_height = 0.2
first_layer_height = 0.25
brim_width = 10
support_material_contact_distance = 0.25
seam_position = aligned
```

For PC-ABS or PC-ASA, a typical adjustment is a nozzle temperature of about 255-270 °C and a bed of about 95-110 °C. For fiber-filled PC, raise the nozzle temperature by roughly 10-20 °C and use a hardened nozzle.

Equivalent Klipper pressure advance setting (value must be calibrated per printer):

```ini
[extruder]
pressure_advance: 0.05
```

**Output**

With a dry spool, a preheated enclosure and a tuned profile, expect:

- Smooth, satin to glossy walls with consistent line width
- Strong, ductile layer bonding that resists snapping far better than PLA or PETG
- Flat bottoms that release from the bed after cooling
- Minimal stringing at the correct temperature and moisture state
- Dimensions that fall within the calibrated tolerance after shrinkage compensation, with accuracy of roughly ±0.2-0.3 mm on moderate-size parts [Inference]

### PC vs Blends: Practical Comparison

| Attribute | Neat PC | PC-ABS | PC-ASA | PC-PBT / PC-PET |
| --- | --- | --- | --- | --- |
| Typical nozzle temperature | 260-310 °C | 245-275 °C | 245-275 °C | 250-280 °C |
| Bed temperature | 100-120 °C | 90-110 °C | 90-110 °C | 90-110 °C |
| Heat resistance | Highest | Medium to high | Medium to high | Medium to high |
| Impact toughness | Very high | High | High | High |
| Warping | High | Moderate to high | Moderate to high | Moderate |
| Chemical resistance | Poor to fair | Fair | Fair | Better (fuels, oils) |
| UV and outdoor use | Poor unless stabilized | Poor | Fair to good | Fair |
| Clarity | Possible (transparent grades) | Opaque | Opaque | Usually opaque |
| Ease of printing | Hardest | Easier | Easier | Moderate |
| Cost | Higher | Moderate | Moderate to higher | Higher |

### Optical Clarity

Transparent PC grades can produce translucent to nearly clear parts, though FFF prints are never as optically clear as molded parts because of layer lines and internal voids.

To maximize clarity:

- Dry the filament very thoroughly, because bubbles ruin clarity.
- Print at 100% infill with a single aligned pattern to minimize voids.
- Use a slightly higher temperature and slower speeds so adjacent lines fuse.
- Use wide extrusion widths and moderate layer heights, and minimize cooling.
- Post-process by wet sanding with progressive grits and then applying a clear coat, or by vapor or flame polishing under tightly controlled and safe conditions (see post-processing).

### Mechanical Design Guidance

- **Anisotropy:** Layer lines are the weakest direction. Orient parts so principal loads act along filament paths.
- **Notch sensitivity:** PC is tough but notch-sensitive, especially after aging or ESC. Add generous fillets and avoid sharp internal corners, which also reduce warping.
- **Wall count and infill:** Three or more perimeters with 20-40% infill is a typical structural compromise.
- **Wall thickness:** Keep walls uniform to reduce differential cooling and residual stress.
- **Heat and creep:** Keep sustained service temperatures well below Tg and below the heat deflection value for the applied load. Creep begins below Tg.
- **Residual stress:** Printed PC contains frozen-in stress that makes ESC more likely. Anneal where appropriate (see post-processing).
- **Threads and inserts:** Heat-set inserts work well. Printed threads are feasible, but metal inserts are usually more reliable for repeated assembly.
- **Snap fits:** PC tolerates snap-fit flexing well, but repeated cycling and stress concentrations lead to fatigue and cracking.
- **Outdoors:** Use UV-stabilized grades or coatings. PC-ASA or ASA is often preferred for long-term outdoor exposure.
- **Impact and transparency:** PC is used for guards, lenses, covers and housings, but verify with testing whether a specific safety or ballistic claim applies. Printed parts should not be assumed to meet safety-rated impact or protective-equipment standards.

### Chemical Resistance and Environmental Stress Cracking

**Chemical resistance:**

- Generally good against water, dilute acids, aliphatic hydrocarbons and many alcohols in short exposure.
- Poor against strong bases (which hydrolyze the carbonate), ketones, esters, aromatic and chlorinated solvents, which can dissolve, swell or craze the material.
- Hot water and steam promote hydrolysis over time.

**Environmental stress cracking (ESC):** PC under tensile stress (from loading, assembly or residual print stress) can crack when exposed to certain agents, including some oils, greases, cleaners, plasticizers and adhesives that would not harm unstressed material. Cracks can initiate quickly and propagate. Mitigations are annealing, avoiding stress concentrations, choosing compatible lubricants and adhesives, and testing under real conditions.

Verify compatibility for the specific chemical, concentration, temperature, exposure time and stress state.

**Food contact:** A printed PC part is not automatically food safe. Layer lines trap bacteria and residue, and colorants, additives and nozzle contamination can all matter. Bisphenol-A leaching from BPA-based PC is a regulatory and health concern in food and drink applications. Treat printed PC as non-food-contact unless the filament manufacturer explicitly certifies the material and the part is suitably sealed.

### Post-Processing

- **Annealing:** PC is amorphous, so annealing does not raise crystallinity, but heating below Tg can relieve residual stress and reduce ESC risk. Typical practice is to heat the part slowly in a dry oven to roughly 100-120 °C (well below Tg) for 1-3 hours (grade and geometry dependent), then cool slowly in the oven. Expect some dimensional change and possible warping on thin or unsupported parts. Test on a sacrificial part first [Inference for printed parts].
- **Sanding:** Wet sand with progressive grits from about 200 up to 2000 or higher. Polishing compounds can produce a glossy surface on solid walls.
- **Solvent smoothing:** PC is attacked by many solvents (dichloromethane, certain ketones and others). These are hazardous, often toxic and difficult to control, and they can induce stress cracking. They are not recommended for casual use. Prefer mechanical finishing or coatings.
- **Flame or heat polishing:** Sometimes used on solid edges, but it is a fire and fume hazard and easily deforms parts. Not recommended without proper controls.
- **Clear coats and epoxy:** Effective for sealing layer lines and improving clarity.
- **Bonding:** Cyanoacrylate and epoxy adhesives bond PC well, and solvent welding is possible but risks crazing. Check adhesive compatibility with ESC.
- **Painting:** Lightly scuff and use a plastic-compatible primer. Some paint solvents can cause crazing on stressed parts, so test first.
- **Machining and drilling:** PC machines cleanly with sharp tools and moderate speeds. Use coolant that is compatible with PC, since some cutting fluids induce ESC.

### Troubleshooting Guide

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Popping, bubbles, foamy or silvery surface | Moisture | Dry thoroughly and print from a sealed dry box |
| Brittle, weak parts despite good settings | Hydrolysis damage or overheating | Replace degraded filament, lower temperature, avoid long hot-end dwell |
| Corner lift and warping | Cold chamber, bed too cool, drafts, high shrinkage | Preheat chamber, raise bed temperature, use brim and adhesive, reduce fan |
| Layer splitting or cracking | Excess cooling, low temperature, unstable chamber | Reduce or disable fan, raise nozzle temperature, stabilize chamber temperature |
| First layer will not stick | Wrong surface, dirty bed, low bed temperature | Use PEI or adhesive-coated glass, clean, raise bed temperature |
| Part is stuck too hard | Over-squished first layer, excessive adhesive | Raise Z offset slightly, apply less adhesive, cool the bed before removal |
| Under-extrusion at speed | Exceeding volumetric flow, partial clog, heat creep | Reduce speed or layer height, raise temperature, verify heatsink cooling |
| Clogs or heat creep | Overheated chamber, excessive retraction | Improve heatsink cooling, reduce retraction, lower chamber temperature |
| Stringing | Wet filament, temperature too high, weak retraction | Dry filament, lower temperature, tune retraction, raise travel speed |
| Yellowing or discoloration | Excess temperature or long dwell | Lower temperature, purge, avoid pauses at temperature |
| Cracks after assembly or cleaning | Environmental stress cracking | Anneal, avoid incompatible chemicals, reduce stress concentrations |
| Dimensional inaccuracy | Shrinkage | Apply scaling compensation and calibrate with test prints |
| Sagging overhangs | Insufficient cooling, high temperature | Add brief fan bursts, lower temperature, add supports |
| Nozzle wear (filled grades) | Abrasive fibers | Use a hardened nozzle and inspect it regularly |

Behavior varies with printer, hotend, filament formulation and environment. Use the values in this reference as starting points and verify them with calibration prints.

### Safety Considerations

- Heated PC releases volatile organic compounds and ultrafine particles. Emissions rise with temperature, and phenolic compounds including bisphenol-related degradation products can be released at high temperatures [Inference, grade dependent]. Print in a ventilated area, ideally with an enclosure vented outdoors or filtered appropriately. Filtration effectiveness varies and is not a substitute for ventilation.
- Never use PTFE-lined hotends at PC temperatures. PTFE decomposes above roughly 260 °C and releases fumes that are harmful to humans and fatal to birds.
- High nozzle, bed and chamber temperatures increase burn and fire risk. Keep thermal runaway protection enabled, verify that wiring, connectors and heaters are rated for the temperature, and do not leave heated enclosures unattended without appropriate safeguards.
- Allow nozzles, beds and chambers to cool before maintenance.
- Solvents used for smoothing or welding (dichloromethane, MEK and others) are toxic or flammable and require proper ventilation and protective equipment.
- Sanding or machining filled PC produces fine dust. Use wet methods or local extraction, with appropriate respiratory and eye protection.
- Dryer ovens used for filament should not be used for food, and drying temperatures should stay within the spool and dryer ratings.

### Choosing Between PC, Blends and Alternatives

| Requirement | Suggested Choice |
| --- | --- |
| Maximum toughness and heat resistance among accessible filaments | Neat PC |
| Easier printing with good toughness and heat resistance | PC-ABS |
| Outdoor exposure with good toughness | PC-ASA, ASA |
| Better fuel and oil resistance | PC-PBT, PC-PET, or nylon-based materials |
| High stiffness and low warp | CF-filled or GF-filled PC (hardened nozzle) |
| Transparent, impact-tolerant parts | Transparent PC (or PETG and PCTG if heat resistance is not needed) |
| Lower cost, easier printing | PETG, ABS, ASA |
| Higher temperature resistance beyond PC | PEI (ULTEM), PPSU, PEEK or PEKK (specialized machines) |
| Flame retardancy | Certified flame-retardant PC or PC-ABS (verify applicability to printed parts) |

**Conclusion**

Polycarbonate and its blends provide an outstanding combination of impact toughness, heat resistance and dimensional stability for material extrusion, at the price of demanding process requirements. Neat PC needs an all-metal hotend capable of high temperatures, a hot bed, a heated and enclosed chamber, dry filament and a reliable adhesion strategy, and it benefits from annealing to reduce residual stress and environmental stress cracking risk. Blends such as PC-ABS and PC-ASA lower the processing burden and warping tendency while retaining much of PC's performance, and filled grades add stiffness and dimensional stability. Success depends on keeping the filament dry throughout printing, managing thermal gradients, minimizing cooling, calibrating shrinkage and controlling emissions through ventilation.

**Related Topics**

- Glass transition temperature, creep and heat deflection of amorphous polymers
- Environmental stress cracking and residual stress in printed parts
- Filament drying methods and humidity-controlled storage
- Enclosure design, active chamber heating and extruder thermal management
- Build-surface selection and adhesion promoters for high-temperature polymers
- Pressure advance and linear advance calibration
- High-temperature hotends, thermistors and heater ratings
- ABS and ASA printing and styrenic blends
- Carbon-fiber and glass-fiber reinforced filaments and hardened nozzles
- PEI (ULTEM), PPSU, PEEK and PEKK high-performance polymers
- Emissions, ventilation and filtration for material extrusion
- Annealing and stress-relief heat treatment of printed parts
## Nylon Family Including PA6, PA66 and PA12


### Overview

Nylons are polyamides (PA), a family of semicrystalline engineering thermoplastics. They are widely used in material extrusion (FFF) for functional parts that need toughness, fatigue resistance, wear resistance, low friction, and good chemical resistance. The main family members are PA6, PA66 and PA12. PA11, PA610, PA612 and copolyamides such as PA6/66 are also common, and so are fiber-filled variants.

Nylons are tougher and more wear-resistant than PLA, PETG and ABS, but they are demanding to print. They absorb moisture readily, shrink on crystallization, warp, and adhere poorly to many build surfaces.

**Key Points**

- Polyamides contain amide linkages (-CO-NH-) in the backbone. Hydrogen bonding between chains gives high strength, toughness and melting temperature, and also makes the material hygroscopic.
- Naming follows the carbon count of the monomers. PA6 and PA12 come from a single lactam; PA66 comes from a diamine and a diacid.
- Moisture is the dominant variable. Absorbed water causes steam bubbles and hydrolysis during printing, and in finished parts it acts as a plasticizer that lowers stiffness and Tg while raising toughness.
- Lower amide density means lower moisture uptake, lower melting point and lower stiffness. Per repeat unit PA12 has the lowest amide density of the three, so it is the easiest to keep dry and the least warp-prone. PA6 and PA66 are the most hygroscopic and the stiffest and most heat-resistant.
- Crystallization shrinkage (typically 1–2% for unfilled grades) causes warping. Enclosure, hot bed, low cooling and a dedicated adhesion surface are the usual remedies.
- Fiber-filled nylons (carbon or glass) are stiffer, warp less and have better heat resistance, but need hardened nozzles.
- A dry spool does not stay dry. Unprotected nylon can reabsorb meaningful moisture within hours, so print from a sealed dry box.

### Polymer Chemistry and Nomenclature

A **polyamide** is a polymer whose repeat units are joined by amide bonds. Neighboring chains form hydrogen bonds between N-H and C=O groups, which is why nylons crystallize readily and have high melting points relative to their chain flexibility.

**Naming convention:**

- **One number (AB-type):** the number of carbon atoms in the monomer. PA6 comes from caprolactam (6 carbons). PA11 comes from 11-aminoundecanoic acid (derived from castor oil). PA12 comes from laurolactam (12 carbons).
- **Two numbers (AABB-type):** the first is the carbon count of the diamine, the second the carbon count of the diacid. PA66 is hexamethylenediamine (6) plus adipic acid (6). PA610 is hexamethylenediamine (6) plus sebacic acid (10). PA612 uses dodecanedioic acid (12).
- **Slash notation:** copolyamides such as PA6/66 combine two monomer systems. The irregularity lowers crystallinity and melting point, which tends to make printing easier and the material more flexible.

(svg_diagram)

```mermaid
flowchart TD
    A["Polyamides (Nylons)"] --> B["AB-type: single lactam or amino acid"]
    A --> C["AABB-type: diamine plus diacid"]
    A --> D["Copolyamides and blends"]
    B --> B1["PA6 from caprolactam"]
    B --> B2["PA11 from castor-oil derived monomer"]
    B --> B3["PA12 from laurolactam"]
    C --> C1["PA66 adipic acid"]
    C --> C2["PA610 sebacic acid"]
    C --> C3["PA612 dodecanedioic acid"]
    D --> D1["PA6/66 copolymers"]
    D --> D2["Fiber-filled: CF and GF"]
    D --> D3["Impact-modified and flame-retardant grades"]
```

**Crystallinity:** nylons are semicrystalline, with ordered crystalline lamellae embedded in an amorphous matrix. The degree of crystallinity can be estimated from differential scanning calorimetry (DSC) as:

$$X_c = \frac{\Delta H_m - \Delta H_{cc}}{\Delta H_m^0} \times 100\%$$

where $\Delta H_m$ is the measured melting enthalpy, $\Delta H_{cc}$ is the cold-crystallization enthalpy (if present), and $\Delta H_m^0$ is the enthalpy of a hypothetical 100% crystalline polymer. Literature values for $\Delta H_m^0$ vary considerably between sources (roughly 190–230 J/g for PA6), so crystallinity values are best used comparatively.

Crystallinity affects almost every property. Higher crystallinity raises stiffness, strength and chemical resistance but increases shrinkage and reduces toughness and transparency. Slow cooling and annealing raise crystallinity, and rapid cooling lowers it.

### Family Comparison

| Material | Monomers | Tm (approx. °C) | Tg dry (approx. °C) | Density (g/cm³) | Water uptake at saturation | Typical nozzle (°C) | Character |
| --- | --- | --- | --- | --- | --- | --- | --- |
| PA6 | Caprolactam | ~220 | ~50–60 | ~1.13 | ~9–10% | 240–270 | Tough, stiff, very hygroscopic, high warp |
| PA66 | Hexamethylenediamine + adipic acid | ~255–265 | ~60–80 | ~1.14 | ~8% | 260–290 | Highest heat resistance of the group, stiff, very hygroscopic |
| PA6/66 copolymer | Mixed | ~195–225 (ratio dependent) | ~45–60 | ~1.12–1.14 | ~7–9% | 235–260 | Easier printing, lower warp, more flexible |
| PA610 | Hexamethylenediamine + sebacic acid | ~220 | ~40–55 | ~1.07 | ~3–3.5% | 240–265 | Lower moisture than PA6/66, partly bio-based [Unverified for all grades] |
| PA612 | Hexamethylenediamine + dodecanedioic acid | ~215 | ~40–55 | ~1.06 | ~2.5–3% | 240–265 | Dimensionally stable, low moisture |
| PA11 | 11-aminoundecanoic acid | ~185–190 | ~40–50 | ~1.03 | ~1.9% | 230–260 | Ductile, low moisture, bio-based |
| PA12 | Laurolactam | ~175–180 | ~40–50 | ~1.01 | ~1.5% | 235–260 | Easiest nylon to print, lowest moisture, good dimensional stability |

All values are approximate and vary by manufacturer, grade and measurement method. Confirm them against the technical data sheet (TDS) of the specific filament.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" role="img">
<title>Approximate Saturation Water Uptake by Polyamide (svg_diagram)</title>
<rect x="0" y="0" width="720" height="320" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Approximate Saturation Water Uptake, wt% (svg_diagram)</text>
<line x1="160" y1="60" x2="160" y2="260" stroke="#444444" stroke-width="1.5" />
<line x1="160" y1="260" x2="580" y2="260" stroke="#444444" stroke-width="1.5" />
<line x1="160" y1="260" x2="160" y2="266" stroke="#444444" />
<line x1="240" y1="260" x2="240" y2="266" stroke="#444444" />
<line x1="320" y1="260" x2="320" y2="266" stroke="#444444" />
<line x1="400" y1="260" x2="400" y2="266" stroke="#444444" />
<line x1="480" y1="260" x2="480" y2="266" stroke="#444444" />
<line x1="560" y1="260" x2="560" y2="266" stroke="#444444" />
<text x="160" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">0</text>
<text x="240" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">2</text>
<text x="320" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">4</text>
<text x="400" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">6</text>
<text x="480" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">8</text>
<text x="560" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">10</text>
<text x="150" y="92" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PA6</text>
<rect x="160" y="75" width="380" height="26" fill="#1A5FA8" />
<text x="548" y="93" font-family="sans-serif" font-size="12" fill="#222222">~9.5</text>
<text x="150" y="138" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PA66</text>
<rect x="160" y="121" width="320" height="26" fill="#2F7FD0" />
<text x="488" y="139" font-family="sans-serif" font-size="12" fill="#222222">~8.0</text>
<text x="150" y="184" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PA610</text>
<rect x="160" y="167" width="132" height="26" fill="#4C9BE8" />
<text x="300" y="185" font-family="sans-serif" font-size="12" fill="#222222">~3.3</text>
<text x="150" y="230" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PA12</text>
<rect x="160" y="213" width="60" height="26" fill="#9AC4F0" />
<text x="228" y="231" font-family="sans-serif" font-size="12" fill="#222222">~1.5</text>
<text x="360" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">Approximate values for water immersion to saturation; grade dependent</text>
</svg>

### Typical Material Properties

| Property | PA6 / PA66 (unfilled, printed) | PA12 (unfilled, printed) | Notes |
| --- | --- | --- | --- |
| Tensile strength, XY (dry) | ~40–75 MPa | ~35–50 MPa | Strongly dependent on print settings and moisture state |
| Tensile modulus (dry) | ~1.5–2.8 GPa | ~1.2–1.6 GPa | Drops substantially when conditioned |
| Elongation at break | Low when dry, high (often over 50%) when conditioned | Often 20% to over 100% | Z-direction values are much lower |
| Impact toughness | Very good, improves with moisture | Very good | Better than PLA, PETG and ABS |
| Heat deflection (0.45 MPa) | Typically ~100–180 °C for molded grades [Inference for printed parts] | Typically ~90–140 °C | Filled grades are much higher |
| Wear and friction | Low friction, excellent wear resistance | Low friction | Well suited to gears, bushings, sliding parts |
| Linear shrinkage in FFF | ~1–2% | ~0.5–1.5% | Includes crystallization shrinkage |
| Coefficient of thermal expansion | ~7–10 × 10⁻⁵ K⁻¹ | ~10–12 × 10⁻⁵ K⁻¹ | Typical order of magnitude |

Printed values are well below injection-molded datasheet values because of voids, interlayer interfaces and anisotropy.

### Moisture: The Central Challenge

**Why nylons absorb water:** the polar amide groups form hydrogen bonds with water molecules. The amorphous regions absorb water, and the crystalline regions largely exclude it. Materials with more amide groups per unit chain length absorb more water. PA6 and PA66 have a high amide density, while PA11, PA12 and PA612 have a long aliphatic spacer between amide groups.

**Effects of moisture during printing:**

- Steam bubbles at the nozzle cause popping, hissing and rough, foamy surfaces.
- Water at melt temperature causes hydrolysis, which cleaves chains, lowers molecular weight and weakens parts.
- Low melt viscosity causes drooling and heavy stringing.
- Layer adhesion and surface quality both degrade.

**Effects of moisture on finished parts:**

- Water plasticizes the amorphous phase and lowers Tg, stiffness and strength while raising toughness and elongation.
- Parts swell as they absorb water, on the order of 0.2–0.3% linear change per 1% moisture for unfilled grades [Inference, grade dependent].
- Heat deflection and creep behavior change accordingly.

**Estimating the Tg shift (simplified):** the Fox equation approximates the Tg of a polymer-plasticizer mixture:

$$\frac{1}{T_g} = \frac{w_1}{T_{g,1}} + \frac{w_2}{T_{g,2}}$$

where $w_1$ and $w_2$ are the mass fractions of polymer and water, and the temperatures are in kelvin.

**Example**

Dry PA6 with $T_{g,1} \approx 323$ K (about 50 °C), water with $T_{g,2} \approx 136$ K, and 3% water by mass ($w_2 = 0.03$):

$$\frac{1}{T_g} = \frac{0.97}{323} + \frac{0.03}{136} \approx 0.003224 \quad\Rightarrow\quad T_g \approx 310\ \text{K} \approx 37\ ^\circ\text{C}$$

This is a drop of roughly 13 °C. Measured Tg drops for conditioned nylons are often larger than Fox predicts because of strong hydrogen-bond interactions, so treat this as a conservative first estimate [Inference].

**Estimating the water mass in a spool:** if moisture content $u$ is defined relative to dry mass, a wet spool of mass $m_{wet}$ contains:

$$m_{water} = m_{wet} \cdot \frac{u}{1+u}$$

For a 1000 g spool at $u = 0.03$, $m_{water} \approx 29\ \text{g}$. Weighing the spool before and after drying is a simple practical check, since the mass change approximates the water removed.

#### Drying

- Typical conditions: 70–80 °C for 8–12 hours for PA6 and PA66, and roughly 70–80 °C for 4–8 hours for PA12 and PA11. Some manufacturers specify higher temperatures or vacuum drying, so check the TDS.
- Use a filament dryer or a convection oven with accurate temperature control. A vacuum oven is more effective than a standard oven.
- Do not exceed the temperature at which the spool or filament softens.
- Print directly from a sealed dry box with a low-humidity setpoint (commonly below 15–20% relative humidity). Feed through a short PTFE tube.
- Re-dry after any extended exposure. Nylon can reabsorb significant moisture within hours.
- Store sealed with desiccant. Treat vacuum bags as a minimum and not as proof that filament is dry.

### Printer and Hardware Considerations

- **Hotend:** An all-metal hotend is required. PTFE-lined hotends are typically limited to roughly 240–260 °C depending on the manufacturer, and PA66 and many filled grades need more.
- **Nozzle:** Brass is fine for unfilled grades. Carbon-fiber and glass-fiber filled grades need hardened steel, ruby-tipped or similarly wear-resistant nozzles.
- **Extruder:** Direct drive is preferred. Nylon filament is flexible enough to buckle in long unsupported paths, so keep the filament path short and constrained.
- **Bed:** Capable of at least 90–100 °C. Many PA profiles use 70–100 °C.
- **Enclosure:** Strongly recommended for PA6 and PA66, and useful for PA12 on large parts. A stable chamber temperature (commonly about 40–70 °C, higher for filled or high-temperature grades) reduces warping.
- **Cooling:** Use a part-cooling fan sparingly (see tuning).
- **Heat management:** An enclosed chamber at elevated temperature can soften the extruder path. Verify that the extruder motor, heatsink and electronics are rated for the chamber temperature.
- **Filament handling:** Use a dry box with a low-friction feed, and avoid sharp bends that can break brittle dry filament.

### Warping and Shrinkage

Nylons warp for two reasons that add together: thermal contraction (cooling from melt through Tg to ambient) and crystallization shrinkage (volume reduction as chains pack into crystals).

A first-order thermal contraction estimate is:

$$\Delta L = \alpha \cdot L_0 \cdot \Delta T$$

Crystallization shrinkage adds on top of this, which is why measured shrinkage in FFF commonly reaches 1–2% for unfilled PA6 and PA66.

**Example**

For a 150 mm PA6 part with a measured linear shrinkage $S = 0.015$ (1.5%), the final length is $L = L_0(1 - S) = 147.75$ mm, a loss of 2.25 mm. To print a part that ends up at 150 mm, scale the model by:

$$k = \frac{1}{1 - S} = \frac{1}{0.985} \approx 1.0152$$

That is about 101.5%. Calibrate with a test print, since shrinkage varies with grade, chamber temperature, orientation and geometry.

**Mitigation:**

- Preheat the chamber and keep the enclosure closed.
- Use a hot bed, a wide brim or mouse ears, and a nylon-specific adhesion surface.
- Minimize part cooling so layers stay warm.
- Add chamfers, fillets and rounded corners, and avoid large flat bottom areas where possible.
- Choose lower-shrinkage materials (PA12, PA11, copolyamides, or filled grades) for large parts.
- Orient parts to reduce long, thin, flat footprints.

### Print Tuning Workflow

```mermaid
flowchart TD
    A["Dry filament 70-80C for 8-12h"] --> B["Load into sealed dry box"]
    B --> C["Enclose printer and preheat chamber"]
    C --> D["Temperature tower: 240-290C by grade"]
    D --> E["Flow calibration: single-wall cube"]
    E --> F["Retraction and pressure advance tuning"]
    F --> G["Cooling: minimal fan"]
    G --> H["Bed adhesion: surface, brim, bed temperature"]
    H --> I["Shrinkage calibration and scaling"]
    I --> J{"Print quality acceptable?"}
    J -->|"Bubbles or rough surface"| A
    J -->|"Corner lift"| H
    J -->|"Weak layers"| D
    J -->|"Gaps or rough walls"| E
    J -->|"Yes"| K["Save profile"]
```

#### Step 1: Drying and storage

Dry the filament and load it into a sealed dry box before tuning. Any tuning done on wet filament produces misleading results, because stringing, surface quality and layer strength all depend on moisture.

#### Step 2: Temperature

Run a temperature tower across the grade's recommended window:

- PA12 and PA11: roughly 235–260 °C
- PA6: roughly 240–270 °C
- PA66: roughly 260–290 °C
- Copolyamides (PA6/66): roughly 235–260 °C
- Filled grades: often 10–20 °C higher than the unfilled base

Evaluate layer adhesion (try snapping sections), stringing, surface quality and bridging. Choose the lowest temperature that gives strong layers. Overheating causes drooling, discoloration and thermal degradation.

#### Step 3: Flow calibration

Print a single-wall cube and measure wall thickness with calipers. Adjust the flow multiplier until it matches the target line width. Typical values fall near 0.95–1.02. Also check that the volumetric flow stays within the hotend's capability:

$$Q = w \cdot h \cdot v$$

where $Q$ is volumetric flow in mm³/s, $w$ is extrusion width in mm, $h$ is layer height in mm, and $v$ is print speed in mm/s. Many nylons are commonly printed in roughly the 8–14 mm³/s range on standard hotends, but this is hardware dependent [Inference]. Exceeding the melt capacity causes under-extrusion and weak layers.

#### Step 4: Retraction and pressure advance

Nylon melts to a low-viscosity fluid and oozes easily.

| Drive type | Distance | Speed |
| --- | --- | --- |
| Direct drive | 0.5–1.5 mm | 25–45 mm/s |
| Bowden | 3–6 mm | 30–50 mm/s |

Use moderate retraction, because excessive retraction can pull molten material into the cool zone and cause clogs. Combine it with dry filament, a slightly lower temperature, fast travel moves and wipe features. Calibrate pressure advance (Klipper) or linear advance (Marlin) to reduce corner bulging. The values are printer and hotend dependent.

#### Step 5: Cooling

- Fan at 0% for the first 3–5 layers.
- About 0–20% for general printing, because heavy cooling lowers layer adhesion and increases warping.
- Short bursts of 30–60% for bridges and steep overhangs, accepting some local loss of strength.
- Prefer reducing speed to increasing fan for small features.

Because nylon crystallizes as it cools, slow cooling favors higher crystallinity and better layer bonding, while fast cooling favors dimensional stability against warping in some geometries. The practical compromise is a warm chamber with minimal fan.

#### Step 6: Bed adhesion

Nylons adhere poorly to many standard surfaces, and warp-induced lift is the most common failure.

- **Surfaces:** Garolite (G10 or FR4) is a long-established nylon surface. PEI with a dedicated adhesive layer also works. Nylon-specific adhesives (often polyvinylpyrrolidone-based) or a thin layer of PVP glue stick improve adhesion, and they release as the bed cools. Bonding behavior varies by surface and grade, so test first.
- **Bed temperature:** about 70–100 °C depending on the grade (PA12 toward the lower end, PA66 toward the upper end).
- **Brim:** 8–15 mm brims or mouse ears for larger parts.
- **First layer:** slow (15–25 mm/s), well squished, at or slightly above print temperature, with the fan off.
- **Cleaning and refreshing:** Clean the surface and re-apply adhesive as needed.
- **Release:** Allow the bed to cool before removing the part. Parts commonly release on their own at lower temperatures.

#### Step 7: Supports

- Same-material supports bond strongly. Use a larger Z-gap (about 0.2–0.3 mm) and a sparse interface.
- Some filament manufacturers offer dedicated breakaway supports for nylon.
- Soluble supports can be used on some machines, but thermal and adhesion compatibility varies by grade. Confirm with the support manufacturer.
- Designing to avoid supports (chamfers, 45° overhang limits, split parts) is usually the most reliable approach.

#### Step 8: Shrinkage compensation

Print a calibration part, measure the final dimensions after the part reaches equilibrium (dry and cooled), and apply per-axis scale factors. Remember that dimensions change again as the part absorbs moisture in service.

### Example Slicer Profile

**Example**

A generic starting point for a PA6/PA66-type nylon on a 0.4 mm brass nozzle with direct drive, in a PrusaSlicer-style key-value format. Treat these values as starting points, not a validated profile.

```ini
# Nylon (PA6/PA66 type) starting profile (generic, 0.4 mm nozzle, direct drive)
filament_type = PA
filament_diameter = 1.75
filament_density = 1.14
temperature = 260
first_layer_temperature = 265
bed_temperature = 85
first_layer_bed_temperature = 90
extrusion_multiplier = 0.98
min_fan_speed = 0
max_fan_speed = 20
bridge_fan_speed = 50
disable_fan_first_layers = 5
fan_below_layer_time = 5
retract_length = 0.8
retract_speed = 35
retract_lift = 0.0
travel_speed = 180
perimeter_speed = 40
external_perimeter_speed = 30
infill_speed = 50
first_layer_speed = 20
max_volumetric_speed = 10
layer_height = 0.2
first_layer_height = 0.25
brim_width = 8
support_material_contact_distance = 0.25
seam_position = aligned
```

For PA12, a typical adjustment is a nozzle temperature of about 245–255 °C, a bed of about 70–85 °C, a smaller brim, and a lighter chamber heat requirement. For PA66, raise the nozzle temperature toward 275–290 °C and use a hotter bed and chamber.

Equivalent Klipper pressure advance setting (value must be calibrated per printer):

```ini
[extruder]
pressure_advance: 0.05
```

**Output**

With a dry spool, a preheated enclosure and a tuned profile, expect:

- A satin to matte surface with consistent line width
- Strong, ductile layer bonding that resists snapping better than PLA or ABS
- Flat bottoms that release from the bed after cooling
- Minimal stringing (fine hairs may remain on long travels)
- Dimensions that fall within the calibrated tolerance after shrinkage compensation, but change as the part equilibrates with ambient humidity [Inference]

### Fiber-Filled and Modified Nylons

| Variant | Effect | Considerations |
| --- | --- | --- |
| Carbon-fiber filled (PA6-CF, PA12-CF, PA66-CF) | Higher stiffness, lower warping and shrinkage, higher heat deflection, matte finish | Abrasive, needs a hardened nozzle. Reduced elongation and impact toughness. Anisotropy increases. |
| Glass-fiber filled (PA-GF) | Higher stiffness and heat resistance, good dimensional stability | Very abrasive. Rougher surface. Needs a hardened nozzle. |
| Impact-modified | Higher toughness | Slightly lower stiffness |
| Flame-retardant | Meets flammability ratings in the rated configuration | Verify the rating applies to the printed geometry and thickness |
| Copolyamide blends | Lower melting point, easier printing, more flexible | Lower heat resistance and stiffness |

Fiber-filled nylons absorb less water by volume than unfilled grades, but the nylon matrix still needs drying. Fibers align with the extrusion direction, so mechanical properties become strongly directional. Wear and dust hazards increase when sanding filled materials (see safety).

### Mechanical Design Guidance

- **Anisotropy:** Layer lines are the weakest direction. Orient parts so that principal loads act along filament paths.
- **Conditioning state:** Design for the moisture state the part will have in service. Dry-as-printed parts are stiffer and more brittle, while conditioned parts are tougher and more flexible. Test parts in their expected service state.
- **Dimensional change:** Parts swell with absorbed moisture. Allow for this in tight-tolerance fits, and consider PA12, PA11, PA612 or filled grades where dimensional stability matters.
- **Wall thickness and geometry:** Keep walls uniform, add generous fillets, and avoid large flat areas to limit warping.
- **Perimeters and infill:** Three or more perimeters with 20–40% infill is a typical structural compromise.
- **Wear and friction:** Nylon makes good gears, bushings, hinges and sliding surfaces because of its low friction and high wear resistance. Verify with testing for the specific load and speed.
- **Snap fits and living hinges:** Nylon tolerates repeated flexing far better than PLA and ABS, especially when conditioned. Orient layers along the bending direction.
- **Threads and inserts:** Heat-set inserts work well. Printed threads are feasible, but metal inserts are usually more reliable for repeated assembly.
- **Heat and creep:** Keep sustained service temperatures well below the relevant heat deflection value and consider creep under sustained load. Moisture lowers Tg and therefore heat resistance in the conditioned state.
- **Outdoors:** Unprotected nylon degrades under UV and absorbs moisture. Use UV-stabilized grades or coatings for long-term outdoor use, or consider ASA or other materials.

### Chemical Resistance and Food Contact

**Chemical resistance:**

- Generally good against oils, greases, fuels, many hydrocarbons, and many alkalis.
- Poor against strong acids, oxidizing agents, phenols, formic acid, and some metal-salt solutions. PA6 and PA66 are susceptible to stress cracking from certain salt solutions such as zinc chloride and calcium chloride, while PA11 and PA12 are generally more resistant.
- Hot water and steam promote hydrolysis over time.

Verify compatibility for the specific chemical, concentration, temperature and exposure time.

**Food contact:** A printed nylon part is not automatically food safe. Layer lines trap bacteria and residue, and colorants, additives and nozzle contamination can all matter. Treat printed nylon as non-food-contact unless the filament manufacturer explicitly certifies the material and the part is suitably sealed.

### Post-Processing

- **Annealing:** Because nylon is semicrystalline, annealing can raise crystallinity, relieve internal stress, improve dimensional stability and increase strength and heat resistance. Typical practice is to heat the part gradually in a dry oven at roughly 80–120 °C for 1–4 hours (grade dependent), often packing the part in salt or sand to limit distortion, then cooling slowly. Expect some shrinkage and possible yellowing. Test on a sacrificial part first [Inference for printed parts].
- **Conditioning:** Parts can be humidified to reach their toughness plateau faster, for example by soaking in warm water, followed by equilibration. This changes dimensions and mechanical behavior, so characterize parts in the state they will be used [Inference].
- **Dyeing:** Nylon accepts acid and disperse dyes well, making it popular for dyed parts. Results vary by grade and surface condition.
- **Sanding and finishing:** Sand wet with progressive grits. Nylon is tough and can gum under heat. Bead blasting and tumbling are effective.
- **Smoothing:** Solvents that dissolve nylon (such as formic acid and phenolics) are hazardous and are not recommended for hobby use. Prefer mechanical finishing or coatings.
- **Bonding:** Epoxy and polyurethane adhesives work after surface roughening, and cyanoacrylate gives mixed results depending on grade. PA12 and PA11 have lower surface energy and can be harder to bond. Mechanical fastening, heat-set inserts and ultrasonic welding are common alternatives.
- **Painting:** Roughen the surface and use an adhesion-promoting primer for plastics.
- **Machining:** Nylon machines cleanly with sharp tools, but parts change size with moisture, so machine in the intended service state when tolerances are tight.

### Troubleshooting Guide

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Popping, bubbles, foamy or rough surface | Moisture | Dry thoroughly and print from a sealed dry box |
| Heavy stringing and drooling | Wet filament, temperature too high, weak retraction | Dry filament, lower temperature, tune retraction, raise travel speed |
| Corner lift and warping | Cold chamber, bed too cool, high shrinkage, drafts, wrong surface | Preheat chamber, raise bed temperature, use brim and a nylon-compatible surface, reduce fan |
| First layer will not stick | Wrong surface, dirty bed, low bed temperature | Use Garolite or PEI with adhesive, clean, raise bed temperature |
| Part is stuck too hard | Over-squished first layer, excessive adhesive | Raise Z offset slightly, apply less adhesive, cool the bed before removal |
| Weak or delaminating layers | Temperature too low, excessive cooling, wet filament | Raise temperature, reduce fan, dry filament |
| Under-extrusion | Exceeding volumetric flow, partial clog, heat creep | Reduce speed, raise temperature, check cooling of the heatsink |
| Clogs or heat creep | Overheated chamber, excessive retraction | Improve heatsink cooling, reduce retraction, lower chamber temperature |
| Discolored or burnt filament | Excessive temperature or long hot-end dwell | Lower temperature, purge, avoid long pauses at temperature |
| Dimensional inaccuracy | Shrinkage and moisture effects | Calibrate scaling, print in a stable chamber, condition parts before measuring |
| Brittle dry-printed parts | Dry-as-printed state | Allow parts to condition, or use conditioned test data for design |
| Filament snaps in the feed path | Dry brittle filament and sharp bends | Use a smooth, short path and larger-radius guides |
| Nozzle wear (filled grades) | Abrasive fibers | Use a hardened nozzle and inspect it regularly |
| Warped thin parts after annealing | Uneven heating or cooling | Support in salt or sand, heat and cool slowly |

Behavior varies with printer, hotend, filament formulation and environment. Use the values in this reference as starting points and verify them with calibration prints.

### Safety Considerations

- Heated nylon releases fumes, which for PA6 include caprolactam monomer. Print in a ventilated space, ideally with an enclosure vented or filtered appropriately. Filtration effectiveness varies and is not a substitute for ventilation [Inference].
- Higher nozzle and chamber temperatures increase emissions and thermal hazards. Keep thermal runaway protection enabled and do not leave heated enclosures unattended without appropriate safeguards.
- Hot nozzles, hot beds and heated chambers cause burns. Allow them to cool before maintenance.
- Sanding or machining fiber-filled nylon produces fine dust. Use wet methods or local extraction, with appropriate respiratory and eye protection.
- Dryer ovens used for filament should not be used for food, and drying temperatures should stay within the spool's and the dryer's ratings.

### Choosing Within the Nylon Family and Beyond

| Requirement | Suggested Choice |
| --- | --- |
| Easiest nylon to print, low moisture, good dimensional stability | PA12 |
| Ductility and toughness with low moisture, bio-based option | PA11 |
| Highest stiffness and heat resistance among unfilled nylons | PA66 |
| General toughness, cost-effective | PA6 |
| Easier printing and lower warping than PA6 or PA66 | PA6/66 copolymer |
| Lower moisture sensitivity than PA6 or PA66 with good stiffness | PA610 or PA612 |
| High stiffness, low warp, higher heat deflection | CF-filled or GF-filled nylon (hardened nozzle) |
| Outdoor, UV-exposed parts | ASA, or UV-stabilized nylon |
| Lowest-effort functional printing | PETG |
| Higher temperature resistance beyond nylon | Polycarbonate, PPA, or other high-performance materials |

**Conclusion**

The nylon family offers an excellent balance of toughness, fatigue resistance, wear resistance and chemical resistance for material extrusion, with substantial variation between members. PA6 and PA66 deliver stiffness and heat resistance but are highly hygroscopic and warp-prone. PA12 and PA11 are easier to print and dimensionally more stable. Copolyamides and fiber-filled grades extend the family toward easier processing or higher stiffness. Success depends mainly on keeping the filament dry throughout printing, using an enclosed and preheated chamber, minimizing cooling, choosing a reliable adhesion surface, and calibrating shrinkage. Because absorbed water changes stiffness, toughness, Tg and dimensions, parts should be designed and tested in the moisture state they will see in service.

**Related Topics**

- Semicrystalline polymer behavior: crystallization kinetics, DSC and annealing
- Glass transition temperature and plasticization by water
- Filament drying methods, vacuum drying and humidity-controlled storage
- Build-surface selection: Garolite, PEI and adhesive release layers
- Enclosure design, chamber heating and extruder thermal management
- Pressure advance and linear advance calibration
- Hardened nozzles and abrasive filament handling
- Carbon-fiber and glass-fiber reinforced filaments and anisotropy
- Polypropylene, PPA and other high-performance engineering polymers
- Heat-set inserts and fastening in printed parts
- Powder-bed polyamide processes (PA12 and PA11 in SLS and MJF) compared with FFF
- Emissions, ventilation and filtration for material extrusion
## PETG and Copolyesters


### Overview

PETG and its related copolyesters are among the most widely used engineering-grade filaments for fused filament fabrication (FFF, also called material extrusion). They sit between PLA (easy to print, brittle, low heat resistance) and ABS/ASA/polycarbonate (stronger and more heat-resistant, but warp-prone and enclosure-dependent). The family is valued for:

- Good layer adhesion and toughness
- Low warping without a heated enclosure
- Useful chemical resistance
- Optional optical clarity
- Low odor and minimal emissions compared with styrenics

**Key Points**

- PETG is glycol-modified polyethylene terephthalate. The modification makes it amorphous (non-crystallizing), which is why it prints clear, shrinks little, and bonds well between layers.
- Copolyesters such as PCTG, PETT, CPE-type blends, and Tritan-type materials extend the family toward higher toughness, higher heat resistance, or greater clarity.
- Main print challenges: stringing, nozzle blobs, over-adhesion to smooth build surfaces, moisture sensitivity, and strong support-to-part bonding.
- Typical tuning order: dry the filament, set the temperature window, calibrate flow, tune retraction and pressure advance, set cooling, then adjust the first layer and supports.

### Polymer Chemistry and Structure

**Polyethylene terephthalate (PET)** is made from terephthalic acid (TPA) and ethylene glycol (EG). Its regular chains pack into crystalline regions, making it semicrystalline: strong, but prone to crystallization-driven shrinkage, opacity, and warping when printed.

**PETG** replaces part of the EG with **1,4-cyclohexanedimethanol (CHDM)**, a bulky, non-planar diol. The "G" means glycol-modified. The bulky CHDM units disrupt chain regularity, so the polymer cannot crystallize under normal processing. The result is an amorphous thermoplastic. Commonly cited commercial PETG grades use roughly 30–40 mol% CHDM in the diol fraction, but exact compositions are proprietary and vary by supplier.

Amorphous behavior has practical consequences:

- **Glass transition temperature (Tg):** the temperature range where the polymer changes from rigid and glassy to soft and rubbery. For amorphous polymers it governs heat resistance, since there is no crystalline melting point to rely on.
- **Transparency:** with no crystalline domains to scatter light, natural PETG can be water-clear.
- **Low shrinkage:** there is no crystallization shrinkage, only thermal contraction.
- **No benefit from annealing:** unlike semicrystalline polymers, annealing does not meaningfully raise crystallinity or heat resistance.

### The Copolyester Family

| Material | Chemistry / Concept | Typical Tg (approx.) | Typical Nozzle (°C) | Characteristics |
| --- | --- | --- | --- | --- |
| PETG | TPA + EG/CHDM (glycol-modified PET) | 70–85 | 230–250 | Balanced strength, easy to print, some stringing |
| PCTG | CHDM-rich glycol-modified poly(cyclohexylenedimethylene terephthalate) | 80–90 | 240–260 | Better impact toughness, slightly higher heat resistance, clarity |
| PCTA | Acid-modified PCT (e.g., isophthalic acid) | Varies | Varies | Clear, chemically resistant (less common as filament) |
| PETT (e.g., t-glase type) | PET-family copolymer; exact composition [Unverified] | Varies | 230–250 | Very clear, flexible, low-odor |
| Tritan-type copolyester | Copolyester incorporating TMCD alongside CHDM | ~100–110 | 250–270 | Higher heat resistance and toughness, BPA-free marketing, may favor enclosure or draft shielding |
| CPE / Amphora-type | Eastman-derived copolyester blends for FFF | Varies | 240–270 | Tuned for low warp, toughness, and chemical resistance |

Values are approximate and vary by manufacturer and grade. Always confirm against the specific technical data sheet (TDS).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" role="img">
<title>Approximate Glass Transition Temperature by Material (svg_diagram)</title>
<rect x="0" y="0" width="720" height="320" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Approximate Glass Transition Temperature, Tg in °C (svg_diagram)</text>
<line x1="160" y1="60" x2="160" y2="260" stroke="#444444" stroke-width="1.5" />
<line x1="160" y1="260" x2="640" y2="260" stroke="#444444" stroke-width="1.5" />
<line x1="160" y1="260" x2="160" y2="266" stroke="#444444" />
<line x1="280" y1="260" x2="280" y2="266" stroke="#444444" />
<line x1="400" y1="260" x2="400" y2="266" stroke="#444444" />
<line x1="520" y1="260" x2="520" y2="266" stroke="#444444" />
<line x1="640" y1="260" x2="640" y2="266" stroke="#444444" />
<text x="160" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">0</text>
<text x="280" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">30</text>
<text x="400" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">60</text>
<text x="520" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">90</text>
<text x="640" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">120</text>
<text x="150" y="95" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PETG</text>
<rect x="160" y="78" width="320" height="26" fill="#4C9BE8" />
<text x="488" y="96" font-family="sans-serif" font-size="12" fill="#222222">~80</text>
<text x="150" y="141" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PCTG</text>
<rect x="160" y="124" width="348" height="26" fill="#2F7FD0" />
<text x="516" y="142" font-family="sans-serif" font-size="12" fill="#222222">~87</text>
<text x="150" y="187" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">ABS (reference)</text>
<rect x="160" y="170" width="420" height="26" fill="#9AA5B1" />
<text x="588" y="188" font-family="sans-serif" font-size="12" fill="#222222">~105</text>
<text x="150" y="233" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">Tritan-type</text>
<rect x="160" y="216" width="432" height="26" fill="#1A5FA8" />
<text x="600" y="234" font-family="sans-serif" font-size="12" fill="#222222">~108</text>
<text x="360" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">Approximate values; grade and supplier dependent</text>
</svg>

### Typical Material Properties

| Property | Typical PETG Filament Range | Notes |
| --- | --- | --- |
| Density | 1.23–1.29 g/cm³ | Slightly denser than PLA's ~1.24 for some grades |
| Tg | 70–85 °C | Defines practical service ceiling |
| Heat deflection (0.45 MPa) | ~65–75 °C | Creep under load begins well below Tg |
| Tensile strength (printed, XY) | ~30–50 MPa | Strongly dependent on print settings |
| Tensile modulus | ~1.1–2.1 GPa | Lower stiffness than PLA |
| Elongation at break | Molded: often >100%; printed: far lower | Z-direction values are much lower than XY |
| Moisture uptake | Low-to-moderate (roughly 0.1–0.3% equilibrium) | Enough to degrade print quality |
| Coefficient of thermal expansion | ~6–7 × 10⁻⁵ K⁻¹ | Typical |

**Strengths relative to PLA:** better impact resistance, more ductile failure, better chemical resistance, higher heat resistance, and good layer adhesion.

**Weaknesses relative to PLA:** lower stiffness, more stringing, creep under sustained load, soft surface that scratches, and a tendency to bond to supports and smooth beds.

### Thermal and Flow Fundamentals

#### Volumetric flow limit

Filament is limited by how fast the hotend can melt it. The required volumetric flow for a printed line is:

$$Q = w \cdot h \cdot v$$

where $Q$ is volumetric flow in mm³/s, $w$ is extrusion width in mm, $h$ is layer height in mm, and $v$ is print speed in mm/s.

For PETG on a standard hotend, flow limits of roughly 8–12 mm³/s are commonly reported, with high-flow hotends exceeding that. This is hardware dependent [Inference]. Flow at or above the limit causes under-extrusion, gaps, and weak layers.

#### Thermal contraction

Amorphous polymers contract as they cool from Tg to ambient. A first-order estimate of linear contraction is:

$$\Delta L = \alpha \cdot L_0 \cdot \Delta T$$

**Example:** a 200 mm part, $\alpha = 6.8 \times 10^{-5}\ \text{K}^{-1}$, cooling from roughly 80 °C to 25 °C ($\Delta T = 55$ K):

$$\Delta L = (6.8 \times 10^{-5})(200)(55) \approx 0.75\ \text{mm}$$

That is about 0.37%, which is consistent with the low shrinkage typically observed for PETG. This is a theoretical upper bound. Real parts are partly restrained by the bed and by internal stress, so actual dimensional change differs.

### Moisture and Drying

Polyesters undergo **hydrolysis** at melt temperatures. Absorbed water vapor causes bubbling and steam pops, and can reduce molecular weight, which reduces strength.

**Symptoms of wet PETG:**

- Crackling or popping at the nozzle
- Excessive stringing and wispy hairs
- Rough, matte, or fuzzy surfaces
- Bubbles in the extrudate
- Brittle or weak parts

**Drying guidance (typical):**

- 60–65 °C for 4–6 hours in a filament dryer or convection oven (check the TDS).
- Stay below the point where the spool softens. Spool deformation can begin near 70 °C.
- Store in a sealed container with desiccant. Roughly below 20% relative humidity is a common target.
- Print directly from a dry box for large or critical parts.

### Printer and Hardware Considerations

- **Nozzle:** Brass is fine for unfilled PETG. Hardened steel or other wear-resistant nozzles are needed only for filled variants (carbon fiber, glass fiber).
- **Hotend:** An all-metal hotend or a PTFE-lined hotend run within its limit (~240–250 °C, depending on the manufacturer) both work. Higher-temperature copolyesters (250–270 °C) require an all-metal path.
- **Extruder:** Direct drive makes retraction tuning easier. Bowden setups work but need longer retraction and more careful tuning.
- **Bed:** Heated to roughly 70–85 °C. Surface choice matters (see below).
- **Enclosure:** Not required for PETG. For Tritan-type and other higher-Tg copolyesters, draft shielding or a warm enclosure can help, but avoid overheating the enclosure. Heat soak can cause extruder-path softening.
- **Part cooling:** A good part-cooling duct is useful because PETG needs moderate cooling for overhangs but suffers weaker layers under heavy cooling.

### Print Tuning Workflow

```mermaid
flowchart TD
    A[Dry filament 60-65C for 4-6h] --> B[Temperature tower: 230-250C]
    B --> C[Flow calibration: single-wall cube]
    C --> D[Retraction and pressure advance tuning]
    D --> E[Cooling: fan ramp and overhang test]
    E --> F[First layer: Z offset, bed surface, release layer]
    F --> G[Support Z gap and interface tuning]
    G --> H{Print quality acceptable?}
    H -->|Stringing or blobs| D
    H -->|Weak layers| B
    H -->|Gaps or rough walls| C
    H -->|Yes| I[Save profile]
```

#### Step 1: Temperature

Run a temperature tower between 230 and 250 °C (extending to 260 °C for PCTG and higher for Tritan-type grades). Evaluate:

- Layer adhesion (try to split or snap sections)
- Stringing amount
- Surface gloss and clarity
- Bridging and overhang quality

Higher temperature improves layer bonding and gloss but increases stringing and ooze. Lower temperature reduces stringing but can leave weak layers. Choose the lowest temperature that gives acceptable layer strength.

#### Step 2: Flow and extrusion multiplier

PETG often looks over-extruded at nominal flow because of its relatively low melt viscosity and tendency to ooze. Typical flow multipliers land around 0.93–0.98. Calibrate by printing a single-wall cube, measuring wall thickness with calipers, and adjusting until it matches the target line width.

#### Step 3: Retraction and pressure advance

**Pressure advance (PA)** (Klipper, also available as linear advance in Marlin and equivalent features in some slicers) compensates for the elasticity and compressibility of molten filament in the melt zone. It reduces bulging at corners and blobs at starts and stops.

Typical retraction starting points:

| Drive type | Distance | Speed |
| --- | --- | --- |
| Direct drive | 0.4–1.0 mm | 25–40 mm/s |
| Bowden | 3–6 mm | 30–50 mm/s |

Avoid excessive retraction. It can cause heat creep and clogs, and PETG is prone to stringing even when retraction is generous. Combine moderate retraction with a temperature reduction, a faster travel speed, and dry filament.

#### Step 4: Cooling

- Fan at 0% for the first 1–3 layers to promote adhesion.
- Roughly 30–50% for general walls and infill.
- Raise to 70–100% for bridges and steep overhangs, accepting a loss of layer strength in those regions.
- For mechanical parts, favor lower fan and higher temperature for stronger layers.
- For appearance parts, favor higher fan and slower speeds for cleaner overhangs.

#### Step 5: First layer and bed adhesion

PETG can bond **too well** to smooth PEI and glass. Pulling a part off can tear chunks from the build surface.

**Practical remedies:**

- Use a textured PEI sheet (parts release more cleanly and the underside gets a matte texture).
- Apply a thin glue-stick layer (PVA) as a release agent on smooth PEI or glass.
- Raise the nozzle slightly (increase Z offset) so the first layer is gently pressed rather than squished.
- Use a first layer temperature near the print temperature and a bed temperature of 70–85 °C.
- Let the bed cool before removal; parts often release spontaneously as the surface contracts.

#### Step 6: Nozzle blobs and zits

PETG tends to accumulate on the nozzle and then deposit as blobs. Mitigation:

- Enable coasting or wipe-on-retract only if the firmware behaves well with them.
- Move the seam to an inconspicuous location, or use a randomized or aligned seam as appropriate.
- Use Z-hop sparingly. It can reduce nozzle drag but also produces strings.
- Keep the nozzle clean. Wipe residue while it is hot (using appropriate safety precautions) before starting each print.
- Avoid travel moves across already printed surfaces.

#### Step 7: Supports

PETG fuses strongly to PETG supports. Support removal can damage surfaces.

- Increase the support Z-gap (top distance) to roughly 0.2–0.3 mm, or about 1 to 1.5 times the layer height.
- Use a sparse interface pattern and fewer interface layers.
- Consider tree supports to reduce contact area.
- For multi-material machines, a dissolvable support (BVOH is frequently paired with PETG) provides cleaner surfaces. Confirm compatibility with the support manufacturer.

### Example Slicer Profile

**Example**

A generic starting point for PETG on a 0.4 mm nozzle, direct drive, in a PrusaSlicer-style key-value format. Treat these values as starting points, not a validated profile.

```ini
# PETG starting profile (generic, 0.4 mm nozzle, direct drive)
filament_type = PETG
filament_diameter = 1.75
filament_density = 1.27
temperature = 240
first_layer_temperature = 240
bed_temperature = 78
first_layer_bed_temperature = 78
extrusion_multiplier = 0.95
min_fan_speed = 30
max_fan_speed = 50
bridge_fan_speed = 90
disable_fan_first_layers = 3
fan_below_layer_time = 20
retract_length = 0.7
retract_speed = 35
retract_lift = 0.0
travel_speed = 200
perimeter_speed = 40
external_perimeter_speed = 30
infill_speed = 60
first_layer_speed = 20
max_volumetric_speed = 9
layer_height = 0.2
first_layer_height = 0.25
support_material_contact_distance = 0.25
seam_position = aligned
```

Equivalent Klipper pressure advance setting (value must be calibrated per printer):

```ini
[extruder]
pressure_advance: 0.04
```

**Output**

With a dry spool and a well-tuned profile, expect:

- Smooth, glossy walls with consistent line width
- Minimal stringing (light hairs on long travels may remain)
- Layer bonding that resists snapping along the Z axis better than PLA
- First-layer bottom surfaces that release from a textured or glue-stick-coated bed after cooling

### Clear and Translucent Parts

Natural (uncolored) PETG and PCTG can produce transparent parts, though FFF prints are never as optically clear as molded parts because of layer lines and internal voids.

To maximize clarity:

- Print at 100% infill with a single aligned pattern (for example, rectilinear in one direction) to minimize voids.
- Use a slightly higher temperature and slower speed to help adjacent lines fuse.
- Use thick layers (0.2–0.3 mm) with wide extrusion widths to reduce the number of interfaces. Alternatively, print very thin layers if post-processing.
- Reduce cooling so layers bond and flow together.
- Use a very dry filament, since bubbles ruin clarity.
- Post-process by sanding progressively and applying a clear coat or epoxy resin, which fills layer lines and greatly improves transparency.

### Mechanical Design Guidance

- **Anisotropy:** Like all FFF parts, strength is lowest across layer lines (Z). Orient parts so principal loads act along the filament paths.
- **Creep:** PETG deforms slowly under sustained load, even well below Tg. Avoid using it for permanently loaded threaded joints or springs in warm environments.
- **Snap-fits and living hinges:** PETG tolerates bending better than PLA, but repeated flexing leads to fatigue and stress whitening. Orient layers along the bending direction when possible.
- **Wall count and infill:** Walls contribute most of the strength. Three or more perimeters with 20–40% infill is a typical structural compromise.
- **Heat:** Keep service temperatures well under Tg. For parts that see more than roughly 60 °C continuously, consider PCTG or Tritan-type grades, or move to a higher-temperature polymer.
- **Wear and surface:** The surface is relatively soft and scratches easily. It is not a good bearing surface without lubrication.
- **UV and outdoors:** PETG has moderate UV tolerance. For long-term exposure, ASA is generally more durable.

### Chemical Resistance and Food Contact

**Chemical resistance:**

- Generally good against water, dilute acids and bases, many alcohols, and oils.
- Poor against strong ketones, esters, chlorinated solvents, and some aromatic solvents, which can soften or craze the material.
- Verify compatibility for the specific chemical, concentration, temperature, and exposure time.

**Food contact:** The base resin used in some molded copolyester products is approved for food contact, but a printed filament part is **not automatically food safe**. Layer lines trap bacteria and food residue. Colorants, additives, and nozzle contamination (brass nozzles can contain lead) can all affect safety. Treat printed PETG as a non-food-contact material unless the filament manufacturer explicitly certifies it and the part is sealed with a food-safe coating.

### Post-Processing

- **Sanding:** PETG tends to gum and melt under friction. Wet sanding with progressive grits and low pressure works better than dry sanding.
- **Solvent smoothing:** PETG does not smooth well with acetone. Stronger solvents can work but are hazardous, and results are unpredictable. Prefer mechanical or coating approaches.
- **Heat gun:** Light, fast passes with a heat gun can gloss the surface and remove strings, but over-heating deforms parts.
- **Epoxy or clear coat:** Effective for sealing and improving clarity.
- **Painting:** Lightly scuff the surface and use a plastic-compatible primer.
- **Adhesives:** Cyanoacrylate and epoxy bond PETG well. Solvent welding is less effective than with ABS.
- **Annealing:** Not useful for amorphous PETG. It mainly risks warping the part.

### Troubleshooting Guide

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Heavy stringing | Wet filament, nozzle too hot, weak retraction, slow travel | Dry filament, lower temperature by 5–10 °C, increase retraction slightly, raise travel speed |
| Blobs and zits | Pressure buildup, nozzle residue, seam placement | Tune pressure advance, clean nozzle, relocate seam, reduce Z-hop |
| Part will not release | Smooth PEI or glass, first layer too squished | Use textured PEI or glue-stick release layer, raise Z offset, cool bed before removal |
| First layer lifts | Bed too cool, dirty bed, fan too high early | Raise bed temperature, clean the surface, disable fan for the first layers |
| Weak layer adhesion | Temperature too low, too much cooling, wet filament | Raise nozzle temperature, reduce fan, dry filament |
| Cloudy or rough surface | Moisture | Dry filament thoroughly |
| Under-extrusion at speed | Exceeding volumetric flow | Lower speed or layer height, raise temperature slightly, calibrate flow |
| Support welds to part | Z-gap too small | Increase support Z-distance, reduce interface density |
| Clogs or heat creep | Excess retraction, poor heatsink cooling, high ambient temperature | Reduce retraction, check heatsink fan, keep enclosure cool |
| Sagging overhangs | Insufficient cooling, high temperature | Increase fan for overhangs, lower temperature, add supports |
| Brittle failure | Degraded (wet or overheated) filament | Dry filament, avoid prolonged hot-end dwell, replace spool if hydrolyzed |

Behavior varies with printer, hotend, filament formulation, and environment. Use the values in this reference as starting points and verify them with calibration prints.

### Choosing Between PETG and Related Copolyesters

| Requirement | Suggested Choice |
| --- | --- |
| General functional parts, easy tuning | PETG |
| Higher impact toughness and slightly higher heat resistance | PCTG |
| Clear, flexible, low-odor parts | PETT-type |
| Higher heat resistance, toughness, and clarity without ABS-level warping | Tritan-type or CPE-type copolyester |
| Outdoor, UV-exposed parts | ASA (usually preferred over PETG) |
| High stiffness and dimensional rigidity | PLA (cooler environments) or filled/engineering materials |
| Contact with elevated temperatures above ~80 °C | Polycarbonate, nylon, or other higher-Tg materials |

**Conclusion**

PETG and its copolyester relatives offer a strong middle ground for material extrusion: easy enough to print on open-frame machines, tough enough for functional parts, and chemically resistant enough for many practical environments. Success depends mainly on keeping the filament dry, managing ooze with temperature and retraction, protecting the build surface from over-adhesion, and leaving adequate support gaps. Moving up the family from PETG to PCTG to Tritan-type grades trades printing convenience for heat resistance and toughness.

**Related Topics**

- Glass transition temperature and heat deflection behavior of amorphous polymers
- Filament drying methods and humidity-controlled storage
- Pressure advance and linear advance calibration
- Build-surface selection: textured PEI, smooth PEI, glass, and release agents
- Dissolvable support materials (BVOH, PVA) for multi-material printing
- ASA and ABS for outdoor and higher-temperature applications
- Polycarbonate and PC blends for high-temperature service
- Carbon-fiber and glass-fiber filled PETG, and hardened nozzle selection
- Optical-clarity printing and post-process finishing
- Volumetric flow calibration and hotend melt-zone design
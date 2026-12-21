## High Performance Polymers Including PEEK, PEKK, PEI, PPSU and PPS


### Overview

High performance polymers (HPPs) are thermoplastics that retain strength, stiffness and dimensional stability at service temperatures well above those of commodity and standard engineering plastics. In material extrusion (FFF) the principal members are:

- **PEEK** (polyether ether ketone) and **PEKK** (polyether ketone ketone), the polyaryletherketone (PAEK) family
- **PEI** (polyetherimide, commonly sold as ULTEM)
- **PPSU** (polyphenylsulfone, also called PPSF in some FFF contexts)
- **PPS** (polyphenylene sulfide)

Related materials include PSU and PESU (polysulfone and polyethersulfone), PAEK variants such as LMPAEK and PEKK-A grades, PI (polyimide) and thermoplastic fluoropolymers. They are used in aerospace interiors, oil and gas components, medical and sterilizable devices, semiconductor equipment, automotive under-the-hood parts and tooling.

Printing HPPs differs sharply from printing PLA, PETG or ABS. Nozzle temperatures reach roughly 340 to 450 °C, chamber temperatures of roughly 90 to 250 °C are often needed, and the whole machine (hotend, heated bed, chamber, wiring, motion system) must be designed for it. Most successful HPP printing is done on industrial machines or heavily modified systems.

**Key Points**

- The family splits into **semicrystalline** polymers (PEEK, PEKK, PPS) and **amorphous** polymers (PEI, PPSU). The split controls shrinkage, warping, heat resistance and chemical resistance.
- Semicrystalline HPPs gain much of their performance from crystallinity. As-printed parts can be partly amorphous and weaker unless the chamber, bed and cooling are managed or the part is annealed afterward.
- Amorphous HPPs (PEI, PPSU) shrink less and warp less, are easier to print, and can be transparent or amber, but they have lower chemical resistance and are prone to environmental stress cracking.
- Chamber temperature is the most important printing variable for PEEK, PEKK and PPS, because it controls crystallization and interlayer bonding. A hot chamber (commonly 90 to 150 °C, higher for some PEEK systems) is typical, and active chamber heating is the norm in industrial machines.
- Nozzle temperatures of 340 to 450 °C require an all-metal hotend with high-temperature heater, thermocouple or suitable thermistor, and insulation. PTFE-lined hotends are unsuitable.
- Moisture sensitivity varies. PEI and PPSU absorb enough water to cause defects, so drying is mandatory. PEEK and PPS absorb little but still benefit from drying.
- Filament cost is high, and failed prints are expensive, so process control and calibration matter more here than in commodity printing.
- Emissions and fire risk rise with temperature. Printing HPPs calls for ventilation, thermal protection and attention to electrical ratings.

### Polymer Chemistry and Structure

**PAEK family (PEEK, PEKK):** these contain aromatic rings linked alternately by ether (-O-) and ketone (-CO-) groups.

- **PEEK:** ether-ether-ketone repeat unit. High crystallinity potential (roughly 30% to 35% maximum), glass transition (Tg) around 143 °C and melting point (Tm) around 343 °C.
- **PEKK:** ether-ketone-ketone repeat unit. The ratio of terephthaloyl (T) to isophthaloyl (I) linkages (for example 60/40 or 70/30) controls crystallization rate. Higher I content slows crystallization, lowers Tm and widens the processing window, and can give amorphous as-printed parts. Tg is roughly 150 to 165 °C and Tm is roughly 300 to 360 °C depending on the T/I ratio.

**PEI (polyetherimide):** aromatic imide and ether linkages in an amorphous polymer with Tg around 215 to 220 °C. The most common grades are ULTEM 1010, ULTEM 9085 (a flame-retardant, low-smoke grade, often a PEI-PC copolymer blend) and ULTEM 1000 and 1010 as base grades. Exact compositions are proprietary.

**PPSU:** aromatic polysulfone with biphenyl, ether and sulfone linkages. Amorphous, Tg around 220 °C, excellent toughness, hydrolytic stability and steam sterilization resistance.

**PPS:** aromatic rings linked by sulfide (-S-) groups. Semicrystalline with Tg around 85 to 95 °C and Tm around 280 °C. Very high chemical resistance and inherent flame retardancy, but brittle unless reinforced or toughened. Often sold as carbon-fiber or glass-fiber filled FFF filament.

```mermaid
flowchart TD
    A["High performance polymers for FFF"] --> B["Semicrystalline"]
    A --> C["Amorphous"]
    B --> B1["PEEK"]
    B --> B2["PEKK"]
    B --> B3["PPS"]
    C --> C1["PEI (ULTEM family)"]
    C --> C2["PPSU"]
    C --> C3["PSU and PESU"]
    B1 --> D1["Unfilled, CF-filled, GF-filled"]
    B2 --> D2["Crystallizing and slow-crystallizing grades"]
    B3 --> D3["Mostly CF-filled for printing"]
    C1 --> D4["1010, 9085 and flame-retardant grades"]
    C2 --> D5["Steam-sterilizable, high toughness"]
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 380" width="740" height="380" role="img">
<title>Approximate Tg and Tm of High Performance Polymers (svg_diagram)</title>
<rect x="0" y="0" width="740" height="380" fill="#ffffff" />
<text x="370" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Approximate Tg and Tm, °C (svg_diagram)</text>
<line x1="150" y1="55" x2="150" y2="310" stroke="#444444" stroke-width="1.5" />
<line x1="150" y1="310" x2="690" y2="310" stroke="#444444" stroke-width="1.5" />
<line x1="150" y1="310" x2="150" y2="316" stroke="#444444" />
<line x1="270" y1="310" x2="270" y2="316" stroke="#444444" />
<line x1="390" y1="310" x2="390" y2="316" stroke="#444444" />
<line x1="510" y1="310" x2="510" y2="316" stroke="#444444" />
<line x1="630" y1="310" x2="630" y2="316" stroke="#444444" />
<text x="150" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">0</text>
<text x="270" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">100</text>
<text x="390" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">200</text>
<text x="510" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">300</text>
<text x="630" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">400</text>
<text x="140" y="85" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PPS</text>
<rect x="150" y="68" width="114" height="18" fill="#9AC4F0" />
<text x="272" y="82" font-family="sans-serif" font-size="11" fill="#222222">Tg ~90</text>
<rect x="150" y="88" width="204" height="18" fill="#2F7FD0" />
<text x="362" y="102" font-family="sans-serif" font-size="11" fill="#222222">Tm ~280</text>
<text x="140" y="145" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PEEK</text>
<rect x="150" y="128" width="257" height="18" fill="#9AC4F0" />
<text x="415" y="142" font-family="sans-serif" font-size="11" fill="#222222">Tg ~143</text>
<rect x="150" y="148" width="326" height="18" fill="#2F7FD0" />
<text x="484" y="162" font-family="sans-serif" font-size="11" fill="#222222">Tm ~343</text>
<text x="140" y="205" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PEKK</text>
<rect x="150" y="188" width="273" height="18" fill="#9AC4F0" />
<text x="431" y="202" font-family="sans-serif" font-size="11" fill="#222222">Tg ~155</text>
<rect x="150" y="208" width="330" height="18" fill="#2F7FD0" />
<text x="488" y="222" font-family="sans-serif" font-size="11" fill="#222222">Tm ~305-360</text>
<text x="140" y="265" text-anchor="end" font-family="sans-serif" font-size="13" fill="#222222">PEI / PPSU</text>
<rect x="150" y="248" width="386" height="18" fill="#1A5FA8" />
<text x="544" y="262" font-family="sans-serif" font-size="11" fill="#222222">Tg ~215-220 (amorphous, no Tm)</text>
<text x="370" y="366" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">Approximate values; grade and supplier dependent</text>
</svg>

**Crystallinity:** for semicrystalline HPPs, crystallinity can be estimated from differential scanning calorimetry (DSC):

$$X_c = \frac{\Delta H_m - \Delta H_{cc}}{\Delta H_m^0} \times 100\%$$

where $\Delta H_m$ is the measured melting enthalpy, $\Delta H_{cc}$ is the cold-crystallization enthalpy (if present) and $\Delta H_m^0$ is the enthalpy of a hypothetical 100% crystalline polymer. A commonly cited value for PEEK is about 130 J/g, though sources vary, so crystallinity values are best used comparatively.

**Example**

A printed PEEK sample shows $\Delta H_m = 40$ J/g and a cold-crystallization peak of $\Delta H_{cc} = 12$ J/g. Using $\Delta H_m^0 = 130$ J/g:

$$X_c = \frac{40 - 12}{130} \times 100\% \approx 21.5\%$$

The presence of cold crystallization indicates that part of the sample was amorphous as printed and crystallized during the DSC heating run. Such a part typically has lower stiffness, strength and chemical resistance than a fully crystallized one, and annealing would raise its crystallinity.

### Material Properties

| Property | PEEK | PEKK | PEI (ULTEM 1010) | PPSU | PPS (typically filled) |
| --- | --- | --- | --- | --- | --- |
| Morphology | Semicrystalline | Semicrystalline (grade dependent) | Amorphous | Amorphous | Semicrystalline |
| Density | ~1.30 g/cm³ | ~1.27 to 1.31 g/cm³ | ~1.27 g/cm³ | ~1.29 g/cm³ | ~1.35 g/cm³ (unfilled), higher when filled |
| Tg | ~143 °C | ~150 to 165 °C | ~215 to 220 °C | ~220 °C | ~85 to 95 °C |
| Tm | ~343 °C | ~300 to 360 °C | None | None | ~280 °C |
| Heat deflection (1.8 MPa, molded) | ~150 °C (unfilled), ~300+ °C (CF-filled) | ~150 to 160 °C | ~200 to 210 °C | ~205 °C | ~100 to 110 °C unfilled, higher filled |
| Tensile strength (molded) | ~90 to 100 MPa | ~90 to 110 MPa | ~100 to 110 MPa | ~70 to 75 MPa | ~65 to 85 MPa (unfilled) |
| Tensile modulus (molded) | ~3.6 GPa | ~3.5 to 4.5 GPa | ~3.2 GPa | ~2.3 GPa | ~3.5 GPa unfilled, much higher filled |
| Tensile strength (printed XY) | ~60 to 100 MPa | ~60 to 100 MPa | ~60 to 100 MPa | ~40 to 60 MPa | ~50 to 100 MPa (CF-filled) |
| Z-direction strength | Often 30% to 80% of XY | Often 40% to 80% of XY | Often 40% to 80% of XY | Often 50% to 80% of XY | Often 30% to 60% of XY |
| Moisture absorption (equilibrium) | ~0.1% to 0.5% | ~0.2% to 0.5% | ~1.0% to 1.3% | ~0.4% to 1.1% | ~0.02% to 0.1% |
| Chemical resistance | Excellent | Excellent | Good (some solvent sensitivity) | Good | Excellent |
| Flame behavior | Inherently low flammability, low smoke (V-0 in some forms) | Similar | V-0 in many grades | V-0 in many grades | Inherently flame retardant |
| Coefficient of thermal expansion | ~4.5 to 5.0 × 10⁻⁵ K⁻¹ (unfilled) | Similar | ~5.5 × 10⁻⁵ K⁻¹ | ~5.5 × 10⁻⁵ K⁻¹ | ~5 × 10⁻⁵ K⁻¹ (unfilled), much lower filled |

Values vary by manufacturer, grade and filler content. Confirm them against the technical data sheet (TDS). Datasheet values are measured on molded specimens, and printed parts typically show lower strength and especially lower Z-direction strength because of voids, interlayer interfaces, anisotropy and incomplete crystallization. Many printed-property claims (such as parity with molded values) require verification with test coupons made on the specific machine [Unverified].

### Semicrystalline vs Amorphous Behavior

| Aspect | Semicrystalline (PEEK, PEKK, PPS) | Amorphous (PEI, PPSU) |
| --- | --- | --- |
| Shrinkage | High (crystallization plus thermal) | Lower (thermal only) |
| Warping | Severe without heated chamber | Moderate, still significant at large sizes |
| Heat resistance above Tg | Retains considerable stiffness up to Tm because of crystals | Softens rapidly above Tg |
| Chemical resistance | Excellent | Good, but prone to environmental stress cracking |
| Wear and fatigue | Excellent | Good |
| Transparency | Opaque | Translucent amber (PEI), clear to amber (PPSU) |
| Post-print annealing | Raises crystallinity and strength | Relieves stress only |
| Processing window | Narrow (crystallization kinetics) | Wider, but needs very high temperature |

**Why chamber temperature matters for semicrystalline polymers:** crystallization occurs between Tg and Tm and is fastest at a temperature in between. If the part cools quickly through that range, chains do not have time to organize and the part stays amorphous, with poor interlayer bonding and residual stress. A hot chamber (above Tg for as long as possible) lets deposited layers stay mobile long enough to weld together and crystallize.

**Shrinkage and compensation:** a first-order thermal contraction estimate is:

$$\Delta L = \alpha \cdot L_0 \cdot \Delta T$$

where $\alpha$ is the coefficient of linear thermal expansion, $L_0$ the original length and $\Delta T$ the temperature drop.

**Example**

A 150 mm PEEK part, $\alpha = 5 \times 10^{-5}\ \text{K}^{-1}$, cooling from about 143 °C to 25 °C ($\Delta T = 118$ K):

$$\Delta L = (5 \times 10^{-5})(150)(118) \approx 0.89\ \text{mm}$$

That is about 0.59% from thermal contraction alone. Crystallization shrinkage adds to this, so total linear shrinkage in practice is often on the order of 1% to 1.5% for unfilled PEEK [Inference, process dependent]. If the measured linear shrinkage is $S$, scale the model by:

$$k = \frac{1}{1 - S}$$

For $S = 0.012$ (1.2%), $k \approx 1.0121$, or about 101.2%. Carbon-fiber filled grades shrink much less in the fiber direction, which makes shrinkage anisotropic, so calibrate each axis separately.

### Moisture and Drying

All HPPs benefit from drying, and PEI and PPSU require it.

- **PEI and PPSU:** absorb enough moisture to cause bubbling, surface roughness and hydrolytic damage at melt temperature. Dry roughly 150 °C for 4 to 6 hours is common for PEI pellets, and filament manufacturers often recommend about 120 to 150 °C for 4 to 8 hours or more. Follow the TDS and the temperature rating of the spool and dryer.
- **PEEK and PEKK:** low absorption, but drying at roughly 120 to 150 °C for 3 to 6 hours is typical practice.
- **PPS:** very low absorption, with drying at about 100 to 120 °C for 2 to 4 hours common.
- **Spool rating:** many standard spools and filament dryers cannot take these temperatures. Use metal spools or dryers rated for the temperature, and avoid deforming the spool.
- **Storage:** print from a sealed dry box fed through a short, high-temperature-capable path, because PEI and PPSU reabsorb moisture within hours.

**Estimating water mass in a spool:** with moisture content $u$ relative to dry mass:

$$m_{water} = m_{wet} \cdot \frac{u}{1+u}$$

**Example**

A 500 g PEI spool at $u = 0.01$ (1%):

$$m_{water} \approx 500 \cdot \frac{0.01}{1.01} \approx 4.95\ \text{g}$$

About 5 g of water in a spool this size is enough to cause visible defects and some hydrolysis during melting.

### Printer and Hardware Considerations

Printing HPPs places much heavier demands on the machine than any other FFF material class.

- **Hotend:** An all-metal hotend rated for 400 to 500 °C is required for PEEK and PEKK, and for PEI and PPSU at upper-range temperatures. Check the heater cartridge, thermocouple or high-temperature thermistor, heat break, nozzle material and insulation, and verify the maximum rated temperature of every component. PTFE parts must not be exposed to these temperatures.
- **Nozzle:** Brass is poorly suited at these temperatures and wears with filled grades. Hardened steel, copper-alloy with a wear-resistant coating, or tungsten-carbide and ruby-tipped nozzles are typical, and the carbon-fiber filled grades require wear-resistant nozzles.
- **Heated bed:** Typically 120 to 160 °C or more for PEI, PPSU and PEEK. Verify the bed heater, power supply and surface are rated for continuous use at the temperature.
- **Chamber:** An actively heated chamber is the main feature of industrial HPP machines. Typical setpoints are roughly 90 to 150 °C for PEI and PPSU, and roughly 120 to 250 °C for PEEK and PEKK on specialized systems. Some filament-based PEEK printing works at lower chamber temperatures with reduced interlayer strength [Inference].
- **Extruder placement:** Extruder motors and drive gears are often kept outside the hot chamber (or heavily cooled), and the filament path is routed through thermally managed sections.
- **Electronics and motion:** Belts, bearings, wiring insulation, sensors, lubricants and plastic components inside the chamber must be rated for the chamber temperature. Silicone, PTFE-coated or glass-insulated wiring and metal parts are typical.
- **Build surface:** PEI sheets (ironically), special high-temperature plates, glass with adhesive and polyimide tape are used, depending on the polymer and machine.
- **Thermal runaway and safety:** Keep thermal protection enabled and use independent over-temperature protection for the chamber.
- **Part cooling:** Often disabled or very light, because cooling harms layer bonding and crystallization.

### Print Tuning Workflow

```mermaid
flowchart TD
    A["Dry filament at material-specific temperature"] --> B["Load into sealed high-temperature dry feed"]
    B --> C["Preheat bed and chamber to setpoint and soak"]
    C --> D["Temperature tower within grade window"]
    D --> E["Flow calibration: single-wall cube"]
    E --> F["Retraction and pressure advance tuning"]
    F --> G["Cooling: minimal or none"]
    G --> H["Bed adhesion: surface, brim, bed temperature"]
    H --> I["Shrinkage calibration and scaling"]
    I --> J["Print mechanical test coupons"]
    J --> K{"Properties acceptable?"}
    K -->|"Weak layers"| D
    K -->|"Corner lift or cracks"| C
    K -->|"Gaps or rough walls"| E
    K -->|"Low crystallinity"| L["Adjust chamber or anneal"]
    K -->|"Yes"| M["Save profile"]
```

#### Step 1: Drying and storage

Dry the filament at the temperature recommended by the manufacturer, then feed it from a sealed, dry box. Tuning on wet filament produces misleading results. Hydrolysis damage in PEI and PPSU is permanent.

#### Step 2: Preheat and soak

Bring the bed and chamber to temperature and hold for 20 to 60 minutes or longer so the frame, build plate and chamber air reach thermal equilibrium. A chamber that is still warming while printing causes inconsistent first layers and warping.

#### Step 3: Nozzle temperature

Run a temperature tower within the grade's recommended window:

- PEEK: roughly 380 to 420 °C
- PEKK: roughly 340 to 400 °C (grade dependent)
- PEI: roughly 340 to 400 °C (ULTEM 9085 and similar blends often 340 to 380 °C)
- PPSU: roughly 360 to 400 °C
- PPS (filled): roughly 300 to 340 °C

Evaluate layer adhesion with break tests, surface quality, stringing and bridging. Higher temperature improves layer welding but increases thermal degradation, emissions and ooze. Choose the lowest temperature that gives strong layers.

#### Step 4: Flow calibration

Print a single-wall cube and measure wall thickness with calipers. Adjust the flow multiplier until it matches the target line width. Typical values fall near 0.95 to 1.05. Also check that the volumetric flow stays within the hotend's capability:

$$Q = w \cdot h \cdot v$$

where $Q$ is volumetric flow in mm³/s, $w$ is extrusion width in mm, $h$ is layer height in mm, and $v$ is print speed in mm/s.

**Example**

With $w = 0.5$ mm, $h = 0.2$ mm and $v = 40$ mm/s:

$$Q = 0.5 \times 0.2 \times 40 = 4.0\ \text{mm}^3/\text{s}$$

HPP melts are viscous, and many hotends handle roughly 2 to 8 mm³/s for these materials [Inference, hardware dependent]. Exceeding the melt capacity causes under-extrusion and weak layers. Slow printing also keeps the deposited material hot for longer.

#### Step 5: Retraction and pressure advance

| Drive type | Distance | Speed |
| --- | --- | --- |
| Direct drive | 0.5 to 1.5 mm | 20 to 40 mm/s |
| Bowden | Generally not recommended | N/A |

HPP filaments are stiff, so a direct-drive or tightly constrained path is preferred. Use moderate retraction, because excessive retraction can pull softened material into the cool zone and cause clogs. Calibrate pressure advance (Klipper) or linear advance (Marlin) to reduce corner bulging. The value is printer and hotend dependent.

#### Step 6: Cooling

- Fan at 0% for most of the print, and always for the first layers.
- Minimal localized cooling only for small features if the machine supports it.
- For semicrystalline polymers, slow cooling favors crystallization and interlayer strength, and for amorphous polymers it reduces stress.

#### Step 7: Bed adhesion and first layer

- Surface choices: PEI sheets, high-temperature polyimide-based surfaces and glass with adhesive are all used, depending on the polymer and machine. Behavior varies by surface and grade, so test first.
- Bed temperature: roughly 120 to 160 °C or higher, depending on the polymer and machine.
- First layer: slow (10 to 20 mm/s), well squished, at or slightly above print temperature, with the fan off.
- Brim: wide brims (10 to 20 mm) or mouse ears are normal, and large parts may need additional anchoring.
- Release: Let the bed and chamber cool slowly. Parts often release as the surface contracts, and rapid cooling causes cracking.
- Safety: Do not touch or pry hot surfaces.

#### Step 8: Supports

- Same-material supports bond strongly. Use a larger Z-gap (about 0.2 to 0.3 mm) and sparse interface patterns.
- Dedicated breakaway or soluble supports are sold for some systems (for example, PEI and PPSU supports from specific manufacturers). Check compatibility with the support manufacturer.
- Designing to avoid supports is usually the most reliable approach.

#### Step 9: Shrinkage calibration and mechanical verification

Print calibration parts, measure the final dimensions after full cooling, and apply per-axis scale factors. Also print mechanical test coupons (tensile bars in flat and upright orientations) and verify strength, especially Z-direction strength, before committing to production parts. For semicrystalline polymers, measure crystallinity by DSC if the application demands it.

### Example Slicer Profile

**Example**

A generic starting point for PEI on a 0.4 mm hardened nozzle, direct drive, actively heated chamber, in a PrusaSlicer-style key-value format. These values are only starting points, not a validated profile, and the temperatures exceed the capability of most desktop printers.

```ini
# PEI (ULTEM-type) starting profile (generic, 0.4 mm nozzle, direct drive, heated chamber)
filament_type = PEI
filament_diameter = 1.75
filament_density = 1.27
temperature = 370
first_layer_temperature = 375
bed_temperature = 150
first_layer_bed_temperature = 155
chamber_temperature = 110
extrusion_multiplier = 0.98
min_fan_speed = 0
max_fan_speed = 0
bridge_fan_speed = 20
disable_fan_first_layers = 10
fan_below_layer_time = 0
retract_length = 0.8
retract_speed = 30
retract_lift = 0.0
travel_speed = 150
perimeter_speed = 30
external_perimeter_speed = 25
infill_speed = 40
first_layer_speed = 15
max_volumetric_speed = 5
layer_height = 0.2
first_layer_height = 0.25
brim_width = 12
support_material_contact_distance = 0.25
seam_position = aligned
```

For PEEK, raise the nozzle temperature toward 390 to 410 °C, use a bed of roughly 130 to 150 °C, and use the highest chamber temperature the machine can sustain. For PEKK, start lower (about 350 to 390 °C) and follow the supplier's guidance on crystallization behavior. For PPS (CF-filled), use roughly 310 to 340 °C and a bed near 100 to 130 °C. Not every slicer supports a chamber-temperature key, and chamber control is often handled by firmware or the machine controller.

Equivalent Klipper pressure advance setting (value must be calibrated per printer and filament):

```ini
[extruder]
pressure_advance: 0.04
```

**Output**

With dry filament, a soaked chamber and a tuned profile, expect:

- Matte to satin walls with consistent line width
- Good interlayer welding, with break tests showing fiber-like tearing and not clean layer delamination
- Flat bottoms that release after slow cooling
- Amber (PEI, PPSU) or tan to dark-brown (PEEK, PEKK) natural color, and black for carbon-filled grades
- Dimensions within calibrated tolerance after shrinkage compensation, with accuracy of roughly ±0.2 to 0.5 mm on moderate-size parts [Inference]

### Variants and Reinforced Grades

- **Unfilled PEEK and PEKK:** best toughness and elongation among the PAEKs, with the strongest warping tendency in PEEK.
- **Carbon-fiber filled PEEK, PEKK and PPS:** much higher stiffness, lower shrinkage and warping, and higher heat deflection, at the cost of lower elongation, higher anisotropy and abrasive wear on nozzles.
- **Glass-fiber filled grades:** raise stiffness and dimensional stability, with rougher surfaces and high abrasiveness.
- **PEI grades:**
  - **1010-type:** high strength and heat resistance, with transparency to amber color.
  - **9085-type:** flame-retardant and low-smoke, with lower Tg and strength than 1010. It is widely used in aerospace interiors, and grade certification applies to the material under specified conditions [Inference].
  - **CF-filled PEI:** stiffer, with lower warping.
- **PPSU:** exceptional toughness and steam-sterilization resistance, used in medical trays and instruments.
- **PSU and PESU:** lower cost amorphous sulfone polymers with somewhat lower heat resistance, used in sterilizable and transparent applications.
- **Medical and implant grades:** some PEEK materials are certified for implants, but certification applies to specific grades and processes, and a printed part is not automatically biocompatible or implant-grade.
- **ESD and conductive grades:** carbon-loaded for static dissipation.
- **LMPAEK and low-melt PAEK grades:** formulated with lower melting points and wider processing windows, easing printing relative to PEEK. Availability and properties vary by supplier.

### Annealing and Post-Processing

- **Annealing of semicrystalline parts (PEEK, PEKK, PPS):** heating above Tg but below Tm allows further crystallization, relieving residual stress and raising stiffness, strength and chemical resistance. A typical PEEK anneal holds roughly 200 to 250 °C for 1 to 4 hours, followed by slow cooling, often with the part packed in sand or salt or constrained in a fixture to limit distortion. Slow heating and cooling rates (for example 1 to 3 °C per minute) are common. Expect added shrinkage of a fraction of a percent and possible warping, so test on a sacrificial part first [Inference for printed parts].
- **Annealing of amorphous parts (PEI, PPSU):** heating to a temperature below Tg (for example roughly 150 to 200 °C) can relieve residual stress and reduce environmental stress cracking risk, but does not increase crystallinity. Slow cooling is essential.
- **Machining:** HPPs machine well with sharp carbide tools. Machining stock allowances on printed parts compensate for shrinkage and surface roughness, and cooling fluids must be compatible with the polymer to avoid stress cracking in amorphous grades.
- **Sanding and polishing:** Wet sanding works. Polishing gives a glossy finish on solid surfaces.
- **Bonding:** HPPs are chemically resistant and bond poorly with standard adhesives. Surface roughening, plasma treatment and high-performance epoxies or structural adhesives rated for the service conditions are typical. Mechanical fastening and heat-set inserts rated for the temperature are common alternatives.
- **Painting and coating:** Surface activation or primers are needed, and many applications leave HPP parts uncoated.
- **Sterilization:** PPSU, PEEK and PEI withstand repeated steam, gamma or ethylene oxide sterilization to varying degrees. PPSU is particularly steam-resistant. Verify each grade and cycle count for the intended process.

### Mechanical and Design Guidance

- **Anisotropy:** Strength is lowest across layer lines. Orient parts so principal loads act along filament paths, and verify Z-direction properties with test coupons.
- **Interlayer bonding:** Hot chamber, slow speed and low cooling raise interlayer strength. Large parts may show gradients in properties between the first and last layers.
- **Residual stress:** Printed HPP parts carry frozen-in stress that causes warping, cracking and environmental stress cracking. Control chamber temperature, add generous fillets and consider annealing.
- **Notch sensitivity:** PEI and PPSU are tough but can be notch-sensitive after aging or chemical exposure. Add radii at corners.
- **Wall count and infill:** Structural parts often use multiple perimeters with moderate to high infill. Test the specific geometry.
- **Heat and creep:** Keep sustained service temperatures well below Tg for amorphous grades. Semicrystalline grades retain modulus above Tg but still creep under sustained load, so consult manufacturer creep data.
- **Wear and friction:** PEEK, and especially filled grades, show excellent wear and low friction in sliding applications. Verify with testing.
- **Flame, smoke and toxicity (FST):** Aerospace applications require certified material and process combinations. A datasheet rating for molded specimens does not automatically transfer to printed parts, so verify at the printed geometry and thickness.
- **Thermal expansion mismatch:** When mating HPP parts with metals, account for differing thermal expansion across the service temperature range.
- **Threads and inserts:** Heat-set or press-fit metal inserts are more reliable than printed threads.
- **Qualification:** Safety-critical or regulated parts (aerospace, medical, nuclear) require controlled materials, validated processes, documented test data and traceability. Printed parts should not be assumed to meet any standard without qualification.

### Chemical Resistance

- **PEEK, PEKK and PPS:** excellent resistance to most solvents, fuels, oils, hydraulic fluids, acids and bases. They are attacked by some strong oxidizing acids (concentrated sulfuric and nitric) and by some halogenated or aromatic solvents under severe conditions. PPS has near-universal resistance below roughly 200 °C [Inference, grade dependent].
- **PEI:** good resistance to many fuels, oils and dilute acids and alkalis. It is attacked by partially halogenated solvents (such as methylene chloride), some ketones and strong bases, and is prone to environmental stress cracking.
- **PPSU:** good resistance to many cleaning agents, bases and hot water, with excellent hydrolytic stability. It is attacked by some ketones, esters and halogenated solvents, and can stress crack under load.
- **Environmental stress cracking (amorphous grades):** residual and applied stress combined with certain chemicals causes cracking. Annealing, rounded geometry and compatibility testing reduce the risk.

Verify compatibility for the specific chemical, concentration, temperature, exposure time and stress state.

**Food contact:** Some HPP resins are used in food-contact and medical products as molded parts, but a printed part is not automatically food safe or biocompatible. Layer lines trap bacteria and residue, and colorants, additives and nozzle contamination can matter. Treat printed HPP parts as non-food-contact and non-implant unless the filament manufacturer explicitly certifies the material and the process and the part is suitably finished.

### Troubleshooting Guide

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Popping, bubbles, rough surface | Moisture (especially PEI, PPSU) | Dry at the TDS temperature and print from a sealed dry box |
| Brittle parts despite good settings | Hydrolysis, thermal degradation or low crystallinity | Replace degraded filament, lower temperature, raise chamber temperature, anneal semicrystalline parts |
| Weak or delaminating layers | Chamber too cool, nozzle too cool, too much cooling, speed too high | Raise chamber and nozzle temperature, disable fan, slow down |
| Corner lift and warping | Chamber not soaked, bed too cool, large flat areas | Soak chamber, raise bed temperature, wider brim, add chamfers and ribs |
| Cracking during or after the print | Thermal gradients, residual stress | Increase chamber temperature, cool slowly, anneal, add fillets |
| Part will not release or releases violently | Excess adhesion, rapid cooling | Cool slowly, adjust surface and first-layer squish |
| Under-extrusion | Exceeding volumetric flow, partial clog, heat creep | Reduce speed or layer height, raise temperature, check heat break cooling |
| Clogs or heat creep | Chamber too hot for extruder path, excess retraction | Improve cooling of the cold zone, reduce retraction, use a suitable extruder design |
| Stringing and drooling | Wet filament, temperature too high | Dry filament, lower temperature, tune retraction |
| Dark or burnt filament in the nozzle | Overheating or long dwell | Lower temperature, purge, avoid pauses at temperature |
| Dimensional inaccuracy | Shrinkage, anisotropic filler effects | Calibrate scaling per axis and print test coupons |
| Nozzle wear | Abrasive fillers at high temperature | Use wear-resistant nozzles and inspect regularly |
| Component failure inside chamber | Parts not rated for the temperature | Replace with temperature-rated parts and verify every component |
| Poor chemical resistance in service | Low crystallinity (semicrystalline parts) | Anneal, raise chamber temperature, verify by DSC |

Behavior varies with printer, hotend, filament formulation and environment. Use the values in this reference as starting points and verify them with calibration prints and test coupons.

### Safety Considerations

- Heated HPPs release volatile organic compounds and fine particles, and emissions rise with temperature. Degradation products can include phenolic and aromatic compounds, and PPS and PPSU can release sulfur-containing compounds [Inference, grade dependent]. Print in a ventilated area, ideally with an enclosure vented outdoors or filtered appropriately. Filtration effectiveness varies and is not a substitute for ventilation.
- Never use PTFE-lined components at these temperatures. PTFE decomposes above roughly 260 °C and releases fumes that are harmful to humans and fatal to birds.
- High nozzle, bed and chamber temperatures cause severe burn and fire risk. Keep thermal runaway protection enabled, add independent over-temperature protection, verify that wiring, connectors and heaters are rated for the temperature, and do not leave the machine unattended without appropriate safeguards.
- Allow nozzles, beds and chambers to cool before maintenance, and use appropriate protective equipment.
- Drying ovens at 120 to 150 °C present burn hazards, and should not be used for food. Keep temperatures within the spool and dryer ratings.
- Annealing ovens at 200 °C and above need appropriate ventilation, because parts and residue can off-gas.
- Machining or sanding filled HPPs produces fine dust, including carbon and glass fibers. Use wet methods or local extraction, with appropriate respiratory and eye protection.

### Choosing Between High Performance Polymers and Alternatives

| Requirement | Suggested Choice |
| --- | --- |
| Highest chemical resistance with high strength and wear resistance | PEEK or PEKK |
| Easier processing within the PAEK family | PEKK (slow-crystallizing grades) or LMPAEK |
| High heat resistance, amorphous, lower warping | PEI or PPSU |
| Aerospace interiors with flame, smoke and toxicity requirements | PEI 9085-type (with certified material and process) |
| Repeated steam sterilization | PPSU |
| Chemical and flame resistance at moderate cost, high stiffness when filled | CF-filled PPS |
| Maximum stiffness and low warp at high temperature | CF-filled PEEK, PEKK or PPS (hardened nozzle) |
| Transparency at high temperature | PEI or PPSU (amber) |
| Moderate temperature resistance at far lower cost | PC, nylon, PC-ABS |
| Lowest-effort functional printing | PETG |
| Lower cost chemical resistance | PP, nylon or PETG, depending on the chemical |

**Conclusion**

PEEK, PEKK, PEI, PPSU and PPS extend material extrusion into temperature, chemical and mechanical regimes that no commodity or standard engineering filament can reach. They demand a purpose-built or heavily modified machine: an all-metal hotend capable of 400 °C or more, a high-temperature bed, a soaked and actively heated chamber, dry filament and components rated for the thermal load. The semicrystalline polymers (PEEK, PEKK, PPS) depend on chamber temperature and often annealing to develop crystallinity and full performance, while the amorphous polymers (PEI, PPSU) are easier to print but need drying and stress management. Success depends on moisture control, thermal management, calibration of shrinkage and mechanical verification with test coupons, particularly for Z-direction strength. Because printed properties depend heavily on machine and process, parts for safety-critical or regulated uses require qualified materials, validated processes and documented testing.

**Related Topics**

- Semicrystalline polymer behavior: crystallization kinetics, DSC and annealing
- Glass transition temperature, creep and heat deflection of amorphous polymers
- Environmental stress cracking and residual stress in printed parts
- High-temperature hotends, heaters, thermocouples and thermal management
- Actively heated chambers and industrial material extrusion systems
- Carbon-fiber and glass-fiber reinforced filaments and hardened nozzles
- Polycarbonate and PC blends as a lower-temperature alternative
- Filament drying methods and humidity-controlled storage
- Support materials for high-temperature polymers
- Annealing and stress-relief heat treatment of printed parts
- Flame, smoke and toxicity qualification for aerospace materials
- Emissions, ventilation and filtration for material extrusion
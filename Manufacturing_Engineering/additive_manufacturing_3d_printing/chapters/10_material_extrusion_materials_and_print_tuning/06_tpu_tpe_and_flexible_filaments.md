## TPU, TPE and Flexible Filaments


### Overview

Flexible filaments are rubber-like thermoplastic elastomers (TPE) that stretch, compress and recover under load. In material extrusion (FFF) the dominant members are thermoplastic polyurethane (TPU) and other TPE chemistries such as thermoplastic copolyesters (TPC, also sold as TPC-ET or COPE), styrenic block copolymers (TPS, such as SEBS-based blends), polyolefin elastomers (TPO) and polyamide elastomers (TPA, also called PEBA). They are used for gaskets, seals, vibration dampers, wearable parts, grips, bumpers, soft robotics, protective cases, shoe midsoles and living-hinge components.

Printing flexible materials is mainly a filament-handling problem. Soft filament buckles, tangles and wraps around extruder gears when pushed through an unsupported path, so hardware, speed and retraction strategy matter more than they do for rigid materials.

**Key Points**

- TPU and TPE are block copolymers with hard segments (which physically crosslink and provide strength) and soft segments (which provide elasticity). No chemical crosslinking is needed, so they remain melt-processable and recyclable.
- Hardness is specified on the Shore scale, typically Shore A (soft to medium, about 60A to 95A) and Shore D (harder, about 40D and above). Lower Shore hardness means softer, more elastic, and harder to print.
- Filament must be constrained along its entire path. A direct-drive extruder with a short, fully supported path is the most reliable setup. Bowden systems can work with firmer grades and slow speeds.
- Print speed is limited by filament compressibility, not only by hotend melt rate. Typical speeds are roughly 15 to 40 mm/s, lower for soft grades.
- TPU is hygroscopic. Wet TPU produces bubbles, stringing and weak, rough parts, so drying and dry storage are important.
- Layer adhesion in TPU is generally excellent, so parts are tough and tear-resistant, but they are anisotropic and strain-rate dependent.
- Infill pattern, wall count and geometry control the effective stiffness of a printed part far more than they do for rigid materials.
- Tune retraction conservatively. Excess retraction causes jams in soft filament, and too little causes stringing.

### Polymer Chemistry and Structure

**Thermoplastic polyurethane (TPU)** is a segmented block copolymer built from three components:

- **Diisocyanate** (commonly MDI, methylene diphenyl diisocyanate) and a short-chain **chain extender** (such as 1,4-butanediol) form the **hard segments**.
- A long-chain **polyol** forms the **soft segments**. The polyol type determines key properties:
  - **Polyester polyol (polyester-based TPU):** higher abrasion and oil/fuel resistance, higher tensile strength, but more susceptible to hydrolysis in humid or warm, wet environments.
  - **Polyether polyol (polyether-based TPU):** better hydrolysis resistance, microbial resistance and low-temperature flexibility, but lower oil resistance.
  - **Polycaprolactone and polycarbonate polyols:** specialty grades with improved hydrolysis resistance or durability. Availability in filament form varies by supplier.

The urethane groups in the hard segments form hydrogen bonds with each other, aggregating into hard domains that act as physical crosslinks. When heated above the hard-domain softening or melting range, these domains dissociate and the material flows. On cooling they re-form.

**Other TPE families:**

| Family | Typical composition | Notes for FFF |
| --- | --- | --- |
| TPU | Polyurethane hard segments with polyester or polyether soft segments | Most common flexible filament; wide hardness range; strong layer bonding |
| TPC / TPC-ET (COPE) | Polyester hard segments with polyether soft segments | Better heat and chemical resistance, often less moisture sensitive, firmer feel |
| TPA / PEBA | Polyamide hard segments with polyether soft segments | Lightweight, high energy return, low density, can be moisture sensitive, may need higher temperatures |
| TPS (SEBS and similar blends) | Styrenic block copolymers compounded with oils and polyolefins | Soft, rubbery feel, often easy to print at lower temperatures, lower strength and heat resistance |
| TPO / TPV | Polyolefin elastomers and vulcanizates | Chemical resistance, low density; adhesion and warping can be difficult. Availability as filament is limited |

Exact compositions are proprietary and grades vary widely, so confirm the base chemistry with the technical data sheet (TDS).

```mermaid
flowchart TD
    A["Thermoplastic elastomers (TPE) for FFF"] --> B["TPU (polyurethane)"]
    A --> C["TPC / COPE (copolyester)"]
    A --> D["TPA / PEBA (polyamide elastomer)"]
    A --> E["TPS (styrenic block copolymer blends)"]
    A --> F["TPO / TPV (polyolefin-based)"]
    B --> B1["Polyester-based: abrasion, oil resistance"]
    B --> B2["Polyether-based: hydrolysis, low-temp flexibility"]
    B --> B3["Foaming and lightweight TPU"]
    B --> B4["Conductive and ESD TPU"]
    D --> D1["High energy return, low density"]
    E --> E1["Soft grades near 60A to 85A"]
```

### Hardness and the Shore Scale

**Shore hardness** measures resistance to indentation by a spring-loaded indenter. Shore A uses a blunt truncated-cone indenter for soft materials. Shore D uses a sharper indenter for harder materials. Scales overlap loosely, and conversions between A and D are only approximate. As a rough guide, about 95A is comparable to about 45D to 50D [Inference, grade dependent].

| Shore hardness | Feel | Typical use | Printability |
| --- | --- | --- | --- |
| ~60A to 75A | Very soft, gel or rubber band | Soft grips, wearable cushioning, soft robotics | Hardest. Needs direct drive, very slow speed and fully enclosed filament path |
| ~80A to 90A | Soft rubber | Gaskets, bumpers, phone cases, seals | Moderate. Direct drive recommended, slow to moderate speed |
| ~93A to 98A | Firm rubber, flexible plastic | Belts, tires, flexible hinges, protective covers | Easiest flexible class. Can often be printed on Bowden setups at slow speeds |
| ~40D to 60D | Semi-rigid | Structural flexible parts, tough hinges, wear parts | Easy, behaves close to a rigid filament |

Hardness is measured on molded samples under standard conditions. A printed part's perceived stiffness also depends on infill, wall count, layer height and geometry, so printed Shore values and bulk behavior differ from datasheet values. Datasheet hardness is a material property, not a part property.

### Material Properties

| Property | Typical TPU filament | Notes |
| --- | --- | --- |
| Density | ~1.10 to 1.25 g/cm³ | Foaming grades can be much lower |
| Hardness | ~60A to 75D | Specified by grade |
| Tensile strength (molded) | ~25 to 60 MPa | Printed values are typically lower |
| Elongation at break | ~300% to 700% (molded) | Printed values are lower and orientation dependent |
| Tensile modulus | A few MPa to a few hundred MPa | Strongly hardness dependent |
| Glass transition (soft segment) | ~-40 to -20 °C (ether grades often lower) | Gives low-temperature flexibility |
| Melting / processing range | ~190 to 240 °C | Hard-segment melting varies by grade |
| Abrasion resistance | Excellent | A main advantage over most thermoplastics |
| Tear resistance | High | Excellent for living hinges and seals |
| Compression set | Moderate | Grade dependent. Not as good as vulcanized rubber |
| Moisture uptake | Moderate (roughly 0.3% to 1.0% depending on grade and humidity) | Hygroscopic, especially polyester-based grades |
| Shrinkage in FFF | ~0.5% to 1.5% | Lower warping than rigid engineering polymers |

Values vary by manufacturer and grade. Confirm them against the TDS, and note that datasheet values come from molded specimens.

### Hyperelastic and Viscoelastic Behavior

Elastomers do not follow Hooke's law over large strains, so rigid-material design equations apply poorly.

**Non-linear stress-strain response:** stress is not proportional to strain, and the tangent modulus changes with strain. For small strains an effective modulus can be defined as:

$$E_{eff} = \frac{\sigma}{\varepsilon}$$

where $\sigma$ is engineering stress and $\varepsilon$ is engineering strain. This holds only in a narrow low-strain range.

**Engineering strain:**

$$\varepsilon = \frac{L - L_0}{L_0}$$

**Example**

A 50 mm gauge length stretched to 125 mm has:

$$\varepsilon = \frac{125 - 50}{50} = 1.5 \quad (150\%)$$

**Viscoelasticity:** TPU shows hysteresis (energy lost on each load-unload cycle), stress relaxation (stress decays under constant strain), creep (strain grows under constant load) and strain-rate dependence (stiffer when loaded faster). Energy dissipation per cycle equals the area enclosed by the hysteresis loop. This makes TPU a good vibration damper, and it also means parts heat up under rapid cyclic loading.

**Common hyperelastic models** used in finite element analysis include Neo-Hookean, Mooney-Rivlin and Ogden. For an incompressible Neo-Hookean material under uniaxial stretch $\lambda$, the nominal stress is:

$$\sigma_{nominal} = \mu\left(\lambda - \frac{1}{\lambda^{2}}\right)$$

where $\mu$ is the shear modulus and $\lambda = L/L_0$ is the stretch ratio. Neo-Hookean models are reasonable for moderate strains. Larger strains and anisotropic printed structures generally require higher-order models and test data from printed specimens [Inference].

**Poisson's ratio:** elastomers are nearly incompressible, with Poisson's ratio approaching 0.5. Compression forces the material to bulge laterally, so constrained parts (gaskets in grooves) behave much stiffer than free parts. The shape factor $S$ of a compressed pad captures this:

$$S = \frac{\text{loaded area}}{\text{force-free (bulge) area}}$$

A higher shape factor gives a stiffer compression response. Thick, narrow pads are softer than thin, wide pads of the same material.

### Moisture and Drying

TPU absorbs moisture from air. At melt temperature the water vaporizes and causes bubbles, popping, rough surfaces, excessive stringing and reduced strength. Polyester-based grades are also prone to hydrolysis, which permanently degrades molecular weight.

**Symptoms of wet TPU:**

- Popping, hissing or crackling at the nozzle
- Foamy, rough or cloudy extrudate
- Heavy stringing and oozing
- Visible bubbles in the part
- Weak layers and reduced elasticity

**Drying guidance (typical):**

- Roughly 50 to 70 °C for 4 to 8 hours in a filament dryer or convection oven. Soft grades and spools may deform at higher temperatures, so follow the manufacturer's TDS.
- Print from a sealed dry box with a short, low-friction feed path.
- Store with desiccant, and target roughly under 15% to 20% relative humidity.
- Do not rely on vacuum bags alone as proof that filament is dry.

**Estimating water mass in a spool:** with moisture content $u$ relative to dry mass:

$$m_{water} = m_{wet} \cdot \frac{u}{1+u}$$

**Example**

A 1000 g spool at $u = 0.008$ (0.8%):

$$m_{water} \approx 1000 \cdot \frac{0.008}{1.008} \approx 7.9\ \text{g}$$

About 8 g of water is enough to cause obvious printing defects.

### Printer and Hardware Considerations

The extruder and filament path are the single most important factors.

- **Extruder type:**
  - **Direct drive** is strongly preferred. The short distance between the drive gear and the nozzle limits buckling.
  - **Bowden** can work for firm grades (about 95A and above) at slow speeds, but softer filaments often compress and jam in the tube. A PTFE tube with a tight inner diameter and a short length helps.
- **Filament path support:** The best extruders fully enclose the filament between the drive gear and the hotend entrance, with minimal gaps. Large gaps allow the filament to bend sideways and jam. Aftermarket flexible-filament guides or extruder upgrades can close these gaps.
- **Drive gear and tension:** Moderate idler tension is best. Excessive tension crushes soft filament and increases friction, while insufficient tension causes slipping. Use a smooth or lightly knurled gear that does not chew the filament.
- **Hotend:** Standard hotends work. All-metal hotends with a well-matched heat break reduce the chance of heat creep, and a short melt zone helps with retraction. In a PTFE-lined hotend, keep temperatures within the manufacturer's rating.
- **Nozzle:** Brass is fine for unfilled grades. Larger nozzle diameters (0.5 to 0.6 mm) increase the filament column's pushing stability and reduce pressure problems. Wear-resistant nozzles are needed only for filled or abrasive variants.
- **Filament feed:** Use a smooth spool holder, because spool drag can induce buckling. A dry box with a PTFE feed tube is a good solution.
- **Bed:** A heated bed is helpful but not strictly required. Many grades print at 30 to 60 °C bed temperature.
- **Enclosure:** Usually not required. TPU has low warping tendency.
- **Cooling:** Part cooling is generally helpful. TPU often prints well at moderate to high fan speeds once the first layers are down.

### Print Tuning Workflow

```mermaid
flowchart TD
    A["Dry filament 50-70C for 4-8h"] --> B["Check filament path: close gaps, reduce friction"]
    B --> C["Temperature tower: 200-250C by grade"]
    C --> D["Slow speed baseline: 15-30 mm/s"]
    D --> E["Flow calibration: single-wall cube"]
    E --> F["Retraction: short distance, slow speed"]
    F --> G["Pressure advance tuning"]
    G --> H["Cooling and bridging"]
    H --> I["Bed adhesion and first layer"]
    I --> J{"Print quality acceptable?"}
    J -->|"Jams or under-extrusion"| B
    J -->|"Stringing or blobs"| F
    J -->|"Weak layers"| C
    J -->|"Gaps or rough walls"| E
    J -->|"Yes"| K["Save profile"]
```

#### Step 1: Drying and path inspection

Dry the filament, then inspect the filament path. Rotate the spool by hand and push the filament through the extruder with the hotend cold, checking for any point where the filament can bend. Any gap in the path is a candidate jam location.

#### Step 2: Temperature

Run a temperature tower over the grade's recommended window:

- TPU: roughly 210 to 240 °C
- TPC and some firm TPU grades: roughly 220 to 250 °C
- TPA / PEBA: roughly 220 to 260 °C
- TPS and soft styrenic TPE: roughly 200 to 230 °C

Higher temperatures reduce melt viscosity, improve layer bonding and surface gloss, but increase stringing and oozing. Lower temperatures reduce ooze but can cause under-extrusion and weak layers. Choose the lowest temperature that gives strong layers.

#### Step 3: Print speed and volumetric flow

Soft filament compresses and stores elastic energy as it is pushed, so extrusion pressure responds slowly to commands. Slow, steady printing keeps the pressure stable.

The required volumetric flow is:

$$Q = w \cdot h \cdot v$$

where $Q$ is volumetric flow in mm³/s, $w$ is extrusion width in mm, $h$ is layer height in mm, and $v$ is print speed in mm/s.

**Example**

With $w = 0.45$ mm, $h = 0.2$ mm and $v = 25$ mm/s:

$$Q = 0.45 \times 0.2 \times 25 = 2.25\ \text{mm}^3/\text{s}$$

Soft TPU on many direct-drive setups prints reliably at roughly 1.5 to 4 mm³/s, with firmer grades handling more [Inference, hardware dependent]. Increase speed gradually and watch for under-extrusion, grinding or buckling. Slow the first layer and small features further.

A useful way to check path buckling risk: the filament acts as a column pushed by the drive gear, and the critical Euler buckling load for an unsupported length $L_u$ is:

$$F_{cr} = \frac{\pi^{2} E I}{(K L_u)^{2}}$$

where $E$ is the filament modulus, $I = \pi d^{4} / 64$ is the area moment of inertia for diameter $d$, and $K$ is an end-condition factor. Because $E$ is small for soft TPU and $F_{cr}$ scales with $1/L_u^2$, shortening any unsupported gap raises the buckling limit sharply. Halving the gap quadruples the critical load.

#### Step 4: Flow calibration

Print a single-wall cube and measure the wall thickness with calipers. Adjust the flow multiplier until it matches the target line width. TPU often lands near 0.95 to 1.05. Because the filament compresses, test at the speed you intend to print.

#### Step 5: Retraction and pressure advance

Soft filament does not respond well to aggressive retraction.

| Drive type | Distance | Speed |
| --- | --- | --- |
| Direct drive | 0.5 to 2.0 mm (or disabled for very soft grades) | 15 to 35 mm/s |
| Bowden | 2 to 5 mm (often kept minimal) | 15 to 30 mm/s |

Excess retraction can pull molten material into the cool zone and cause jams, or grind the filament at the drive gear. Often a short retraction combined with a lower temperature, fast travel moves, wipe or coasting and dry filament gives the best result. For very soft grades, disabling retraction and managing stringing with travel optimization may be necessary.

Calibrate pressure advance (Klipper) or linear advance (Marlin) carefully. Soft filament acts like a spring, so pressure advance values are often larger than for rigid filaments, but values are printer and filament dependent. Do not copy values between materials.

#### Step 6: Cooling

- Fan at 0% for the first 1 to 3 layers.
- Roughly 30% to 100% afterward, depending on the grade. TPU tolerates cooling well, and it improves bridging and overhang quality.
- Reduce fan for the strongest layer bonding in load-bearing parts.
- Lower temperatures combined with fan can help soft grades hold shape.

#### Step 7: Bed adhesion and first layer

TPU generally sticks well to PEI, glass with a thin adhesive layer, and textured build plates, sometimes too well.

- **Bed temperature:** roughly 30 to 60 °C for most grades.
- **First layer:** slow (10 to 20 mm/s), moderately squished, with fan off.
- **Release:** Allow the bed to cool, and flex the plate to release. Use a release agent such as glue stick on very sticky surfaces to protect the build plate.
- **Brim:** Rarely needed, but helpful for thin, tall or small-footprint parts.

#### Step 8: Walls, infill and geometry

Part stiffness in flexible printing is largely a design choice.

- **Wall count:** More perimeters increase stiffness and tear strength.
- **Infill density:** Low infill (5% to 20%) yields soft, compliant parts, while higher infill increases stiffness.
- **Infill pattern:** Gyroid, cubic or lightning patterns give compliant, isotropic behavior. Rectilinear and grid patterns are stiffer in specific directions.
- **Layer height:** Taller layers give more compliant parts and faster printing, but lower resolution.
- **Lattices and compliant mechanisms:** TPU is well suited to printed lattice structures whose unit-cell geometry tunes stiffness locally.

### Example Slicer Profile

**Example**

A generic starting point for a ~95A TPU on a 0.4 mm brass nozzle with direct drive, in a PrusaSlicer-style key-value format. Treat these values as starting points, not a validated profile.

```ini
# TPU (~95A) starting profile (generic, 0.4 mm nozzle, direct drive)
filament_type = FLEX
filament_diameter = 1.75
filament_density = 1.21
temperature = 225
first_layer_temperature = 230
bed_temperature = 50
first_layer_bed_temperature = 55
extrusion_multiplier = 1.0
min_fan_speed = 30
max_fan_speed = 80
bridge_fan_speed = 100
disable_fan_first_layers = 2
fan_below_layer_time = 20
retract_length = 0.8
retract_speed = 25
retract_lift = 0.0
travel_speed = 150
perimeter_speed = 25
external_perimeter_speed = 20
infill_speed = 30
first_layer_speed = 15
max_volumetric_speed = 3
layer_height = 0.2
first_layer_height = 0.25
seam_position = aligned
```

For softer grades (about 85A and below), reduce speeds by roughly 30% to 50%, reduce or disable retraction, and lower `max_volumetric_speed` toward 1.5 to 2 mm³/s. For firm grades (about 98A and above), speeds and volumetric flow can rise significantly.

Equivalent Klipper pressure advance setting (value must be calibrated per printer and filament):

```ini
[extruder]
pressure_advance: 0.10
```

**Output**

With a dry spool, a well-supported filament path and a tuned profile, expect:

- Smooth, satin to matte surfaces with consistent line width
- Excellent layer bonding, with parts that bend, stretch and recover without delaminating
- Minimal stringing, though fine hairs can remain on long travels
- Parts that release from the bed after cooling or plate flexing
- Dimensional accuracy that is looser than for rigid materials, and stiffness that depends heavily on infill and wall settings [Inference]

### Variants and Specialty Flexibles

- **Standard TPU (about 85A to 98A):** the general-purpose flexible filament.
- **Soft TPU (about 60A to 80A):** very elastic and difficult to print, often requiring modified extruders.
- **High-speed or high-flow TPU:** formulated with lower melt viscosity and firmer feel, allowing faster printing on suitable hotends.
- **Foaming TPU:** contains thermally activated blowing agents that expand during extrusion, producing lightweight, cushioned parts with adjustable density. Flow and temperature strongly control density, and results vary by grade.
- **Conductive and ESD TPU:** carbon-loaded for static dissipation or sensing. They are stiffer, have higher density, and need hardened nozzles in some cases because of abrasive fillers.
- **Flame-retardant TPU:** formulated to meet UL94 ratings. Verify that the rating applies to the printed geometry and thickness.
- **Biocompatible or medical-grade TPU:** certified grades exist from some manufacturers, but certification applies to the filament as supplied and does not automatically cover a printed part.
- **TPC / COPE filaments:** better heat resistance and chemical resistance, firmer, often less moisture sensitive.
- **TPA / PEBA filaments:** very lightweight with high energy return, popular for sports and footwear applications. They can require higher temperatures and careful drying.
- **TPS and soft TPE blends:** rubber-like feel with easy printing at lower temperatures, but lower strength and heat resistance.
- **Fiber-reinforced flexibles:** short carbon or glass fibers raise stiffness and lower elongation. Abrasive, so hardened nozzles are required.
- **Multi-material pairing:** TPU bonds well to some rigid materials (PLA, PETG, ABS and nylon depending on grade) for overmolded or hybrid parts. Interlayer adhesion varies between pairs and should be tested.

### Design Guidance for Flexible Parts

- **Wall thickness:** Thin walls (about 0.8 to 1.2 mm) give flexible, compliant features. Thicker walls make stiffer parts.
- **Compliant mechanisms and living hinges:** TPU tolerates repeated flexing far better than rigid plastics. Orient layers along the bending direction when possible and avoid sharp transitions.
- **Shape factor:** Account for lateral bulging and constraint in gaskets and bumpers (see the shape factor above).
- **Tolerances and fit:** Soft materials deform around mating parts, so design interference fits with a smaller allowance than for rigid parts, and test fits with the printed material.
- **Compression set and creep:** TPU slowly loses recovery under sustained compression or tension. Do not use it where precise long-term preload is required without testing.
- **Cyclic heating:** Hysteresis converts mechanical energy to heat. Rapidly cycled parts can heat up, soften and fail.
- **Attachment:** Use mechanical features (flanges, grooves, snap beads) or adhesives for mounting. Printed threads in soft TPU are generally unreliable.
- **Overhangs and bridging:** Soft filaments droop on long bridges. Add supports or design self-supporting geometry.
- **Support removal:** Same-material supports bond strongly and are hard to remove from flexible parts. Use a larger Z-gap (about 0.2 to 0.3 mm), sparse interface patterns and design to avoid supports.
- **Orientation:** Strength is lowest across layer lines, but TPU's excellent layer adhesion makes this less severe than with rigid materials.

### Chemical Resistance and Environmental Behavior

- **Generally good:** oils, greases, many aliphatic fuels and many dilute chemicals, with polyester-based grades better against oils and fuels than polyether-based grades.
- **Poor:** strong acids and bases, polar solvents (ketones, esters, DMF, DMSO, chlorinated solvents), which swell or dissolve TPU, and prolonged contact with hot water or steam, especially for polyester-based grades through hydrolysis.
- **Hydrolysis:** polyester-based TPU degrades in warm, humid conditions over time. Polyether-based or specialty grades resist this better.
- **Microbial attack:** polyester grades are more vulnerable to fungi and bacteria in humid environments. Polyether grades are more resistant.
- **UV and weathering:** aromatic TPU yellows and loses properties under UV. Aliphatic and UV-stabilized grades perform better outdoors.
- **Temperature:** TPU stays flexible at low temperature, but stiffness, strength and compression set degrade as the temperature approaches the hard-segment softening range. Continuous service temperatures are generally modest, and creep rises with temperature. Check the TDS.

Verify compatibility for the specific chemical, concentration, temperature and exposure time.

**Food contact:** A printed TPU part is not automatically food safe. Layer lines trap bacteria and residue, and colorants, additives and nozzle contamination can matter. Treat printed flexible parts as non-food-contact unless the filament manufacturer explicitly certifies the material and the part is suitably sealed.

### Post-Processing

- **Trimming and cleanup:** Use a sharp blade or flush cutters. Freezing the part can stiffen it for easier trimming, but test on a sacrificial part first [Inference].
- **Sanding:** Difficult. Soft TPU gums and tears, so cryogenic or very light wet sanding is sometimes used. Most users accept the as-printed finish.
- **Smoothing:** Common solvents either do nothing or damage the part, and effective TPU solvents are hazardous. Mechanical finishing and coatings are preferred. A heat gun can lightly smooth the surface and remove strings, with a risk of distortion.
- **Annealing:** Can relieve internal stress and slightly improve properties in some grades. Results are grade dependent, and distortion is a risk. Test on a sacrificial part first [Unverified].
- **Bonding:** Cyanoacrylate and polyurethane or flexible adhesives bond TPU well after light surface roughening. Flexible adhesives preserve part compliance. Solvent welding is generally not recommended.
- **Painting and coating:** Use flexible paints and coatings that can stretch with the part, because rigid coatings crack. Adhesion promoters help.
- **Dyeing:** TPU accepts some dyes, with results varying by grade.
- **Machining and drilling:** Difficult because soft material deforms. Use very sharp tools and slow speeds, or avoid it by designing holes into the print.

### Troubleshooting Guide

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Filament buckles, tangles or wraps around the drive gear | Gap in the filament path, too fast, too much idler tension | Close gaps, slow down, reduce retraction, adjust tension |
| Under-extrusion or gaps | Exceeding volumetric flow, partial clog, filament compression | Reduce speed, raise temperature slightly, calibrate flow |
| Clicking or grinding extruder | Excess retraction, nozzle clog, heat creep, filament crushed | Reduce retraction, verify heatsink cooling, check filament path |
| Heavy stringing | Wet filament, temperature too high, weak retraction | Dry filament, lower temperature, tune retraction, raise travel speed |
| Blobs and zits | Pressure buildup in soft filament | Tune pressure advance, adjust seam, reduce speed |
| Popping, bubbles, rough surface | Moisture | Dry thoroughly and print from a dry box |
| Weak layers | Temperature too low, wet filament, fan too high | Raise temperature, dry filament, reduce fan |
| Part sticks too hard to the bed | Over-squished first layer, very adhesive surface | Raise Z offset slightly, use a release agent, cool and flex the bed |
| First layer lifts | Bed too cool, dirty surface, speed too high | Clean the surface, raise bed temperature, slow the first layer |
| Poor bridging or sagging | Temperature too high, insufficient cooling | Raise fan, lower temperature, slow bridges, add supports |
| Rough or inconsistent surface | Pressure fluctuation, variable flow | Slow down, tune pressure advance, calibrate flow |
| Dimensions off | Elastic deformation, over-extrusion | Calibrate flow and compensate in the design |
| Nozzle clog on retraction | Molten material pulled into cool zone | Reduce retraction, lower chamber temperature, check heatsink cooling |
| Filament breaks or kinks in the path | Sharp bends or excessive friction | Use a larger-radius, low-friction path and keep spool drag low |

Behavior varies with printer, hotend, filament formulation and environment. Use the values in this reference as starting points and verify them with calibration prints.

### Safety Considerations

- Heated TPU can release volatile organic compounds and, at high temperatures, isocyanate-related degradation products [Inference, grade dependent]. Print in a ventilated area and avoid overheating or long hot-end dwell, which increases decomposition and emissions.
- Hot nozzles and beds cause burns. Allow them to cool before maintenance.
- Clearing jams in soft filament often involves hot-end work. Heat the nozzle only as needed and use appropriate protection.
- Keep thermal runaway protection enabled and do not leave heated machines unattended without appropriate safeguards.
- Dryer ovens used for filament should not be used for food, and drying temperatures should stay within the spool and dryer ratings.
- Fiber-filled or conductive flexible filaments are abrasive and produce fine dust when sanded or machined. Use wet methods or local extraction.

### Choosing Between Flexible Materials and Alternatives

| Requirement | Suggested Choice |
| --- | --- |
| General flexible parts, gaskets, bumpers | TPU about 90A to 95A |
| Very soft grips or cushioning | Soft TPU about 60A to 85A (direct drive required) |
| Easiest flexible printing, Bowden machines | Firm TPU about 95A to 98A, or TPC |
| Higher heat or chemical resistance | TPC / COPE, or specialty TPU |
| Lightweight, high energy return | TPA / PEBA or foaming TPU |
| Soft rubber feel with easy printing | TPS or soft TPE blends |
| Outdoor or UV exposure | UV-stabilized aliphatic TPU or similar |
| Humid or wet service | Polyether-based TPU |
| Oil and fuel contact | Polyester-based TPU, TPC |
| Static dissipation or sensing | Conductive or ESD TPU |
| Rigid parts with some flexibility | PETG, nylon, or semi-rigid 40D to 60D TPU |
| Elastomers with higher temperature capability | Silicone casting or specialty elastomers |

**Conclusion**

TPU, TPE and other flexible filaments extend material extrusion to rubber-like parts with outstanding abrasion resistance, tear strength and flex fatigue life. Their segmented block-copolymer structure gives wide control over hardness, but printing them is mostly a matter of managing filament compressibility: use a direct-drive extruder with a fully supported filament path, keep speeds and volumetric flow modest, retract conservatively, and keep the filament dry. Part stiffness is controlled by geometry, wall count and infill as much as by material hardness, so design and test flexible parts as non-linear, viscoelastic structures. Matching the chemistry (polyester or polyether TPU, TPC, TPA or TPS) to the service environment is as important as matching the Shore hardness.

**Related Topics**

- Hyperelastic material models and finite element analysis of elastomers
- Shore hardness measurement and conversion
- Direct-drive extruder design and flexible-filament path upgrades
- Filament drying methods and humidity-controlled storage
- Pressure advance and linear advance calibration
- Lattice structures and compliant mechanisms for tunable stiffness
- Foaming TPU and lightweight cushioning structures
- Multi-material printing and rigid-flexible interfaces
- Hydrolysis and aging of polyurethanes
- Soft robotics and pneumatic actuators in additive manufacturing
- Silicone casting from printed molds as an elastomer alternative
- Emissions, ventilation and filtration for material extrusion
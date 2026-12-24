## Filled and Composite Filaments


### Overview

Filled and composite filaments combine a thermoplastic matrix (PLA, PETG, ABS, ASA, nylon, polycarbonate, PP, TPU, PEEK and others) with a second, dispersed phase. The additive can be a reinforcing fiber (carbon, glass, aramid), a particulate or mineral (talc, calcium carbonate, metal powders, ceramic powders, wood flour), a functional filler (carbon black, graphene, carbon nanotubes, ferromagnetic powders, glow pigments) or a continuous fiber laid in by a dedicated tool path. The goals differ by filler: higher stiffness, lower warping and shrinkage, better heat deflection, electrical or thermal conductivity, magnetic response, higher density or weight, aesthetic effects, or reduced cost and environmental footprint.

Fillers also bring costs: abrasive wear on nozzles and feed hardware, reduced elongation and impact toughness, more nozzle clogging, rougher surfaces, stronger anisotropy and sometimes extra moisture sensitivity. Most of the tuning effort for composites goes to managing those costs.

**Key Points**

- A composite is a **matrix** (continuous polymer phase that carries load between filler elements and sets chemical and thermal limits) plus a **reinforcement or filler** (dispersed phase that changes stiffness, strength, thermal, electrical or aesthetic behavior).
- Short (chopped) fibers raise stiffness and reduce shrinkage and warping, but they align along the extrusion direction, making printed parts strongly anisotropic. Z-direction strength is usually not improved and is often reduced.
- Hard fillers (carbon fiber, glass fiber, many metal and ceramic powders, glow-in-the-dark pigments, some minerals) wear brass nozzles in hours. Use hardened steel, tungsten carbide, ruby-tipped or similar wear-resistant nozzles.
- Larger nozzles (0.5 to 0.8 mm) clog less often, because the nozzle diameter should be several times the fiber length or particle size.
- Filler content is quoted by weight percent (wt%) or volume percent (vol%), and the two are not interchangeable. Always check which one a supplier uses.
- The matrix still dictates drying, temperature, bed and chamber requirements. A filled nylon needs nylon drying, and a filled PLA needs PLA-like settings.
- Particulate-filled "wood," "metal" and "stone" filaments are mostly aesthetic. A metal-filled PLA is typically a plastic part with a metallic look, and it is not a metal part unless it is sintered in a separate process.
- Continuous fiber reinforcement (carbon, glass, Kevlar) gives the largest mechanical gains, close to metals in some directions, but needs dedicated hardware and design methods.
- Filler dust from sanding and machining is a respiratory hazard, so wet methods and extraction are important.

### Classification

```mermaid
flowchart TD
    A["Filled and composite filaments"] --> B["Fiber reinforced"]
    A --> C["Particulate filled"]
    A --> D["Functional filled"]
    A --> E["Continuous fiber composites"]
    B --> B1["Chopped carbon fiber (CF)"]
    B --> B2["Chopped glass fiber (GF)"]
    B --> B3["Aramid and natural fibers"]
    C --> C1["Mineral: talc, CaCO3"]
    C --> C2["Metal powder: bronze, copper, steel"]
    C --> C3["Ceramic and stone powder"]
    C --> C4["Wood, cork, coffee, bio-fillers"]
    D --> D1["Conductive: carbon black, graphene, CNT"]
    D --> D2["Magnetic: iron powder"]
    D --> D3["Thermally conductive: boron nitride, alumina"]
    D --> D4["Glow and color-shift pigments"]
    E --> E1["Co-extruded continuous fiber"]
    E --> E2["In-nozzle impregnation"]
    E --> E3["Pre-impregnated tow placement"]
```

| Class | Typical fillers | Main purpose | Typical drawbacks |
| --- | --- | --- | --- |
| Short fiber reinforced | Carbon, glass, aramid | Stiffness, low warp, heat deflection | Abrasive, brittle, anisotropic, nozzle wear |
| Mineral filled | Talc, CaCO₃, mica, glass beads | Low shrinkage, stiffness, lower cost, matte finish | Reduced toughness, moderate abrasion |
| Metal filled | Bronze, copper, brass, stainless, iron | Weight, appearance, polishability, thermal and magnetic effects | Very high density, abrasive, brittle, low strength |
| Wood and bio-filled | Wood flour, cork, bamboo, coffee, hemp | Appearance, scent, lower plastic content | Thermal degradation, clogging, moisture, lower strength |
| Conductive | Carbon black, graphene, CNT, metal | ESD safety, sensing, shielding | High resistivity variability, stiffness, brittleness |
| Thermally conductive | Boron nitride, alumina, graphite | Heat spreading | Cost, abrasion, modest conductivity gains |
| Ceramic and "stone" | Ceramic powder, marble dust | Appearance, heat resistance of additive | Abrasive, brittle |
| Continuous fiber | Carbon, glass, aramid tows | Structural strength and stiffness | Specialized hardware, design effort, cost |
| Binder-based sinterable | Metal or ceramic powder in a polymer binder | Metal or ceramic parts after debinding and sintering | Multi-step process, shrinkage, equipment |

### Composite Fundamentals

#### Filler fractions

Suppliers specify filler by mass or volume. Converting between them requires the densities. For a filler of density $\rho_f$ and matrix of density $\rho_m$, with filler mass fraction $w_f$, the filler volume fraction is:

$$\phi_f = \frac{w_f/\rho_f}{w_f/\rho_f + (1 - w_f)/\rho_m}$$

**Example**

A nylon matrix ($\rho_m = 1.14$ g/cm³) with 15 wt% carbon fiber ($\rho_f = 1.80$ g/cm³):

$$\phi_f = \frac{0.15/1.80}{0.15/1.80 + 0.85/1.14} = \frac{0.0833}{0.0833 + 0.7456} \approx 0.101$$

That is about 10 vol%. For a metal powder such as bronze ($\rho_f \approx 8.8$ g/cm³) at 80 wt% in PLA ($\rho_m = 1.24$ g/cm³), the volume fraction is only about 26%, which is why heavily loaded metal filaments still behave mechanically like a brittle plastic.

#### Composite density

The density of the composite follows a rule of mixtures:

$$\rho_c = \phi_f \rho_f + (1 - \phi_f)\rho_m$$

**Example**

Using the nylon example above, $\rho_c \approx (0.101)(1.80) + (0.899)(1.14) \approx 1.21$ g/cm³. Voids lower the real density, so measured values of printed parts are often a few percent lower.

#### Stiffness: rules of mixtures and Halpin-Tsai

For aligned continuous fibers loaded along the fiber direction, the modulus is estimated by the Voigt (parallel) rule of mixtures:

$$E_{\parallel} = \phi_f E_f + (1 - \phi_f)E_m$$

Transverse to the fibers, the Reuss (series) estimate gives a lower bound:

$$\frac{1}{E_{\perp}} = \frac{\phi_f}{E_f} + \frac{1 - \phi_f}{E_m}$$

**Example**

Continuous carbon fiber ($E_f = 230$ GPa) at $\phi_f = 0.25$ in a nylon matrix ($E_m = 1.5$ GPa):

$$E_{\parallel} = 0.25(230) + 0.75(1.5) \approx 58.6\ \text{GPa}$$



$$\frac{1}{E_{\perp}} = \frac{0.25}{230} + \frac{0.75}{1.5} \approx 0.5011 \;\Rightarrow\; E_{\perp} \approx 2.0\ \text{GPa}$$

The stiffness along the fibers is nearly 40 times that of the matrix, while across the fibers it barely moves. This is the origin of strong anisotropy in fiber composites. Real printed parts fall below the Voigt estimate because of fiber misalignment, voids and imperfect impregnation.

For short fibers, the **Halpin-Tsai** equations are a widely used semi-empirical estimate:

$$\frac{E_c}{E_m} = \frac{1 + \zeta \eta \phi_f}{1 - \eta \phi_f}, \qquad \eta = \frac{E_f/E_m - 1}{E_f/E_m + \zeta}$$

where $\zeta$ depends on fiber geometry (often $\zeta = 2\,(l/d)$ for longitudinal modulus, with $l$ the fiber length and $d$ the diameter). Halpin-Tsai predictions assume good dispersion and bonding, and they overpredict the stiffness of printed short-fiber parts, which contain voids and partial fiber alignment [Inference].

#### Fiber length and the critical length

Load transfers from matrix to fiber through interfacial shear. A fiber must exceed a **critical length** $l_c$ to reach its full strength before the interface fails:

$$l_c = \frac{\sigma_f d}{2 \tau_i}$$

where $\sigma_f$ is the fiber tensile strength, $d$ the fiber diameter and $\tau_i$ the interfacial shear strength.

**Example**

For carbon fiber with $\sigma_f = 3500$ MPa, $d = 7\ \mu\text{m}$ and $\tau_i = 40$ MPa:

$$l_c = \frac{3500 \times 7}{2 \times 40} \approx 306\ \mu\text{m}$$

Chopped fibers in filament are typically only about 50 to 300 µm long after compounding and extrusion shear. Most of them are therefore at or below the critical length, which is why short-fiber composites gain stiffness much more than strength. Continuous fibers avoid this limit entirely.

#### Aspect ratio

Fiber aspect ratio $l/d$ governs reinforcement efficiency. Higher aspect ratios give better reinforcement but also raise melt viscosity and the risk of clogging and fiber breakage. Printing shear reduces fiber length further, so a filament's quoted fiber length is not the length in the printed part.

#### Thermal expansion and shrinkage

Fillers with low coefficients of thermal expansion (CTE) reduce the composite's CTE and shrinkage. A simple bound uses the rule of mixtures for CTE weighted by modulus (Schapery-type estimates exist for more accurate results). Carbon fiber has a slightly negative CTE along its axis, so carbon-filled parts shrink very little in the print direction and more across it. This makes shrinkage anisotropic, so scale factors should be calibrated per axis [Inference].

### Fiber Reinforced Filaments

#### Chopped carbon fiber (CF)

- **Effect:** large increase in stiffness (often 1.5 to 3 times the unfilled modulus at typical loadings), lower warping and shrinkage, higher heat deflection temperature, a matte black surface that hides layer lines.
- **Typical loadings:** about 5 to 20 wt% in filament, occasionally higher.
- **Trade-offs:** lower elongation and impact toughness, stronger anisotropy, abrasive, electrically conductive (a short-circuit risk near electronics), and carbon dust is a respiratory irritant.
- **Common matrices:** PLA-CF, PETG-CF, ABS-CF, nylon-CF (PA6, PA12, PA66), PC-CF, PP-CF, PPS-CF, PEEK-CF and PEKK-CF.
- **Tip:** nylon-CF and PC-CF are popular because the fiber offsets the matrix's tendency to warp while keeping reasonable toughness.

#### Chopped glass fiber (GF)

- **Effect:** large stiffness and strength gains, lower shrinkage, good dimensional stability, higher heat deflection.
- **Trade-offs:** even more abrasive than carbon fiber, rougher surface (fibers sometimes protrude), electrically insulating (an advantage over CF), loss of elongation and a tendency to brittleness.
- **Common matrices:** nylon-GF, PP-GF, PETG-GF, ASA-GF, PC-GF, PPS-GF.
- **Hazard:** glass fiber dust and fragments irritate skin, eyes and lungs.

#### Aramid and natural fibers

- **Aramid (Kevlar-type):** high toughness and tensile strength, low density, difficult to cut and sand, and fibers fuzz on surfaces. Mostly used as continuous tow rather than chopped fiber in FFF.
- **Natural fibers (flax, hemp, jute, cellulose):** lower density and cost, but limited thermal stability, moisture sensitivity and variable quality. Keep the nozzle temperature low enough to avoid charring.

#### Typical effect on properties

| Property | Unfilled matrix | Short-fiber filled (typical trend) |
| --- | --- | --- |
| Stiffness (modulus) | Baseline | Large increase (about 1.5 to 4 times, filler dependent) |
| Tensile strength (XY) | Baseline | Moderate increase, sometimes small |
| Z-direction strength | Baseline | Flat or reduced |
| Elongation at break | Baseline | Strongly reduced |
| Impact toughness | Baseline | Often reduced |
| Heat deflection | Baseline | Increased |
| Shrinkage and warp | Baseline | Reduced |
| Surface finish | Glossy or smooth | Matte, possibly rough |
| Nozzle wear | Low | High |

Values depend heavily on matrix, loading, fiber length and print settings, and datasheet values may come from molded specimens. Printed properties should be verified with test coupons [Unverified].

### Particulate and Mineral Filled Filaments

- **Talc, calcium carbonate and mica:** inexpensive fillers that stiffen, reduce shrinkage and give a matte surface. Common in filled PP and PETG blends and in some "matte" PLA formulations. Moderate abrasion, and loss of toughness at high loadings.
- **Glass beads and hollow microspheres:** glass beads reduce warping and give isotropic reinforcement. Hollow microspheres lower density but are fragile and can crush in the extruder.
- **Ceramic and stone powders:** appearance fillers with a gritty feel. They are abrasive and brittle.
- **Wood, cork and other bio-fillers:** give a natural look and often a distinctive smell. They absorb moisture, can carbonize at high nozzle temperatures (commonly kept below about 200 to 220 °C for PLA-based blends) and clog small nozzles. Temperature changes in a single print can produce color banding that resembles wood grain, which some users exploit deliberately.
- **Coffee, hemp, algae and similar waste-stream fillers:** marketed for sustainability. Real sustainability benefits depend on matrix, filler share and processing, so claims should be read critically [Inference].

### Metal and Heavy Filled Filaments

- **Metal powders (bronze, copper, brass, steel, aluminum, iron):** loaded at roughly 50 to 90 wt% in a PLA or similar binder. They produce heavy, cold-feeling parts that can be sanded and polished, sometimes patinated with chemicals. They are not metal parts, and mechanical properties are generally lower than the base polymer. Because loading is by weight and metal is dense, the volume fraction is much lower than the weight fraction suggests.
- **Abrasion:** very high. A hardened or wear-resistant nozzle is required.
- **Density effects:** printed parts can be 2 to 4 times denser than the base plastic.
- **Magnetic filaments:** iron-powder-filled grades are attracted to magnets but are not themselves strong magnets unless magnetized separately, and the response is weak.
- **Tungsten and other heavy fillers:** used for radiation attenuation or weight in specialized grades. Hazard handling and verified attenuation data are needed for any shielding claim.
- **Sinterable (binder) filaments:** metal or ceramic powder in a high loading (often 80 to 90 vol% powder) in a polymer binder. After printing, the part goes through debinding and furnace sintering to produce a metal or ceramic part with significant shrinkage (commonly around 15 to 20% linear, geometry dependent), which must be built into the design. This route needs additional equipment and process control [Inference for specific products].

### Functional Filled Filaments

#### Electrically conductive

Conductive filaments use carbon black, graphene, carbon nanotubes, carbon fiber or metal particles in a matrix such as PLA, TPU or ABS. Electrical conduction in particulate composites follows **percolation**: conductivity rises sharply once filler content exceeds a critical volume fraction $\phi_c$:

$$\sigma \propto (\phi - \phi_c)^{t}$$

where $\sigma$ is the electrical conductivity, $\phi$ the filler volume fraction, $\phi_c$ the percolation threshold and $t$ a critical exponent (often around 1.3 to 2 for three-dimensional networks). Carbon black and nanotube composites can percolate at a few volume percent, while spherical metal particles may need more than 20 vol%.

**Considerations:**

- Printed resistivity is much higher than bulk metals, often in the range of ohm-centimeters to kilo-ohm-centimeters, and it is anisotropic (lower along the print direction than across layers).
- Resistance varies with print temperature, flow, layer height and part geometry, and it may drift over time or with strain.
- ESD-safe grades target surface resistivity in the static-dissipative range, and verification should use the relevant standard test methods.
- Conductive TPU is used for flexible strain and pressure sensors, and its resistance changes with deformation.
- Do not use these filaments for mains-voltage conductors or power distribution.

#### Thermally conductive

Fillers such as boron nitride, alumina and graphite raise thermal conductivity for heat-spreading parts. Gains are modest in FFF because of voids and layer interfaces, and conductivity is anisotropic.

#### Glow-in-the-dark, color-shifting and special-effect

- **Phosphorescent (glow) pigments:** strontium aluminate-type pigments are strongly abrasive and require hardened nozzles.
- **Thermochromic and photochromic pigments:** change color with temperature or light. They are sensitive to print temperature, so overheating can damage the effect.
- **Sparkle, pearl and metallic pigments:** mica or aluminum flakes produce visual effects, and they can orient with the flow to produce directional sheen.

#### EMI shielding and radiation shielding

Conductive or heavy-element fillers can provide some electromagnetic or radiation attenuation. Performance depends on filler content, geometry and part thickness, and shielding claims should be verified by measurement for the target frequency or energy range.

### Continuous Fiber Reinforcement

Continuous fiber composites place unbroken fibers along the load path, which removes the critical-length limitation of chopped fibers. Common approaches:

| Approach | Description | Notes |
| --- | --- | --- |
| Co-extrusion (dual nozzle) | A second nozzle lays dry or pre-impregnated fiber tow into the printed matrix | Requires a dedicated head and tow-handling hardware |
| In-nozzle impregnation | Dry fiber is fed into the hot nozzle and wetted with matrix polymer | Wetting quality governs strength |
| Pre-impregnated filament | Tow with matrix already infused is fed as a composite filament | More consistent, higher filament cost |
| Robotic tow placement | Industrial systems place fiber with a robotic path | Large parts, typically industrial |

**Design principles:**

- Fiber paths must follow principal load directions. Continuous fiber adds little in directions without fiber.
- Fibers cannot make tight turns, so minimum turning radii apply and slicing software must manage fiber paths and cut points.
- Inside the part, fibers are usually laid in concentric rings, isotropic lattices or along custom paths, with the matrix (often nylon) filling the rest.
- Compression, bearing and interlaminar properties depend heavily on the matrix and on void content.
- Hardware must manage tow tension, cutting, nozzle clean-out and fiber breakage.

**Example**

A nylon part reinforced with a concentric ring of continuous carbon fiber at a local fiber volume fraction of 25% has an estimated longitudinal modulus of about 58 GPa in the fiber direction (see the Voigt calculation above), against about 1.5 GPa for unreinforced nylon. In practice, printed continuous fiber composites commonly reach well under the ideal rule-of-mixtures value because of voids, fiber waviness and partial impregnation [Inference].

### Moisture and Drying

Matrix polymer chemistry controls the drying need, and fillers can change it.

- **Nylon, PETG, PC and TPU matrices:** require drying as for the unfilled materials, even when carbon or glass fibers are present. Fibers do not remove the matrix's moisture sensitivity.
- **Wood, cellulose and bio-fillers:** absorb moisture strongly, and moisture promotes bubbling, steam and surface defects. Dry at modest temperatures (about 40 to 50 °C for wood-PLA, subject to the TDS), because heat degrades natural fillers.
- **Mineral and metal filled PLA:** dry per the PLA guidance (about 45 to 55 °C for several hours), subject to the TDS.
- **Carbon black and graphene fillers:** may adsorb moisture and affect melt behavior.
- **Moisture symptoms:** popping, rough or foamy surfaces, stringing and weak layers, as with unfilled materials.
- **Storage:** sealed dry box with desiccant. Rough filament surfaces and fibers can also make filament more tangle- or snap-prone when brittle.

Drying temperature and time depend on the matrix and spool and should follow the manufacturer's TDS.

### Printer and Hardware Considerations

- **Nozzle:** Brass wears quickly with abrasive fillers, often within tens to hundreds of grams for carbon fiber, glass fiber, metal or glow pigments, though wear rates vary widely. Use hardened steel, tungsten carbide, ruby-tipped or similar nozzles. Hardened steel has lower thermal conductivity than brass, so raise the nozzle temperature slightly or reduce speed.
- **Nozzle diameter:** 0.4 mm is workable for fine chopped fibers, but 0.5 to 0.8 mm nozzles reduce clogging and improve flow with long fibers or coarse particles.
- **Other wear parts:** Extruder drive gears, PTFE tubes, heat breaks and Bowden couplers also wear. Hardened gears and short filament paths help.
- **Extruder:** Direct drive with strong grip is preferred. Rigid, brittle composite filaments can snap in tight bends.
- **Hotend:** The matrix controls temperature capability. All-metal hotends are needed for high-temperature matrices.
- **Bed and chamber:** Follow the matrix requirements. Fiber-filled grades warp less than unfilled grades, but they are not warp-free.
- **Electrical safety:** Conductive fibers and fillers (carbon, metal) can bridge electronics. Keep carbon dust and filament debris away from boards and connectors.
- **Cooling:** Part cooling follows the matrix requirements. Filled grades often tolerate fan better because shrinkage is lower, but layer adhesion still benefits from less cooling.

### Print Tuning Workflow

```mermaid
flowchart TD
    A["Identify matrix and filler type"] --> B["Dry per matrix and filler requirements"]
    B --> C["Install wear-resistant nozzle and check feed path"]
    C --> D["Temperature tower within matrix window"]
    D --> E["Flow calibration: single-wall cube"]
    E --> F["Retraction and pressure advance tuning"]
    F --> G["Cooling and bed adhesion per matrix"]
    G --> H["Per-axis shrinkage calibration"]
    H --> I["Print mechanical test coupons in each orientation"]
    I --> J{"Properties acceptable?"}
    J -->|"Clogs or under-extrusion"| C
    J -->|"Weak layers"| D
    J -->|"Rough or gappy walls"| E
    J -->|"Warp or dimensional error"| H
    J -->|"Yes"| K["Save profile"]
```

#### Step 1: Identify the matrix and filler

Read the TDS. Note the matrix polymer, the filler type, the loading (wt% or vol%), the recommended nozzle type, nozzle temperature, bed temperature, drying conditions and any speed limits. The matrix sets nearly every thermal setting.

#### Step 2: Dry and prepare the feed path

Dry per the matrix guidance. Inspect the filament path, replace worn PTFE tubes, and make sure there are no sharp bends where brittle filament could break.

#### Step 3: Install a suitable nozzle

Use a wear-resistant nozzle and consider 0.5 mm or larger for fibrous or coarse fillers. Re-tune the temperature, because hardened steel and tungsten carbide transfer heat differently from brass.

#### Step 4: Temperature

Run a temperature tower across the matrix's window, usually starting at the upper half of the range because fillers lower melt flow and heat transfer:

- Filled PLA: roughly 200 to 230 °C (wood and bio-filled grades often at the low end of that range)
- Filled PETG: roughly 235 to 260 °C
- Filled ABS or ASA: roughly 240 to 270 °C
- Filled nylon: roughly 260 to 300 °C
- Filled PC: roughly 270 to 310 °C
- Filled PP: roughly 220 to 260 °C
- Filled TPU: roughly 215 to 240 °C
- Filled PPS, PEEK and PEKK: follow the high-temperature polymer guidance

Evaluate layer adhesion with break tests, surface quality and stringing. Choose the lowest temperature that gives strong layers and reliable feeding.

#### Step 5: Flow calibration and volumetric limit

Print a single-wall cube and measure wall thickness with calipers, then adjust the flow multiplier until it matches the target line width. Check the required volumetric flow:

$$Q = w \cdot h \cdot v$$

where $Q$ is volumetric flow in mm³/s, $w$ is extrusion width in mm, $h$ is layer height in mm and $v$ is print speed in mm/s.

**Example**

With $w = 0.6$ mm, $h = 0.24$ mm and $v = 40$ mm/s:

$$Q = 0.6 \times 0.24 \times 40 = 5.76\ \text{mm}^3/\text{s}$$

Filled melts are typically more viscous and conduct heat differently, so the usable volumetric flow is often lower than for the unfilled matrix on the same hotend [Inference, hardware dependent]. Exceeding it causes under-extrusion and weak layers.

#### Step 6: Retraction and pressure advance

Use moderate retraction. Excess retraction pulls filler-rich melt into the cool zone and promotes clogs, and abrasive filament also wears gears with each retraction. Direct drive typically uses roughly 0.5 to 1.5 mm and Bowden 3 to 6 mm, adjusted for the matrix. Calibrate pressure advance (Klipper) or linear advance (Marlin), because composite melts often show different pressure response from the base polymer.

#### Step 7: Cooling, adhesion and first layer

Follow the matrix's recommendations. Fiber and mineral filled materials generally warp less, so they are somewhat easier on adhesion, but the first layer still needs a clean, level surface and a good squish. Use brims for large parts when the matrix is warp-prone.

#### Step 8: Orientation, shrinkage and mechanical verification

Print calibration parts and measure each axis separately, because fiber alignment makes shrinkage anisotropic. If the measured linear shrinkage along an axis is $S$, scale the model by:

$$k = \frac{1}{1 - S}$$

Print tensile or bending test coupons in flat, on-edge and upright orientations to measure the real anisotropy before relying on datasheet values.

### Example Slicer Profile

**Example**

A generic starting point for carbon-fiber filled nylon (PA-CF) on a 0.6 mm hardened nozzle, direct drive, in a PrusaSlicer-style key-value format. Treat these values as starting points, not a validated profile.

```ini
# Carbon-fiber filled nylon starting profile (generic, 0.6 mm hardened nozzle, direct drive)
filament_type = PA
filament_diameter = 1.75
filament_density = 1.20
temperature = 280
first_layer_temperature = 285
bed_temperature = 85
first_layer_bed_temperature = 90
extrusion_multiplier = 0.98
min_fan_speed = 0
max_fan_speed = 15
bridge_fan_speed = 40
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
max_volumetric_speed = 8
layer_height = 0.24
first_layer_height = 0.3
extrusion_width = 0.65
brim_width = 8
support_material_contact_distance = 0.25
seam_position = aligned
```

For glass-fiber filled grades, use a similar profile and expect a rougher surface. For wood or bio-filled PLA, drop the nozzle temperature toward 195 to 210 °C, avoid long pauses at temperature and use a 0.5 mm or larger nozzle. For metal-filled PLA, use roughly 200 to 220 °C, a hardened nozzle, slower speeds and a short, well-supported feed path. For conductive grades, follow the supplier's settings and keep layer height and flow consistent, because resistance depends on them.

Equivalent Klipper pressure advance setting (value must be calibrated per printer and filament):

```ini
[extruder]
pressure_advance: 0.05
```

**Output**

With a dry spool, a wear-resistant nozzle and a tuned profile, expect:

- Matte surfaces with reduced layer-line visibility, particularly for carbon fiber
- Stiff parts with low warping and good dimensional stability
- Reduced elongation at break and more brittle failure than the unfilled matrix
- Strong directional dependence of stiffness and shrinkage, with Z-direction properties lagging XY
- Slow, visible nozzle wear over successive spools [Inference]

### Mechanical Design Guidance

- **Anisotropy:** Short fibers align along the extrusion path, so stiffness is high along the road and low across and between layers. Orient parts so principal loads run along printed roads, and avoid loading layer interfaces in tension.
- **Stress concentrations:** Reduced ductility makes filled materials more notch-sensitive. Use generous fillets and avoid sharp internal corners.
- **Stiffness is not toughness:** Stiffer parts can fail in a brittle manner. For impact or snap-fit applications, unfilled or toughened grades often outperform filled grades.
- **Wall count and infill:** In short-fiber parts, perimeters carry most of the load because the fibers align along them. Several perimeters with moderate infill are a typical structural compromise.
- **Threads and inserts:** Heat-set or press-fit metal inserts are usually more reliable than printed threads in brittle composites.
- **Conductivity:** Carbon-filled parts conduct electricity. Do not use them as insulators near electronics, and consider galvanic effects when carbon-filled parts contact aluminum or steel in wet environments [Inference].
- **Creep and temperature:** Fillers raise heat deflection, but sustained loading still causes creep. Use manufacturer creep data and keep service temperature well below the matrix limits.
- **Fatigue:** Short fibers can initiate cracks at fiber ends, and the fatigue behavior of printed composites is highly dependent on void content and orientation. Test under realistic loading.
- **Weight:** Metal and mineral fillers add mass, which matters for moving parts.
- **Continuous fiber design:** Place fibers along load paths, avoid sharp fiber turns and design the matrix-only regions to carry transverse and bearing loads.

### Chemical, Environmental and Safety Behavior

- **Chemical resistance:** Generally set by the matrix. Fillers can make weak interfaces that allow fluids to wick along fiber-matrix boundaries, so chemical resistance of a composite can be lower than that of the unfilled polymer in long exposure [Inference].
- **UV and weathering:** Carbon black and carbon fiber can improve UV resistance of the matrix, while wood and natural fibers degrade, fade and weather unevenly outdoors.
- **Moisture in service:** Natural-fiber and nylon-based composites swell and weaken when they absorb water.
- **Corrosion:** Metal-filled parts can oxidize or patinate at the surface, and iron-filled grades can rust.
- **Food contact:** A printed composite part is not automatically food safe. Fillers, pigments and rough surfaces can leach, shed particles or trap residue. Treat filled parts as non-food-contact unless the manufacturer certifies the material and the part is suitably sealed.
- **Dust:** Sanding or machining carbon fiber, glass fiber, metal or mineral filled parts produces fine dust. Use wet methods or local extraction with appropriate respiratory and eye protection, and avoid blowing dust with compressed air.
- **Fumes:** The matrix determines emissions, though some fillers and degradation of natural fibers add odor and combustion products. Print in a ventilated area.
- **Handling:** Glass fiber and carbon fiber can cause skin irritation, so use gloves when handling dust or broken filament.
- **Fire and thermal safety:** Keep thermal runaway protection enabled. Carbon-filled filament dust can ignite or short electronics, so keep the machine clean.
- **Regulatory or shielding claims:** Flame-retardant, ESD, EMI-shielding and radiation-shielding performance must be verified for the printed geometry, thickness and orientation, since datasheet ratings for molded specimens do not automatically transfer.

### Post-Processing

- **Sanding:** Filled materials often sand well, but abrasives clog and dust is hazardous. Use wet sanding, fresh abrasives and appropriate protection. For carbon fiber, aggressive sanding can expose fibers and fuzz.
- **Polishing metal-filled parts:** Progressive wet sanding followed by metal polish and optional patination produces a convincing metallic look. Verify that chemicals used are compatible with the matrix.
- **Sealing and finishing:** Wood and bio-filled parts can be stained, oiled or sealed to protect against moisture. Clear coats and epoxy resins can seal porous or rough surfaces.
- **Annealing:** For semicrystalline matrices (nylon, PP, PEEK), annealing may raise crystallinity and stability, with the same shrinkage and warp risks as the unfilled polymer. Fillers can reduce distortion by stiffening the part. Test on sacrificial parts first [Inference].
- **Debinding and sintering:** For sinterable filaments, follow the manufacturer's furnace profile and part-design rules. Debinding may use solvent, catalytic or thermal steps, and each step has hazards.
- **Bonding:** Adhesive choice follows the matrix. Roughen the surface and use structural adhesives, and consider mechanical fasteners for brittle composites.
- **Machining and drilling:** Filled materials machine well with sharp carbide tools, and tool wear is higher than with unfilled plastics. Use dust control.
- **Painting and coating:** Prime and paint following the matrix guidance. Conductive coatings and plating processes exist for non-conductive parts, but require process-specific preparation.

### Troubleshooting Guide

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Nozzle clogs repeatedly | Nozzle too small for filler, temperature too low, long pauses | Use 0.5 to 0.8 mm nozzle, raise temperature slightly, avoid dwell, purge before restarting |
| Under-extrusion | Exceeding volumetric flow, filler-rich melt, partial clog | Slow down, raise temperature, calibrate flow, check feed path |
| Brass nozzle opening widened | Abrasive wear | Use a hardened or wear-resistant nozzle, replace worn nozzles |
| Extruder gear chewing or slipping | Hard filler wearing the gear, tension problems | Use a hardened gear, adjust tension, shorten the path |
| Filament snaps in the feed path | Brittle filled filament and sharp bends | Use large-radius guides, store dry and avoid tight bends |
| Popping, bubbles, rough surface | Moisture in matrix or filler | Dry per the matrix and filler guidance |
| Burnt smell, dark specks (wood or bio-filled) | Filler charring | Lower temperature, avoid long hot dwell, purge |
| Rough or fuzzy surface | Protruding fibers, coarse filler | Use larger nozzle, reduce temperature or speed, consider sanding or coating |
| Weak layers | Temperature too low, wet filament, too much cooling | Raise temperature, dry filament, reduce fan |
| Brittle parts | High filler content, wrong orientation, degraded matrix | Orient loads along roads, use a tougher grade, check for thermal degradation |
| Warping persists | Matrix shrinkage, cold chamber, drafts | Follow matrix guidance on bed, chamber and adhesion, add brims |
| Dimensions differ per axis | Anisotropic shrinkage from fiber alignment | Calibrate and scale each axis separately |
| Inconsistent conductivity | Variable flow, temperature or layer geometry | Standardize print settings, measure resistance on test parts |
| Poor adhesion to bed | Matrix-specific surface needs | Follow matrix guidance, clean and prepare the surface |
| Dust or fiber fuzz on parts | Fiber exposure from sanding or handling | Seal with coating, handle with gloves, control dust |

Behavior varies with printer, hotend, filament formulation and environment. Use the values in this reference as starting points and verify them with calibration prints and test coupons.

### Choosing Between Filled Filament Types

| Requirement | Suggested Choice |
| --- | --- |
| Stiff, low-warp functional parts with good toughness | Nylon-CF or PC-CF |
| Stiff, low-warp, electrically insulating parts | Glass-fiber filled nylon, PP or PETG |
| Stiff PLA for rigid jigs and prototypes | PLA-CF (low heat resistance remains) |
| High-temperature, chemically resistant stiff parts | CF-filled PPS, PEEK or PEKK |
| Warp-free large parts at lower cost | Mineral-filled or glass-bead filled grades |
| Natural look, lightweight appearance parts | Wood, cork or bio-filled PLA |
| Heavy, polishable decorative parts | Metal-filled PLA |
| Metal parts via furnace processing | Sinterable binder filaments, or metal-FFF systems |
| ESD protection or flexible sensors | Conductive PLA, ABS or TPU |
| Maximum structural performance | Continuous fiber reinforced composites |
| Impact toughness, snap fits | Unfilled or toughened grades instead of filled |
| Lowest-effort functional printing | PETG |

**Conclusion**

Filled and composite filaments extend the property range of material extrusion by pairing a familiar polymer matrix with fibers, particles or functional additives. Short carbon and glass fibers deliver stiffness, dimensional stability and reduced warping at the cost of toughness, isotropy and nozzle life. Particulate and bio-fillers mainly change appearance, weight and cost. Conductive and functional fillers add electrical, thermal or magnetic behavior with percolation-limited performance. Continuous fibers deliver the largest structural gains but need specialized hardware and design. Reliable results depend on wear-resistant nozzles, larger nozzle diameters where appropriate, matrix-appropriate drying and temperatures, per-axis shrinkage calibration, dust control and mechanical testing in the intended load orientation, because printed composite properties differ substantially from datasheet values.

**Related Topics**

- Micromechanics of composites: rules of mixtures, Halpin-Tsai and critical fiber length
- Hardened, tungsten carbide and ruby-tipped nozzle selection
- Anisotropy and orientation-dependent testing of printed parts
- Continuous fiber fabrication hardware and toolpath planning
- Percolation theory and printed electronics
- Binder-based metal and ceramic extrusion: debinding and sintering
- Nylon, PC and PEEK matrices for composite filaments
- Filament drying methods and humidity-controlled storage
- Fiber dust hazards, extraction and personal protective equipment
- Pellet extrusion of fiber-filled and recycled composites for large-format printing
- Bio-based and natural-fiber composites and their durability
- Environmental stress cracking, fatigue and creep in printed composites
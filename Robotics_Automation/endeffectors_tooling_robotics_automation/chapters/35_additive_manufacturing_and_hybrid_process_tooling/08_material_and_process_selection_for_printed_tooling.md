## Material and Process Selection for Printed Tooling


### Introduction

**Printed tooling** is any production aid made by additive manufacturing (AM) that sits between the robot and the work: grippers and soft jaws, vacuum plates, fixtures and nests, drill and weld jigs, check gauges, calibration artifacts, docking stands, and molds or forming tools. **Selection** means choosing a *process-material pair* (for example, MJF polyamide 12, or PBF-LB AlSi10Mg), because in AM the process sets the achievable properties as much as the material name does.

The same polymer can show very different stiffness, strength, tolerance, and surface quality depending on the process, the build orientation, the machine, and the post-processing. A datasheet value is a starting point, not a design allowable.

The **TCP (Tool Center Point)** is the reference frame on the tool at the contact or process point. Material choice affects it through mass, thermal growth, creep, and moisture swelling, so those effects must be part of the selection.

**Key Points**

- Treat selection as a gated multi-criteria decision. First apply pass/fail gates (temperature, chemistry, size, regulation), then rank the survivors with weighted scores, then validate with coupons and function tests.
- The process-material pair is the unit of selection. Orientation and post-processing are part of the choice.
- Stiffness-limited, strength-limited, and cost-limited designs use different material indices. Printed polymers rarely win on stiffness-per-mass against aluminium, but win on geometry, lead time, and low quantity.
- Datasheet values need knockdown factors for orientation, temperature, humidity, sustained load, and fatigue before they become design allowables.
- Thermal expansion, moisture swelling, and creep often dominate accuracy errors in polymer tooling before strength does.
- Scoring results depend on the weights. Always run a sensitivity check, because a small weight change can reorder the ranking.
- Printed tooling in a safety-critical load path needs documented margins, proof testing, and an inspection and retirement plan.

### Scope and Terminology

The ISO/ASTM 52900 terminology groups AM into seven process categories, five of which are common for tooling:

| Category | Common name | Tooling relevance |
| --- | --- | --- |
| Material extrusion | FFF/FDM, pellet extrusion, continuous-fiber extrusion | Most common for jaws, brackets, fixtures |
| Vat photopolymerization | SLA, DLP | Fine detail, smooth surface, molds and soft-actuator cores |
| Powder bed fusion | SLS, MJF (polymer); PBF-LB (metal) | Tough production grippers; metal tools with internal channels |
| Material jetting | PolyJet-class | Multi-material fingers, graded compliance |
| Binder jetting | Sand, metal | Large sand molds, small metal series |
| Directed energy deposition | DED, WAAM | Large metal fixtures, tooling bases, repair |
| Sheet lamination | LOM, ultrasonic | Rare for tooling |

Terms used below:

- **Gate**: a pass/fail requirement that removes a candidate regardless of how well it scores elsewhere.
- **Material index**: a combination of properties that ranks materials for one design objective, such as minimum mass at a fixed bending stiffness.
- **Knockdown factor**: a multiplier below 1 applied to a datasheet value to account for an adverse condition.
- **HDT (heat deflection temperature)**: the temperature at which a standard bar deflects a set amount under a set load. It is a comparison number, not a safe continuous service temperature.

### Defining Requirements

Selection quality is limited by requirement quality. Capture each requirement with a number, a unit, and a source (calculation, measurement, or customer spec).

| Requirement group | Questions to answer | Typical way to quantify |
| --- | --- | --- |
| Mechanical load | Peak force, sustained force, impact, cyclic loading | Grip force, payload acceleration, pull-out load, cycle count |
| Stiffness | Allowed deflection at the TCP or contact | Deflection limit in mm under the working load |
| Thermal | Surface temperature of the tool in service, heat sources, cooling | Maximum and sustained temperature, spatial gradients |
| Chemical | Oils, coolants, cleaning agents, solvents, sterilants | Named fluids, concentration, exposure time |
| Accuracy | Locating tolerance, repeatability, flatness | Tolerance band per critical feature |
| Surface | Friction, cleanliness, marking, abrasion | Roughness, friction coefficient, allowed particle shedding |
| Electrical | ESD control, conductivity, insulation | Resistance range per the applicable ESD standard |
| Regulatory | Food contact, medical, flame rating, cleanroom | Required compliance statements |
| Size | Largest envelope, wall thickness, feature scale | Bounding box, minimum feature |
| Quantity and life | Number of sets, replacement interval | Units per year, cycles to wear-out |
| Schedule and cost | Lead time, budget, acceptable unit cost | Days, currency units per tool |
| Safety | Consequence of failure, people nearby | Risk assessment result |

Classify each requirement as a **gate** (must pass) or an **objective** (score it). For example, "survives 60 °C coolant spray" is a gate, whereas "lower cost" is an objective.

### Process Families

All figures below are indicative. [Inference] They vary with machine, parameters, geometry, and calibration, so confirm them with a test part.

| Process | Typical materials | Typical dimensional accuracy | Strengths for tooling | Limitations |
| --- | --- | --- | --- | --- |
| FFF/FDM | PLA, PETG, ABS, ASA, PC, PA, PA-CF, PEI, PEEK/PEKK, TPU | About ±0.2–0.5 mm, or ±0.5 % | Low cost, large parts, fast iteration, insert pauses, wide material range | Anisotropy, visible layers, porosity, tolerance drift on large parts |
| Continuous-fiber FFF | Nylon with carbon, glass, or aramid fiber | Similar to FFF | Very high in-fiber stiffness and strength | Machine-specific, fiber routing rules, directional properties |
| SLA/DLP | Standard, tough, high-temperature, flexible, filled photopolymers | About ±0.1 mm | Smooth surface, fine detail, watertight | Brittleness in many resins, UV and moisture ageing, wash and post-cure |
| SLS | PA12, PA11, filled PA, TPU, PP | About ±0.3 % with a floor near ±0.3 mm | Support-free, tough, near-isotropic, nestable | Powder removal, rough surface, porosity unless sealed |
| MJF | PA12, PA11, TPU, PP | Similar to SLS | Dense nesting, consistent parts, good for small series | Gray color, powder removal, surface porosity |
| Material jetting | Rigid and rubber-like photopolymers | About ±0.1 mm | Multi-durometer in one part, high resolution | Lower strength and heat resistance, ageing, cost |
| PBF-LB (metal) | AlSi10Mg, 316L, 17-4PH, maraging steel, Ti-6Al-4V, Inconel 718 | About ±0.1–0.2 mm before machining | Internal channels, topology-optimized shapes, high temperature | Cost, supports, residual stress, heat treatment, machining of interfaces |
| Binder jetting (sand) | Sand with binder | About ±0.3–0.5 mm | Large molds and cores for casting fixtures | Casting step needed, size and cost of process |
| DED/WAAM | Steels, Al, Ti, Ni alloys | Rough as built, large machining allowance | Large metal bases and repair | Heavy post-machining, high heat input |

**Surface roughness (indicative, as-built Ra)**

| Process | Typical Ra | Comment |
| --- | --- | --- |
| FFF | About 10–30 µm | Layer lines; sanding or vapor smoothing improves it |
| SLS/MJF | About 8–15 µm | Powder grain texture; blasting or dyeing evens it |
| SLA/DLP | About 1–5 µm | Support marks need finishing |
| PBF-LB | About 6–15 µm | Lower on vertical walls, rougher on downskin; roughness shortens fatigue life |

[Inference] These are order-of-magnitude values, and downward-facing and upward-facing surfaces differ within one part.

### Materials

Property statements are indicative. [Inference] Check the exact datasheet for the material, process, and orientation, and confirm with coupons for critical parts.

#### Polymers for Extrusion and Powder Processes

| Material | Key traits | Cautions | Typical tooling use |
| --- | --- | --- | --- |
| PLA | Easy to print, stiff, low cost | Glass transition roughly 55–60 °C; creeps under sustained load | Prototypes, check gauges at room temperature, nests |
| PETG | Tough, forgiving, good chemical resistance | Glass transition near 80 °C; softer than PLA | Soft jaws, brackets, covers |
| ABS / ASA | Higher temperature tolerance; ASA adds UV resistance | Warping, enclosure needed, fumes | Fixtures, housings, outdoor-exposed tools |
| PC and PC blends | Tough, higher temperature | Warping, moisture sensitivity | Impact-prone tools, higher-temperature fixtures |
| PA6 / PA12 / PA11 | Tough, fatigue-resistant | Absorbs moisture; PA6 more than PA12 | Production grippers, hinges, snap features |
| PA-CF / PA-GF | High stiffness-to-weight among polymers | Strong anisotropy; abrasive to brass nozzles | Stiff arms, flanges, load-bearing jaws |
| PEI (ULTEM-class) | High temperature, flame resistance, dimensional stability | High print temperatures, cost | Hot-environment tooling, composite layup tools |
| PEEK / PEKK | High temperature, chemical resistance, wear resistance | Very high nozzle and chamber temperature; crystallinity control | Chemically harsh or hot tooling |
| TPU (85A–95A) | Flexible, abrasion-resistant, high friction | Poor bridging, stringing, thin-wall leakage between layers | Grip pads, gaskets, soft fingers |
| PP | Chemical resistance, low density | Warping, weak bonding to other materials | Chemical-contact parts |
| Soluble supports (PVA, BVOH) | Dissolve in water | Moisture sensitivity, extra process step | Internal channels, complex cavities |

#### Photopolymers

| Class | Key traits | Cautions |
| --- | --- | --- |
| Standard rigid | Fine detail, smooth | Brittle, UV ageing, creep |
| Tough or durable | Better impact resistance | Lower stiffness than rigid grades |
| High-temperature | Higher HDT after thermal post-cure | Brittle; post-cure schedule matters |
| Flexible or elastomeric | Soft, sealable chambers | Tear resistance below cast silicone |
| Filled (ceramic, glass) | Higher stiffness or HDT | Brittle, abrasive to vats |
| ESD-safe | Dissipative surface | Property trade-offs, verify with measurement |

Amorphous polymers and photopolymers under stress can crack when exposed to some solvents, a failure called **environmental stress cracking**. Test fluid compatibility under load.

#### Metals

| Material | Key traits | Cautions |
| --- | --- | --- |
| AlSi10Mg | Low density, good thermal conductivity | Lower fatigue strength than wrought alloys unless post-processed; check corrosion behavior against alkaline coolants |
| 316L | Corrosion resistance | Lower strength, heavy |
| 17-4PH | High strength after heat treatment | Heat-treatment distortion, heavy |
| Maraging steel (18Ni300-class) | Very high strength, hardens by simple ageing | Cost, heavy; common for mold inserts |
| H13-type tool steel | Hot-work tooling | Cracking risk, process-specific |
| Ti-6Al-4V | Highest specific strength of common AM metals | Cost, supports, post-processing |
| Inconel 718 | High-temperature strength | Cost, difficult to machine |
| CuCrZr / copper alloys | High thermal conductivity | Process difficulty (reflectivity), cost |

#### Continuous-Fiber Composites

Continuous carbon, glass, or aramid fiber embedded in a nylon matrix gives very high stiffness and strength along the fiber, and ordinary polymer properties across it. The design rule is that fibers must lie along the load path. Machine vendors publish fiber routing rules that limit bend radius and require wall and floor layers.

### Selection Methodology

The (svg_diagram) below shows the funnel structure used throughout this section.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" font-family="sans-serif" font-size="13">
<title>Selection Funnel (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Selection Funnel (svg_diagram)</text>
<rect x="40" y="44" width="560" height="44" fill="currentColor" fill-opacity="0.16" stroke="currentColor" stroke-width="1.5" />
<text x="320" y="71" text-anchor="middle" fill="currentColor">1. Requirements: load, temperature, environment, tolerance, quantity</text>
<rect x="80" y="96" width="480" height="44" fill="currentColor" fill-opacity="0.13" stroke="currentColor" stroke-width="1.5" />
<text x="320" y="123" text-anchor="middle" fill="currentColor">2. Hard gates: temperature, chemistry, size, regulation</text>
<rect x="120" y="148" width="400" height="44" fill="currentColor" fill-opacity="0.10" stroke="currentColor" stroke-width="1.5" />
<text x="320" y="175" text-anchor="middle" fill="currentColor">3. Candidate process-material pairs</text>
<rect x="160" y="200" width="320" height="44" fill="currentColor" fill-opacity="0.07" stroke="currentColor" stroke-width="1.5" />
<text x="320" y="227" text-anchor="middle" fill="currentColor">4. Weighted scoring and sensitivity</text>
<rect x="200" y="252" width="240" height="44" fill="currentColor" fill-opacity="0.04" stroke="currentColor" stroke-width="1.5" />
<text x="320" y="279" text-anchor="middle" fill="currentColor">5. Prototype and coupon test</text>
<path d="M 442 274 H 620 V 66 H 602" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#ahS)" />
<text x="452" y="266" font-size="12" fill="currentColor">iterate if tests fail</text>
<text x="20" y="320" font-size="12" fill="currentColor">Each stage removes options; the loop returns to requirements when no option survives or tests fail.</text>
</svg>

**Selection Workflow**

```mermaid
flowchart TD
    A["Define function, loads, environment, quantity, deadline"] --> B["Hard gates: temperature, chemistry, size, regulation"]
    B --> C{"Any candidate survives?"}
    C -- No --> D["Relax a requirement, change the design concept, or use a machined route"]
    D --> A
    C -- Yes --> E["Score: stiffness or strength index, cost, tolerance, lead time"]
    E --> F["Sensitivity check on weights"]
    F --> G["Prototype with coupons in production orientation"]
    G --> H{"Coupon and function tests pass?"}
    H -- No --> I["Adjust orientation, parameters, material, or process"]
    I --> E
    H -- Yes --> J["Release with logged parameters and inspection interval"]
```

#### Step 1: Apply Gates

Gates remove a candidate outright. Typical gates are:

- **Service temperature**: required temperature plus a margin must stay below the candidate's continuous-use limit. A candidate that passes with zero margin is not robust.
- **Chemical compatibility**: all fluids in contact, including cleaners, must be compatible with the material under load.
- **Envelope**: the part must fit the machine or be split and joined.
- **Accuracy**: the process must reach the required tolerance, or the feature must be machined or reamed afterward.
- **Regulatory or contamination**: food contact, cleanroom, ESD, or flame rating, if required.

#### Step 2: Score the Survivors

A weighted sum ranks candidates $j$ on criteria $i$ with weights $w_i$ that sum to 1:

$$S_j=\sum_i w_i\,s_{ij},\qquad \sum_i w_i=1$$

Scores $s_{ij}$ are normalized to a common 0–1 scale. For criteria where higher is better (a stiffness index), $s_{ij}=x_{ij}/x_{\max}$. For criteria where lower is better (cost, tolerance, lead time), $s_{ij}=x_{\min}/x_{ij}$. Normalization uses the set of survivors, so scores from different runs are not comparable, and adding or removing a candidate can shift the others.

#### Step 3: Run a Sensitivity Check

Vary the weights across a plausible range and see whether the top choice is stable. If the top candidate changes when a weight moves by 0.1–0.2, the decision is close and a test, not a spreadsheet, should settle it. A **Pareto front** (candidates not beaten on every criterion by another) is a more honest view than a single score when criteria conflict.

#### Step 4: Validate

Print coupons in the production orientation and test them in the relevant fluid and temperature. Then test the tool function on the robot. A decision is not final until validated.

### Material Indices

A material index ranks materials for one objective once geometry is free to scale. Derivations for common tooling cases follow.

**Stiffness-limited beam (solid square or round section, both dimensions free).** For a cantilever of fixed length $L$ and required tip stiffness $S=3EI/L^{3}$ with $I\propto b^{4}$, mass is $m=\rho b^{2}L$. Eliminating $b$ gives:

$$m\;\propto\;\frac{\rho}{\sqrt{E}}\quad\Rightarrow\quad M_1=\frac{\sqrt{E}}{\rho}\ \text{(maximize)}$$

**Stiffness-limited plate (fixed width, thickness free):**

$$m\;\propto\;\frac{\rho}{E^{1/3}}\quad\Rightarrow\quad M_2=\frac{E^{1/3}}{\rho}$$

**Strength-limited beam (bending stress below yield, $\sigma_{\max}\propto F L/b^{3}$):**

$$m\;\propto\;\frac{\rho}{\sigma_y^{2/3}}\quad\Rightarrow\quad M_3=\frac{\sigma_y^{2/3}}{\rho}$$

**Tie rod (tension, strength-limited):** $M_4=\sigma_y/\rho$. **Tie rod (stiffness-limited):** $M_5=E/\rho$.

**Minimum cost at fixed stiffness**, with material price per kilogram $C_m$:

$$M_6=\frac{\sqrt{E}}{\rho\,C_m}$$

Illustrative values (E in GPa, strength in MPa, indicative properties used only for comparison):

| Material and process | $E$ | $\rho$ (g/cm³) | $\sigma$ | $\sqrt{E}/\rho$ | $\sigma^{2/3}/\rho$ |
| --- | --- | --- | --- | --- | --- |
| PETG (FFF) | 2.1 | 1.27 | 45 | 1.14 | 9.96 |
| ASA (FFF) | 2.0 | 1.07 | 40 | 1.32 | 10.93 |
| PA-CF (FFF, in plane) | 5.0 | 1.10 | 70 | 2.03 | 15.44 |
| PA12 (SLS/MJF) | 1.7 | 1.01 | 48 | 1.29 | 13.08 |
| Tough resin (SLA) | 2.0 | 1.15 | 50 | 1.23 | 11.80 |
| AlSi10Mg (PBF-LB) | 70 | 2.67 | 250 | 3.13 | 14.86 |

Other reference values for the stiffness index, using typical handbook properties: Ti-6Al-4V about 2.4, 17-4PH about 1.8, maraging steel about 1.7, and continuous carbon-fiber composite in the fiber direction roughly 5 [Inference].

What the indices say:

- For stiffness per unit mass, aluminium beats every unfilled printed polymer by a wide margin. A solid PA12 beam matched to aluminium bending stiffness is more than twice as heavy.
- Fiber-filled polymers narrow the gap, and continuous fiber along the load path can exceed aluminium on the index.
- For strength per unit mass (the $\sigma^{2/3}/\rho$ index), tough polymers such as PA12 are competitive with aluminium, because their strength-to-density ratio is high. Strength is rarely the first limit in a polymer gripper, however; deflection, creep, and fatigue usually come first.
- Polymers win on geometry freedom, lead time, and cost at low quantity, not on raw index values.

### Design Allowables and Knockdown Factors

A design allowable adjusts a datasheet strength for real conditions:

$$\sigma_{\text{allow}}=\frac{\sigma_{\text{datasheet}}\;k_o\,k_T\,k_c\,k_f}{SF}$$

| Factor | Symbol | Accounts for |
| --- | --- | --- |
| Orientation | $k_o$ | Strength across layers or in the Z direction versus the datasheet's best direction |
| Temperature and humidity | $k_T$ | Property loss at service temperature and moisture content |
| Sustained load (creep) | $k_c$ | Long-term loading versus short-term test |
| Fatigue | $k_f$ | Cyclic loading, notches, surface roughness |
| Safety factor | $SF$ | Uncertainty, consequence of failure |

[Inference] Practitioners commonly use total reductions that bring working stress to a small fraction of datasheet strength for printed polymers, and the right factors depend on the material, process, and test data. Calibrate the factors from coupons made on the same machine, in the same orientation, and conditioned to the service environment.

### Thermal, Moisture, and Creep Effects

#### Service Temperature

HDT and glass transition temperature are comparison numbers. A safe continuous service temperature depends on stress level and time, and is generally well below HDT for loaded parts. For amorphous polymers, stiffness drops rapidly near the glass transition temperature $T_g$, and creep accelerates well before it. Semi-crystalline polymers soften more gradually but still lose stiffness with temperature.

```mermaid
flowchart TD
    A["Maximum tool surface temperature plus margin"] --> B{"About 50 C or below?"}
    B -- Yes --> C["PETG, PA12, TPU pads, tough resins; PLA only for low sustained load"]
    B -- No --> D{"About 50 to 100 C?"}
    D -- Yes --> E["ASA, PC, PA-CF, filled PA; high-temperature resins with care"]
    D -- No --> F{"About 100 to 200 C?"}
    F -- Yes --> G["PEI or PEEK-class polymers, or metal"]
    F -- No --> H["Metal: steel, nickel alloy, or aluminium where the temperature allows"]
```

The temperature thresholds in the diagram are indicative bands. [Inference] The real limit depends on load, time, and the specific grade, so check the datasheet and test.

#### Thermal Expansion

Linear thermal growth is:

$$\Delta L=\alpha\,L\,\Delta T$$

where $\alpha$ is the coefficient of thermal expansion. Unfilled polyamide is on the order of $100\times10^{-6}\ \text{K}^{-1}$ and aluminium is about $23\times10^{-6}\ \text{K}^{-1}$ [Inference]. Fiber fill lowers the in-plane value substantially. A polymer fixture holding a metal part grows at a different rate, so the locating clearance changes with temperature. Where locating accuracy matters, use a low-expansion material, keep the temperature stable, or design the locators to accommodate the mismatch.

#### Moisture Swelling

Nylons absorb water, which lowers stiffness and strength and increases dimensions. PA6 and PA66 absorb several percent of their weight at saturation, and PA12 and PA11 absorb much less. Photopolymers and some other polymers also take up moisture. To control it:

- Condition parts to their service humidity before final machining or inspection.
- Use dimensionally stable grades (PA12, filled grades, PEI, PEEK) for precision locators.
- Store filament and powder dry.

#### Creep and Relaxation

Under constant stress a polymer keeps straining. The **apparent (creep) modulus** is:

$$E_{\text{app}}(t,T)=\frac{\sigma}{\varepsilon(t)}$$

A common fit for strain over time is the Findley power law $\varepsilon(t)=\varepsilon_0+m\,t^{\,n}$, and designers also use isochronous stress-strain curves from datasheets. Bolt preload relaxes as the polymer creeps, so use metal inserts, sleeves, and washers at bolted joints. Avoid holding flexures deflected for long periods.

### Wear and Friction

The Archard model estimates wear volume from load and sliding distance:

$$V=k_s\,F\,s$$

where $F$ is normal force, $s$ is sliding distance, and $k_s$ is a specific wear rate (often reported in mm³ per N·m) measured on a pin-on-disc or similar test. It is useful for comparing pad materials, not for predicting absolute life without data from the actual contact.

Friction coefficient depends on pad material, surface texture, contamination, contact pressure, and temperature, so measure it on the real part. TPU and similar elastomers generally give high friction and abrasion resistance. Rigid polymers such as PA12 or PETG give lower friction and are usually combined with an elastomer or textured insert. Abrasion-resistant jaws for rough castings may need metal inserts. Printed rigid polymers wear faster than steel against abrasive parts.

### Tolerance, Shrinkage, and Process Capability

Plan tolerance at three levels:

1. **As-printed accuracy**: the process baseline, often expressed as ±(a constant or a percentage of the dimension, whichever is larger).
2. **Compensated accuracy**: after scaling or offset corrections measured from test parts.
3. **Post-processed accuracy**: after machining, reaming, or insert installation, which is the route for critical interfaces.

Worst-case stack-up adds tolerances, and statistical stack-up adds them in quadrature:

$$T_{\text{worst}}=\sum_i t_i,\qquad T_{\text{RSS}}=\sqrt{\sum_i t_i^{2}}$$

Process capability compares the specification width with process variation:

$$C_p=\frac{USL-LSL}{6\sigma},\qquad C_{pk}=\frac{\min(USL-\mu,\;\mu-LSL)}{3\sigma}$$

where $USL$ and $LSL$ are the upper and lower specification limits, $\mu$ is the process mean, and $\sigma$ is the process standard deviation. A common production target is $C_{pk}\ge1.33$ [Inference], and printed features for locating usually need a measured capability study on the actual machine.

Practical rules:

- Hole diameters print undersize in most processes. Print undersize and ream, or apply compensation from a test coupon.
- Large flat polymer parts warp. Add ribs, split the part, or select a lower-shrinkage material.
- Machine datum surfaces, flange faces, and bores after printing, or insert hardened bushings.

### Environmental and Regulatory Fit

| Condition | Selection consideration |
| --- | --- |
| Weld spatter, hot parts | Polymers can ignite or melt. Use metal or shielded designs and check temperature against the surface, not the ambient air |
| Oils, coolants, cleaners | Check compatibility per material under load. Amorphous polymers and photopolymers are susceptible to stress cracking |
| Washdown, food contact | Rough or porous surfaces harbor contamination. Use sealed or machined surfaces and verify compliance of the material and any coating under the applicable regulation (for example FDA 21 CFR in the US or EU Regulation 10/2011) |
| Cleanroom | Particle shedding and outgassing. Seal and clean printed surfaces |
| Electrostatic discharge | Use dissipative materials or coatings where charge damages product. Requirements are set by ESD standards such as ANSI/ESD S20.20 and IEC 61340-5-1, so verify resistance limits there |
| Sterilization | Many polymers deform at autoclave temperature. Check the sterilization method against the material |
| UV or outdoor | Use UV-stable grades such as ASA, or coat |
| Flame rating | Check the required rating (for example UL 94) against the specific material grade and thickness |

### Mapping Use Cases to Selections

The table gives starting recommendations only. [Inference] Validate each against the actual loads, temperatures, and fluids.

| Tooling use | Typical process-material starting point | Selection drivers |
| --- | --- | --- |
| Soft jaws for machined parts | MJF or SLS PA12, or FFF PETG/ASA, with TPU contact pads | Coolant resistance, low cost per variant, replaceable pads |
| Load-bearing gripper fingers | PA-CF FFF, continuous-fiber nylon, or metal PBF-LB | Stiffness, fatigue, orientation of layers or fibers |
| Vacuum plate or manifold | MJF/SLS PA12 (sealed), SLA resin, or metal PBF-LB | Leak-tightness, internal channels, mass |
| Weld or hot fixtures | Metal PBF-LB or DED, or machined | Temperature, spatter, dimensional stability |
| Drill and assembly jigs | FFF or MJF with hardened bushings | Wear at guide holes, quick iteration |
| Check gauges | SLA, MJF, or machined | Accuracy, dimensional stability, calibration against a reference |
| Soft-actuator molds | SLA or FFF molds for cast silicone | Surface finish, release, chemical compatibility with silicone cure |
| Composite layup tools | High-temperature polymer (PEI-class) or metal | Cure temperature, vacuum integrity, surface quality |
| Thermoforming or low-volume forming tools | Printed polymer or composite tools | Temperature, pressure, surface finish |
| Injection mold inserts | High-temperature resin for a few shots, or maraging steel or tool steel PBF-LB for production | Temperature, pressure, thermal conductivity, conformal cooling |
| TCP pointers and calibration artifacts | Dimensionally stable material, post-machined tip | Stiffness, stability, accuracy |
| ESD-safe grippers | Dissipative filaments or resins, or conductive coating | Surface resistance, wear of the coating |
| Sensor or camera mounts | MJF PA12, PA-CF, or metal | Stiffness, thermal drift, vibration |

### Hybrid Routes

Printing the final part is not the only route. Compare these alternatives:

| Route | When it helps | Notes |
| --- | --- | --- |
| Print a blank and machine the interfaces | Complex body with a few precise features | Add machining allowance |
| Print with inserts | Repeated fastening, wear surfaces, precise bores | Heat-set or pressed inserts, hardened bushings |
| Print a mold and cast (urethane, silicone, epoxy) | Soft or tough parts with smooth surfaces or specialized materials | Mold surface sets the part finish |
| Binder-jet sand mold and cast metal | Large metal fixtures or bases | Adds a casting and finishing step |
| Print a pattern for investment casting | Complex metal parts in small series | Pattern accuracy and burnout behavior |
| Conventional machining | High stiffness, tight tolerance, high wear, high volume | Often the right choice, and AM is not always better |

**When Not to Print**

- High volume of identical parts, where machining or molding is cheaper per unit.
- Stiffness-critical members where metal is smaller and lighter.
- Heavy wear or abrasive contact where hardened steel is needed.
- Safety-critical load paths without a validated design and inspection plan.
- Tolerances that the process cannot hold and post-machining would erase the benefit.

### Process Parameters That Change Properties

Parameters belong to the selection, because they move the properties the datasheet quotes.

| Process | Parameters that matter | Typical effect |
| --- | --- | --- |
| FFF | Orientation, wall count, infill pattern and density, layer height, nozzle and chamber temperature, cooling, annealing | Strength across layers, porosity, warping, dimensional accuracy |
| Continuous-fiber FFF | Fiber layout, fiber fraction, fiber routing | Directional stiffness and strength |
| SLS/MJF | Orientation, packing density, powder refresh ratio, part spacing | Isotropy, surface quality, mechanical consistency |
| SLA/DLP | Layer thickness, exposure, wash, post-cure time and temperature | Strength, brittleness, dimensional accuracy |
| PBF-LB | Orientation, supports, scan strategy, stress relief, heat treatment, HIP (hot isostatic pressing) | Residual stress, density, fatigue life |
| All | Humidity and storage of feedstock | Porosity, surface quality, dimensional stability |

Record the parameters of every validated tool and lock them under version control. A reprinted tool built with different parameters is a different part.

### Economics and Lead Time

A per-part cost model for a batch of $n$ parts nested in one build is:

$$C_{\text{part}}=\frac{t_{\text{build}}\,r_{\text{machine}}}{n}+m_{\text{part}}\,c_{\text{mat}}+t_{\text{labor}}\,r_{\text{labor}}+\frac{C_{\text{QA}}}{n}$$

where $t_{\text{build}}$ is machine time, $r_{\text{machine}}$ is the machine hourly rate, $m_{\text{part}}$ and $c_{\text{mat}}$ are material mass and price, $t_{\text{labor}}$ and $r_{\text{labor}}$ are labor time and rate, and $C_{\text{QA}}$ is the batch inspection cost. Nesting density has a strong effect on cost for powder processes. The break-even quantity against a conventional route with setup cost $S$ and unit cost $c_{\text{conv}}$ is:

$$N^{*}=\frac{S}{C_{\text{part}}-c_{\text{conv}}}$$

AM is cheaper below $N^{*}$ when $C_{\text{part}}>c_{\text{conv}}$. If $C_{\text{part}}\le c_{\text{conv}}$ then AM is cheaper at any quantity. Include design time, post-processing, scrap, and downtime in both routes, because lead time often outweighs unit cost for changeover tooling.

### Qualification and Testing

| Test | What it measures | Typical method or standard (verify the current edition) |
| --- | --- | --- |
| Tensile | Strength, modulus, elongation per orientation | ISO 527 or ASTM D638 |
| Flexural | Bending stiffness and strength | ISO 178 or ASTM D790 |
| Impact | Toughness | ISO 179 (Charpy) or ISO 180 (Izod) |
| Heat deflection | Comparison of temperature resistance | ISO 75 or ASTM D648 |
| Creep | Strain growth under load | ISO 899-1 or ASTM D2990 |
| Water absorption | Moisture uptake | ISO 62 |
| Hardness | Pad and elastomer hardness | ISO 868 or ASTM D2240 (Shore) |
| Wear | Specific wear rate | ASTM G99 pin-on-disc or equivalent |
| Flammability | Flame rating | UL 94 |
| Compression of cellular parts | Lattice and porous parts | ISO 13314 for porous and cellular metals |
| Fluid compatibility | Stress cracking, swelling, mass change | Immerse loaded coupons in the real fluid |

For AM-specific frameworks, the ISO/ASTM 52900 series covers terminology, ISO/ASTM 52910 covers design guidelines, and ISO/ASTM 52920 covers qualification of industrial AM sites. ASTM F2971 covers reporting of AM test specimens. Metal-specific specifications exist (for example ISO/ASTM 52904 for critical PBF-LB parts), and applicability depends on the application, so verify the current editions.

Functional tests on the robot are separate from coupon tests and include grip slip, proof load, cycle life, leak-down for vacuum parts, thermal soak, and a controlled low-speed collision.

### Implementation Examples

#### Gate-and-Score Selector

The following Python code applies gates, then ranks survivors with a weighted score. The property values are illustrative placeholders, so replace them with datasheet or coupon data.

```python
import math

# Illustrative values only. E in GPa, rho in g/cm3, sigma in MPa,
# tmax = continuous service temperature (C), tol = achievable +/- mm on a
# 100 mm feature, cost = relative unit cost, lead = days, chem = fluid-compatible.
CANDIDATES = {
    "PETG (FFF)":        dict(E=2.1,  rho=1.27, sigma=45,  tmax=60,  tol=0.5,  cost=1.0,  lead=1, chem=True),
    "ASA (FFF)":         dict(E=2.0,  rho=1.07, sigma=40,  tmax=85,  tol=0.5,  cost=1.3,  lead=1, chem=True),
    "PA-CF (FFF)":       dict(E=5.0,  rho=1.10, sigma=70,  tmax=100, tol=0.5,  cost=3.0,  lead=2, chem=True),
    "PA12 (SLS/MJF)":    dict(E=1.7,  rho=1.01, sigma=48,  tmax=80,  tol=0.3,  cost=1.8,  lead=3, chem=True),
    "Tough resin (SLA)": dict(E=2.0,  rho=1.15, sigma=50,  tmax=55,  tol=0.15, cost=2.2,  lead=2, chem=False),
    "AlSi10Mg (PBF-LB)": dict(E=70.0, rho=2.67, sigma=250, tmax=150, tol=0.15, cost=12.0, lead=7, chem=True),
}


def passes(p, req, margin=0.0):
    """Hard gates: temperature (with margin), tolerance, and chemical compatibility."""
    return (p["tmax"] >= req["tmax"] + margin
            and p["tol"] <= req["tol"]
            and (p["chem"] or not req["chem"]))


def stiffness_index(p):
    """sqrt(E[GPa]) / rho[g/cm3]: bending-stiffness index at minimum mass."""
    return math.sqrt(p["E"]) / p["rho"]


def strength_index(p):
    """sigma[MPa]^(2/3) / rho[g/cm3]: strength-limited beam index."""
    return p["sigma"] ** (2.0 / 3.0) / p["rho"]


def rank(cands, req, w, margin=0.0):
    """Weighted score of gate survivors, normalized to the survivor set."""
    surv = {k: v for k, v in cands.items() if passes(v, req, margin)}
    if not surv:
        return []
    mx = max(stiffness_index(v) for v in surv.values())
    mc = min(v["cost"] for v in surv.values())
    mt = min(v["tol"] for v in surv.values())
    ml = min(v["lead"] for v in surv.values())

    def score(v):
        return (w["stiff"] * stiffness_index(v) / mx
                + w["cost"] * mc / v["cost"]
                + w["tol"] * mt / v["tol"]
                + w["lead"] * ml / v["lead"])

    return sorted(((k, round(score(v), 3)) for k, v in surv.items()),
                  key=lambda kv: -kv[1])


def process_capability(usl, lsl, mean, sigma):
    cp = (usl - lsl) / (6.0 * sigma)
    cpk = min(usl - mean, mean - lsl) / (3.0 * sigma)
    return cp, cpk


if __name__ == "__main__":
    req = dict(tmax=60, tol=0.5, chem=True)
    cost_driven = dict(stiff=0.30, cost=0.35, tol=0.15, lead=0.20)
    stiff_driven = dict(stiff=0.60, cost=0.15, tol=0.10, lead=0.15)
    print(rank(CANDIDATES, req, cost_driven))
    print(rank(CANDIDATES, req, stiff_driven))
    print([k for k, _ in rank(CANDIDATES, req, cost_driven, margin=10.0)])
    print(process_capability(0.20, -0.20, 0.04, 0.06))
```

Expected output (rounded):

```text
[('PETG (FFF)', 0.704), ('ASA (FFF)', 0.641), ('AlSi10Mg (PBF-LB)', 0.508), ('PA12 (SLS/MJF)', 0.46), ('PA-CF (FFF)', 0.456)]
[('AlSi10Mg (PBF-LB)', 0.734), ('PETG (FFF)', 0.548), ('ASA (FFF)', 0.548), ('PA-CF (FFF)', 0.544), ('PA12 (SLS/MJF)', 0.431)]
['ASA (FFF)', 'PA-CF (FFF)', 'PA12 (SLS/MJF)', 'AlSi10Mg (PBF-LB)']
(1.1111111111111112, 0.888888888888889)
```

Reading the output:

- The tough SLA resin is removed by the chemical gate in all runs.
- Under cost-driven weights the cheap FFF materials lead. Under stiffness-driven weights the aluminium alloy moves to the top. This is the reason for a sensitivity check.
- PETG passes the temperature gate with zero margin. Adding a 10 °C margin removes it, so a gate without margin is fragile.
- The last line shows $C_p\approx1.11$ and $C_{pk}\approx0.89$ for a ±0.20 mm specification with $\sigma=0.06$ mm and a 0.04 mm mean offset. The process is not capable of that tolerance, so the feature should be machined or reamed.

#### Worked Examples

**Example 1: Design Allowable for a PA12 Finger**

Datasheet in-plane strength 48 MPa. Assumed factors [Inference]: orientation $k_o=0.85$, temperature and humidity $k_T=0.8$, sustained load $k_c=0.5$, fatigue $k_f=1$, and $SF=2$:

$$\sigma_{\text{allow}}=\frac{48\times0.85\times0.8\times0.5\times1}{2}\approx8.2\ \text{MPa}$$

The allowable is about one sixth of the datasheet value. A finger sized from the datasheet number would be undersized by a large factor.

**Example 2: Thermal Growth of a Polymer Fixture**

A 300 mm fixture warms by 15 K. With $\alpha\approx100\times10^{-6}\ \text{K}^{-1}$ for unfilled polyamide:

$$\Delta L=100\times10^{-6}\times300\times15=0.45\ \text{mm}$$

An aluminium part with $\alpha\approx23\times10^{-6}\ \text{K}^{-1}$ grows 0.10 mm over the same span, so the relative mismatch is about $0.35$ mm. That exceeds a ±0.2 mm locating tolerance, so the fixture needs a lower-expansion material, a stable temperature, or compliant locators.

**Example 3: Tolerance Stack-Up**

Three locating features each toleranced at ±0.15 mm:

$$T_{\text{worst}}=3\times0.15=0.45\ \text{mm},\qquad T_{\text{RSS}}=0.15\sqrt{3}\approx0.26\ \text{mm}$$

The quadrature estimate assumes independent, centered variation, which printed parts do not always satisfy because errors from shrinkage are correlated. Use the worst-case value when errors share a cause.

**Example 4: Batch Cost and Break-Even**

A batch of 20 soft jaws in an MJF build: 14 h of machine time at 30 CU/h, 8 CU of material per jaw, 0.5 h of labor per jaw at 40 CU/h, and 80 CU of inspection (CU means currency units):

$$C_{\text{part}}=\frac{14\times30+80}{20}+8+0.5\times40=25+8+20=53\ \text{CU}$$

The same jaw machined has a setup of 600 CU and a unit cost of 45 CU:

$$N^{*}=\frac{600}{53-45}=75\ \text{units}$$

Below 75 jaws the printed route is cheaper. At 20 jaws the printed batch costs 1060 CU versus 1500 CU machined.

**Example 5: Stiffness Index Check**

Replacing an aluminium bracket with a PA12 part of equal bending stiffness, solid square section. Using indicative properties, the ratio of masses is $(\rho_{\text{PA12}}/\rho_{\text{Al}})\sqrt{E_{\text{Al}}/E_{\text{PA12}}}=(1.01/2.67)\times\sqrt{70/1.7}\approx2.4$. The polymer part is about 2.4 times heavier, so a stiffness-critical bracket on a light robot should stay metal or move to a fiber-reinforced or ribbed design.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Printed jaw loosens or the bolt crushes | Creep under clamp load | Metal inserts or sleeves with washers, re-torque schedule |
| Part drifts in size over weeks | Moisture uptake or stress relaxation | Condition parts, use dimensionally stable grades, re-measure |
| Fixture accuracy changes with temperature | Thermal expansion mismatch | Lower-expansion material, temperature control, compliant locators |
| Finger cracks at the base | Tension across layers, sharp root | Reorient the print, add fillets, thicken the root, fiber-reinforce |
| Resin or amorphous part cracks near a fluid | Environmental stress cracking | Test loaded coupons in the fluid, choose a resistant material |
| Part works on the bench and fails in the cell | Real temperature, coolant, or load higher than assumed | Measure actual surface temperature and loads, update gates |
| Vacuum plate leaks | Porous walls, layer gaps | Denser walls, sealing, process with denser parts, leak-test |
| Selected material ranks first on paper and fails | Datasheet values used without knockdowns | Apply knockdowns, test coupons in production orientation |
| Ranking changes between runs | Normalization on a changing survivor set, sensitive weights | Fix the candidate set, run a sensitivity check, test the close options |
| Reprinted tool behaves differently | Changed parameters, material lot, or machine | Lock parameters, record lots, validate again after changes |
| Path error after a tool change | Wrong payload data or TCP after mass change | Weigh the tool, update payload data, recalibrate the TCP |

### Validation Checklist

- List requirements as numbers and classify each as a gate or an objective.
- Apply gates with a margin, and record which candidates were removed and why.
- Compute the relevant material indices before choosing between stiff, light, and cheap.
- Apply knockdown factors from coupons made in the production orientation and conditioned to service humidity and temperature.
- Check thermal growth, moisture swelling, and creep against the accuracy requirement.
- Test fluid compatibility on loaded coupons.
- Run a sensitivity check on the weights and test the close options.
- Machine or insert the interface features that the process cannot hold.
- Weigh the finished tool, update payload data, and recalibrate the TCP.
- Record material lot, machine, parameters, and post-processing for each validated tool.
- Define an inspection interval and retirement criterion for printed tools in load paths.

**Conclusion**

Material and process selection for printed tooling is a staged decision. Requirements become gates and objectives, gates remove options that cannot work, and weighted scores with a sensitivity check rank the rest. Material indices show where printed polymers help (geometry, lead time, low quantity) and where they do not (stiffness per mass, wear, high temperature). Datasheet values must be reduced by knockdown factors, and thermal expansion, moisture, and creep often limit accuracy before strength does. Coupon and function tests settle the final choice. All property values, factors, and costs here are illustrative starting points that should be confirmed on the specific machine, material, and application.

**Related Topics**

- Design for additive manufacturing of grippers and fixtures
- Lattice and generative design for lightweight tooling
- Fiber-reinforced polymers and continuous-fiber layout for load paths
- Elastomer and soft-pad selection: hardness, friction, and wear
- Creep, stress relaxation, and long-term design of polymer tooling
- Metal AM for tooling: PBF-LB, heat treatment, and HIP
- Conformal cooling and thermal design of printed mold inserts
- ESD, cleanroom, and food-contact requirements for printed tooling
- Process capability studies and tolerance compensation for printed parts
- Qualification, traceability, and inspection planning for printed tools
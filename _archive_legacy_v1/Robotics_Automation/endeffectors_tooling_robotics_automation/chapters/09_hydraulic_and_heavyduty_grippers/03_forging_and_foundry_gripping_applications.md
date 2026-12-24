## Forging and Foundry Gripping Applications


### Overview

Forging and foundry operations subject end-effectors to some of the harshest conditions in industrial handling: workpiece temperatures from roughly 700 °C to over 1,250 °C for steel forging, molten metal splash, radiant heat, scale, lubricant sprays, shock loads from press and hammer blows, and heavy payloads ranging from a few kilograms to many tonnes. Grippers in these settings are typically hydraulic or mechanically self-locking, built from heat-resistant materials, and designed for fast replacement of wear parts.

**Key Points**

- Thermal management dominates design: radiant and conductive heat degrade gripper strength, seals, sensors, and hydraulic fluid.
- Forging grippers ("tongs") must hold a part while it is struck, so they must survive impact and vibration and resist part rotation or slip.
- Foundry grippers handle castings, cores, ladles, and molds in dusty, hot, and sometimes molten-metal-adjacent zones, with strict safety demands.
- Hot workpieces shrink as they cool and workpiece dimensions vary with temperature, so grip geometry and force must tolerate size change.
- Fire-resistant hydraulic fluids and remote placement of hydraulics are standard risk controls.

### Process Context

#### Forging Process Chain

| Stage | Handling Task | Gripper Demands |
| --- | --- | --- |
| Billet feeding | Pick billet from furnace or conveyor | Heat resistance, moderate force |
| Furnace loading and unloading | Insert and extract from induction or gas furnace | Long reach, radiation shielding |
| Transfer to press or hammer | Move between stations | Fast, secure grip on hot part |
| Open-die forging manipulation | Hold, rotate, and reposition ingot or forging during blows | Very high force, torque holding, impact tolerance |
| Closed-die forging | Place preform in die, remove finished part | Precise placement, quick release |
| Trimming, quench, and cooling | Transfer through trim press, quench tank | Thermal shock tolerance, wet and dry cycling |

#### Foundry Process Chain

| Stage | Handling Task | Gripper Demands |
| --- | --- | --- |
| Core handling and setting | Place sand cores into molds | Precision, gentle grip on fragile cores |
| Mold handling | Move mold boxes or flasks | Heavy load, dust tolerance |
| Ladle and pouring handling | Transport and tilt ladles | Fail-safe retention, heat shielding |
| Casting extraction (die casting) | Remove casting from die | Hot part grip, fast cycle |
| Shakeout and fettling | Move castings, trim gates and risers | Rough handling, abrasion resistance |
| Heat treatment loading | Load baskets and fixtures | Repeatability, high temperature |

### Thermal Environment and Its Effects

#### Heat Transfer to the Gripper

Radiant heat flux from a hot workpiece at absolute temperature $T_w$ to a gripper surface at $T_g$:

$$q_{rad} = \varepsilon \sigma (T_w^4 - T_g^4)$$

where $\varepsilon$ is effective emissivity and $\sigma = 5.67 \times 10^{-8}\ \text{W/m}^2\text{K}^4$ is the Stefan-Boltzmann constant. Because of the fourth-power dependence, moving from a 900 °C to a 1,200 °C workpiece raises radiant flux by a factor of roughly 2.3.

Conductive heat transfer through a contact area during gripping:

$$Q_{cond} = h_c A_c (T_w - T_g)$$

where $h_c$ is the contact conductance. Contact conductance rises with clamp pressure and falls with oxide scale and lubricant films.

#### Consequences

- **Loss of strength**: many structural steels lose significant yield strength above about 400 to 500 °C. [Inference] Tong jaw tips, which contact the hot part directly, therefore use hot-work tool steels or cooled or replaceable inserts.
- **Thermal expansion**: gripper and workpiece expand differently, altering grip geometry and clamp force.
- **Seal and fluid degradation**: standard elastomer seals and mineral oil degrade at elevated temperature; fire-resistant fluids and high-temperature seals (FKM, PTFE) are used, and hydraulics are kept away from the heat zone.
- **Sensor limitations**: proximity switches, encoders, and cables need shielding or remote mounting.

#### Thermal Management Techniques

- **Heat shields**: reflective or ceramic-fiber shields between the workpiece and the actuator and structure.
- **Water cooling**: internal cooling channels in jaws and tong arms; requires leak-proof design and drainage.
- **Air cooling or air curtains**: blast air across exposed parts and sensors.
- **Insulating pads and ceramic inserts**: limit conduction to the gripper body.
- **Extended reach and standoff**: long tong arms move actuators and joints out of the radiant field.
- **Duty-cycle management**: allow cooling time or quench dips for the tongs between cycles, where the process allows.

### Forging Manipulator and Tong Design

#### Types of Forging Grippers

- **Open-die forging manipulators**: large rail-bound or wheeled machines with a hydraulic tong head that grips, rotates, and translates the ingot. Capacities span from a few tonnes to hundreds of tonnes.
- **Robot-mounted forging grippers**: parallel or angular jaws on heavy-duty robots that feed closed-die presses and hammers, typically handling payloads up to a few hundred kilograms.
- **Transfer tongs and walking-beam systems**: multi-station press lines using mechanical tongs or finger sets.
- **Ring and bar handling grippers**: for rolled rings, axles, and bar stock.

#### Tong Geometry and Mechanics

Tongs commonly function as a lever pair pivoting about a joint, and their self-tightening behavior is useful for hot handling. For a symmetrical tong with jaw arm length $L_j$ (pivot to grip point) and handle or actuator arm length $L_a$:

$$F_{grip} = F_{act} \cdot \frac{L_a}{L_j} \cdot \eta_{pin}$$

Jaw shapes are tailored to the workpiece:

| Jaw Shape | Use |
| --- | --- |
| Flat parallel | Square or rectangular billets |
| V-block | Round bars and shafts; self-centering |
| Curved or wrap-around | Rings, discs, large diameters |
| Stepped or shouldered | Preforms with known stock geometry |
| Serrated | Extra friction on scaled surfaces |

#### Torque Holding in Open-Die Forging

During a forging blow, the workpiece transmits impact and can twist in the jaws. The grip must resist torque:

$$T_{hold} = \mu F_N r_{eff} \cdot n$$

where $r_{eff}$ is the effective radius of contact and $n$ is the number of contact faces. For round stock, V-jaws increase effective friction through wedging action, so the equivalent friction coefficient is approximately:

$$\mu_{eff} = \frac{\mu}{\sin(\theta/2)}$$

where $\theta$ is the included V angle. [Inference] This is an idealization; hot scaled surfaces and deformation of the workpiece change actual behavior.

#### Impact and Shock Loads

Blows from a hammer or press can generate peak loads much larger than static weight. Design measures:

- **Dynamic amplification factors** applied to static payload loads. [Unverified] Appropriate factors must be established from application data or the governing standard.
- **Hydraulic shock absorption**: accumulators and cushioned relief valves on tong cylinders, which limit pressure spikes.
- **Compliance**: floating or spring-mounted tong heads that isolate the manipulator structure from part of the shock.
- **Rugged joints**: oversized pins and bushings with wear-replaceable sleeves.

**Example**

A manipulator holds a 5,000 kg steel forging in V-jaws of included angle 120° against a bar of effective radius 0.15 m. Friction coefficient is 0.3, and the required hold torque during a blow is 12 kN·m with a safety factor of 2. Using $\mu_{eff} = \mu / \sin(\theta/2)$:

$$\mu_{eff} = \frac{0.3}{\sin 60^\circ} = \frac{0.3}{0.866} \approx 0.346$$

With $n = 2$ contact faces, required normal force per face:

$$F_N = \frac{T_{req} S_f}{\mu_{eff} \, r_{eff} \, n} = \frac{12{,}000 \times 2}{0.346 \times 0.15 \times 2} \approx 231{,}000\ \text{N}$$

**Output**

Each jaw needs about 231 kN of normal force. At a hydraulic pressure of 25 MPa and cylinder efficiency of 0.93, the required piston area is approximately $231{,}000 / (25 \times 10^6 \times 0.93) \approx 9.9 \times 10^{-3}\ \text{m}^2$, corresponding to a bore of about 112 mm, so a standard 125 mm bore would be selected. Actual force would also be checked against the gravity and inertial loads of the part, and against structural limits at the relief-valve setting.

### Foundry Gripping Applications

#### Die Casting Extraction

Robots extract castings from high-pressure die casting machines. Conditions include part temperatures of a few hundred degrees Celsius for aluminum and magnesium, release-agent spray, and cycle times of tens of seconds. Gripper features:

- Lightweight aluminum or steel fingers with hardened pads or replaceable inserts.
- Cooling by air blast or water-cooled fingers.
- Part-presence and gate-detection sensors mounted behind heat shields.
- Pneumatic or hydraulic actuation depending on casting mass and required force.

#### Core and Mold Handling

Sand cores are fragile and dimensionally sensitive. Gripper approaches:

- **Soft-contact pads and low-pressure gripping** with force regulation.
- **Vacuum grippers** for smooth-surfaced cores, with filtration to protect against sand.
- **Form-fitting cradles** that support the core on multiple points.
- **Locating pins and vision guidance** for accurate placement into molds.

#### Ladle and Molten-Metal Handling

Handling molten metal is a safety-critical application. Ladles are typically carried by cranes or dedicated manipulators, with tilting systems for pouring:

- Fail-safe retention with mechanical locks independent of hydraulics.
- Double-redundant lifting elements, following governing crane and foundry safety standards.
- Heat shielding and splash guards, and moisture-free design, since water contact with molten metal can cause violent steam explosions.
- Remote operation and interlocks that keep personnel out of the pouring zone.

#### Casting Cleaning, Fettling and Finishing

Heavy castings are manipulated for gate and riser removal, grinding, and inspection:

- Robust clamps with wide jaw openings to accommodate part variation.
- Vibration and abrasion resistance against dust and sparks.
- Rotary positioners or wrist joints for repositioning during grinding.

### Materials and Coatings

| Component | Candidate Materials | Notes |
| --- | --- | --- |
| Hot jaw tips and inserts | Hot-work tool steels (for example H13 class), nickel-based alloys, cast heat-resistant steels | Retain hardness at temperature; replaceable |
| Structure (cooler zones) | Structural or quenched and tempered steel | Keep out of the radiant field where possible |
| Heat shields | Stainless steel, ceramic-fiber blankets, reflective foils | Must be replaceable and clean-able |
| Contact pads | Serrated hot-work steel, tungsten carbide, ceramic | Balance wear, friction, and part marking |
| Pins and bushings | Hardened alloy steel, high-temperature bushing materials | Graphite-based or solid lubricants at high temperature |
| Coatings | Nitriding, hard chrome, thermal spray (ceramic, carbide) | Reduce wear and adhesion of scale |

[Inference] Material selection should be validated with actual temperature measurements in the working zone, since thermal profiles vary widely between installations.

### Hydraulic and Actuation Aspects

- **Fire-resistant fluids**: HFC (water-glycol), HFDU (synthetic ester), or HFDR (phosphate ester) are common near ignition sources. Compatibility with seals and reduced lubricity or pressure ratings must be checked against component manufacturers' data.
- **Remote power units**: pumps and reservoirs located away from the hot zone, with rigid piping and thermally protected hoses (fire sleeves, stainless braid).
- **Load-holding valves** at cylinders to prevent drop if a hose fails.
- **Accumulators** for shock absorption and grip maintenance during pump shutdown.
- **Proportional control** for regulated clamp force on varying workpiece sizes.
- **Mechanical alternatives**: for hot service, self-locking mechanical tongs and gravity-actuated designs can avoid hydraulics near the workpiece.

### Sensing, Control and Automation

- **Non-contact temperature measurement**: pyrometers or thermal cameras to verify billet temperature before transfer and to skip cold or overheated parts.
- **Position and grip detection**: inductive sensors with high-temperature ratings, or sensors placed remotely on the actuator side rather than at the jaw tip.
- **Load and pressure monitoring**: pressure transducers on cylinders to confirm clamp pressure during blows.
- **Vision guidance**: cameras with filters and shielding to locate parts despite glare and scale.
- **Synchronization with press or hammer**: interlocks and timing so the manipulator releases or retracts before die closure, and does not enter the die space at unsafe times.
- **Data logging**: cycle counts, thermal exposure, and load spectra to plan maintenance.

```mermaid
flowchart TD
    A[Furnace or Induction Heater] --> B[Pyrometer Check]
    B -->|In range| C[Robot or Manipulator Pick]
    B -->|Out of range| X[Reject or Recycle]
    C --> D[Grip Confirm via Pressure and Position]
    D --> E[Transfer to Press or Die]
    E --> F[Place and Release Sequence]
    F --> G[Press Cycle]
    G --> H[Extract Forged Part]
    H --> I[Trim, Quench or Cool Station]
    I --> J[Tong Cooling and Lubrication]
    J --> C
```

### Illustration of Tong Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" font-family="sans-serif" font-size="13">
<text x="360" y="22" text-anchor="middle" font-weight="bold">Hot-Forging Tong Assembly with Thermal Zones (svg_diagram)</text>
<rect x="40" y="120" width="120" height="70" fill="#dde" stroke="#334" />
<text x="100" y="150" text-anchor="middle">Hydraulic</text>
<text x="100" y="168" text-anchor="middle">Cylinder</text>
<rect x="180" y="135" width="150" height="40" fill="#eee" stroke="#334" />
<text x="255" y="160" text-anchor="middle">Tong Arms</text>
<rect x="345" y="110" width="30" height="90" fill="#cde" stroke="#334" />
<text x="360" y="215" text-anchor="middle">Heat Shield</text>
<polygon points="390,125 440,140 440,170 390,185" fill="#fdb" stroke="#334" />
<polygon points="390,125 440,140 440,170 390,185" fill="none" />
<rect x="440" y="130" width="140" height="50" fill="#f96" stroke="#a33" stroke-width="2" />
<text x="510" y="160" text-anchor="middle">Hot Billet</text>
<line x1="330" y1="155" x2="345" y2="155" stroke="#334" stroke-width="2" />
<text x="100" y="250" text-anchor="middle" fill="#33a">Cool zone</text>
<text x="255" y="250" text-anchor="middle" fill="#a63">Warm zone</text>
<text x="510" y="250" text-anchor="middle" fill="#a33">Hot zone</text>
<line x1="40" y1="260" x2="680" y2="260" stroke="#334" />
</svg>

### Safety Considerations

- **Burn and radiation hazards**: barriers, exclusion zones, and remote operation.
- **Molten metal and steam explosion**: keep tooling dry; preheat and dry ladles and tools according to foundry practice.
- **Fluid fires**: use fire-resistant hydraulic fluids, shielded hoses, and fire suppression in areas near ignition sources.
- **Stored energy**: accumulators and suspended loads must be safely discharged and supported before maintenance.
- **Fail-safe retention**: mechanical locks or spring-applied clamps to maintain hold on loss of pressure or power, with an independent safety catch for lifted loads.
- **Pinch and crush hazards**: interlocked guarding around the manipulator swing area and press.
- **Applicable standards** (verify current editions and jurisdiction): ISO 10218 (industrial robots), ISO 13849-1 (control system safety), ISO 4413 (hydraulic systems), ISO 12100 (machinery risk assessment), and sector rules such as EN 746 for industrial thermoprocessing equipment and EN 13462 or national foundry safety codes. [Unverified] Applicability and exact requirements vary by machine type and region.

### Maintenance and Wear Management

- Design jaw tips, liners, and pads as replaceable wear parts with quick-change fixings.
- Inspect pins, bushings, and cooling-water lines on a scheduled basis; check for cracks and heat checking on hot-contact surfaces.
- Apply high-temperature lubricants or dry-film lubricants compatible with the temperature range.
- Track jaw wear, since worn serrations reduce friction and worn pins introduce play that harms positioning.
- Manage scale buildup and debris with air blow-off or scrapers.
- Stock spare hot-zone components, since these fail faster than structural parts.

### Common Failure Modes

| Failure | Cause | Mitigation |
| --- | --- | --- |
| Workpiece slip during blow | Insufficient clamp force, worn jaws, scale film | Serrated or V-jaws, higher pressure, accumulator support |
| Jaw tip softening or heat checking | Overheating, thermal cycling | Hot-work steel inserts, cooling, duty management |
| Seal and hose failure | Radiant heat, fluid overheating | Shields, fire sleeves, remote hydraulics, high-temperature seals |
| Pin seizure | Scale, lack of lubrication | Sealed or solid-lubricant bushings, cleaning routines |
| Sensor failure | Heat and vibration | Remote mounting, shielding, robust sensor types |
| Fatigue cracks in tong arms | Cyclic impact loads | Larger fillet radii, forged or cast arms, inspection with NDT |
| Part cooling and shrink-on | Grip on part that contracts as it cools | Regulated pressure, compliance in jaw geometry |

### Design Workflow

1. Define the workpiece: mass range, geometry, temperature range, and surface condition.
2. Identify the process interfaces: furnace, press or hammer, quench, and transfer path.
3. Determine required grip force including impact, torque, and thermal shrink or expansion effects.
4. Select gripper type (tong, parallel jaw, cradle, or manipulator head) and actuation (hydraulic, mechanical, or hybrid).
5. Design thermal protection: shielding, cooling, standoff distance, and material selection.
6. Add fail-safe retention, load-holding valves, and monitoring.
7. Specify fluids, seals, hoses, and remote power unit location.
8. Integrate sensing and press interlocks.
9. Perform structural, fatigue, and thermal analyses; validate by test.
10. Define maintenance intervals and spare-part strategy.

### Conclusion

Forging and foundry gripping applications combine heavy loads, high temperatures, impact, and contamination in a single environment. Successful gripper designs manage heat through shielding, cooling, and material choice; secure the part with force and geometry sized for torque and impact; protect hydraulics with fire-resistant fluids and remote placement; and enforce safety through fail-safe retention and interlocks. Numerical values in this reference are indicative, and actual designs must be verified against governing standards, component ratings, and site-specific measurements.

**Related Topics**

- Open-die forging manipulator kinematics and control
- Hot-work tool steels and coatings for gripper jaws
- Fire-resistant hydraulic fluids and seal compatibility
- Die-casting extraction robots and cooling strategies
- Ladle handling and tilt-pour manipulators
- Thermal analysis and finite element modeling of hot-zone tooling
- Accumulator-based shock absorption for impact loads
- Press-line automation and robot-press synchronization
## Metals and Alloys for Motion Components


### Overview

Metals and alloys form the primary structural and functional material class for actuator and transmission components subject to cyclic loading, sliding or rolling contact, and torque/force transmission. Material selection for motion components (shafts, gears, bearings, fasteners, housings) balances mechanical strength, fatigue resistance, wear resistance, machinability, and cost, with different alloy families favored for different functional roles within an actuation system.

### Key Material Properties for Motion Components

- **Yield strength**: the stress at which a material begins to deform plastically; governs the maximum allowable stress in components under static or quasi-static load without permanent deformation.
- **Ultimate tensile strength (UTS)**: the maximum stress a material can withstand before fracture, used with appropriate safety factors for static strength verification.
- **Fatigue strength (endurance limit)**: the stress amplitude below which a material can theoretically withstand an effectively infinite number of load cycles, critical for shafts, gear teeth, and springs subject to repeated cyclic loading throughout an actuator's service life.
- **Hardness**: resistance to surface indentation and wear, commonly measured on the Rockwell (HRC) or Brinell (HB) scales, directly relevant to gear tooth surface durability and bearing race longevity.
- **Modulus of elasticity (Young's modulus, $E$)**: the material's stiffness, governing elastic deflection under load; steel and most steel alloys share a very similar modulus (~200 GPa) regardless of specific alloy composition or heat treatment.
- **Fracture toughness**: resistance to crack propagation, particularly important in components subject to shock loading or where surface defects/stress concentrations are unavoidable.

### Steel Alloys

Steel is the dominant material family for load-bearing motion components due to its favorable strength-to-cost ratio and well-established heat treatment processes.

- **Plain carbon steels** (e.g., 1045, 1060): moderate strength, good machinability, commonly used for shafts and lower-duty gears; can be surface-hardened (induction or flame hardening) for improved wear resistance while retaining a tough core.
- **Alloy steels** (e.g., 4140, 4340, 8620): contain chromium, molybdenum, nickel, and other alloying elements to improve hardenability, fatigue strength, and toughness; widely used for highly loaded shafts, gears, and fasteners in demanding actuation applications.
- **Carburizing (case-hardening) steels** (e.g., 8620, 9310): low-carbon alloy steels designed for carburizing heat treatment, producing a hard, wear-resistant surface case (typically 58–62 HRC) over a tough, ductile core — the standard approach for high-performance gear teeth subject to both surface wear and bending fatigue.
- **Stainless steels** (e.g., 303, 316, 17-4 PH): selected for corrosion resistance in harsh or wash-down environments; austenitic grades (303, 316) offer good corrosion resistance but lower strength and are non-heat-treatable via standard hardening, while precipitation-hardening grades (17-4 PH) achieve higher strength through aging heat treatment while retaining useful corrosion resistance.
- **Tool steels** (e.g., D2, A2, O1): very high hardness and wear resistance, used for wear surfaces, dies, and specialty gear/cam applications where extreme surface durability is required, at higher cost and typically lower toughness than case-hardened alloy steels.

### Aluminum Alloys

Aluminum alloys are selected for motion components where weight reduction is prioritized over the highest achievable strength or wear resistance.

- **6000 series** (e.g., 6061-T6): moderate strength, good corrosion resistance, excellent machinability and weldability; common for actuator housings, brackets, and structural frame components where weight savings matter but loads are moderate.
- **7000 series** (e.g., 7075-T6): higher strength (approaching some steel alloys on a strength basis, though with roughly one-third the density), used for higher-stress structural components in weight-sensitive applications such as aerospace and robotics; generally more expensive and less weldable than 6000 series.
- **Cast aluminum alloys** (e.g., A356, A380): used for complex-geometry housings and brackets produced via die or sand casting, offering good dimensional flexibility at the cost of somewhat lower mechanical properties than wrought alloys.

[Inference] Aluminum alloys are rarely used for direct gear tooth or high-load bearing surfaces due to lower surface hardness and fatigue strength relative to hardened steel, though they see extensive use in housings, structural frames, and lightly loaded linkage members where their favorable strength-to-weight ratio outweighs these limitations.

### Bronze and Copper Alloys

- **Bronze** (tin bronze, aluminum bronze, phosphor bronze): widely used for plain (sliding) bearings, worm gears, and bushings due to favorable tribological properties against steel — good conformability, embeddability of contaminants, and self-lubricating characteristics when combined with oil-impregnation (sintered bronze bushings).
- **Brass**: used for lower-load bushings, small gears, and components requiring good machinability and moderate corrosion resistance, though generally lower strength than bronze.

The steel-on-bronze material pairing is a long-established standard combination for worm gear sets, specifically because bronze's relatively low hardness and good sliding compatibility with hardened steel accommodates the high sliding-contact ratio inherent to worm gear meshing, reducing wear and galling risk that would occur with a steel-on-steel worm gear pairing.

### Cast Iron

**Cast iron** (gray iron, ductile/nodular iron) offers good damping capacity (vibration absorption), wear resistance, and low cost, commonly used for machine bases, housings, and gearbox casings where dimensional stability and vibration damping are valued over strength-to-weight ratio.

- **Gray cast iron**: good compressive strength and excellent vibration damping, but relatively brittle with low tensile strength, suited to compression-dominated structural applications like machine bases.
- **Ductile (nodular) cast iron**: improved tensile strength and ductility compared to gray iron due to spheroidal graphite structure, sometimes used for gears and crankshafts in less demanding or cost-sensitive applications.

### Titanium Alloys

**Titanium alloys** (e.g., Ti-6Al-4V) offer an exceptional strength-to-weight ratio and excellent corrosion resistance, used in high-performance, weight-critical actuation applications (aerospace actuators, high-end robotics) where cost is a secondary consideration relative to weight savings. [Unverified] Specific application suitability and cost-effectiveness relative to high-strength steel or aluminum alternatives should be evaluated on a case-by-case basis given titanium's significantly higher material and machining cost.

### Heat Treatment's Role in Motion Component Performance

Heat treatment processes substantially modify steel alloy properties without changing base composition, and are central to achieving the property combinations required for motion components:

- **Through-hardening (quench and temper)**: uniform hardness throughout the cross-section, suited to components where the entire section must resist wear or where high core strength is needed (e.g., some shafts and fasteners).
- **Case hardening (carburizing, nitriding, induction hardening)**: produces a hard wear-resistant surface layer over a tougher, more ductile core, the preferred approach for gear teeth and other components subject to concentrated surface contact stress combined with cyclic bending.
- **Stress relieving and annealing**: reduces residual stresses from machining or prior heat treatment, improving dimensional stability and reducing distortion risk, often applied as an intermediate step in precision component manufacturing.

### System-Level Framing

**Key Points**

- Steel alloys, particularly case-hardened alloy steels, remain the dominant material choice for highly loaded, cyclically stressed motion components (shafts, gears) due to their favorable combination of core toughness and surface hardness achievable through heat treatment.
- Material pairing, not just individual material selection, is critical in sliding-contact applications — the steel-on-bronze worm gear pairing exemplifies how dissimilar material combinations can outperform same-material pairings for specific tribological requirements.
- Aluminum alloys are favored for weight-sensitive structural and housing components but are generally unsuitable for direct high-load gear tooth or bearing surfaces due to lower achievable surface hardness and fatigue strength compared to hardened steel.
- Cast iron's superior vibration damping makes it a persistent choice for machine bases and gearbox housings despite lower strength-to-weight ratio compared to steel or aluminum alternatives.
- Heat treatment selection (through-hardening vs. case hardening) must match the component's functional requirement — case hardening for concentrated surface contact stress (gears, cam surfaces) versus through-hardening for components requiring uniform strength through the full cross-section.

### Illustrative Example

A gear designer selecting materials for a two-stage gearbox must choose between a carburized 8620 steel gear pair for the high-torque first stage and a bronze worm/steel worm-wheel pairing for a self-locking second stage.

For the first stage (spur or helical gears transmitting continuous high torque), carburized 8620 steel is selected for its combination of a tough core (resisting tooth root bending fatigue) and hard case (58–62 HRC, resisting surface pitting and wear) — a standard material choice validated by widespread industrial gearbox practice.

For the second stage (requiring self-locking to hold position without continuous motor power), a steel worm meshing with a bronze worm wheel is selected specifically for the favorable sliding-friction characteristics of the steel-bronze pairing, accepting the tradeoff of lower transmission efficiency (typically 50–90% depending on lead angle) in exchange for the self-locking behavior and reduced wear risk compared to a same-material (steel-on-steel) worm pairing. [Inference] The specific carburizing depth, core hardness target, and bronze alloy grade would require detailed engineering calculation based on the actual torque, speed, and duty cycle requirements, which are beyond the scope of this general material selection overview.

**Related Topics**

- Heat Treatment Processes: Carburizing, Nitriding, Induction Hardening
- Gear Material Selection and AGMA Strength Ratings
- Bronze and Bearing Material Tribology
- Fatigue Analysis and the S-N Curve for Cyclic Loading
- Aluminum vs. Steel Tradeoffs in Weight-Sensitive Design
- Corrosion Resistance and Material Selection for Harsh Environments
- Cast Iron Applications in Gearbox Housing Design
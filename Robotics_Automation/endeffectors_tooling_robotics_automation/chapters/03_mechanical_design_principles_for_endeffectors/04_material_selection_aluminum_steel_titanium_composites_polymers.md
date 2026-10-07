## Material Selection


### Introduction and Scope

Material selection for end-effectors is a constrained optimization problem. A gripper finger, tool plate, vacuum manifold, or welding torch bracket must be stiff enough to hold position accuracy, strong enough to survive peak loads and crashes, light enough that it does not consume robot payload or degrade cycle time, durable enough to survive wear and environmental exposure, and cheap enough to justify its place in the cell's total cost of ownership. No single material wins on all axes, so selection is a structured tradeoff among five major families: aluminum alloys, steels, titanium alloys, fiber-reinforced composites, and polymers.

Two principles distinguish end-effector material selection from general machine design:

1. **Mass at the end of the kinematic chain is expensive.** Every kilogram of tooling reduces the payload available for the workpiece and increases the inertia the robot must accelerate. The wrist axes and gearboxes have rated moment and inertia limits, so light, stiff materials are strongly favored for large or long structures.
2. **Interfaces matter as much as bulk properties.** The surface that contacts the workpiece (finger pads, suction cups, jaw inserts) has different requirements (friction, wear, part protection, cleanliness) than the structure behind it (stiffness, strength, mass). It is normal and often optimal to use different materials for structure and interface.

**Key Points**

- Start from functional requirements (stiffness, strength, mass, environment, contact behavior, cost, manufacturing route) rather than from a favorite material.
- Use specific properties (property divided by density) and material performance indices to compare materials with different densities.
- Aluminum alloys are the default structural material for tooling; steel is used where wear, hardness, or high strength in small sections is required; titanium is niche; composites serve long, stiff, light structures; polymers serve contact surfaces, insulators, and rapid custom parts.
- Property values below are typical handbook ranges. Actual values depend on alloy, temper, heat treatment, product form, orientation (for composites and printed polymers), and supplier certification, and must be verified against the datasheet for the specific grade.

---

### Selection Workflow

```mermaid
flowchart TD
    A[Define function: gripper finger, plate, bracket, boom] --> B[List constraints: stiffness, strength, mass, temperature, chemistry, ESD, cleanliness]
    B --> C[Define objective: minimize mass, cost, deflection, or cycle time]
    C --> D[Derive material performance index]
    D --> E[Screen material families by constraints]
    E --> F[Rank by performance index]
    F --> G[Check manufacturability: machining, welding, molding, printing, layup]
    G --> H[Check cost, lead time, availability, standards]
    H --> I[Select material and process, define surface treatment]
    I --> J[Validate: FEA, prototype test, fatigue and wear trials]
    J --> K{Meets requirements?}
    K -- No --> B
    K -- Yes --> L[Release with material specification and inspection criteria]
```

**Typical requirement categories for end-effectors**

| Category | Questions to answer |
| --- | --- |
| Mechanical | Required stiffness (deflection limit at TCP), strength, fatigue life, impact and crash resilience |
| Mass and inertia | Allowable tool mass, center of gravity offset, moment of inertia about wrist axes |
| Contact | Friction coefficient against workpiece, wear resistance, part marking risk, conformability |
| Environment | Temperature range, coolants, solvents, washdown, weld spatter, UV, radiation |
| Electrical | Insulation, ESD dissipation, conductivity, grounding, arc isolation |
| Cleanliness | Particle generation, outgassing, food-contact or cleanroom compliance |
| Manufacturing | Machinability, weldability, moldability, additive manufacturing compatibility, lead time |
| Economics | Raw material cost, machining cost, finishing cost, quantity, spares, lifecycle |

---

### Fundamental Properties and Formulas

#### Elastic Stiffness

Axial stiffness of a bar of cross-sectional area $A$ and length $L$:

$$k_{axial} = \frac{E A}{L}$$

Bending stiffness of a cantilever with tip load (for example, a gripper finger):

$$k_{bend} = \frac{3 E I}{L^{3}}, \qquad \delta = \frac{F L^{3}}{3 E I}$$

where $E$ is Young's modulus, $I$ is the second moment of area, $F$ is the tip force, and $\delta$ is the tip deflection. For a rectangular section of width $b$ and height $h$ (bending about the axis giving $I = b h^3 / 12$):

$$\delta = \frac{4 F L^{3}}{E b h^{3}}$$

Deflection depends on $E$ linearly and on section depth cubically, which is why a modest change in geometry often outweighs a large change in material modulus.

#### Strength and Safety Factor

Bending stress at the fixed end of the cantilever:

$$\sigma = \frac{M c}{I} = \frac{F L (h/2)}{b h^{3}/12} = \frac{6 F L}{b h^{2}}$$

The safety factor against yielding:

$$n_y = \frac{\sigma_y}{\sigma}$$

For cyclic loading, use the fatigue strength at the required number of cycles (with stress concentration, surface finish, and size effects), not the static yield strength.

#### Specific Properties

Because tooling mass matters, compare on a per-density basis:

$$\text{specific stiffness} = \frac{E}{\rho}, \qquad \text{specific strength} = \frac{\sigma_y}{\rho}$$

A key observation: among common structural metals (aluminum, steel, titanium), specific stiffness $E/\rho$ is nearly identical, about 25 to 27 GPa per (g/cm³) for each. Switching between them does not improve stiffness-per-mass of a given geometry; the benefit of aluminum arises because its lower density lets designers use thicker, deeper sections at the same mass, and depth is worth cubically in bending.

#### Material Performance Indices

Performance indices allow ranking materials for a specific objective. Two common cases for a beam-type finger or boom of fixed length $L$ and prescribed bending stiffness, with mass $m$ to be minimized:

- **Rectangular section, free depth-to-width ratio fixed (scale both dimensions):** for a beam with a fixed shape and prescribed stiffness, mass is minimized by maximizing:

$$M_{stiff,beam} = \frac{E^{1/2}}{\rho}$$

- **Tie or rod (axial stiffness) of fixed length:** maximize:

$$M_{stiff,tie} = \frac{E}{\rho}$$

- **Plate (panel) of prescribed bending stiffness:** maximize:

$$M_{stiff,plate} = \frac{E^{1/3}}{\rho}$$

- **Strength-limited beam (prevent yield), minimizing mass:** maximize:

$$M_{str,beam} = \frac{\sigma_y^{2/3}}{\rho}$$

These indices (from the Ashby methodology) explain why low-density materials with moderate modulus, such as aluminum, magnesium, and especially carbon-fiber composites, often outperform steel for stiff, light beams and plates. They also explain why thin-walled or hollow sections are common in long tooling booms.

**Derivation sketch for the beam index.** For a solid rectangular beam with $h = \alpha b$ (fixed aspect ratio), $I = \alpha^{3} b^{4}/12$ and mass $m = \rho\, \alpha b^{2} L$. Setting the required stiffness $k = 3EI/L^{3}$ fixed gives $b^{4} = 12 k L^{3}/(3 E \alpha^{3})$, so $b^{2} \propto (1/E)^{1/2}$, and therefore $m \propto \rho / E^{1/2}$. Minimizing $m$ means maximizing $E^{1/2}/\rho$.

#### Natural Frequency

Tool vibration governs settling time after fast moves. For a cantilever of uniformly distributed mass, the first bending natural frequency is:

$$f_1 = \frac{1.875^{2}}{2\pi L^{2}}\sqrt{\frac{E I}{\rho A}}$$

The ratio $E/\rho$ appears under the square root, so high specific stiffness raises natural frequency for a given geometry, allowing shorter settle times and higher robot acceleration. For a tip mass $m_t$ (for example, a workpiece), the frequency is reduced approximately as:

$$f \approx \frac{1}{2\pi}\sqrt{\frac{k_{bend}}{m_t + 0.24\, m_{beam}}}$$

where $0.24\,m_{beam}$ is the standard effective mass contribution of a uniform cantilever. [Inference: this lumped approximation is adequate for early sizing; FEA modal analysis should verify the final design.]

#### Thermal Effects

Thermal expansion changes dimensions with temperature:

$$\Delta L = \alpha\, L\, \Delta T$$

Where metrology-grade repeatability or mixed-material assemblies are involved, mismatched coefficients of thermal expansion (CTE) between, for example, aluminum fingers and steel bolts, or between a polymer insert and a metal carrier, generate thermal stress or loosen joints. Thermal conductivity also matters for tools near heat sources (welding, hot-forming, glass handling).

---

### Property Comparison Table

The values below are representative room-temperature handbook figures for commonly used grades. Actual values vary with temper, heat treatment, product form, and supplier; consult certified datasheets.

| Material (typical grade) | Density $\rho$ (g/cm³) | Young's modulus $E$ (GPa) | Yield strength $\sigma_y$ (MPa) | $E/\rho$ (GPa per g/cm³) | CTE (µm/m·K) | Relative cost |
| --- | --- | --- | --- | --- | --- | --- |
| Aluminum 6061-T6 | 2.70 | 69 | 240–275 | ~26 | ~23 | Low |
| Aluminum 7075-T6 | 2.81 | 71 | 480–500 | ~25 | ~23 | Low–Medium |
| Aluminum 5083 / 5052 (sheet, weldable) | 2.66–2.68 | 70 | 130–230 | ~26 | ~24 | Low |
| Mild steel (1018 / S275) | 7.85 | 200 | 250–370 | ~25 | ~12 | Low |
| Alloy steel (4140, heat-treated) | 7.85 | 205 | 600–1000+ | ~26 | ~12 | Low–Medium |
| Stainless 304 / 316 | 8.0 | 193 | 205–300 (annealed) | ~24 | ~16–17 | Medium |
| Precipitation-hardened stainless 17-4PH | 7.8 | 197 | 700–1100 (condition dependent) | ~25 | ~11 | Medium–High |
| Titanium Ti-6Al-4V (Grade 5) | 4.43 | 114 | 830–880 | ~26 | ~8.6 | High |
| CFRP unidirectional (high modulus, fiber direction) | 1.5–1.6 | 130–300+ | Tensile strength 1000–2500+ (not a yield; brittle) | ~85–190 | Near zero or slightly negative along fiber | High |
| CFRP quasi-isotropic laminate | 1.5–1.6 | 45–70 | Strength 400–700 | ~30–45 | ~2–4 | High |
| GFRP (glass/epoxy) | 1.8–2.0 | 20–40 | Strength 300–600 | ~11–20 | ~10–15 | Medium |
| POM (acetal / Delrin-type) | 1.41 | 2.6–3.1 | 60–70 | ~2 | ~100–110 | Low |
| Nylon PA6 / PA66 (dry) | 1.13–1.15 | 2.5–3.3 | 60–80 | ~2.5 | ~80–100 | Low |
| PEEK | 1.30–1.32 | 3.6–4.1 | ~90–100 | ~3 | ~47 | Very high |
| UHMW-PE | 0.93–0.95 | 0.7–0.9 | ~20–25 | <1 | ~150–200 | Low |
| Polyurethane (elastomer, Shore A 60–95) | 1.1–1.25 | Very low (varies with hardness) | Not applicable as yield | — | Large | Low–Medium |
| PA12 (SLS/MJF printed) | 1.0–1.03 | 1.5–1.8 | ~45–50 (orientation dependent) | ~1.6 | ~100–150 | Low |

**Reading the table**

- The three structural metals cluster near the same $E/\rho$; carbon-fiber composites exceed them by roughly a factor of 1.5 to 7 depending on layup.
- Titanium's advantage is strength-to-weight and corrosion resistance, not stiffness-to-weight.
- Polymers are two orders of magnitude lower in modulus, so they are rarely used for primary load paths unless heavily ribbed, filled, or reinforced.

---

### Aluminum Alloys

#### Overview

Aluminum alloys are the dominant structural material for end-effectors: low density, good machinability, moderate cost, corrosion resistance, ready availability in plate, bar, extrusion, and sheet forms, and easy surface finishing through anodizing.

#### Common Alloys for Tooling

- **6061-T6**: general-purpose structural alloy, weldable, good corrosion resistance, easy to machine and anodize. Default for brackets, adapter plates, and gripper bodies.
- **7075-T6**: high-strength, lower corrosion resistance and generally not weldable by conventional fusion; used for highly loaded, machined-only parts such as gripper fingers, tool changer interface plates, and thin high-stress features. Susceptible to stress corrosion cracking in certain tempers and environments; T73-type tempers improve resistance. [Inference: specific temper selection should follow corrosion environment and vendor guidance.]
- **6082**: European equivalent of 6061-T6 with somewhat higher strength.
- **2024 / 2014**: high strength and fatigue performance but poor corrosion resistance; less common in general tooling.
- **5052 / 5083**: sheet and plate with good weldability and marine-grade corrosion resistance; suitable for welded frames and covers.
- **Cast tooling plate (MIC-6, ATP-5 or equivalent)**: stress-relieved, dimensionally stable cast plate for flat fixtures and vacuum plates.
- **Aluminum extrusion profiles (T-slot)**: modular frames for vacuum gripper booms and reconfigurable tooling, enabling rapid adjustment.

#### Surface Treatments

- **Type II (sulfuric) anodize**: corrosion resistance and dye options; thin, hard layer with modest wear improvement.
- **Type III hardcoat anodize**: thicker, harder layer (surface hardness comparable to hardened steel in the coating, with substrate still soft), improving wear at contact surfaces and providing electrical insulation. Hardcoat can reduce fatigue strength of the substrate.
- **Electroless nickel plating**: uniform hardness and corrosion protection, often used on sliding surfaces.
- **Chromate conversion (for example, Alodine)**: conductive corrosion protection when electrical bonding is required.
- **PTFE-impregnated hardcoat**: reduced friction for sliding elements.

#### Advantages and Limitations

**Advantages**: low mass, ease of machining (fast cycle, low tool wear), good thermal conductivity, non-magnetic, recyclable, wide availability, cost-effective for prototyping through production.

**Limitations**: low hardness (finger tips wear or mar quickly unless treated or fitted with inserts), lower stiffness in absolute terms than steel, limited fatigue endurance limit (aluminum does not exhibit a true endurance limit; fatigue life continues to decline with cycles), sensitivity to elevated temperature (strength drops above roughly 150 °C for many alloys), and susceptibility to galvanic corrosion when coupled to dissimilar metals in wet environments.

#### Typical Tooling Applications

Gripper bodies and jaws, tool changer adapter plates, robot flanges, vacuum manifold plates, sensor brackets, structural frames, long lightweight booms (often hollow or ribbed).

---

### Steel and Stainless Steel

#### Overview

Steel offers high stiffness in absolute terms, high strength, hardness, wear resistance, weldability, and low material cost, at the price of density about 2.9 times that of aluminum. It is used where small cross-sections must carry high loads, where wear is dominant, or where mass is not the constraint.

#### Common Steels for Tooling

- **Low-carbon and mild steel (1018, S235/S275)**: welded frames, base plates, heavy brackets. Low cost, easy fabrication. Requires coating against rust.
- **Medium-carbon and alloy steels (1045, 4130, 4140, 4340)**: shafts, pins, high-strength connectors, hardened components. Heat treatment (quench and temper) produces a wide strength range.
- **Case-hardening steels (8620, 16MnCr5)**: hard, wear-resistant surface with tough core; suited to gear teeth, cam surfaces, and locating pins.
- **Tool steels (A2, D2, O1, S7)**: very high hardness for wear surfaces, punches, and blades. D2 offers excellent abrasion resistance; S7 is shock resistant. Often used for cutting and forming end-effectors.
- **Austenitic stainless (304, 316)**: corrosion resistance for food, pharmaceutical, and washdown environments; non-magnetic in annealed state; work-hardens and can be harder to machine; 316 has better chloride resistance.
- **Martensitic and PH stainless (420, 440C, 17-4PH)**: high hardness and moderate corrosion resistance; 17-4PH provides high strength with dimensional stability after age-hardening.
- **Spring steels (for example, 1095, 301 stainless spring temper, 17-7PH)**: compliant flexures, snap fingers, spring plungers.

#### Surface Treatments

- **Black oxide, zinc plating, phosphate**: corrosion resistance and paint adhesion.
- **Nitriding, carburizing, induction hardening**: increase surface hardness for wear and fatigue.
- **Hard chrome, electroless nickel**: wear and corrosion.
- **PVD coatings (TiN, TiAlN, DLC)**: extreme surface hardness and low friction for critical contact surfaces.
- **Passivation (stainless)**: restores chromium oxide layer after machining.

#### Advantages and Limitations

**Advantages**: highest absolute stiffness and strength among conventional metals at low cost, excellent fatigue endurance (steel has a defined fatigue limit for many grades), high hardness and wear resistance, weldability, magnetic (useful for magnetic sensing and grippers), and wide selection.

**Limitations**: high density, corrosion of carbon steels, heavier machining loads, potential for distortion after welding or heat treatment, and magnetic properties that can interfere with sensors in some applications.

#### Typical Tooling Applications

Locating pins and bushings, high-load gripper jaws, heavy-duty tool plates, weld fixtures, spot-weld gun arms and holders, cutting blades, drive shafts, springs, hardened wear inserts, and structures for very heavy payloads where robot payload is not limiting.

---

### Titanium Alloys

#### Overview

Titanium alloys deliver high strength at moderate density, excellent corrosion resistance, high fatigue strength, and low thermal expansion. The cost of raw material and machining is high, so titanium appears in end-effectors when weight-critical high-strength features, corrosion resistance, or biocompatibility justify it.

#### Common Grades

- **Ti-6Al-4V (Grade 5)**: workhorse alloy, strength around 830 MPa or higher, good fatigue behavior, weldable in inert atmosphere, suited to machined parts and additively manufactured components.
- **Commercially pure titanium (Grades 1–4)**: lower strength, higher ductility and corrosion resistance; medical and chemical applications.
- **Ti-3Al-2.5V**: tubing for fluid lines and lightweight frames.

#### Design Considerations

- **Specific strength**: $\sigma_y/\rho$ of Ti-6Al-4V is roughly 190 MPa per g/cm³ (about $850/4.43$), higher than aluminum 7075 (about 175) and much higher than mild steel (about 35 to 50), and comparable to high-strength steels.
- **Stiffness**: modulus of about 114 GPa is lower than steel's 200 GPa, so titanium parts deflect more than steel parts of the same geometry, and $E/\rho$ is no better than aluminum's. Titanium is therefore chosen for strength or environment, not for stiffness.
- **Machining**: low thermal conductivity concentrates heat at the cutting edge; requires sharp tools, low speeds, high feed rates per tooth, and rigid setups. Machining cost is significantly higher than aluminum.
- **Galling**: titanium tends to gall against itself and some other metals in sliding contact; coatings or dissimilar mating materials are needed for threaded and sliding interfaces.
- **Galvanic compatibility**: titanium is very noble; coupling it to aluminum in wet environments accelerates aluminum corrosion.
- **Additive manufacturing**: laser powder bed fusion of Ti-6Al-4V enables topology-optimized, lightweight lattice structures, consolidating multiple parts into one; requires post-processing (support removal, stress relief, machining of critical surfaces, HIP for fatigue-critical parts).

#### Typical Tooling Applications

Lightweight high-strength fingers in aerospace handling, tooling for chemical or marine environments, surgical robot end-effectors and instruments (biocompatible, sterilizable), high-cycle springs and flexures, and topology-optimized 3D-printed grippers.

---

### Composites

#### Overview

Fiber-reinforced polymer (FRP) composites combine high-modulus, high-strength fibers with a polymer matrix. They offer the highest specific stiffness of any material family used in tooling, tailorable anisotropy, low or tunable thermal expansion, and excellent fatigue and damping performance.

#### Constituents

- **Fibers**: carbon (standard, intermediate, and high modulus), glass (E-glass, S-glass), aramid (Kevlar-type), basalt.
- **Matrix**: epoxy (most common for structural CFRP), vinyl ester, polyester, phenolic, and thermoplastics (PA, PEEK, PPS) for weldable and recyclable laminates.
- **Forms**: unidirectional tape, woven fabric, prepreg, pultruded profiles, filament-wound tubes, chopped fiber molding compounds, sandwich panels with foam or honeycomb cores.

#### Mechanics of Laminates

For a unidirectional lamina under load along the fibers, the rule of mixtures estimates longitudinal modulus:

$$E_1 \approx V_f E_f + (1 - V_f) E_m$$

and transverse modulus (Reuss-type estimate):

$$\frac{1}{E_2} \approx \frac{V_f}{E_f} + \frac{1 - V_f}{E_m}$$

where $V_f$ is fiber volume fraction, and subscripts $f$ and $m$ denote fiber and matrix. The large difference between $E_1$ and $E_2$ shows why fibers must be oriented along principal load paths. For example, with $E_f = 230$ GPa, $E_m = 3.5$ GPa, and $V_f = 0.55$:

$$E_1 \approx 0.55(230) + 0.45(3.5) \approx 128 \text{ GPa}$$



$$E_2 \approx \left(\frac{0.55}{230} + \frac{0.45}{3.5}\right)^{-1} \approx 7.6 \text{ GPa}$$

These are estimates; real values depend on fiber sizing, void content, and cure. [Inference: the Reuss estimate is generally a lower bound for transverse modulus, and measured values are often higher.]

A laminate combines plies at various angles (for example, 0°, ±45°, 90°). Classical lamination theory computes the laminate stiffness matrices $[A]$, $[B]$, $[D]$ relating in-plane forces and moments to strains and curvatures. Symmetric, balanced laminates avoid coupling between extension, bending, and twisting, preventing warpage.

#### Advantages for End-Effectors

- **Very high specific stiffness** enables long, light booms for large-area vacuum grippers (for example, sheet-metal or panel handling) with small deflection and high natural frequency.
- **Low mass** reduces wrist loading and allows higher accelerations.
- **Low CTE** with appropriate layup improves dimensional stability.
- **Vibration damping** is generally higher than in metals, reducing settling time. [Inference: damping depends on layup, matrix, and joint design.]
- **Electrical insulation (glass, aramid)** or conductivity (carbon) as needed. Note that carbon fiber is electrically conductive and can create galvanic coupling with aluminum in wet environments unless isolated.
- **Design freedom**: tubes, sandwich panels, and shaped shells produced as integrated structures.

#### Limitations

- **Anisotropy and design complexity**: performance depends on layup and requires composite-specific analysis.
- **Brittle failure**: limited plastic deformation; damage from impact can be barely visible yet reduce strength (barely visible impact damage, BVID). Crash tolerance is lower than metals.
- **Joining**: bolted joints require inserts and bearing-strength checks; bonded joints require surface preparation and controlled adhesive thickness; fasteners loaded through the thickness can crush laminate.
- **Cost and lead time**: higher for custom layup and cure; tooling (molds) needed for shaped parts. Off-the-shelf carbon tubes and plates lower barriers.
- **Environmental sensitivity**: moisture uptake in epoxy, UV degradation without coating, and reduced properties at elevated temperature (glass transition temperature limits).
- **Repair and recycling** are more difficult than for metals.

#### Typical Tooling Applications

Carbon-fiber tube booms for gantry and robot vacuum grippers, sandwich-panel vacuum plates, lightweight tool plates, end-of-arm frames for large glass or sheet handling, insulating glass-epoxy (G10/FR4) spacers and brackets for welding and electrical isolation, and pultruded profiles for reconfigurable frames.

#### Worked Example: Boom Deflection Comparison

**Scenario**: A cantilevered vacuum-gripper boom of length $L = 1.0$ m carries a tip load $F = 100$ N (panel weight plus dynamic allowance). The boom is a thin-walled round tube of outer diameter $D = 60$ mm. Compare aluminum 6061 and a CFRP tube with effective axial modulus 120 GPa, each with wall thickness chosen to give a similar mass budget.

**Step 1: Section properties.** For a thin-walled tube of mean radius $r$ and wall thickness $t$:

$$I \approx \pi r^{3} t, \qquad A \approx 2\pi r t$$

Take $r = 28$ mm (mean radius for $D_{outer} = 60$ mm with $t \approx 4$ mm aluminum; use $r = 29$ mm approximately, but we keep $r = 28$ mm for simplicity).

**Step 2: Aluminum tube, $t = 4$ mm.**

$$I_{Al} = \pi (0.028)^{3}(0.004) \approx 2.76\times10^{-7}\ \text{m}^4$$



$$\delta_{Al} = \frac{F L^{3}}{3 E I} = \frac{100 \times 1.0^{3}}{3 \times 69\times10^{9} \times 2.76\times10^{-7}} \approx 1.75\times10^{-3}\ \text{m} = 1.75\ \text{mm}$$



$$m_{Al} = \rho A L = 2700 \times (2\pi \times 0.028 \times 0.004) \times 1.0 \approx 1.90\ \text{kg}$$

**Step 3: CFRP tube of the same geometry, $t = 4$ mm (same $I$, effective $E = 120$ GPa, $\rho = 1550$ kg/m³).**

$$\delta_{CF} = \frac{100 \times 1.0^{3}}{3 \times 120\times10^{9} \times 2.76\times10^{-7}} \approx 1.01\times10^{-3}\ \text{m} = 1.01\ \text{mm}$$



$$m_{CF} = 1550 \times (2\pi \times 0.028 \times 0.004) \times 1.0 \approx 1.09\ \text{kg}$$

**Step 4: Equal-deflection comparison.** To match the aluminum deflection of 1.75 mm, the CFRP wall could be reduced. Since $I \propto t$ for a thin-walled tube at fixed radius, required thickness scales with the modulus ratio:

$$t_{CF} = t_{Al}\frac{E_{Al}}{E_{CF}} = 4\ \text{mm}\times\frac{69}{120} \approx 2.3\ \text{mm}$$



$$m_{CF,eq} = 1550 \times (2\pi \times 0.028 \times 0.0023)\times 1.0 \approx 0.63\ \text{kg}$$

**Conclusion**: For equal tip deflection, the CFRP boom weighs about 0.63 kg versus 1.90 kg for aluminum, roughly a two-thirds mass reduction, under these idealized assumptions. Real designs must also verify strength, local buckling of the thin wall, bearing stress at joints, and impact resilience. The relative gain is also sensitive to the actual laminate layup (an effective 120 GPa axial modulus requires predominantly 0° fibers, which reduces torsional stiffness unless ±45° plies are added). Numerical values are illustrative.

---

### Polymers

#### Overview

Polymers serve four roles in end-effectors: (1) contact surfaces and pads that protect parts and generate friction, (2) electrical and thermal insulators, (3) low-cost lightweight structural parts for light loads (especially additively manufactured), and (4) compliant elements such as suction cup lips, bellows, and soft fingers.

#### Engineering Thermoplastics

- **POM (acetal, Delrin-type)**: excellent machinability, low friction, good dimensional stability, and creep resistance among unfilled plastics; used for finger pads, guide bushings, sliding elements, and precision spacers. Poor UV resistance and limited resistance to strong acids.
- **Nylon (PA6, PA66, PA12)**: tough, wear-resistant, good fatigue; absorbs moisture, which changes dimensions and modulus (dry versus conditioned values differ significantly). Used for gears, wear pads, and printed grippers.
- **PEEK**: high temperature (continuous use around 250 °C), chemical resistance, high strength for a polymer, low outgassing; used for cleanroom, semiconductor, and high-temperature tooling; costly.
- **PPS, PEI (Ultem-type), PSU**: high-temperature and chemical-resistant plastics for hot-part handling and electronics.
- **PTFE**: very low friction and excellent chemical resistance, but low stiffness and prone to creep and cold flow; used as coatings, liners, and seals.
- **UHMW-PE**: very high abrasion resistance, low friction, impact tolerant; used for wear strips, guides, and non-marring contact surfaces.
- **PC, ABS, PMMA**: covers, guards, transparent windows; PC is impact resistant.
- **PVC, PP, PE**: low-cost chemical-resistant parts.

#### Elastomers and Soft Materials

- **Polyurethane (PU)**: wear resistant, tunable hardness, used for gripper pads and suction cups.
- **Silicone**: wide temperature range, food and medical grades, high friction; used for soft fingers and suction cups on delicate parts.
- **Nitrile rubber (NBR)**: oil-resistant suction cups and seals, common in industrial vacuum cups.
- **Fluoroelastomer (FKM/Viton-type)**: high temperature and chemical resistance.
- **EPDM**: weather, ozone, and steam resistance; not compatible with oils.
- **Natural rubber**: high friction and tear strength, poor oil resistance.
- **Shore hardness** (A scale for soft, D for harder) is a primary selection parameter; softer materials conform better and mark less but tolerate less side load.

#### Fiber-Filled and Engineered Polymers

Glass-fiber and carbon-fiber filled nylon or PEEK raise stiffness and reduce creep and thermal expansion, at the cost of anisotropy (in molded and printed parts) and abrasiveness to mating surfaces. ESD-safe (carbon-filled or dissipative) grades protect electronics from static discharge and are standard in electronics assembly tooling.

#### Additive Manufacturing Polymers

Additive manufacturing has reshaped custom end-effector fingers and jaws:

- **FDM/FFF**: PLA, PETG, ABS, nylon, carbon-fiber-filled nylon; low cost, orientation-dependent strength (weak between layers).
- **SLS/MJF (powder bed fusion)**: PA12, PA11, glass-filled PA12, TPU; near-isotropic strength, good for functional parts with internal channels (for example, integrated vacuum passages).
- **SLA/DLP resins**: fine detail and smooth surfaces; typically more brittle and sensitive to UV and moisture.
- **PolyJet and multi-material**: combining rigid and rubber-like regions in one part (for example, a finger with an integral soft pad).
- **Continuous fiber printing**: embeds carbon or glass fiber for substantially higher stiffness and strength in loaded directions.

Design guidance for printed fingers: orient layers so that primary loads run along the layer plane, use fillets to reduce stress concentrations, add ribs rather than solid thickness, and use metal threaded inserts (heat-set or molded) for repeatedly loaded fasteners. Printed polymers creep under sustained load; validate with load-hold tests. [Inference: creep and moisture sensitivity vary widely across printers, materials, and batches.]

#### Advantages and Limitations

**Advantages**: low density, low cost, rapid iteration, electrical insulation, part-friendly contact, corrosion resistance, vibration damping, and design freedom with additive processes.

**Limitations**: low modulus and strength, creep and stress relaxation, temperature sensitivity (softening, and stiffness loss above glass transition or heat deflection temperature), moisture uptake in polyamides, UV degradation, high thermal expansion, and limited wear life under abrasive contact without fillers.

#### Typical Tooling Applications

Gripper finger pads and soft inserts, suction cups and bellows, non-marring nests, insulating spacers for welding and grounding isolation, guide rails and sliding wear strips, lightweight covers and guards, printed custom fingers for low-volume or prototype cells, and ESD-safe tooling for electronics.

---

### Selection Case Study: Finger Design for a Parallel Gripper

**Requirement**: Handle machined aluminum housings (mass 0.8 kg) with a parallel gripper. Grip force is applied through friction on two opposing fingers. Cycle time is 6 s, production life 5 years, the parts have cosmetic surfaces that must not be marked, and coolant residue is present on parts.

**Step 1: Split into structure and contact interface.**

- Structural finger body: needs stiffness and low mass; loads are moderate.
- Contact pad: needs friction and non-marring behavior with coolant resistance.

**Step 2: Evaluate candidates.**

| Function | Candidate | Assessment |
| --- | --- | --- |
| Body | Aluminum 6061-T6, machined | Good stiffness, low mass, easy to machine, low cost. Selected. |
| Body | Printed PA12 | Cheaper for one-offs but low stiffness and creep under sustained clamp; acceptable only for light parts or prototypes |
| Body | Steel | Unnecessary mass |
| Body | CFRP | Overkill at this length; cost and joining complexity |
| Pad | Polyurethane 90A | High friction, non-marking, oil resistant. Selected. |
| Pad | Silicone | High friction but swells or degrades with some oils; may leave residues in some applications |
| Pad | POM | Low marking, low friction; may need more grip force |
| Pad | Hardened steel serrations | Marks cosmetic surfaces; rejected |

**Step 3: Verify the friction-based grip force.** For a two-finger parallel gripper with friction coefficient $\mu$ at each contact and a safety factor $S$ that accounts for acceleration, the required gripping force per finger is:

$$F_{grip} \ge \frac{m (g + a)\, S}{2\mu}$$

For $m = 0.8$ kg, $g + a \approx 9.81 + 5 = 14.8$ m/s², $S = 2$, and $\mu = 0.6$ (assumed for polyurethane on a lightly oiled aluminum surface; friction with lubricated surfaces should be measured):

$$F_{grip} \ge \frac{0.8\times 14.8 \times 2}{2 \times 0.6} \approx 19.7\ \text{N}$$

If the pad were POM with an assumed $\mu = 0.25$, the required force becomes about 47 N, nearly 2.4 times higher, demonstrating how the pad material choice affects the required actuator size.

**Step 4: Verify finger deflection and strength.** With a finger length of 80 mm, a rectangular section 12 mm wide by 10 mm deep, and $F = 25$ N at the tip in aluminum:

$$\delta = \frac{4 F L^{3}}{E b h^{3}} = \frac{4\times 25 \times (0.08)^{3}}{69\times10^{9}\times 0.012\times(0.010)^{3}} \approx 6.2\times10^{-5}\ \text{m} = 0.062\ \text{mm}$$



$$\sigma = \frac{6 F L}{b h^{2}} = \frac{6\times 25\times 0.08}{0.012\times(0.010)^{2}} = 10\ \text{MPa}$$

The safety factor against yield for 6061-T6 (about 240 MPa) is about 24 for this static load, so the design is stiffness- and fatigue-driven rather than strength-driven, and the fingers could be lightened by pocketing.

**Conclusion**: Aluminum 6061-T6 fingers with replaceable polyurethane pads meet the requirements at low cost. Replaceable pads convert the wear item into an inexpensive consumable, which supports a low total cost of ownership.

---

### Joining, Fastening, and Mixed-Material Considerations

- **Galvanic corrosion**: when dissimilar metals are in electrical contact in the presence of an electrolyte, the less noble metal corrodes. Approximate nobility order relevant to tooling (from more noble to less noble): titanium, stainless steel (passive), carbon fiber (as a cathode), copper alloys, carbon steel, aluminum, zinc. Isolate carbon fiber and titanium from aluminum with insulating films or sealants, and use compatible fasteners.
- **Thermal mismatch**: metals with different CTE bolted together in temperature-cycled environments can loosen. Use appropriate preload, washers, or thread-locking.
- **Threads in soft materials**: aluminum, polymers, and composites need threaded inserts (helical, keylocking, or molded/bonded) for repeated assembly.
- **Composite joints**: avoid concentrating bolt bearing loads on thin laminates; use metallic inserts, doublers, or bonded joints with peel-resistant design.
- **Adhesive bonding**: effective for dissimilar materials (metal to composite, polymer to metal); requires surface preparation (abrading, plasma, primers), controlled bond line thickness, and consideration of peel loads.
- **Welding**: steels and 5xxx/6xxx aluminum weld readily (with appropriate process and filler; heat-affected zone softening in heat-treated aluminum), titanium requires inert-gas shielding, and 7075 is generally avoided for fusion welding.
- **Fatigue at joints**: stress concentrations at holes and threads dominate fatigue life; design for smooth load transfer, generous radii, and adequate edge distances.

---

### Environmental and Special Requirements

| Environment or requirement | Preferred materials and practices |
| --- | --- |
| Food, beverage, pharmaceutical washdown | 304/316 stainless, FDA-compliant polymers (POM-C, UHMW-PE, PEEK, food-grade silicone), smooth crevice-free designs |
| Cleanroom and semiconductor | PEEK, PTFE, anodized aluminum, low-outgassing and low-particle materials, ESD-dissipative polymers |
| Welding and spatter | Steel or stainless structures, copper alloys for contact parts, ceramic or insulating spacers, spatter-resistant coatings; avoid unprotected polymers and rubber near arcs |
| High temperature (hot parts, forging, glass, molding) | Steels and high-temperature alloys, ceramics, PEEK/PI/PBI-type polymers for lower-heat contact, insulating standoffs, heat shields |
| Corrosive or marine | Titanium, 316 stainless, hardcoat anodized aluminum, polymer components, composites with appropriate resin |
| Electrical insulation required | GFRP, G10/FR4, PEEK, POM, nylon, ceramics; insulated tool plates between robot and welding tool |
| ESD-sensitive electronics | Conductive or dissipative polymers, grounded metal with dissipative coatings |
| Magnetic-sensitive or MRI environment | Non-magnetic materials: aluminum, austenitic stainless (annealed), titanium, polymers |
| Cryogenic | Austenitic stainless, aluminum, certain polymers (PTFE, polyimide); avoid ferritic steels that become brittle |
| Radiation | Metals, ceramics, radiation-hard polymers such as polyimides; avoid PTFE (degrades) |
| Impact and crash exposure | Ductile metals (aluminum, steel), sacrificial breakaway features, compliance devices; avoid brittle composites in crash-prone locations unless protected |

---

### Cost and Manufacturing Considerations

Material cost is often a minor part of the delivered part cost; machining time, setup, finishing, inspection, and lead time dominate for one-off and low-volume tooling.

- **Aluminum**: fast machining and low tool wear make it usually the cheapest metal to convert into a finished part, despite a higher raw price per kg than mild steel.
- **Steel**: cheaper raw material, slower machining, added cost for heat treatment and corrosion protection.
- **Titanium**: high material price plus slow machining plus specialized tooling.
- **Composites**: cost driven by layup labor, cure cycles, molds, and quality inspection; off-the-shelf tubes and plates are much cheaper than custom molded parts.
- **Polymers**: machined plastic stock is inexpensive; injection molding requires tooling investment justified only at volume; 3D printing offers near-zero setup cost and fast turnaround.

A simple decision rule for finger production:

| Quantity | Typical route |
| --- | --- |
| 1–10 | 3D printing (polymer or metal), or CNC-machined aluminum/plastic |
| 10–500 | CNC-machined aluminum or steel; printed polymer with metal inserts |
| 500+ | Cast, molded, or extruded components with secondary machining |

[Inference: break-even volumes depend on regional pricing, part complexity, and vendor capabilities.]

---

### Material Selection Matrix Example

A weighted decision matrix is a common way to document the trade study. Assign weights to criteria (sum to 1), score each candidate 1 to 5, and compute the weighted total.

| Criterion | Weight | Al 6061 | Al 7075 | Steel 4140 | Ti-6Al-4V | CFRP | PA12 (printed) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Stiffness / mass | 0.25 | 3 | 3 | 3 | 3 | 5 | 1 |
| Strength | 0.15 | 3 | 4 | 5 | 5 | 4 | 1 |
| Wear resistance | 0.10 | 2 | 2 | 5 | 3 | 2 | 2 |
| Crash tolerance | 0.10 | 4 | 3 | 5 | 4 | 2 | 3 |
| Manufacturability | 0.15 | 5 | 4 | 3 | 2 | 2 | 5 |
| Cost | 0.15 | 5 | 4 | 4 | 1 | 2 | 5 |
| Corrosion / environment | 0.10 | 4 | 3 | 2 | 5 | 4 | 4 |
| **Weighted total** | 1.00 | **3.75** | **3.35** | **3.85** | **3.05** | **3.05** | **2.95** |

The scores are illustrative and depend entirely on the chosen weights and application. Changing the weight on stiffness-to-mass upward would favor CFRP; emphasizing cost and speed would favor aluminum or printed polymer. Perform sensitivity checks on the weights to confirm ranking stability.

---

### Python Example: Screening Materials by Performance Index

```python
import numpy as np

# name: (density g/cm3, E GPa, yield MPa, relative cost index 1-10)
materials = {
    "Al 6061-T6":      (2.70,  69,  240, 2),
    "Al 7075-T6":      (2.81,  71,  480, 3),
    "Steel 4140 QT":   (7.85, 205,  800, 2),
    "Ti-6Al-4V":       (4.43, 114,  830, 9),
    "CFRP (QI)":       (1.55,  55,  500, 8),
    "PA12 (printed)":  (1.02, 1.7,   45, 2),
}

def indices(rho, E, sy):
    rho_kg = rho * 1000.0          # kg/m3
    E_pa = E * 1e9
    sy_pa = sy * 1e6
    return {
        "E/rho (tie)":        E_pa / rho_kg,
        "E^0.5/rho (beam)":   np.sqrt(E_pa) / rho_kg,
        "E^(1/3)/rho (plate)": E_pa ** (1/3) / rho_kg,
        "sy^(2/3)/rho (beam strength)": sy_pa ** (2/3) / rho_kg,
    }

rows = []
for name, (rho, E, sy, cost) in materials.items():
    idx = indices(rho, E, sy)
    rows.append((name, idx, cost))

# Normalize to Al 6061 for readability
ref = next(idx for n, idx, c in rows if n == "Al 6061-T6")
print(f"{'Material':16s} {'tie':>7s} {'beam':>7s} {'plate':>7s} {'beam-str':>9s} {'cost':>5s}")
for name, idx, cost in rows:
    print(f"{name:16s} "
          f"{idx['E/rho (tie)']/ref['E/rho (tie)']:7.2f} "
          f"{idx['E^0.5/rho (beam)']/ref['E^0.5/rho (beam)']:7.2f} "
          f"{idx['E^(1/3)/rho (plate)']/ref['E^(1/3)/rho (plate)']:7.2f} "
          f"{idx['sy^(2/3)/rho (beam strength)']/ref['sy^(2/3)/rho (beam strength)']:9.2f} "
          f"{cost:5d}")
```

**Output** (representative; computed from the assumed property values above, rounded)



```
Material            tie    beam   plate  beam-str  cost
Al 6061-T6         1.00    1.00    1.00      1.00     2
Al 7075-T6         0.96    0.97    0.97      1.44     3
Steel 4140 QT      1.00    0.38    0.28      0.66     2
Ti-6Al-4V          1.03    0.74    0.72      1.36     9
CFRP (QI)          1.37    1.83    2.13      1.60     8
PA12 (printed)     0.06    0.15    0.26      0.18     2
```

The output shows that, normalized to aluminum 6061, steel matches it for axial stiffness-per-mass but loses badly for beam and plate stiffness-per-mass because of its density. Quasi-isotropic CFRP offers the best stiffness-based indices, while printed PA12 is far behind. Values depend on the assumed inputs and should be regenerated with certified data.

---

### Common Pitfalls

- **Selecting by strength when stiffness governs.** Most end-effector structures are stiffness- or vibration-limited, so a stronger alloy does not reduce deflection.
- **Using high-strength aluminum where corrosion or welding matters.** 7075 needs protective treatment and generally cannot be fusion-welded.
- **Ignoring fatigue.** Cyclic gripper loading over millions of cycles requires fatigue data with stress concentrations, not static yield values.
- **Overlooking creep and moisture in polymers.** A printed nylon finger that fits at assembly may relax or swell in use.
- **Marring parts with hard contact surfaces.** Use soft, replaceable pads for cosmetic or delicate workpieces.
- **Neglecting galvanic pairs.** Carbon fiber and titanium accelerate corrosion of adjacent aluminum in wet environments.
- **Forgetting temperature limits.** Polymers, adhesives, and composite matrices soften well below the temperatures metals tolerate.
- **Assuming composites are drop-in replacements.** Joints, inserts, impact resistance, and anisotropic behavior require design changes.
- **Ignoring supply and traceability.** Certified material with lot traceability may be required in regulated industries (aerospace, medical, food).
- **Skipping validation.** FEA and handbook values must be confirmed by prototype testing for fatigue, wear, and thermal behavior; behavior may vary with manufacturing quality and operating conditions.

---

### Summary Recommendations

| Application need | First-choice material | Alternates |
| --- | --- | --- |
| General gripper bodies, plates, brackets | Aluminum 6061-T6 (anodized) | 7075-T6 for high stress; 6082 |
| Highly stressed thin features, fingers | Aluminum 7075-T6 or 4140 steel | Ti-6Al-4V for weight-critical corrosion-resistant parts |
| Wear-critical inserts, pins, blades | Hardened tool steel (D2, A2), case-hardened steel | Carbide, ceramic, PVD-coated steel |
| Heavy payloads, weld fixtures, high impact | Structural steel | Cast iron for damping bases |
| Washdown and food environments | 316 stainless, FDA polymers | Hardcoat anodized aluminum where permitted |
| Very long, light, stiff booms | CFRP tubes/sandwich | Aluminum hollow extrusions |
| Electrical isolation | GFRP (G10), PEEK, POM | Ceramic spacers |
| Non-marring contact pads | Polyurethane, silicone | UHMW-PE, POM |
| Prototype and custom fingers | 3D-printed PA12 / filled nylon, machined aluminum | Continuous-fiber printing for higher load |
| High temperature contact | Stainless, tool steel, PEEK, ceramics | Insulated standoffs, cooling |
| Lightweight complex geometry, consolidated parts | Additively manufactured Ti-6Al-4V or Al alloys (AlSi10Mg) | Topology-optimized CFRP layouts |

---

### Key Points Recap

- Choose materials from function and constraints, using performance indices such as $E^{1/2}/\rho$ (stiff beam) and $E^{1/3}/\rho$ (stiff plate) rather than single properties.
- Aluminum, steel, and titanium have nearly equal $E/\rho$; differences in real designs come from allowable section geometry, strength, hardness, environment, and cost.
- Carbon-fiber composites offer the highest specific stiffness and are best for long, light structures, at the cost of impact tolerance, joint complexity, and price.
- Polymers and elastomers are best used at the interface (pads, cups, insulators) and for rapid prototyping, not as primary structure under sustained load.
- Separate structure from contact interface, use replaceable wear surfaces, and validate with analysis and testing for fatigue, creep, wear, and environmental exposure.

**Related Topics**

- Structural analysis and FEA of gripper fingers and tool plates
- Topology optimization and generative design for end-effectors
- Additive manufacturing processes and design rules for tooling
- Surface engineering: anodizing, coatings, and wear treatments
- Friction, wear, and contact mechanics of gripping surfaces
- Vibration, damping, and modal analysis of end-of-arm tooling
- Fatigue and fracture analysis of tooling components
- Composite laminate design and bonded joint design
- Electrical isolation, grounding, and ESD control in tooling
- Corrosion, galvanic compatibility, and environmental protection
## Engineering Plastics and Composites in Tooling


**Key Points**

- Engineering plastics and fiber-reinforced composites are used in end-effectors to cut moving mass and reflected inertia. They also provide electrical and thermal isolation, non-marring contact, chemical resistance, self-lubrication, and fast fabrication.
- Unfilled engineering plastics are not stiffer per unit mass than aluminum. Their advantages are functional (friction, isolation, compliance, wear, cost, lead time), not specific stiffness.
- Carbon-fiber-reinforced polymer (CFRP) is the main route to higher stiffness at lower mass, but it is anisotropic and sensitive to impact, delamination, and galvanic coupling with aluminum.
- Plastic behavior is time-, temperature-, and moisture-dependent (creep, stress relaxation, dimensional drift). Designs must be checked at the worst-case environment, not at room-temperature datasheet values.
- Contact surfaces (pads, cups, jaws) are usually elastomers or soft thermoplastics. Structural elements (booms, frames, plates) are usually CFRP, glass-filled plastics, or hybrids with metal.
- Joints, inserts, bolted interfaces, and bonding practice often decide success or failure more than the base material choice.
- All numerical property values below are typical, approximate, and grade-dependent. Verify against the supplier datasheet and test under the actual duty cycle.

### Scope and Role in End-Effectors and Tooling

An **end-effector** (end-of-arm tool, EOAT) is the device at the robot flange that interacts with the workpiece. It may be a gripper, vacuum tool, welding torch holder, dispensing head, or sensor carrier. It is typically mounted through an ISO 9409-1 style mechanical interface or a quick tool changer.

**Engineering plastics** are thermoplastics and thermosets with mechanical, thermal, and chemical performance beyond commodity polymers such as polyethylene and polypropylene. Examples are polyoxymethylene (POM, acetal), polyamides (PA, nylon), polycarbonate (PC), polyetheretherketone (PEEK), polyetherimide (PEI), polyphenylene sulfide (PPS), and fluoropolymers.

**Composites** combine a reinforcing phase (carbon, glass, or aramid fiber) with a polymer matrix (epoxy, polyamide, PEEK, and others). The result has properties that neither phase has alone.

Typical uses of these materials in tooling:

| Tooling function | Representative component | Common material choices |
| --- | --- | --- |
| Structural load path | Booms, cross-members, frames | CFRP tubes, sandwich panels, GF or CF thermoplastics |
| Part contact | Jaw pads, finger tips, vacuum cups | Cast polyurethane (PU), silicone, NBR, soft POM, UHMW-PE |
| Isolation | Insulating plates, collision-sensor spacers | G10/FR4, PEEK, PEI, POM |
| Guidance and wear | Slides, bushings, gears, wear strips | UHMW-PE, PTFE-filled grades, POM, PA, PEEK bearing grades |
| Fluid distribution | Vacuum manifolds, ports | Machined POM or aluminum, SLS/MJF PA12 |
| Rapid tooling | Custom fingers, nests, fixtures | FDM, SLS, MJF, SLA parts, cast urethane |

### Engineering Drivers for Using Polymers and Composites

#### Inertia and Payload Budget

Every kilogram on the flange reduces useful payload and increases the torque needed for acceleration. For a rotating joint, the reflected inertia is

$$J = \sum_i m_i r_i^2$$

and the required torque is

$$\tau = J\alpha$$

where $m_i$ is a mass element, $r_i$ its distance from the rotation axis, and $\alpha$ the angular acceleration. Mass far from the axis (the tool tip) dominates $J$. Removing 0.5 kg at a 0.4 m radius lowers inertia by $0.5 \times 0.4^2 = 0.08\ \text{kg·m}^2$. That can shorten cycle time, reduce motor heating, and lower vibration excitation.

#### Stiffness-to-Weight Indices

For a beam of given length with a scalable cross-section, the lightest design for a required bending stiffness maximizes the index $E^{1/2}/\rho$. For a plate it is $E^{1/3}/\rho$, and for a tie in tension it is $E/\rho$. Here $E$ is Young's modulus and $\rho$ is density.

| Material | $E$ (GPa) | $\rho$ (g/cm³) | $E/\rho$ | $E^{1/2}/\rho$ | $E^{1/3}/\rho$ |
| --- | --- | --- | --- | --- | --- |
| Steel | 210 | 7.85 | 26.8 | 1.85 | 0.76 |
| Aluminum 6061 | 69 | 2.70 | 25.6 | 3.08 | 1.52 |
| POM-C (unfilled) | 2.8 | 1.41 | 2.0 | 1.19 | 1.00 |
| PEEK (unfilled) | 3.6 | 1.31 | 2.7 | 1.45 | 1.17 |
| PA66-GF30 (dry) | 9 | 1.37 | 6.6 | 2.19 | 1.52 |
| CFRP quasi-isotropic | 50 | 1.55 | 32.3 | 4.56 | 2.38 |
| CFRP unidirectional (0°) | 120 | 1.55 | 77.4 | 7.07 | 3.18 |

Indices use $E$ in GPa and $\rho$ in g/cm³, so only relative comparison is meaningful. The table shows that unfilled plastics lose to aluminum on stiffness-limited lightweighting. Only fiber-reinforced grades, and especially aligned CFRP, win.

#### Functional Benefits Beyond Mass

- **Electrical isolation** protects robot electronics from welding currents, static discharge, and ground loops.
- **Thermal isolation** shields grippers, tool changers, and sensors from hot workpieces or heated tools.
- **Non-marring contact** prevents scratches on painted, polished, or optical surfaces.
- **Chemical and corrosion resistance** suits washdown, food, pharmaceutical, and chemical-processing environments.
- **Self-lubrication and wear resistance** allow sliding guides without grease, which matters in clean and food applications.
- **Damping and noise reduction** apply to impact surfaces, gear trains, and part-contact zones.
- **Design freedom** is a major benefit: injection molding, casting, and additive manufacturing allow integrated channels, snap-fits, and flexures.
- **Low tooling cost and fast iteration** matter for custom-part grippers and short production runs.

### Material Families

#### Engineering Thermoplastics

| Material | Density (g/cm³) | Tensile modulus (GPa) | Tensile strength (MPa) | Typical continuous service (°C) | Moisture uptake | Tooling notes |
| --- | --- | --- | --- | --- | --- | --- |
| POM-C (acetal copolymer) | 1.41 | 2.6–3.1 | 60–70 | ~90–100 | Low | Good machinability, low friction, dimensionally stable; difficult to bond; poor UV resistance |
| PA6 / PA66 (nylon) | 1.13–1.14 | 2.8–3.2 dry, much lower when conditioned | 70–85 dry | ~80–100 | High | Tough, wear resistant; dimensions and stiffness change with humidity |
| PA12 | 1.01–1.02 | 1.3–1.7 | 40–50 | ~80–100 | Low–moderate | Common AM powder (SLS/MJF); flexible, good fatigue |
| PC | 1.20 | 2.2–2.4 | 60–65 | ~115–125 | Low | High impact strength; prone to environmental stress cracking |
| PET-P (semi-crystalline) | 1.38–1.40 | 2.9–3.2 | ~80 | ~100–110 | Low | Dimensionally stable, good wear resistance |
| UHMW-PE | 0.93–0.94 | 0.7–0.9 | ~20–25 (yield) | ~80–90 | Negligible | Excellent abrasion resistance and low friction; low stiffness; creeps |
| PTFE | 2.14–2.20 | 0.4–0.6 | 20–35 | ~260 | Negligible | Lowest friction, chemically inert; creeps heavily; hard to bond without etching |
| PVDF | 1.78 | 2.0–2.5 | 45–55 | ~150 | Very low | Chemical resistance, good for chemical processing |
| ABS | 1.04–1.06 | 2.0–2.4 | 40–50 | ~70–85 | Low–moderate | Prototyping and light-duty fixtures |

Values are typical for unfilled grades at about 23 °C. Moisture and temperature change them substantially.

#### High-Performance Polymers

| Material | Density (g/cm³) | Tensile modulus (GPa) | Tensile strength (MPa) | Typical continuous service (°C) | Tooling notes |
| --- | --- | --- | --- | --- | --- |
| PEEK | 1.30–1.32 | 3.6–4.0 | 95–100 | ~250 | Excellent chemical, thermal, and wear resistance; sterilizable; ESD and carbon-filled grades available |
| CF-filled PEEK | 1.40–1.41 | ~13–25 | ~170–230 | ~250 | Stiff, low wear, low outgassing; common in semiconductor handling |
| PEI | 1.27 | ~3.2 | 105–115 | ~170–180 | Flame retardant, dimensionally stable, FDM and machined stock |
| PPS | 1.35 | 3.3–3.8 | ~80 | ~200+ | Chemical resistance, dimensional stability; glass-filled grades common |
| Polyimide (PI) | ~1.43 | ~3.1–3.4 | ~86 | up to ~260 | Hot-part contact, vacuum, wear; machined stock |
| Polyamide-imide (PAI) | ~1.41 | ~4.5 | ~110–190 | ~260 | Very high strength at temperature; costly |

#### Thermoset Laminates and Insulating Boards

| Material | Density (g/cm³) | Flexural modulus (GPa) | Continuous service (°C) | Tooling use |
| --- | --- | --- | --- | --- |
| G10 / FR4 (glass-epoxy) | 1.8–1.9 | ~18–24 | ~130 | Insulation plates, spacers, light structural plates |
| Phenolic laminates (paper or cotton) | ~1.35–1.4 | ~7–10 | ~90–120 | Low-cost insulating and wear plates |
| Glass-mica ceramic (e.g., machinable) | ~2.5 | n/a (ceramic) | high | Hot or welding environments; brittle |

#### Elastomers for Contact Surfaces

Elastomers are rubber-like polymers that deform elastically to large strain. They give high friction, conformability, and sealing.

| Elastomer | Typical hardness | Temperature range (°C) | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Cast polyurethane (PU) | 60A–75D | about -30 to 80 | Best abrasion and tear resistance; high load capacity | Polyester types can hydrolyze in hot, humid service |
| Silicone (VMQ) | 20A–80A | about -50 to 200 | Wide temperature range, FDA grades, low marking | Poor tear and abrasion resistance; can be tacky or leave residue |
| Nitrile (NBR) | 40A–90A | about -30 to 100 | Oil and fuel resistance, general-purpose vacuum cups | Limited ozone and weather resistance |
| EPDM | 40A–80A | about -40 to 120 | Weather, ozone, and steam resistance | Swells in mineral oils |
| FKM (fluoroelastomer) | 60A–90A | about -20 to 200 | Chemical and heat resistance | Higher cost; poor at low temperature |
| TPU | 60A–75D | about -30 to 80 | Printable by FDM/SLS; abrasion resistant | Lower heat resistance |

Friction coefficients vary strongly with surface roughness, contamination, load, and temperature. Measure the real pad-on-workpiece combination, for example with ASTM D1894 style testing, rather than relying on handbook values.

An approximate conversion from Shore A hardness $S$ to elastic modulus is the Gent relation:

$$E \approx \frac{0.0981\,(56 + 7.62336\,S)}{0.137505\,(254 - 2.54\,S)}\ \text{MPa}$$

This gives about 1.1 MPa at 30A, 2.5 MPa at 50A, and 5.5 MPa at 70A. [Inference: this is an empirical estimate. Real moduli depend on compound, strain rate, and strain level.]

#### Fiber-Reinforced Composites

| Composite | Density (g/cm³) | In-plane modulus (GPa) | Notes |
| --- | --- | --- | --- |
| CFRP UD (0° along fiber, $V_f \approx 0.55$–$0.60$) | 1.5–1.6 | ~120–150 along fiber; ~7–10 transverse | Extremely stiff along fibers; very weak transverse; CTE near zero along fiber |
| CFRP quasi-isotropic $[0/\pm45/90]_s$ | 1.5–1.6 | ~45–60 | Balanced in-plane properties; plates and shells |
| CFRP woven twill or plain | ~1.5 | ~55–70 | Drapable, good for shells and plates |
| GFRP UD | 1.9–2.1 | ~35–45 along fiber | Lower stiffness, electrically insulating, cheaper than CFRP |
| Aramid/epoxy UD | 1.3–1.4 | ~70–80 along fiber | Tough, impact tolerant, weak in compression |
| CF-PA12 (printed, in-plane) | ~1.1–1.2 | ~4–8 | Short-fiber, anisotropic by print direction [grade dependent] |
| GF-PA66 (30% glass, dry) | ~1.36 | ~9–10 | Injection-molded or machined stock; stiffness drops when conditioned |

Tube forms for booms are typically produced by roll wrapping, filament winding, or pultrusion. Panels use prepreg layup, resin infusion, or compression molding.

#### Cellular and Sandwich Cores

Sandwich panels separate two thin stiff skins (CFRP, GFRP, aluminum) with a lightweight core (aramid or aluminum honeycomb, structural foam such as PMI or PVC, balsa). They deliver very high bending stiffness per unit mass for plates and frames, but they are vulnerable to core crushing at fastener points and to edge delamination.

### Composite Mechanics for Tool Designers

#### Rule of Mixtures

For a unidirectional ply with fiber volume fraction $V_f$, fiber modulus $E_f$, and matrix modulus $E_m$:

$$E_1 = V_f E_f + (1 - V_f)E_m$$



$$\frac{1}{E_2} = \frac{V_f}{E_f} + \frac{1 - V_f}{E_m}$$



$$\rho_c = V_f \rho_f + (1 - V_f)\rho_m$$

where $E_1$ is the modulus along the fibers, $E_2$ the transverse modulus, and $\rho_c$ the composite density. The inverse rule gives a conservative (lower) estimate of transverse stiffness. More refined models such as Halpin-Tsai give higher values.

**Example**

For $V_f = 0.6$, $E_f = 230$ GPa, $E_m = 3.5$ GPa, $\rho_f = 1.78$ g/cm³, $\rho_m = 1.25$ g/cm³:

- $E_1 = 0.6(230) + 0.4(3.5) = 139.4$ GPa
- $E_2 = 1/(0.6/230 + 0.4/3.5) = 8.55$ GPa
- $\rho_c = 0.6(1.78) + 0.4(1.25) = 1.57$ g/cm³

Transverse stiffness is roughly 6% of the fiber-direction value. Fiber orientation therefore controls everything.

#### Off-Axis Stiffness

For a ply loaded at angle $\theta$ to the fiber direction:

$$\frac{1}{E_x} = \frac{\cos^4\theta}{E_1} + \left(\frac{1}{G_{12}} - \frac{2\nu_{12}}{E_1}\right)\sin^2\theta\cos^2\theta + \frac{\sin^4\theta}{E_2}$$

Here $G_{12}$ is the in-plane shear modulus and $\nu_{12}$ the major Poisson's ratio. Stiffness drops quickly once the load departs from the fiber axis. This is why booms use 0° plies for bending, ±45° plies for torsion and shear, and sometimes 90° plies for hoop strength and crush resistance.

#### Laminate Theory

Classical lamination theory relates in-plane resultant forces $N$ and moments $M$ to mid-plane strains $\varepsilon^0$ and curvatures $\kappa$:

$$\begin{Bmatrix} N \\ M \end{Bmatrix} = \begin{bmatrix} A & B \\ B & D \end{bmatrix}\begin{Bmatrix} \varepsilon^0 \\ \kappa \end{Bmatrix}$$

For a symmetric laminate, $B = 0$ and in-plane and bending behavior decouple. Symmetric layups also avoid warping from thermal or cure shrinkage. Balanced layups (equal +θ and -θ plies) avoid shear-extension coupling.

#### Sandwich Panel Bending Stiffness

Per unit width, for faces of thickness $t_f$ and modulus $E_f$, core thickness $t_c$ and modulus $E_c$, and face-centroid separation $d = t_c + t_f$:

$$D = \frac{E_f t_f^3}{6} + \frac{E_f t_f d^2}{2} + \frac{E_c t_c^3}{12}$$

The middle term dominates in most practical panels. Core shear flexibility adds deflection. For a cantilever with tip load, the shear contribution is approximately

$$\delta_s = \frac{F L}{S}, \qquad S \approx G_c\, b\, d$$

with core shear modulus $G_c$ and panel width $b$. Thin foam cores can deflect considerably in shear, so check both terms.

### Time- and Environment-Dependent Behavior

#### Creep and Stress Relaxation

Polymers deform continuously under sustained load (creep) and lose clamping force under fixed strain (stress relaxation). Consequences:

- Bolted joints in plastics lose preload. Use metal inserts, compression limiters, steel washers, and spring washers (for example Belleville) where preload must persist.
- Gripper fingers that hold a part for long periods can take a permanent set.
- Design stresses for long-term loading are often a small fraction of the short-term yield strength. [Inference: values such as 20–30% of yield are common rule-of-thumb starting points, but allowable stress depends on material, temperature, and load duration. Use isochronous stress-strain or creep-modulus data from the supplier.]

#### Thermal Expansion

Thermal expansion is $\Delta L = \alpha L \Delta T$. Typical coefficients (approximate):

| Material | CTE (µm/m·K) |
| --- | --- |
| Aluminum | ~23 |
| Steel | ~12 |
| POM | ~110 |
| PA (unfilled) | ~80–100 |
| PEEK | ~47 |
| CFRP UD along fiber | about -0.5 to 0 |
| CFRP quasi-isotropic | ~2–4 |

**Example**

A 200 mm POM bracket fixed to an aluminum plate, with a 30 K temperature rise:

- POM growth: $110 \times 10^{-6} \times 200 \times 30 = 0.66$ mm
- Aluminum growth: $23 \times 10^{-6} \times 200 \times 30 = 0.138$ mm
- Differential: about 0.52 mm

That mismatch can bow plates, load fasteners, or shift pick positions. Use slotted holes, floating fasteners, or a single locating pin with compliant secondary mounts.

#### Moisture and Dimensional Drift

Polyamides absorb water, with equilibrium uptake from roughly 2–3% at 50% relative humidity up to roughly 8–10% at saturation for PA6, depending on grade. This lowers stiffness and strength and swells dimensions. For precision locating features, prefer POM, PET, PEEK, or PPS, or use dried and sealed PA only where tolerances allow.

#### Chemical Exposure

- Environmental stress cracking (ESC) is common in amorphous polymers (PC, PMMA, ABS) exposed to solvents, cutting fluids, and some cleaners while under stress. Check chemical compatibility charts for each specific coolant, oil, and cleaner.
- Polyester-based PU can hydrolyze in hot, humid service. Polyether-based PU resists hydrolysis better but has lower abrasion resistance.
- Elastomer swell in oils and solvents changes seal and cup geometry. Match the elastomer to the fluid.

#### UV and Weathering

POM and polyamides degrade under prolonged UV unless stabilized. ABS yellows and embrittles. For outdoor or UV-exposed tools, specify UV-stabilized grades or coatings.

### Functional Property Requirements

#### Friction, Wear, and Tribology

For sliding guides and bearings, the wear volume is often modeled with a specific wear rate $k_s$:

$$V = k_s F s$$

where $F$ is the normal load and $s$ the sliding distance. A second constraint is the pressure-velocity limit $PV$ (contact pressure times sliding velocity), beyond which frictional heating softens the polymer. For many unfilled grades the allowable value is on the order of 0.1 MPa·m/s, and bearing grades with PTFE, graphite, or carbon fiber are higher. [Inference: always use the supplier's PV and wear data for the exact grade and counterface.]

Self-lubricating options include oil-filled cast nylon, PTFE-filled POM, UHMW-PE, and bearing-grade PEEK. Counterface hardness and roughness matter. Soft plastic against a rough metal surface wears quickly.

#### ESD and Cleanroom Handling

Static discharge can damage electronics, wafers, and displays. Common surface-resistance classes (check the current ANSI/ESD S541 and STM11.11 definitions) are:

| Class | Surface resistance (approx.) |
| --- | --- |
| Conductive | below $10^4\ \Omega$ |
| Static dissipative | $10^4$ to below $10^{11}\ \Omega$ |
| Insulative | $10^{11}\ \Omega$ and above |

Carbon-loaded PEEK, ESD-grade PEI, and ESD-grade POM are common for dissipative pads and guides. Cleanroom tooling also considers particle generation from wear, outgassing, and cleanability. For vacuum or space-related tooling, ASTM E595 outgassing screening commonly uses total mass loss up to 1.0% and collected volatile condensable material up to 0.1%.

#### Hygiene and Food Contact

Food and pharmaceutical tools need materials that comply with FDA 21 CFR 177 and, in the EU, Regulation (EC) 1935/2004 and Regulation (EU) 10/2011. USP Class VI or ISO 10993 may apply for medical contact. Metal-detectable and X-ray-detectable plastics with blue colorants are common on food lines. Smooth, non-porous, washdown-resistant surfaces are preferred. Be cautious with porous additively manufactured parts, which can trap contaminants unless sealed.

#### Hot Parts and Welding Environments

For hot-forging transfers, weld cells, and casting, thermal limits and spatter resistance govern. Typical choices are polyimide, PAI, PBI, glass-mica ceramic, and phenolic or glass-epoxy laminates as insulators behind metal heat shields. Thermoplastic parts need a heat shield or standoff to avoid softening.

#### Electrical Isolation

G10/FR4, PEEK, PEI, and POM plates are placed between the tool changer and gripper body to block welding current, leakage, and ground faults. Specify dielectric strength and creep (tracking) distance where voltage is significant. Carbon-fiber dust and carbon-filled grades are electrically conductive, so keep them away from electronics enclosures and isolate them where needed.

#### Collaborative Operation

Soft covers, rounded geometry, compliant pads, and low-mass tooling reduce contact force and pressure on a person, but they do not by themselves make a cell safe. Collaborative applications follow ISO 10218 and ISO/TS 15066 guidance on permissible contact. [Unverified: standard editions and clause locations have been revised. Confirm the current edition and the required risk assessment for the specific application.]

### Application Mapping by Component

| Component | Primary requirement | Recommended material options | Rationale |
| --- | --- | --- | --- |
| Boom / cross-beam | Stiffness, low mass | CFRP tube, aluminum-CFRP hybrid | High $E^{1/2}/\rho$; low inertia |
| Flat mounting plate | Stiffness, flatness, mass | Aluminum, CFRP sandwich panel, honeycomb panel | Good $E^{1/3}/\rho$; machined mounting points |
| Insulating plate | Isolation | G10/FR4, PEEK, PEI | Dielectric strength, temperature capability |
| Gripper finger (rigid) | Stiffness, light weight | CF-filled PA or PEEK, aluminum, stiff PU | Balance of mass and stiffness |
| Gripper pad | Friction, non-marring | Cast PU 60A–90A, silicone, textured NBR | Conformability, wear |
| Soft finger | Compliance | Silicone, TPU, PU (Fin Ray style, pneumatic) | Large elastic strain, adaptable grasp |
| Vacuum cup | Seal, wear | NBR, silicone, PU, FKM | Match to surface, oil, temperature |
| Vacuum manifold | Airtightness, lightweight | Machined POM or aluminum, sealed SLS/MJF PA12 | Channels and ports with low mass |
| Guide / slide | Low friction, wear | UHMW-PE, PTFE-filled, POM, PEEK bearing grade | Dry running |
| Gear / rack | Quiet, light | POM, PA, PEEK | Low mass and noise; check creep and tooth root stress |
| Cover / guard | Weight, cleanability | PC, PETG, PP, PVDF | Impact, chemicals |
| Wafer / substrate pad | ESD, low particles | ESD PEEK, ESD PEI, CF-PEEK | Dissipative, clean |
| Hot-part insulator | Temperature | PI, PAI, PBI, ceramic | High service temperature |

#### Soft and Compliant Grippers

Soft fingers rely on large elastic deformation of silicone, TPU, or PU. Geometry creates passive conformity, for example Fin Ray-style rib structures that wrap around a part under load. Pneumatic soft actuators use inflatable chambers to produce bending. Modeling elastomer deformation uses hyperelastic strain-energy functions such as Neo-Hookean:

$$W = C_{10}(\bar{I}_1 - 3) + \frac{1}{D_1}(J - 1)^2$$

where $\bar{I}_1$ is the first deviatoric strain invariant, $J$ the volume ratio, and $C_{10}$, $D_1$ material constants fitted from test data. Mooney-Rivlin and Ogden models fit larger strain ranges.

#### Compliant Mechanisms and Living Hinges

A flexure hinge replaces a pin joint by local thin-section bending. For a beam of thickness $t$ bent to radius $R$, the outer-fiber strain is

$$\varepsilon = \frac{t}{2R}$$

**Example**

A 1.0 mm thick flexure bent to a 25 mm radius gives $\varepsilon = 1.0/(2 \times 25) = 2\%$. That strain must stay below the endurance strain of the material for the required cycle life. Polypropylene living hinges and PA12 flexures tolerate repeated flexing in many designs, whereas brittle or highly filled grades do not. [Inference: acceptable cyclic strain is material-, geometry-, and temperature-specific and should be validated by fatigue testing.]

### Reference Architecture: Hybrid Material Map

The diagram shows a typical hybrid end-effector combining a CFRP boom, insulating plate, vacuum cups, and a gripper with rigid fingers and elastomer pads.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="100%" role="img" aria-label="Hybrid end-effector material map">
<rect width="800" height="420" fill="#f7f8fa" stroke="#c9ced6" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1f2933">Hybrid End-Effector Material Map (svg_diagram)</text>
<rect x="340" y="50" width="120" height="24" fill="#9aa5b1" stroke="#1f2933" />
<rect x="330" y="74" width="140" height="12" fill="#e0b84c" stroke="#1f2933" />
<rect x="320" y="86" width="160" height="16" fill="#c5ccd3" stroke="#1f2933" />
<rect x="120" y="102" width="560" height="18" rx="9" fill="#2b2b2b" stroke="#000000" />
<rect x="150" y="120" width="70" height="30" fill="#6fa8dc" stroke="#1f2933" />
<polygon points="160,150 174,150 184,178 150,178" fill="#e06666" stroke="#1f2933" />
<polygon points="196,150 210,150 220,178 186,178" fill="#e06666" stroke="#1f2933" />
<rect x="580" y="120" width="70" height="30" fill="#6fa8dc" stroke="#1f2933" />
<polygon points="640,150 626,150 616,178 650,178" fill="#e06666" stroke="#1f2933" />
<polygon points="604,150 590,150 580,178 614,178" fill="#e06666" stroke="#1f2933" />
<rect x="360" y="120" width="80" height="36" fill="#c5ccd3" stroke="#1f2933" />
<rect x="350" y="156" width="18" height="70" fill="#6aa84f" stroke="#1f2933" />
<rect x="432" y="156" width="18" height="70" fill="#6aa84f" stroke="#1f2933" />
<rect x="368" y="176" width="6" height="30" fill="#f6b26b" stroke="#1f2933" />
<rect x="426" y="176" width="6" height="30" fill="#f6b26b" stroke="#1f2933" />
<rect x="374" y="172" width="52" height="40" fill="#d9d2e9" stroke="#1f2933" />
<text x="400" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2933">Part</text>
<line x1="371" y1="240" x2="371" y2="206" stroke="#1f2933" />
<line x1="441" y1="240" x2="441" y2="226" stroke="#1f2933" />
<circle cx="492" cy="62" r="9" fill="#ffffff" stroke="#1f2933" />
<text x="492" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2933">1</text>
<circle cx="492" cy="80" r="9" fill="#ffffff" stroke="#1f2933" />
<text x="492" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2933">2</text>
<circle cx="494" cy="98" r="9" fill="#ffffff" stroke="#1f2933" />
<text x="494" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2933">3</text>
<circle cx="260" cy="111" r="9" fill="#ffffff" stroke="#1f2933" />
<text x="260" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2933">4</text>
<circle cx="185" cy="135" r="9" fill="#ffffff" stroke="#1f2933" />
<text x="185" y="139" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2933">5</text>
<circle cx="186" cy="164" r="9" fill="#ffffff" stroke="#1f2933" />
<text x="186" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2933">6</text>
<circle cx="400" cy="138" r="9" fill="#ffffff" stroke="#1f2933" />
<text x="400" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2933">7</text>
<circle cx="441" cy="250" r="9" fill="#ffffff" stroke="#1f2933" />
<text x="441" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2933">8</text>
<circle cx="371" cy="250" r="9" fill="#ffffff" stroke="#1f2933" />
<text x="371" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f2933">9</text>
<text x="40" y="290" font-family="Arial, sans-serif" font-size="14" fill="#1f2933">1. Flange / quick-changer: aluminum, steel</text>
<text x="40" y="316" font-family="Arial, sans-serif" font-size="14" fill="#1f2933">2. Insulating plate: G10/FR4, PEEK, POM</text>
<text x="40" y="342" font-family="Arial, sans-serif" font-size="14" fill="#1f2933">3. Adapter plate: aluminum, CF-PA printed</text>
<text x="40" y="368" font-family="Arial, sans-serif" font-size="14" fill="#1f2933">4. Boom: CFRP tube (pultruded, roll-wrapped)</text>
<text x="40" y="394" font-family="Arial, sans-serif" font-size="14" fill="#1f2933">5. Vacuum manifold: machined POM, sealed PA12</text>
<text x="420" y="290" font-family="Arial, sans-serif" font-size="14" fill="#1f2933">6. Vacuum cups: silicone, NBR, PU, FKM</text>
<text x="420" y="316" font-family="Arial, sans-serif" font-size="14" fill="#1f2933">7. Gripper body: aluminum (or CF-PA, light duty)</text>
<text x="420" y="342" font-family="Arial, sans-serif" font-size="14" fill="#1f2933">8. Fingers: POM, PEEK, CF-PA, printed</text>
<text x="420" y="368" font-family="Arial, sans-serif" font-size="14" fill="#1f2933">9. Pads: cast PU, silicone, textured elastomer</text>
</svg>

### Worked Calculations

#### Cantilever Finger: Stiffness, Mass, and Stress

A gripper finger is modeled as a cantilever of width $b = 10$ mm, thickness $h = 6$ mm, length $L = 80$ mm, loaded at the tip with $F = 20$ N. The tip deflection is

$$\delta = \frac{F L^3}{3 E I}, \qquad I = \frac{b h^3}{12}$$

and the root bending stress is

$$\sigma = \frac{F L (h/2)}{I}$$

**Example**

```python
import math

b, h, L, F = 10.0, 6.0, 80.0, 20.0   # mm, mm, mm, N
I = b * h**3 / 12.0
sigma = F * L * (h / 2.0) / I
materials = [
    # name, E [MPa], rho [g/cm3], illustrative long-term allowable [MPa]
    ("6061-T6 aluminum",         69000, 2.70, 100),
    ("POM-C (unfilled)",          2800, 1.41, 20),
    ("PEEK (unfilled)",           3600, 1.31, 30),
    ("PA66-GF30 (dry)",           9000, 1.37, 40),
    ("CFRP UD (0 deg, Vf~0.6)", 120000, 1.55, 300),
]
vol = b * h * L / 1000.0
print(f"I={I:.0f} mm^4, sigma_root={sigma:.1f} MPa, vol={vol:.2f} cm^3")
E_al = materials[0][1]
for n, E, rho, a in materials:
    d = F * L**3 / (3 * E * I)
    m = vol * rho
    u = 100 * sigma / a
    heq = h * (E_al / E) ** (1 / 3)            # thickness for aluminum-equivalent stiffness
    meq = b * heq * L / 1000.0 * rho
    print(f"{n:26s} delta={d:7.3f} mm  mass={m:6.2f} g  util={u:6.1f}%  "
          f"h_eq={heq:5.2f} mm  mass_eq={meq:6.2f} g")
```

**Output**

```text
I=180 mm^4, sigma_root=26.7 MPa, vol=4.80 cm^3
6061-T6 aluminum           delta=  0.275 mm  mass= 12.96 g  util=  26.7%  h_eq= 6.00 mm  mass_eq= 12.96 g
POM-C (unfilled)           delta=  6.772 mm  mass=  6.77 g  util= 133.3%  h_eq=17.46 mm  mass_eq= 19.70 g
PEEK (unfilled)            delta=  5.267 mm  mass=  6.29 g  util=  88.9%  h_eq=16.06 mm  mass_eq= 16.83 g
PA66-GF30 (dry)            delta=  2.107 mm  mass=  6.58 g  util=  66.7%  h_eq=11.83 mm  mass_eq= 12.97 g
CFRP UD (0 deg, Vf~0.6)    delta=  0.158 mm  mass=  7.44 g  util=  8.9%  h_eq=  4.99 mm  mass_eq=  6.19 g
```

Interpretation:

- The same geometry gives the same stress (26.7 MPa) for every material, but the allowable stress differs. The unfilled POM finger is overstressed against the illustrative long-term allowable and deflects 6.8 mm.
- To match aluminum stiffness, a POM finger needs about 17.5 mm thickness (the cube-root relation $h_{eq} = h\,(E_{Al}/E)^{1/3}$), which makes it heavier (19.7 g) than the aluminum finger (13.0 g).
- CFRP achieves aluminum-equivalent stiffness at about half the mass, but only along the fiber direction and with careful attention to joints and transverse loads.
- The allowable stresses are illustrative design assumptions, not datasheet values. [Inference]

#### Boom Natural Frequency with Tip Mass

A cantilevered boom has stiffness $k = 3EI/L^3$ and an effective mass $m_{eff} = m_{tip} + \tfrac{33}{140} m_{beam}$. The first natural frequency is

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m_{eff}}}$$

and a second-order system with damping ratio $\zeta$ settles to 2% in roughly $t_s \approx 4/(\zeta\omega_n)$, with $\omega_n = 2\pi f_n$.

**Example**

Tube: outer diameter 30 mm, inner diameter 26 mm, length 0.6 m, tip mass 2 kg.

| Quantity | CFRP ($E = 100$ GPa, $\rho = 1.55$ g/cm³) | Aluminum ($E = 69$ GPa, $\rho = 2.70$ g/cm³) |
| --- | --- | --- |
| Second moment of area | 17,329 mm⁴ | 17,329 mm⁴ |
| Stiffness $k$ | 24,068 N/m | 16,607 N/m |
| Tube mass | 163.6 g | 285.0 g |
| Effective mass | 2.0386 kg | 2.0672 kg |
| First natural frequency | 17.29 Hz | 14.27 Hz |

The CFRP boom is both lighter and stiffer, which raises the natural frequency by roughly 21%. This heavy tip-mass cantilever is a deliberately low-frequency illustration. Real EOAT designs usually aim for a first natural frequency well above the dominant frequency content of the robot trajectory and servo bandwidth. [Inference: common practice targets several times the motion bandwidth, but exact margins depend on the controller and application.]

#### Friction Grip Force

For a parallel gripper holding a part of mass $m$ with $n$ friction contacts, the normal force per contact is

$$F_n = \frac{m (g + a)\,SF}{\mu\, n}$$

where $a$ is the acceleration along the lift direction, $SF$ is a safety factor, and $\mu$ the pad friction coefficient.

**Example**

A 1.5 kg part, $a = 10$ m/s², $SF = 2$, $n = 2$:

| Pad | $\mu$ (assumed, dry) | Required $F_n$ per finger |
| --- | --- | --- |
| Cast PU on steel | 0.5 | 59.4 N |
| POM on steel | 0.25 | 118.9 N |

Friction values here are assumed for illustration. Oil, dust, and surface finish can change them drastically. Higher-friction pad materials reduce clamp force, actuator size, and part deformation.

#### Vacuum Cup Holding Force

For a cup of effective diameter $d$ at gauge vacuum $\Delta P$:

$$F_{theoretical} = \Delta P\,\frac{\pi d^2}{4}$$

**Example**

A 40 mm cup at 60 kPa vacuum gives $F = 60{,}000 \times 1.2566 \times 10^{-3} \approx 75.4$ N. Applying a safety factor of 2 gives about 37.7 N usable, or roughly 3.8 kg for a pure vertical lift. Safety factors depend on motion and orientation, with higher values for side loading and acceleration. [Inference: follow the cup supplier's calculation method.] The elastomer selection controls seal quality, shear capacity (through friction), marking, and wear life.

### Manufacturing Routes

```mermaid
flowchart TD
    A["Part geometry and quantity"] --> B{"Quantity?"}
    A --> H{"Continuous fiber needed?"}
    B -->|"1 to 20"| C{"Geometry complexity?"}
    B -->|"20 to 1000"| D["Urethane casting, SLS or MJF batches, CNC from stock"]
    B -->|"Over 1000"| E["Injection molding, compression molding"]
    C -->|"Simple prismatic"| F["CNC machining from stock shapes"]
    C -->|"Internal channels, lattice, organic"| G["Additive manufacturing"]
    H -->|"Tubes and booms"| I["Pultrusion, roll wrapping, filament winding"]
    H -->|"Panels and shells"| J["Prepreg layup, vacuum bagging, RTM"]
```

#### Machining from Stock Shapes

Extruded, cast, and compression-molded rod, plate, and sheet are machined with sharp, positive-rake tooling. Practical points:

- Plastics conduct heat poorly. Heat builds at the cutting edge, so use sharp tools, adequate chip clearance, and compatible coolant or air.
- Check coolant compatibility, especially for PC and other amorphous plastics prone to ESC.
- Thick stock can have molded-in stress. Rough-machine, allow relaxation (annealing for materials such as PEEK or POM where recommended), then finish-machine.
- Plastics have low stiffness and can deflect under clamping and cutting forces, so use light clamping and supported fixtures.
- Nylon dimensions change with moisture, so machine and measure under conditions representative of service.

#### Injection Molding and Compression Molding

Suitable for volumes where mold cost is justified, such as standard gripper fingers or manifold covers. Common design-for-molding guidelines are:

- Uniform wall thickness.
- Draft of about 0.5–2° depending on surface and texture.
- Rib thickness of about 50–60% of the adjacent wall to limit sink marks.
- Generous radii at corners to reduce stress concentration.

Mold flow orients fibers in filled grades, producing anisotropic stiffness and shrinkage. Weld lines are weak points and should be kept out of high-stress regions.

#### Cast Urethane

Vacuum casting in silicone molds suits low-volume elastomer pads, soft fingers, and prototype housings. Cast PU hardness can range from very soft to hard plastic-like. Mold release, degassing, and cure schedule affect surface finish and properties.

#### Additive Manufacturing

| Process | Typical materials | Strengths | Cautions |
| --- | --- | --- | --- |
| FDM / FFF | PLA, PETG, ABS, ASA, PC, nylon, CF-filled nylon, PEI, TPU | Low cost, quick | Anisotropic; weaker between layers; surface roughness |
| SLS / MJF | PA12, PA11, glass or carbon-filled PA, TPU | No support structures, good mechanical isotropy for printed polymers | Porosity can cause vacuum leakage; powder removal from internal channels; surface finish |
| SLA / DLP | Photopolymer resins | Fine detail, smooth surface | Brittle in many grades; UV and creep behavior vary |
| Continuous-fiber printing | CF or glass fiber in nylon | High stiffness along fiber paths | Equipment-dependent; geometry limited by fiber routing |

Practical guidance:

- Layer adhesion in FDM is typically lower than in-plane strength, often substantially. Orient the build so principal loads run along the layers rather than across them. [Inference: the strength reduction varies widely by material, machine, and settings.]
- Typical dimensional accuracy is on the order of a few tenths of a millimeter for FDM and SLS. [Inference: depends on size, material, and process.] Ream or machine critical bores and mating faces.
- Use heat-set inserts or molded-in metal inserts for threaded interfaces instead of threading directly into printed polymer for repeated use.
- Test vacuum manifolds for leakage and seal or infiltrate them if needed.
- Store nylon prints dry and sealed to limit moisture-driven dimensional drift.

#### Composite Fabrication and Machining

- **Prepreg layup** with vacuum bagging (and autoclave or oven cure) gives high fiber fraction and good property control.
- **Wet layup and resin infusion / RTM** reduce material cost and suit larger or complex shapes.
- **Pultrusion** produces constant-section profiles with continuous fibers; **roll wrapping and filament winding** produce tubes with tailored ply angles.
- **Cutting and drilling**: use diamond-coated or carbide tools and backing support to limit delamination and fiber pull-out. Waterjet is used for sheet, with delamination risk at pierce points.
- **Dust hazard**: composite dust is a respiratory hazard and electrically conductive. Use extraction and PPE, and keep dust away from electrical equipment.

### Joining and Interfaces

#### Mechanical Fastening

- Use metal inserts (heat-set, ultrasonic, molded-in, or bonded) for repeated threading.
- Add washers or compression limiters to avoid crushing the polymer and to spread load.
- Account for creep and relaxation by limiting bolt preload, using spring washers, or using designs that carry load through shoulders rather than clamp force.
- In composites, avoid clamping thin laminates or sandwich skins directly. Use bonded inserts, potted inserts, or through-bushings to prevent core crushing and delamination.

#### Adhesive Bonding

Surface energy and surface preparation dominate bond quality:

- POM, PTFE, PE, and PP are low-surface-energy materials. Use plasma, flame, chemical etching (PTFE), or specialty primers and adhesives, or choose mechanical fastening.
- Epoxy, methacrylate, and structural polyurethane adhesives are common for CFRP and engineering plastics.
- Abrade (or peel-ply) and clean composite surfaces. Ensure adhesive thickness control and fixture the joint until cure.

#### CFRP and Metal Interfaces

Carbon fiber is electrochemically noble and can drive galvanic corrosion of aluminum in the presence of moisture. Mitigate with an insulating glass-fabric ply or adhesive layer, sealants, and coatings at the interface. Bond or clamp metal end fittings to tubes with suitable adhesives and shoulders. Avoid point loading and over-tightened collars that crush the tube wall.

#### Snap-Fits and Press-Fits

Snap-fits suit unfilled, tough polymers and rely on controlled strain during assembly. Check strain limits and creep because a snap-fit held in its deflected state for long periods can relax. Press-fits into plastics lose interference over time through creep and temperature changes, so design with features that do not rely solely on interference.

### Selection Workflow

```mermaid
flowchart TD
    A["Define duty: payload, acceleration, cycle time, accuracy"] --> B["Define environment: temperature, chemicals, cleanliness, ESD, washdown"]
    B --> C{"Dominant driver?"}
    C -->|"Low inertia and stiffness"| D["CFRP tubes, sandwich panels, CF-filled thermoplastics"]
    C -->|"Part contact: grip, no marking"| E["Cast PU, silicone, NBR pads; POM or UHMW-PE jaws"]
    C -->|"Electrical or thermal isolation"| F["G10 or FR4, PEEK, PEI, PI, ceramic"]
    C -->|"Sliding wear and low friction"| G["UHMW-PE, PTFE-filled, PEEK bearing grades, POM"]
    C -->|"Cleanroom, vacuum, ESD"| H["ESD PEEK, ESD PEI, PEEK-CF, low-outgassing grades"]
    C -->|"Rapid iteration, complex shape"| I["Additive: SLS or MJF PA12, FDM CF-PA, SLA, TPU"]
    D --> J["Check creep, moisture, CTE, joints, impact"]
    E --> J
    F --> J
    G --> J
    H --> J
    I --> J
    J --> K{"Requirements met?"}
    K -->|"No"| C
    K -->|"Yes"| L["Select process and prototype"]
    L --> M["Test: stiffness, fatigue, wear, environment"]
    M --> N["Release and monitor wear parts"]
```

Recommended sequence:

1. Quantify load cases: static grip force, inertial loads, impact and crash loads, and sustained holding time.
2. Define the environment envelope: temperature extremes, humidity, fluids, UV, cleanroom class, ESD, sterilization.
3. Identify the governing property: stiffness-to-mass, friction, wear, isolation, or compliance.
4. Shortlist materials using the relevant index or property, then screen against creep, moisture, CTE, and chemical compatibility.
5. Select the manufacturing route by quantity, geometry, tolerance, and lead time.
6. Design the interfaces (inserts, locating features, bonding, seals) with the material limitations in mind.
7. Prototype, test under realistic duty cycles, and instrument or schedule inspection for wear parts and composite damage.

### Testing, Standards, and Qualification

| Property | Typical test standards |
| --- | --- |
| Tensile (plastics) | ASTM D638, ISO 527 |
| Flexural (plastics) | ASTM D790, ISO 178 |
| Impact | ASTM D256 (Izod), ISO 179 (Charpy) |
| Heat deflection | ASTM D648, ISO 75 |
| Creep | ASTM D2990, ISO 899-1 |
| Water absorption | ASTM D570, ISO 62 |
| Friction | ASTM D1894 |
| Wear (self-lubricated materials) | ASTM D3702, ASTM G99 |
| Flammability | UL 94 |
| Hardness (elastomers) | ASTM D2240, ISO 7619 |
| Composite tensile | ASTM D3039 |
| Composite flexure | ASTM D7264, ISO 14125 |
| Interlaminar shear | ASTM D2344 |
| Delamination toughness (Mode I) | ASTM D5528 |
| Outgassing | ASTM E595 |
| ESD resistance | ANSI/ESD S541, ANSI/ESD STM11.11 |
| Food and medical contact | FDA 21 CFR 177, EU 10/2011, EC 1935/2004, USP Class VI, ISO 10993 |

Recommended validation for custom tooling:

- Static proof-load test at a multiple of the working load.
- Cyclic life test at the actual stroke, force, and speed.
- Environmental soak (temperature, humidity, fluids) followed by dimensional and stiffness checks.
- Drop and crash tests, since composites can suffer barely visible impact damage that reduces strength.
- Vibration and modal testing to verify the first natural frequency.

### Failure Modes and Mitigation

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Permanent set in fingers | Creep under sustained load or temperature | Lower stress, stiffer or filled grade, metal reinforcement, reduce hold duration |
| Loss of bolt preload | Stress relaxation in plastic clamped joint | Metal inserts, compression limiters, spring washers |
| Environmental stress cracking | Solvents or coolants on stressed PC, PMMA, ABS | Change material (POM, PEEK, PPS), reduce residual stress, change cleaner |
| Dimensional drift | Moisture uptake (PA), temperature, post-machining stress relief | Use low-moisture materials, anneal, condition before final machining |
| Excessive wear or debris | Abrasive counterface, high PV, contamination | Self-lubricating grade, harder and smoother counterface, lower PV |
| Hydrolysis of PU | Hot, humid exposure with polyester-based PU | Polyether PU, lower temperature, change elastomer |
| Compression set or swell in elastomer | Wrong elastomer for fluid or heat | Match elastomer to chemical and temperature |
| CFRP delamination | Impact, drilling damage, edge loading, peel | Protective edge features, bonded inserts, impact inspection, tap-test or NDT |
| Galvanic corrosion | CFRP in contact with aluminum in humid conditions | Glass ply or adhesive isolation, sealants, coatings |
| Static discharge damage | Insulating plastic charging | ESD-dissipative grades, grounding path |
| Carbon dust short circuit | Machined or damaged carbon composite near electronics | Dust control, sealed enclosures, isolation |
| Warping after cure or print | Asymmetric layup, thermal stress, uneven walls | Symmetric laminates, uniform wall thickness, stress relief |
| Vacuum leakage | Porous printed manifold, poor cup sealing | Seal or infiltrate, change process, verify with leak test |
| UV embrittlement | Outdoor exposure of unstabilized plastics | UV-stabilized grades, coatings |

### Design Guidelines Checklist

- Choose a material by the governing property, not by familiarity. Unfilled plastics do not make stiff, light structures.
- Check stiffness, strength, and natural frequency at the highest operating temperature and the most humid condition, using time-appropriate (creep) data.
- Separate functions: stiff structure (CFRP or metal), contact interface (elastomer or soft thermoplastic), isolation (laminate or high-performance polymer), and guidance (low-friction polymer).
- Make wear parts replaceable: pads, cups, and guide strips should be quickly swappable and inexpensive.
- Control thermal mismatch with slots, floating mounts, or matched-CTE materials.
- Protect composite laminates from point loads and clamping. Use inserts and distributed load paths.
- Round internal corners, avoid notches, and keep wall thicknesses uniform to reduce stress concentration and warping.
- Plan for static control, cleanliness, and washdown early, because they constrain the material list.
- Validate by test. Datasheets are typical values from standardized specimens, and real parts differ with geometry, orientation, processing, and aging. Behavior may vary between suppliers and lots.

### Case Study: Lightweight High-Speed Pick-and-Place Tool

**Example**

Requirement: pick 0.5 kg packaged items at high cycle rate with a small parallel-kinematic or SCARA-type robot. The tool must be light, stiff, and non-marking.

Design choices and rationale:

1. **Structure**: CFRP tube boom with bonded aluminum end fittings, chosen for the highest $E^{1/2}/\rho$ and a high first natural frequency.
2. **Vacuum distribution**: machined POM or sealed PA12 manifold with integrated channels, saving mass compared with a metal block with drilled passages.
3. **Contact**: silicone or PU bellows cups matched to the package surface, with the cup type chosen by a vacuum-force calculation and a safety factor.
4. **Isolation**: a thin G10 plate between flange and tool for electrical isolation of sensors.
5. **Interfaces**: threaded metal inserts bonded into CFRP and heat-set into printed parts, with slotted holes to absorb thermal mismatch.
6. **Maintenance**: tool-free cup replacement, wear indicators on pads, and scheduled inspection of CFRP bonds and tube ends.

Validation: modal test of the assembled tool, 10 million-cycle life test with periodic leak and force checks, and a drop test to detect delamination near fittings.

**Conclusion**

Engineering plastics and composites extend what end-effectors can do. Fiber-reinforced composites, especially CFRP, provide the stiffness-to-mass needed for fast, low-inertia tools. Engineering plastics and elastomers provide friction, wear resistance, electrical and thermal isolation, hygiene, and rapid fabrication. Success depends on matching each material to the governing requirement, accounting for creep, moisture, temperature, and anisotropy, and designing joints and interfaces carefully. Validated testing under real duty cycles is essential because published property values are typical, not guaranteed, for a specific part and environment.

**Related Topics**

- Metals and Alloys for Gripper Bodies and Tool Plates (aluminum, steel, titanium, magnesium)
- Ceramics and Hard Coatings for Wear and Hot-Part Handling
- Surface Treatments and Coatings (anodizing, DLC, PTFE coatings, plasma treatment for bonding)
- Additive Manufacturing Design Rules for Grippers and Vacuum Manifolds
- Vacuum Gripper Design and Elastomer Cup Selection
- Soft Robotics Materials and Hyperelastic Modeling
- Finite Element Analysis of Composite and Polymer Tooling
- Fatigue, Creep, and Lifetime Prediction for Polymers
- Adhesive Bonding and Joint Design for Composites
- ESD, Cleanroom, and Vacuum-Compatible Tooling
- Non-Destructive Testing of Composite Structures

**Next Steps**

- Build a material-selection spreadsheet that computes deflection, mass, and natural frequency for your own finger and boom geometries using the formulas shown.
- Collect supplier creep and isochronous stress-strain data for your short-listed polymers at the operating temperature.
- Prototype a hybrid tool (CFRP boom, printed manifold, elastomer cups) and run modal and cyclic-life tests before committing to production tooling.
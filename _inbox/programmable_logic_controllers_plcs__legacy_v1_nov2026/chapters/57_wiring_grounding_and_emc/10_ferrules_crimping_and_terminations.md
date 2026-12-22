## Ferrules, Crimping, and Terminations


### Overview

A **termination** is the mechanical and electrical connection between a conductor and a terminal, connector, or device. In PLC panels, a single control cabinet may contain hundreds to thousands of terminations, so termination quality is one of the largest contributors to long-term reliability. Poor terminations cause intermittent faults, voltage drops, overheating, and EMC problems, and they are among the hardest defects to diagnose after commissioning.

A **wire-end ferrule** (also called a bootlace ferrule or cord-end terminal) is a small metal sleeve, usually tin-plated electrolytic copper, crimped onto the stripped end of a stranded conductor. It converts a collection of loose fine strands into a single solid-like, dimensionally defined termination that suits screw, spring-cage, and push-in terminals.

Ferrules address several problems with bare stranded conductors:

- **Strand splaying:** stray strands can escape the clamp and short to adjacent terminals or reduce contact area.
- **Cold flow:** copper strands deform under screw pressure, loosening the connection over time.
- **Repeatability:** the cross-section and insertion geometry are consistent across hundreds of terminations.
- **Insertion reliability:** a ferrule enters push-in and spring-cage terminals easily, without fraying.
- **Contact area:** the clamping force is distributed over a rigid, flat or defined surface instead of individual strands.

**Key Points**

- Termination quality depends on the *system* of conductor, ferrule, crimp tool, crimp profile, and terminal. Mixing unmatched components can produce unreliable joints.
- Specific stripping lengths, crimp dimensions, torque values, and compatibility are defined by the manufacturers of the ferrule, tool, and terminal, and by the applicable standards. Always verify against the datasheets.
- Terminal and conductor requirements vary by jurisdiction and edition of standards such as IEC 60947-7-1, IEC 60999-1, IEC 60228, UL 486A-486B, UL 486E, and DIN 46228.

### Conductor Fundamentals

#### Conductor Classes

IEC 60228 classifies conductors by construction, which determines their flexibility and suitability for different terminals.

| Class | Construction | Typical Use |
| --- | --- | --- |
| Class 1 | Solid | Fixed installation, building wiring |
| Class 2 | Stranded (rigid) | Fixed installation, larger cross-sections |
| Class 5 | Flexible stranded (fine strands) | Panel wiring, machines, moving cables |
| Class 6 | Extra-flexible (very fine strands) | Continuous flexing, robotics, drag chains |

Fine-stranded conductors (Class 5 and 6) are common in control panel wiring because they are easy to route. They are also the conductors that benefit most from ferrules.

#### Wire Size Systems

| Metric (mm²) | Approximate AWG | Typical Control Panel Use |
| --- | --- | --- |
| 0.14 | 26 | Low-level signals |
| 0.25 | 24 | Signals, sensors |
| 0.34 | 22 | Signals, fieldbus (where permitted) |
| 0.5 | 20 | I/O, control signals |
| 0.75 | 18 | 24 V DC control, small loads |
| 1.0 | 17 | Control power, small actuators |
| 1.5 | 16 | Control circuits, general wiring |
| 2.5 | 14 | Power circuits, higher currents |
| 4.0 | 12 | Power distribution |
| 6.0 | 10 | Power distribution |
| 10 | 8 | Power feeders |

AWG and metric sizes do not map exactly. The AWG column gives the nearest standard size, and an installation must use the size specified by the design and applicable code.

The conductor's resistance affects voltage drop, and the relationship is:

$$R = \rho\frac{\ell}{A}$$

where $\rho$ is the resistivity of copper (approximately $1.72\times10^{-8}\,\Omega\cdot\text{m}$ at 20 °C), $\ell$ is conductor length, and $A$ is the cross-sectional area.

### Wire-End Ferrule Types

#### Insulated (Collar) Ferrules

An insulated ferrule has a plastic collar that:

- Supports the wire insulation at the crimp, giving **strain relief** and reducing flex fatigue where the conductor leaves the crimp.
- Prevents inadvertent contact between exposed copper and adjacent terminals.
- Carries a **colour code** that identifies the cross-section.

#### Uninsulated Ferrules

An uninsulated ferrule is a bare metal sleeve. It is used where space is limited, where high temperatures prohibit plastic, or where the conductor is crimped with a hexagonal or trapezoidal profile and no collar is wanted. It is also commonly specified for power connections in high-current terminals.

#### Twin (Double-Wire) Ferrules

A twin ferrule has a single metal barrel dimensioned for two conductors of the same size, inserted side by side. It allows two wires to share one terminal point in a controlled way, which is the standard approach when two conductors must enter a single clamp.

| Option | Characteristic |
| --- | --- |
| Twin ferrule | Both conductors crimped inside one dedicated twin barrel, producing a defined geometry. Recommended when two wires share a terminal. |
| Two single ferrules inserted together | Terminal may not clamp both evenly, and this arrangement is generally not recommended unless the terminal is specifically rated for two conductors. |
| Two bare wires | Often not permitted or not rated, depending on the terminal. |

#### Special Forms

- **Long-barrel (extended) ferrules:** for deep terminals or where additional crimp length is wanted.
- **Shield and shrink-fit ferrules:** for terminating cable screens (see the shield termination section).
- **Flat-pin or blade ferrules:** for terminals requiring a flat tongue.
- **Pin-terminal and ring/fork lugs:** distinct categories discussed in the lug section below.
- **High-temperature ferrules:** with ceramic or specialized insulation for high ambient temperature or high-current service.

#### Collar Colour Codes

Insulated ferrule colours follow DIN 46228-4 for many European manufacturers. Colours may differ between manufacturers, regions (for example, AWG-based colour schemes), and product lines, so verify against the product's markings.

| Cross-Section (mm²) | DIN 46228-4 Collar Colour (common) |
| --- | --- |
| 0.25 | Light blue (often) |
| 0.34 | Turquoise |
| 0.5 | White |
| 0.75 | Grey |
| 1.0 | Red |
| 1.5 | Black |
| 2.5 | Blue |
| 4.0 | Grey (a different grey, 4 mm² and 6 mm² families vary) |
| 6.0 | Yellow |
| 10 | Red |
| 16 | Blue |

[Inference: colour assignments for 0.25 mm² and 4 mm² in particular differ between manufacturers. Rely on printed size markings on packaging and not colour alone.]

#### Ferrule Dimensions

A ferrule is described by:

- **Conductor cross-section** (mm² or AWG)
- **Pin/barrel length** (the metal sleeve length, commonly 6, 8, 10, 12, 14, or 18 mm)
- **Collar length** (plastic portion)
- **Overall length** and **barrel outside diameter**

The barrel length selected should match the terminal's clamp depth and the stripping length recommended by the manufacturer.

### Crimp Mechanics and Joint Theory

#### How a Crimp Works

A good crimp deforms the ferrule barrel and the conductor strands so the metal cold-welds into a compact, gas-tight mass, with no air voids. Gas-tight joints prevent oxygen and moisture from reaching the contact surfaces, which prevents oxidation and fretting corrosion that would otherwise raise contact resistance over time.

Key mechanical objectives:

1. **Compaction:** reduce the void fraction between strands.
2. **Contact pressure:** sustain residual contact force in service.
3. **Retention:** produce a pull-out force that meets standard requirements.
4. **Dimensional control:** keep the finished crimp inside the terminal's accepted dimensions.

#### Compaction Ratio

The compaction of a crimp can be described by the ratio of the combined cross-sectional area before and after crimping:

$$\text{Compaction ratio} = \frac{A_{conductor+barrel,\,before}}{A_{crimped}}$$

A well-formed crimp shows significant, uniform compaction, with strand shapes visible as deformed polygons in a cross-section (micrograph) and few visible voids.

#### Under-Crimp and Over-Crimp

| Condition | Cause | Result |
| --- | --- | --- |
| Under-crimp | Insufficient closing force, worn dies, wrong die size, wrong tool setting | Voids remain, low pull-out strength, high contact resistance, heating, loosening under vibration |
| Over-crimp | Excess closing force, wrong (too small) die, wrong tool setting | Strands severed or thinned, barrel cracked, reduced mechanical strength, work-hardened copper |
| Off-centre crimp | Wire not fully inserted or mispositioned in the die | Uneven compaction, weak spot |
| Strand loss | Strands left outside the barrel | Short-circuit risk, reduced current capacity |

#### Crimp Profiles

Crimp tools produce characteristic cross-sectional shapes.

| Profile | Description | Typical Use |
| --- | --- | --- |
| Square (four-indent) | Four-sided compression into a near-square, with uniform pressure | Preferred for many insulated ferrules in control panels, sometimes labelled "four-mandrel" |
| Trapezoidal | Trapezoidal cross-section, sometimes with an indent on the face | Common in ratcheted ferrule tools, good for fine-stranded and higher-flex conductors |
| Hexagonal | Six-sided compression | Widely used for larger cross-sections and power ferrules |
| Oval / rolled | Oval profile | Used on some lugs and older tools |
| Double trapezoidal | Two stage profile | Used for specific twin and large-section applications |

**Key Points**

- The correct profile is *prescribed* by the ferrule manufacturer for each ferrule family. A different profile may crimp acceptably in some cases but may not give the same tested performance.
- Square profiles can give higher compaction and good strain resistance, and are commonly used for insulated ferrules in demanding industrial panels. [Inference: relative performance depends on ferrule design and conductor, and manufacturers publish their own test data.]
- Terminal size limits matter: a crimp profile that results in a wider footprint than the terminal opening will not insert correctly.

### Crimping Tools

#### Tool Types

| Tool | Characteristics | Use |
| --- | --- | --- |
| Simple plier-type (non-ratchet) | No release control; crimp quality depends on the operator's grip | Not recommended for production panel work |
| Ratchet crimping pliers | Mechanical ratchet forces a full stroke before release, which controls crimp force and repeatability | Standard tool for panel building and field work |
| Self-adjusting ratchet pliers | Adjust automatically across a range of ferrule sizes | Convenient for mixed sizes, but still validate the profile and size range |
| Adjustable ratchet pliers | Crimp pressure and/or die size set manually | Flexible for different ferrules, but depends on correct setting |
| Interchangeable-die systems | Dies selected for each ferrule family or size | Precise results, common in quality-controlled assembly |
| Bench-top or electric crimp presses | Foot- or electric-actuated | Medium-volume production |
| Automatic wire-processing machines | Cut, strip, and crimp automatically, with crimp-force monitoring | High-volume harness and panel wiring |

#### Tool Selection Criteria

1. **Ferrule size range** covered by the tool.
2. **Crimp profile** required by the ferrule manufacturer.
3. **Ratchet with controlled release** for repeatability.
4. **Calibration capability** and traceability.
5. **Ergonomics** for high-volume work.
6. **Suitability for twin ferrules**, if used.

#### Tool Maintenance and Calibration

- Inspect dies for wear, damage, and debris.
- Calibrate or check the tool at defined intervals, using go/no-go gauges, a micrometer, or a manufacturer-supplied test method. The interval depends on usage and quality system.
- Keep the tool clean and lightly lubricated at pivot points as specified.
- Remove a tool from service when it fails calibration or shows visible damage.
- Do not use a tool outside its specified size range.

### Wire Preparation and Stripping

#### Stripping Length

The stripped length should match the ferrule barrel, so that the conductor extends fully through the barrel without leaving excess protruding. The barrel manufacturer typically states a stripping length, and a common target is a conductor that emerges flush with, or up to roughly 1 mm beyond, the end of the barrel (check the product specification). The insulation should sit snugly against the ferrule collar (or within a small gap of roughly 0 to 1 mm if specified), with no bare conductor visible between the collar and the wire insulation.

**Example**

For a 1.5 mm² conductor using a ferrule with an 8 mm barrel length and a 6 mm collar:

- The stripped length is about 8 mm, which gives a conductor flush with the barrel end and the insulation seated in the collar.
- Check the exact stripping dimension on the ferrule manufacturer's datasheet, since the collar design affects it.

#### Stripping Practices

- Use a **self-adjusting or gauge-controlled wire stripper** to avoid nicked or cut strands. A nicked strand is a stress concentration that fractures under vibration.
- Do **not** twist the strands before inserting them into the ferrule, unless the manufacturer says so, because twisting can reduce compaction and prevent proper entry. Slight rotation to align the strands is generally acceptable.
- Strip clean: avoid insulation residue on the conductor, because it contaminates the crimp.
- Do **not** tin (solder) wire ends that will be clamped by a screw terminal. Solder is a soft, creeping material that relaxes under clamping force, which loosens the joint over time. Many standards and terminal manufacturers prohibit it.
- Inspect the strands before inserting: no cut or missing strands, no contamination, no corrosion.

#### Insertion

1. Insert the conductor fully so that all strands enter the barrel and no strands are outside.
2. Position the ferrule in the correct die station of the tool (the barrel in the crimp zone, the collar outside it, unless the tool design specifies otherwise).
3. Close the tool fully until the ratchet releases.
4. Inspect the finished crimp.

### Crimp Quality Verification

#### Visual Inspection

A good ferrule termination shows:

- All strands inside the barrel, with the conductor end visible at the barrel mouth, flush or just protruding.
- A uniformly formed crimp with a clean, repeatable profile and no cracks.
- The collar intact, with no melting or splitting, and the insulation held in the collar without gaps that reveal bare conductor.
- No distortion of the ferrule's pin end that would stop insertion.

Rejected conditions:

- Strands outside or splayed around the barrel
- Crimp located on the collar rather than the barrel, or on the wrong portion of the barrel
- Cracked barrel, split seam, or deformed pin
- Burn marks, melted insulation, or conductor not reaching the barrel end
- Visible insulation inside the metal barrel

#### Mechanical Verification

- **Pull test:** applying a defined axial force to the conductor and verifying that the conductor does not pull out of the ferrule. Standards such as IEC 60999-1 and UL 486A-B specify minimum pull-out forces by conductor size. Pull-test values are product-dependent, so use the values from the applicable standard and manufacturer.
- **Pull-out as quality sampling:** pull testing on a sample of crimps, using a force gauge, helps validate tool setup and operator technique.
- **Gentle tug test:** a quick check after crimping and again after terminal insertion, as a basic workmanship confirmation (not a replacement for formal testing).

#### Dimensional Verification

- Use a **go/no-go gauge** or **micrometer** to check crimp height or width against the tool or ferrule manufacturer's specification.
- Compare crimp width and height to the terminal entry dimensions.

#### Electrical Verification

Contact resistance of a crimp joint is very low, typically in the micro-ohm to a few milli-ohm range, so verifying it requires a four-wire (Kelvin) milliohm or micro-ohm meter. The relationship between resistance, current, and heating is:

$$P = I^2 R$$

**Example**

Suppose a poor crimp has a contact resistance of 5 mΩ and carries 10 A:

$$P = (10)^2 \times 0.005 = 0.5\,\text{W}$$

A half-watt of heat concentrated at a small joint can raise its temperature substantially, and the rising temperature accelerates oxidation, which raises the resistance further. This feedback is called **thermal runaway** at the joint level, and it is a recognized mechanism for connection failures. [Inference: the actual temperature rise depends on ventilation, terminal mass, and surrounding conditions.]

A good crimp's resistance should be only a small fraction of the resistance of an equivalent length of conductor.

#### Cross-Section Analysis

A **micrograph** (cross-section) of a sample crimp reveals compaction, void content, and strand deformation. It is used for tool validation, process qualification, and failure analysis, rather than routine production checks.

### Terminal Types and Compatibility

#### Screw Terminals

The conductor is clamped by a screw, directly or via a clamping yoke or plate.

- **Torque matters.** Under-torque causes a loose joint with high resistance. Over-torque can damage the terminal, strip threads, or deform the ferrule. Use a calibrated torque screwdriver with the torque specified on the terminal or device.
- **Re-torque** after initial settling if the manufacturer specifies it. Many modern terminals are designed to be maintenance-free.
- Ferrules are recommended for stranded conductors in screw terminals.
- **Rising cage clamps** and **box clamps** distribute pressure through a plate, so they tolerate ferruled conductors well.

#### Spring-Cage (Spring-Clamp) Terminals

A spring presses the conductor against a current bar. The spring maintains constant force regardless of conductor creep or thermal cycling, which makes the terminal vibration-resistant.

- Open the spring with a screwdriver or push button, and insert the conductor.
- Ferrules are recommended for flexible conductors, and many such terminals allow bare solid conductors.
- No torque setting is required, but the correct conductor size range must be observed.

#### Push-In Terminals

A spring clamp that accepts a rigid conductor, or a ferruled flexible conductor, pushed directly in, without tools.

- **Ferrules are typically required** (or strongly recommended) for flexible and fine-stranded conductors. Without them, the conductor may not enter the contact point properly.
- Removing the conductor usually requires pressing a release lever or pushing a screwdriver into the release slot.
- Check the terminal datasheet for the allowed conductor types (solid, stranded, ferruled) and ferrule length.

#### Insulation Displacement Connection (IDC)

A sharp-edged contact pierces the insulation and cuts into the conductor without stripping. It is used for solid or specific stranded cable types in telecom blocks, some I/O connectors, and field-attachable network connectors. Ferrules are not used. Follow the specified conductor type and gauge, and use the proper termination tool.

#### Connector-Based Terminations

Pluggable I/O connectors (for example, front connectors on modules and removable terminal plugs) use the same clamping principles (screw, spring, push-in) but within a removable housing. These ease commissioning and replacement, and the same ferrule rules apply.

#### Comparison

```mermaid
flowchart TD
    A["Conductor type?"] -->|"Solid (Class 1/2)"| B["Screw, spring, or push-in: ferrule optional"]
    A -->|"Flexible stranded (Class 5/6)"| C{"Terminal type?"}
    C -->|"Screw terminal"| D["Ferrule recommended; bare permitted only if terminal rated"]
    C -->|"Spring-cage"| E["Ferrule recommended; follow terminal datasheet"]
    C -->|"Push-in"| F["Ferrule required or strongly recommended"]
    C -->|"IDC"| G["Use IDC-rated conductor; no ferrule"]
    D --> H["Match barrel length and crimp profile"]
    E --> H
    F --> H
```

| Terminal Type | Maintenance | Vibration Resistance | Ferrule Use | Tool Needed |
| --- | --- | --- | --- | --- |
| Screw | Re-torque if specified | Good if torqued correctly | Recommended for stranded | Torque screwdriver |
| Spring-cage | Low | Very good | Recommended for flexible | Screwdriver |
| Push-in | Low | Very good | Required/strongly recommended for flexible | None (release tool for removal) |
| IDC | Low | Good | Not applicable | Specific termination tool |

### Terminal Ratings and Wiring Rules

#### Rated Values

A terminal block or device terminal has a rated:

- **Conductor range** (minimum and maximum cross-section, for each conductor type)
- **Rated current and voltage** (per IEC 60947-7-1 for terminal blocks)
- **Torque value** for screw terminals
- **Strip length**

Using a conductor or ferrule outside the rated range invalidates the manufacturer's approvals, and may cause unreliable connection or overheating.

#### Number of Conductors per Terminal Point

- A terminal point is often rated for **one conductor**. Two conductors may be placed in a single terminal point only if the terminal is explicitly rated for it (and then typically with conductors of the same size and type, preferably with a twin ferrule).
- Different wire sizes in the same clamp are typically not permitted because the clamp cannot grip both evenly.
- Use **bridging links, jumpers, or commoning bars** instead of doubling up conductors to distribute a potential.

#### Cable Resistance and Voltage Drop

Voltage drop at the conductor for a current $I$ over a run of length $\ell$ (out and back) is:

$$\Delta V = I \cdot R_{cable} = I\cdot\rho\frac{2\ell}{A}$$

**Example**

A 24 V DC load draws 2 A through 1.5 mm² copper, with a one-way run of 30 m ($\rho = 1.72\times10^{-8}\,\Omega\cdot\text{m}$, $A = 1.5\times10^{-6}\,\text{m}^2$):

$$R_{cable} = 1.72\times10^{-8}\times\frac{2\times30}{1.5\times10^{-6}} = 0.688\,\Omega$$



$$\Delta V = 2 \times 0.688 \approx 1.38\,\text{V}$$

That is about 5.7% of 24 V, which may be unacceptable for loads with tight tolerance. Select larger cross-sections or shorter runs where necessary. Each crimped or clamped termination adds a small additional resistance, and high-quality terminations keep that contribution negligible.

#### Ampacity

Current-carrying capacity depends on conductor size, insulation rating, ambient temperature, grouping, and standards (IEC 60364-5-52, IEC 60204-1, NEC / UL 508A tables). Use the tables in the applicable standard and apply derating factors for bundled conductors and elevated temperatures. The terminal's rated current can limit the circuit below the conductor's ampacity.

### Lugs, Rings, Forks, and Pin Terminals

Not all terminations use ferrules. Larger power conductors and stud-type terminals use **lugs** (also called cable shoes or crimp terminals).

| Type | Description | Typical Use |
| --- | --- | --- |
| Ring terminal | Closed ring fitted over a stud or screw | Earthing/grounding, power studs, vibration environments |
| Fork (spade) terminal | Open U-shape slides under a screw head | Quick service, control panels with screw terminals |
| Flag / blade terminal | Flat tongue | Contactor and breaker terminals |
| Pin terminal | Round pin | Some fixed screw terminal designs |
| Butt splice | In-line conductor joining | Repair, harness splicing |
| Compression lug (tubular) | Heavy-duty barrel, hexagonal crimp | Power cables, large cross-sections |

**Practices for lugs**

- Match the lug's **stud hole size** to the stud (for example, M4, M5, M6, M8, M10).
- Use the **crimp tool and die specified** for the lug size, and for large conductors use hydraulic or battery-powered crimpers with hexagonal dies.
- **Ring terminals are preferred over fork terminals** for protective earth connections and where vibration is present, because a ring cannot slip off a loosened screw.
- Use only **one lug per stud position** unless the design allows stacking, and orient lugs so that stacking does not leave the joint unsupported. Place lugs with the tongue face-to-face with the mating surface.
- For aluminum conductors, use **aluminum-rated lugs** (for example, tin-plated, with oxide-inhibiting compound) and follow the code, since aluminum and copper joints need special handling. Do not use copper lugs on aluminum conductors.
- Insulate large lugs with heat-shrink sleeving where required.

### Shield and Screen Terminations (EMC)

Because this chapter concerns wiring, grounding, and EMC, termination of cable shields is part of the ferrule and termination topic.

#### Principles

1. Shield termination should be **low-impedance at high frequency**. The best approach is a **360° contact** between the shield and a grounded metal surface, such as a shield clamp, screen terminal, or EMC gland, because the connection impedance does not add a series inductance.
2. A **pigtail** (the shield twisted into a lead wire and terminated to a terminal) adds inductance, which is a significant impedance at high frequency:

$$Z_L = j\omega L = j2\pi fL$$

For a typical pigtail inductance of roughly 10 nH per cm (an approximate rule of thumb), a 5 cm pigtail gives about 50 nH. At 30 MHz:

$$|Z_L| = 2\pi\times30\times10^{6}\times50\times10^{-9}\approx9.4\,\Omega$$

That is typically far above the milliohm-level impedance of a good 360° clamp, so the pigtail degrades screening effectiveness at high frequency. [Inference: the exact inductance depends on geometry and proximity to the grounded surface.]

#### Practical Methods

| Method | Description | Comment |
| --- | --- | --- |
| Shield clamp / saddle clamp | Metal clamp presses the exposed shield against a grounded rail or bar | Preferred for panel entry, high-frequency effectiveness |
| EMC cable gland | Metal gland that makes 360° contact with the shield at the panel wall | Preferred at enclosure entry |
| Shield terminal block | DIN-rail terminal with a shield clamp contacting the rail | Convenient for DIN-rail layouts |
| Shield ferrule / sleeve | Metal ferrule crimped or fitted over the exposed shield, then connected or clamped | Used where a pigtail is needed, though 360° is preferred |
| Drain wire and pigtail | Short drain wire from the shield | Acceptable for low-frequency noise, but less effective for high-frequency EMC |

#### Practices

- Expose only as much shield as needed, and keep the unshielded section of conductors short.
- Terminate the shield at the **cabinet entry** with 360° contact to the bonding surface, so that interference is diverted before entering the enclosure.
- Remove paint or anodization at the contact surface, or use a bonding method designed for coated surfaces, and protect the bare area from corrosion.
- For analog and low-frequency signals, a decision whether to ground the shield at one end or both depends on the system's design and frequency of interference. Many practices ground at both ends via 360° contact for high-frequency noise, and use a capacitive or one-end connection where low-frequency ground loops are a problem. Follow the manufacturer's guidance and the project's EMC plan.
- Connect the shield-clamp rail to the protective earth or equipotential bonding system with a short, wide conductor.

### Labelling, Identification, and Documentation

- Mark each conductor at **both ends** with the wire number from the schematic, using sleeve markers, printed shrink tubing, flag labels, or printed ferrule markers.
- Use **colour coding** by function according to the applicable standard or project specification. IEC 60204-1 and local codes prescribe protective conductor colours (green-yellow), neutral (blue), and recommended colours for control circuits (for example, red for AC control, blue for DC control), but the project specification governs.
- Place labels where they remain **readable after installation**, in a consistent orientation.
- Use **terminal markers** and **terminal strip designations** that match the drawings.
- Use **durable, flame-retardant, heat-resistant** marking materials rated for the environment.
- Maintain **as-built drawings** that reflect any changes made during commissioning.

### Cable Routing and Strain Relief

- Provide **service loops** or slack of sufficient length so the termination is not under tension, and so the conductor can be re-terminated at least once.
- Respect **minimum bend radius**, which is typically specified as a multiple of cable diameter by the cable manufacturer.
- Support cables with **cable ties, clips, or duct** so mechanical load is not carried by the termination.
- Avoid sharp bends immediately at the ferrule collar, because the ferrule is rigid and the conductor transitions abruptly.
- Keep power and sensitive signal wiring **segregated** by distance or barriers, and cross at right angles where unavoidable.
- Tie down and fix cables at **entry points** (glands) so that cable movement outside the cabinet does not move conductors at the terminals.

### Environmental and Reliability Considerations

#### Failure Mechanisms of Terminations

| Mechanism | Cause | Prevention |
| --- | --- | --- |
| Fretting corrosion | Micro-motion at the contact interface from vibration or thermal cycling | Gas-tight crimps, spring-type terminals, correct contact force |
| Oxidation | Oxygen and moisture reaching the contact | Gas-tight crimp, plated ferrules (tin), sealed enclosures |
| Stress relaxation / creep | Material slowly relaxing under sustained clamping force | Correct torque, spring-cage terminals, no soldered ends |
| Thermal cycling loosening | Differential expansion between conductor, terminal, and screw | Spring-loaded terminals, re-torque if specified, quality terminals |
| Galvanic corrosion | Dissimilar metals in the presence of moisture | Compatible plating, avoid mixing metals, corrosion inhibitors where specified |
| Strand fatigue | Flexing and vibration at the point where the conductor leaves the rigid crimp | Collar strain relief, cable support, service loops |
| Overheating | High resistance, overload, or poor contact | Proper crimps, correct terminal ratings, thermography checks |

#### Environmental Ratings

- Ferrule and terminal plastic parts have temperature ratings, commonly in the range of -40 °C to +105 °C or more, depending on material. Verify against the installation environment.
- For harsh environments (marine, chemical, outdoor), consider tin-plated or silver-plated materials, sealed enclosures, and suitable corrosion protection.
- Vibration-prone installations (rolling stock, mobile equipment, heavy machinery) call for terminals tested to vibration standards such as IEC 60068-2-6 or railway standards (for example, EN 50155 environments), and spring-type terminals are common.

### Inspection, Maintenance, and Troubleshooting

#### Commissioning Checks

1. Visual check of all ferrules and terminations against the quality criteria.
2. Pull-check of every conductor (a light tug) after insertion, and torque verification where screw terminals apply.
3. Continuity and polarity checks to verify wiring against the drawings.
4. Insulation resistance and, where required, protective-earth continuity testing, following the applicable standard (for example, IEC 60204-1 clause 18 for machinery electrical equipment). Disconnect or isolate electronic components, SPDs, and filters before applying high test voltages.

#### Periodic Maintenance

- **Thermographic inspection** under load to find hot terminations, which indicate high resistance. Compare similar terminals and look for temperature differences, using an emissivity setting and criteria appropriate to the equipment.
- **Re-torque screw terminals** only if the manufacturer's maintenance guidance requires it. Some designs are maintenance-free, and re-torquing can disturb a stable joint.
- **Visual inspection** for discoloration, melted plastic, corrosion, loose conductors, and damaged ferrules.

#### Troubleshooting Guide

| Symptom | Likely Termination Cause | Check |
| --- | --- | --- |
| Intermittent input signal | Loose clamp, strand not in the barrel, partially inserted ferrule | Tug test, visually inspect crimp, reseat |
| Discoloured or melted terminal | High-resistance connection, overload | Measure drop across the joint under load, replace the ferrule and terminal if damaged |
| Voltage drop under load | Under-crimped ferrule, loose screw | Measure voltage drop across the termination |
| Short circuit between neighbouring terminals | Stray strand from unferruled conductor, exposed barrel | Inspect with magnification, re-terminate with a ferrule |
| Noise on analog signal | Pigtail shield, poor shield termination | Check shield connection and re-terminate with 360° contact |
| Wire pulls out | Wrong ferrule size, worn crimp tool, over-stripped or under-stripped wire | Verify size, calibrate tool, re-crimp |
| Ferrule will not enter terminal | Wrong profile, over-wide crimp, ferrule too long or thick | Check terminal's accepted ferrule dimensions and profile |

### Standards and Approvals

| Standard | Relevance |
| --- | --- |
| IEC 60947-7-1 | Terminal blocks for copper conductors |
| IEC 60947-7-2 | Protective conductor terminal blocks |
| IEC 60999-1 / -2 | Connecting devices: safety requirements for screw-type and screwless-type clamping units, including pull-out tests |
| IEC 60228 | Conductors of insulated cables, with conductor classes |
| IEC 60204-1 | Electrical equipment of machines, covering conductor selection, colours, termination, and testing |
| DIN 46228 (parts 1 to 4) | Wire-end ferrules, dimensions, and colour codes (originates in Germany, widely referenced; successor standards and manufacturer specifications may apply) |
| UL 486A-486B | Wire connectors, for use with copper and aluminium conductors |
| UL 486E | Equipment wiring terminals for use with aluminium and/or copper conductors |
| UL 310 / UL 486C | Quick-connect terminals and splicing connectors (check current scope) |
| UL 508A | Industrial control panels, including wiring and termination requirements |
| NFPA 70 (NEC) | Installation rules, including termination, temperature rating of terminals (Article 110.14), and conductor sizing |
| IPC/WHMA-A-620 | Requirements and acceptance for cable and wire harness assemblies, with crimp acceptance criteria |
| EN 50155 / IEC 61373 | Railway electronic equipment and shock/vibration (relevant to vibration-resistant terminations) |

Standards and editions change, and regional rules differ. Use the version cited by the project specification.

### Worked Example: Wiring a Digital Input Module

**Scenario:** A 24 V DC sensor is wired to a PLC digital input module with push-in terminals. The cable is a 0.75 mm² Class 5 (flexible stranded) conductor. The terminal datasheet states that a ferruled flexible conductor of 0.25 to 1.5 mm² is accepted, with a recommended ferrule barrel length of 8 to 10 mm.

**Step 1: Select the ferrule.**

- Cross-section: 0.75 mm²
- Insulated collar ferrule, barrel length 8 mm (within the terminal's recommended range)
- Crimp profile: as specified by the ferrule manufacturer (for example, trapezoidal or square)

**Step 2: Prepare the wire.**

- Strip the insulation to the length specified by the ferrule datasheet (about 8 mm for this ferrule, which gives a flush conductor).
- Inspect the strands: no nicks, no stray strands.
- Do not tin the end.

**Step 3: Crimp.**

- Insert the conductor into the ferrule fully until it is flush with, or slightly beyond, the barrel end, and the insulation seats in the collar.
- Place the ferrule in the matching die station of a ratchet crimper approved for this ferrule size and profile.
- Close the tool fully until the ratchet releases.

**Step 4: Verify.**

- Visual: all strands in the barrel, uniform crimp, no cracks, collar intact.
- Gentle pull check: the conductor should not move relative to the ferrule.
- Optional: periodic sampling with a force gauge or a gauge check on the crimp.

**Step 5: Terminate.**

- Push the ferruled conductor into the push-in terminal until it seats. Tug lightly to confirm the spring has gripped it.
- Mark the conductor at both ends with the wire number from the drawing.
- Route the conductor with slack and support it so no load acts on the terminal.

**Step 6: Commission.**

- Confirm that the sensor signal reaches the input and that the input status LED responds correctly.
- Record any deviations in the as-built documentation.

**Conclusion**

A properly selected and crimped ferrule gives a repeatable, gas-tight, mechanically robust termination that suits the clamping method of the terminal. The input channel in this example will be stable under vibration and thermal cycling, and the conductor can be removed and re-inserted during maintenance without damage to strands.

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Using the wrong ferrule size for the conductor | Loose crimp (too large) or strand damage (too small) | Match ferrule size to conductor cross-section |
| Crimping with a non-ratchet or uncalibrated tool | Inconsistent crimp force | Use a calibrated ratchet tool matched to the ferrule |
| Wrong crimp profile for the ferrule family | Reduced pull-out strength or insertion difficulty | Follow the ferrule manufacturer's profile recommendation |
| Soldering or tinning the wire end for a screw or spring terminal | Creep, loosening, and potential overheating | Use a ferrule; never solder clamped ends |
| Stripping too long or too short | Exposed copper, or conductor not through the barrel | Use the stripping length given by the ferrule datasheet |
| Twisting strands tightly before insertion | Reduced compaction and poor entry | Insert the strands untwisted, or only lightly aligned |
| Two single ferrules in one terminal point | Uneven clamping | Use a twin ferrule, or a terminal rated for two conductors |
| Over-torquing screw terminals | Deformed ferrule, damaged terminal | Use a calibrated torque driver |
| Pigtail shield terminations | Poor high-frequency shielding | Use 360° clamps or EMC glands |
| No strain relief or service loop | Fatigue at the ferrule, tension on the terminal | Support cables and leave slack |
| Missing or illegible labels | Slow troubleshooting, errors | Label every conductor at both ends with durable markers |
| Ignoring the terminal's rated conductor range | Overheating and non-compliance | Verify the conductor, ferrule, and terminal combination in the datasheet |

### Quality Checklist

1. Conductor type and cross-section confirmed against the drawing and terminal rating.
2. Ferrule size, barrel length, and insulation type selected for the terminal and application.
3. Strip length matches the ferrule specification, with no nicked strands.
4. Calibrated ratchet crimp tool with the correct profile and die size.
5. Strands fully within the barrel, with a uniform, crack-free crimp.
6. Pull or tug check performed, with periodic sampling to a formal pull-force standard.
7. Terminal torque applied (screw) or full insertion verified (spring and push-in).
8. One conductor per terminal point unless the terminal and ferrule (twin) are rated for two.
9. Shield terminated with a 360° connection at the enclosure entry where EMC performance matters.
10. Conductors labelled at both ends, with service loops and strain relief provided.
11. Documentation and as-built records updated, and thermography or re-inspection scheduled.

**Conclusion**

Ferrules, crimping, and terminations form the physical foundation of PLC panel reliability. Selecting the correct ferrule for the conductor and terminal, preparing the wire cleanly, crimping with a calibrated ratchet tool and the specified profile, and verifying the result produce gas-tight joints that withstand vibration, thermal cycling, and years of service. Combined with correct terminal selection and torque, 360° shield terminations, durable labelling, and proper strain relief, they prevent the intermittent faults, overheating, and EMC problems that are costly to find after commissioning. Ratings, dimensions, torque values, colour codes, and standards vary by manufacturer, product, and edition, so always confirm against current datasheets and applicable standards.

**Related Topics**

- Shielding and cable termination techniques for EMC
- Equipotential bonding and protective earth connections
- Cable selection, ampacity, and derating for control panels
- Torque specifications and torque-verification practices
- Wire marking, labelling standards, and panel documentation
- Control panel layout and wire routing (UL 508A and IEC 61439)
- Thermographic inspection of electrical connections
- Industrial connectors (M12, M8, and heavy-duty) and their termination methods
- Cable glands and cable entry systems
- Crimp quality management and IPC/WHMA-A-620 acceptance criteria
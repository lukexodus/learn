## Gear Terminology and Nomenclature


### Overview

Gear terminology and nomenclature establish the standardized vocabulary and geometric parameters used to specify, manufacture, and mesh gears correctly. Precise use of these terms is essential because gear performance (load capacity, noise, efficiency, interchangeability between mating gears) depends on tightly defined geometric relationships, not merely on tooth count or approximate size.

### Basic Gear Anatomy

#### Primary Geometric Features

| Term | Definition |
| --- | --- |
| Pitch circle | The theoretical circle on which gear tooth proportions are based; the point at which two mating gears' pitch circles are tangent and roll against each other without slipping, in an idealized sense |
| Pitch diameter (PD or $d$) | Diameter of the pitch circle |
| Addendum | Radial distance from the pitch circle to the top of the tooth (tooth tip) |
| Dedendum | Radial distance from the pitch circle to the bottom of the tooth space (root) |
| Outside diameter (OD) | Diameter measured to the outer tips of the teeth; equals pitch diameter plus twice the addendum |
| Root diameter | Diameter measured to the bottom of the tooth spaces |
| Whole depth | Total tooth depth, equal to addendum plus dedendum |
| Working depth | Depth of tooth engagement between two mating gears, generally equal to the sum of the two gears' addendums |
| Clearance | Radial distance between the top of one gear's tooth and the bottom of the mating gear's tooth space when fully meshed, preventing interference at the root |
| Backlash | Circumferential clearance between mating teeth at the pitch circle, needed to prevent binding and to allow for lubrication film and thermal expansion |

#### Tooth-Level Features

| Term | Definition |
| --- | --- |
| Face | The working surface of a tooth above the pitch circle (from pitch circle to tooth tip) |
| Flank | The working surface of a tooth below the pitch circle (from pitch circle to root) |
| Fillet radius | The curved transition between the tooth flank and the root circle, reducing stress concentration at the tooth base |
| Top land | The flat (or slightly rounded) surface at the very top of a tooth |
| Bottom land | The surface at the bottom of the tooth space, between adjacent fillet radii |
| Pressure angle | The angle between the line of action (direction of force transmission between meshing teeth) and a line tangent to the pitch circles at the point of contact; standardized values (commonly 14.5° or 20° for involute gears) govern tooth shape and load-carrying characteristics |

### Diagram: Spur Gear Tooth Nomenclature (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400">
<title>Spur Gear Tooth Nomenclature (svg_diagram)</title>
<rect x="0" y="0" width="640" height="400" fill="#ffffff" />
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">Spur Gear Tooth Nomenclature (svg_diagram)</text>

<circle cx="320" cy="220" r="150" fill="none" stroke="#999" stroke-width="1.5" stroke-dasharray="4,3" />
<circle cx="320" cy="220" r="125" fill="none" stroke="#1a56db" stroke-width="2" stroke-dasharray="6,3" />
<circle cx="320" cy="220" r="100" fill="none" stroke="#999" stroke-width="1.5" stroke-dasharray="4,3" />

<text x="470" y="220" font-size="11" fill="#333" font-family="Arial">Outside Diameter</text>

<text x="450" y="105" font-size="11" fill="`#1a56db`" font-family="Arial">Pitch Circle</text>

<text x="420" y="330" font-size="11" fill="#333" font-family="Arial">Root Diameter</text>


<path d="M320,70 L335,100 L345,150 L340,220 L300,220 L295,150 L305,100 Z" fill="#eef4ff" stroke="#000" stroke-width="2" />

<line x1="200" y1="70" x2="200" y2="95" stroke="#d64545" stroke-width="1.5" />
<line x1="195" y1="70" x2="205" y2="70" stroke="#d64545" stroke-width="1.5" />
<line x1="195" y1="95" x2="205" y2="95" stroke="#d64545" stroke-width="1.5" />
<text x="140" y="85" font-size="10" fill="#d64545" font-family="Arial">Addendum</text>

<line x1="200" y1="95" x2="200" y2="140" stroke="#2f9e44" stroke-width="1.5" />
<line x1="195" y1="140" x2="205" y2="140" stroke="#2f9e44" stroke-width="1.5" />
<text x="130" y="120" font-size="10" fill="#2f9e44" font-family="Arial">Dedendum</text>


<text x="360" y="215" font-size="9" font-family="Arial">Fillet</text>

<text x="360" y="228" font-size="9" font-family="Arial">Radius</text>



<text x="330" y="110" font-size="9" font-family="Arial">Face</text>

<text x="300" y="170" font-size="9" font-family="Arial">Flank</text>


<line x1="320" y1="220" x2="380" y2="130" stroke="#666" stroke-width="1" stroke-dasharray="2,2" />
<text x="385" y="130" font-size="9" fill="#666" font-family="Arial">Line of Action</text>
</svg>

### Fundamental Sizing Parameters

#### Module and Diametral Pitch

Two parallel, unit-dependent systems describe tooth size relative to the pitch diameter and tooth count.

**Module (metric systems):**

$$m = \frac{d}{N}$$

Where $m$ is module (mm per tooth of pitch diameter), $d$ is pitch diameter (mm), and $N$ is number of teeth.

**Diametral pitch (imperial/inch systems):**

$$P_d = \frac{N}{d}$$

Where $P_d$ is diametral pitch (teeth per inch of pitch diameter) and $d$ is pitch diameter (inches).

**Key Points**

- Module and diametral pitch are reciprocally related in concept but expressed in different unit systems; they are not directly numerically interchangeable by simple inversion because they use different base units (mm vs. inches), so a conversion factor is required when translating between metric-module and imperial-diametral-pitch gear specifications: $m \approx 25.4 / P_d$.
- Two gears must share the same module (or diametral pitch) and pressure angle to mesh correctly; mismatched module/pitch or pressure angle between two gears will not produce a functional, correctly-meshing gear pair even if tooth counts are compatible with the desired ratio.
- Larger module (or smaller diametral pitch) values correspond to larger, coarser teeth, generally associated with higher load capacity per tooth but a physically larger gear for a given tooth count.

#### Circular Pitch

$$p_c = \frac{\pi \times d}{N} = \pi \times m$$

The circular pitch is the arc distance along the pitch circle from a point on one tooth to the corresponding point on the adjacent tooth.

### Tooth Count and Ratio Terminology

| Term | Definition |
| --- | --- |
| Pinion | The smaller of two mating gears, by convention, regardless of whether it is the driving or driven member |
| Gear (as a specific mating-pair term) | The larger of two mating gears, by convention, in a pinion-gear pair terminology |
| Gear ratio | Ratio of output speed to input speed (or, equivalently, the inverse ratio of tooth counts): $i = N_{driven}/N_{driver}$ |
| Center distance | The distance between the axes (centers) of two mating parallel-axis gears, equal to the sum of their pitch radii for standard (non-profile-shifted) external gearing |

### Gear Type Classification by Axis Arrangement

| Gear Type | Axis Arrangement | Typical Characteristic |
| --- | --- | --- |
| Spur gear | Parallel axes | Straight teeth parallel to the axis of rotation; simplest, most common type |
| Helical gear | Parallel axes | Teeth cut at a helix angle to the axis, providing smoother, quieter engagement than spur gears at the cost of introducing axial thrust load |
| Bevel gear | Intersecting axes | Conical tooth surface, used to transmit motion between shafts at an angle (commonly 90°) |
| Worm and worm gear | Non-intersecting, non-parallel (typically perpendicular) axes | High reduction ratio in a single mesh stage; worm resembles a screw thread meshing with a toothed worm gear/wheel |
| Rack and pinion | Linear (rack) and rotary (pinion) | Converts rotary motion to linear motion; the rack is effectively a gear of infinite pitch diameter (a straight toothed bar) |

### Diagram: Gear Type Classification Overview (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<title>Gear Type Classification by Axis Arrangement (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="22" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">Gear Types by Axis Arrangement (svg_diagram)</text>

<circle cx="90" cy="100" r="35" fill="#eef4ff" stroke="#000" stroke-width="2" />
<circle cx="160" cy="100" r="22" fill="#eef4ff" stroke="#000" stroke-width="2" />
<text x="50" y="150" font-size="10" font-family="Arial">Spur (parallel)</text>

<ellipse cx="270" cy="100" rx="35" ry="35" fill="#fff7ee" stroke="#000" stroke-width="2" />
<ellipse cx="340" cy="100" rx="22" ry="22" fill="#fff7ee" stroke="#000" stroke-width="2" />
<line x1="255" y1="75" x2="285" y2="125" stroke="#000" stroke-width="1" />
<text x="240" y="150" font-size="10" font-family="Arial">Helical (parallel, angled teeth)</text>

<path d="M460,130 L500,130 L520,90 L480,90 Z" fill="#f0fff0" stroke="#000" stroke-width="2" />
<path d="M460,130 L500,130 L520,170 L480,170 Z" fill="#f0fff0" stroke="#000" stroke-width="2" transform="rotate(90 490 150)" />
<text x="440" y="200" font-size="10" font-family="Arial">Bevel (intersecting, typ. 90°)</text>

<rect x="80" y="220" width="90" height="20" rx="8" fill="#fff0f5" stroke="#000" stroke-width="2" />
<circle cx="180" cy="255" r="25" fill="#fff0f5" stroke="#000" stroke-width="2" />
<text x="60" y="270" font-size="10" font-family="Arial">Worm/Worm Gear (perpendicular, non-intersecting)</text>

<rect x="380" y="255" width="140" height="14" fill="#f5f5dc" stroke="#000" stroke-width="2" />
<circle cx="450" cy="225" r="22" fill="#f5f5dc" stroke="#000" stroke-width="2" />
<text x="380" y="290" font-size="10" font-family="Arial">Rack and Pinion (linear + rotary)</text>
</svg>

### Standardized Reference Documents

**Key Points**

- ANSI/AGMA standards (e.g., AGMA 1012 for gear nomenclature and definitions) and ISO standards (e.g., ISO 1122) formally define gear terminology, tooth proportions, and quality/accuracy grading systems, and are the authoritative reference for precise definitions and tolerance classes rather than any single simplified summary.
- Standard tooth proportions (addendum, dedendum, whole depth expressed as multiples of module or fractions of diametral pitch) follow established conventions for a given gear system (e.g., full-depth involute system), which ensures interchangeability between gears made by different manufacturers as long as module, pressure angle, and tooth-proportion system all match.

### Common Terminology Errors

| Error | Clarification |
| --- | --- |
| Confusing "pitch diameter" with "outside diameter" | Pitch diameter is a theoretical rolling-circle dimension; outside diameter is the actual measurable maximum diameter of the gear, larger than pitch diameter by twice the addendum |
| Treating module and diametral pitch as directly interchangeable numbers | They are unit-system-specific quantities requiring a conversion factor, not simple reciprocals across systems |
| Using "pinion" and "gear" as fixed labels for driving/driven roles | By convention, "pinion" refers to the smaller of a mating pair and "gear" to the larger, independent of which one is driving; a pinion can be either the input or output member depending on the drivetrain configuration |
| Assuming backlash is purely undesirable and should be minimized to zero | Some backlash is a necessary design feature to prevent binding, accommodate thermal expansion, and allow for lubrication; zero backlash is generally reserved for specific precision applications with tightly controlled thermal and manufacturing tolerances, and even then typically requires deliberate anti-backlash design features rather than simply eliminating standard clearance |

**Related Topics**

- Involute Gear Tooth Profile Geometry
- Gear Types and Selection (Spur, Helical, Bevel, Worm)
- Gear Ratio and Speed Reduction Calculations
- AGMA and ISO Gear Standards and Quality Grades
- Gear Train Configurations (Simple, Compound, Planetary)
- Backlash and Anti-Backlash Design Techniques
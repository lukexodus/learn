## Color Codes and Wire Marking


### Overview

Color codes and wire marking are the identification systems that let anyone who opens a PLC control panel, junction box, or field device determine what a conductor is, what circuit it belongs to, and where it goes. Color communicates the *class* of a conductor (power, control, neutral, protective earth, signal). Marking communicates its *unique identity* (a wire number or cable tag that ties the physical conductor to the schematic, wire list, and PLC I/O list).

Together they serve several purposes:

- **Safety:** Identify protective conductors, grounded conductors, and externally sourced (still-energized) circuits before work begins.
- **Troubleshooting speed:** Trace a signal from the field device to the PLC channel without guessing.
- **Maintenance and modification:** Allow safe changes and correct re-termination after component replacement.
- **Compliance:** Meet requirements of panel and machinery standards for conductor identification.
- **Documentation integrity:** Keep the installed system consistent with the drawings.

*Requirements differ between jurisdictions, standard editions, and customer specifications (NFPA 70/NEC, NFPA 79, UL 508A, IEC 60204-1, IEC 60445, IEC 60757, IEC 81346, ISA, and company standards). The values below are representative. Always verify against the edition adopted for the project and the governing specification.*

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Color code | A convention that assigns insulation colors to conductor functions. |
| Wire number (wire marker) | A unique alphanumeric identifier assigned to a conductor (or to an electrically common node) and printed on a sleeve, label, or the insulation. |
| Electrical node / equipotential | All conductors and terminals that are directly connected without passing through a device. Under the common convention, every conductor on the same node carries the same wire number. |
| Cable tag | An identifier for a multi-conductor cable as a whole (for example, `C101`). |
| Core / conductor ID | The identifier of an individual conductor within a cable, by color, number, or printed legend. |
| Reference designation | A structured tag for a component or location, commonly built from IEC 81346 or a project-specific scheme (for example, `-K3`, `=A1+CP01-K3`). |
| Terminal marking | The number or label on a terminal block point (for example, `X2:19`). |
| Ferrule marking | Identification printed on a wire-end ferrule or an adjacent sleeve. |
| From-to (point-to-point) numbering | A scheme where each wire end carries the identity of the opposite end. |
| Node (common) numbering | A scheme where the same number is applied to every wire on an electrical node. |
| Grounded conductor | A circuit conductor intentionally connected to earth (commonly called neutral in AC systems). |
| Protective conductor (PE) / equipment grounding conductor (EGC) | A conductor providing the fault return path for safety. |

### Why Color and Marking Are Separate Systems

Color alone cannot identify an individual conductor. A panel may contain hundreds of wires of the same color, and the color set is small. Color gives fast class recognition at a glance, while marking gives unambiguous identity. A well-documented panel uses both: color for category, numbers for identity. Color can also fade, be affected by lighting, or be indistinguishable to color-vision-deficient personnel. Marking is therefore a necessary redundancy, particularly for safety-critical identification.

```mermaid
flowchart LR
    A["Conductor"] --> B["Color"]
    A --> C["Marking"]
    B --> B1["Function class: power, control, neutral, PE, signal"]
    B --> B2["Fast visual recognition"]
    C --> C1["Unique identity: wire number, cable tag, core ID"]
    C --> C2["Ties to schematic, wire list, I/O list"]
    B1 --> D["Safe, traceable, maintainable installation"]
    B2 --> D
    C1 --> D
    C2 --> D
```

### Color Code Standards

#### NFPA 79 and UL 508A Practice (North America)

These conventions are widely used for industrial machinery and industrial control panels. NFPA 79 specifies colors for conductors in machine wiring, while UL 508A refers to similar practice for panel interior wiring. Some requirements apply only where the conductor insulation color is the identification method (as opposed to marking).

| Conductor | Typical Color |
| --- | --- |
| Ungrounded AC or DC power conductors (line and load circuits) | Black |
| Ungrounded AC control conductors | Red |
| Ungrounded DC control conductors | Blue |
| Interlocking or control conductors powered from an external source (remain energized when the main disconnect is off) | Yellow |
| Grounded AC conductor (neutral), power or control | White or gray |
| Grounded DC conductor | White with a blue stripe |
| Equipment grounding conductor | Green, or green with a yellow stripe |

Practical notes:

- Where a **yellow** conductor appears, it signals that the circuit may remain energized with the main disconnect open. Some practices pair this with warning labeling on the enclosure.
- The NEC requires that grounded conductors be identified (white, gray, or three white stripes) and that equipment grounding conductors be green, green/yellow, or bare. Specific sizes may permit marking at termination in place of continuous color. Check the applicable articles for the edition in force (for example, NEC 200.6, 250.119, and 310.110).
- NEC 210.5 addresses branch-circuit identification for ungrounded conductors where more than one voltage system is in a building. This applies to premises wiring more than to panel internals.

#### IEC 60204-1 and IEC 60445 Practice (Europe and IEC Markets)

| Conductor | Typical Color |
| --- | --- |
| Phase conductors, AC power | Black (any color allowed except those reserved, subject to the standard) |
| Neutral conductor | Light blue |
| Protective conductor | Green/yellow (two-color) |
| AC control circuits | Often red |
| DC control circuits | Often blue (note light blue is reserved for neutral) |
| Circuits remaining live when the main disconnect is off | Orange |

Practical notes:

- **Green/yellow** is reserved exclusively for protective conductors. Do not use this combination for any other purpose, even partially.
- **Light blue** is reserved for the neutral or midpoint conductor. Where a neutral is not used, light blue may be used for other purposes under defined conditions. Verify the standard.
- IEC 60204-1 restricts the use of certain colors for power conductors to avoid confusion with protective and neutral conductors.
- IEC 60204-1 allows conductors to be identified by color, by number, or by alphanumeric marking. The identification method used must be documented.

#### Comparison Summary

| Function | NFPA 79 (Typical) | IEC 60204-1 (Typical) |
| --- | --- | --- |
| AC/DC power, ungrounded | Black | Black |
| AC control, ungrounded | Red | Red (common) |
| DC control, ungrounded | Blue | Blue (common) |
| Externally powered interlock | Yellow | Orange |
| AC neutral (grounded) | White or gray | Light blue |
| DC grounded | White/blue stripe | Light blue |
| Protective earth | Green or green/yellow | Green/yellow |

#### Three-Phase and Multi-Voltage Power Color Codes

Phase identification colors in power distribution are separate from the control wiring colors above and depend on country and voltage.

| Region / System | L1 | L2 | L3 | Neutral | Protective |
| --- | --- | --- | --- | --- | --- |
| North America, 120/208 V (typical) | Black | Red | Blue | White | Green |
| North America, 277/480 V (typical) | Brown | Orange (or purple) | Yellow | Gray | Green |
| Europe / IEC (current harmonized) | Brown | Black | Grey | Blue | Green/yellow |
| Older European installations | Red | Yellow | Blue | Black | Green/yellow |

North American phase coloring is a widely followed convention. It is not universally mandated by the NEC for all installations, but the Code requires phase identification at certain locations and by the authority having jurisdiction. Older installations may use legacy colors, so never assume a color without verification by test and labeling.

#### DC Control and Instrumentation Colors

Practical, convention-based (not universal):

| Circuit | Common Color |
| --- | --- |
| +24 V DC | Blue (NFPA 79) or red, depending on the standard in use |
| 0 V DC (common) | Blue/white or white/blue (grounded DC), or blue (IEC 0 V) |
| Discrete input signal (PLC input) | Often a distinct color per project, or per voltage class |
| Discrete output signal (PLC output) | Often a distinct color per project |
| Analog signal conductors | Cable-supplied colors (for example, black/white pairs, numbered cores) |

Specific DC colors are frequently set by customer or company specifications, so the specification governs over general practice.

#### Multi-Conductor Cable Color Codes

Multi-conductor control cable commonly uses one of these identification schemes:

| Scheme | Description |
| --- | --- |
| Color-coded cores | A defined color sequence (for example, black, red, blue, orange, and so on). Industry sequences exist, but the manufacturer's chart is authoritative. |
| Numbered cores (printed) | Cores of one color (often black) printed with sequential numbers. Common in IEC markets for flexible control cables. |
| Black cores with white numbers, plus green/yellow | A very common European configuration for control cable (for example, cores numbered 1 through N, with a green/yellow protective core). |
| Color-coded pairs | Common in instrumentation and telephone-style cables. |

#### Thermocouple Wire Colors (ANSI Convention)

Thermocouple extension wire follows a type-specific code. Negative is red in the ANSI convention. IEC convention differs, so confirm the standard used by the instrument supplier.

| Type | Positive (+) | Negative (−) | Jacket |
| --- | --- | --- | --- |
| J | White | Red | Black |
| K | Yellow | Red | Yellow |
| T | Blue | Red | Blue |
| E | Purple | Red | Purple |
| N | Orange | Red | Orange |

Mixing standards or substituting ordinary copper wire in a thermocouple loop introduces measurement error.

### Wire Numbering Systems

#### Principle

Each wire in the panel carries a number that appears on the schematic, wire list, terminal plan, and (where applicable) PLC I/O documentation. The number on the physical wire must match the one on the drawing.

#### Numbering Methods

| Method | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Node (common) numbering | One number for the whole electrical node, regardless of how many wire segments it spans. | Simple, common in North America, easy to read on schematics. | Same number appears on multiple wires, so a segment's end location needs the wire list. |
| From-to (destination) numbering | Each wire end is marked with the device and terminal at the *other* end. | Immediate location of the remote end. | Heavy marking effort, harder to maintain when changes occur. |
| Sequential numbering | Unique number per wire segment, assigned in order. | Unique identity per conductor. | Numbers carry no functional meaning. |
| Zone or sheet-based numbering | Prefix or range indicates the schematic sheet or section. | Number reveals where a wire originates. | Requires discipline across revisions. |
| Function-based numbering | Ranges assigned to circuit types (for example, 100 to 199 for AC power, 200 to 299 for 24 V DC, and so on). | Number reveals circuit class. | Ranges can be exhausted. |
| Sheet and line (ladder) numbering | Number based on the schematic sheet and the rung or line number. | Intuitive for ladder-style schematics. | Revision changes require renumbering. |

#### Example Numbering Scheme

| Range | Circuit |
| --- | --- |
| 1 to 99 | Incoming power and main distribution (L1, L2, L3, N, PE) |
| 100 to 199 | 120 V AC control |
| 200 to 299 | 24 V DC power and 24 V DC discrete inputs |
| 300 to 399 | 24 V DC discrete outputs |
| 400 to 499 | Analog signals |
| 500 to 599 | Network and communication (labeled by cable tag, not wire number) |
| 600 to 699 | Safety circuits |
| 700 to 799 | Motor and VFD circuits |
| 900 to 999 | Spare and reserved |

This table is an illustration only. Choose a scheme and apply it uniformly across the project.

#### Common Reference Designation Conventions

Component identification follows the same discipline as wire marking. A few widely used letter code conventions for device tags (consistent with IEC 81346 letter codes and legacy practice) include:

| Letter | Typical Device |
| --- | --- |
| K | Relays, contactors |
| Q | Circuit breakers, motor protection devices |
| F | Fuses, protective devices |
| S | Switches, pushbuttons |
| B | Sensors, transducers |
| M | Motors |
| T | Transformers |
| G | Power supplies, generators |
| X | Terminals, connectors |
| H | Indicator lamps |
| Y | Solenoid valves, actuators |
| A | Assemblies, PLC and modules |
| W | Cables |

Letter assignments in the IEC 81346 series differ from older IEC 61346 and from legacy (IEC 750) schemes. Project-specific schemes are acceptable if applied consistently and documented in the drawing legend.

#### Traceability Chain

The marking system should allow a single signal to be traced from field device to PLC tag without ambiguity:

**Field device → field cable tag and core → junction box terminal → panel terminal → wire number → I/O module channel → PLC address → PLC tag name**

**Traceability Example**

| Link | Value |
| --- | --- |
| Field device | `-B3` (Conveyor 3 jam sensor) |
| Field cable and core | `C101`, core 2 (brown/black/blue/white, per the cable chart) |
| Junction box terminal | `JB3:7` |
| Panel terminal | `X2:19` |
| Wire number | `214` |
| PLC input module channel | Slot 2, channel 8 |
| PLC address | `%IX2.8` (illustrative; address syntax is platform-dependent) |
| Tag name | `Conv3_JamSensor` |

### Marking Methods and Materials

| Method | Description | Typical Use |
| --- | --- | --- |
| Heat-shrink sleeves (printed) | Printed polyolefin sleeves shrunk over the wire. | Permanent, durable marking for panels in harsh environments. |
| Slide-on or snap-on sleeves | Printed PVC sleeves slid onto the wire before termination. | Fast, low-cost marking for general panel wiring. |
| Self-laminating wrap-around labels | Printed label wrapped around the wire with a clear protective tail. | Retrofits and cables where sleeves cannot slide on. |
| Printed ferrules | Wire-end ferrules with an integrated marking surface. | Combined termination and identification where supported. |
| Pre-printed numbered wire | Insulation printed with the wire number at intervals. | Production panel shops, with automated cut-and-print. |
| Wire flags or flag labels | Adhesive labels folded to form a flag. | Cables and bundles where visibility is needed. |
| Cable ties with marker plates | Marked plate attached to a cable. | Cable tags on large cables. |
| Hot-stamp marking | Characters stamped into the insulation. | Pre-marked factory wire. |
| Laser or inkjet marking | Printed directly on insulation by marking equipment. | High-volume production. |
| Terminal block marker strips | Pre-printed or printable markers snapped onto terminal blocks. | Terminal block identification. |
| Engraved nameplates and device labels | Laminated plastic or metal plates. | Component and enclosure identification. |

#### Selection Criteria

- **Temperature rating:** Must meet or exceed the conductor's operating temperature (typically at least 75 to 90 °C inside panels).
- **Chemical and oil resistance:** Select for the environment (coolants, solvents, cleaning agents).
- **Legibility and permanence:** Markings must remain readable for the service life of the equipment. Printed thermal-transfer markings generally outperform handwritten or adhesive labels in oily or abrasive conditions.
- **UV and weather resistance:** Required for outdoor installations.
- **Halogen-free and flame-retardant:** May be required in some environments or by project specification.
- **Compatibility with conductor size:** Sleeve inner diameter must match the wire's outside diameter, including insulation.
- **Compliance and listing:** For UL 508A panels, marking materials commonly need to be suitable for the application and, where specified, recognized or listed. Verify with the standard and listing agency.

### Marking Placement and Legibility

- **Place markers at both ends** of every conductor, as close to the termination as practical, without interfering with the terminal.
- **Orient text so it reads consistently**, such as left to right or bottom to top, depending on the panel layout, and apply this uniformly across the panel.
- **Ensure visibility** after installation. A marker hidden inside a wire duct or behind a bundle is of little value.
- **Mark before termination** when using slide-on sleeves, since they must be threaded on from the free end.
- **Use uniform character height and font** throughout the panel for consistent reading.
- **Do not mark only on the bundle.** Mark each individual conductor.
- **Mark spare cores** and terminate them to a spare terminal or insulate the ends safely, with a designation such as `SPARE` plus the core number.
- **Mark both sides of terminals** where jumpers or cross-connections exist, to avoid confusion on shared terminals.
- **Mark jumpers and bridging wires**, because they can carry current and affect circuit behavior.

### Special Identification Requirements

#### Protective Conductors

- Use green or green/yellow insulation as defined by the standard in force.
- Do not use these colors for any other conductor.
- Where field or panel conditions require a different color, or the conductor is too large for a colored jacket, use the permitted marking alternative (such as green/yellow tape or sleeving at terminations). Consult the specific code section.

#### Grounded (Neutral) Conductors

- Identify with white, gray, or light blue as specified.
- Do not use white or gray insulation for ungrounded conductors in systems that also have grounded conductors of those colors, unless the standard permits re-identification.
- Re-identification is allowed under certain conditions, such as a white conductor in a cable used as a switch leg. Re-identify as required by the code, with tape or marking at all termination points.

#### Externally Powered (Live with Main Disconnect Off) Circuits

- Use the specified color (yellow in NFPA 79, orange in IEC 60204-1).
- Apply a warning label inside the enclosure, such as a notice that the panel contains circuits that remain energized when the main disconnect is off, with the source disconnect identified.
- Ensure that terminals and devices on these circuits are clearly identified at the device level.

#### Safety Circuits

- Where project or safety-system practice requires, use distinct wire color or marking for safety-related conductors (for example, emergency stop chains and safety interlocks).
- Maintain consistent identification between schematic, panel, and safety validation documentation.
- Avoid ambiguous markings that could result in wrong re-termination during maintenance.

#### Field Wiring and Interconnecting Cables

- Mark every cable at both ends with a unique cable tag.
- Mark each core inside the cable (by color, number, or label) in the junction box and the panel.
- Keep cable tags in the cable schedule and on the interconnection diagrams.
- Where cables from different sources enter the same enclosure, mark them clearly by source.

### Terminal Block Marking

- Mark every terminal point with the terminal strip name and number (for example, `X2:19`).
- Use end plates, group markers, and separators to identify sections of the terminal strip by voltage, function, or source.
- Use terminal color to indicate function where practical. Commonly used conventions (not universal) are shown below.

| Terminal Color | Typical Function |
| --- | --- |
| Grey or beige | Standard signal and control |
| Blue | Neutral (IEC) or 0 V / DC common |
| Green/yellow | Protective earth |
| Orange or red | Externally powered or special voltage (project-specific) |
| Black | Power or other phases |

- Mark fuse terminals and disconnect terminals clearly, including the fuse rating and type where space permits.
- Document the terminal plan with jumper and bridging details, and keep it consistent with the schematic.

### Documentation Linkage

The marking is only useful if documentation matches it. The following documents must be consistent with the physical wire numbers and colors:

| Document | Contents Linked to Marking |
| --- | --- |
| Schematic | Wire numbers on every conductor, device tags, terminal numbers. |
| Wire list | From and to device and terminal for each wire number, with size, color, and type. |
| Terminal plan | Terminal designation, wire number, destination, jumper details. |
| Cable schedule | Cable tag, type, core count, from and to, core assignments, length. |
| BOM | Marking sleeves, labels, and ferrules as components. |
| I/O list | Wire number, terminal, module channel, PLC address, tag. |
| As-built drawings | Final marked state reflecting field changes. |
| Panel label schedule | Nameplate and label text, material, and placement. |

#### Wire List Example

| Wire No. | Color | Size | From | To | Function |
| --- | --- | --- | --- | --- | --- |
| 214 | Blue | 18 AWG | `X2:19` | `A1-DI:2.8` | Conv3 jam sensor input |
| 215 | Blue | 18 AWG | `X2:20` | `A1-DI:2.9` | Conv3 overload input |
| 101 | Red | 16 AWG | `F2:2` | `K1:A1` | Control relay K1 coil, 120 V AC |
| 102 | White | 16 AWG | `K1:A2` | `X1:N` | Control neutral |
| PE1 | Green/yellow | 12 AWG | `X1:PE` | Panel ground bar | Protective bonding |

### Automated Wire Marker Generation

Marking data should be generated from the project database whenever possible to avoid transcription errors. The following script reads a wire list CSV and produces a marker print file with duplicate detection.

```python
import csv
from collections import Counter

# wire_list.csv columns: wire_no,color,size,from_pt,to_pt,function
with open("wire_list.csv", newline="", encoding="utf-8") as f:
    rows = list(csv.DictReader(f))

# Check for duplicate wire numbers (allowed only under node numbering)
counts = Counter(r["wire_no"].strip() for r in rows)
duplicates = {k: v for k, v in counts.items() if v > 1}
if duplicates:
    print("Note: repeated wire numbers (valid only for node numbering):")
    for k, v in sorted(duplicates.items()):
        print(f"  {k}: {v} wires")

# Create one marker record per wire end (2 markers per conductor)
with open("marker_print.csv", "w", newline="", encoding="utf-8") as out:
    writer = csv.writer(out)
    writer.writerow(["marker_text", "wire_end", "terminal", "color", "size"])
    for r in rows:
        writer.writerow([r["wire_no"].strip(), "A", r["from_pt"].strip(), r["color"], r["size"]])
        writer.writerow([r["wire_no"].strip(), "B", r["to_pt"].strip(), r["color"], r["size"]])

print(f"Generated {len(rows) * 2} markers for {len(rows)} wires")
```

**Output**

```text
Note: repeated wire numbers (valid only for node numbering):
  102: 3 wires
Generated 10 markers for 5 wires
```

*The output above depends on the contents of the input file. The counts shown are illustrative for a small example list.*

### Identification Consistency Check

A short audit script can compare the wire numbers on the schematic export with those on the wire list to catch drift between documents.

```python
import csv

def load_numbers(path, col):
    with open(path, newline="", encoding="utf-8") as f:
        return {row[col].strip() for row in csv.DictReader(f)}

schematic = load_numbers("schematic_export.csv", "wire_no")
wire_list = load_numbers("wire_list.csv", "wire_no")

print("On schematic, missing from wire list:", sorted(schematic - wire_list))
print("In wire list, missing from schematic:", sorted(wire_list - schematic))
```

**Output**

```text
On schematic, missing from wire list: []
In wire list, missing from schematic: ['215']
```

*Illustrative result. Wire 215 would need to be added to the schematic, or removed from the wire list if it was deleted from the design.*

### Visual Reference

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img" aria-label="Wire Color and Marking Example (svg_diagram)">
<title>Wire Color and Marking Example (svg_diagram)</title>
<rect x="0" y="0" width="780" height="360" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Wire Color and Marking Example (svg_diagram)</text>

<text x="40" y="62" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Terminal X2</text>

<text x="640" y="62" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">PLC DI Module</text>


<rect x="40" y="75" width="90" height="38" fill="#e8f1fa" stroke="#1f4e79" stroke-width="1.5" />
<text x="85" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">X2:19</text>
<rect x="40" y="125" width="90" height="38" fill="#e8f1fa" stroke="#1f4e79" stroke-width="1.5" />
<text x="85" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">X2:20</text>
<rect x="40" y="175" width="90" height="38" fill="#e8f1fa" stroke="#1f4e79" stroke-width="1.5" />
<text x="85" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">X2:21</text>

<rect x="640" y="75" width="100" height="38" fill="#e8f1fa" stroke="#1f4e79" stroke-width="1.5" />
<text x="690" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DI 2.8</text>
<rect x="640" y="125" width="100" height="38" fill="#e8f1fa" stroke="#1f4e79" stroke-width="1.5" />
<text x="690" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DI 2.9</text>
<rect x="640" y="175" width="100" height="38" fill="#e8f1fa" stroke="#1f4e79" stroke-width="1.5" />
<text x="690" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DI 2.10</text>

<line x1="130" y1="94" x2="640" y2="94" stroke="#1f5fbf" stroke-width="5" />
<line x1="130" y1="144" x2="640" y2="144" stroke="#1f5fbf" stroke-width="5" />
<line x1="130" y1="194" x2="640" y2="194" stroke="#1f5fbf" stroke-width="5" />

<rect x="150" y="82" width="50" height="24" fill="#ffffff" stroke="#111111" stroke-width="1.2" />
<text x="175" y="99" text-anchor="middle" font-family="Courier New, monospace" font-size="13" fill="#111111">214</text>
<rect x="570" y="82" width="50" height="24" fill="#ffffff" stroke="#111111" stroke-width="1.2" />
<text x="595" y="99" text-anchor="middle" font-family="Courier New, monospace" font-size="13" fill="#111111">214</text>
<rect x="150" y="132" width="50" height="24" fill="#ffffff" stroke="#111111" stroke-width="1.2" />
<text x="175" y="149" text-anchor="middle" font-family="Courier New, monospace" font-size="13" fill="#111111">215</text>
<rect x="570" y="132" width="50" height="24" fill="#ffffff" stroke="#111111" stroke-width="1.2" />
<text x="595" y="149" text-anchor="middle" font-family="Courier New, monospace" font-size="13" fill="#111111">215</text>
<rect x="150" y="182" width="50" height="24" fill="#ffffff" stroke="#111111" stroke-width="1.2" />
<text x="175" y="199" text-anchor="middle" font-family="Courier New, monospace" font-size="13" fill="#111111">216</text>
<rect x="570" y="182" width="50" height="24" fill="#ffffff" stroke="#111111" stroke-width="1.2" />
<text x="595" y="199" text-anchor="middle" font-family="Courier New, monospace" font-size="13" fill="#111111">216</text>

<text x="390" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">Blue wires (24 V DC control class) carry the same number at both ends.</text>

<text x="390" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">Color shows circuit class. The number identifies the individual conductor.</text>


<rect x="40" y="290" width="18" height="12" fill="#1f5fbf" />
<text x="66" y="300" font-family="Arial, sans-serif" font-size="12" fill="#111111">24 V DC control (NFPA 79 style)</text>
<rect x="300" y="290" width="18" height="12" fill="#ffffff" stroke="#111111" stroke-width="1.2" />
<text x="326" y="300" font-family="Arial, sans-serif" font-size="12" fill="#111111">Wire marker sleeve</text>
<text x="520" y="300" font-family="Arial, sans-serif" font-size="12" fill="#111111">Numbers shown are illustrative</text>
</svg>

### Installation and Workmanship Practices

- **Plan marking before wiring.** Obtain the final wire list and print markers before termination begins to avoid rework.
- **Match color to circuit class when pulling wire.** Pre-cut and pre-marked wire reduces mistakes.
- **Keep spare reels and marker stock organized** by color and size to prevent wrong-wire substitutions.
- **Do not substitute colors** without recording a deviation. If a substitute color is unavoidable, re-identify the conductor at all visible points with approved tape or sleeves, and record it on the drawings.
- **Terminate, then verify.** Check each conductor's number against the wire list before powering up.
- **Photograph complex areas** before closing the enclosure, as a record for future maintenance.
- **Update as-built drawings** if any marking or color deviates from the released design.
- **Replace damaged markers** when touched up during maintenance, and do not leave unmarked conductors after a repair.
- **Segregate and label** conductors of different voltage classes where they share a duct, especially externally powered circuits.

### Verification and Inspection

| Check | Method |
| --- | --- |
| Color compliance | Visual inspection of insulation colors against the specification, with attention to protective, neutral, and externally powered conductors. |
| Marker presence | Confirm markers at both ends of every conductor. |
| Marker accuracy | Compare printed marker text to the wire list. |
| Marker legibility and durability | Inspect for fading, smearing, or loosened sleeves. |
| Terminal marking | Compare terminal labels to the terminal plan. |
| Cable tags | Verify cable tag at both ends against the cable schedule. |
| Continuity (ring-out) | Confirm each numbered conductor connects the correct two points, using a meter or cable tester. |
| Protective conductor continuity | Confirm continuity and identification of all PE conductors. |
| Warning labels | Confirm that labels for externally powered circuits and hazardous voltages are present. |

Ring-out verification is the definitive check on marking accuracy. A visual check shows what a marker says but not whether the conductor actually goes where it claims.

### Common Pitfalls

- Treating color as sufficient identification and skipping wire numbers
- Marking only one end of a conductor
- Mismatch between the printed marker and the revised wire list after a design change
- Mixing NFPA and IEC color conventions in the same panel without documentation
- Using green/yellow insulation or sleeves for non-protective purposes
- Using white or gray insulation for ungrounded conductors without re-identification
- Failing to mark externally powered (yellow or orange) circuits and omitting the warning label
- Using markers rated below the panel's operating temperature, leading to fading or detachment
- Handwritten or adhesive markings in oily, hot, or abrasive locations
- Sleeves threaded after termination, or markers placed where they cannot be read
- Unmarked spare conductors or jumpers
- Using the same wire number for different electrical nodes by mistake
- Changing a wire during commissioning without updating the marker, the schematic, and the wire list
- Relying on memory for thermocouple colors, and mixing ANSI with IEC codes
- Not documenting the chosen numbering scheme and color convention in the drawing legend

**Key Points**

- Color communicates the *class* of a conductor, and marking communicates its *unique identity*. Reliable identification uses both.
- Common standards (NFPA 79, UL 508A, IEC 60204-1, NEC) define colors for power, control, neutral, protective, and externally powered conductors. They differ in several places, so confirm which applies.
- Green/yellow is reserved for protective conductors in IEC practice, and light blue is reserved for neutral. Do not reuse them.
- Externally powered circuits that stay live when the main disconnect is open use a distinct color (yellow in NFPA 79, orange in IEC 60204-1) and require warning labeling.
- Choose a numbering method (node, from-to, sequential, zone, or function-based), apply it uniformly, and document it.
- Mark both ends of every conductor, cable, terminal, and device, with durable materials rated for the environment.
- Generate markers from the wire list database to avoid transcription errors.
- Verify with visual inspection and ring-out testing, and update as-built records for any deviation.
- Standards, editions, and customer specifications vary. The governing specification takes precedence over the general conventions here.

**Conclusion**

Color codes and wire marking convert a bundle of identical-looking conductors into a documented, navigable, and safe system. Color provides immediate recognition of the conductor's role, while a disciplined numbering system and durable markers provide exact identity that links the field wiring to the schematic, wire list, terminal plan, and PLC I/O database. A project that selects a governing standard early, applies one numbering scheme consistently, prints markers from the controlled wire list, and verifies by ring-out testing will achieve fast troubleshooting, safer maintenance, and an accurate as-built record for the life of the installation.

**Related Topics**

- Wire types and sizing
- Wire routing, wire duct layout, and segregation of power and signal wiring
- Terminal blocks, jumpering, and terminal plan development
- Reference designation systems (IEC 81346) and device tagging
- Wire lists, cable schedules, and interconnection diagrams
- Panel labeling, nameplates, and warning labels
- I/O list development and I/O checkout procedures
- Grounding and bonding systems for safety and EMC
- Shielded cable identification and shield termination practice
- Thermocouple and RTD wiring identification
- As-built documentation and revision control
- Wire marking and label printing systems and CAD-driven marker generation
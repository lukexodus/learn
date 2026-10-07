## Wire Numbering and Panel Documentation Standards


Wire numbering and panel documentation are the systems that let anyone (a panel builder, commissioning technician, maintenance electrician, or inspector) trace a conductor from source to destination, identify every component, and understand the design without guesswork. Even a perfectly designed and built PLC control panel becomes a maintenance liability if conductors are unlabeled, drawings disagree with the as-built wiring, or reference designators are inconsistent. This reference covers wire numbering schemes, reference designators, label and marking practices, drawing sets, cross-referencing, I/O documentation, revision control, and the standards that govern these practices.

*Requirements vary by region, industry, and company. This reference reflects general industry practice drawn from standards such as IEC 81346, IEC 61346, IEC 60204-1, IEC 61082, IEC 62023, ANSI/IEEE 315, ANSI Y32.2, NFPA 79, NFPA 70 (NEC), and UL 508A. Where a customer specification or governing standard differs, it takes precedence, and practices may vary by organization.*

---

### Purpose and Value of Systematic Identification

#### Why Numbering and Documentation Matter

1. **Troubleshooting speed**: a technician can locate both ends of a wire and its place in the circuit without ringing out conductors.
2. **Safety**: correct identification of circuits during lockout/tagout, and of conductor function (for example, distinguishing a control circuit that remains energized from an external source after the main disconnect is open).
3. **Compliance**: codes and standards require identification of conductors, devices, and disconnecting means.
4. **Maintainability and modification**: consistent documentation makes changes safer and faster.
5. **Quality assurance**: builders can verify wiring against a from/to list during inspection and testing.
6. **Lifecycle value**: accurate as-built documentation reduces downtime over the equipment's life.

#### Core Principle

Every conductor, device, terminal, and cable must be **uniquely and consistently identified**, and that identification must **match across every representation**: the schematic, the layout drawing, the bill of materials, the wire list, the I/O list, and the physical labels.

**Key Points**

- A wire number is only useful if it is unique within its defined scope, permanent, and identical at both ends.
- The physical label, the schematic, and the wire list must agree; a mismatch is worse than no label because it misleads.
- Consistency of the scheme matters more than which scheme is chosen.

---

### Wire Numbering Fundamentals

#### The Electrical Node (Common Point) Rule

The most widely used approach assigns a wire number to an **electrical node**: a set of connection points that are at the same electrical potential (connected together without passing through a component that changes the circuit, such as a load, contact, or switching device).

**Rule:** All conductors that are electrically common share the same wire number. When a conductor passes through a device that alters the circuit (a contact opening and closing, a coil, a resistor, a fuse, a switch, a PLC I/O point), the number changes on the other side.

$$\text{Number of unique wire numbers} \approx \text{Number of distinct electrical nodes}$$

**Example:** A 24 VDC positive rail feeds five sensors through terminal blocks. Every conductor that is directly and permanently connected to the 24 VDC positive node carries the same number, for example `101`. The output of a PLC digital input point, which is separated from the rail by a closed pushbutton contact, is a different node and receives a different number, for example `205`.

```mermaid
flowchart LR
    A["24V+ Rail (Wire 101)"] --> B["Pushbutton S1 contact"]
    B --> C["Wire 205 (node after contact)"]
    C --> D["PLC DI Point 0 (I:1/0)"]
    A --> E["Sensor B1 supply (Wire 101)"]
    F["0V Rail (Wire 102)"] --> G["Sensor B1 common (Wire 102)"]
```

#### Numbering Scheme Types

| Scheme | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| **Sequential (consecutive)** | Numbers assigned in order: 1, 2, 3, ... | Simple; short labels | Number carries no location or function information; harder to trace |
| **Sequential by circuit or sheet** | Numbering blocks reserved for each schematic sheet or circuit | Groups numbers by drawing; easier to find on the drawing set | Requires planning of ranges; changes can exhaust ranges |
| **Zone / sheet-and-line based** | Number includes the drawing sheet and line or column, for example `3-12` | Number itself locates the wire on the drawings | Renumbering needed if drawings are restructured |
| **Function-based (voltage or signal type prefix)** | Prefix identifies circuit function, for example `L1`, `24V`, `AI` | Immediate recognition of function | Prefixes must be consistently defined and documented |
| **Terminal-based (from/to, "destination" numbering)** | Wire label shows the terminal or device at the other end | Reveals destination directly | Different label at each end, so it is not a single wire number; requires strict discipline |
| **Hybrid (prefix + sequence)** | Combines function, location, and sequence, for example `24V-101` | Balanced information and uniqueness | Longer labels; needs a written convention |

**Common convention:** use a **single unique number per electrical node**, with **numbering ranges reserved by function or sheet** (for example, 100 to 199 for 24 VDC control, 200 to 299 for PLC inputs, 300 to 399 for PLC outputs, 400 to 499 for AC control). [Inference: specific ranges are a company or project decision, not a universal standard.]

#### Example Numbering Convention

| Range or Prefix | Circuit Function |
| --- | --- |
| `L1`, `L2`, `L3` (or per local standard) | Three-phase line power |
| `N` | Neutral (grounded conductor) |
| `PE` | Protective earth (grounding conductor) |
| `1xx` | 24 VDC positive and distribution |
| `2xx` | 0 VDC (common) and DC returns |
| `3xx` | PLC discrete inputs |
| `4xx` | PLC discrete outputs |
| `5xx` | Analog signals |
| `6xx` | 120 VAC control |
| `7xx` | Motor starter and drive control circuits |
| `9xx` | Safety and emergency stop circuits |

[Inference: this table is an illustrative convention, not a mandated standard; adopt a documented convention per project or company.]

#### Rules for Assigning Wire Numbers

1. **One number per node**: all conductors at the same electrical potential share one number.
2. **Number changes across any device** that modifies the circuit (contact, coil, fuse, resistor, PLC point, terminal block that is a disconnect or has a component).
3. **Terminal blocks (plain feed-through) do not change the number**: a wire entering and leaving a plain terminal carries the same number on both sides.
4. **Numbers are unique per project or per panel** within the defined scope, and never reused for a different node in the same scope.
5. **Do not use characters that can be confused**, such as the letters `O` and `I` with the digits `0` and `1`, or `S` with `5`, unless the font and convention remove ambiguity.
6. **Use shorter labels where possible** to fit the wire marker size, but never sacrifice uniqueness.
7. **Keep a master wire number register** for the project so numbers are not duplicated.
8. **Reserve blocks of spare numbers** for future additions.
9. **Identify special circuits distinctly**, such as safety circuits, external power sources that remain energized when the panel disconnect is open, and intrinsically safe circuits, in line with the governing standard.

#### Handling Special Situations

**Multi-conductor cables.** Each core is identified within the cable (by core color or number). The cable itself receives a **cable number**, and each core is documented in a cable schedule that maps core number or color to wire number and terminal.

**Jumpers and bridges.** Bridges between adjacent terminals (jumper bars) belong to the same node and carry the same number; document them so that they are not overlooked.

**Splices.** Where splicing is permitted, all conductors in the splice share the same number.

**Spare conductors.** Label spare cores in multi-conductor cables (for example, `SPARE-1`) and terminate or insulate them safely.

**Field wiring versus panel wiring.** Field-side and panel-side conductors of the same node commonly retain the same number where a plain terminal joins them; when an intermediate device (for example, a junction box with a component) is involved, treat it as a new node.

**Numbering across multiple panels.** Add a panel or location prefix, for example `P1-101`, so that numbers remain unique across the whole system.

---

### Reference Designators (Device Tags)

#### Purpose

A reference designator (also called a device tag, component tag, or item designation) uniquely identifies each **component** in the panel (contactor, relay, breaker, PLC module), distinct from the wire numbers that identify **conductors**.

#### Common Letter Codes

Letter codes classify component type. Two families are in common use:

- **ANSI/IEEE 315 and ANSI Y32.2 (North American practice)**: letter designations such as `CR` for control relay, `M` for motor starter or contactor, `CB` for circuit breaker.
- **IEC 81346 (and the older IEC 61346 / IEC 60750)**: letter codes classified by function or purpose of the object, such as `K` for relays and contactors, `Q` for switching devices in power circuits, `F` for protective devices, `S` for switches, `H` for indicating lamps, `M` for motors.

Common designator examples (verify against the chosen standard and project convention):

| Component | Typical ANSI-Style Designator | Typical IEC-Style Designator |
| --- | --- | --- |
| Control relay | `CR1` | `K1` |
| Motor contactor / starter | `M1` or `MS1` | `Q1` or `K1` (per convention) |
| Overload relay | `OL1` | `F1` (thermal overload) |
| Circuit breaker | `CB1` | `Q1` or `F1` (per function) |
| Fuse | `FU1` | `F1` |
| Control transformer | `TR1` or `T1` | `T1` |
| Power supply | `PS1` | `G1` |
| Pushbutton | `PB1` | `S1` |
| Selector switch | `SS1` | `S2` |
| Pilot light | `PL1` or `LT1` | `H1` |
| Emergency stop | `ES1` | `S3` (E-stop) |
| Limit switch | `LS1` | `S4` or `B1` (position sensor) |
| Proximity/photoelectric sensor | `PX1` or `PE1` | `B1` |
| Solenoid valve | `SOL1` or `SV1` | `Y1` |
| PLC | `PLC1` | `A1` |
| Terminal block | `TB1` or `X1` | `X1` |
| Motor | `MTR1` | `M1` |
| Variable frequency drive | `VFD1` | `U1` or `T1` |

[Unverified: letter code assignments differ between editions and standards; confirm against the standard the project follows, and document the convention in the drawing set.]

#### Structured Designations (IEC 81346 Style)

IEC 81346 permits a structured designation built from **aspects** identified by prefix symbols:

| Prefix | Aspect | Meaning |
| --- | --- | --- |
| `=` | Function aspect | What the object does within the system |
| `-` | Product aspect | The physical component |
| `+` | Location aspect | Where the object is located |

**Example:** `=WATER+CAB1-K3` reads as function `WATER`, location `CAB1` (cabinet 1), product `K3` (relay 3). [Unverified: exact syntax and prefix usage depend on the edition of IEC 81346 and the project convention.]

#### Rules for Reference Designators

1. **Unique within scope**: no two components in the same project share a designator.
2. **Consistent across all documents**: schematic, layout, BOM, and physical label.
3. **Sequential numbering by type**: `CR1`, `CR2`, `CR3` ... with numbering that follows drawing sheet or panel order where practical.
4. **Related devices share a base number**: for example, contactor `M1` with its overload `OL1` and its motor `MTR1`, to show association.
5. **Contacts inherit the coil designator**: each contact of a relay is labeled with its coil's designator (for example, `CR5` contacts appear as `CR5` on the schematic), with contact numbering or a cross-reference to the coil location.
6. **Locate the label near the component**, not on a removable cover.

---

### Terminal Numbering and Terminal Block Identification

#### Terminal Strip Identification

Each terminal strip receives a designator (for example, `TB1`, `X1`, `XT2`), and each terminal on it receives a number. The identity of a specific connection point is the strip designator plus the terminal number, for example `X1:14`.

#### Terminal Numbering Practices

- Number terminals **sequentially** along the strip in physical order.
- Use **group markers** or separators to divide power, control, analog, and communication groups on the same strip.
- Place **ground (PE) terminals** in a distinct, color-coded group.
- Reserve **spare terminals** at the end of each group.
- Mark **jumper bar** groupings and **fuse/disconnect terminals** so that they are recognizable.
- Ensure **terminal labels face the wiring side** and remain legible after wiring.

#### Device Terminal Markings

Component manufacturers mark terminals with standardized designations. Common IEC-style contactor and relay terminal markings:

| Marking | Meaning |
| --- | --- |
| `A1`, `A2` | Coil terminals |
| `1/L1`, `3/L2`, `5/L3` | Main power contact inputs (line side) |
| `2/T1`, `4/T2`, `6/T3` | Main power contact outputs (load side) |
| `13-14` | Normally open (NO) auxiliary contact (function digits 3 and 4) |
| `21-22` | Normally closed (NC) auxiliary contact (function digits 1 and 2) |
| `95-96` | Overload relay normally closed contact |
| `97-98` | Overload relay normally open contact |

The two-digit auxiliary contact marking follows a convention in which the first digit is the **sequence (position) number** of the contact within the device and the second digit is the **function digit** (1-2 for NC, 3-4 for NO). [Unverified: verify the manufacturer's marking, since some devices vary.]

---

### Wire and Cable Marking Methods

#### Marker Types

| Marker Type | Description | Best For |
| --- | --- | --- |
| **Heat-shrink sleeves (printed)** | Printed tubing shrunk over the conductor | Permanent, durable labels; harsh environments |
| **Pre-printed slip-on sleeves** | Sleeves printed with numbers, slid on before termination | Fast, low cost; can shift or fall off if not secured |
| **Self-laminating wrap-around labels** | Printed label wraps around the wire and self-laminates over the printed area | Field labeling and cables; good durability |
| **Snap-on / clip-on markers** | Clip-on numbered sleeves | Quick modifications; less permanent |
| **Flag labels** | Label folded to form a flag extending from the cable | Small-diameter cables, easy visibility |
| **Cable ties with marker tags** | Tag attached with a tie | Larger cables and bundles |
| **Ferrule-integrated marking** | Some marking systems combine ferrule and marker | Compact terminations |
| **Pre-printed wire (marked at the factory)** | Wire supplied with printed numbers along its length | Repeated runs; automated production |
| **Engraved or printed panel labels (adhesive or rivet-on)** | Plates for devices and terminal strips | Device tags and nameplates |

#### Marking Best Practices

1. **Label both ends** of every conductor with the same wire number.
2. **Place the marker close to the termination**, typically within 25 mm to 50 mm (1 in to 2 in), so that it can be read without moving the wire. [Unverified: distance guidance varies by company standard.]
3. **Orient the text consistently**, generally readable from the wiring side, and consistently across the panel.
4. **Use markers rated for the environment**: temperature, oil, chemicals, UV, and moisture. Markers that fade or fall off defeat the purpose.
5. **Use a printer designed for the marker material** (thermal transfer printers are common), and verify that the print resists smudging and solvents.
6. **Do not handwrite** wire numbers on tape as a permanent solution.
7. **Match font size to the wire size**, and choose typefaces that avoid ambiguity between similar characters.
8. **Apply the marker before terminating** where using sleeves that must be slid on from the end.
9. **Label cables at both ends and at any pass-through** (for example, junction boxes), with cable numbers that match the cable schedule.
10. **Verify** labels against the wire list during inspection.

#### Label Content for Field Cables

A typical field cable label carries:

- Cable number (unique)
- From and to location or device designators
- Core identification where multi-conductor

**Example:** `C-105 FROM: X1 (PNL1) TO: B12 (Tank 2)`.

---

### The Drawing Set

#### Typical Contents

| Drawing | Purpose |
| --- | --- |
| **Cover sheet and title block** | Project identification, drawing list, revision history |
| **Index / drawing list** | Table of every sheet with number, title, and revision |
| **Legend and symbol list** | Symbol definitions, abbreviations, designator conventions, and wire numbering convention |
| **One-line (single-line) diagram** | Overview of power distribution from source to major loads |
| **Power schematics** | Detailed power circuits: incoming supply, disconnects, protective devices, motor circuits |
| **Control schematics (ladder diagrams)** | Detailed control circuits with rails, rungs, contacts, coils, and wire numbers |
| **PLC I/O drawings** | Each I/O module, its channels, their addresses, field devices, and wire numbers |
| **Network and communication diagrams** | Topology, addressing, and cabling for Ethernet and fieldbus |
| **Panel layout (backplane and door)** | Physical arrangement with dimensions and reference designators |
| **Enclosure and mechanical drawings** | Cutouts, gland plate, mounting details |
| **Terminal strip drawings** | Terminal-by-terminal connection detail for each strip |
| **Wire list (from/to)** | Point-to-point conductor schedule |
| **Cable schedule** | Field cable numbers, types, lengths, and endpoints |
| **Bill of materials (BOM)** | Part numbers, quantities, manufacturers, ratings |
| **Nameplate and label schedule** | Text, sizes, and locations of nameplates and labels |
| **Interlock and interconnect diagrams** | Connections between panels, machines, and external systems |

#### Schematic Drawing Conventions

1. **Ladder layout**: power rails at left and right (or top and bottom for horizontal), with rungs between them, read left-to-right and top-to-bottom.
2. **Logical flow**: inputs and control devices on the left of the rung, and output devices (coils, lamps) on the right of the rung.
3. **Standard symbols**: use IEC 60617 or ANSI/IEEE 315 symbols consistently, with a legend for any project-specific symbols.
4. **Wire numbers on every conductor**, placed close to the wire on the drawing and consistent with the physical label.
5. **Reference designators on every device**, with terminal marks where relevant.
6. **Sheet-and-line (or zone) references** for cross-referencing.
7. **Signal flow notes and functional descriptions** for complex circuits.
8. **Shield and ground representation**, including where shields terminate and where they are left open.
9. **Title block** with project name, drawing title, drawing number, sheet number, date, drafter, checker, and revision.

#### Ladder Diagram Example (Text Representation)

```plaintext
   L1 (24V+ = 101)                                            L2 (0V = 102)
|                                                              |
|  S1 (Stop, NC)   S2 (Start, NO)    K1 (Coil)                 |
     +---[ 101 ]--/ /---[ 103 ]--] [---[ 104 ]--( K1 )--[ 102 ]-----+
|                       |                                      |
|                  K1 (13-14 seal-in)                          |
|                  [ 103 ]--] [---[ 104 ]                      |
|                                                              |
```

The number changes across each device (`101` to `103` to `104`), and returns to the `102` rail after the coil, illustrating the node rule.

#### Cross-Referencing

Cross-references let the reader jump between related parts of the drawing set.

- **Coil-to-contact cross-reference**: beneath each relay or contactor coil, list the sheet and line number of every contact belonging to it. On each contact, note the coil's location.
- **Wire continuation references**: when a wire continues on another sheet, mark the exit with a **destination reference** (the sheet and line where it continues) and the entry with a **source reference**.
- **Terminal cross-references**: link terminal strip drawings to the schematic sheet where the terminal appears.
- **I/O cross-references**: link PLC addresses to the schematic location of the field device.

**Sheet-and-line notation example:** `3/12` denotes sheet 3, line (rung) 12; or `3.C4` denotes sheet 3, zone column C row 4. [Unverified: notation varies by CAD tool and company standard.]

---

### PLC I/O Documentation

#### The I/O List

The I/O list maps each PLC channel to its field device, wire, terminal, and function. It is the bridge between the physical panel and the PLC program.

| Field | Description | Example |
| --- | --- | --- |
| **Rack / slot / channel** | Physical location of the I/O point | Rack 0, Slot 3, Ch 5 |
| **PLC address or tag** | Symbolic and absolute address | `%IX0.5` or `Tank1_HighLevel` |
| **I/O type** | DI, DO, AI, AO, and signal characteristics | DI, 24 VDC sinking |
| **Field device tag** | Instrument or device reference designator | `LSH-101` |
| **Description** | Function in plain language | Tank 1 high-level switch |
| **Wire number** | Conductor identification | `305` |
| **Terminal** | Terminal block and point | `X2:17` |
| **Cable number / core** | Field cable and conductor | `C-105 / Core 3` |
| **Signal range / scaling** | For analog signals | 4-20 mA = 0-100% |
| **Normally open/closed state, alarm limits, notes** | Operating characteristics | NC, alarm on open |

#### PLC I/O Module Drawings

For each I/O module, a drawing typically shows:

- The module part number and location (rack, slot).
- Each channel with its **address**, **wire number**, **terminal number**, and **connected device**.
- Field power sources and commons, and how they are fused.
- Grounding and shield connections for analog and high-speed modules.
- Notes on jumpers, DIP switches, and configuration.

#### Consistent Naming Between Panel and Program

The PLC program's tag names and comments should **match** the I/O list and drawing descriptions. A tag such as `Tank1_HighLevel` in the program should correspond to the same device tag and description in the schematic. This consistency lets a technician move between the drawing, the panel, and the code without ambiguity.

```mermaid
flowchart LR
    A["Field Device (tag LSH-101)"] -->|"Cable C-105, Core 3"| B["Terminal X2:17"]
    B -->|"Wire 305"| C["PLC Input Module Slot 3, Ch 5"]
    C --> D["PLC Tag: Tank1_HighLevel (%IX0.5)"]
    D --> E["Program Logic"]
```

**Example: Structured Text Tag Naming with Traceability Comments**

```plaintext
// IEC 61131-3 Structured Text
// Tag declarations with traceability to the I/O list and drawings
VAR
    Tank1_HighLevel AT %IX0.5 : BOOL;  // LSH-101, Wire 305, X2:17, Dwg E-12 line 4
    Pump1_Run       AT %QX0.2 : BOOL;  // K5 coil, Wire 412, X3:6, Dwg E-15 line 7
END_VAR

IF Tank1_HighLevel THEN
    Pump1_Run := FALSE;   // Stop fill pump on high level
END_IF
```

Embedding drawing and wire references in tag comments supports traceability, though it creates a maintenance obligation to keep comments synchronized when wiring changes.

---

### Wire List (From/To) and Cable Schedule

#### Wire List

The wire list enumerates every conductor with its endpoints. Builders use it to wire the panel, and inspectors use it to verify continuity.

| Wire No. | From (Device:Terminal) | To (Device:Terminal) | Wire Type / Size | Color | Length (est.) | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| 101 | PS1:+V | X1:1 | MTW 18 AWG | Blue | 300 mm | 24 VDC positive |
| 101 | X1:1 | F3:1 | MTW 18 AWG | Blue | 150 mm | Fused supply |
| 102 | PS1:-V | X1:2 | MTW 18 AWG | White/Blue | 300 mm | 0 VDC |
| 305 | X2:17 | A1:DI-0.5 | MTW 20 AWG | Blue | 250 mm | Tank 1 high level |

[Unverified: the wire types, sizes, and colors shown are illustrative; use those required by the design and applicable standards.]

**Note that wire number 101 appears on multiple rows**, because it identifies a node with multiple connections, and each row represents one physical conductor segment.

Wire lists are usually **generated automatically by electrical CAD software** (for example, EPLAN, AutoCAD Electrical, SolidWorks Electrical, or similar tools) from the schematic database, which reduces transcription errors.

#### Cable Schedule

| Cable No. | Type | Cores | From | To | Length | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| C-105 | Shielded 3-core, 18 AWG | 3 | PNL1 X2:15-17 | Tank 2 junction box JB4 | 45 m | Level switch |
| C-110 | Shielded twisted pair, 2-core | 2 | PNL1 X3:1-2 | Transmitter PT-201 | 60 m | 4-20 mA loop |
| C-120 | Industrial Ethernet (Cat 5e/6, shielded) | 4 pair | PNL1 SW1 | PNL2 SW2 | 80 m | Backbone link |

Each cable's individual cores are then listed in the wire list or a separate core schedule, with core color or number mapped to wire number and terminal.

---

### Revision Control and As-Built Documentation

#### Drawing Revision Practices

1. **Revision letters or numbers** appear in the title block of every sheet, with a revision table describing each change, the date, and the person responsible.
2. **Revision clouds or markers** on the drawing highlight changed areas.
3. **Approval and checking**: drawings are checked and approved before release for fabrication.
4. **Version control**: maintain a controlled repository (a document management system or version-controlled files) so that only current revisions are used for build and maintenance.
5. **Change management**: every field modification triggers a documentation update, ideally through a formal management-of-change process.

#### As-Built Documentation

**As-built drawings** record the panel as it was actually built and commissioned, including any field changes. Practical requirements:

- **Red-line markups** during construction and commissioning capture deviations.
- The drawing set is **updated to reflect the red-lines** before final handover.
- The wire list, I/O list, and BOM are **reconciled** with the final installation.
- **Final PLC program backup** and configuration files are archived alongside the drawings, with matching revision references.
- **Handover package** includes drawings in both PDF and native/editable formats when contractually required.

**Key Points**

- Documentation that is not updated after modifications quickly becomes a hazard rather than an aid.
- Tie the drawing revision to the PLC program version and to the commissioning date so the whole system state is reproducible.
- Store a copy of the as-built documentation inside or near the panel (for example, in a document pocket), plus a controlled electronic copy.

---

### Labeling for Safety and Compliance

Identification requirements originate in codes and standards. Typical items:

| Requirement | Description |
| --- | --- |
| **Disconnecting means identification** | The main disconnect must be clearly labeled with its function |
| **Circuit and device identification** | Branch circuits, protective devices, and control devices are identified so that their purpose is clear (per NEC and NFPA 79 principles) |
| **Nameplate data** | For UL 508A panels: manufacturer name, supply voltage, phase, frequency, full-load current, largest motor or load, SCCR, enclosure type, and wiring diagram number or reference |
| **Warning labels** | Hazardous voltage, arc flash (per NFPA 70E labeling), multiple sources of power, and hot surfaces |
| **Circuits energized from external sources** | Identified distinctly (for example, by wire color under the applicable standard, and by a warning label) so that personnel know they may remain live when the main disconnect is off |
| **Grounding and bonding identification** | PE conductors are identified by the required color (green or green/yellow) and marked terminals |
| **Wiring diagram availability** | The diagram number on the nameplate should identify the drawing set, and a copy is commonly kept with the equipment |
| **Machine and equipment ID** | Serial numbers and asset tags for lifecycle traceability |

[Unverified: exact requirements differ by standard and jurisdiction; consult the governing code and the authority having jurisdiction.]

---

### Standards Reference

| Standard | Scope Relevant to Identification and Documentation |
| --- | --- |
| **IEC 60204-1** | Electrical equipment of machines: requirements for conductor identification, technical documentation, and marking |
| **IEC 61082-1** | Preparation of documents used in electrotechnology: rules for diagrams, charts, and tables |
| **IEC 81346-1, -2** (supersedes IEC 61346) | Structuring principles and reference designations for industrial systems |
| **IEC 60617** | Graphical symbols for diagrams |
| **IEC 62023** | Structuring of technical information and documentation |
| **IEC 60445** | Identification of equipment terminals and conductor terminations (including terminal marking) |
| **IEC 60446** | Identification of conductors by colors or numerals |
| **ANSI/IEEE 315 (and ANSI Y32.2)** | Graphic symbols for electrical and electronics diagrams |
| **ANSI/IEEE 200 (formerly ANSI Y32.16)** | Reference designations and letter codes for electrical and electronics parts and equipment |
| **NFPA 79** | Electrical standard for industrial machinery: identification, documentation, and marking requirements |
| **NFPA 70 (NEC)** | Installation requirements, including identification and marking provisions |
| **UL 508A** | Industrial control panels: nameplate, marking, wiring diagram, and documentation requirements |
| **ISA-5.1** | Instrumentation symbols and identification (instrument tags, such as `LSH-101`) |
| **ISO 7200 / drawing standards** | Title block and document header data |

[Unverified: standard numbers, titles, and editions change; verify the current edition and applicability before relying on any clause.]

---

### Electrical CAD and Documentation Tools

Modern panel documentation is typically produced with **electrical CAD (ECAD)** software that maintains a single project database from which schematics, wire lists, terminal diagrams, BOMs, and labels are generated.

| Capability | Benefit |
| --- | --- |
| **Database-driven design** | A change to a device or wire updates all related documents |
| **Automatic wire numbering** | Assigns numbers by the node rule, with configurable formats |
| **Automatic cross-referencing** | Generates coil/contact and wire continuation references |
| **Report generation** | Wire lists, terminal plans, cable schedules, BOM, and I/O lists produced directly |
| **Symbol libraries and manufacturer part data** | Accurate symbols and parts with consistent data |
| **Label export** | Data exported to marker printers for wire sleeves and device labels |
| **Layout integration** | Links schematic devices to physical panel layout and 3D models |
| **Design rule checks** | Detect duplicate designators, unconnected terminals, and numbering conflicts |

Examples of tools in the field include EPLAN Electric P8, AutoCAD Electrical, SolidWorks Electrical, and SEE Electrical, among others. [Unverified: product capabilities and names change between releases; consult vendor documentation.]

**Workflow with ECAD:**

```mermaid
flowchart TD
    A[Define standards: symbols, designators, numbering convention] --> B[Draw schematics in ECAD with library parts]
    B --> C[Auto-assign wire numbers and cross-references]
    C --> D[Generate reports: wire list, terminal plan, BOM, I/O list]
    D --> E[Export label data to marker printer]
    E --> F[Panel build and labeling from reports]
    F --> G[Inspection against wire list and drawings]
    G --> H[Update database for as-built changes]
    H --> I[Issue final as-built documentation]
```

---

### Worked Example: Numbering a Motor Start/Stop Circuit

**Scenario:** A 24 VDC control circuit for a simple motor starter uses a Stop pushbutton (NC), a Start pushbutton (NO), a contactor coil `K1` with a seal-in auxiliary contact, and an overload contact `F2`.

**Step 1: Define the rails.**

- 24 VDC positive rail: wire `101`
- 0 VDC rail: wire `102`

**Step 2: Apply the node rule across each device.**

| Segment | Wire No. | Reasoning |
| --- | --- | --- |
| 24 VDC positive to Stop pushbutton `S1` (NC) input | `101` | Same node as the positive rail |
| Stop pushbutton `S1` output to Start pushbutton `S2` input and seal-in contact `K1:13` | `103` | New node after passing through `S1` |
| Start pushbutton `S2` output and seal-in contact `K1:14` to overload contact `F2:95` | `104` | New node after passing through `S2`/`K1` |
| Overload contact `F2:96` to contactor coil `K1:A1` | `105` | New node after passing through `F2` |
| Contactor coil `K1:A2` to 0 VDC rail | `102` | Same node as the 0 VDC rail |

**Step 3: Record the wire list entries.**

| Wire No. | From | To |
| --- | --- | --- |
| 101 | PS1:+V | S1:1 |
| 103 | S1:2 | S2:3 |
| 103 | S2:3 | K1:13 |
| 104 | S2:4 | F2:95 |
| 104 | K1:14 | F2:95 |
| 105 | F2:96 | K1:A1 |
| 102 | K1:A2 | PS1:-V |

**Step 4: Label and cross-reference.**

- Each conductor is marked with its number at both ends.
- On the schematic, the `K1` coil shows a cross-reference to the sheet and line of its contacts (`K1:13-14` seal-in, and the power contacts on the motor circuit sheet).
- The I/O list, if this circuit were PLC-controlled instead, would map `S1`, `S2`, and `F2` to input addresses and `K1` to an output address.

**Output**

Any technician can trace wire `103` from the Stop pushbutton output to both the Start pushbutton and the seal-in contact, confirming that the seal-in circuit bypasses the Start pushbutton once `K1` energizes. [Inference: the exact terminal markings depend on the actual components selected; confirm against the manufacturer's data.]

---

### Common Mistakes and How to Avoid Them

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Duplicate wire numbers on different nodes | Confusion, incorrect wiring, difficult troubleshooting | Maintain a master register; use ECAD design rule checks |
| Same node with different numbers at different points | Wire appears to be two circuits; extra effort tracing | Apply the node rule strictly |
| Number changes at plain terminal blocks | Unnecessary complexity, mismatched labels | Keep the same number across plain feed-through terminals |
| Labels that differ from the drawing | Misleading identification during maintenance | Print labels from the same database as the drawings |
| Handwritten or fading labels | Illegible identification over time | Use durable printed markers rated for the environment |
| Labels placed where they cannot be read | Slow troubleshooting | Place markers near terminations, oriented for visibility |
| Inconsistent designator conventions | Confusion between drawings and hardware | Document the convention on the legend sheet |
| Drawings not updated after field changes | As-built diverges from the drawings; safety hazard | Enforce red-line and update procedures; management of change |
| Not labeling spare conductors and terminals | Hidden or forgotten live conductors | Label and safely terminate or insulate all spares |
| Ambiguous characters (0/O, 1/I) in numbers | Misreading | Adopt a numbering convention that avoids the ambiguity |
| PLC tag names unrelated to drawing descriptions | Difficult correlation between code and hardware | Align tag naming with the I/O list and device tags |
| No cross-references between sheets | Time-consuming navigation of the drawing set | Use automated cross-references and continuation markers |

---

### Best Practices Checklist

**Numbering**

- Adopt and document a single numbering convention before drawing begins.
- Assign one number per electrical node; change the number across any device that alters the circuit.
- Keep numbers unique within the defined scope, and reserve spare ranges.
- Avoid characters that can be confused.

**Designators and Terminals**

- Use standardized letter codes (per ANSI/IEEE or IEC) and document them on the legend.
- Keep designators unique and consistent across schematic, layout, BOM, and labels.
- Number terminals sequentially, group by function, and reserve spares.

**Marking**

- Label both ends of every conductor with durable, environment-rated markers.
- Place labels close to terminations and consistently oriented.
- Print labels from the design database rather than retyping.

**Documentation**

- Produce a complete drawing set: schematics, layouts, terminal drawings, wire list, cable schedule, I/O list, BOM, and nameplate schedule.
- Cross-reference coils and contacts, wire continuations, and I/O points.
- Align PLC tag names and comments with the I/O list and device tags.

**Control and Compliance**

- Control revisions with titled blocks, revision tables, and approvals.
- Update drawings for every field change and deliver as-built documentation.
- Follow the governing standards (IEC 60204-1, NFPA 79, UL 508A, and customer specifications).
- Keep a current copy of the drawings with the equipment, and a controlled electronic archive.

**Conclusion**

Wire numbering and panel documentation turn a physical assembly of components and conductors into a system that people can build, verify, operate, and modify safely. The core ideas are straightforward: identify every conductor by electrical node, identify every component with a unique and consistent designator, mark everything durably and readably, and keep the drawings, lists, labels, and PLC program synchronized through disciplined revision control. The specific numbering scheme and standards matter less than applying a documented convention consistently and keeping the documentation accurate throughout the equipment's life. Because requirements differ by region, industry, and customer, treat the conventions here as general guidance and defer to the governing standards and project specifications.

---

**Related Topics**

- Electrical CAD (ECAD) workflows and database-driven design (EPLAN, AutoCAD Electrical, SolidWorks Electrical)
- IEC 81346 reference designation system in depth
- Ladder diagram and schematic drawing conventions (IEC 60617 and ANSI/IEEE 315 symbols)
- PLC I/O list development and tag-naming standards
- Cable schedules, field wiring, and instrumentation loop diagrams (ISA-5.1)
- UL 508A nameplate, SCCR marking, and panel shop compliance
- Management of change and document control systems
- Label printing systems and marker materials for harsh environments
- Commissioning documentation: checkout sheets, punch lists, and as-built reconciliation
- Network documentation: IP addressing schemes, topology diagrams, and switch configuration records
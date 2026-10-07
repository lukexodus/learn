## Documentation Standards: P&IDs, I/O Lists, and Wiring Diagrams


### Overview

PLC projects depend on a controlled set of engineering documents that describe the process, the signals, and the physical wiring. Three of the most important are:

- **P&ID (Piping and Instrumentation Diagram):** A schematic showing process equipment, piping, valves, instruments, and the control loops that connect them. It defines *what is being controlled and measured*.
- **I/O list (Input/Output list, or instrument index/signal list):** A tabular register of every signal that the PLC reads or writes, with its tag, type, range, address, and behavior. It defines *which signals exist and where they land in the PLC*.
- **Wiring diagrams (electrical schematics, loop diagrams, terminal and interconnection drawings):** Drawings showing how each signal is physically wired from the field device to the PLC channel. They define *how each signal is connected*.

Together they form a traceable chain: process function (P&ID) → signal definition (I/O list) → physical connection (wiring diagram) → PLC address and program tag.

**Key Points**

- Documents must reference each other through a **single, consistent tag naming scheme**, so any signal can be traced across all three in either direction.
- Documents are **controlled**: each has a number, revision, date, author, and approval, and the revision on site must match the revision used for programming and testing.
- Documentation is a deliverable, not a by-product. It is used for programming, commissioning, troubleshooting, modification, audits, and safety and regulatory review.
- Standards, symbol libraries, and legal requirements vary by industry, region, and company. Always follow the project specification and the client's engineering standards first, and treat the standards cited here as commonly used references.

### Documentation Traceability Chain

```mermaid
flowchart LR
    A["Process design (PFD, process description)"] --> B["P&ID (equipment, instruments, loops)"]
    B --> C["Instrument index and I/O list (tags, signals, ranges)"]
    C --> D["Electrical schematics and loop diagrams (wiring)"]
    D --> E["Panel layout and terminal drawings"]
    C --> F["PLC hardware configuration (module, channel, address)"]
    F --> G["PLC program tags and HMI tags"]
    B --> H["Cause-and-effect matrix and control narrative"]
    H --> G
    D --> I["Field installation and inspection"]
    I --> J["As-built red-line updates"]
    J --> B
    J --> C
    J --> D
```

### Common Standards and Reference Documents

| Area | Commonly used references | Notes |
| --- | --- | --- |
| P&ID symbols and identification | ISA-5.1 (Instrumentation Symbols and Identification), ISO 14617, ISO 10628 (diagrams for the chemical and petrochemical industry) | Choice depends on region and client; many companies publish their own legend sheet |
| Instrument loop diagrams | ISA-5.4 (Instrument Loop Diagrams) | Defines loop diagram content and format |
| Binary logic and interlock diagrams | ISA-5.2 (Binary Logic Diagrams for Process Operations) | Used for interlock and permissive logic |
| Electrical schematic symbols | IEC 60617, IEC 81346 (structuring and reference designations), NEMA/ANSI (JIC) symbols in North America | Regional; IEC dominant in Europe, ANSI/NEMA common in the US |
| Reference designations and equipment labeling | IEC 81346, IEC 61346 (earlier edition), IEC 62023 for technical information structuring | Provides a structured identifier scheme |
| Electrical documentation of machines | IEC 60204-1 (Safety of machinery, Electrical equipment, technical documentation), NFPA 79 (Electrical Standard for Industrial Machinery) | Requires diagrams, parts lists, and operating instructions |
| Wire and cable identification | IEC 60445 and IEC 60204-1 for conductor identification, NEC (NFPA 70) practices in the US | Colors for protective earth, neutral, and control circuits are regulated |
| Technical drawing practice | ISO 128, ISO 5457 (sheet sizes), ASME Y14.44, ISO 7200 (title blocks) | Sheet sizes, line types, and title blocks |
| Documentation of automation and asset data | ISO 15926, ISO 81346 series, and company-specific data handbooks | Used when data exchange between engineering tools is required |
| Functional safety documentation | IEC 61511, IEC 61508, ISO 13849-1, IEC 62061 | Require safety requirement specifications and verification records |
| Hazardous area documentation | IEC 60079 series, NEC Articles 500 to 506 | Area classification drawings and equipment certificates |

Edition years, adoption, and mandatory status differ by jurisdiction. Verify the currently applicable edition before starting a project.

### P&IDs

#### Purpose and Content

A P&ID is the main process-control communication document between process engineers, instrument engineers, electrical engineers, PLC programmers, operators, and maintenance staff.

A P&ID normally shows:

- Major equipment (tanks, pumps, heat exchangers, reactors, compressors) with equipment tags and key data
- All piping with line numbers, sizes, material or class codes, flow direction, and insulation or tracing
- All valves (manual, control, on/off, relief, check) with tags and fail positions
- All instruments and control functions with tags following a standard identification scheme
- Control loops and signal lines, including interlock and safety instrumented function (SIF) connections
- Vents, drains, sample points, and connection points to other drawings (off-page connectors)
- Notes on special requirements, such as minimum slope, vendor supply boundaries, and hazardous area classification

#### Instrument Tag Identification (ISA-5.1 Style)

An instrument tag combines **letters that identify function** with a **loop number**. The first letter identifies the measured or initiating variable, and succeeding letters identify the readout, passive, or output function.

**Example**

Tag `FIC-101`:

- `F` = Flow (measured variable)
- `I` = Indicating (readout function)
- `C` = Controlling (output function)
- `101` = Loop number

| Tag | Meaning |
| --- | --- |
| `PT-201` | Pressure Transmitter, loop 201 |
| `TE-305` | Temperature Element (sensor), loop 305 |
| `LSH-410` | Level Switch High, loop 410 |
| `LAHH-410` | Level Alarm High-High, loop 410 |
| `FV-101` | Flow control Valve, loop 101 |
| `XV-520` | On/off valve (unclassified variable "X"), loop 520 |
| `HS-601` | Hand Switch, loop 601 |
| `ZSC-520` | Position (Z) Switch Closed, loop 520 |
| `YS-115` | Solenoid (Y) Switch, loop 115 |

Common first letters are F (flow), L (level), P (pressure), T (temperature), A (analysis), H (hand), S (speed or frequency), W (weight), and Z (position). Common succeeding letters are E (element), T (transmitter), I (indicate), C (control), S (switch), V (valve), A (alarm), H (high), and L (low). Some letters have different meanings in first and succeeding position, and companies extend or restrict the scheme, so use the project legend.

#### Location and Instrument Bubbles

Standard P&ID practice uses circles (bubbles) with lines to indicate the instrument's location and accessibility:

- No line: field-mounted
- Single solid line: main control room or primary operator interface
- Dashed line: auxiliary or local panel, or not normally accessible
- Shared display or shared control functions may use additional symbols
- A square around a circle commonly indicates a function within a DCS or PLC computer system

In a PLC project, the PLC-resident functions (such as a PID loop calculated in the controller) are usually distinguished from field instruments on the P&ID.

#### Signal Line Types

| Signal | Typical line style |
| --- | --- |
| Process connection (impulse line) | Solid line |
| Electrical signal (analog or discrete) | Dashed line |
| Pneumatic signal | Line with cross-hatch marks |
| Hydraulic signal | Line with L-shaped marks |
| Software or data link | Line with circles or bubbles |
| Fieldbus or network signal | Line with bars |
| Capillary tubing | Line with X or star marks |

Exact line symbols vary between the edition of ISA-5.1 and the company legend.

#### Recommended Practices for P&IDs

1. Include a **legend and notes sheet** that defines symbols, abbreviations, line numbering, and instrument tag conventions.
2. Show **fail-safe positions** (fail open, fail closed, fail last) at every control and shutdown valve.
3. Mark **interlock and safety loops** distinctly, and reference the cause-and-effect matrix.
4. Show all instruments the PLC uses, including those that appear only for interlocks, permissives, and alarms.
5. Use **off-page connectors** with drawing numbers to preserve continuity between sheets.
6. Keep a **revision cloud and revision table** so changes are easily seen.
7. Identify **vendor packages** and their interface boundary, so it is clear which I/O the PLC integrator must handle and which are handled internally by the package.
8. Ensure the P&ID matches the process design basis, the HAZOP or equivalent risk study outcomes, and the control narrative.

#### P&ID Development Stages

| Stage | Typical status | Purpose |
| --- | --- | --- |
| Issued for review (IFR) | Draft for comment | Collect feedback from stakeholders |
| Issued for design or approval (IFD/IFA) | Design basis agreed | Allows detailed engineering to proceed |
| Issued for construction (IFC) | Approved for build | Baseline for installation |
| As-built | Updated to reflect installed reality | Final record and basis for future modifications |

Stage names vary between organizations.

### I/O Lists

#### Purpose

The I/O list is the **master signal register** used to:

- Size and specify PLC hardware (module types, channel counts, spares)
- Generate PLC tags, HMI or SCADA tags, and alarm databases
- Drive electrical design (cables, terminals, marshalling)
- Plan and record loop checks during commissioning
- Serve as the reference for future modifications and troubleshooting

#### Typical Columns

| Column | Description | Example |
| --- | --- | --- |
| Tag number | Unique instrument or device tag from the P&ID | `PT-101` |
| Description | Plain-language service description | Feed line pressure |
| Signal type | AI, AO, DI, DO, plus special types (RTD, TC, pulse, serial, fieldbus) | AI |
| Signal characteristics | Range and electrical type, such as 4–20 mA (2-wire loop powered) or 24 VDC | 4–20 mA, 2-wire |
| Engineering range | Low and high values with units | 0 to 10 bar |
| Alarm and trip limits | Setpoints for LL, L, H, HH (as defined in the design) | H = 8.5, HH = 9.0 |
| State descriptions (discrete) | Text for each state, and normal state | 0 = Stopped, 1 = Running |
| Fail-safe or failure action | Behavior on signal loss, or de-energize-to-trip note | De-energize to trip |
| PLC rack, slot, channel | Physical hardware location | Rack 0, Slot 3, Ch 2 |
| PLC address | I/O address in the vendor's addressing format | `%IW10` or `I:3.2` |
| PLC tag name | Program tag mapped to the point | `AI_PT101_Raw` |
| Field location and area | Plant area or equipment location, hazardous area class if applicable | Unit 100, Zone 2 |
| Junction box or marshalling cabinet | Where the cable terminates | `JB-101` |
| Cable number | Cable identifier | `C-101-03` |
| Terminal numbers | Terminal strip and terminals | `X1:5, X1:6` |
| Power source | Loop-powered, external 24 VDC, or separately fed | Loop powered from AI module |
| Safety classification | SIL rating or safety function reference if applicable | Non-safety, or SIF-102 |
| Drawing references | P&ID, loop diagram, and schematic numbers | P&ID-100-01, LD-101 |
| Revision and status | Revision and change notes | Rev C, added |
| Comments | Notes on special wiring, scaling, or filtering | Damping 1 s |

#### Signal Type Classification

| Type | Direction | Typical electrical characteristic |
| --- | --- | --- |
| DI (Digital Input) | Field to PLC | 24 VDC, 120 VAC, or 230 VAC; sinking or sourcing |
| DO (Digital Output) | PLC to field | Relay, transistor (sourcing or sinking), or triac |
| AI (Analog Input) | Field to PLC | 4–20 mA, 0–10 V, thermocouple, RTD |
| AO (Analog Output) | PLC to field | 4–20 mA or 0–10 V |
| Pulse or high-speed counter | Field to PLC | Encoder or flow meter pulses |
| Serial or network | Bidirectional | Modbus RTU, PROFIBUS, PROFINET, EtherNet/IP, or similar |

#### Sizing Spare Capacity

Designers commonly add **spare I/O** to allow for design changes and later expansion. Typical practice is a spare of about 10 to 20 percent of each module type, plus spare space in the rack or panel for additional modules. The percentage is a project decision, so follow the specification.

If $N_{used}$ is the number of signals of a given type and $s$ is the spare fraction, the required channel count is:

$$N_{req} = \lceil N_{used} \times (1 + s) \rceil$$

The module count for a module with $C$ channels is:

$$M = \left\lceil \frac{N_{req}}{C} \right\rceil$$

**Example**

A project has 94 digital inputs, 58 digital outputs, 37 analog inputs, and 12 analog outputs. The specification requires 20 percent spare. Module sizes are 16-channel DI, 16-channel DO, 8-channel AI, and 4-channel AO.

| Type | Used | With 20% spare | Channels per module | Modules |
| --- | --- | --- | --- | --- |
| DI | 94 | $\lceil 112.8 \rceil = 113$ | 16 | $\lceil 113/16 \rceil = 8$ |
| DO | 58 | $\lceil 69.6 \rceil = 70$ | 16 | $\lceil 70/16 \rceil = 5$ |
| AI | 37 | $\lceil 44.4 \rceil = 45$ | 8 | $\lceil 45/8 \rceil = 6$ |
| AO | 12 | $\lceil 14.4 \rceil = 15$ | 4 | $\lceil 15/4 \rceil = 4$ |

The design also needs to account for power budget, backplane current, heat dissipation, and vendor limits on the number of modules per rack. These limits vary by platform.

#### Grouping and Allocation Rules

- **Segregate by signal type** (AI, AO, DI, DO) and by voltage class on separate modules.
- **Distribute redundant and related signals across modules** so that a single module failure does not disable an entire process function. For example, spread duty and standby pump signals over separate modules.
- **Group by process area** where practical, to simplify cabling and fault finding.
- **Leave spare channels on each module**, in addition to spare modules.
- **Keep safety I/O separate** from standard I/O where the safety concept requires it.
- **Isolate different voltage families** (24 VDC, 120 VAC, 230 VAC) using separate modules and terminal groups.
- **Use channel-level fusing or isolation** where a short in one field device must not affect others.

#### Naming Conventions for PLC Tags

A consistent mapping from instrument tag to PLC tag reduces errors. One common pattern is:

`<Type>_<InstrumentTag>_<Function>`

| Instrument tag | PLC tag examples |
| --- | --- |
| `PT-101` | `AI_PT101_Raw`, `AI_PT101_Eng`, `AI_PT101_Fault` |
| `XV-520` | `DO_XV520_Open`, `DI_XV520_ZSO`, `DI_XV520_ZSC` |
| `M-301` | `DO_M301_Run`, `DI_M301_Running`, `DI_M301_Overload` |

Pick one pattern and apply it project-wide. Avoid special characters and spaces, since many PLC platforms restrict them. Character limits and allowed characters vary by vendor.

#### I/O List as a Machine-Readable Source

An I/O list stored as a structured file (CSV, spreadsheet, or database) can be used to **generate** PLC tags, alarm tables, and HMI tags automatically, which reduces transcription errors.

**Example**

The following Python sketch reads an I/O list in CSV format and produces a tag import file and a duplicate-address check. The column names are illustrative and should be adapted to the project template.

```python
import csv
from collections import Counter

REQUIRED = ["tag", "signal_type", "rack", "slot", "channel", "plc_tag"]

def load_io_list(path):
    with open(path, newline="", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        missing = [c for c in REQUIRED if c not in reader.fieldnames]
        if missing:
            raise ValueError(f"Missing columns: {missing}")
        return list(reader)

def check_duplicates(rows):
    problems = []
    tags = Counter(r["tag"] for r in rows)
    plc_tags = Counter(r["plc_tag"] for r in rows)
    addresses = Counter((r["rack"], r["slot"], r["channel"]) for r in rows)

    problems += [f"Duplicate tag: {t}" for t, n in tags.items() if n > 1]
    problems += [f"Duplicate PLC tag: {t}" for t, n in plc_tags.items() if n > 1]
    problems += [f"Duplicate channel: rack/slot/channel {a}"
                 for a, n in addresses.items() if n > 1]
    return problems

def check_ranges(rows):
    problems = []
    for r in rows:
        if r["signal_type"] == "AI":
            lo, hi = r.get("eng_low"), r.get("eng_high")
            try:
                if float(lo) >= float(hi):
                    problems.append(f"{r['tag']}: eng_low must be below eng_high")
            except (TypeError, ValueError):
                problems.append(f"{r['tag']}: invalid or missing engineering range")
    return problems

if __name__ == "__main__":
    rows = load_io_list("io_list.csv")
    issues = check_duplicates(rows) + check_ranges(rows)
    if issues:
        print("\n".join(issues))
    else:
        print(f"{len(rows)} points passed basic checks")
```

**Output**

```plaintext
Duplicate channel: rack/slot/channel ('0', '3', '2')
PT-104: invalid or missing engineering range
```

Automated checks catch structural errors, but they do not replace review against the P&ID and schematics.

### Wiring Diagrams

Several drawing types together describe the electrical implementation. Names vary between companies, but the functions are standard.

| Drawing type | Content | Main users |
| --- | --- | --- |
| Single-line (one-line) diagram | Power distribution from source to loads, protective devices, ratings | Electrical designers, commissioning |
| Control schematic (elementary diagram) | Circuit logic, power and control circuits, contactors, relays, safety circuits | Electricians, maintenance |
| PLC I/O wiring diagram | Each module, channel, terminal, and connected field device | Panel builders, programmers, commissioning |
| Instrument loop diagram | One drawing per instrument loop, from field device to control system, showing all terminals and cables | Instrument technicians, commissioning |
| Interconnection (cable) diagram | Cable routes and terminations between enclosures and field devices | Installation, commissioning |
| Panel (enclosure) layout | Physical arrangement of components in the panel, dimensions | Panel builders, maintenance |
| Terminal drawings and cable schedules | Terminal numbers, cable numbers, cores, lengths | Installation, maintenance |
| Network diagram | Devices, switches, IP addresses, cabling types, and topology | Network engineers, maintenance |
| Hazardous area drawings | Area classification, intrinsic safety barrier and loop parameters | Engineers, inspectors |

#### Elements of a Good Electrical Schematic

- **Title block** with drawing number, title, sheet number, revision, date, drawn by, checked by, and approved by
- **Revision history** listing each change and its reason
- **Consistent reference designations** for every component (for example, `-K1` for a relay, `-Q1` for a breaker, `-F3` for a fuse, `-M1` for a motor), placed identically in schematics, panel layouts, and parts lists
- **Wire numbering** that is unique per electrical node, and matches the physical labels installed on the wire
- **Cross-references** so that each relay coil shows the location of its contacts, and each contact shows the location of its coil
- **Clear power flow direction**, typically top to bottom or left to right, with supply rails labeled (for example, `24V`, `0V`, `L1`, `N`, `PE`)
- **Terminal designation** for every connection to a terminal strip, with terminal strip name and terminal number
- **Cable identification**, including cable number, type, core count, core color or number, and shield termination
- **Device data** such as ratings for protective devices, wire sizes, and part numbers
- **Legend and notes** on symbols, abbreviations, and special requirements
- **Sheet index** listing all sheets, and **connection points to other sheets** using signal or wire references

#### PLC I/O Wiring Diagrams

Each PLC module should have a drawing that shows:

- Module type, part number, rack and slot, and channel-to-address mapping
- Field wiring by channel, including device tag, terminal numbers, and cable core
- Power supply source and fuse or breaker for each group
- Common terminals and how they are connected
- Field device power wiring (for instance, 2-wire, 3-wire, or 4-wire transmitters)
- Shielding and grounding terminations
- Interposing relays or isolation devices where used
- Hazardous area barriers or isolators where used

**Sinking and sourcing considerations**

Discrete input and output wiring depends on module polarity:

- A **sourcing (PNP) sensor** outputs positive voltage when active and requires a **sinking input** module in which current flows into the input.
- A **sinking (NPN) sensor** connects the signal to common when active and requires a **sourcing input** module.
- Discrete outputs similarly may source current to the load or sink current from it. The load must be connected between the output and the correct supply rail.

The drawing should state this explicitly for each module, since an error here causes non-working inputs and outputs. Module polarity and terminology vary between vendors.

#### Loop Diagrams (ISA-5.4 Style)

A loop diagram documents one complete instrument loop, from process connection to control system, on a single sheet. It normally contains:

- Loop identification and description
- Each device in the loop with tag, location, model, range, and setpoints
- Field junction boxes and marshalling terminals, with terminal numbers
- Cable numbers and core identification
- Power supply and grounding information
- Control system I/O reference (rack, slot, channel)
- Reference documents (P&ID, datasheet, schematic)
- Safety and hazardous area notes, including barrier data and entity parameters where applicable

**Example: Loop diagram for a 2-wire 4–20 mA pressure transmitter (`PT-101`)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="100%" role="img" aria-label="Loop diagram for PT-101">
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#333333">Loop Diagram: PT-101 (svg_diagram)</text>
<rect x="20" y="60" width="170" height="150" rx="6" fill="#eef4ff" stroke="#333333" />
<text x="105" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">FIELD</text>
<text x="105" y="106" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">PT-101 Pressure Tx</text>
<text x="105" y="124" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">0 to 10 bar</text>
<text x="105" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">2-wire, loop powered</text>
<text x="105" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Terminals: + and -</text>
<text x="105" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Shield: no field ground</text>
<rect x="270" y="60" width="170" height="150" rx="6" fill="#fff8e6" stroke="#333333" />
<text x="355" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">JUNCTION BOX JB-101</text>
<text x="355" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Terminal strip X1</text>
<text x="355" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">X1:1 (+) X1:2 (-)</text>
<text x="355" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">X1:3 (shield)</text>
<rect x="520" y="60" width="170" height="150" rx="6" fill="#eaf7ea" stroke="#333333" />
<text x="605" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">MARSHALLING PANEL</text>
<text x="605" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Terminal strip X10</text>
<text x="605" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">X10:5 (+) X10:6 (-)</text>
<text x="605" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">X10:7 (shield to PE bar)</text>
<rect x="740" y="60" width="140" height="150" rx="6" fill="#f3eaff" stroke="#333333" />
<text x="810" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">PLC</text>
<text x="810" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">AI module</text>
<text x="810" y="132" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Rack 0, Slot 3</text>
<text x="810" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Channel 2</text>
<text x="810" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Tag AI_PT101</text>
<line x1="190" y1="130" x2="268" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#ld_arr)" />
<line x1="440" y1="130" x2="518" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#ld_arr)" />
<line x1="690" y1="130" x2="738" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#ld_arr)" />
<text x="229" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">C-101-01</text>
<text x="479" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">C-101-02</text>
<text x="714" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Jumper</text>
<text x="450" y="250" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Cables: 1 twisted pair, overall shield. Shield grounded at one end (control side) per project grounding scheme.</text>
<text x="450" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">References: P&amp;ID-100-01, I/O list Rev C, Datasheet DS-PT-101</text>
</svg>

The AI module type and the transmitter power arrangement determine whether the loop is powered by the module (active input), by an external 24 VDC supply, or by the transmitter itself. The drawing must show this explicitly.

### Wire, Cable, and Terminal Identification

#### Wire Numbering

A widely used approach gives **each electrical node one unique wire number**, applied at both ends of every conductor connected to that node. Wire numbers may be derived from the sheet and line, or from the signal name.

**Example**

| Wire number | Origin | Destination |
| --- | --- | --- |
| `101` | `-F3:2` (fuse output) | `-K1:A1` (relay coil) |
| `102` | `-K1:A2` | `0V` bus terminal `X2:1` |
| `DI0301` | PLC DI, Slot 3, Channel 1 | `X3:1` (field terminal) |

#### Conductor Color Conventions

Colors for protective earth, neutral, power, and control circuits are set by standards and local practice. As examples, IEC-based practice uses green-yellow for protective earth and blue for neutral, and NFPA 79 practice uses different color assignments for control circuits. Confirm the required scheme in the applicable standard and the project specification.

#### Labeling Practice

- Labels must be **durable, legible, and located at both ends of the conductor and cable**
- Label text must **match the drawings exactly**
- Terminal blocks are labeled with terminal numbers, and groups are labeled with strip designations
- Devices and enclosures carry their reference designations and, where required, warning labels
- Field devices are tagged with the same tag shown on the P&ID and I/O list

### Grounding and Shielding Documentation

- Show **protective earth (PE)** and **functional earth (FE)** paths, star points, and bonding bars
- Document **shield termination** for each cable, including which end is grounded and the termination method
- Show **segregation of power and signal cabling** in cable schedules and routing drawings
- Document **surge protection devices** and their grounding
- For intrinsically safe circuits, document **barrier locations, entity parameters, and cable capacitance and inductance limits** according to the applicable hazardous area standard

Grounding methods depend on the installation environment, signal type, and equipment manufacturer's instructions, so follow the project design and vendor guidance.

### Document Control and Revision Management

#### Document Numbering

Use a structured drawing numbering scheme that encodes project, discipline, area, and sequence. A typical example is:

`<Project>-<Discipline>-<Area>-<Type>-<Sequence>`

**Example:** `PRJ01-E-100-LD-0101` means project PRJ01, electrical discipline, area 100, loop diagram, sequence 0101.

#### Revision Management

| Revision | Typical meaning |
| --- | --- |
| A, B, C | Draft and review issues before approval |
| 0 or 1 | First issue for construction or approval |
| 1, 2, 3 | Subsequent approved revisions |
| As-built | Final revision reflecting the installed system |

Revision practice is company-specific, so follow the client's procedure.

**Revision rules**

1. Every change is described in the **revision table** (what, why, who, when).
2. Changed items on a sheet are **clouded or otherwise highlighted** for that revision.
3. A **document register** lists all documents, current revisions, and status.
4. Superseded revisions are **archived, and clearly marked** so that they are not used by mistake.
5. Field changes are captured as **red-line markups** and formally incorporated into the next revision.
6. Any change to the I/O list, wiring, or P&ID that affects the PLC program follows **management of change (MOC)** and triggers a review of the program, HMI, alarms, and test protocols.

#### Documents and Version Control

Editable sources (CAD files, spreadsheets, PLC projects) and released PDFs should be stored in a **controlled repository** with access control and backup. Text-based formats such as CSV I/O lists can be diffed in a version control system, which makes changes reviewable.

### Cross-Checking and Quality Assurance

Before each design issue, perform consistency checks:

| Check | Compare | Common finding |
| --- | --- | --- |
| Tag consistency | P&ID vs. I/O list vs. schematics vs. PLC tags | Renamed tag not updated everywhere |
| Signal type and range | I/O list vs. instrument datasheet vs. PLC configuration | Range mismatch causes wrong scaling |
| Channel allocation | I/O list vs. wiring diagram vs. PLC hardware configuration | Two devices on the same channel, or wrong slot |
| Fail-safe action | P&ID vs. valve datasheet vs. PLC logic | Valve failure direction differs between documents |
| Alarm and trip limits | I/O list vs. cause-and-effect matrix vs. PLC/HMI alarm table | Setpoints entered inconsistently |
| Power and fusing | Schematics vs. load calculations | Undersized fuse or supply |
| Cable and terminal data | Cable schedule vs. interconnection drawing vs. loop diagram | Core numbers or terminals differ |
| Hazardous area | Area classification vs. device certification vs. barrier data | Device not certified for the zone |
| Drawing status | Register vs. issued PDFs vs. site copies | Old revision in use |

**Example**

An automated cross-check script can compare tag sets extracted from different sources:

```python
def compare_tag_sets(p_and_id_tags, io_list_tags, plc_tags):
    findings = []
    findings += [f"In P&ID, missing from I/O list: {t}"
                 for t in sorted(p_and_id_tags - io_list_tags)]
    findings += [f"In I/O list, missing from P&ID: {t}"
                 for t in sorted(io_list_tags - p_and_id_tags)]
    findings += [f"In I/O list, missing from PLC: {t}"
                 for t in sorted(io_list_tags - plc_tags)]
    findings += [f"In PLC, missing from I/O list: {t}"
                 for t in sorted(plc_tags - io_list_tags)]
    return findings

p_and_id = {"PT-101", "TT-102", "FV-101", "XV-520"}
io_list  = {"PT-101", "TT-102", "FV-101", "HS-601"}
plc      = {"PT-101", "TT-102", "FV-101", "XV-520"}

for line in compare_tag_sets(p_and_id, io_list, plc):
    print(line)
```

**Output**

```plaintext
In P&ID, missing from I/O list: XV-520
In I/O list, missing from P&ID: HS-601
In I/O list, missing from PLC: HS-601
In PLC, missing from I/O list: XV-520
```

Findings such as these are prompts for engineering review, not automatic errors, since some tags legitimately exist in only one document (for example, purely manual instruments that have no PLC signal).

### As-Built Documentation and Handover

Installation and commissioning always uncover differences from the design. The as-built process should:

1. Collect **red-line markups** during construction and commissioning, with date, initials, and reason.
2. Verify markups against field conditions by inspection or test.
3. Update all affected documents, so P&IDs, I/O lists, schematics, loop diagrams, cable schedules, and PLC/HMI databases remain consistent.
4. Issue a final **as-built revision** with clear status marking.
5. Deliver **editable sources and PDFs**, plus an index and register.
6. Archive **PLC program and configuration backups** matching the as-built documents, with a record of the versions.

**Key Points**

- The as-built I/O list must match the deployed PLC hardware configuration and program exactly.
- The documentation set delivered at handover is the baseline for all later modifications.

### Common Mistakes and Best Practices

| Common mistake | Consequence | Best practice |
| --- | --- | --- |
| Inconsistent tag naming across documents | Signals cannot be traced, commissioning delays | Use one naming standard and a single master tag list |
| Missing or outdated legend | Symbols misread | Include and maintain a legend sheet |
| I/O list maintained separately from drawings | Address mismatches | Use a single source of truth or scripted checks |
| No spare I/O planned | Costly rework for small changes | Define spare margins in the specification |
| Ranges and units not recorded | Wrong scaling in program | Record range and units in the I/O list and datasheet |
| Fail-safe action undocumented | Unsafe or unexpected failure behavior | Show fail-safe state on P&ID, I/O list, and logic documentation |
| Field changes not recorded | As-built differs from documents | Enforce red-line and management of change procedures |
| Uncontrolled copies on site | Work performed on old revisions | Use a controlled register and mark superseded copies |
| Shield and ground details omitted | Noise and safety issues | Document shield termination and grounding explicitly |
| Sinking/sourcing not documented | Non-working discrete I/O | State polarity for each module and device |
| Documentation started after programming | Documents do not reflect the design intent | Develop documents ahead of or with the program, and review together |

### Documentation Checklist

- P&IDs, legend, and notes issued at the correct stage and revision
- Control narrative and cause-and-effect matrix consistent with the P&IDs
- Instrument index and I/O list complete, with ranges, units, alarms, and addresses
- Instrument datasheets consistent with I/O list ranges and signal types
- Electrical schematics, PLC I/O wiring diagrams, and loop diagrams complete
- Cable schedule, terminal schedule, and interconnection drawings complete
- Panel layouts and bill of materials issued
- Network diagram with IP and device address plan
- Hazardous area and safety loop documentation included where applicable
- Document register, revision history, and approval records maintained
- As-built red-lines incorporated, and final as-built revision issued
- PLC program, HMI, and configuration backups aligned with the final documents

### Conclusion

P&IDs, I/O lists, and wiring diagrams are the connected documentation backbone of a PLC system. The P&ID defines the process and its instrumentation, the I/O list turns that into a controlled signal register with addresses and ranges, and the wiring diagrams show the physical path of each signal. Quality comes from a single tag convention, controlled revisions, explicit fail-safe and range data, cross-checking between documents, and disciplined as-built updates. Applied consistently, these standards shorten commissioning, reduce wiring and scaling errors, support safe modification, and make troubleshooting faster for the entire life of the plant.

**Next Steps**

- Create a project template set: legend sheet, I/O list spreadsheet, loop diagram, and PLC I/O wiring sheet
- Practice tracing a signal end to end, from P&ID tag through I/O list, wiring drawing, and PLC address
- Automate I/O list validation and tag generation using scripts
- Review the applicable symbol and documentation standards for the target industry and region

**Related Topics**

- ISA-5.1 instrument identification and symbol conventions
- Instrument datasheets and specification sheets
- Cause-and-effect matrices and control narratives
- Cable schedules, marshalling, and terminal design
- Grounding, shielding, and EMC practice
- Intrinsic safety and hazardous area documentation
- CAD and electrical design software workflows (for example, EPLAN or AutoCAD Electrical)
- Management of change and configuration management
- Naming conventions and tag standards for PLC and HMI projects
- Loop checking and commissioning documentation
- Network architecture documentation and IP addressing plans
- Automated tag generation and engineering data exchange